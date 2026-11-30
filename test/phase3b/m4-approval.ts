import { openTransport } from "./transport";

export async function observeApprovalResolution() {
  const runtime = await openTransport("claude-code");
  try {
    const before = await runtime.client.getSnapshot();
    const command = { kind: "approval_resolve", commandId: crypto.randomUUID(),
      sessionId: before.sessionId, approvalId: "offline-missing-approval", decision: "reject" } as const;
    const legal = await runtime.client.request(command);
    const after = await runtime.client.getSnapshot();
    const wrongSession = await runtime.client.request({ ...command, commandId: crypto.randomUUID(), sessionId: "other-session" });
    const final = await runtime.client.getSnapshot();
    return { pending: before.pendingApprovals.length, legal: legal.ok ? "ok" : legal.error,
      wrongSession: wrongSession.ok ? "ok" : wrongSession.error, rows: [before, after, final].map(s => s.ledgerSeq),
      heads: [before, after, final].map(s => s.eventLog.at(-1)?.hash), phase: final.phase };
  } finally {
    if ((await runtime.client.getSnapshot()).phase === "paused") await runtime.build.state.broker!.resume("fixture-cleanup");
    await runtime.close();
  }
}
