import { expect, test } from "bun:test";
import { act } from "react";
import { testRender } from "@opentui/react/test-utils";
import { GovernancePane } from "../src/tui/panes/GovernancePane";
import { SessionControl } from "../src/tui/live/session-control";
import { clientSnapshotToProjection } from "../src/tui/live/projection";
import { paneClient, paneSnapshot } from "../../../test/phase3b/pane-client";

for (const [name, connected, title, word] of [
  ["A disconnected governance pane displays its control word", false, "NOT CONNECTED", "CLOSE SENT"],
  ["An unknown connection displays its governance control word", null, "UNKNOWN", "NO RESULT"],
] as const) {
  test(name, async () => {
    const projection = { ...clientSnapshotToProjection(paneSnapshot()), connected };
    const view = await testRender(<GovernancePane active state={projection} controlWord={word} />, { width: 80, height: 10 });
    try {
      await view.flush();
      const frame = view.captureCharFrame();
      expect(frame).toContain("GOVERNANCE | " + title);
      expect(frame).toContain(word);
    } finally {
      await act(async () => { view.renderer.destroy(); });
    }
  });
}

test("A confirmed close sends the fixed operator reason", async () => {
  const fixture = paneClient();
  const received = Promise.withResolvers<void>();
  const control = new SessionControl({
    getSnapshot: fixture.client.getSnapshot,
    async request(command) {
      const result = await fixture.client.request(command);
      received.resolve();
      return result;
    },
  });
  try {
    control.key("c");
    expect(fixture.commands).toHaveLength(0);
    control.key("\r");
    await received.promise;
    expect(fixture.commands).toHaveLength(1);
    expect(fixture.commands[0]).toMatchObject({ kind: "session_close", reason: "Operator confirmed session control." });
  } finally {
    fixture.close();
  }
});
