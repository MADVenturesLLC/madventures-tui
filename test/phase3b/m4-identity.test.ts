import { expect, test } from "bun:test";
import { observeMonitor } from "./m4-runtime";

for (const [fault, cause] of [
  ["missing model", "identity_unavailable"], ["Anthropic model", "model_refused"], ["unknown family", "domain_unresolved"],
  ["different model", "identity_mismatch"], ["different domain", "identity_mismatch"],
] as const) {
  test("madv-surface interrupts before tools for " + fault, async () => {
    const step = await observeMonitor("madv-surface", fault);
    expect(step.active).toBe("active");
    expect(step.trace).toContain("madv-surface model request");
    expect(step.cause).toBe(cause);
    expect(step.reason).toBe("identity_mismatch");
    expect(step.execution).toBe(step.writer);
    expect(step.toolAccepted).toBe(false);
    expect(step.toolRan).toBe(false);
    expect(step.final).toBe("closed");
  }, 20000);
}
test("Claude interrupts on a mismatched response after matching initialization", async () => {
  const step = await observeMonitor("claude-code", "different model");
  expect(step.active).toBe("active");
  expect(step.trace).toContain("claude-code model request");
  expect(step.cause).toBe("identity_mismatch");
  expect(step.reason).toBe("identity_mismatch");
  expect(step.execution).toBe(step.writer);
  expect(step.final).toBe("closed");
}, 20000);
