import { expect, test } from "bun:test";
import { observeFounderClose } from "./h3-close-observation";
import { privateFixture } from "./h3-fixture";

test("Founder close records session_closed after both hosts and their children and groups are gone", async () => {
  const fixture = privateFixture();
  try {
    const observation = await observeFounderClose(fixture.root);
    expect(observation.before).toHaveLength(2);
    expect(observation.before.every(id => id.hostAlive && id.childAlive && id.groupAlive)).toBe(true);
    expect(observation.atAppend).toEqual(observation.before.map(id => ({ ...id,
      hostAlive: false, childAlive: false, groupAlive: false })));
    expect(observation.rows.slice(-3).map(row => row.event)).toEqual([
      "session_closing", "fencing_token_invalidated", "session_closed",
    ]);
    expect(observation.appendWord).toBe("CLOSE SENT");
    expect(observation.returnWord).toBe("CLOSE SENT");
    expect(observation.words.slice(-2)).toEqual(["CLOSE SENT", observation.initial]);
    expect(observation.final).toBe("p pause | r resume | c close");
  } finally { fixture.dispose(); }
}, 15000);
