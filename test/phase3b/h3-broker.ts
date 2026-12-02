import { join } from "node:path";
import { GENESIS_HASH, Ledger } from "@madventures/ledger";
import { PROTOCOL_VERSION, sha256CanonicalSync, type BridgeEventV1 } from "@madventures/protocol";
import { createInProcessBrokerClient } from "../../packages/broker/src/in-process-client";
import { RuntimeBroker } from "../../packages/broker/src/runtime-broker";

export async function privateBroker(root: string, terminateGovernedProcesses: () => Promise<void>) {
  const ledger = new Ledger(join(root, "ledger.sqlite3"));
  const sessionId = "offline-close", now = "2026-12-01T00:00:00.000Z";
  const provenance = { taskEnvelopeHash: "a".repeat(64),
    repositoryFingerprint: { kind: "commit" as const, sha256: "b".repeat(64), git_sha: "c".repeat(40) } };
  try {
    ledger.append({ protocol_version: PROTOCOL_VERSION, event_id: "open", session_id: sessionId,
      event_type: "session_open", actor: "madbridge", task_envelope_hash: provenance.taskEnvelopeHash,
      repository_fingerprint: provenance.repositoryFingerprint, fencing_token: null, reason_code: null,
      created_at: now, previous_event_hash: GENESIS_HASH,
      payload: { authorization_reference: "offline", execution_ids: ["builder", "reviewer"] } });
    const broker = new RuntimeBroker({ ledger, provenance, terminateGovernedProcesses,
      sources: { now: () => now, nextEventId: () => crypto.randomUUID() }, observe() {} });
    await broker.activate("builder", ["builder", "reviewer"]);
    const client = createInProcessBrokerClient(broker, { kind: "founder_tui" });
    function incident(): BridgeEventV1 {
      const payload = { incident_id: "offline-incident", reason: "Synthetic interruption.", severity: "high" as const };
      return { protocol_version: PROTOCOL_VERSION, event_id: "reported", session_id: sessionId, parent_event_id: null,
        sender_execution_id: "builder", receiver_execution_id: "reviewer", sender_role: "builder",
        sender_surface: "claude-code", sender_model: "synthetic-model", sender_provider: "synthetic-provider",
        task_envelope_hash: provenance.taskEnvelopeHash, repository_fingerprint: provenance.repositoryFingerprint,
        event_type: "incident", payload_hash: sha256CanonicalSync(payload), payload, created_at: now,
        previous_event_hash: ledger.verify().head };
    }
    return { broker, ledger, client, incident };
  } catch (error) { ledger.close(); throw error; }
}

export function ledgerRows(ledger: Ledger) {
  return ledger.readAfter(0).map(row => ({ sequence: row.sequence, event: String(JSON.parse(row.event_json).event_type) }));
}
