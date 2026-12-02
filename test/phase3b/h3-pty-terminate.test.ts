import { expect, test } from "bun:test";
import { privateFixture } from "./h3-fixture";
import { observePtyRefusal } from "./h3-pty-observation";

test("Three broker clients refuse legal PTY termination without a frame or a state change", async () => {
  const fixture = privateFixture();
  try {
    const { legal } = await observePtyRefusal(fixture.root);
    expect(legal.map(row => row.id)).toEqual(["live-founder", "live-execution", "in-process-founder"]);
    for (const row of legal) {
      expect(row.result).toEqual({ ok: false, commandId: row.id, error: "invariant_failure", detail: "pty termination unavailable" });
      expect(row.frames).toEqual([]);
      expect(row.sameRows).toBe(true);
      expect(row.rowsAfter).toBe(row.rowsBefore);
      expect([row.phaseBefore, row.phaseAfter]).toEqual(["active", "active"]);
    }
  } finally { fixture.dispose(); }
}, 15000);

test("PTY termination keeps earlier legality refusals including a closed session", async () => {
  const fixture = privateFixture();
  try {
    const { closed, mismatch } = await observePtyRefusal(fixture.root);
    expect(closed.result).toEqual({ ok: false, commandId: "closed-session", error: "session_not_writable", detail: "session is already closed" });
    expect(mismatch.result).toEqual({ ok: false, commandId: "wrong-session", error: "session_mismatch", detail: "command session does not match the bound session" });
    for (const row of [closed, mismatch]) {
      expect(row.sameRows).toBe(true);
      expect(row.frames).toEqual([]);
      expect(row.phaseAfter).toBe(row.phaseBefore);
    }
  } finally { fixture.dispose(); }
}, 15000);
