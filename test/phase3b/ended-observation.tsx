import { testRender } from "@opentui/react/test-utils";
import { act, type ReactNode } from "react";
import type { BrokerClient, BrokerSnapshot as Source } from "@madventures/broker";
import { subscribeToClient } from "../../apps/madbridge/src/tui/live/subscribe";
import { StatusBar } from "../../apps/madbridge/src/tui/components/StatusBar";
import { DockStrip } from "../../apps/madbridge/src/tui/components/DockStrip";
import { ClaudePane } from "../../apps/madbridge/src/tui/panes/ClaudePane";
import { MadvSurfacePane } from "../../apps/madbridge/src/tui/panes/AntigravityPane";
import { GovernancePane } from "../../apps/madbridge/src/tui/panes/GovernancePane";
import type { BrokerSnapshot } from "../../apps/madbridge/src/tui/types";
import { paneSnapshot } from "./pane-client";
import { fingerprint } from "./snapshot-input";

export function ownedSource(): Source {
  return paneSnapshot({ ownershipState: { kind: "owned", executionId: "builder",
    worktreeId: "offline", fencingToken: 17, repositoryFingerprint: fingerprint } });
}

export function snapshotReader(read: () => Promise<Source>): BrokerClient {
  function unused(): never { throw new Error("unused synthetic operation"); }
  return { getSnapshot: read, async *output() {}, async *snapshots() {},
    close: unused, publish: unused, request: unused };
}

export async function rendered(node: ReactNode, width = 180): Promise<string> {
  const view = await testRender(node, { width, height: 40 });
  try {
    await view.flush();
    return view.captureCharFrame().split("\n").map(row => row.trimEnd()).filter(Boolean).join("\n");
  } finally { await act(async () => { view.renderer.destroy(); }); }
}

export async function authorityRows(state: BrokerSnapshot) {
  const status = (width: number) => rendered(<StatusBar state={state} connected={state.connected} focus="claude" />, width);
  return {
    status: await status(180), compact: await status(60),
    governance: await rendered(<GovernancePane active state={state} />),
    claude: await rendered(<ClaudePane active state={state} ptyOutput="" />),
    madv: await rendered(<MadvSurfacePane active state={state} ptyOutput="" />),
    claudeDock: await rendered(<DockStrip surface="claude-code" state={state} ptyOutput="" />),
    madvDock: await rendered(<DockStrip surface="madv-surface" state={state} ptyOutput="" />),
  };
}

export async function endedObservation(end: "failed read" | "closed client") {
  const first = ownedSource();
  let reads = 0;
  const source = snapshotReader(async () => {
    if (++reads === 1) return first;
    if (end === "failed read") throw new Error("synthetic refusal");
    return { ...first, connected: false, phase: "closed" };
  });
  const ended = Promise.withResolvers<BrokerSnapshot>();
  const off = subscribeToClient(source)(state => { if (state.connected === false) ended.resolve(state); });
  try {
    const projection = await ended.promise;
    return { end, reads, projection, rows: await authorityRows(projection) };
  } finally { off(); }
}
