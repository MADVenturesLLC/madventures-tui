import { mkdtempSync, readFileSync, readdirSync } from "node:fs";
import { join } from "node:path";
import { fileURLToPath } from "node:url";
import { openTransport } from "./transport";

export async function observeSanitizedExport() {
  const runtime = await openTransport("claude-code");
  try {
    const canary = "M1-SYNTHETIC-CANARY";
    const state = runtime.build.state;
    const sent = await runtime.client.request({ kind: "session_pause", sessionId: runtime.sessionId,
      commandId: canary, reason: "Synthetic export observation." });
    const sourceContains = state.ledger!.readAfter(0).some(row => row.event_json.includes(canary));
    const exported = mkdtempSync(join(runtime.root, "export-"));
    const path = fileURLToPath(new URL("./m4-export-child.ts", import.meta.url));
    const child = Bun.spawn([process.execPath, "--no-env-file", path, state.ledgerPath!, join(runtime.root, "artifacts"), exported],
      { cwd: join(runtime.root, "work"), env: { HOME: runtime.root, PATH: join(runtime.root, "bin"),
        TERM: "xterm-256color", TMPDIR: join(runtime.root, "temp"), MADV_STORAGE_DIR: join(runtime.root, "storage"),
        MINIMAX_API_KEY: canary }, stdout: "ignore", stderr: "ignore" });
    const exitCode = await child.exited;
    const files = readdirSync(exported).sort().map(name => {
      const data = readFileSync(join(exported, name), "utf8");
      return { name, containsCanary: data.includes(canary), replaced: data.includes("<redacted:MINIMAX_API_KEY>") };
    });
    return { sent: sent.ok, sourceContains, exitCode, files };
  } finally {
    if ((await runtime.client.getSnapshot()).phase === "paused") await runtime.build.state.broker!.resume("fixture-cleanup");
    await runtime.close();
  }
}
