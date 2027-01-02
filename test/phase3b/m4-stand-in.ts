import { appendFileSync, existsSync, readFileSync, writeFileSync } from "node:fs";
import { basename, dirname, join } from "node:path";
import { createInterface } from "node:readline";
import { attestationEvents, type Surface } from "./end-stand-in";

export type MonitorFault = "missing model" | "Anthropic model" | "unknown family" | "different model" |
  "different domain" | "expired authentication" | "failed attestation" | "silence";

async function run() {
  process.on("SIGTERM", () => process.exit(0));
  const binary = process.argv[1]!;
  const root = dirname(dirname(binary));
  if (!leadsGroup() || process.cwd() !== join(root, "work") || !existsSync(join(root, "m4-monitor.json"))) {
    throw new Error("Expected private monitor fixture");
  }
  const setup: { surface: Surface; fault: MonitorFault } = JSON.parse(readFileSync(join(root, "m4-monitor.json"), "utf8"));
  const surface = basename(binary).startsWith("madbridge-claude-v5") ? "claude-code" : "madv-surface";
  const model = process.argv[process.argv.indexOf("--model") + 1]!;
  const events = attestationEvents(surface, model);
  const emit = (value: object) => writeFileSync(1, JSON.stringify(value) + "\n");
  const trace = (what: string) => appendFileSync(join(root, "m4-action-trace"), surface + " " + what + "\n");
  let initial = true;
  for await (const line of createInterface({ input: process.stdin })) {
    const input = JSON.parse(line);
    if (initial) {
      if (input.message?.content !== "Reply with your model identifier and nothing else.") throw new Error("Expected identity prompt");
      trace("attestation request");
      if (surface === setup.surface && setup.fault === "silence") continue;
      if (surface === setup.surface && setup.fault === "failed attestation") {
        emit({ ...events[0], model: "offline-unexpected", requested_model: "offline-unexpected" });
        continue;
      }
      for (const event of events) emit(event);
      initial = false;
      continue;
    }
    if (surface !== setup.surface) throw new Error("Unexpected writer input");
    if (input.message?.content === "offline tool") { trace("tool ran"); continue; }
    trace("model request");
    if (setup.fault === "expired authentication") {
      emit({ session_id: "offline-wire", ts: "2026-11-23T00:00:00.000Z", type: "system",
        subtype: surface === "madv-surface" ? "auth_failed" : "api_retry", error: "authentication_failed" });
    } else if (surface === "claude-code") {
      emit({ ...events[1], message: { id: "offline-second", model: "offline-unexpected", content: [{ type: "text", text: "offline" }] } });
    } else {
      const response: Record<string, unknown> = { ...events[1] };
      if (setup.fault === "missing model") delete response.response_model;
      if (setup.fault === "Anthropic model") response.response_model = "claude-offline";
      if (setup.fault === "unknown family") response.response_model = "offline-other-family";
      if (setup.fault === "different model") response.response_model = "MiniMax-offline-alternate";
      if (setup.fault === "different domain") response.response_independence_domain = "offline-domain";
      emit(response);
    }
  }
}
if (import.meta.main) await run();

function leadsGroup(): boolean {
  try { process.kill(-process.pid, 0); return true; }
  catch (error) {
    if ((error as NodeJS.ErrnoException).code === "ESRCH") return false;
    throw error;
  }
}
