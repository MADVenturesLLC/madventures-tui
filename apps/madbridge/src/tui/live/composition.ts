import { scheduler } from "node:timers/promises";
import type { BrokerClient } from "@madventures/broker";
import { parseTaskEnvelope, type TaskEnvelopeV1 } from "@madventures/protocol";
import { attestClaudeSession } from "@madventures/adapter-claude-code";
import { attestMadvSession } from "../../../../../packages/adapter-madv-surface/src/index";
import { rollbackBuild, runLiveTransactionalBuild, runPurePreflight, type LiveBuildInput,
  type BuildFailureCode, type PartialBuildState, type PreflightFailure, type PreflightInput } from "../../../../../packages/supervisor/src/index";
import { settingsSources } from "./settings-sources";

interface Start {
  envelope: TaskEnvelopeV1;
  preflight: Omit<PreflightInput, "envelope" | "settingsSources">;
  workingDirectory: string;
  configFolder: string;
  managedFolder?: string;
  present(client: BrokerClient): void | Promise<void>;
}
const sharedCauses = ["child_exited", "host_exited", "auth_failed", "identity_mismatch", "attestation_deadline",
  "attestation_cancelled", "attestation_tool_call", "attestation_round_trips", "attestation_budget_exhausted"] as const;
const causes = {
  "claude-code": [...sharedCauses, "attestation_missing", "attestation_malformed", "attestation_duplicate"],
  "madv-surface": [...sharedCauses, "endpoint_refused", "provider_error", "identity_unavailable", "model_refused", "domain_unresolved"],
} as const;

type Surface = keyof typeof causes;
type Failure = {
  exitCode: 1;
  component: string;
  detail: string;
  failure?: PreflightFailure | BuildFailureCode;
  surface?: Surface;
  cause?: (typeof causes)[Surface][number];
};
type Result = { exitCode: 0; close(): Promise<void> } | Failure;

function failed(component: string, detail: string = component, failure?: Failure["failure"]): Failure {
  return { exitCode: 1, component, detail, ...(failure === undefined ? {} : { failure }) };
}

// Keep the supervisor's diagnostic private. Only a complete, recognized
// suffix from a live reattestation failure can supply the public pair.
function livePair(detail: string) {
  const match = / surface=([^ ]+) cause=([^ ]+)$/.exec(detail);
  if (!match) return {};
  const [, surface, cause] = match;
  if (surface !== "claude-code" && surface !== "madv-surface") return {};
  const known = causes[surface].find(value => value === cause);
  return known === undefined ? {} : { surface, cause: known } as const;
}

// The registered identity and auth probes have both passed when the build
// asks for an attester. Count each subsequent write before sending its frame.
function writeBudget(): () => boolean {
  let calls = 2;
  return () => {
    if (calls >= 3) return false;
    calls++;
    return true;
  };
}

export function createStartAttesters(): LiveBuildInput["attesterFor"] {
  const claudeBudget = writeBudget(), madvBudget = writeBudget();
  return surface => {
    if (surface === "claude-code") return input => attestClaudeSession(input, claudeBudget);
    if (surface === "madv-surface") return input => attestMadvSession(input, madvBudget);
    return undefined;
  };
}

export async function closeActive(state: PartialBuildState): Promise<void> {
  let closeInFlight = false;
  try {
    try {
      const phase = (await state.client!.getSnapshot()).phase;
      closeInFlight = phase === "interrupted" || phase === "closing";
      if (phase === "active" || phase === "paused") await state.broker!.founderClose(crypto.randomUUID());
    } finally {
      const controller = new AbortController();
      try {
        const drained = Promise.allSettled(state.hosts.map(async host => {
          for await (const _ of host.handle.facts()) { /* Drain until the host finishes. */ }
        }));
        let waitingForClosed = false;
        const waitForClosed = async () => {
          waitingForClosed = true;
          for (;;) {
            controller.signal.throwIfAborted();
            if ((await state.client!.getSnapshot()).phase === "closed") return;
            await scheduler.wait(10, { signal: controller.signal });
          }
        };
        // HOST_DEADLINES_MS.outerBound in packages/pty-host/src/signals.ts.
        const deadline = scheduler.wait(5000, { signal: controller.signal }).then(() => {
          throw new Error(waitingForClosed ? "session close deadline" : "host fact drain deadline");
        });
        const completed = closeInFlight ? drained.then(async results => {
          await waitForClosed();
          return results;
        }) : drained;
        const results = await Promise.race([completed, deadline]);
        const failures = results.flatMap(result => result.status === "rejected" ? [result.reason] : []);
        if (failures.length === 1) throw failures[0];
        if (failures.length > 1) throw new AggregateError(failures, "host fact drains failed");
      } finally { controller.abort(); }
    }
  } finally {
    const releases = await Promise.allSettled(state.adapters.map(async adapter => adapter.disconnect()));
    try { await state.client?.close(); } finally { state.ledger?.close(); }
    for (const release of releases) if (release.status === "rejected") throw release.reason;
  }
}

export async function composeLiveSession(start: Start): Promise<Result> {
  const sources = settingsSources(start.workingDirectory, start.configFolder, start.managedFolder, process.platform);
  if (!sources.ok) return failed(sources.cause);
  let envelope: TaskEnvelopeV1;
  try { envelope = parseTaskEnvelope(structuredClone({ ...start.envelope })); }
  catch { return failed("preflight", "envelope_invalid", "envelope_invalid"); }
  const controller = new AbortController();
  const abort = () => controller.abort();
  const caller = start.preflight.signal;
  caller.addEventListener("abort", abort, { once: true });
  process.once("SIGINT", abort);
  process.once("SIGTERM", abort);
  if (caller.aborted) abort();

  try {
    const preflight = await runPurePreflight({ ...start.preflight, envelope: { ...envelope },
      settingsSources: sources.paths, signal: controller.signal });
    if (!preflight.ok) return failed("preflight", preflight.failure, preflight.failure);
    const built = await runLiveTransactionalBuild({ sessionId: crypto.randomUUID(), envelope, plan: preflight.plan,
      signal: controller.signal, attesterFor: createStartAttesters() });
    if (!built.ok) {
      await rollbackBuild(built.partialState);
      const result = failed(built.failedStep, built.detail, built.failure);
      if (built.failedStep !== "reattest" || built.failure !== "reattestation_failed") return result;
      return { ...result, ...livePair(built.detail) };
    }
    let closing: Promise<void> | undefined;
    const close = () => closing ??= closeActive(built.state);
    if (!built.state.client || built.snapshot.phase !== "active") {
      await close().catch(() => {});
      return failed("activate");
    }
    try { await start.present(built.state.client); }
    catch { await close().catch(() => {}); return failed("present"); }
    return { exitCode: 0, close };
  } finally {
    caller.removeEventListener("abort", abort);
    process.removeListener("SIGINT", abort);
    process.removeListener("SIGTERM", abort);
  }
}
