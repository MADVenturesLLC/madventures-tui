import { exportEvidenceCommand } from "../../apps/madbridge/src/commands/export-evidence";

if (import.meta.main) {
  const [ledger, artifacts, output] = process.argv.slice(2);
  if (!ledger || !artifacts || !output) throw new Error("Expected disposable export paths");
  const result = await exportEvidenceCommand({ ledger, artifacts, output },
    { cwd: process.cwd(), json: true, stdin: "" });
  process.exitCode = result.exitCode;
}
