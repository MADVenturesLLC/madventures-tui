import { expect, test } from "bun:test";
import { observeAdmission } from "./m4-admission";

for (const fault of ["hash", "version"] as const) {
  test("A changed madv-surface " + fault + " fails capability admission", async () => {
    const step = await observeAdmission(fault);
    expect(step.trace).toContain("madv-surface auth probe");
    expect({ code: step.code, component: step.component, detail: step.detail, presented: step.presented }).toEqual(
      { code: 1, component: "preflight", detail: "capability_record_stale", presented: false });
  }, 20000);
}
for (const fault of ["shared provider", "shared domain", "one surface twice"] as const) {
  test("A pair with " + fault + " fails envelope eligibility", async () => {
    const step = await observeAdmission(fault);
    expect({ code: step.code, component: step.component, detail: step.detail, presented: step.presented }).toEqual(
      { code: 1, component: "preflight", detail: "envelope_invalid", presented: false });
  }, 20000);
}
test("Antigravity second is ineligible after the Claude probes", async () => {
  const step = await observeAdmission("Antigravity");
  expect(step.trace).toContain("claude-code auth probe");
  expect({ code: step.code, component: step.component, detail: step.detail, presented: step.presented })
    .toEqual({ code: 1, component: "preflight", detail: "pair_ineligible", presented: false });
}, 20000);
