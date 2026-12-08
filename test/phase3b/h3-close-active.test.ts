import { expect, test } from "bun:test";
import { observeChild, observeDrain } from "./h3-close-active";
import { observeInterruptedClose } from "./h3-interrupted-close";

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

test("An in-flight interruption appends session_closed before closeActive releases the ledger", async () => {
  const observation = await observeInterruptedClose("completes");
  expect(observation.order).toEqual(["session_closed", "builder", "reviewer", "client", "ledger"]);
  expect(observation.outcome).toBe("returned");
  expect(observation.elapsed).toBeLessThan(5000);
}, 10000);

test("A stalled interruption rejects within the close bound and releases every resource", async () => {
  const observation = await observeInterruptedClose("stalls");
  expect(observation.outcome).not.toBe("ceiling");
  expect(observation.elapsed).toBeLessThan(6500);
  expect(observation.outcome).toBe("session close deadline");
  expect(observation.order).toEqual(["builder", "reviewer", "client", "ledger"]);
}, 10000);

test("An interruption that reaches closed immediately cancels the deadline in a child runtime", async () => {
  const child = await observeChild("h3-interrupted-close-child.ts");
  expect(child.elapsed).toBeLessThan(2500);
  expect(child.stderr).toBe("");
  expect(child.code).toBe(0);
  expect(JSON.parse(child.stdout).outcome).toBe("returned");
}, 10000);
