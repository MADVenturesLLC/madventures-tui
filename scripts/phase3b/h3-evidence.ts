import assert from "node:assert/strict";
import { resolve } from "node:path";
import { Ledger } from "@madventures/ledger";
import { composeLiveSession } from "../../apps/madbridge/src/tui/live/composition";
import { ledgerRows } from "../../test/phase3b/h3-broker";
import { sendClose } from "../../test/phase3b/h3-close-observation";
import { transcript } from "../../test/phase3b/h3-fixture";
import { observePtyRefusal } from "../../test/phase3b/h3-pty-observation";
import { observeRejection } from "../../test/phase3b/h3-rejection";
import { prepareM2 } from "../../test/phase3b/m2-offline";

function alive(pid: number): boolean {
  try { process.kill(pid, 0); return true; }
  catch (error) {
    if ((error as NodeJS.ErrnoException).code === "ESRCH") return false;
    throw error;
  }
}

async function composedClose(directory: string) {
  const fixture = prepareM2("claude-code", false, "Founder close");
  try {
    const session = await composeLiveSession({ ...fixture.start, async present(client) {
      const snapshot = await client.getSnapshot();
      assert.equal(snapshot.phase, "active");
      assert(snapshot.executions !== null, "Active snapshot must contain its executions");
      // The live build projects these IDs from the two real hosts' launched facts.
      const identities = snapshot.executions.map(execution => {
        const { hostPid: host, childPid: child, processGroupId: group } = execution;
        assert(host !== null && host > 1 && child !== null && child > 1 && group !== null && group > 1);
        return { execution: execution.identity.execution_id, host, child, group };
      });
      assert.equal(identities.length, 2);
      const probe = () => identities.map(id => ({ ...id, hostAlive: alive(id.host),
        childAlive: alive(id.child), groupAlive: alive(-id.group) }));
      const before = probe();
      assert(before.every(id => id.hostAlive && id.childAlive && id.groupAlive));
      let atAppend: ReturnType<typeof probe> = [], rows: ReturnType<typeof ledgerRows> = [];
      let appendWord = "", returnWord = "";
      // Only the standalone evidence process observes this append. Forward every call.
      const append = Ledger.prototype.append;
      try {
        Ledger.prototype.append = function(event) {
          if (event.event_type !== "session_closed") return append.call(this, event);
          atAppend = probe();
          appendWord = close.control.status();
          const row = append.call(this, event);
          rows = ledgerRows(this);
          return row;
        };
        const close = sendClose({ getSnapshot: client.getSnapshot, async request(command) {
          const result = await client.request(command);
          returnWord = close.control.status();
          return result;
        } });
        await close.done;
        assert.deepEqual(rows.slice(-3).map(row => row.event), ["session_closing", "fencing_token_invalidated", "session_closed"]);
        assert.equal(atAppend.length, before.length);
        assert(atAppend.every(id => !id.hostAlive && !id.childAlive && !id.groupAlive));
        assert.equal(appendWord, "CLOSE SENT");
        assert.equal(returnWord, "CLOSE SENT");
        assert.equal(close.control.status(), close.initial);
        transcript(directory, "founder-close.json", { before, atAppend, appendWord, returnWord,
          initial: close.initial, words: close.words, final: close.control.status(), rows });
      } finally { Ledger.prototype.append = append; }
    } });
    if (session.exitCode !== 0) throw new Error("Offline composition failed at " + session.component);
    await session.close();
  } finally { fixture.dispose(); }
}

const directory = process.argv[2];
if (!directory || resolve(directory) !== directory) throw new Error("An absolute transcript directory is required");
await composedClose(directory);
const founder = await observeRejection(directory, "founder");
assert(founder.rejected && founder.elapsed >= 5000 && founder.phase === "closing");
assert.deepEqual(founder.words.slice(-2), ["CLOSE SENT", "NO RESULT"]);
const interruption = await observeRejection(directory, "interrupt");
assert(interruption.rejected && interruption.elapsed >= 5000 && interruption.rows.at(-1)?.event === "session_closing");
const refusal = await observePtyRefusal(directory);
assert(refusal.legal.every(row => !row.result.ok && row.result.error === "invariant_failure" &&
  row.frames.length === 0 && row.sameRows && row.phaseBefore === row.phaseAfter));
console.log("Recorded the composed close, founder and interruption rejections, and PTY refusal.");
