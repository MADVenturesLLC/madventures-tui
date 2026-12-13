import { expect, test } from "bun:test";
import { M6_CLOSE_CEILING_MS, observeAllHostDrains } from "./m6-close-observation";
import { observeLateLaunchedGroup, observePausedPtyRefusal, observeThrowingSecondEscalation } from "./m6-finding-observations";

test("late launched facts after escalation bypass kill the reported process group", async () => {
  const result = await observeLateLaunchedGroup();
  expect(result.outcome).toBe("live host containment failed");
  expect(result.order).toEqual(["killPgid", "launched", "killPgid"]);
}, 10_000);

test("closeActive rethrows adapter disconnect failure after client and ledger release", async () => {
  const result = await observeAllHostDrains("adapter");
  expect(result.order).toEqual(["stream settled", "peer settled", "builder adapter", "reviewer adapter", "client", "ledger"]);
  expect(result.outcome).toBe("Synthetic adapter disconnect failure.");
}, 10_000);

test("a throwing second escalation still attempts the group kill and rejects at the outer bound", async () => {
  const result = await observeThrowingSecondEscalation();
  expect(result.elapsed).toBeGreaterThanOrEqual(5000);
  expect(result.elapsed).toBeLessThan(M6_CLOSE_CEILING_MS);
  expect(result.order.filter(call => call === "killPgid")).toHaveLength(2);
  expect(result.outcome).toBe("live host containment incomplete");
}, 10_000);

for (const kind of ["in-process", "live"] as const) {
  test(`the ${kind} founder client refuses legal PTY termination in active and paused`, async () => {
    const observations = await observePausedPtyRefusal(kind);
    expect(observations).toEqual((["active", "paused"] as const).map(phase => ({
      phaseBefore: phase, phaseAfter: phase, unchangedRows: true, frames: [],
      result: {
        ok: false, commandId: "offline-" + phase, error: "invariant_failure", detail: "pty termination unavailable",
      },
    })));
  });
}
