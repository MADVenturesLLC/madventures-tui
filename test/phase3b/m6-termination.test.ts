import { expect, test } from "bun:test";
import { observeFailedDrain } from "./m6-termination-observation";

test("the live terminator rejects a failed fact stream after its processes exit", async () => {
  const observed = await observeFailedDrain("direct");
  expect(observed.outcome).toBe("Synthetic fact stream rejection.");
  expect(observed.order.filter(item => item !== "terminate" && item !== "killPgid" && item !== "closeStdin"))
    .toEqual(["launched", "process exited", "fact stream rejected"]);
}, 10_000);

test("a failed fact stream leaves founder close at durable session_closing", async () => {
  const observed = await observeFailedDrain("founder");
  expect(observed.outcome).toBe("Synthetic fact stream rejection.");
  expect(observed.phase).toBe("closing");
  const events = observed.rows.map(row => row.event);
  expect(events.slice(-2)).toEqual(["session_closing", "fencing_token_invalidated"]);
  expect(events).not.toContain("session_closed");
}, 10_000);
