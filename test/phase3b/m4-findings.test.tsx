import { expect, test } from "bun:test";
import { readdirSync } from "node:fs";
import { PaneLine } from "../../apps/madbridge/src/tui/live/line-buffer";
import { PaneRetention, MAX_PANE_LINES } from "../../apps/madbridge/src/tui/live/retention";
import { clientSnapshotToProjection } from "../../apps/madbridge/src/tui/live/projection";
import { reachableFromCli, observeSerializedCommands } from "./m4-finding-helpers";
import { observeMonitor } from "./m4-runtime";
import { controlView } from "./m4-view";
import { paneClient, paneSnapshot } from "./pane-client";

test("A connected client isolates every focus from the legacy byte callback", async () => {
  const fixture = paneClient();
  const bytes: string[] = [];
  const view = await controlView({ client: fixture.client, onPtyWrite: value => bytes.push(value) });
  try {
    for (const focus of ["1", "4", "3", "5"]) {
      await view.key(focus, true);
      for (const key of ["a", "RETURN", "p", "ESCAPE"]) await view.key(key);
      expect(bytes).toEqual([]);
    }
  } finally { await view.close(); fixture.close(); }
});

test("Only the candidate live TUI modules are reachable from the command entry point", () => {
  const visited = new Set(reachableFromCli());
  expect(visited.has("apps/madbridge/src/commands/start.ts")).toBe(true);
  const directory = "apps/madbridge/src/tui/live/";
  const modules = readdirSync(new URL("../../" + directory, import.meta.url)).map(name => directory + name);
  expect(modules.filter(module => visited.has(module)).sort()).toEqual([
    "composition.ts", "line-buffer.ts", "managed-settings.ts", "present.tsx", "projection.ts",
    "retention.ts", "session-control.ts", "settings-sources.ts", "subscribe.ts",
  ].map(name => directory + name));
});

test("Both monitors parse the output fact before forwarding its bytes", async () => {
  const observations = [];
  for (const surface of ["claude-code", "madv-surface"] as const) observations.push(await observeMonitor(surface, "different model", true));
  expect(observations.map(step => step.cause)).toEqual(["identity_mismatch", "identity_mismatch"]);
  expect(observations.map(step => step.monitorOrder)).toEqual([
    ["parser failure", "forward bytes"], ["parser failure", "forward bytes"],
  ]);
}, 20000);

test("A lone carriage return separates retained lines across frames", () => {
  const retention = new PaneRetention();
  const encode = new TextEncoder();
  retention.append(encode.encode("oldest\r"));
  const tail = "r\r".repeat(MAX_PANE_LINES - 1) + "last";
  retention.append(encode.encode(tail));
  expect(retention.retainedBytes).toBe(encode.encode(tail).length);
  expect(retention.text() === tail).toBe(true);
});

test("Disconnected edits and resizes ignore a retained token and show liveness", async () => {
  for (const connected of [false, null] as const) {
    for (const resize of [false, true]) {
      const fixture = paneClient(paneSnapshot({ connected }));
      try {
        const editor = new PaneLine("claude-code", fixture.client);
        const word = Promise.withResolvers<string>();
        const unsubscribe = editor.subscribe(() => word.resolve(editor.status()));
        try {
          if (resize) editor.resize(80, 24, () => true);
          else { editor.edit("x"); editor.edit("\r"); }
          expect(await word.promise).toBe(connected === false ? "STREAM ENDED" : "NO CONNECTION");
          expect(fixture.commands).toEqual([]);
        } finally { unsubscribe(); }
      } finally { fixture.close(); }
    }
  }
});

test("Concurrent commands for one host serialize at its acknowledgement", async () => {
  const step = await observeSerializedCommands();
  expect(step.beforeRelease).toEqual(["first"]);
  expect(step.accepted).toEqual([true, true]);
  expect(step.writes).toEqual(["first", "second"]);
  expect(step.seenAcks).toBe(2);
  expect(step.order).toEqual(["write first", "answer 1", "write second", "answer 2"]);
}, 20000);

test("Ended non-owned projections show no current owner, writer or token", async () => {
  const base = clientSnapshotToProjection(paneSnapshot({ connected: false }));
  for (const ownershipState of ["free", "transfer-requested", "sender-released", "receiver-validating", "rejected", null] as const) {
    const view = await controlView({ subscribe: listener => {
      listener({ ...base, ownershipState, activeWriter: "offline-writer", fencingToken: 741 });
      return () => {};
    } });
    try {
      await view.key("3", true);
      const grid = view.captureCharFrame();
      expect(grid.includes("writer STREAM ENDED")).toBe(true);
      expect(grid.includes("Writer / Token / Ownership: STREAM ENDED")).toBe(true);
      expect(grid.includes("offline-writer")).toBe(false);
      expect(grid.includes("741")).toBe(false);
    } finally { await view.close(); }
  }
}, 20000);
