import { parseSurfaceId } from "@madventures/protocol";
import type { PtyHostHandle } from "../../packages/broker/src/pty-host-supervisor";
import type { PartialBuildState } from "../../packages/supervisor/src/build";
import { closeActive } from "../../apps/madbridge/src/tui/live/composition";
import { privateBroker } from "./h3-broker";
import { privateFixture } from "./h3-fixture";

export async function observeInterruptedClose(mode: "completes" | "stalls") {
  const fixture = privateFixture();
  const entered = Promise.withResolvers<void>();
  const termination = Promise.withResolvers<void>();
  const order: string[] = [];
  let timer: ReturnType<typeof setTimeout> | undefined;
  try {
    const { ledger, broker, client } = await privateBroker(fixture.root, () => {
      entered.resolve();
      return termination.promise;
    });
    const append = ledger.append.bind(ledger);
    ledger.append = event => {
      const row = append(event);
      if (event.event_type === "session_closed") order.push("session_closed");
      return row;
    };
    const closeLedger = ledger.close.bind(ledger);
    let ledgerReleased = false;
    ledger.close = () => {
      order.push("ledger");
      closeLedger();
      ledgerReleased = true;
      // Let cleanup finish even if a break releases the ledger before polling.
      if (mode === "completes") termination.resolve();
    };
    let drained = false, subsequentReads = 0;
    const handle: PtyHostHandle = {
      get hostPid(): number { throw new Error("Fact drain has no process identity"); },
      async *facts() { drained = true; },
      send() { throw new Error("Unexpected frame"); },
      closeStdin() { throw new Error("Unexpected host close"); },
      killPgid() { throw new Error("Unexpected group signal"); },
    };
    const state: PartialBuildState = {
      sessionId: "offline-close", completedSteps: [], resources: [], storage: null, ledgerPath: null,
      ledger, sessionOpenRow: null, broker,
      client: {
        ...client,
        async getSnapshot() {
          const snapshot = await client.getSnapshot();
          if (drained && mode === "completes" && ++subsequentReads === 2) termination.resolve();
          return snapshot;
        },
        async close() { order.push("client"); await client.close(); },
      },
      lifelines: [], hosts: [{ executionId: "builder", get hostPid(): number { return handle.hostPid; }, handle }],
      children: [], reattestations: [], fencingToken: null, fencingTokenRow: null, fencingTokenIssued: false,
      sessionActivatedRow: null, adapters: ["builder", "reviewer"].map(executionId => ({
        executionId, surface: parseSurfaceId(executionId === "builder" ? "claude-code" : "madv-surface"),
        client, host: handle, async disconnect() { order.push(executionId); },
      })),
    };
    const interruption = broker.interrupt("child_failure", "Synthetic interruption.", "high", "incident", null, null)
      .then(() => {}, () => {});
    try {
      await Promise.race([entered.promise, interruption.then(() => {
        throw new Error("Interruption ended before entering the terminator");
      })]);
      const started = performance.now();
      const completion = closeActive(state).then(() => "returned", (error: Error) => error.message);
      const outcome = await Promise.race([completion, new Promise<"ceiling">(resolve => {
        timer = setTimeout(() => resolve("ceiling"), 6500);
      })]);
      const observation = { outcome, elapsed: performance.now() - started, order: [...order] };
      // Finish a deliberately stalled interruption only after recording the close outcome.
      if (ledgerReleased) termination.reject(new Error("Synthetic cleanup refusal."));
      else termination.resolve();
      await completion;
      return observation;
    } finally {
      termination.resolve();
      await interruption;
      await client.close();
      if (!ledgerReleased) closeLedger();
    }
  } finally {
    clearTimeout(timer);
    fixture.dispose();
  }
}
