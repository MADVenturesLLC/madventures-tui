DEC-20261210-01 Addendum 1: the time limits of three CI jobs

> **Status:** ISSUED
> **Repository:** `MADVenturesLLC/madventures-tui`
> **`origin/main` when drafted:** `998bf121e7b83aeca6ed9c84618ccc632760dc82`
> **Amends:** `DEC-20261210-01` C2, and how the item of its Part D that bars a change to a path outside B29 or to a gate on `main` is read for the commit of B1
> **Pull request:** 263, head `a766483b651f90726de32b1a3f6b1b36ad2d9048` when drafted

I, Michael Daley, Founder of MAD Ventures, rule as follows.

## Part A: Basis

A1. **The filing.** Under C2 of `DEC-20261210-01`, the filing session `session:claude-code/tui-dec-20261210-01-filing`, under my filing prompt with SHA-256 `39a1f6bf8ce493b65547e59b1f4cd1e0dd786a6fdfcfcaaadd23f1faaacba61b`, transfer commit `7ec07ac71fb573cceab248e5fade89b302d3c52f`, committed the act, SHA-256 `a1798c0902d974acbc2ee67e64e2fbf0a93124588f6beffdd2e2ea5f29564873`, from transfer commit `574f0a7f6ca3dfd097b29c86ad2f93dfa8f84002`, with Addendum 1 of `DEC-20261201-01` and the entry of C1, as `a766483b651f90726de32b1a3f6b1b36ad2d9048` on `main` `998bf121e7b83aeca6ed9c84618ccc632760dc82`, tree `31dcc522c39e8df5fc3e73f4e89bf9ab9b12fbf0`, and opened draft pull request 263 from `docs/dec-20261210-01-filing`. The commit changes three paths, none under `.github/`. The tree of `998bf121e7b83aeca6ed9c84618ccc632760dc82` is that of H3's head `890785108109294fb51302f39e736abdea27eb21`.

A2. **The cancelled job.** CI run `48546236767` ran at that head. In its attempt 1, `Verify (macOS)`, job `149151035778`, passed its steps Typecheck, Test and Test (non-UTC timezone) and was cancelled at 12:45:36 UTC on 2026-12-10, after 919 seconds, in its step Task 34 scripts (arch + phase3a), with the annotation "The job has exceeded the maximum execution time of 15m0s". I re-ran the failed job once, as `decivantiq`. Attempt 2 started at 13:17:45 UTC; its `Verify (macOS)`, job `149180595251`, passed the same three steps and was cancelled at 13:33:11 UTC, after 920 seconds, in the same step, with the same annotation. No step failed in either attempt. Every other check at the head succeeded: `Verify`, in 449 seconds, both `tui-chaos` jobs, `attribution-shape`, `validate-code-review`, in 366 seconds, `code-review`, CodeQL and every Analyze job; `fork-pr-notice` was skipped.

A3. **The trend.** `Verify (macOS)` succeeded in 400 seconds in run `45065119567` on 2026-11-22, in 631 seconds in run `46302088542` on 2026-11-29, in 774 seconds in run `46565315040` at the head of pull request 261 on 2026-12-01, in 874 seconds in run `46795410203` at H3's first head `65883f2f137efc7eff2ea47bc0cee27975216d80`, and in 872 seconds in run `48059710976` at H3's head, whose code this head carries unchanged. There its steps Test and Test (non-UTC timezone) took 393 and 373 seconds; at this head, in attempt 1, they took 413 and 404. The job now needs more than its 15 minutes, and M6 adds tests to it. `Verify` and `validate-code-review` each run the full suite once, on Ubuntu, under a limit of 10 minutes.

A4. **The limits.** At `a766483b651f90726de32b1a3f6b1b36ad2d9048`, as on `main` at `998bf121e7b83aeca6ed9c84618ccc632760dc82`, `.github/workflows/verify.yml`, git blob `f6672ea02e2c53f63311245fbd7eff9fa917cb14`, SHA-256 `39fb44de0e2d5d121f51b49907a215a1684b9c9c1ba938133e5c9ff594b1425a`, 105 lines, sets `timeout-minutes: 10` on line 19, for the job `Verify`, and `timeout-minutes: 15` on line 71, for the job `Verify (macOS)`; `.github/workflows/code-review.yml`, git blob `e8ae8e831bc9160b3d28ab08d40a0e3469b63dc9`, SHA-256 `b78324a5b7f60b07291bfc3fe40f8bb06b359ca3376be16fab056ae086717e36`, 244 lines, sets `timeout-minutes: 10` on line 43, for the job `validate-code-review`. Limits of 20, 30 and 20 minutes give each job at least twice the time it took at this head or, for `Verify (macOS)`, at H3's head.

A5. **Where the limits apply.** A run started by an event of a pull request reads its workflows from the pull request's merge commit, so a commit on the branch of pull request 263 that raises the limits governs the runs at the head it makes. A re-run uses the merge commit of the run it repeats, so a re-run of run `48546236767` keeps the limit of 15 minutes, as its attempt 2 did. Pull request 246 showed the first under `DEC-20261117-01` Addendum 1: its CI run `44204961492` failed at its first head `07f9620159b44a62669aa191d572adc21501672b`, and its CI run `44212654759` succeeded at `f204b0c731c624aad17002008f8973aa9ab3b762`, after its repin.

A6. **Governance paths.** `.github/` and `docs/decisions/` are governance paths under `AGENTS.md`, as `DEC-20261031-01` amended it. C2 of the act has the filing pull request change nothing but its three paths, so the change of the limits on that pull request needs this addendum.

A7. **The drafting assistant.** It drafted `DEC-20261210-01`, its filing prompt and this addendum. When it wrote C2, it did not foresee that `Verify (macOS)` would pass its limit at the head of the filing, though the job had taken 872 of its 900 seconds at H3's head. It has not run the changed workflows. That is not an independent review.

## Part B: Founder rulings

B1. **The change.** Pull request 263 gets one further commit on its branch, whose parent is `a766483b651f90726de32b1a3f6b1b36ad2d9048`. In `.github/workflows/verify.yml` it changes line 19, of the job `Verify`, from `timeout-minutes: 10` to `timeout-minutes: 20`, and line 71, of the job `Verify (macOS)`, from `timeout-minutes: 15` to `timeout-minutes: 30`. In `.github/workflows/code-review.yml` it changes line 43, of the job `validate-code-review`, from `timeout-minutes: 10` to `timeout-minutes: 20`. It changes nothing else in those files. The same commit adds this addendum unchanged as `docs/decisions/DEC-20261210-01-addendum-1-job-time-limits.md`. It changes no other path. A Claude Code filing session makes it under a message I sign.

B2. **C2 of the act.** The filing pull request of C2 holds the commit of C2 and the commit of B1, and "docs-only" and "It changes nothing else" in C2 are read with B1. It merges only when `Verify`, `Verify (macOS)` and `code-review`, the checks the rules on `main` require, and every other check at the head that the commit of B1 makes have succeeded there, other than `fork-pr-notice`, which is skipped, and the check of the GitHub app `cursor`, which under `DEC-20261112-01` B7 is not a check, review or gate. It touches `docs/decisions/` and `.github/`, so under `AGENTS.md`, as `DEC-20261031-01` amended it, it merges only by an act of mine naming that head. M6's builder session starts only after it merges.

B3. **The two cancelled attempts.** Each attempt of `Verify (macOS)` at `a766483b651f90726de32b1a3f6b1b36ad2d9048` ended at the limit of A4, not at a failing test. Neither is a gate of anything, and nothing rests on either. `DEC-20261023-01` B5 says "A failed run is never rerun unchanged to obtain a pass."; its B1 says "Part B applies to every builder prompt and every review prompt I sign after this act is on `main`, for the rest of Phase 3A, including the correction of Part C." My re-run of A2 was mine, of a CI job of a filing pull request, under no such prompt, and I record it here. No run at `a766483b651f90726de32b1a3f6b1b36ad2d9048` is re-run again, and no run at the head of B1 is re-run to obtain a pass. If a check of B2 fails at that head, the filing session stops and reports, and the next step is mine.

B4. **Counting and scope.** These are new Founder rulings, which Phase 3A plan section 11.3 does not count. The commit of B1 changes the time three jobs of the CI may run. It is not M6's work and adds no round; B29 of the act still bars M6 from changing the workflows under `.github/`. The item of Part D that bars a change to a path outside B29 or to a gate on `main` governs M6's work, as the filing of C2, also outside B29, shows; the commit of B1, like that of C2, is not M6's work, and changes no gate on `main`, the gate of Phase 3A design §4.2 that B36 names among them, so that item does not reach it. Nothing else in `DEC-20261210-01` changes.

## Part E: Signature

Signed:

— Michael Daley

Date: 2026-12-10

Actor-Id: founder
