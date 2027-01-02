// The frame protocol retains the terminal names for a child on three pipes.
// Only legacy terminal lifecycle errors represent normal Linux PTY closure.
export class PtyReadError extends Error {
  constructor(exitCode: number, signal: string | null) {
    super(`PTY lifecycle reported a read error (exitCode=${exitCode}, signal=${signal ?? "null"})`);
    this.name = "PtyReadError";
  }
}

export interface GovernedSession {
  readonly terminal: {
    write(bytes: Uint8Array): void;
    resize(cols: number, rows: number): void;
    close(): void;
  };
  readonly child: Bun.Subprocess;
  // A `detached: true` spawn makes the child the leader of its own new
  // process group, so its pgid equals its pid at spawn time.
  readonly pgid: number;
  // Independent of child reaping. Both streams must reach EOF for success.
  readonly ptyClosed: Promise<void>;
}

const EXIT_AFTER_EOF_MS = 1000;

export function spawnGoverned(
  path: string,
  argv: readonly string[],
  env: Readonly<Record<string, string>>,
  onOutput: (bytes: Uint8Array) => void,
): GovernedSession {
  const child = Bun.spawn([path, ...argv], {
    stdin: "pipe", stdout: "pipe", stderr: "pipe",
    detached: true,
    env: { ...env },
  });
  const stdout = child.stdout.getReader();
  const stderr = child.stderr.getReader();
  let closed = false;
  async function forward(reader: typeof stdout): Promise<void> {
    for (;;) {
      const { done, value } = await reader.read();
      if (done || closed) return;
      onOutput(value);
    }
  }
  // EOF can precede reaping. Give the exit observer a bounded opportunity
  // to join, then let the host check liveness. Cancellation skips the wait.
  const ptyClosed = Promise.all([forward(stdout), forward(stderr)]).then(async () => {
    if (closed) return;
    let timer: ReturnType<typeof setTimeout> | undefined;
    try {
      await Promise.race([
        child.exited,
        new Promise<void>(resolve => { timer = setTimeout(resolve, EXIT_AFTER_EOF_MS); }),
      ]);
    } finally { clearTimeout(timer); }
  });

  // FileSink can throw before returning or reject later with bytes pending.
  // A later failure cannot retract an ack. Refuse all subsequent input.
  let failed = false;
  function observe(result: number | Promise<number> | void): void {
    if (result instanceof Promise) void result.catch(() => { failed = true; });
  }
  const terminal = {
    write(bytes: Uint8Array) {
      if (closed || failed) throw new Error("child input closed");
      observe(child.stdin.write(bytes));
      observe(child.stdin.flush());
    },
    resize() { /* A pipe has no window. */ },
    close() {
      if (closed) return;
      closed = true;
      void stdout.cancel().catch(() => {});
      void stderr.cancel().catch(() => {});
      try { observe(child.stdin.end()); } catch { failed = true; }
    },
  };
  return { terminal, child, pgid: child.pid, ptyClosed };
}
