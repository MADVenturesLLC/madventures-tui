import { existsSync, readFileSync, readdirSync, unlinkSync, writeFileSync } from "node:fs";
import { join } from "node:path";
import { ADAPTER_REGISTRY } from "@madventures/protocol";
import { writeCapabilityRecord } from "@madventures/storage";
import { observeHostFacts } from "../../apps/madbridge/src/commands/host-facts";
import { offlineStart } from "./offline";

export const startFlags = ["envelope", "repository-root", "worktree", "working-directory", "config-folder", "managed-folder", "approved-path"] as const;
type Flag = typeof startFlags[number];
export type StartCase = { kind: "missing" | "malformed" | "not-folder"; flag: Flag }
  | { kind: "invalid-envelope" | "missing-envelope" | "missing-term" | "missing-shell" | "no-executable" | "no-record" | "mismatched-record" };

type StartObservation = {
  result: { exitCode: number; stdout: string; stderr: string };
  unexpectedSpawns: number;
  pathsChanged: boolean;
};

function writeRecords(f: ReturnType<typeof offlineStart>) {
  const linux = process.platform === "linux"
    ? observeHostFacts(process.platform, { TERM: "synthetic-terminal", SHELL: "/synthetic/shell" })?.host
    : undefined;
  for (const [index, execution] of f.envelope.executions.entries()) {
    const registration = ADAPTER_REGISTRY.get(execution.surface)!;
    const binary = join(f.bin, registration.executable_name);
    const binary_sha256 = new Bun.CryptoHasher("sha256").update(readFileSync(binary)).digest("hex");
    const host = linux ? {
      os_name: linux.os_name!, os_version: linux.os_version!, kernel_release: linux.kernel_release!,
      reported_model: execution.model, adapter_registration: execution.surface,
    } : {
      arch: "synthetic", macos_version: "0.0", macos_build: "0A0", bun_version: "0.0.0",
      bun_path: join(f.bin, "synthetic-bun"), bun_sha256: "a".repeat(64), term: "synthetic", shell: "/synthetic/shell",
    };
    writeCapabilityRecord(f.storageRootOverride, f.work, f.work, {
      surface: execution.surface, provider: registration.provider, requested_model: execution.model,
      role_eligibility: [execution.role], independence_domain: registration.independence_domain,
      organization_id: registration.organization_id, cli_version: registration.supported_versions[0]!,
      binary_path: binary, binary_sha256: index === 0 ? "b".repeat(64) : binary_sha256,
      evaluated_at: f.now, expires_at: new Date(Date.parse(f.now) + 30 * 86400000).toISOString(), host,
      identity_attestation: { result: "pass", primitive: "offline stream", sanitized_facts: "synthetic identity" },
      auth_readiness: { result: "pass", primitive: "offline status" }, pty: { result: "pass", observed_ms: {} },
      independent_review_eligible: execution.role === "independent-reviewer", limitations: ["offline stand-in"],
      overall: "pass", redaction_rules_applied: [],
    });
  }
}

function listFiles(folder: string): string[] {
  return readdirSync(folder, { withFileTypes: true, recursive: true }).map(entry => join(entry.parentPath, entry.name)).sort();
}

export function observeStartInput(scenario: StartCase) {
  const f = offlineStart();
  try {
    const envelopePath = join(f.root, "envelope.json");
    if (scenario.kind !== "missing-envelope") {
      writeFileSync(envelopePath, scenario.kind === "invalid-envelope" ? "{}" : JSON.stringify(f.envelope));
    }
    const flags = new Map<Flag, string>([
      ["envelope", envelopePath], ["repository-root", f.work], ["worktree", f.work], ["working-directory", f.work],
      ["config-folder", f.config], ["managed-folder", f.managed], ["approved-path", f.bin],
    ]);
    if (scenario.kind === "missing") flags.delete(scenario.flag);
    if (scenario.kind === "malformed") flags.set(scenario.flag, "relative-value");
    if (scenario.kind === "not-folder") flags.set(scenario.flag, envelopePath);
    if (scenario.kind === "no-executable") unlinkSync(f.plan.executions[0]!.executablePath);
    if (scenario.kind === "mismatched-record") writeRecords(f);

    // A second independent refusal even if a break passes start validation.
    writeFileSync(join(f.managed, "managed-mcp.json"), "{}");
    const runtime = join(f.root, ".madv-runtime");
    const environment = {
      HOME: f.root, TMPDIR: f.temp, PATH: f.bin,
      ...(scenario.kind === "missing-shell" ? {} : { SHELL: "/synthetic/shell" }),
      ...(scenario.kind === "missing-term" ? {} : { TERM: "synthetic-terminal" }),
      MADV_STORAGE_DIR: f.storageRootOverride, MADV_RUNTIME_DIR: runtime,
    };
    const args = ["start", "--json", ...[...flags].flatMap(([key, value]) => [`--${key}`, value])];
    const child = Bun.spawnSync([process.execPath, "--no-env-file", join(import.meta.dir, "m6-start-child.ts"), f.root, ...args], {
      cwd: f.work, env: environment, stdout: "pipe", stderr: "pipe", timeout: 6000,
    });
    if (child.exitCode !== 0 || child.stderr.length !== 0) throw new Error("isolated startup observation failed");
    const observation: StartObservation = JSON.parse(child.stdout.toString());
    const after = listFiles(f.root);
    return { ...observation,
      runtimeCreated: existsSync(runtime), socketCreated: after.some(path => path.endsWith("/broker.sock")) };
  } finally { f.dispose(); }
}
