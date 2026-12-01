import { expect, test } from "bun:test";
import { observeChild, observeDrain } from "./h3-close-active";

const cases = [
  ["return", "A returning close bounds the fact drain and releases every resource"],
  ["reject", "A rejected close bounds the fact drain and releases every resource"],
  ["interrupted", "An interrupted closing session bounds the fact drain and releases every resource"],
] as const;

for (const [mode, name] of cases) {
  test(name, async () => {
    const observation = await observeDrain(mode);
    expect(observation.outcome).not.toBe("ceiling");
    expect(observation.elapsed).toBeLessThan(6500);
    expect(observation.outcome).toBe("host fact drain deadline");
    expect(observation.drained).toEqual(["begin"]);
    expect(observation.startingPhase).toBe(mode === "interrupted" ? "closing" : "active");
    expect(observation.terminations).toBe(1);
    expect(observation.released).toEqual(["builder", "reviewer", "client", "ledger"]);
  }, 10000);
}

test("A settled fact stream immediately cancels the close deadline in a child runtime", async () => {
  const child = await observeChild("h3-drain-child.ts");
  expect(child.code).not.toBe("ceiling");
  expect(child.elapsed).toBeLessThan(2500);
  expect(child.stderr).toBe("");
  expect(child.code).toBe(0);
  const observation = JSON.parse(child.stdout);
  expect(observation.drained).toEqual(["begin", "end"]);
  expect(observation.released).toEqual(["builder", "reviewer", "client", "ledger"]);
  expect(observation.outcome).toBe("returned");
}, 10000);
