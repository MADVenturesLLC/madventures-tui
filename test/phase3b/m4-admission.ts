import { appendFileSync, copyFileSync, readFileSync } from "node:fs";
import { join } from "node:path";
import { ADAPTER_REGISTRY, parseSurfaceId, sha256CanonicalSync } from "@madventures/protocol";
import { readCapabilityRecords, writeCapabilityRecord } from "@madventures/storage";
import { composeLiveSession } from "../../apps/madbridge/src/tui/live/composition";
import { prepareM2 } from "./m2-offline";

export const admissionCases = ["hash", "version", "shared provider", "shared domain", "one surface twice", "Antigravity"] as const;
type Case = typeof admissionCases[number];

export async function observeAdmission(fault: Case) {
  const f = prepareM2("madv-surface", false, "Founder close");
  try {
    const [builder, reviewer] = f.envelope.executions;
    if (!builder || !reviewer) throw new Error("Expected a pair of stand-ins");
    let second = reviewer;
    let preflight = f.input;
    const binary = f.plan.executions.find(item => item.surface === reviewer.surface)!.executablePath;
    if (fault === "hash") appendFileSync(binary, "\n# offline changed build\n");
    if (fault === "version") {
      const old = readCapabilityRecords(f.storageRootOverride, f.work, f.work, reviewer.surface)[0]!;
      const evaluated_at = new Date(Date.parse(old.evaluated_at) + 1000).toISOString();
      const expires_at = new Date(Date.parse(old.expires_at) + 1000).toISOString();
      writeCapabilityRecord(f.storageRootOverride, f.work, f.work, { ...old, cli_version: "0.0.1", evaluated_at, expires_at });
      preflight = { ...preflight, now: evaluated_at };
    }
    if (fault === "shared provider") second = { ...reviewer, provider: builder.provider };
    if (fault === "shared domain") second = { ...reviewer, independence_domain: builder.independence_domain };
    if (fault === "one surface twice") second = { ...reviewer, surface: builder.surface };
    if (fault === "Antigravity") {
      const reg = ADAPTER_REGISTRY.get(parseSurfaceId("antigravity"))!;
      const standIn = join(f.bin, reg.executable_name);
      copyFileSync(binary, standIn);
      copyFileSync(binary + ".ts", standIn + ".ts");
      copyFileSync(binary + ".launch.ts", standIn + ".launch.ts");
      second = { ...reviewer, surface: reg.surface, provider: reg.provider, independence_domain: reg.independence_domain };
    }
    const { envelope_hash: _digest, ...base } = f.envelope;
    const body = { ...base, executions: [builder, second] };
    let presented = false;
    const outcome = await composeLiveSession({ ...f.start, preflight,
      envelope: { ...body, envelope_hash: sha256CanonicalSync(body) }, present() { presented = true; } });
    if (outcome.exitCode === 0) await outcome.close();
    return { fault, code: outcome.exitCode, presented, component: outcome.exitCode === 1 ? outcome.component : "",
      detail: outcome.exitCode === 1 ? outcome.detail : "", trace: readFileSync(join(f.root, "trace"), "utf8").trim().split("\n") };
  } finally { f.dispose(); }
}
