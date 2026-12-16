import { expect, test } from "bun:test";
import { observeAllHostDrains } from "./m6-close-observation";

test("closeActive releases every resource after the last host stream settles despite a rejected peer", async () => {
  const observation = await observeAllHostDrains();
  expect(observation.outcome).not.toBe("ceiling");
  expect(observation.beforePeerSettled).toEqual(["stream rejected"]);
  expect(observation.order).toEqual([
    "stream rejected", "peer settled", "builder adapter", "reviewer adapter", "client", "ledger",
  ]);
  expect(observation.outcome).toBe("Synthetic host fact stream failure.");
}, 10_000);
