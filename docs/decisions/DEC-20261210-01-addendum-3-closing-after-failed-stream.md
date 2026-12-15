DEC-20261210-01 Addendum 3: the malformed-host test after a failed fact stream, and the builder prompt's checks of paths

> **Status:** ISSUED
> **Repository:** `MADVenturesLLC/madventures-tui`
> **`origin/main` when drafted:** `b8e39d52dcf85839332acfc612ebe8e6dcc109e5`
> **Amends:** `DEC-20261210-01` B29, and how its B28 and B33 are read, for the two files of B1 and the run of B3; how my M6 builder prompt, SHA-256 `e83adc1506ee0ab713a87ac6f1fba63bf4004c675ce81f3c560200611ef3b9f3`, its THE WORK, YOUR OWN DEFECTS, EXISTING TESTS, the procedure for breaks, THE FULL RUN AND THE GATES, THE BUILD LOG and FINAL REPORT among it, is read with B1, B3 and B4 and with `DEC-20261212-01` B4

I, Michael Daley, Founder of MAD Ventures, rule as follows.

## Part A: Basis

A1. **The halt.** M6's builder, `session:codex/3b-m6-r1`, resumed under my second resume message, SHA-256 `3e47007e1d7cb6b91a60c2795412974596bbf479804da1808537fdbdd7753a60`, and halted a third time at `ec243635dc7bbb28e57114c97e9abaa650f7277a` on `build/3b-m6-r1`, with the change of B22 uncommitted in its worktree. Its report, SHA-256 `b04c4cc125622629b9ece3096ab8649d071e4b3bb58e1799f6d5345549e0f80e`, and its logs 235, 238 and 240, which I copied to the transfer branch under `transfer/m6/halt-3/`, record:
1. the changed runtime check of my second resume message passed, in log 235;
2. in log 238, at the uncommitted change of B22, the two new tests of `test/phase3b/m6-termination.test.ts`, "the live terminator rejects a failed fact stream after its processes exit" and "a failed fact stream leaves founder close at durable session_closing", passed, and the existing test "malformed payloads and unknown tags interrupt each live monitor without client bytes" of `test/phase3b/malformed-host.test.ts` failed with `ReducerError: session_closing requires phase active, found closing`, thrown from `RuntimeBroker.founderClose` called at line 64 of `test/phase3b/malformed-observation.ts`;
3. that test passed at the binding base and in the check of B24 item 1 with `build.ts` as at the base;
4. the change was not run again unchanged.

A2. **Why it fails.** Line numbers are as at the binding base. In that test the host's malformed frame makes the monitor report `identity_mismatch`, and the build interrupts the session (`packages/supervisor/src/build.ts` lines 715 to 724): `RuntimeBroker.interrupt` (`packages/broker/src/runtime-broker.ts` lines 330 to 356) writes `session_interrupted`, invalidates the token, writes `session_closing` with closure kind interruption, and awaits the terminator before it writes `session_closed`. The faulting host's fact stream ends with the malformed-frame error. Under B22 the terminator records that rejection and rejects, so `session_closed` is never written and the session stays at durable `closing`; `build.ts` lines 722 and 723 catch that rejection and close every host's standard input. At the binding base:
1. line 57 of `test/phase3b/malformed-observation.ts` waits until the phase is `closed`, which under B22 does not come;
2. line 64, in the cleanup, makes a founder close whenever the phase is not `closed`, which at `closing` asks the ledger for a second `session_closing`, and the ledger refuses it;
3. line 15 of `test/phase3b/malformed-host.test.ts` expects the phase at the end to be `closed`.
M3 added both files in commit `9a6ed3f38329543e3f9e00e575139efceb773ef6`, and changed the helper in `5cd9c7277c3e73fe53da4d7a5618b325e7a562db`; at the binding base they have SHA-256 `f223fbe50152aba5f305e3d831da97f84427931c3d1e4caa93c2abab50bdcf92` and `fade1a936629e25564abbdbd0d6cd21c6c1930f65304eb9777e910ee8c97464d`. B29 keeps the tests and helpers M1 to M4 added, but for M4's test of `DEC-20261201-01` B33, and my builder prompt's EXISTING TESTS keeps both files byte-identical. B33 makes a change of them a halt.

A3. **What the base test proves, and what is observable.** At the base, a phase of `closed` within the observation's deadline of 1,700 ms (`malformed-observation.ts` lines 95 to 98) shows that the terminator returned, which it does only when every governed process and group it watches is gone. Under B22 the terminator returns, by rejection, within that deadline only on the path of a recorded error, after the processes are gone; at its outer bound of 5,000 ms it would reject later than the deadline. A phase of `closing` alone shows nothing of that: the session reaches `closing` before the terminator runs, and the rejection writes no row. The code at the base exposes existing hooks for tests in `packages/broker/src/pty-host-supervisor.ts`, among them `closeStdinCallCountForTest` (line 138) and `escalationPhaseForTest` (line 220). A count of `closeStdin` calls is not by itself a signal of the rejection: on the faulting host, besides the terminator's own call (`build.ts` line 601) and the call on each host after its rejection (`build.ts` line 723), the escalation can make one more when its acknowledgement deadline passes (`pty-host-supervisor.ts` lines 1204 to 1206). Which observation, within the helper, deterministically shows that the terminator has returned is task detail; the drafting assistant has not shown one by a run.

A4. **A gap of `DEC-20261212-01`.** Its B4 lets the candidate commit add `apps/madbridge/src/commands/host-facts.ts`, and has THE WORK, R6 and HALTS of my builder prompt read with it. THE FULL RUN AND THE GATES also checks, in its `git diff --name-status B HEAD` check, that M6 adds at most one file under `apps/madbridge/src/tui/live/` among the production files it adds, and that `git diff --name-only --diff-filter=A B HEAD -- apps/madbridge/src` lists at most one file, under `apps/madbridge/src/tui/live/`; that file would fail both.

A5. **The drafting assistant.** A Claude Code session drafted this addendum and read A1 to A4 from the builder's report, its logs, my builder prompt and the code at `998bf121e7b83aeca6ed9c84618ccc632760dc82`. A fresh agent of the same kind checked the draft. That is not an independent review.

## Part B: Founder rulings

B1. **The two files.** B29 also lets M6 change these two files, in the commit of B22 and for B22 alone, and only so:
1. in `test/phase3b/malformed-host.test.ts`: line 15, so that it expects the phase at the end to be `closing`; and, as new assertions after it, that the ledger's event types that the helper returns include `session_closing` and do not include `session_closed`;
2. in `test/phase3b/malformed-observation.ts`, within line 5, `observeHostFault` (lines 38 to 59), the body of lines 85 to 108, and line 64, and nowhere else:
   (a) line 5, so that it also imports, from the same module, existing hooks for tests that the observation of (b) needs;
   (b) the observation of the close, so that it ends only when the close has settled: either the phase is `closed`, as at the base, or the phase is `closing` and the terminator has returned, by an observation that is deterministic, that no earlier step of the terminator can satisfy, and that, under the break of B2, cannot accept `closing` before `session_closed` is written; the builder's task detail names it and why it is deterministic, and the build log shows it;
   (c) a read of the event types of `t.build.state.ledger!.readAfter(0)` before the cleanup closes the ledger, and their return by the helper;
   (d) line 64, so that the cleanup makes no founder close when the phase is `closing`, and makes it, as at the base, when the session is active.
Every other assertion of the test, and every other step of the helper, the drain of every host's facts, the check that the host's process is gone and the releases of its `finally` among them, stays as at the binding base. If no observation with the properties of item 2(b) can be made within those lines, the build halts and does not wait otherwise. The build log lists each change with its diff. I rule that these changes do not weaken the test: a close settled at `closing` within the deadline shows, as `closed` did at the base, that the terminator returned only after the processes were gone, and the test now also asserts that no `session_closed` was written.

B2. **Its break.** The builder prompt's break 2a, the handler of `build.ts` line 591 that records no error, must also fail the test of B1, at the assertion of line 15, as well as the test of B28 item 2. Under that break the close settles at `closed`, which item 2(b) accepts, and which it may not anticipate by accepting `closing` before `session_closed` is written, so the run reaches that assertion.

B3. **Other existing tests.** Before the commit of B22, at the change of B22 with the changes of B1, the builder runs bare `bun test` once, under the builder prompt's THE LOAD and THE TEST RUNTIME, logged. If any test of the binding base other than the test of B1 fails, the build halts and reports each such test by file and name with its failure, before the commit; I rule on all of them at once; this is stricter than B33 and YOUR OWN DEFECTS, under which a failure your own change causes is yours to correct, and it holds for this run alone. This run is not the full run of THE FULL RUN AND THE GATES, which stays where it is.

B4. **The builder prompt's checks.** For M6, my builder prompt is read with B1 and with `DEC-20261212-01` B4:
1. THE WORK's rule that no other existing file gains an import admits the import of B1 item 2(a); EXISTING TESTS keeps the two files of B1 byte-identical but for the changes B1 allows;
2. in THE FULL RUN AND THE GATES, the files it lets M6 modify include the two files of B1; its exclude pathspec covers them; its list of modified test files may hold `test/phase3b/malformed-host.test.ts` besides the five of EXISTING TESTS; its check of each modified file's diff checks each of the two files against B1; and both its `git diff --name-status B HEAD` check of the files M6 adds and its check of files added under `apps/madbridge/src` admit `apps/madbridge/src/commands/host-facts.ts` besides at most one file under `apps/madbridge/src/tui/live/`;
3. for break 2a, the procedure for breaks runs both files that must catch it in one run, as log 238 ran them;
4. THE BUILD LOG's closing part and FINAL REPORT list the changes of B1 and the file of `DEC-20261212-01` B4 among the changes of existing files and the files added.

B5. **Counting and scope.** These are new Founder rulings, which Phase 3A plan section 11.3 does not count. This addendum takes effect when I sign it. It is filed unchanged as `docs/decisions/DEC-20261210-01-addendum-3-closing-after-failed-stream.md` by the filing of the act that records M6's verdict; until then the transfer branch holds it. It changes no production file and no path beyond B1, and, beyond B1 to B4, nothing else in `DEC-20261210-01`, its Addenda 1 and 2, `DEC-20261212-01` or my builder prompt.

## Part E: Signature

Signed:

— Michael Daley

Date: 2026-12-13

Actor-Id: founder
