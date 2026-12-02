import type { BrokerClient, BrokerCommand } from "@madventures/broker";
import { createInProcessBrokerClient } from "../../packages/broker/src/in-process-client";
import { transcript } from "./h3-fixture";
import { openTransport } from "./transport";

export async function observePtyRefusal(directory: string) {
  const runtime = await openTransport("claude-code");
  const { hosts, adapters, broker, ledger } = runtime.build.state;
  const other = createInProcessBrokerClient(broker!, { kind: "founder_tui" });
  const frames: string[] = [];
  const restore = hosts.map(({ handle }) => {
    const send = handle.send;
    handle.send = frame => { frames.push(frame.kind); send(frame); };
    return () => { handle.send = send; };
  });
  try {
    async function request(client: BrokerClient, id: string, sessionId = runtime.sessionId) {
      const command: BrokerCommand = { kind: "pty_terminate", commandId: id, sessionId,
        executionId: runtime.writer.execution_id, reason: "founder_request" };
      const before = ledger!.readAfter(0);
      const phaseBefore = (await client.getSnapshot()).phase;
      const start = frames.length;
      const result = await client.request(command);
      const after = ledger!.readAfter(0);
      return { id, result, frames: frames.slice(start), rowsBefore: before.length, rowsAfter: after.length,
        sameRows: JSON.stringify(before) === JSON.stringify(after), phaseBefore, phaseAfter: (await client.getSnapshot()).phase };
    }
    const adapter = adapters.find(resource => resource.executionId === runtime.writer.execution_id)!;
    const legal = [await request(runtime.client, "live-founder"), await request(adapter.client, "live-execution"),
      await request(other, "in-process-founder")];
    const mismatch = await request(runtime.client, "wrong-session", "other-offline-session");
    await broker!.founderClose("offline-close");
    const closed = await request(runtime.client, "closed-session");
    return transcript(directory, "pty-refusal.json", { legal, mismatch, closed });
  } finally {
    for (const reset of restore) reset();
    try { await other.close(); } finally { await runtime.close(); }
  }
}
