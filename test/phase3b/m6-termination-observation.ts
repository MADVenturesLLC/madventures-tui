import { spawn } from "node:child_process";
import { once } from "node:events";
import { fileURLToPath } from "node:url";
import type { PtyHostHandle } from "../../packages/broker/src/pty-host-supervisor";
import { terminateLiveGovernedProcesses } from "../../packages/supervisor/src/build";
import { ledgerRows, privateBroker } from "./h3-broker";
import { privateFixture } from "./h3-fixture";
import { M6_CLOSE_CEILING_MS } from "./m6-close-observation";

export async function startPrivateProcess(fixture: ReturnType<typeof privateFixture>) {
  const script = fileURLToPath(new URL("./m6-process.ts", import.meta.url));
  const processOwner = spawn(process.execPath, ["--no-env-file", script], {
    cwd: fixture.work, env: fixture.env, detached: true, stdio: ["pipe", "pipe", "ignore"],
  });
  const exited = once(processOwner, "exit");
  try {
    const ready = await Promise.race([
      once(processOwner.stdout, "data").then(([data]) => String(data)),
      exited.then(() => ""),
    ]);
    const pid = processOwner.pid;
    if (ready !== "ready\n" || pid === undefined || pid <= 1) {
      throw new Error("Synthetic process did not announce readiness");
    }
    return {
      pid,
      exited,
      closeInput() { processOwner.stdin.end(); },
      async dispose() {
        if (processOwner.exitCode === null && processOwner.signalCode === null) {
          processOwner.kill("SIGKILL");
        }
        await exited;
      },
    };
  } catch (error) {
    if (processOwner.pid !== undefined && processOwner.exitCode === null && processOwner.signalCode === null) {
      processOwner.kill("SIGKILL");
    }
    await exited.catch(() => {});
    throw error;
  }
}

export async function observeFailedDrain(operation: "direct" | "founder") {
  const fixture = privateFixture();
  const failure = new Error("Synthetic fact stream rejection.");
  const order: string[] = [];
  let timer: ReturnType<typeof setTimeout> | undefined;
  try {
    const owner = await startPrivateProcess(fixture);
    try {
      const { pid } = owner;
      const handle: PtyHostHandle = {
        hostPid: pid,
        async *facts() {
          order.push("launched");
          yield { kind: "launched", hostPid: pid, childPid: pid, pgid: pid, executionId: "builder" };
          owner.closeInput();
          await owner.exited;
          order.push("process exited", "fact stream rejected");
          throw failure;
        },
        send(frame) { order.push(frame.kind); },
        closeStdin() { order.push("closeStdin"); },
        killPgid() { order.push("killPgid"); },
      };
      const terminate = () => terminateLiveGovernedProcesses([{ executionId: "builder", hostPid: pid, handle }], []);
      async function observe(run: () => Promise<void>) {
        const outcome = await Promise.race([
          run().then(
            () => "returned",
            (reason: unknown) => reason instanceof AggregateError && reason.errors.includes(failure)
              ? failure.message : "unexpected rejection",
          ),
          new Promise<"ceiling">(resolve => {
            timer = setTimeout(() => resolve("ceiling"), M6_CLOSE_CEILING_MS);
          }),
        ]);
        return { outcome, order: [...order] };
      }
      if (operation === "direct") return { ...await observe(terminate), phase: null, rows: [] };
      const { broker, ledger, client } = await privateBroker(fixture.root, terminate);
      try {
        const observation = await observe(() => broker.founderClose("offline-close"));
        return { ...observation, phase: (await client.getSnapshot()).phase, rows: ledgerRows(ledger) };
      } finally {
        await client.close();
        ledger.close();
      }
    } finally {
      await owner.dispose();
    }
  } finally {
    clearTimeout(timer);
    fixture.dispose();
  }
}
