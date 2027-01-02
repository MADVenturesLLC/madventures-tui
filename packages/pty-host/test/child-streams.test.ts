import { expect, test } from "bun:test";
import { existsSync, writeFileSync } from "node:fs";
import { join } from "node:path";
import { offlineStart } from "../../../test/phase3b/offline";
import { decodeFact, encodeCommand, type HostFactFrame } from "../src/frames";
import { makeSessionCloser } from "../src/main";
import { spawnGoverned } from "../src/terminal";

type Fixture = ReturnType<typeof offlineStart>;
function install(f: Fixture, body: string) {
  const path = join(f.bin, "stream-child.js");
  const source = "#!" + process.execPath + " --no-env-file\n" + body;
  writeFileSync(path, source, { mode: 0o700 });
  return { path, argv: [f.work], env: { HOME: f.root, TMPDIR: f.temp, PATH: f.bin },
    sha256: new Bun.CryptoHasher("sha256").update(source).digest("hex") };
}

test("T1 child leads its group without a terminal on any descriptor", async () => {
  const f = offlineStart();
  try {
    const spec = install(f, `
      import { isatty } from "node:tty";
      process.kill(-process.pid, 0);
      console.log(JSON.stringify([0, 1, 2].map(fd => isatty(fd))));
    `);
    let text = "";
    const s = spawnGoverned(spec.path, spec.argv, spec.env, bytes => { text += Buffer.from(bytes).toString(); });
    try {
      expect(await s.child.exited).toBe(0);
      await s.ptyClosed.catch(() => {});
      expect(JSON.parse(text)).toEqual([false, false, false]);
    } finally { s.terminal.close(); }
  } finally { f.dispose(); }
});

const frames = { next: async () => null, close: async () => {} };

async function capture(action: () => Promise<void>) {
  const out = process.stdout.write, err = process.stderr.write, previous = process.exitCode;
  const facts: HostFactFrame[] = [];
  let errors = "";
  try {
    process.stdout.write = ((bytes: Uint8Array) => {
      facts.push(decodeFact(bytes)!.frame);
      return true;
    }) as typeof out;
    process.stderr.write = ((chunk: string) => { errors += chunk; return true; }) as typeof err;
    await action();
    return { facts, errors, status: process.exitCode };
  } finally {
    process.stdout.write = out;
    process.stderr.write = err;
    process.exitCode = previous === undefined ? 0 : previous;
  }
}

test("T5 signalled close waits for settlement", async () => {
  const f = offlineStart();
  try {
    const spec = install(f, "process.exit(0);");
    const s = spawnGoverned(spec.path, spec.argv, spec.env, () => {});
    await s.child.exited;
    await s.ptyClosed.catch(() => {});
    s.terminal.close();
    const events: string[] = [];
    let settle!: () => void;
    const ptyClosed = new Promise<void>(resolve => { settle = resolve; });
    const terminal = { ...s.terminal, close() { events.push("close"); } };
    const close = makeSessionCloser({ ...s, terminal, ptyClosed }, frames, () => {}, 500,
      pgid => events.push("signal " + pgid));
    const result = await capture(async () => {
      const pending = close({ announce: false, signal: true });
      await Bun.sleep(15);
      events.push("settle");
      settle();
      await pending;
    });
    expect(events).toEqual(["signal " + s.pgid, "settle", "close"]);
    expect(result.facts.map(x => x.kind)).toEqual(["drained", "exited"]);
  } finally { f.dispose(); }
});

async function untilFile(path: string) {
  const end = performance.now() + 2000;
  while (!existsSync(path)) {
    if (performance.now() > end) throw new Error("holder did not reach marker");
    await Bun.sleep(5);
  }
}

for (const signal of [true, false]) {
  test("T6 held streams fail closed and release " + (signal ? "after host termination" : "after voluntary exit"), async () => {
    const f = offlineStart();
    const release = join(f.work, "release");
    try {
      writeFileSync(join(f.work, "holder.js"), `
        import { existsSync, writeFileSync } from "node:fs";
        process.kill(-process.pid, 0);
        writeFileSync("holding", "");
        while (!existsSync("release")) await Bun.sleep(5);
        writeFileSync("released", "");
      `);
      const spec = install(f, `
        import { existsSync } from "node:fs";
        process.chdir(process.argv[2]);
        Bun.spawn([process.execPath, "--no-env-file", "holder.js"], {
          detached: true, stdin: "ignore", stdout: "inherit", stderr: "inherit", env: {}
        }).unref();
        while (!existsSync("holding")) await Bun.sleep(5);
        if (${signal}) await Bun.sleep(10000);
        process.exit(0);
      `);
      const s = spawnGoverned(spec.path, spec.argv, spec.env, () => {});
      try {
        await untilFile(join(f.work, "holding"));
        if (!signal) await s.child.exited;
        const close = makeSessionCloser(s, frames, () => {}, 40);
        const result = await capture(() => close({ announce: false, signal }));
        expect(result.errors).toContain("PTY did not close within 40ms");
        expect(result.facts).toEqual([]);
        expect(result.status).toBe(1);
        expect(await Promise.race([s.ptyClosed.then(() => true), Bun.sleep(150).then(() => false)])).toBe(true);
        expect(existsSync(join(f.work, "released"))).toBe(false);
      } finally {
        writeFileSync(release, "");
        s.terminal.close();
        await untilFile(join(f.work, "released"));
      }
    } finally { f.dispose(); }
  });
}

test("T7 unread input leaves the host clean", async () => {
  const f = offlineStart();
  try {
    const spec = install(f, `
      import { existsSync } from "node:fs";
      while (!existsSync(process.argv[2] + "/end")) await Bun.sleep(5);
    `);
    const host = Bun.spawn([process.execPath, "--no-env-file", join(import.meta.dir, "../src/main.ts")], {
      stdin: "pipe", stdout: "pipe", stderr: "pipe", env: spec.env,
    });
    const errors = new Response(host.stderr).text();
    const kinds: string[] = [];
    let buffer = Buffer.alloc(0);
    const timer = setTimeout(() => { void host.stdin.end(); }, 4000);
    try {
      host.stdin.write(encodeCommand({ kind: "launch", ...spec, executionId: "offline-unread" }));
      await host.stdin.flush();
      for await (const chunk of host.stdout) {
        buffer = Buffer.concat([buffer, chunk]);
        for (;;) {
          const next = decodeFact(buffer);
          if (!next) break;
          buffer = buffer.subarray(next.consumed);
          const fact = next.frame;
          kinds.push(fact.kind);
          if (fact.kind === "ready") {
            host.stdin.write(encodeCommand({ kind: "input", bytes: new Uint8Array(900000).fill(65) }));
            await host.stdin.flush();
          }
          if (fact.kind === "ack" && fact.ofKind === "input") writeFileSync(join(f.work, "end"), "");
        }
      }
      const status = await host.exited;
      expect(kinds).toContain("ack");
      expect(kinds.slice(-2)).toEqual(["drained", "exited"]);
      expect(status).toBe(0);
      expect(await errors).toBe("");
    } finally { clearTimeout(timer); await host.stdin.end(); }
  } finally { f.dispose(); }
}, 10000);

async function earlyEof(staysAlive: boolean) {
  const f = offlineStart();
  const release = join(f.work, "finish");
  try {
    const spec = install(f, `
      import { closeSync, existsSync } from "node:fs";
      closeSync(1);
      closeSync(2);
      if (${staysAlive}) {
        while (!existsSync(process.argv[2] + "/finish")) await Bun.sleep(10);
      } else {
        await Bun.sleep(200);
      }
      process.exit(0);
    `);
    const host = Bun.spawn([process.execPath, "--no-env-file", join(import.meta.dir, "../src/main.ts")], {
      stdin: "pipe", stdout: "pipe", stderr: "pipe", env: spec.env,
    });
    const errors = new Response(host.stderr).text();
    const output = new Response(host.stdout).arrayBuffer();
    const timer = setTimeout(() => { void host.stdin.end(); }, 4000);
    try {
      host.stdin.write(encodeCommand({ kind: "launch", ...spec, executionId: "offline-eof" }));
      await host.stdin.flush();
      const status = await host.exited;
      const facts: HostFactFrame[] = [];
      let bytes = new Uint8Array(await output);
      while (bytes.length) {
        const decoded = decodeFact(bytes)!;
        facts.push(decoded.frame);
        bytes = bytes.subarray(decoded.consumed);
      }
      const launched = facts.find(fact => fact.kind === "launched");
      if (!launched) throw new Error("missing launch");
      const alive = () => {
        try { process.kill(launched.childPid, 0); return true; }
        catch (error) {
          if ((error as NodeJS.ErrnoException).code === "ESRCH") return false;
          throw error;
        }
      };
      const running = alive();
      if (running) {
        writeFileSync(release, "");
        for (let i = 0; i < 100 && alive(); i++) await Bun.sleep(5);
      }
      return { status, errors: await errors, kinds: facts.map(fact => fact.kind), running };
    } finally { clearTimeout(timer); await host.stdin.end(); }
  } finally { f.dispose(); }
}

test("T13 streams close before a voluntary exit and the host joins", async () => {
  const result = await earlyEof(false);
  expect(result.kinds.slice(-2)).toEqual(["drained", "exited"]);
  expect(result.status).toBe(0);
  expect(result.errors).toBe("");
});

test("T14 a live child with both streams closed is contained", async () => {
  const result = await earlyEof(true);
  expect(result.kinds).not.toContain("drained");
  expect(result.kinds).not.toContain("exited");
  expect(result.status).not.toBe(0);
  expect(result.running).toBe(false);
  expect(result.errors).toContain("containing the child");
});
