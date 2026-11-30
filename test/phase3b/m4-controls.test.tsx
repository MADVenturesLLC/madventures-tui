import { expect, test } from "bun:test";
import { act } from "react";
import type { BrokerCommand, BrokerResult } from "@madventures/broker";
import { controlView, founderPane, sessionCommands } from "./m4-view";
import { paneClient, paneSnapshot } from "./pane-client";
import { openTransport } from "./transport";

test("Governance selects, replaces, cancels and confirms one control", async () => {
  const f = paneClient();
  const v = await controlView({ client: f.client });
  const sent = () => sessionCommands(f.commands);
  try {
    await v.key("3", true);
    await v.key("RETURN");
    expect(sent()).toHaveLength(0);
    for (const cancel of ["ESCAPE", "x"]) {
      await v.key("c");
      expect(sent()).toHaveLength(0);
      expect(v.captureCharFrame()).toContain("CLOSE — Enter to send, Esc to cancel");
      await v.key(cancel);
      await v.key("RETURN");
      expect(sent()).toHaveLength(0);
    }
    for (const [key, verb] of [["p", "pause"], ["r", "resume"], ["c", "close"]] as const) {
      const before = sent().length;
      await v.key(key === "p" ? "c" : "p");
      await v.key(key);
      const selection = v.captureCharFrame();
      expect(sent()).toHaveLength(before);
      await v.key("RETURN");
      expect(sent()).toHaveLength(before + 1);
      expect(sent()[before]).toMatchObject({ kind: "session_" + verb, sessionId: "offline-panes" });
      expect(selection).toContain(verb.toUpperCase() + " — Enter to send, Esc to cancel");
      await v.key("RETURN");
      expect(sent()).toHaveLength(before + 1);
    }
    expect(new Set(sent().map(command => command.commandId)).size).toBe(3);
  } finally { await v.close(); f.close(); }
});

test("Leaving governance cancels selection and other panes send no control", async () => {
  const f = paneClient();
  const v = await controlView({ client: f.client });
  try {
    for (const focus of ["1", "4", "5"]) {
      await v.key("3", true);
      await v.key("p");
      await v.key(focus, true);
      await v.key("3", true);
      await v.key("RETURN");
      expect(sessionCommands(f.commands)).toHaveLength(0);
      await v.key(focus, true);
      for (const key of ["p", "r", "c"]) {
        await v.key(key);
        await v.key("RETURN");
      }
      expect(sessionCommands(f.commands)).toHaveLength(0);
    }
  } finally { await v.close(); f.close(); }
});

test("Without a client governance preserves the legacy bytes", async () => {
  const bytes: string[] = [];
  const v = await controlView({ onPtyWrite: data => { bytes.push(data); } });
  try {
    await v.key("3", true);
    for (const key of ["p", "r", "c", "RETURN", "x", "ESCAPE"]) await v.key(key);
    expect(bytes).toEqual(["p", "r", "c", "\r", "x", "\x1b"]);
  } finally { await v.close(); }
});

test("Confirmation reads the current session and sends one real founder command", async () => {
  const t = await openTransport("claude-code");
  try {
    const commands: BrokerCommand[] = [];
    const v = await controlView({ client: founderPane(t.client, commands) });
    try {
      await v.key("3", true);
      await v.key("p");
      await v.key("RETURN");
      const sent = sessionCommands(commands);
      expect(sent).toHaveLength(1);
      expect(sent[0]).toMatchObject({ kind: "session_pause", sessionId: t.sessionId,
        reason: "Operator confirmed session control." });
      expect(sent[0]!.commandId.length).toBeGreaterThan(0);
      expect((await t.client.getSnapshot()).phase).toBe("paused");
    } finally { await v.close(); }
  } finally {
    if ((await t.client.getSnapshot()).phase === "paused") await t.build.state.broker!.resume("fixture-cleanup");
    await t.close();
  }
  const f = paneClient();
  const v = await controlView({ client: f.client });
  try {
    await v.key("3", true);
    await v.key("p");
    await act(async () => f.setSnapshot(paneSnapshot({ sessionId: "confirmation-session" })));
    await v.key("RETURN");
    expect(sessionCommands(f.commands)[0]?.sessionId).toBe("confirmation-session");
  } finally { await v.close(); f.close(); }
}, 20000);

test("Failed and disconnected confirmation reads send nothing and show their status", async () => {
  const f = paneClient();
  const v = await controlView({ client: f.client }, 78);
  try {
    await v.key("3", true);
    for (const state of ["throw", false, null] as const) {
      const word = state === "throw" ? "HOST UNAVAILABLE" : state === false ? "STREAM ENDED" : "NO CONNECTION";
      f.client.getSnapshot = async () => {
        if (state === "throw") throw new Error("synthetic read failure");
        return paneSnapshot({ connected: state });
      };
      await v.key("p");
      await v.key("RETURN");
      expect(sessionCommands(f.commands)).toHaveLength(0);
      expect(v.captureCharFrame()).toContain(word);
    }
  } finally { await v.close(); f.close(); }
});

test("An outstanding confirmation ignores further controls", async () => {
  const f = paneClient();
  const held = Promise.withResolvers<BrokerResult>();
  const request = f.client.request;
  f.client.request = command => {
    const result = request(command);
    return command.kind.startsWith("session_") ? held.promise : result;
  };
  const v = await controlView({ client: f.client });
  try {
    await v.key("3", true);
    await v.key("p");
    await v.key("RETURN");
    for (const key of ["c", "RETURN", "r", "RETURN", "p"]) await v.key(key);
    expect(sessionCommands(f.commands)).toHaveLength(1);
    await act(async () => held.resolve({ ok: true, commandId: "synthetic", acceptedSnapshotSeq: 1 }));
    await v.key("RETURN");
    expect(sessionCommands(f.commands)).toHaveLength(1);
  } finally { await v.close(); f.close(); }
});
