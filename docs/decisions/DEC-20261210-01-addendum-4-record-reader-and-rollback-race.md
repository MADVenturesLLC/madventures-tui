DEC-20261210-01 Addendum 4: the capability-record guard after DEC-20261212-01, and the rollback failure of the candidate's full run

> **Status:** ISSUED
> **Repository:** `MADVenturesLLC/madventures-tui`
> **`origin/main` when drafted:** `b8e39d52dcf85839332acfc612ebe8e6dcc109e5`
> **Amends:** `DEC-20261210-01` B29, and how its B26, B31 and B33 are read, for the test of B1 and the runs of B3; how my M6 builder prompt, SHA-256 `e83adc1506ee0ab713a87ac6f1fba63bf4004c675ce81f3c560200611ef3b9f3`, its THE ORDER, YOUR OWN DEFECTS, EXISTING TESTS, THE LOAD, HALTS, THE FULL RUN AND THE GATES, THE BUILD LOG and FINAL REPORT among it, is read with B1 to B5; and `DEC-20261023-01` B5, for the runs of B3 alone

I, Michael Daley, Founder of MAD Ventures, rule as follows.

## Part A: Basis

A1. **The halt.** M6's builder, `session:codex/3b-m6-r1`, resumed under my third resume message, SHA-256 `854e3ead0953ac5b320cb37db54af774d99850566b63be0b222d74a0b92a23a0`. It halted a fourth time at its candidate commit `fb08c6fce2516fd2a96bf9f15b894fcda1d8bfe9` on `build/3b-m6-r1`, with a clean worktree. Its report has SHA-256 `0137db10134e617ed6b90418f614e921c9c68614626b8d9496776e5e5f0c1b9d`. I copied it to the transfer branch under `transfer/m6/halt-4/`, with:
- its logs 436 and 438;
- the log index;
- the commits since the binding base, and their diff;
- the build log at that commit.

They record:
1. the frozen install, the typecheck, the 133 targeted tests and the breaks passed;
2. the full run of log 436, SHA-256 `c68da5ff6e6080ccaf866326353d38e22458f81150a906f60c43053c2c0b5b9d`, ended 2,262 pass and 2 fail, across 204 files;
3. both failing tests passed at the baseline (log 028) and in the bare `bun test` run of Addendum 3 B3 (log 273);
4. log 438, SHA-256 `e37fc9532b16748f4163b4d9760d263d422d277b1b3969e86b634b0070794950`, shows that neither test file differs from the binding base, and neither do `test/phase3b/offline.ts` or `packages/broker/src/pty-host-supervisor.ts`.

A2. **The first failure.**
- **The guard:** at the binding base, line 935 of `test/phase3a/evidence-pipeline.test.ts` (SHA-256 `a9a97aa526dc67ff75c05bd8857e2ecfbc039bb7823f96b4e5df67200bd9f10a`), in the test "no capability record is treated as a live authorization", asserts that the production files under `apps/` and `packages/` that call `readCapabilityRecords`, `latestFreshRecord` or `freshRecord` are exactly `packages/storage/src/capability-store.ts` and `packages/supervisor/src/preflight.ts`.
- **What tripped it:** `DEC-20261212-01` B3 has `start` take each surface's `cli_version` from the capability record that `latestFreshRecord` would select. The candidate's `apps/madbridge/src/commands/start.ts` does so:
  - it calls `readCapabilityRecords` and selects as `latestFreshRecord` does (`packages/storage/src/capability-store.ts` lines 146 to 150), without its freshness test;
  - it takes only that record's `cli_version`, and only when the record's `binary_sha256` equals the hash `start` computed;
  - when it selects no record, or the hashes differ, it ends fail-closed with a typed error before preflight. So its reading can refuse a start, and never admits one.
- **Unchanged:** preflight still decides whether a fresh, passing record exists, and fails closed without one.
- **Not foreseen:** `DEC-20261212-01` did not foresee the guard, and B29 keeps that file as at the binding base.

A3. **The second failure.** The test "madv code 42 gives provider_error before activation" of `packages/adapter-madv-surface/test/exit-causes.test.ts` failed in log 436. The test's stand-in wire reports exit code 42 (its lines 29 and 46), and the build fails reattestation. Then, in the test's cleanup:
1. `closeOfflineBuild` (`test/phase3b/offline.ts` line 73) called `rollbackBuild`;
2. the rollback's escalation (`packages/supervisor/src/build.ts` line 334) wrote the terminate command to the PTY host;
3. the write of the host's standard input failed with `ENOTCONN` (`packages/broker/src/pty-host-supervisor.ts` line 487). The `send` of lines 480 to 498 tolerates `EPIPE` there, and rethrows any other error.

The other seventeen cases of that file passed in the same run. The rollback's loop over the hosts, `build.ts` lines 315 to 360, is outside what B29 lets M6 change, and M6 did not change it.

I read the failure as a race in code M6 did not change: the PTY host's standard input is no longer connected when the rollback writes its terminate command. The cause is not established. No run has shown that M6's changes make the race more likely, and none has shown that they do not.

A4. **The drafting assistant.** A Claude Code session drafted this addendum. It read A1 to A3 from the builder's report, its logs and diff, and the code at `998bf121e7b83aeca6ed9c84618ccc632760dc82`. A fresh agent of the same kind checked the draft. That is not an independent review.

## Part B: Founder rulings

B1. **The guard.** B29 also lets M6 change line 935 of `test/phase3a/evidence-pipeline.test.ts`, and nothing else in that file. The change makes the expected list `["apps/madbridge/src/commands/start.ts", "packages/storage/src/capability-store.ts", "packages/supervisor/src/preflight.ts"]`.
- **The commit:** the builder makes the change, runs that file alone at the change, and then commits it. The commit is its own, after the candidate commit, where YOUR OWN DEFECTS places a correction. Its message names B1 of this addendum, and the build log lists it with its diff.
- **Not a gate test:** that test is not a test that asserts the gate under B26 and YOUR OWN DEFECTS.
- **Not a weakening.** I rule that the change does not weaken the test:
  1. it still names every caller exactly;
  2. `start.ts` reads a record only to supply the `cli_version` of `DEC-20261212-01` B3, and that reading can only refuse a start;
  3. the rest of the test is unchanged: its order of probes, its refusals on identity and authentication, and its refusals of a missing, failing or ineligible record.

B2. **No other change for the guard.** If any other test fails because of the reader of `DEC-20261212-01` B3, the build halts and reports it.

B3. **The rollback failure: a measurement.** The failure of the test "madv code 42 gives provider_error before activation" in log 436 is treated as an unexplained failure of a test of the binding base, in code M6 did not change. Its path: `closeOfflineBuild` at `test/phase3b/offline.ts` line 73, then `rollbackBuild`, then the escalation at `packages/supervisor/src/build.ts` line 334, then `ENOTCONN` at `packages/broker/src/pty-host-supervisor.ts` line 487. It is not treated as a failure of M6's work. It is not a verdict, and it adds no round.

After the commit of B1, and before the next full run, the builder measures it:
1. **The runs:** after one logged wait under THE LOAD, and with the runtime check of THE TEST RUNTIME, the builder runs `packages/adapter-madv-surface/test/exit-causes.test.ts` alone at least twenty times, one run after another, in one logged command. That command records each run's summary lines and, for a failing run, its error lines. This is the form YOUR OWN DEFECTS gives for an intermittent failure.
2. **What they are:** these runs measure how often the failure occurs. They are not a rerun to obtain a pass. Their results do not clear the failure of log 436, which stands as recorded. `DEC-20261023-01` B5 is read so for these runs alone.
3. **A failure in them:** a failure of any test of that file with `ENOTCONN` on that path is recorded, is not a halt, and the runs continue. Any other failure halts as B33 says.
4. **What the build log records:** how many runs failed, whatever the count, which is neither a pass nor a halt.
5. **No base runs:** the files on that path are byte-identical to the binding base (log 438), but for `packages/supervisor/src/build.ts`, whose changes by M6 lie in `terminateLiveGovernedProcesses` alone, outside `rollbackBuild`. So no runs at the binding base are made.

B4. **The next full run, and the gates.** After B3, the full run of THE FULL RUN AND THE GATES runs at the head as that section says. B31 is unchanged: bare `bun test` must end with 0 fail.
1. If the full run or a gate fails only by tests of that file, with `ENOTCONN` on the path of B3, the build halts and reports the count of B3. I rule then.
2. Any other failure is as B33 and YOUR OWN DEFECTS say.

B5. **The builder prompt's checks.** For M6 my builder prompt is read with B1 to B4:
1. EXISTING TESTS keeps `test/phase3a/evidence-pipeline.test.ts` byte-identical, but for line 935 as B1 allows.
2. In THE FULL RUN AND THE GATES:
   - the files M6 may modify include that file, and the exclude pathspec covers it;
   - the list of modified test files may hold it, besides the five of EXISTING TESTS and the test of Addendum 3 B1;
   - its diff is checked against B1;
   - the order of the commits admits the commit of B1 after the candidate commit.
3. THE BUILD LOG's closing part and FINAL REPORT list the change of B1, the log of its run, the count of B3 and this halt.

B6. **Carried to M7's act.** The failure of B3, and the race I read in it, is carried as a finding to the act that commissions M7. The rollback writes a terminate command to a PTY host whose standard input may no longer be connected, and `send` tolerates `EPIPE` but rethrows `ENOTCONN`. This addendum changes no production file for it.

B7. **Counting and scope.** These are new Founder rulings, which Phase 3A plan section 11.3 does not count. This addendum takes effect when I sign it. It is filed unchanged as `docs/decisions/DEC-20261210-01-addendum-4-record-reader-and-rollback-race.md` by the filing of the act that records M6's verdict; until then the transfer branch holds it. It changes no production file and no path beyond B1. Beyond B1 to B6, it changes nothing else in `DEC-20261210-01`, its Addenda 1 to 3, `DEC-20261212-01` or my builder prompt.

## Part E: Signature

Signed:

— Michael Daley

Date: 2026-12-13

Actor-Id: founder
