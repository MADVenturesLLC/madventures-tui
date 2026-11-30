import { expect, test } from "bun:test";
import { act } from "react";
import type { BrokerErrorCode, BrokerResult } from "@madventures/broker";
import { observeControlResults } from "./m4-results";
import { controlView, sessionCommands } from "./m4-view";
import { paneClient } from "./pane-client";

const hint = "p pause | r resume | c close";
test("Confirmed controls change broker phase and appear in the Event Log", async () => {
  const phases = ["paused", "paused", "active", "closed"];
  const kinds = ["session_pause", "session_close", "session_resume", "session_close"];
  const results = ["ok", "session_not_writable", "ok", "ok"];
  const rows = [
    ["session_paused"],
    ["session_paused"],
    ["session_resumed", "session_paused"],
    ["session_closed", "fencing_token_invalidated", "session_closing", "session_resumed", "session_paused"],
  ];
  await observeControlResults((step, index) => {
    expect(step.kind).toBe(kinds[index]!);
    expect(step.phase).toBe(phases[index]!);
    expect(step.result).toBe(results[index]!);
    expect(step.controlText).toBe(index === 1 ? "SESSION NOT WRITABLE" : hint);
    expect(step.requests).toBe(index + 1);
    expect(step.eventRows).toEqual(rows[index]!);
  });
}, 20000);

test("Pending, refused and rejected controls show their outcomes without retry", async () => {
  const fixture = paneClient();
  const request = fixture.client.request;
  let held = Promise.withResolvers<BrokerResult>();
  fixture.client.request = command => {
    const result = request(command);
    return command.kind.startsWith("session_") ? held.promise : result;
  };
  const view = await controlView({ client: fixture.client });
  const cases: readonly (BrokerErrorCode | "reject" | "ok")[] = [
    "incident_active", "unauthorized", "session_mismatch", "session_not_writable", "reject", "ok",
    "invalid_command", "execution_not_found", "identity_mismatch", "stale_fencing_token", "invalid_dimensions",
    "approval_not_pending", "reconciliation_required", "host_unavailable", "ledger_write_failed", "invariant_failure",
  ];
  try {
    await view.key("3", true);
    for (const [index, outcome] of cases.entries()) {
      held = Promise.withResolvers<BrokerResult>();
      const verb = ["pause", "resume", "close"][index % 3]!;
      const before = sessionCommands(fixture.commands).length;
      await view.key(verb[0]!);
      await view.key("RETURN");
      expect(view.captureCharFrame().includes(verb.toUpperCase() + " SENT")).toBe(true);
      const commandId = sessionCommands(fixture.commands).at(-1)!.commandId;
      await act(async () => {
        if (outcome === "reject") held.reject(new Error("synthetic request rejection"));
        else if (outcome === "ok") held.resolve({ ok: true, commandId, acceptedSnapshotSeq: 1 });
        else held.resolve({ ok: false, commandId, error: outcome, detail: "synthetic refusal" });
      });
      await view.flush();
      expect(sessionCommands(fixture.commands).length - before).toBe(1);
      const word = outcome === "reject" ? "NO RESULT" : outcome === "ok" ? hint : outcome.replaceAll("_", " ").toUpperCase();
      const frame = view.captureCharFrame();
      expect(frame.includes(word)).toBe(true);
      expect(frame.includes(verb.toUpperCase() + " SENT")).toBe(false);
      if (outcome !== "ok") expect(frame.includes(hint)).toBe(false);
    }
  } finally { await view.close(); fixture.close(); }
});
