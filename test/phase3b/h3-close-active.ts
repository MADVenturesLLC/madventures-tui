import { fileURLToPath } from "node:url";
import { parseSurfaceId } from "@madventures/protocol";
import type { PtyHostHandle } from "../../packages/broker/src/pty-host-supervisor";
import type { PartialBuildState } from "../../packages/supervisor/src/build";
import { closeActive } from "../../apps/madbridge/src/tui/live/composition";
import { privateBroker } from "./h3-broker";
import { privateFixture } from "./h3-fixture";

export async function observeDrain(mode: "return" | "reject" | "interrupted" | "settled") {
  const fixture = privateFixture();
  const release = Promise.withResolvers<void>();
  const drained: string[] = [], released: string[] = [];
  let timer: ReturnType<typeof setTimeout> | undefined;
  try {
    let terminations = 0;
    const { ledger, broker, client } = await privateBroker(fixture.root, async () => {
      terminations++;
      if (mode === "reject" || mode === "interrupted") throw new Error("Synthetic close refusal.");
    });
    const ledgerClose = ledger.close.bind(ledger);
    ledger.close = () => { released.push("ledger"); ledgerClose(); };
    const handle: PtyHostHandle = {
      get hostPid(): number { throw new Error("Fact drain has no process identity"); },
      async *facts() {
        drained.push("begin");
        if (mode !== "settled") await release.promise;
        drained.push("end");
      },
      send() { throw new Error("Unexpected frame"); },
      closeStdin() { throw new Error("Unexpected host close"); },
      killPgid() { throw new Error("Unexpected group signal"); },
    };
    try {
      if (mode === "interrupted") {
        await broker.interrupt("child_failure", "Synthetic interruption.", "high", "incident", null, null)
          .catch(error => { if (error.message !== "Synthetic close refusal.") throw error; });
      }
      const startingPhase = (await client.getSnapshot()).phase;
      const state: PartialBuildState = {
        sessionId: "offline-close", completedSteps: [], resources: [], storage: null, ledgerPath: null,
        ledger, sessionOpenRow: null, broker, client: { ...client, async close() { released.push("client"); await client.close(); } },
        lifelines: [], hosts: [{ executionId: "builder", get hostPid(): number { return handle.hostPid; }, handle }],
        children: [], reattestations: [], fencingToken: null, fencingTokenRow: null, fencingTokenIssued: false,
        sessionActivatedRow: null, adapters: ["builder", "reviewer"].map(executionId => ({
          executionId, surface: parseSurfaceId(executionId === "builder" ? "claude-code" : "madv-surface"),
          client, host: handle, async disconnect() { released.push(executionId); },
        })),
      };
      const started = performance.now();
      const completion = closeActive(state).then(() => "returned", (error: Error) => error.message);
      const outcome = await Promise.race([completion, new Promise<string>(resolve => {
        timer = setTimeout(() => resolve("ceiling"), 6500);
      })]);
      const observation = { startingPhase, terminations, drained: [...drained], released: [...released],
        elapsed: performance.now() - started, outcome };
      release.resolve();
      await completion;
      return observation;
    } finally {
      await client.close();
      if (!released.includes("ledger")) ledgerClose();
    }
  } finally {
    clearTimeout(timer);
    release.resolve();
    fixture.dispose();
  }
}

export async function observeChild(helper: "h3-drain-child.ts" | "h3-composition-child.ts" | "h3-interrupted-close-child.ts") {
  const fixture = privateFixture();
  let timer: ReturnType<typeof setTimeout> | undefined;
  try {
    const started = performance.now();
    const child = Bun.spawn([process.execPath, "--no-env-file", fileURLToPath(new URL(helper, import.meta.url))],
      { cwd: fixture.work, env: fixture.env, stdin: "ignore", stdout: "pipe", stderr: "pipe" });
    const stdout = new Response(child.stdout).text(), stderr = new Response(child.stderr).text();
    try {
      const code = await Promise.race([child.exited, new Promise<"ceiling">(resolve => {
        timer = setTimeout(() => resolve("ceiling"), 6500);
      })]);
      const elapsed = performance.now() - started;
      if (code === "ceiling") child.kill();
      await child.exited;
      return { code, elapsed, stdout: await stdout, stderr: await stderr };
    } finally {
      clearTimeout(timer);
      if (child.exitCode === null && child.signalCode === null) child.kill();
      await child.exited;
    }
  } finally { fixture.dispose(); }
}
