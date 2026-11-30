import { expect, test } from "bun:test";
import { observeBarrier } from "./m4-barrier";

test("A failed build barrier names its component and presents no TUI", async () => {
  const step = await observeBarrier();
  expect(step.code).toBe(1);
  expect(step.component).toBe("storage");
  expect(step.presented).toBe(false);
}, 20000);
