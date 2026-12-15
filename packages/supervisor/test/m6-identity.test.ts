import { expect, test } from "bun:test";
import { writeFileSync } from "node:fs";
import { join } from "node:path";
import { privateFixture } from "../../../test/phase3b/h3-fixture";
import { IDENTITY_PROBE_INPUT, runBoundedProbe, type ProbeRequest } from "../src/attestation";

const init = JSON.stringify({ type: "system", subtype: "init", model: "exact", claude_code_version: "2.1.325" });
const auth = JSON.stringify({ loggedIn: true, authMethod: "claude.ai", apiProvider: "firstParty", subscriptionType: "max" });

function request(kind: ProbeRequest["kind"] = "identity"): ProbeRequest {
  return {
    kind, executablePath: "/synthetic/probe", arguments: [], environment: {},
    stdin: kind === "identity" ? IDENTITY_PROBE_INPUT : "", signal: new AbortController().signal,
    model: "exact", supportedVersions: ["2.1.325"],
  };
}

async function observe(ending: string) {
  const fixture = privateFixture();
  const signals: string[] = [];
  let exited = false;
  try {
    const executablePath = join(fixture.env.PATH, "probe");
    writeFileSync(executablePath, `#!${process.execPath}
console.log(${JSON.stringify(init)});
await Bun.sleep(100);
console.log('{"type":"assistant"}');
console.log('{"type":"result"}');
${ending}
`, { mode: 0o700 });
    const result = await runBoundedProbe({ ...request(), executablePath, environment: fixture.env }, {
      spawn(req) {
        const child = Bun.spawn([req.executablePath], {
          cwd: fixture.work, env: req.environment, stdin: new Blob([req.stdin]), stdout: "pipe", stderr: "pipe",
        });
        return {
          stdout: child.stdout, stderr: child.stderr,
          exited: child.exited.then(code => { exited = true; return code; }),
          get signalCode() { return child.signalCode; },
          kill(signal) { signals.push(signal); child.kill(signal); },
        };
      },
    });
    return { result, exited, signals };
  } finally { fixture.dispose(); }
}

test("identity waits for later events and natural exit", async () => {
  const { result, exited, signals } = await observe("await Bun.sleep(30);");
  expect(signals).toEqual([]);
  expect(exited).toBe(true);
  expect(result.ok).toBe(true);
  expect(result.diagnostic).toMatchObject({
    primitive: "system/init", result: "pass", exitCode: 0, signal: null,
    stdoutBytes: Buffer.byteLength(init + '\n{"type":"assistant"}\n{"type":"result"}\n'),
  });
});

test("identity and auth enforce separate reaping deadlines", async () => {
  async function complete(kind: ProbeRequest["kind"], elapsed: number) {
    let clock = 100;
    const result = await runBoundedProbe(request(kind), {
      now: () => clock,
      spawn: () => ({
        stdout: new Blob([kind === "auth" ? auth : init]).stream(),
        stderr: new Blob([]).stream(),
        exited: Promise.resolve().then(() => { clock += elapsed; return 0; }),
        kill() { throw new Error("unexpected cleanup"); },
      }),
    });
    return result.diagnostic.result;
  }
  expect(await complete("identity", 29_999)).toBe("pass");
  expect(await complete("identity", 30_001)).toBe("identity_mismatch");
  expect(await complete("auth", 6_000)).toBe("auth_not_ready");
});

test("identity cleanup fails after TERM or KILL at the deadline", async () => {
  const originalSet = globalThis.setTimeout, originalClear = globalThis.clearTimeout;
  let clock = 0, nextId = 0;
  const pending = new Map<number, { at: number; fire: () => void }>();
  globalThis.setTimeout = ((fire: () => void, delay = 0) => {
    pending.set(++nextId, { at: clock + delay, fire });
    return nextId;
  }) as unknown as typeof setTimeout;
  globalThis.clearTimeout = ((id: number) => { pending.delete(id); }) as unknown as typeof clearTimeout;
  try {
    for (const cooperative of [true, false]) {
      const start = clock;
      const now = () => clock - start;
      const signals: [string, number][] = [];
      const exit = Promise.withResolvers<number>();
      const probe = runBoundedProbe(request(), {
        now,
        spawn: () => ({
          stdout: new Blob([init + "\n"]).stream(), stderr: new Blob([]).stream(),
          exited: exit.promise,
          kill(signal) {
            signals.push([signal, now()]);
            if (cooperative || signal === "SIGKILL") exit.resolve(0);
          },
        }),
      });
      async function advance(delta: number) {
        const end = clock + delta;
        for (const [id, timer] of pending) {
          if (timer.at > end) continue;
          clock = timer.at;
          pending.delete(id);
          timer.fire();
        }
        clock = end;
        for (let turn = 0; turn < 16; turn++) await Promise.resolve();
      }
      await advance(0);
      await advance(29_999);
      expect(signals).toEqual([]);
      await advance(1);
      expect(signals).toEqual([["SIGTERM", 30_000]]);
      await advance(499);
      expect(signals).toHaveLength(1);
      await advance(1);
      expect(signals).toEqual(cooperative ? [["SIGTERM", 30_000]] : [["SIGTERM", 30_000], ["SIGKILL", 30_500]]);
      const result = await probe;
      expect(result.diagnostic.exitCode).toBe(0);
      expect(result.diagnostic.result).toBe("identity_mismatch");
      expect(result.ok).toBe(false);
    }
  } finally {
    globalThis.setTimeout = originalSet;
    globalThis.clearTimeout = originalClear;
  }
});

test("identity rejects nonzero exit and self termination", async () => {
  for (const ending of ["process.exit(7);", "process.kill(process.pid, 'SIGTERM');"]) {
    const { result, signals } = await observe(ending);
    expect(signals).toEqual([]);
    expect(result.diagnostic.stdoutBytes).toBeGreaterThan(init.length);
    if (ending.startsWith("process.exit")) expect(result.diagnostic.exitCode).toBe(7);
    else expect(result.diagnostic.signal).toBe("SIGTERM");
    expect(result.diagnostic.result).toBe("identity_mismatch");
    expect(result.ok).toBe(false);
  }
});
