import { expect, test } from "bun:test";
import { observeUnactivated } from "./m4-runtime";

for (const surface of ["claude-code", "madv-surface"] as const) {
  test("Silence from " + surface + " fails attestation before activation", async () => {
    const step = await observeUnactivated(surface, "silence");
    expect(step.requested).toBe(true);
    expect({ code: step.code, component: step.component, presented: step.presented }).toEqual(
      { code: 1, component: "reattest", presented: false });
    expect(step.detail).toContain("surface=" + surface + " cause=attestation_deadline");
  }, 50000);
}
