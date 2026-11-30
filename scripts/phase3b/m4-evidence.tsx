import { readdirSync, writeFileSync } from "node:fs";
import { join, resolve } from "node:path";
import { observeAdmission, admissionCases } from "../../test/phase3b/m4-admission";
import { observeApprovalResolution } from "../../test/phase3b/m4-approval";
import { observeBarrier } from "../../test/phase3b/m4-barrier";
import { observeSanitizedExport } from "../../test/phase3b/m4-export";
import { founderLocalControls, noApprovalControls, pendingControls } from "../../test/phase3b/m4-guard";
import { observeControlResults } from "../../test/phase3b/m4-results";
import { observeMonitor, observeUnactivated } from "../../test/phase3b/m4-runtime";
import { observePausedInput } from "../../test/phase3b/m4-writer";
import { malformedObservation } from "../../test/phase3b/malformed-observation";

async function collect() {
  const files = new Map<string, unknown[]>();
  files.set("governance-controls", await observeControlResults());
  files.set("approval-client", [await observeApprovalResolution()]);
  files.set("guard-and-local-controls", [
    { scenario: "outside focus and accept", ...await pendingControls(false, "y") },
    { scenario: "outside focus and reject", ...await pendingControls(false, "n") },
    { scenario: "incident", ...await pendingControls(true) },
    { scenario: "empty approval test client", ...await noApprovalControls() },
    { scenario: "composed founder client", ...await founderLocalControls() },
  ]);
  files.set("health-barrier", [await observeBarrier()]);
  files.set("paused-writer", [await observePausedInput()]);
  const identities = [];
  for (const fault of ["missing model", "Anthropic model", "unknown family", "different model", "different domain"] as const) {
    identities.push(await observeMonitor("madv-surface", fault));
  }
  identities.push(await observeMonitor("claude-code", "different model"));
  files.set("continuous-identity", identities);
  const admissions = [];
  for (const fault of admissionCases) admissions.push(await observeAdmission(fault));
  files.set("eligibility-and-capability", admissions);
  const auth = [], malformed = [], deadlines = [];
  for (const surface of ["claude-code", "madv-surface"] as const) {
    deadlines.push(await observeUnactivated(surface, "silence"));
    auth.push(await observeUnactivated(surface, "failed attestation"));
    auth.push(await observeMonitor(surface, "expired authentication"));
    for (const fault of ["payload", "unknown"] as const) malformed.push(await malformedObservation(surface, fault));
  }
  files.set("attestation-deadlines", deadlines);
  files.set("authentication-and-attestation", auth);
  files.set("malformed-frames", malformed);
  files.set("sanitized-export", [await observeSanitizedExport()]);
  return files;
}

if (import.meta.main) {
  const destination = process.argv[2];
  if (!destination || !resolve(destination).endsWith("/evidence") || readdirSync(destination).length !== 0) {
    throw new Error("Expected an empty offline evidence directory");
  }
  const transcripts = await collect();
  for (const [label, rows] of transcripts) {
    const file = label + ".jsonl";
    writeFileSync(join(destination, file), rows.map(row => JSON.stringify(row)).join("\n") + "\n", { flag: "wx", mode: 0o600 });
    console.log(file, rows.length);
  }
}
