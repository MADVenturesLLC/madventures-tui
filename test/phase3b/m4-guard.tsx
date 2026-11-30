import { act } from "react";
import type { BrokerCommand } from "@madventures/broker";
import type { PaneClient } from "../../apps/madbridge/src/tui/App";
import { controlView, founderPane } from "./m4-view";
import { paneClient, paneSnapshot } from "./pane-client";
import { openTransport } from "./transport";

const catalog = async () => ({ status: "ok" as const,
  models: [{ selector: "offline/model", name: "Offline model", provider: "offline" }] });
const fingerprint = paneSnapshot().repositoryFingerprint;
const approval = { id: "offline-approval", taskId: "offline-task", type: "synthetic", actor: "offline", scope: "offline",
  repositoryFingerprint: fingerprint, timestamp: "2026-11-29T00:00:00Z", state: "pending" as const };
const incident = { id: "offline-incident", reason: "offline incident", severity: "high" as const, timestamp: approval.timestamp };

async function exerciseLocal(client: PaneClient, commands: BrokerCommand[]) {
  const resolutions: string[] = [];
  const view = await controlView({ client, catalogLoader: catalog, onApprovalResolve: event => resolutions.push(event.resolution) });
  try {
    const initial = commands.length;
    let decision = false;
    const note = () => { decision ||= view.captureCharFrame().includes("FOUNDER DECISION ("); };
    note();
    const seats = [];
    for (const key of ["2", "3", "1"]) {
      await view.key(key, true);
      note();
      seats.push(commands.length - initial);
      for (const resolve of ["y", "n"]) { await view.key(resolve, true); note(); }
    }
    await view.key("p", false, true);
    const pickerOpened = view.captureCharFrame().includes("MODEL PICKER");
    await view.key("RETURN");
    note();
    const frame = view.captureCharFrame();
    return { seats, requests: commands.slice(initial).map(command => command.kind), resolutions, decision, pickerOpened,
      pickerClosed: !frame.includes("MODEL PICKER"), pinned: frame.includes("offline/model") };
  } finally { await view.close(); }
}

export async function founderLocalControls() {
  // Seats focus Claude or governance. Keeping the writer on the second
  // surface makes any actual request from a seat or modal observable.
  const t = await openTransport("madv-surface");
  try {
    const commands: BrokerCommand[] = [];
    return await exerciseLocal(founderPane(t.client, commands), commands);
  } finally { await t.close(); }
}

export async function noApprovalControls() {
  const fixture = paneClient(paneSnapshot({ activeWriterExecutionId: "reviewer" }));
  try { return await exerciseLocal(fixture.client, fixture.commands); }
  finally { fixture.close(); }
}

export async function pendingControls(interrupt: boolean, decisionKey: "y" | "n" = "y") {
  const snapshot = paneSnapshot({ activeWriterExecutionId: "reviewer", pendingApprovals: [approval] });
  const fixture = paneClient(snapshot);
  const resolutions: string[] = [];
  const view = await controlView({ client: fixture.client, onApprovalResolve: event => resolutions.push(event.resolution) });
  try {
    const outside = [];
    for (const key of ["1", "4", "5"]) {
      await view.key(key, true);
      const count = fixture.commands.length;
      const visible = view.captureCharFrame().includes("FOCUS GOV TO DECIDE");
      for (const resolve of ["y", "n"]) await view.key(resolve, true);
      outside.push({ visible, resolutions: resolutions.length, requests: fixture.commands.length - count });
    }
    await view.key("3", true);
    const armed = view.captureCharFrame().includes("FOUNDER DECISION (");
    if (interrupt) {
      await act(async () => fixture.setSnapshot({ ...snapshot, incident }));
      await view.flush();
    }
    const frame = view.captureCharFrame();
    const count = fixture.commands.length;
    await view.key(decisionKey, true);
    await view.key(decisionKey === "y" ? "n" : "y", true);
    return { outside, armed, decision: frame.includes("FOUNDER DECISION ("), incident: frame.includes("SESSION INTERRUPTED"),
      resolutionRequests: fixture.commands.slice(count).map(command => command.kind), resolutions };
  } finally { await view.close(); fixture.close(); }
}
