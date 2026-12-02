import { ADAPTER_REGISTRY, parseCapabilityRecord, type CapabilityRecordV1 } from "@madventures/protocol";

const registration = [...ADAPTER_REGISTRY.values()][0]!;
export const linuxHost = {
  os_name: "Fixture OS", os_version: "1.0", kernel_release: "synthetic-kernel",
  reported_model: "fixture-model", adapter_registration: registration.surface,
};
export const macHost = {
  arch: "arm64", macos_version: "15.0", macos_build: "fixture-build",
  bun_version: "fixture-version", bun_path: "/fixture/bin/runtime", bun_sha256: "b".repeat(64),
  term: "fixture-terminal", shell: "/fixture/bin/shell",
};
export function capability(overrides: Partial<CapabilityRecordV1> = {}): CapabilityRecordV1 {
  return parseCapabilityRecord({
    surface: registration.surface, provider: registration.provider, requested_model: "fixture-model",
    role_eligibility: ["builder"], independence_domain: registration.independence_domain,
    organization_id: registration.organization_id, cli_version: registration.supported_versions[0]!,
    binary_path: "/fixture/bin/surface", binary_sha256: "a".repeat(64),
    evaluated_at: "2026-09-01T00:00:00.000Z", expires_at: "2026-10-01T00:00:00.000Z",
    host: linuxHost, identity_attestation: { result: "pass", primitive: "fixture-identity", sanitized_facts: "" },
    auth_readiness: { result: "no_primitive", primitive: null }, pty: { result: "pass", observed_ms: {} },
    independent_review_eligible: true, limitations: [], overall: "pass", redaction_rules_applied: [], ...overrides,
  });
}
