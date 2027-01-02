import { expect, test } from "bun:test";
import { M6_CLOSE_CEILING_MS } from "./m6-close-observation";
import { observeBoundedIteratorClose } from "./m6-iterator-observation";

test("the live terminator requests its pending drain close once at the bound without awaiting it", async () => {
  const observation = await observeBoundedIteratorClose();
  expect(observation.outcome).toBe("live host containment incomplete");
  expect(observation.iterators).toBe(1);
  expect(observation.requestedAt).toHaveLength(1);
  expect(observation.requestedAt[0]!).toBeGreaterThanOrEqual(5000);
  expect(observation.requestedAt[0]!).toBeLessThanOrEqual(observation.elapsed);
  expect(observation.elapsed).toBeLessThan(M6_CLOSE_CEILING_MS);
  expect(observation.processAlive).toBe(true);
}, 10_000);
