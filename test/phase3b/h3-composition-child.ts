import { mock } from "bun:test";

if (import.meta.main) {
  let step: "activate" | "present" = "activate";
  const calls: string[] = [];
  const released: string[] = [];
  const plan = {};
  mock.module("../../packages/supervisor/src/index", () => ({
    runPurePreflight() { calls.push("preflight"); return { ok: true, plan }; },
    runLiveTransactionalBuild(input: { plan: unknown }) {
      if (input.plan !== plan) throw new Error("Unexpected build plan");
      calls.push("build");
      return { ok: true, snapshot: { phase: step === "activate" ? "starting" : "active" }, state: {
        client: {
          async getSnapshot() { calls.push("snapshot"); throw new Error("Synthetic close refusal."); },
          async close() { released.push("client"); },
        },
        adapters: ["builder", "reviewer"].map(id => ({ async disconnect() { released.push(id); } })),
        hosts: [{ handle: { async *facts() { calls.push("facts"); } } }],
        ledger: { close() { released.push("ledger"); } },
      } };
    },
    rollbackBuild() { calls.push("unexpected rollback"); throw new Error("Unexpected rollback"); },
  }));
  const { composeLiveSession } = await import("../../apps/madbridge/src/tui/live/composition");
  const { offlineStart } = await import("./offline");
  const { offlinePreflight } = await import("./preflight-input");
  const f = offlineStart();
  try {
    const preflight = offlinePreflight(f);
    const results = [];
    for (step of ["activate", "present"] as const) {
      calls.length = 0;
      released.length = 0;
      const start = { envelope: f.envelope, preflight, workingDirectory: f.work,
        configFolder: f.config, managedFolder: f.managed, present() {
          calls.push("present");
          throw new Error("Synthetic presentation failure.");
        } };
      try {
        const result = await composeLiveSession(start);
        results.push({ step, result, threw: false, calls: [...calls], released: [...released] });
      } catch {
        results.push({ step, threw: true, calls: [...calls], released: [...released] });
      }
    }
    process.stdout.write(JSON.stringify(results));
  } finally { f.dispose(); }
}
