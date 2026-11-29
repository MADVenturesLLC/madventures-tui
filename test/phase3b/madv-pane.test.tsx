import { expect, test } from "bun:test";
import { inputView } from "./input-view";
import { paneClient, paneSnapshot } from "./pane-client";

test("Alt+4 focuses the madv-surface execution", async () => {
  const f = paneClient(paneSnapshot({ activeWriterExecutionId: "reviewer", fencingToken: 37 }));
  const v = await inputView(f.client);
  try {
    const dock = v.captureCharFrame().split("\n").find(row => row.includes("docked"));
    expect(dock).toContain("MADV-SURFACE");
    expect(dock).toContain("reviewer-model");
    expect(dock).toContain("WRITER tok#37");
    await v.key("4", true);
    const focused = v.captureCharFrame().split("\n").find(row => row.includes("FOCUSED"));
    expect(focused).toContain("MADV-SURFACE");
    expect(focused).toContain("reviewer-model");
    expect(focused).toContain("WRITER tok#37");
    expect(v.captureCharFrame().split("\n").find(row => row.includes("docked"))).toContain("CLAUDE CODE");
  } finally { await v.close(); f.close(); }
});
