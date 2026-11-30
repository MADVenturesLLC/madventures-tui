import { readFileSync, writeFileSync } from "node:fs";
import { join } from "node:path";
import { parseTaskEnvelope, sha256CanonicalSync } from "@madventures/protocol";
import { composeLiveSession, createStartAttesters } from "../../apps/madbridge/src/tui/live/composition";
import { runLiveTransactionalBuild, runPurePreflight } from "../../packages/supervisor/src/index";
import type { Surface } from "./end-stand-in";
import type { MonitorFault } from "./m4-stand-in";
import { prepareM2 } from "./m2-offline";
import { closeOfflineBuild } from "./offline";
import { observed } from "./transport";

function prepareMonitor(surface: Surface, fault: MonitorFault) {
  const f = prepareM2(surface, false, "Founder close");
  try {
    writeFileSync(join(f.root, "m4-monitor.json"), JSON.stringify({ surface, fault }));
    writeFileSync(join(f.root, "m4-action-trace"), "");
    writeFileSync(join(f.bin, "end-stand-in.ts"), readFileSync(new URL("./end-stand-in.ts", import.meta.url)));
    const script = readFileSync(new URL("./m4-stand-in.ts", import.meta.url));
    for (const execution of f.plan.executions) writeFileSync(execution.executablePath + ".launch.ts", script);
    const { envelope_hash: _hash, ...base } = f.envelope;
    const writer = base.executions.find(execution => execution.surface === surface)!;
    const body = { ...base, initial_writer: writer.execution_id };
    const envelope = parseTaskEnvelope({ ...body, envelope_hash: sha256CanonicalSync(body) });
    return { ...f, envelope, writer };
  } catch (error) { f.dispose(); throw error; }
}

export async function observeUnactivated(surface: Surface, fault: "silence" | "failed attestation") {
  const f = prepareMonitor(surface, fault);
  try {
    let presented = false;
    const result = await composeLiveSession({ ...f.start, envelope: f.envelope, present() { presented = true; } });
    if (result.exitCode === 0) await result.close();
    return { surface, fault, presented, code: result.exitCode, component: result.exitCode === 1 ? result.component : "",
      detail: result.exitCode === 1 ? result.detail : "", requested: readFileSync(join(f.root, "m4-action-trace"), "utf8")
        .split("\n").includes(surface + " attestation request") };
  } finally { f.dispose(); }
}

export async function observeMonitor(surface: Surface, fault: MonitorFault, awaitFailure = false) {
  const f = prepareMonitor(surface, fault);
  try {
    const preflight = await runPurePreflight({ ...f.input, envelope: { ...f.envelope } });
    if (!preflight.ok) throw new Error("Offline monitor preflight " + preflight.failure);
    const installed = createStartAttesters();
    const failures: string[] = [];
    const order: string[] = [];
    let forwarded = false;
    const build = await runLiveTransactionalBuild({ sessionId: "offline-monitor", envelope: f.envelope,
      plan: preflight.plan, signal: f.input.signal, attesterFor: name => {
        const attest = installed(name);
        if (!attest || name !== surface) return attest;
        return input => attest({ ...input, reportFailure(cause) {
          order.push("parser failure");
          failures.push(cause);
          input.reportFailure(cause);
        }, async onOutput(bytes) {
          order.push("forward bytes");
          await input.onOutput?.(bytes);
          forwarded = true;
        } });
      } });
    try {
      if (!build.ok) throw new Error("Offline monitor build " + build.detail);
      const client = build.state.client!;
      const active = await client.getSnapshot();
      const submit = (text: string) => client.request({ kind: "pty_input", commandId: crypto.randomUUID(),
        sessionId: active.sessionId, executionId: f.writer.execution_id, fencingToken: active.fencingToken!,
        bytes: new TextEncoder().encode(JSON.stringify({ type: "user", message: { role: "user", content: text } }) + "\n") });
      await submit("offline request");
      await observed(() => forwarded && (!awaitFailure || failures.length > 0));
      if (failures.length) await observed(async () => (await client.getSnapshot()).phase === "closed");
      const final = await client.getSnapshot();
      const cause = failures[0] ?? "";
      const monitorOrder = [...order];
      const tool = await submit("offline tool");
      if (tool.ok) await observed(() => readFileSync(join(f.root, "m4-action-trace"), "utf8").includes("tool ran"));
      const events = build.state.ledger!.readAfter(0).map(row => JSON.parse(row.event_json));
      const interrupted = events.find(row => row.event_type === "session_interrupted");
      const trace = readFileSync(join(f.root, "m4-action-trace"), "utf8").trim().split("\n");
      return { surface, fault, active: active.phase, final: final.phase, cause, trace, monitorOrder,
        reason: interrupted?.reason_code ?? "", execution: interrupted?.payload?.reported_by_execution_id ?? "",
        writer: f.writer.execution_id, toolAccepted: tool.ok, toolRan: trace.includes(surface + " tool ran") };
    } finally { await closeOfflineBuild(build); }
  } finally { f.dispose(); }
}
