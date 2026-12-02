import { spawn } from "node:child_process";
import { once } from "node:events";
import { fileURLToPath } from "node:url";
import type { PtyHostHandle } from "../../packages/broker/src/pty-host-supervisor";
import { terminateLiveGovernedProcesses } from "../../packages/supervisor/src/build";
import { ledgerRows, privateBroker } from "./h3-broker";
import { sendClose } from "./h3-close-observation";
import { privateFixture, transcript } from "./h3-fixture";

type Operation = "direct" | "founder" | "interrupt" | "incident";

export async function observeRejection(directory: string, operation: Operation) {
  const fixture = privateFixture();
  const child = spawn(process.execPath, ["--no-env-file", fileURLToPath(new URL("./h3-process.ts", import.meta.url))], {
    cwd: fixture.work, env: fixture.env, detached: true, stdio: ["pipe", "pipe", "ignore"],
  });
  const exited = once(child, "exit");
  // The stand-in can finish draining only when the test releases it during cleanup.
  const release = Promise.withResolvers<void>();
  try {
    const ready = await Promise.race([once(child.stdout, "data").then(([data]) => String(data)), exited.then(() => "")]);
    const pid = child.pid;
    if (ready !== "ready\n" || pid == null || pid <= 1) throw new Error("Private process failed to start");
    const calls: string[] = [];
    const handle: PtyHostHandle = {
      hostPid: pid,
      async *facts() {
        yield { kind: "launched", hostPid: pid, childPid: pid, pgid: pid, executionId: "builder" };
        await release.promise;
      },
      send(frame) { calls.push(frame.kind); },
      closeStdin() { calls.push("closeStdin"); },
      killPgid() { calls.push("killPgid"); },
    };
    const host = { executionId: "builder", hostPid: pid, handle };
    const resource = { executionId: "builder", hostPid: pid, childPid: pid, pgid: pid, killPgid: handle.killPgid };
    let elapsed = 0, rejected = false;
    const terminate = async () => {
      const start = performance.now();
      try { await terminateLiveGovernedProcesses([host], [resource]); }
      catch (error) {
        if (!(error instanceof Error) || error.message !== "live host containment incomplete") throw error;
        rejected = true;
        throw error;
      } finally { elapsed = performance.now() - start; }
    };
    const { ledger, broker, client, incident } = await privateBroker(fixture.root, terminate);
    try {
      let words: string[] = [];
      let propagated = false;
      try {
        if (operation === "direct") await terminate();
        if (operation === "interrupt") await broker.interrupt("child_failure", "Synthetic interruption.", "high", "incident", null, "builder");
        if (operation === "incident") await broker.publishIncident(incident());
        if (operation === "founder") {
          const close = sendClose(client);
          await close.done;
          words = close.words;
        }
      } catch (error) {
        if (!rejected || !(error instanceof Error) || error.message !== "live host containment incomplete") throw error;
        propagated = true;
      }
      return transcript(directory, "rejection-" + operation + ".json", { operation, elapsed, rejected, propagated,
        calls, words, phase: (await client.getSnapshot()).phase, rows: ledgerRows(ledger) });
    } finally { await client.close(); ledger.close(); }
  } finally {
    release.resolve();
    if (child.exitCode === null && child.signalCode === null && child.pid !== undefined) child.kill("SIGKILL");
    try { await exited; } finally { fixture.dispose(); }
  }
}
