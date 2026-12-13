import { setImmediate as nextTurn } from "node:timers/promises";
import { parseSurfaceId } from "@madventures/protocol";
import type { PtyHostHandle } from "../../packages/broker/src/pty-host-supervisor";
import type { PartialBuildState } from "../../packages/supervisor/src/build";
import { closeActive } from "../../apps/madbridge/src/tui/live/composition";
import { privateBroker } from "./h3-broker";
import { privateFixture } from "./h3-fixture";

export const M6_CLOSE_CEILING_MS = 6500;

export async function observeAllHostDrains(failureSource: "stream" | "adapter" = "stream") {
  const fixture = privateFixture();
  const rejectPeer = Promise.withResolvers<void>();
  const releasePeer = Promise.withResolvers<void>();
  const entered = Promise.withResolvers<void>();
  const failure = new Error(failureSource === "stream"
    ? "Synthetic host fact stream failure."
    : "Synthetic adapter disconnect failure.");
  const order: string[] = [];
  let timer: ReturnType<typeof setTimeout> | undefined;
  try {
    const { ledger, broker, client } = await privateBroker(fixture.root, async () => {});
    const closeLedger = ledger.close.bind(ledger);
    let ledgerClosed = false;
    ledger.close = () => {
      order.push("ledger");
      closeLedger();
      ledgerClosed = true;
    };

    const makeHost = (facts: PtyHostHandle["facts"]): PtyHostHandle => ({
      get hostPid(): never { throw new Error("Synthetic stream has no process identity"); },
      facts,
      send() { throw new Error("Unexpected host command"); },
      closeStdin() { throw new Error("Unexpected host close"); },
      killPgid() { throw new Error("Unexpected group signal"); },
    });
    const failedHost = makeHost(async function* () {
      await rejectPeer.promise;
      order.push(failureSource === "stream" ? "stream rejected" : "stream settled");
      if (failureSource === "stream") throw failure;
    });
    const openHost = makeHost(async function* () {
      entered.resolve();
      await releasePeer.promise;
      order.push("peer settled");
    });
    const state: PartialBuildState = {
      sessionId: "offline-close",
      completedSteps: [], resources: [], storage: null, ledgerPath: null,
      ledger, sessionOpenRow: null, broker,
      client: { ...client, async close() { order.push("client"); await client.close(); } },
      lifelines: [], children: [], reattestations: [],
      fencingToken: null, fencingTokenRow: null, fencingTokenIssued: false, sessionActivatedRow: null,
      hosts: [
        { executionId: "builder", get hostPid() { return failedHost.hostPid; }, handle: failedHost },
        { executionId: "reviewer", get hostPid() { return openHost.hostPid; }, handle: openHost },
      ],
      adapters: [
        {
          executionId: "builder", surface: parseSurfaceId("claude-code"), client, host: failedHost,
          async disconnect() {
            order.push("builder adapter");
            if (failureSource === "adapter") throw failure;
          },
        },
        {
          executionId: "reviewer", surface: parseSurfaceId("madv-surface"), client, host: openHost,
          async disconnect() { order.push("reviewer adapter"); },
        },
      ],
    };

    const completion = closeActive(state).then(
      () => "returned",
      (reason: unknown) => reason === failure ? failure.message : "unexpected rejection",
    );
    const ceiling = new Promise<"ceiling">(resolve => {
      timer = setTimeout(() => resolve("ceiling"), M6_CLOSE_CEILING_MS);
    });
    try {
      const ready = await Promise.race([entered.promise.then(() => true), completion, ceiling]);
      if (ready !== true) return { outcome: ready, beforePeerSettled: [...order], order: [...order] };
      rejectPeer.resolve();
      await nextTurn();
      const beforePeerSettled = [...order];
      releasePeer.resolve();
      const outcome = await Promise.race([completion, ceiling]);
      return { outcome, beforePeerSettled, order: [...order] };
    } finally {
      releasePeer.resolve();
      rejectPeer.resolve();
      await client.close();
      if (!ledgerClosed) closeLedger();
    }
  } finally {
    clearTimeout(timer);
    fixture.dispose();
  }
}
