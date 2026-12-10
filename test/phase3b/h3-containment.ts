import { spawn } from "node:child_process";
import { once } from "node:events";
import { fileURLToPath } from "node:url";
import type { PtyHostHandle } from "../../packages/broker/src/pty-host-supervisor";
import type { privateFixture } from "./h3-fixture";

type InvalidIdentity = "group-zero" | "group-one" | "pid-zero";

export async function startContainmentHost(
  fixture: ReturnType<typeof privateFixture>,
  executionId: string,
  throwOnSend = false,
  invalidIdentity?: InvalidIdentity,
) {
  const child = spawn(process.execPath, ["--no-env-file", fileURLToPath(new URL("./h3-process.ts", import.meta.url))], {
    cwd: fixture.work, env: fixture.env, detached: true, stdio: ["pipe", "pipe", "ignore"],
  });
  const exited = once(child, "exit");
  const factsEnded = Promise.withResolvers<void>();
  const groupReached = Promise.withResolvers<void>();
  const calls: string[] = [];
  let stopping: Promise<void> | undefined;
  const finish = () => stopping ??= (async () => {
    if (child.pid !== undefined && child.exitCode === null && child.signalCode === null) child.kill("SIGKILL");
    try { await exited; } finally { factsEnded.resolve(); }
  })();
  try {
    const ready = await Promise.race([once(child.stdout, "data").then(([data]) => String(data)), exited.then(() => "")]);
    const hostPid = child.pid;
    if (ready !== "ready\n" || hostPid === undefined || hostPid <= 1) throw new Error("Private process failed to start");
    const childPid = invalidIdentity === "pid-zero" ? 0 : hostPid;
    const pgid = invalidIdentity === "group-zero" ? 0 : invalidIdentity === "group-one" ? 1 : hostPid;
    const handle: PtyHostHandle = {
      hostPid,
      async *facts() {
        yield { kind: "launched", hostPid, childPid, pgid, executionId };
        await factsEnded.promise;
      },
      send(frame) {
        calls.push(frame.kind);
        if (throwOnSend) throw new Error("Synthetic send rejection.");
      },
      closeStdin() { calls.push("closeStdin"); },
      killPgid() { calls.push("killPgid"); groupReached.resolve(); },
    };
    const owner = groupReached.promise.then(finish);
    return {
      host: { executionId, hostPid, handle },
      resource: { executionId, hostPid, childPid: null, pgid: null, killPgid: handle.killPgid },
      calls, finish, owner,
    };
  } catch (error) {
    await finish();
    throw error;
  }
}
