import { expect, test } from "bun:test";
import { observePausedInput } from "./m4-writer";

test("Paused writer input is refused in the focused pane", async () => {
  const seen = await observePausedInput();
  expect(seen.phase).toBe("paused");
  expect(seen.sent).toBe(1);
  expect(seen.refusal).toBe("session_not_writable");
  expect(seen.shown).toBe(true);
  expect(seen.childInputs).toBe(0);
}, 20000);
