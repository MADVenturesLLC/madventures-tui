import { expect, test } from "bun:test";
import { observeChild } from "./h3-close-active";

test("Activate and present report their own failures after a rejected close releases resources", async () => {
  const child = await observeChild("h3-composition-child.ts");
  expect(child.code).toBe(0);
  expect(child.stderr).toBe("");
  const cases = JSON.parse(child.stdout);
  expect(cases).toHaveLength(2);
  for (const [index, step] of (["activate", "present"] as const).entries()) {
    const observation = cases[index];
    expect(observation.calls).toEqual(["preflight", "build", ...(step === "present" ? ["present"] : []), "snapshot", "facts"]);
    expect(observation.released).toEqual(["builder", "reviewer", "client", "ledger"]);
    expect(observation.threw).toBe(false);
    expect(observation.result).toEqual({ exitCode: 1, component: step, detail: step });
  }
}, 10000);
