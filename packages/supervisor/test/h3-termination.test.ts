import { expect, test } from "bun:test";
import { privateFixture } from "../../../test/phase3b/h3-fixture";
import { observeRejection } from "../../../test/phase3b/h3-rejection";

const cases = [
  ["direct", "The live terminator rejects a host without a completed fact stream at the outer bound"],
  ["founder", "Founder close leaves durable closing and shows NO RESULT on incomplete containment"],
  ["interrupt", "Interruption leaves durable closing on incomplete containment"],
  ["incident", "A published incident leaves durable closing on incomplete containment"],
] as const;

for (const [operation, name] of cases) {
  test(name, async () => {
    const fixture = privateFixture();
    try {
      const result = await observeRejection(fixture.root, operation);
      expect(result.rejected).toBe(true);
      expect(result.elapsed).toBeGreaterThanOrEqual(5000);
      expect(result.elapsed).toBeLessThan(6500);
      expect(result.calls).toContain("terminate");
      expect(result.calls).toContain("killPgid");
      if (operation === "direct") { expect(result.propagated).toBe(true); return; }
      const rows = result.rows.map(row => row.event);
      expect(result.phase).toBe("closing");
      expect(rows).toContain("session_closing");
      expect(rows).not.toContain("session_closed");
      if (operation === "founder") {
        expect(rows.slice(-2)).toEqual(["session_closing", "fencing_token_invalidated"]);
        expect(result.words.slice(-2)).toEqual(["CLOSE SENT", "NO RESULT"]);
      } else {
        expect(result.propagated).toBe(true);
        expect(rows.slice(-3)).toEqual(["session_interrupted", "fencing_token_invalidated", "session_closing"]);
        if (operation === "incident") expect(rows.at(-4)).toBe("incident");
      }
    } finally { fixture.dispose(); }
  }, 10000);
}
