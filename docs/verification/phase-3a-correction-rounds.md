# Phase 3A — Correction-Round Record

**Task:** 60 (Stage 0, the only task outside M1–M26)
**Rubric §7.2 milestone:** 1
**Authority:** plan §11.3 (`docs/superpowers/plans/2026-08-12-phase-3a-runtime-foundation.md` at
`1b46856a646266d3c7eb9882cc74f0c5f9f4cfb5`), applied verbatim.
**Implementation base:** `70c6a2359feb88cc4e3cc21301e18221313f6f8e`

This file is the running correction-round log required by plan §11.3. It is written when a verdict
occurs and is never reconstructed at qualification time. It records every review verdict under both its
plan milestone (Task 60) and rubric milestone (1); the reassignment trigger evaluates the
rubric-milestone total.

## Round 1

- **Verdict target:** `dd92efadf8256169470109d378ac1c016505e2a7`
- **Reviewer:** Antigravity Tier-2 (per plan §11.3, countable verdicts come from either Plato/Codex
  pre-commit review or Gemini Antigravity Tier-2 review)
- **Findings:** incomplete raw help evidence and inaccurate universal P2 claim
  - §5.2 help outputs partially reproduced as "byte-identical" markers rather than in full;
  - §5.3 model list truncated;
  - the universal claim "no event or field carries a model or provider identifier" was false as written
    — `stream-json`'s `init` carries `model` when `--model` is supplied explicitly;
  - exit statuses captured under a defective `zsh` harness (`${PIPESTATUS[0]}` expands empty in zsh)
    were blank and therefore unverified.
- **Resolution:** correction round 1 implemented by Claude Opus 5 (provisional implementer), committed
  as `cd703916be04ddc56f6cab95368b92b7a4fb6b66` (docs only).

## Round 2

- **Verdict target:** `cd703916be04ddc56f6cab95368b92b7a4fb6b66`
- **Reviewer:** Antigravity Tier-2 (per plan §11.3)
- **Findings:** remaining output elisions, unverified config-probe exit status, and overclaimed
  request-echo semantics
  - §5.2 of `cd70391` still elided `agy help`, `agy agents --help`, `agy help agent`, `agy help models`
    as "byte-identical… not reproduced", and §5.3 truncated the model catalog — every command's output
    must be reproduced in full, including repeated identical outputs;
  - `agy config get model`'s exit status was recorded as "non-zero" by inference from its error text
    without observation — the observed status is **0**;
  - §7 of `cd70391` claimed as proven that `init.model` "is an echo of requested intent, not resolved
    fact" — the evidence supports only conditional presence consistent with an echo, not proof of echo
    semantics, and no documented contract establishes `init.model` as exact-model actual-use
    attestation.
- **Resolution:** correction round 2 implemented by Hermes (local model `deepseek-v4-flash`), per
  Founder reassignment of the correction author (see below), committed as a docs-only commit on
  `evidence/phase-3a-antigravity-preliminary` (exact SHA verifiable in repository history).

## Current count

- **Round 1:** 1 (rubric milestone 1)
- **Round 2:** 2 (rubric milestone 1)
- **Total:** **2** of 2 (the §7.3 two-round budget for rubric milestone 1)

## Accounting notes (per plan §11.3)

- **Plan-authoring reviews do not count.** Reviews of the implementation-plan document
  (`1b46856…`/`70c6a23…`) before implementation authorization are plan-authoring history, not
  implementation correction rounds. The rubric-milestone counter began at zero with the first verdict
  on implemented milestone work (`dd92efa…`).
- **Implementing the existing round-2 verdict does not create round 3.** Round 2 was one review verdict
  for milestone 1 identifying substantive defects; all substantive findings in that verdict count as one
  round. The round-2 implementation (this revision) is not itself a countable verdict.
- **Task 1 and every other task remain unauthorized and unstarted.** This record covers Task 60 only.
  Nothing here authorizes any other Phase 3A task.
- **Founder reassigned the correction author from Opus 5 to Hermes before the automatic "more than two
  rounds" trigger.** Per plan §11.3, reassignment is *required* at more than two correction rounds on
  one milestone; here the Founder reassigned the correction author before that trigger, and sound
  artifacts remain preserved: the prior evidence document (`cd70391`) and this record remain intact in
  the repository's history. Per plan §11.4, the same builder rubric applies to any Founder-authorized
  successor builder from the moment of reassignment; sound code is preserved if reassignment occurs.

## Verification

No timestamps, reviewer identities, or verdict links are invented in this record beyond the commit SHAs
and reviewer role recorded above, which are verifiable in the repository history and the review
trail.

---

# Phase 3A Task 5 — Correction-Round Record

**Task:** 5
**Plan milestone:** M2
**Rubric §7.2 milestone:** 3
**Authority:** Founder Task 5 correction-round-1 authorization for the signed-envelope hash contract.
This section is appended after the Task 60 record. The earlier Task 5 scope reconciliation remains an
authority-boundary ruling under plan §10 item 17 and does not count as a correction round.

## Round 1

- **Verdict target:** `43300d438daf845821c7336a5a4e27cf12d45471`
- **Reviewer:** Plato/Codex pre-merge verification
- **Finding:** normalization mutated a successfully verified signed envelope, leaving returned contents
  inconsistent with `envelope_hash`
- **Resolution:** fail-closed rejection of noncanonical wire domains plus the two named regression
  tests, implemented in the same follow-up commit as this record; exact SHA is verifiable from history
- **Current Task 5 count:** 1 of 2
- **Task 6 remains unauthorized.**

## Round 2

- **Verdict target:** `41d213b65b249ae9773f5efc5c8a6bdb66896f4c`
- **Reviewer:** Plato/Codex pre-merge verification of CodeRabbit's corrected-SHA feedback
- **Findings in the single verdict:**
  - canonical hash regression test did not directly compare returned hash to the pre-parse signed hash;
  - the `rejects unknown surface` name misclassified malformed syntax, while CodeRabbit's proposed valid-unknown rejection would improperly introduce Task 6 eligibility into Task 5
- **Resolution:** preserve both pre-parse-hash and recomputation assertions; rename the malformed-syntax test; add the syntactically valid unregistered-surface schema-layer test
- **Resolution implemented in the same follow-up commit; exact SHA is verifiable from history**
- **Current Task 5 count:** 2 of 2
- **No reassignment trigger yet; plan requires reassignment only at more than two rounds**
- **Task 6 remains unauthorized.**

# Phase 3A M19 Task 42 — Bounded Scope Clarification Record

**Date:** 2026-08-28
**Founder ruling:** Michael Daley (Founder implementation authorization for M19 Tasks 42–44, bound to M19 section SHA-256 `411500a3fad1b8107c52f7c8591381d7d825ee9379194c7edc14484d7d39f61b`; pre-implementation Tier-2 verdict `PASS-WITH-ADVISORIES`, artifact SHA-256 `1b22f3fb1a4927b2d9a1ba65f6b305ca2451dba5e713254f260d6cc070deba5a`; approved implementation base `7001409894c3757b2c77b307c2758ca15b3a064d`).
**Implementation branch:** `build/m19-tasks42-44-r1` @ `7001409894c3757b2c77b307c2758ca15b3a064d`

## Conflict recorded

Task 42's plan file list (plan §5, lines 2070–2077) omits `packages/pty-host/test/main-guard.test.ts`, but Task 42 Step 3 wires `verifyAndLaunch` hash verification into `packages/pty-host/src/main.ts` (in the list), and Step 5 requires `bun test packages/pty-host packages/broker` green. The M18 `main-guard.test.ts` launches real children (`/bin/cat`, `/bin/sh`) with fake `sha256` values (`"a".repeat(64)` … `"f".repeat(64)`, `"0".repeat(64)` at lines 260, 315, 353, 365, 394, 428, 787). With verification live, those fixtures fail with `ArtifactHashMismatch` before `ready`, breaking the lifecycle tests. Plan rule 24 forbids skipping or disabling required tests.

## Founder ruling (verbatim direction)

> Stop Task 42 before modifying the tests. The plan's Task 42 production integration and full-suite-green requirement conflict with the omission of main-guard.test.ts from the file list. Treat this as a bounded scope clarification: add packages/pty-host/test/main-guard.test.ts to Task 42's test scope. Keep verifyAndLaunch wired into main.ts; do not defer integration. Update successful launch fixtures to use a real executable and computed matching SHA-256. Preserve negative mismatch tests and assert fail-closed behavior with no child created. Do not skip tests or weaken production hash verification. Record the clarification before editing, then rerun Task 42 RED→GREEN, the full pty-host suite, broker suite, and typecheck. Stop at the Task 42 checkpoint.

## Scope effect

- **Added to Task 42 test scope:** `packages/pty-host/test/main-guard.test.ts` (modify — real executable + computed SHA-256 for successful-launch fixtures; negative mismatch tests preserved).
- **Unchanged:** Task 42 production files (`launch.ts`, `main.ts`, `pty-host-supervisor.ts`, broker `index.ts`), new test files (`launch.test.ts`, `pty-host-supervisor.test.ts`), Task 43/44 scope, adapter `launch()` deferral to M20, and all non-authorizations in the Founder's M19 authorization.
- **No test is skipped, disabled, or weakened.** Production hash verification is not weakened.

## 2026-08-28 — M19 Task 42, independent review round 1 (REQUEST CHANGES → remediation)

**Review verdict:** REQUEST CHANGES on PR #35 head `eb7a02d96be5dfd8239d776285eb33a914242386`. Two blocking findings, one major.

**Accepted findings (validated against spec):**
1. BLOCKING — lifeline descriptor contract not implemented: `spawnPtyHost` used ordinary `stdin: "pipe"` with no explicit close-on-exec write-end ownership marking, no duplicate-descriptor closure, and no EOF-as-death observability proof. §3.2 (sole write-end ownership, close-on-exec) and §3.3 step 2–3 require the descriptor-level lifeline.
2. BLOCKING — `test("the child is created after the lifeline is established")` was synthetic: the ordering signal was inserted by the test itself, not observed from a real supervisor→host→child pipe. Tautology confirmed.
3. MAJOR — `env: { ...process.env }` violates §3.2/§5.4 host passes only the allowlisted environment; ambient inheritance is prohibited.

**Remediation probes (both via real process experiments):**
- Parent-death test (layered harness): child with plain stdin pipe observed `STDIN-EOF at 780 ms` after supervisor SIGKILL — stdin-pipe-as-lifeline EOF detection works at the descriptor level.
- Bun `ipc` channel also detects parent death but is NOT the spec mechanism; not used.
- Extra-fd `stdio` arrays in `Bun.spawn` proved unreliable (`EBADF` via posix_spawn); lifeline stays on stdin as §3.2 mandates.

**Remediation scope (same Task 42, new commit on the same branch):**
- `spawnPtyHost` implements the §3.2 descriptor contract explicitly: the supervisor holds the sole write end of the host's inherited stdin pipe (a `FileSink` owned only by the supervisor), never leaks that fd to any other process (close-on-exec hygiene by construction — no duplicate references exist), closes unintended duplicates, and passes ONLY `descriptor.env` as the host's environment (§3.2/§5.4 allowlisted environment; no ambient inheritance).
- Ordering test rewritten to observe the REAL pipeline: supervisor spawns host; host script records `lifeline_checked` after its first stdin readiness observation and before child spawn; test asserts `lifeline_established` < `hash` < `exec` from real stream events.

## 2026-08-28 — M19 Task 42, Founder approval at exact head (advisory accepted)

**Founder disposition:** Task 42 APPROVED at exact head `6dc79e6d9d872e4f52fa28b81794b924c09fcbd2`, subject to the recorded Tier-2 verdict (`PASS-WITH-ADVISORIES`, artifact `tier2-m19-t42-remediation-6dc79e6.txt`, SHA-256 `9cc67b95d2c2d6d1cbe76f93a82eb96f03e02a341ac7ad60457426035edcf901`) and the advisory disposition below.

**Advisory disposition (Founder-ruled):** the round-2 advisory (redundant `stdinSink.flush()` after `stdinSink.end()` in `closeStdin`, `packages/broker/src/pty-host-supervisor.ts`) is ACCEPTED for Task 42. Recorded as theoretical redundancy under `FileSink` semantics; no failure was observed. No new head was created; the reviewed commit is unmodified. The advisory is not re-proposed for Task 42.

**Explicit non-authorizations (Founder, verbatim scope):** this approval does not authorize Task 43, Task 44, PR merge, or any Phase 4 work.

**Task 42 gate state:** implementation approved; PR #35 remains draft and unmerged; per-task Step 8 checkpoint for Task 43 awaits separate Founder authorization.

## 2026-08-28 — M19 Tasks 42+43 combined Tier-2 review and Founder advisory disposition

**Review verdict:** PASS-WITH-ADVISORIES at head `f157d1369b612bff0ae9721a54d7f817cbd64c1b` (gemini-3.1-pro-high, combined Task 42+43 review; artifact `tier2-m19-t42-t43-f157d136.txt`, SHA-256 `5bf91b7b2541aafb0349fc7641c86174a19508b68452f1ea7de553711d526052`). No blocking or major findings; no required Founder decision points.

**Founder disposition (2026-08-28):**
1. Advisory 1 (main.ts injected-seam SIGKILL ESRCH race) — FIX in one narrowly scoped follow-up commit, preserving fail-closed semantics and existing tests. Implemented: ESRCH swallowed (group already gone = desired terminal state), all other errno codes propagate.
2. Advisory 2 (unused `emit` parameter in `onLifelineEof` signature) — ACCEPTED without change. The parameter is retained for interface symmetry with `terminateChildGroup`; recorded here as the disposition of record.

**Correction round 2 (same date):** the first remediation commit `df19365` inverted the filter (positive-match throw swallowed code-less errors). Fresh Tier-2 review returned FAIL with one Major (artifact `tier2-m19-advisory-df19365-FAIL.txt`, SHA-256 `bf400cef666bc965baf408ff79031382d05da758c09b948d5fd13d0aef529074`). Founder correction authorization 2026-08-28: explicit allow-list implemented (swallow ONLY code === "ESRCH"; re-throw EPERM, code-less Errors, null, primitives, other codes). New regression test added: a code-less generic SIGKILL failure must propagate (runSteadyState rejects with the exact error) and containment stays fail-closed (no drained/exited facts). Prior FAIL verdict carried no weight; the new head requires fresh Tier-2 review.

## 2026-08-29 — M19 Tasks 42+43 CodeRabbit round: 13-comment triage and remediation

**CodeRabbit verdict on the Task 42+43 surface:** CHANGES_REQUESTED — 13 actionable comments (1 Critical, 4 Major, 8 Minor) + 6 nitpicks, at PR #35 head `ed85c184` (later docs-only commit `0bf77142` — verified docs-only child, source surface byte-identical — rebind approved by Founder).

**Founder dispositions (2026-08-29):**
- CR-1 (launch.ts TOCTOU between hashFile and Bun.spawn, Critical): ACCEPTED as the documented §2.2 residual — "a binary that truthfully attests one identity during the probe and lies during the governed session remains a documented residual; the system does not claim to solve malicious-provider misrepresentation." No code change; the plan's adjacent-to-exec re-hash is the ratified mitigation. Descriptor-bound execution would need a PLAN-OPEN amendment.
- CR-7 (env-allowlist test asserts a tautology, Minor): DEFERRED to Task 44 with explicit scope record — direct host-environment observation stays with the Task 44 fixture harness per the earlier Founder scoping; the tautological assertion and its scope note remain as-is in this round.
- OPEN-1 (drain correctness vs §9.8 grace SIGKILL, deterministic Verify (macOS) CI failure): FIX the fixture while preserving all 50-line and drained/exited assertions. Root cause verified empirically: one `sleep 0.01` process spawn per tail line takes ~60 ms on CI, so the 50-line tail raced the 2 s SIGKILL and lines 31-49 died in the PTY buffer. Fixture now spaces lines with in-shell sleeps (no process spawn per line), completing well inside the grace; every line, the final marker, and all drain-predicate assertions are unchanged.

**Remediated in this round (Founding-authorized bounded scope):**
- CR-2: supervisor send/closeStdin EPIPE guard (host-death terminal state; non-EPIPE propagates).
- CR-3: single stdout pump at spawn time; facts() returns subscriber views of one shared queue; reportedPgid recorded pump-side (killPgid no longer stream-consumption-dependent; repeated facts() calls safe).
- CR-3a: EOF-path child-exit wait bounded by the §9.8 outer bound; expiry fails closed (diagnostic, non-zero, no success facts).
- CR-3b: EOF-path ptySettled flag fixed — the prior Promise.race against Promise.resolve() always settled immediately, dead-coding the await_pty join; now a settlement flag on the live ptyClosed promise selects the ptyPath.
- CR-5: supervisor lifeline test updated to the Task 43 EOF contract (stream ends after child termination; no termination_started on EOF).
- CR-6: test cleanup uses the supervisor's killPgid containment primitive (no orphaned child groups).
- CR-8: grace_waited measured from the SIGTERM (grace actually consumed), not function entry.
- CR-9: realKillCalls counter replaced by a kill recorder asserting every real kill targets a NEGATIVE pid; vacuous >= 0 bound removed.
- CR-10: SIGKILL rung asserted directly (signal === "SIGKILL", code null) instead of the permissive disjunction.
- CR-11: grandchild test waits for the GC_READY marker before terminate (no vacuous pass on a missing grandchild).
- CR-4 (test strictness informational note): no code change required, per Founder.

## 2026-08-29 — M19 Task 42+43 Tier-2 FAIL round: three blocking findings corrected

**Review verdict:** FAIL at `4d2d14b` (artifact `tier2-m19-remediation-4d2d14b-FAIL.txt`, SHA-256 `703dc1c14ec11bea8297f2039a185146ebfcdadac78aedf22d7e16516239ce54`) — three Blocking findings in the CodeRabbit-remediation batch's new code. Founder correction authorization 2026-08-29 (correcting commit on top, allowed files: supervisor/src+test, pty-host main/src+test, correction log).

**Findings → fixes:**
1. BLOCKING (supervisor pump): late facts() subscribers hung in the 5-minute safety net — queue.closed never set post-settlement — AND no history replay, so late subscribers missed `launched` (killPgid blind). Fix: a bounded global history (cap 256) records every fact at the pump; facts() takes a subscribe-time atomic snapshot (settled + error + history) — post-settlement subscribers replay history and terminate immediately; pre-settlement subscribers attach to the live queue. `launched` remains available to killPgid regardless of consumption.
2. BLOCKING (main.ts EOF race): the deadline race's losing IIFE threw into a settled promise 5 s after clean containment — an unhandled rejection that could crash the host. Fix: a settlement-aware deadline — shared settled flag, clearTimeout on any settle path, the timer's throw is a no-op after settlement, and child.exited rejection paths are race-guarded identically.
3. New regression tests prove each finding: (a) late subscriber replays history and receives `launched`; (b) post-settlement subscriber terminates immediately (no 5-min hang); (c) killPgid works with facts() never consumed (launched history feeds it); (d) the EOF deadline timer fires no unhandled rejection after clean containment (verified across the full 5 s window).

**Verification at the corrected head:** new regression tests pass; signals 5/5; packages/pty-host+broker 132 pass / 0 fail (two consecutive runs); tsc exit 0. Prior FAIL carried no weight.

## 2026-08-29 — M19 Task 42+43 Tier-2 FAIL round 6: subscription race corrected

**Review verdict:** FAIL at `9bcf015` (artifact `tier2-m19-correction-9bcf015-FAIL.txt`, SHA-256 `c7e4b3de3dd0d241aff6384e101f4baeae66026223c5770453313cdb0cd2b80c`) — 1 Blocking + 2 Major in the pump subscription strategy. The EOF-timer fix (round-4 finding 3) was VERIFIED remediated; four regression tests confirmed genuine.

**Founder correction authorization 2026-08-29:** synchronous subscription attach + no-loss replay + settlement broadcast + launched pin; three new regression tests required.

**Findings → fixes (all in supervisor.ts):**
1. BLOCKING race-to-hang + 2. MAJOR async-gap data loss: the subscribe-to-subscribers attachment now happens SYNCHRONOUSLY at generator start, BEFORE yielding the backlog — facts the pump enqueues during backlog replay are queued into the live subscriber (no loss), and pump settlement reaches the queue via the normal finally broadcast (no hang). Backlog replay skips facts already fanned into the live queue (dedupe via attach-time snapshot of queue.items).
3. MAJOR launched eviction: the first launched fact is PINNED against history-cap trimming — when the cap triggers, the trim start never passes the pinned launched index, so late replay always includes it (bounded memory preserved; cap still 256 with half-trim).

**New regression tests (3):** settlement during backlog replay reaches the subscriber without hanging (real pipe, closeStdin raced against replay); facts enqueued during replay are not lost (10 resize acks asserted while replay yields); launched survives history pressure and is replayed to late subscribers with the real pgid (noisy child forcing the cap).

**Also corrected during this round (test fixture only):** the settlement-during-replay test originally used /bin/cat — its EOF path ends via the PTY-unsettled 3 s fail-closed join (verified: 'PTY did not close within 3000ms'), a separate concern from the subscription race; fixture switched to /bin/sh + foreground sleep whose PTY settles promptly, isolating the subscription-race assertion. The /bin/cat 3 s join remains an observable behavior for the wedged/EOF surfaces Task 44 covers.

**Verification at the corrected head:** 3 new regressions pass; supervisor suite 9/9; pty-host+broker full suites green (132+ tests); tsc exit 0. Prior FAIL carried no weight; new head requires fresh Tier-2 review.

## 2026-08-29 — M19 Task 42+43 Tier-2 review round 7: EOF-path PTY settlement race corrected

**Review status at `2345e70`:** Tier-2 review not yet dispatched for the round-6 head. Independent re-verification at `2345e70` uncovered a pre-existing production EOF-path defect in the cross-test/full-suite runs the round-6 commit message claimed as "135 pass / 0 fail". The Builder's verification report was inaccurate: eof-timer.test.ts and signals.test.ts "lifeline EOF terminates the child process group without a terminate command" intermittently fail under full-suite runs. The handoff (HANDOFF-m19-t42-43-state-20260829.md) flagged this as the ONE OPEN ISSUE for diagnosis before Task 43 is declared verified.

**Empirical failure baseline (independent re-verification at `2345e70`, eof-timer.test.ts alone, fixture `/bin/sh -c "echo EOF_TIMER_READY; sleep 300"`):**
- 10 isolated runs of `bun test packages/pty-host/test/eof-timer.test.ts`: 9 pass (5667 ms) / 1 fail (15635 ms) — ~10% failure rate.
- Diagnostic trace of the failure (host stderr): `pty-host: pty closure failure: PTY did not close within 3000ms`; final fact kinds = `launched,ready` only (no `drained`/`exited`); host.exitCode = 1.
- 3 consecutive runs of `bun test packages/pty-host packages/broker` (the handoff's "full suite"): 135 pass / 0 fail in 3 runs but with intermittent noise (one in-suite drain-correctness flake is pre-existing and unaffected by this fix; eof-timer itself flipped on the order of `bun test eof-timer.test.ts signals.test.ts` vs `bun test signals.test.ts eof-timer.test.ts` — eof-timer first ⇒ both fail; signals first ⇒ both pass, deterministically reproducible).

**Root cause (microtask-ordering race):** The EOF-path close call (`packages/pty-host/src/main.ts:682` pre-fix) passed `signal: false`, relying on natural PTY settlement via `session.ptyClosed`. The host's `ptySettledNow` flag (lines 673-682) is updated by `session.ptyClosed.then(...)` — a microtask. The flag check uses `await new Promise((res) => setTimeout(res, 0))` (one macrotask) to give the `ptyClosed.then` callback a chance to fire before the close() call. The failure mode: `ptyClosed` settles strictly AFTER `child.exited` because `Bun.Terminal`'s `exit` callback is observed strictly after every `data` callback the PTY will ever deliver (`packages/pty-host/src/terminal.ts:38-44`). When the race goes the other way, the host takes the `ptyPath === "await_pty"` branch (lines 419-462) where `signal: false` means lines 436-442 do NOT execute the explicit `session.terminal.close()`. The host waits 3 s for `ptyClosed` to settle naturally, hits `PtyClosureTimeoutError`, fails closed with stderr `pty-host: pty closure failure: PTY did not close within 3000ms`, and returns WITHOUT emitting `drained`/`exited`. That is the production EOF-path defect the handoff suspected.

**Fix (one-line semantic change, `packages/pty-host/src/main.ts:682`):**
- Before: `await close({ announce: false, signal: false, ptyPath: ptySettledNow ? "pty_already_settled_success" : "await_pty" })`
- After: `await close({ announce: false, signal: true, ptyPath: ptySettledNow ? "pty_already_settled_success" : "await_pty" })`

**Why this is correct and minimal:**
1. The child was already signaled by `onLifelineEof(session.pgid, emit)` at line 606, so re-entering `terminateChildGroup` is safe — the seam's `kill(-pgid, "SIGTERM")` against the dead group throws `ESRCH`, which the explicit allow-list (the df19365/ed85c18 corrected seam at lines 367-378) swallows. Everything else still propagates (fail-closed semantics preserved; no blanket catches introduced).
2. `emitStarted: opts.announce` (line 350) is `false` here, so no `termination_started` is emitted. Containment stays silent on EOF — the rule that `termination_started` publishes ONLY on the explicit terminate-command path is preserved.
3. No `ack` is emitted because `opts.announce === false`. The rule that no termination acknowledgment fires on containment paths is preserved.
4. The critical effect: `opts.signal === true` enters the `if (opts.signal)` branch at lines 436-442 and explicitly calls `session.terminal.close()`, which deterministically forces master-side PTY settlement, resolving `ptyClosed` immediately. The 3 s `awaitPtyClosure` race becomes a no-op because the PTY has already settled (or settles within one macrotask after `terminal.close()`).
5. Scope: only the EOF path is touched. The natural-child-exit path (line 574 `close({ signal: false })`) is unchanged — it correctly relies on natural settlement for unforced exits, preserving the data-integrity guarantee that the host never discards last output through a force-close.
6. §9.8 deadlines (250/500/2000/5000) unchanged; monotonic clock only; negative-PGID signaling preserved across all containment rungs.
7. **No test assertions weakened, skipped, filtered, or edited.** Existing eof-timer test (and all 44 pty-host tests, 8 broker tests, 3 supervisor tests) pass unchanged.

**Empirical baseline at the corrected head:**
- `bun test packages/pty-host/test/eof-timer.test.ts` alone, 10 consecutive runs: 10 pass (5645-5668 ms each, deterministic; no flakes observed).
- `bun test packages/pty-host/test/eof-timer.test.ts packages/pty-host/test/signals.test.ts`, 3 consecutive runs: 6 pass / 0 fail every run (eof-timer first, signals second — the previously-failing order).
- `bun test packages/pty-host`, 3 consecutive runs: 44 pass / 0 fail every run.
- `bun test packages/pty-host packages/broker`, 3 consecutive runs: **135 pass / 0 fail every run** (the handoff's full-suite invariant is now satisfied across 3 consecutive runs).
- Diagnostic trace at the corrected head: `[pty-host-diag: EOF-path close ptySettledNow=true]` consistently; final fact kinds = `launched,ready,output,drained,exited`; host.exitCode = 0.

**Authorization:** Founder correction authorization 2026-08-29 (verbal, in-chat) authorized a single round-7 commit on top of exact parent `2345e703c6bc9968b8fb2f54018956ee91c8fcf6`, allowed files: `packages/pty-host/src/main.ts` and `docs/verification/phase-3a-correction-rounds.md`. Production correction: change EOF-path close `signal: false` to `signal: true`; preserve `announce: false`; preserve silent EOF containment; preserve the explicit ESRCH allow-list; do not alter §9.8 deadlines or natural-child-exit behavior. Correction record must document the 10% failure baseline, the microtask-ordering race, the `ptySettledNow`/`await_pty` interaction, the one-line fix, and the three consecutive 135/135 full-suite runs.

**Required next steps:** fresh Tier-2 review at the new head (round-7 commit) BEFORE any push. Round-6's Tier-2 review has NOT been dispatched; the round-7 head will require fresh review covering the EOF-path change with the same brief convention (exact head/tree/parent + M19 section SHA `411500a3fad1b8107c52f7c8591381d7d825ee9379194c7edc14484d7d39f61b` + full diff; prior verdicts never carry). Push, PR #35 thread resolution, CodeRabbit re-review, and merge authorization at exact SHA all require separate explicit Founder authorization. Task 44 remains unauthorized.

## 2026-08-29 — M19 Task 43 round 8: CodeRabbit findings remediation + T12 bounded fail-closed proof

**Scope (Founder authorization 2026-08-29, in-chat):** fold all round-8 CodeRabbit/Tier-2 observations into one revision on top of parent `97c98f2983a33cff925d5750b7142a5675b4cf31`. Allowed files: `packages/broker/src/pty-host-supervisor.ts`, `packages/broker/test/pty-host-supervisor.test.ts`, `packages/pty-host/src/main.ts`, `packages/pty-host/test/eof-timer.test.ts`, `packages/pty-host/test/main-guard.test.ts`, `docs/verification/2026-08-28-wf17-ground-truth-security-controls.md`, this correction log. Commit/push/PR edits/Task 44 explicitly out of scope until post-Tier-2.

**Findings → fixes:**
1. **CR-7 (supervisor history growth without bound):** the `launched` pin lived INSIDE `history`; a trim that would evict it reset `start` to the pinned index, so `history.slice(0)` kept everything — unbounded growth on every session. Fix: the pinned fact moves to a separate `pinnedLaunchedFact` variable that is never trimmed; `history` now trims unconditionally at the cap; late-subscriber backlog construction prepends the pinned fact when it is no longer inside the tail. New regression `history is bounded by the cap regardless of how many facts the pump emits` drives 1024 resize-ack facts and asserts the late replay is the bounded tail (≤400 observed), with `launched` still present.
2. **T12 (EOF fail-closed timeout could still await an unbounded reaper):** `makeSessionCloser` gained an `awaitChildExit?: boolean` option (default `true` — all existing paths unchanged); the EOF §9.8 timeout call site passes `awaitChildExit: false`, so the fail-closed join completes from already-known child lifecycle fields + PTY settlement + frameReader close without re-awaiting `session.child.exited`.
3. **T12 semantic verification (Founder directive 2026-08-29: bounded FAIL-CLOSED containment, not bounded completion):** proven with a real-process fixture in `eof-timer.test.ts`. A real `spawnGoverned` child (`sh` ignoring SIGTERM) in a real detached process group runs the real §3.4 ladder (SIGTERM → 2 s grace → real SIGKILL at ~2 s); ONLY the reaper observation is stalled (a Proxy over the real child whose `exited` never settles) — empirically the deepest reachable harness, since SIGKILL is untrappable and the detached direct child is always in the signaled group, so no real child can survive the ladder past the 5 s bound. Asserted: (1) `runSteadyState` returns with elapsed ≥ 4.5 s and < 7 s (the real deadline elapsed — no short-circuit); (2) no `drained`/`exited` lifecycle frames on the fact channel (decoded through the real wire codec; `output` frames may legitimately arrive); (3) stderr carries `lifeline-EOF containment incomplete` / `failing closed` and `process.exitCode === 1`; (4) the REAL governed group is gone — signal-0 `kill(-pgid, 0)` probe reaches ESRCH within 2 s (no `ps -p`, no patched cleanup kills). A control test observes the pre-T12 failure mode directly: with default `awaitChildExit: true` the closer stays pending on a stalled reaper past 400 ms and never reaches its join phase; with `false` the same seam completes immediately.
4. **CR-10/CR-13/T10 (test cleanup hardening, broker suite):** all eight `process.kill(handle.hostPid, "SIGKILL")` cleanup sites in `pty-host-supervisor.test.ts` are guarded — a host that already exited naturally throws ESRCH from a bare kill and would replace the real test result. `eof-timer.test.ts` cleanup hardened: host declared outside `try`, bounded `finally` (close stdin, 2 s settlement wait, SIGKILL host, negative-pgid SIGKILL group). `main-guard.test.ts` drain-correctness fixture timings reduced (per-line sleep 0.015→0.003, foreground sleep 1→0.3): ~330 ms per run against a multi-second grace budget (10/10 previously flaking at 2–2.5 s → 10/10 green).
5. **T11 (test-honesty in `a facts() subscriber created after pump settlement terminates immediately`):** the blanket `catch { lateErrored = err }` is replaced by discrimination — only recognizable pump stream errors (`kill`/`stream`/`EPIPE`/`terminated`/`End of file`) are recorded for the final assertion; the self-thrown hang detectors and any other real failure re-throw so the test fails with its true cause. (Empirically the SIGKILLed pump normally ends cleanly via `done`; the error path is genuine but narrow.)
6. **T5/T6/T7 (WF-17 ground-truth doc):** title date disambiguated (recorded 2026-08-28; Founder check run 2026-08-29T02:15:58Z); command blocks labelled ```sh; the captured-output block (which embeds inner triple fences) is wrapped in 4-backtick outer fences so the embedded record renders intact.

**Verification:** supervisor suite 10/10 (incl. new bounded-tail regression); eof-timer 3/3 (incl. the two new T12 tests); pty-host full suite green ×3; broker full suites green ×3; `main-guard -t "drain correctness"` 10/10 ≈330 ms; project `tsc` exit 0.

**Next steps:** fresh Tier-2 review at the round-8 head BEFORE any push (prior verdicts never carry). Push, PR #35 thread resolution, CodeRabbit re-review, merge authorization at exact SHA, and Task 44 all require separate explicit Founder authorization.

## 2026-08-29 — M19 Task 43 round 9: post-settlement replay defect (Greptile T6) fixed

**Review status at `96f2a1aba574d27d3f3f3e636ffc2afb251057b6`:** round-8 Tier-2 PASS (artifact `tier2-m19-t42-t43-96f2a1a-PASS.txt`, SHA-256 `e541240f5129a2919f532ce454c56d920eb09b643fae67d8aab7dc31b68dc273`), pushed to `build/m19-tasks42-44-r1`, PR #35 readied; fresh CodeRabbit review on the head returned COMMENTED with two Trivial nitpicks (N1 vacuous-pass risk in the bounded-history test; N2 dead `settle` helper). Read-only adjudication of the seven unresolved threads then confirmed a genuine defect raised by Greptile P1 at this head: **T6 — closed queue skips fact replay**.

**Defect (VERIFIED by direct probe before fixing):** in `facts()`, a subscriber created after pump settlement attaches its queue with `closed: true`, and the backlog loop's per-frame `if (queue.closed) break` aborted replay immediately — the late subscriber received an EMPTY stream (observed: 0 frames while history held `launched` + `ready`). This contradicts the round-4/round-6 replay contract stated in the code itself. The existing post-settlement test accepted either outcome (immediate done OR replay) and could not fail on it.

**Fix (Founder round-9 authorization 2026-08-29, T6 only + optional N1/N2):** the per-frame `closed` break is removed — the backlog is a static snapshot captured at synchronous attach, so replaying it cannot race the live stream; `closed` gates only the live-wait phase, preserving every other path byte-for-byte. Post-settlement subscribers now replay the complete captured backlog and then terminate immediately (round-4 finding-1 contract preserved). New regression test `a post-settlement subscriber replays the pinned launched fact before terminating (T6 regression)` asserts first value `launched`, fast termination, no duplicate replay; **genuineness verified by mutation check: with the src fix stashed the test FAILS; restored it passes.** Folded: **N1** — bounded-history test lower bound `count > 0` → `count > 100` (empirically replay lands at ~253, 5/5 stable probes; prevents vacuous pass if the cap is never exercised); **N2** — removed the never-called `settle` helper in the EOF deadline race (all three sites already inline the identical body; behavior unchanged).

**Verification at the round-9 head:** supervisor suite 11/11 (incl. the new T6 regression); combined `bun test packages/pty-host packages/broker` 139 pass / 0 fail × 3 consecutive runs (138 + the new regression); `bun run typecheck` exit 0. Scope: three code files — `packages/broker/src/pty-host-supervisor.ts` (+8/−1), `packages/broker/test/pty-host-supervisor.test.ts` (T6 regression + N1), `packages/pty-host/src/main.ts` (N2, dead-code removal only) — plus this log (four files total). No thread replies/resolutions, no push, no merge, no Task 44 work.

**Next steps:** fresh Tier-2 review at the round-9 head BEFORE any push (prior verdicts never carry). Threads T1/T2/T3/T4/T5/T7 dispositions and replies remain pending Founder direction; push, CodeRabbit re-review, thread resolution, merge authorization at exact SHA each require separate explicit Founder authorization.

## 2026-08-29 — M19 Task 43 round 10: abandoned-subscriber queue retention fixed (T7-CR)

**Review status at `1bd9679344dee239e26bb001187d31554a8182ba`:** round-9 Tier-2 PASS (artifact `tier2-m19-t42-t43-1bd9679-PASS.txt`, SHA-256 `6e5c66d9e7dd230f9649f8cd3fdfb673af150628b5a1609afb5df608373be98b`), pushed; fresh CodeRabbit review on the head (id 5059051610, CHANGES_REQUESTED) posted two actionable comments: a Major (T7-CR) and a doc nit (T6-CR). Read-only adjudication verified T7-CR as a genuine defect: `facts()` never removed its queue from `subscribers`, so a consumer that stopped iterating after `launched` left an unbounded `queue.items` accumulating every later fact — broker memory growth for a long-running host. Founder round-10 authorization 2026-08-29: fix T7-CR, fold the T6-CR wording fix, do not touch launch TOCTOU / Task 44 env scope / unrelated code; stderr pipe recorded as a separate follow-up risk (no drain change in this round).

**Fix:** the `facts()` generator body is wrapped in `try`/`finally`; the finally removes the queue from `subscribers`, marks it closed, settles and clears its waiters (no dangling 5-minute-net waiter). `enqueue()` defensively skips closed queues. A read-only `subscriberCount()` accessor was added to `PtyHostHandle` (test-observability seam; no consumer behavior change). New regression `an abandoned facts() iterator removes its subscriber queue (T7-CR regression)` asserts: 0 → attach on first next() → 1 → `iterator.return()` → 0, and stays 0 after further host output; **genuineness verified by mutation check: with the src fix stashed the test FAILS (queue retained); restored it passes.** T6-CR: round-9 log wording corrected to "three code files … plus this log (four files total)".

**Verification at the round-10 head:** supervisor suite 12/12 (incl. the new T7 regression); combined `bun test packages/pty-host packages/broker` 140 pass / 0 fail × 3 consecutive runs (139 + the new regression); `bun run typecheck` exit 0. Scope: three files — two code files (`packages/broker/src/pty-host-supervisor.ts` (try/finally + closed-skip + subscriberCount), `packages/broker/test/pty-host-supervisor.test.ts` (T7 regression)) plus this log (`docs/verification/phase-3a-correction-rounds.md`, T6-CR wording + this record). No thread replies/resolutions, no push, no merge, no Task 44 work.

**Next steps:** fresh Tier-2 review at the round-10 head BEFORE any push (prior verdicts never carry). Threads T1/T2/T3/T4/T5 dispositions and replies remain pending Founder direction; stderr-pipe backpressure recorded as a separate follow-up risk; push, CodeRabbit re-review, thread resolution, merge authorization at exact SHA each require separate explicit Founder authorization.

## 2026-08-29 — M19 Task 43 round 11: architecture-review blockers B1/B2 + contract cleanup

**Review status at `2f605f9931c0a63d213eff38d48083a35dba6080`:** independent architecture review (two reviewers, both bound to the exact head/tree/parent/M19 section) returned CONDITIONALLY ACCEPT / BLOCKED with two concrete blockers and one contract finding. Founder round-11 authorization 2026-08-29: fix B1 (hang-net), B2 (path absoluteness), remove `subscriberCount()` from the public `PtyHostHandle`; preserve accepted residuals (one-syscall TOCTOU, unread host stderr, Task 44 env/dead-host scope).

**B1 — the 300 s idle net ended a live subscription as clean end-of-stream (fail-open).** The live-wait net timer resolved `true` — the same value as real settlement — so 5 idle minutes on a live silent host returned `{ done: true }` and the finally removed the queue, losing all later facts; "stream end ≡ host death" became false. Fix: the net now wakes the wait with `false` so the loop RE-ENTERS the wait; real settlement is signalled exclusively by the waiter callback. The net period is injectable (`spawnPtyHost(descriptor, { hangNetMs })`, production default 300000 unchanged) so the regression can accelerate the horizon. New regression `a parked subscriber on a live silent host survives the hang-net boundary and receives a later fact (B1 regression)` parks a subscriber in the live-wait on a real silent /bin/cat host, crosses the accelerated 300 ms boundary, then asserts the stream is still live and a later resize-ack arrives; **genuineness verified by mutation: with the net restored to resolve(true) the test FAILS; with the fix it passes.**

**B2 — a bare/relative artifact path could hash one file and execute another.** `readFileSync(frame.path)` resolves cwd-relative while `Bun.spawn([path, ...])` PATH-resolves a slash-less command; nothing enforced absoluteness. Fix: `isAbsolutePath` guard in BOTH codec mirrors (host `frames.ts`, broker `pty-host-protocol.ts`, matching the `isDimension` precedent) rejecting non-absolute launch paths at decode, plus defense-in-depth in `verifyAndLaunch` failing closed BEFORE any hash or spawn. Regressions: launch.test.ts (bare + relative rejected, hash/spawn never called, absolute still works), frames.test.ts (host codec), pty-host-protocol.test.ts (both mirrors agree); **genuineness verified by mutation: with the launch.ts guard removed the test FAILS.**

**Contract cleanup — `subscriberCount()` removed from the public `PtyHostHandle`.** The ratified interface has exactly five members; the round-10 test seam became a sixth public member via the `index.ts` re-export. Replaced with a module-level `subscriberCountForTest(handle)` accessor (WeakMap-registered at construction; not re-exported from `index.ts`); the T7-CR regression now uses it.

**Verification at the round-11 head:** supervisor suite 13/13 (incl. B1 regression); launch 5/5, frames 6/6, protocol 4/4 (incl. B2 regressions); combined `bun test packages/pty-host packages/broker` 144 pass / 0 fail × 3 consecutive runs (140 + 4 new regressions); `bun run typecheck` exit 0. Scope: nine files — 4 src (`pty-host-supervisor.ts`, `pty-host-protocol.ts`, `frames.ts`, `launch.ts`) + 4 test mirrors + this log. No thread replies/resolutions, no push, no merge, no Task 44 work.

**Next steps:** fresh Tier-2 review at the round-11 head BEFORE any push (prior verdicts never carry). Threads T1/T2/T3/T4/T5 dispositions and replies remain pending Founder direction; stderr-pipe backpressure recorded as a separate follow-up risk; push, CodeRabbit re-review, thread resolution, merge authorization at exact SHA each require separate explicit Founder authorization.

## 2026-08-29 — M19 Task 43 round 12: hang-net stale-waiter retention + scope-count wording

**Finding at `b9e76ba35e0086fa202991fe72b026819f978f2e`:** the round-11 B1 fix made the hang-net timer wake with `false` so the live-wait re-enters instead of ending the stream — correct as far as it went, but the timer path resolved and looped **without removing its waiter callback from `queue.waiters`**. Only the settlement path removed anything (via the finally's `waiters.clear()`), so an idle subscriber accumulated one dead callback per net period: unbounded `Set` growth on a long-lived idle session, and every subsequent fan-out walked the accumulated dead set. Founder round-12 authorization 2026-08-29 scoped the round to this finding plus the correction-log scope-count wording.

**Fix (`packages/broker/src/pty-host-supervisor.ts`):** the wait now names its callback and removes it on **both** exits. The timer path deletes the callback from `queue.waiters` before resolving `false`; the settlement path clears the timer and deletes the same callback before resolving `receivedDone`. Exactly one live waiter exists per parked wait, however many net periods elapse. The B1 rule is preserved unchanged: only genuine pump settlement (`receivedDone === true`) can end the stream; the net can only ever cause a re-entry.

**Regression:** `repeated idle hang-net expirations do not accumulate stale waiters (round-12 regression)` drains the backlog, parks in the live-wait against a real silent `/bin/cat` host with the net accelerated to 120 ms, sleeps 700 ms (~5 expirations), and asserts `waiterCountForTest(handle) === 1` — not one per expiry. It then proves the stream is still functional (a resize ack is delivered, `done === false`), and that the delivering waiter also removed itself (`waiterCountForTest === 0` between yields, subscriber still attached). **Genuineness verified by mutation: with the round-11 waiter block restored the test FAILS at the waiter-count assertion; restored to the fix it passes.**

**Observability:** a second test-only accessor `waiterCountForTest(handle)` was added beside `subscriberCountForTest`, WeakMap-registered at construction. Both are module-level and neither is re-exported from `packages/broker/src/index.ts`; `PtyHostHandle` remains at its ratified five members.

**Correction-log wording:** the round-10 entry said "three code files" while listing two code files plus this log — corrected to "three files — two code files … plus this log". The round-11 entry said "8 files — 4 src + 4 test mirrors" while the commit contains nine — corrected to "nine files — 4 src + 4 test mirrors + this log".

**Verification at the round-12 head:** supervisor suite 14/14 (incl. the new round-12 regression); combined `bun test packages/pty-host packages/broker` 145 pass / 0 fail × 3 consecutive runs (144 + the new regression); `bun run typecheck` exit 0. Scope: three files — two code files (`packages/broker/src/pty-host-supervisor.ts`, `packages/broker/test/pty-host-supervisor.test.ts`) plus this log. Accepted residuals unchanged: the one-syscall adjacent hash→spawn TOCTOU boundary, the unread host stderr pipe, and Task 44 environment/dead-host escalation scope. The round-11 Tier-2 duplicate-comment advisory stands accepted and unmodified. No thread replies/resolutions, no push, no merge, no review dismissals, no Task 44 work.

**Next steps:** fresh Tier-2 review at the round-12 head BEFORE any push (prior verdicts never carry). Push, CodeRabbit re-review, thread resolution, and merge authorization at exact SHA each require separate explicit Founder authorization.

---

# Phase 3A rubric milestone 7 (M9, M10) — Correction-Round Record

**Plan milestones:** M9 (Tasks 20–21) and M10 (Tasks 21b–25)
**Rubric §7.2 milestone:** 7 (plan §4 maps both M9 and M10 to it)
**Authority:** plan §11.3, and FOUNDER-ACT-20260929-TASK22-CORRECTION
(`docs/decisions/DEC-20260929-01-task22-correction-authorization.md`), B4.

**Recorded late.** Plan §11.3 requires each verdict to be recorded when it occurs. Neither verdict
below was. Both are recorded here on 2026-09-29, when the act that counts them was filed. Nothing
below is reconstructed beyond what the cited records state.

## Round 1 (M9)

- **Verdict:** FAIL (STATIC), 2026-09-24 17:13 UTC.
- **Verdict target:** `f513c7637a825b55354c93b8c69ceac62a6d4c13`, the M9 code on `main`
  (Tasks 20 and 21).
  - This is inferred, not recorded: neither `DEC-20260924-05` nor `DEC-20260925-01` names the
    reviewed SHA.
  - Basis: `main` was `f513c7637a825b55354c93b8c69ceac62a6d4c13` from its merge at
    2026-09-24T11:29:54Z until `1f012be616d430cb95df6c74f6f478559fd65208` merged at
    2026-09-25T09:24:47Z. That window contains the review time, 2026-09-24 17:13 UTC.
    `DEC-20260924-05`, which acts on the review's findings, is bound to the same base.
- **Reviewer:** independent static M9 review (Codex), per `DEC-20260924-05` A1.
- **Findings:** F1–F4. F1, F2 and F4 were missing legality-test coverage; F3 was the plan's Task 20
  test count.
- **Resolution:**
  - F1, F2 and F4 were closed with tests only under FOUNDER-ACT-20260924-M9-HARDEN, PR #99, merged
    at `1f012be616d430cb95df6c74f6f478559fd65208`. Codex's re-review of head
    `5d8b2ea9dbcabf114183c1181931f29821a8a84a` returned PASS (STATIC).
  - F3 was closed by `DEC-20260925-01`.
- **Counted by:** FOUNDER-ACT-20260929-TASK22-CORRECTION B4. All findings in one verdict are one
  round.

## Round 2 (M10, Task 22)

- **Verdict:** FAIL, recorded 2026-09-28T11:26:00Z in PR #102 comment `5868915240`.
- **Verdict target:** `ae1cb8fc66901717a47285a0756221479ec97826`
- **Reviewer:** independent non-authoring Codex review under `DEC-20260926-01` B5.
- **Findings:** the five in FOUNDER-ACT-20260929-TASK22-CORRECTION A1:
  - the B1 stamped-type boundary;
  - the B4 no-new-authority boundary;
  - the immutable principal;
  - closure isolation (partial);
  - sequence refusal.
- **Resolution:** pending, under FOUNDER-ACT-20260929-TASK22-CORRECTION.

## Current count

- **Rubric milestone 7:** **2** of 2.
- Plan §11.3 requires reassignment at more than two rounds. The next verdict on milestone-7 work
  that identifies a substantive defect is round 3. That includes the re-review under
  FOUNDER-ACT-20260929-TASK22-CORRECTION Part E, and it requires reassignment of the implementer
  before any further correction.

## Accounting notes (per plan §11.3)

- **A stop-time finding on `84afef0a89bf55fce554ce438126ddc8bce65c32` is recorded and not counted.**
  - **Date of the finding:** 2026-09-29. Recorded late, on 2026-09-29, when the act that rules on it
    was filed. `DEC-20260929-01` B4 is the same kind of late entry.
  - **What:** a Codex stop-time check, run inside the builder session after the push of
    `84afef0a89bf55fce554ce438126ddc8bce65c32`, found that `ITERATION_DONE` in
    `packages/broker/src/in-process-client.ts` is one shared, unfrozen module-scope object handed to
    callers.
  - **Ruling:** not counted as a plan §11.3 verdict, by FOUNDER-ACT-20260929-TASK22-CORRECTION-A1 B4
    (`docs/decisions/DEC-20260929-02-task22-correction-a1.md`). It came from an in-session check on
    the builder's own work, not from an independent review. Rubric milestone 7 stays at **2** of 2.
    The next independent verdict on milestone-7 work that identifies a substantive defect is round 3,
    which requires reassignment of the implementer.

## Part E re-review of Task 22 (not a round)

- **Recorded:** 2026-09-30, from PR #102 comment `5901859473` (2026-09-30T00:48:16Z), under
  `DEC-20260929-01` E3 and `DEC-20260929-02` E3. That comment records both passes; it does not
  record the time each pass returned.
- **Verdict target:** `c6777cb51aa5cdb17ac7ff751484c463b0111738`, the head of PR #102 after both
  correction commits (`84afef0a89bf55fce554ce438126ddc8bce65c32` and
  `c6777cb51aa5cdb17ac7ff751484c463b0111738`).
- **Reviewer:** `chatgpt-5.6-sol`, independent and non-authoring. Static review: the reviewer
  executed no repository code.
- **Pass 1:** INCONCLUSIVE. Items 1 and 3 to 7 PASS. Item 2 AMBIGUOUS: the review packet omitted the
  implementation of `Ledger.readAfter()`, so the reviewer could not establish that returned
  `LedgerRow` objects are not aliased. The reviewer found no blocking or major defect.
- **Pass 2, same head:** PASS on all seven items, after a supplement adding
  `packages/ledger/src/ledger.ts` and the packet author's measurements. Advisory only
  (`DEC-20260929-02` B5): `snapshots()` pacing.
- **Counted:** neither pass. Neither identified a substantive defect, so neither is a round under
  `DEC-20260929-01` B4 or `DEC-20260929-02` B4. The Founder's merge authorization on PR #102
  (comment `5901996075`, item 3) states the same.

## Round 2 resolution

Round 2's resolution, recorded above as pending, is now closed:

- Findings 1 to 4 are Task 22 defects (`DEC-20260929-01` B1). They were corrected on PR #102 by
  `84afef0a89bf55fce554ce438126ddc8bce65c32` under FOUNDER-ACT-20260929-TASK22-CORRECTION.
- Finding 5 was not corrected in code. The first review passed foreign-session refusal and failed
  the absence of duplicate and out-of-order refusal. `DEC-20260929-01` B2 rules that Task 22 owns
  only sequence stamping and foreign-session refusal, and that duplicate, regression and gap
  handling belongs to plan Task 23. No code was added for it.
- `c6777cb51aa5cdb17ac7ff751484c463b0111738` corrected a further defect that is not one of the five:
  the shared completion result found by the stop-time check, under
  FOUNDER-ACT-20260929-TASK22-CORRECTION-A1 (`DEC-20260929-02` A2 and B2). It is not counted; see
  the accounting note above.
- The Part E PASS above confirmed findings 1 to 4 closed, and finding 5 satisfied as B2 reads it, at
  `c6777cb51aa5cdb17ac7ff751484c463b0111738`, with Copilot's three threads (merge authorization,
  item 4).
- PR #102 merged to `main` at `84f247c61116a47e5c575c963002f245465063b5`, 2026-09-30T01:02:33Z,
  under the Founder's authorization naming head `c6777cb51aa5cdb17ac7ff751484c463b0111738`.

## Count after Part E

- **Rubric milestone 7:** still **2** of 2.
- Task 22 is accepted at its M10 review checkpoint (merge authorization, item 6). The M10 milestone
  review stays open for Tasks 23 to 25.
- The next independent verdict on milestone-7 work that identifies a substantive defect is round 3,
  and it requires reassignment of the implementer before any further correction.

## Two earlier reviews of Task 22 (not rounds)

- **Recorded:** 2026-09-30, under FOUNDER-ACT-20260930-TASK22-B3-CLARIFICATION A2 to A4 and B1
  (`docs/decisions/DEC-20260930-01-task22-b3-clarification.md`). Recorded late: neither verdict was
  posted on PR #102 before the merge. The act states that both were returned before the review in
  comment `5901859473`. It does not record the time either was returned.
- **Verdict target:** `c6777cb51aa5cdb17ac7ff751484c463b0111738`, the head of PR #102 merged at
  `84f247c61116a47e5c575c963002f245465063b5`. This is the same head as the Part E re-review above.
- **Reviewers:** both returned FAIL, from an earlier packet.
  - Reviewer id `codex`. SHA-256 of its text:
    `9947b7c453ca0a4048508424b947e0d6e230e066dd01cab4db467593e6258da3`.
  - Reviewer id `chatgpt-5.6-sol`. SHA-256 of its text:
    `13f060b6f216938c5ae95acad64b38b38a5dbca991f176b12de706b0e21090e1`.
- **Finding:** item 4, in both. The output iterator's `return()` ends that iterator before the client
  closes. Both read `DEC-20260929-01` B3, "it ends only when this client closes", literally. Both
  passed items 1, 3 and 5. Items 2 and 6 were AMBIGUOUS in both.
- **Packet:** the earlier packet did not conform. It omitted `DEC-20260929-02`,
  `packages/broker/src/snapshot.ts` and the ledger source that defines `Ledger.readAfter()`, contrary
  to `DEC-20260929-02` E1 (act A3).
- **Counted:** neither. They are not Part E verdicts. They were returned on a packet that did not
  satisfy `DEC-20260929-02` E1, so they are recorded as reviews of that head and are not rounds (act
  B1). Rubric milestone 7 stays at **2** of 2, consistent with the entries above.
- **Ruling:** `DEC-20260929-01` B3 is clarified (act B2). A consumer's own `return()` ends that
  iterator only. The act authorizes no code change (act C1). It does not decide the AMBIGUOUS
  findings on items 2 and 6 (act F1).
- **Correction to the merge authorization:** item 3 of the merge authorization on PR #102 (comment
  `5901996075`) concerned the two passes in comment `5901859473`. It did not address these two
  verdicts (act B4).
- **Reference:** FOUNDER-ACT-20260930-TASK22-B3-CLARIFICATION
  (`docs/decisions/DEC-20260930-01-task22-b3-clarification.md`).

## Task 23 Part E review (round 3)

- **Recorded:** 2026-10-01, under FOUNDER-ACT-20261001-TASK23-CORRECTION
  (`docs/decisions/DEC-20261001-01-task23-correction-authorization.md`) B1 and G1.
- **Verdict target:** `0e5a930d9ba02522030356264ec4dfa6d727bf77`, the head of PR #108 (a draft), one
  commit after the Task 23 binding base `ed853080a4bea377c2f5cf274c90f740ab1c9cac`.
- **Reviewer:** `chatgpt-5.6-sol`, independent and non-authoring. Static review: the reviewer
  executed nothing.
- **Packet SHA-256:** `8da30e6decc2a4e4f79c89ff88638cc6ed1a9fb84d267ed4a7a2c1a02360ed02`.
- **Verdict text SHA-256:** `d32d7d928f6f9267d62649f1456a04eb09431438006d54f974b1e430d573a3a8`, from
  the Founder's saved copy.
- **Result:** FAIL. Items 1, 2, 3, 5 and 6 returned PASS. Items 4 and 7 returned FAIL, on one
  finding (Major M1): at that head, `unsafeTestOnlyIngestOutputFrame` reached an async ingest through
  a discarded promise, so an exception raised while ingesting its frame no longer propagated
  synchronously, against `DEC-20260930-02` B7. One advisory finding (A1): no named test exercised
  output regression, snapshot duplicate or snapshot gap.
- **Counted:** round 3 (act B1). The packet conformed (act A3). Items 4 and 7 count once. The
  advisory finding is not a round. Rubric milestone 7 stands at **3**.
- **Ruling:** the implementer is reassigned (act B2) to `session:claude-code/m10-task23-r2`. The act
  authorizes one correction commit on PR #108 (act C1). A re-review follows (act Part F), and a
  substantive finding there is round 4 (act F4).
- **Not recorded here:** the verdict text itself. It is posted verbatim on PR #108 by a session the
  Founder directs, after this pull request merges (act G2).

## Task 23 re-review (correction round 3)

- **Recorded:** 2026-10-01, under FOUNDER-ACT-20261001-TASK23-REREVIEW-ACCEPTANCE
  (`docs/decisions/DEC-20261001-02-task23-rereview-acceptance.md`) B1 to B5 and C1.
- **Verdict target:** `f72e49e850eb38d882430c37b96bc834f19ab32d`, the head of PR #108 (a draft), two
  commits after the Task 23 binding base `ed853080a4bea377c2f5cf274c90f740ab1c9cac`. Its parent is
  the correction base `0e5a930d9ba02522030356264ec4dfa6d727bf77`.
- **Reviewer:** reviewer id `codex`, accepted by act B2 as satisfying `chatgpt-5.6-sol` in
  `DEC-20261001-01` F1 and F3, for this verdict and this head only. Reviewer surface `codex`,
  authoring surface `claude-code`. Independent and non-authoring.
- **Evidence base (act B3):** a live, read-only review of the repository at the exact head. It
  executed `bunx tsc --noEmit` (exit 0), the focused test file (9 pass, 0 fail),
  `bun test packages/broker` (261 pass, 0 fail, 14 files), `bun test` (1551 pass, 0 fail, 95 files)
  and `git diff --check` (clean). It only read the correction-base RED proof, the builder's baseline
  and the PR description's evidence. The packet assembled for this head, SHA-256
  `840fa97e651eddfca305b5ed9ba55f387d99cb7bfcc9999315141fb776ca1c4c`, is not its evidence base.
- **Verdict text SHA-256:** `f4c4592d3b84c4486d07e42be64c9653e9deb1b88790572b8bd699d86b846651`, from
  the Founder's saved copy.
- **Result:** all eight F2 items PASS. Label `PASS-WITH-ADVISORIES`, read as PASS (act B1). Notes
  carried, none blocking (act B4): A1, no named test exercises output regression, snapshot duplicate
  or snapshot gap; A2, the served model id is not recorded and is not inferred; O1, the accepted
  output sequence is recorded before the byte copy, so a copy that throws leaves it advanced with no
  frame queued, which `DEC-20261001-01` B3 does not rule.
- **Counted:** no round is added (act B5). Rubric milestone 7 stands at **3**.
- **PR state the verdict reported:** `Verify` and `Verify (macOS)` success; `code-review` failure
  because one `github-code-quality` thread on test line 715 was unresolved. Act B6 rules that the
  thread needs no code change; replying, resolving and re-running a check are the Founder's own acts.
  The verdict is not merge readiness, permission to leave draft, or merge authorization.
- **Not recorded here:** the verdict text itself. It is posted verbatim on PR #108 by a session the
  Founder directs, after this pull request merges (act C2).

## Task 23 merge (M10 checkpoint)

- **Recorded:** 2026-10-02, under the Founder's merge authorization on PR #108 (comment
  `5948449666`), item 8.
- **Merged:** PR #108, at 2026-10-02T09:11:57Z, as merge commit
  `67025b487dc5fcddd687d3313b3a384f9fd7313a`, parents `1249491169d47e19afc6fe3a09a81b8b7c6ee270`
  and `f72e49e850eb38d882430c37b96bc834f19ab32d`. Method: merge commit, head pinned, no
  caller-supplied message.
- **Scope:** exactly `packages/broker/src/in-process-client.ts` and
  `packages/broker/test/in-process-client.test.ts`, against the Task 23 binding base
  `ed853080a4bea377c2f5cf274c90f740ab1c9cac`.
- **Authorizations:** ready-for-review comments `5947977129` and `5948170077` (identical text,
  posted twice); merge comment `5948449666`.
- **Checks on the head at merge:** `Verify`, `Verify (macOS)` and `code-review` (run
  `36984422939`, attempt 2) success.
- **Reviews:** the Part E review at `0e5a930d9ba02522030356264ec4dfa6d727bf77` returned FAIL
  (round 3, comment `5927922921`). The re-review at `f72e49e850eb38d882430c37b96bc834f19ab32d`
  returned `PASS-WITH-ADVISORIES` (comment `5944288206`), accepted under `DEC-20261001-02`. No
  round was added. Rubric milestone 7 stands at **3**.
- **Carried, not fixed:** O1 (`outputSeqs.set` runs before the byte copy; a failed copy on the
  test-only path leaves the last accepted `outputSeq` advanced). A later Founder act may rule on
  it.
- **Checkpoint:** Task 23 was accepted at its M10 review checkpoint. The M10 milestone review stays
  open. This entry does not authorize Task 24, Task 25 or any later task.
- **Post-merge verification:** observed on 2026-10-02, before this entry was written. The merge
  commit's parents were exactly the two above. `git diff --name-only` from the first parent to the
  merge commit listed exactly the two scope paths. `main` was at the merge commit itself, so no
  path had changed on `main` after it. `git interpret-trailers --parse` on the merge commit showed
  `Role-Id: builder`, `Actor-Id: session:claude-code/m10-task23-r2` and
  `Execution-Surface: claude-code`. `.github/scripts/attribution-shape-check.sh main` on the merge
  commit, with the script read from `main`, returned PASS, exit 0.

## M14 review preparation (Task 34 correction)

- **Recorded:** 2026-10-02, under FOUNDER-ACT-20261002-M14-TASK34
  (`docs/decisions/DEC-20261002-01-m14-task34-acceptance.md`).
- **Merges reviewed:** Task 34, PR #93, merge commit `a2a55bfa31390194904f71c6931e6bc8801df897`;
  Task 33, PR #94, merge commit `4477bf824892f2e3311843e33f163bc52ac9e5fe`.
- **Basis:** the act drafter's own reading, not an independent review. The drafter executed at
  `d950bd77225c7abc7c1cb42e3ab2d72542824541` on Linux with Bun 1.3.11: the architecture test file
  returned 41 pass, 0 fail, and `bunx tsc --noEmit` exited 0. The full suite, macOS and Bun 1.3.14
  were not run.
- **Finding F1:** the `node-pty` premise of `PLAN-OPEN-4` changed once `packages/tui-chaos` was
  added. Act B2 ruled it a carve-out for `packages/tui-chaos` and the root `trustedDependencies`
  entry only, and not precedent.
- **Finding F2:** the lockfile assertion in `test/phase3a/architecture-phase3a.test.ts` cannot fail,
  because its flag keys on a string that `bun.lock` does not contain. In the drafter's mutation
  check, a `node-pty` edge planted in the `packages/broker` lockfile block left the test passing
  (1 pass, 0 fail). Act C1 authorizes a correction.
- **Ruling:** Task 34 is accepted as merged, subject to that correction (act B1). No round is added
  by this act. The M14 review checkpoint stays open until act Part D is met. Task 35 and M15 are not
  authorized.

## M14 review verdict FAIL (rubric milestone 9, round 1)

- **Recorded:** 2026-10-03, under FOUNDER-ACT-20261003-M14-REVIEW-REQUEST
  (`docs/decisions/DEC-20261003-01-m14-review-request.md`) and FOUNDER-ACT-20261003-M14-CORRECTION-C2
  (`docs/decisions/DEC-20261003-02-m14-verdict-fail-correction-c2.md`).
- **Review:** a non-authoring review of the exact head `515eba9ff573eab3820b12900d4f734468395d84`,
  covering Task 33 (PR #94), Task 34 (PR #93) and correction C1 (PR #113). Reviewer id `codex`.
- **Verdict:** FAIL. The verdict file is `~/verdicts/m14-515eba9-codex-review.txt`, SHA-256
  `323a58be2e0580291832f36d955ad8177a1126ba485aaa82008f2d2fcf77da3f`, 24,831 bytes, 391 lines. The
  text is not reproduced here. It is posted as a comment on PR #113 under act D2.
- **Findings, in the act's names V1 to V5 (the verdict calls them F1 to F5):**
  V1, the child runner in `test/phase3a/architecture-phase3a.test.ts` counts UTF-16 code units, not
  bytes, against the 65,536 cap. V2, the TUI path does not reject `timedOut`, and accepts exit code 0
  without prior readiness. V3, the socket-absence checkpoints at readiness and after every failure
  are missing, the checks run after outcome assertions that can throw, and the runner resolves on
  `exit` and not on stream close. V4, `test/phase3a/negative-control.ts` swallows every `lstatSync`
  error. V5, the removed and weakened PTY coverage in `apps/madbridge/test/pty-focus.test.tsx` had no
  recorded disposition under plan section 12.3.
- **Round count:** one round under rubric milestone 9 (M1, M12, M13 and M14), round 1 of 2, under plan
  section 11.3 and act B4. This log held no earlier rubric milestone 9 entry. One verdict adds at most
  one round. Reassignment is required at more than two rounds, so a third counted round requires it.
- **V5 disposition (Founder, act B6):** the weakened coverage is accepted as merged. The assertions on
  focus state and on `terminateAll()` cleanup, and the snapshot read-only case, are owed to the PTY-host
  milestone and must be restored or explicitly re-ruled there. This is not a general waiver of plan
  section 12.3. Open fact, not ruled: item 10 of
  `docs/decisions/DEC-20260902-01-task33-phase1-annex-r5.md` says five `PtyManager` cases and the
  header of `apps/madbridge/test/pty-focus.test.tsx` says four.
- **Authorized remedy:** correction C2, one commit on exactly `test/phase3a/architecture-phase3a.test.ts`
  and `test/phase3a/negative-control.ts`, with committed tests that can fail. It adds no round.
- **Withdrawn statement:** act B3 of the review request said CI pins Bun 1.3.14. The reviewer found a
  qualified custodied Bun revision. The statement is withdrawn and had no effect on any result.
- **Not ruled:** the reviewer's advisories, listed in act B7.
- **Checkpoint:** the M14 review checkpoint stays open. Task 35, M15 and every later task are not
  authorized.

## M14 re-review verdict PASS (rubric milestone 9, round 1 of 2 unchanged)

- **Recorded:** 2026-10-04, under FOUNDER-ACT-20261004-M14-C2-REREVIEW-REQUEST
  (`docs/decisions/DEC-20261004-01-m14-c2-rereview-request.md`) and FOUNDER-ACT-20261004-M14-C2-ACCEPTANCE
  (`docs/decisions/DEC-20261004-02-m14-c2-rereview-acceptance.md`).
- **Review:** a non-authoring re-review of the exact head `f6cecd671810e4f68e2760abfc3d3a8758e5e8eb`,
  the merge commit of correction C2 (PR #116, commit `8b8d789527e2ca67ddfeb98beaa20707b15973d1`), covering
  the M14 chain. Reviewer id `gemini-antigravity`. The model line is `unavailable-from-current-harness`.
  When asked, the session said it was Gemini 3.1 Pro (High) in the Antigravity CLI. That is an unverified
  self-report.
- **Verdict:** PASS, with advisories listed, so PASS-WITH-ADVISORIES under act B5 of the request. The
  verdict text of record has SHA-256 `68c8e1fbb73f2d6595e8eccb0c91022ee1b2258914a020771fde6f5f15f2a21c`,
  7,791 bytes, 109 lines. The addendum text of record has SHA-256
  `76c908807ecc729f90edb3723c1317ff3771b237cd1f16d6117d528453ff3e26`, 7,927 bytes, 92 lines. The texts
  are not reproduced here. They are posted as comments on PR #116 under act C2 of the acceptance act.
- **Provenance:** the two texts of record are the drafter's transcriptions of what the Founder pasted,
  not unedited exports. The differences are two dropped non-document lines, the stripped two-space
  terminal indent and trailing padding, and one added final newline. The Founder accepted them for this
  verdict only, under act B2 of the acceptance act. It is not precedent.
- **Reported by the reviewer, not verified here:** `bun install --frozen-lockfile` and `bunx tsc --noEmit`
  at exit 0; the architecture file at 49 pass, 0 fail, 474 expect calls; the full suite at 1559 pass,
  0 fail, 7726 expect calls over 95 files on Bun 1.4.2 on the Founder's Mac; four breaks of the fix, each
  failing the intended test.
- **Drafter corroboration (not independent):** the drafter of the correction act broke the fix seven
  ways on the merged head in a disposable Linux checkout, and each break failed the intended test.
- **Addendum errors, given no weight (act B4):** the addendum names the PR #116 commit with a SHA that
  does not exist, and says it was squashed. It was not squashed. PR #116 merged as a merge commit
  `f6cecd671810e4f68e2760abfc3d3a8758e5e8eb`, with parents `b965a8ef737ca840a2661bb8dd9ab49f764ff95f`
  and `8b8d789527e2ca67ddfeb98beaa20707b15973d1`.
- **Seam-based RED method (act B5):** ruled to meet act C2 for V1 to V4. The ruling rests mainly on the
  drafter's seven breaks and the reviewer's four, and it records that the reviewer's own judgment
  restates the builder's account.
- **Advisories (act B6), none bound to a milestone:** the runner waits for stream close, so a descendant
  that holds a pipe open hangs it until Bun's test timeout, and the runtime directory is left behind
  (fails closed; a bounded drain needs its own Founder act and is not authorized); output keeps being
  buffered after the 65,536-byte cap is flagged; `socketAbsent` uses `existsSync`; and the advisories
  listed in act B7 of the correction act stay as they are.
- **V5 disposition:** the act B6 disposition of the correction act stands. The weakened PTY coverage is
  owed to the PTY-host milestone.
- **Round count:** the PASS adds no round. Rubric milestone 9 stays at round 1 of 2. Reassignment is
  required at more than two rounds, so a third counted round requires it.
- **Checkpoint:** the M14 review checkpoint is closed at `f6cecd671810e4f68e2760abfc3d3a8758e5e8eb`
  under act B9 of the acceptance act. Task 35, M15 and every later task are not authorized. Each needs
  its own Founder act.

## Task 35 Part E review (rubric milestone 1 round 3, rubric milestone 4 round 1)

- **Recorded:** 2026-10-05, under FOUNDER-ACT-20261005-TASK35-CORRECTION
  (`docs/decisions/DEC-20261005-01-task35-correction-authorization.md`) B1 and G1.
- **Plan milestone:** M15, Task 35. **Rubric milestones:** 4 and 1. A substantive finding on Task 35
  counts under both (FOUNDER-ACT-20261004-TASK35-EXECUTION-AUTHORIZATION B10).
- **Verdict target:** `16e2f1f9ab3a8984576a934823eb88dbde8522a2`, the head of PR #119 (a draft), one
  commit after `3a576dcd8b377668f6eb926397fb9a6cd88c1411`. Task 35 binding base
  `1f07d4db5fbac1a8854d967f2bd0bc610450bc11`.
- **Reviewer:** `codex`, independent and non-authoring. It reports its model as the GPT-6 family with the
  exact variant unproven. That is an unverified self-report. It executed the act's D4 commands and a
  deliberate break for each of tests 1 to 4 on macOS 27.0.1, arm64, with Bun 1.4.2.
- **Verdict text SHA-256:** `f965b120a06cd22227e6b1c6bd3d4f0c957511f9208bd814cfa9988f5f0d58ab`, 7,948 bytes, 118 lines, from the
  Founder's saved copy.
- **Provenance:** the text of record is the first 118 lines of the Founder's raw copy of Codex's
  output (SHA-256 `9fde49b0b0b420cb4cd53da5f0db263543adc3b3a726d7541ea3f0d2fb402afe`, 126 lines,
  8,165 bytes). The eight lines removed after the verdict's last line are a blank line and a Codex
  harness memory-citation block, which is not part of the verdict. No other byte was changed.
- **Result:** FAIL. Items 1, 3, 4 and 5 returned PASS. Item 2 returned FAIL on finding 1:
  `parseCapabilityRecord` let exceptions other than `CapabilityRecordError` escape while inspecting its
  input, against act B3. A revoked `Proxy` escaped as a `TypeError`, and a throwing `Proxy` trap's own
  error, carrying text the trap chose, reached the caller. Items 6 and 7 returned FAIL on the literal
  D4 path command, which lists four paths against the binding base. The reviewer states that this is a
  conflict in the act's text and not a builder defect.
- **Advisory findings 2 and 3:** no named test pins the `provider` check, the role membership and
  uniqueness checks, or the finiteness and non-negativity of `pty.observed_ms`. The head enforces all
  three.
- **Counted:** one round under each affected rubric milestone (act B1). Items 2, 6 and 7 count once.
  The advisory findings are not a round. Rubric milestone 1 stands at **3**. Rubric milestone 4 stands
  at **1**.
- **Ruling:** the implementer `session:claude-code/m15-task35-r1`, which reported running on Claude
  Opus 5.5, is reassigned (act B2) to `session:claude-code/m15-task35-r2` on Claude Opus 5. The Founder
  chose Claude Opus 5 knowing that it implemented the Task 60 correction round 1 under rubric
  milestone 1. The act authorizes one correction commit on PR #119 (act C1) and corrects the reading of
  the D4 path check (act B7). A re-review under reviewer id `codex` follows (act Part F). A substantive
  finding there is round 4 under rubric milestone 1 and round 2 under rubric milestone 4 (act F4).
- **Not recorded here:** the verdict text itself. It is posted verbatim on PR #119 by a session the
  Founder directs, after this pull request merges (act G2).

## Task 35 re-review (rubric milestone 1 round 4, rubric milestone 4 round 2)

- **Recorded:** 2026-10-07, under FOUNDER-ACT-20261007-TASK35-SECOND-CORRECTION
  (`docs/decisions/DEC-20261007-01-task35-second-correction-authorization.md`) B1 and G1.
- **Plan milestone:** M15, Task 35. **Rubric milestones:** 4 and 1. A substantive finding on Task 35
  counts under both (FOUNDER-ACT-20261004-TASK35-EXECUTION-AUTHORIZATION B10).
- **Verdict target:** `0528f788142e107a436266cf42005a1bf50f9bc7`, the head of PR #119 (a draft), the
  correction commit on `16e2f1f9ab3a8984576a934823eb88dbde8522a2`.
- **Reviewer:** `codex`, independent and non-authoring, in a session given no earlier Task 35 packet. It
  reports its model as the GPT-6 family with the exact variant unproven. That is an unverified
  self-report. It executed the act's D4 commands, a 282-case probe matrix and a deliberate break for each
  of tests 1 to 4 on macOS 27.0.1, arm64, with Bun 1.4.2.
- **Verdict text SHA-256:** `d28d8fd1a2fa00afcd06ad5cc8afa1464815f7345b062021c8391243c7d3e4b1`, 12,101
  bytes, 192 lines, from the Founder's saved copy. The Codex application withheld one of the reviewer's
  messages under a safety filter. At the Founder's request the reviewer restated the complete verdict,
  with step 7 done and without code, and that restatement is the text of record (act A1).
- **Result:** FAIL. Items 1, 3, 4, 5, 6 and 7 returned PASS. Items 2 and 8 returned FAIL on finding 1: in
  `readStringList` and `readRoles` the parser reads an array's `length` inside its containment but
  compares it outside, so a `Proxy` whose `length` returns an object with a throwing conversion makes the
  caller receive the thrown value unchanged. This reaches `role_eligibility`, `limitations` and
  `redaction_rules_applied`. Of the reviewer's 282 probes, 33 escaped, all from this cause.
- **Advisory findings 2 and 3:** the filename getter defect that
  FOUNDER-ACT-20261006-TASK35-B3-CLARIFICATION B2 disposed of, unchanged; and no test pins the type check
  on `host.arch`, which the head enforces.
- **Recurrence:** the same substantive defect as the first verdict, recurring after a claimed correction
  (act A3, spec section 7.6).
- **Counted:** one round under each affected rubric milestone (act B1). Items 2 and 8 count once. The
  advisory findings are not a round. Rubric milestone 1 stands at **4**. Rubric milestone 4 stands at
  **2**.
- **Ruling:** the implementer `session:claude-code/m15-task35-r2`, which reported running on Claude Opus
  5, is reassigned (act B2) to `session:hermes/m15-task35-r3` on `deepseek-v4-flash`, surface
  `hermes-local-code`. The Founder chose it knowing Hermes's M19 history and that Hermes implemented the
  Task 60 correction round 2 under rubric milestone 1. The technical assessment in act B4 (spec section
  7.1) finds the code at the correction base sound apart from finding 1, preserves it, and covers both
  reassignments. The act authorizes one correction commit on PR #119 (act C1) that makes containment hold
  by construction (act B3). A re-review under reviewer id `codex` follows (act Part F). A substantive
  finding there is round 5 under rubric milestone 1 and round 3 under rubric milestone 4 (act B10).
- **Not recorded here:** the verdict text itself. It is posted verbatim on PR #119 by a session the
  Founder directs, after this pull request merges (act G2).

## Task 35 re-review (rubric milestone 1 round 5, rubric milestone 4 round 3)

- **Recorded:** 2026-10-08, under FOUNDER-ACT-20261008-TASK35-THIRD-CORRECTION
  (`docs/decisions/DEC-20261008-01-task35-third-correction-authorization.md`) B1 and G1.
- **Plan milestone:** M15, Task 35. **Rubric milestones:** 4 and 1. A substantive finding on Task 35
  counts under both (FOUNDER-ACT-20261004-TASK35-EXECUTION-AUTHORIZATION B10).
- **Verdict target:** `de8854340a2ef649e4afb0904dcd2a42dd314241`, the head of PR #119 (a draft), the
  second correction commit on `0528f788142e107a436266cf42005a1bf50f9bc7`.
- **Builder of the target:** `session:claude-code/m15-task35-r3-opus`, which reported running on Claude
  Opus 5.5, under FOUNDER-ACT-20261007-TASK35-BUILDER-AMENDMENT-2
  (`docs/decisions/DEC-20261007-03-task35-builder-amendment-2.md`). The Hermes assignment of the round-4
  entry was withdrawn by FOUNDER-ACT-20261007-TASK35-BUILDER-AMENDMENT
  (`docs/decisions/DEC-20261007-02-task35-builder-amendment.md`), and the GLM assignment that act made
  was withdrawn by the second amendment. Neither withdrawn session made a commit.
- **Reviewer:** `codex`, independent and non-authoring, in a session given no earlier Task 35 packet. It
  reports its model as the GPT-6 family with the exact variant unproven. That is an unverified
  self-report. It executed the act's D4 commands, the 282-case matrix of the previous verdict, a
  574-case ledger at each head, the required breaks and a deliberate break for each of tests 1 to 4 on
  macOS 27.0.1, arm64, with Bun 1.4.2.
- **Verdict text SHA-256:** `2dff1c64c66dc1d256d1aa9d44bd217fd8b59ec73a5319c5ced846ad7a8a5a5e`, from the
  Founder's saved copy.
- **Result:** FAIL. Items 1, 3, 4, 5, 6 and 7 returned PASS. Items 2, 8 and 9 returned FAIL on finding 1:
  the parser recognizes its own rejection through a module variable that every exported function sets,
  so input code that obtains a rejection from `evaluateCapabilityFreshness` or
  `capabilityRecordFilename` and rethrows it has it passed to the caller unchanged, with content the
  input chose. The reviewer reached this through a `length` trap that replaces `Array.prototype.push`,
  for each of `role_eligibility`, `limitations` and `redaction_rules_applied`. All twelve tests pass with
  this behavior. The 33 escapes of the previous verdict are contained at the head.
- **Advisory findings 2 and 3:** the filename getter defect that
  FOUNDER-ACT-20261006-TASK35-B3-CLARIFICATION B2 disposed of, unchanged; and three implementations that
  pass all twelve tests, two of them routes of finding 1 and one dropping the validation of
  `requested_model`.
- **Recurrence:** the same substantive defect as the three earlier verdicts, recurring after a claimed
  correction (act A3, spec section 7.6).
- **Counted:** one round under each affected rubric milestone (act B1). Items 2, 8 and 9 count once. The
  advisory findings are not a round. Rubric milestone 1 stands at **5**. Rubric milestone 4 stands at
  **3**. The round is entered against Claude Opus 5.5 (FOUNDER-ACT-20261007-TASK35-BUILDER-AMENDMENT-2
  B3).
- **Deviations recorded (act A7):** the builder session's first turn ran on `claude-sonnet-5-5` and
  stopped before any command, and the Founder switched the same session to Claude Opus 5.5; the Founder
  ran the builder's push after the harness blocked it; the Founder marked PR #119 ready at
  2026-10-08T09:52:57Z without an act and returned it to draft at 09:55:39Z; the Founder's approval
  review `5440139473` on `0528f788142e107a436266cf42005a1bf50f9bc7` preceded that head's re-review and
  was dismissed by the next push; and the builder made read-only API calls beyond its act. None changed
  the head under review or a round.
- **Ruling:** the implementer `session:claude-code/m15-task35-r3-opus` is reassigned (act B2) to
  `session:codex/m15-task35-r4` on the `codex` surface, a GPT model. The technical assessment in act B3
  (spec section 7.1) finds the code at the correction base sound apart from finding 1 and preserves it.
  The act authorizes one correction commit on PR #119 (act C1) that scopes the parser's recognition of
  its own rejections to each call (act B5), pinned inside test 7 (act B6). A re-review under reviewer id
  `gemini-antigravity` follows (act Part F). A substantive finding there is round 6 under rubric
  milestone 1 and round 4 under rubric milestone 4 (act B10).
- **Not recorded here:** the verdict text itself. It is posted verbatim on PR #119 by a session the
  Founder directs, after this pull request merges (act G2).

## Task 35 re-review verdict PASS (rubric milestone 1 round 5, rubric milestone 4 round 3, unchanged)

- **Recorded:** 2026-10-08, under FOUNDER-ACT-20261008-TASK35-REREVIEW-ACCEPTANCE
  (`docs/decisions/DEC-20261008-03-task35-rereview-acceptance.md`) C1, for the re-review of
  FOUNDER-ACT-20261008-TASK35-THIRD-CORRECTION Part F, read with
  FOUNDER-ACT-20261008-TASK35-CONTAINMENT-SCOPE.
- **Plan milestone:** M15, Task 35. **Rubric milestones:** 4 and 1.
- **Head reviewed:** `35b8b96c8e8636304df4836c85d4f534c9be579d`, the third correction commit on PR #119,
  built by `session:codex/m15-task35-r4`.
- **Reviewer:** `gemini-antigravity`, launched as `gemini-3.1-pro-high` and reporting itself as Gemini
  3.1 Pro (High), in a fresh session and worktree. The model is a self-report and the launch setting.
- **Verdict text SHA-256:** `414d1e5b9ba9dfa0351d0b2b9308067797bb28894dcdc21200ab4eb070c67b13`, from the
  Founder's saved copy. The text is posted on PR #119 under act C2.
- **Result:** PASS on all ten items. The reviewer reports `tsc` exit 0, 12 pass in the focused file,
  146 pass in 11 files in the protocol suite, and 1,571 pass, 0 fail in 96 files in the full suite on
  macOS with Bun 1.4.2. It reports finding 1 of the third verdict reproduced at the previous head and
  contained at the head, and every required break failing the intended test.
- **Advisories (act B4):** the case of the containment scope act A1; the `requested_model` coverage
  gap; the filename defect, whose fix is owed before any caller outside tests.
- **Gaps (act A3):** some output elided or summarized, replay and nested-parse inputs not given, and
  the known coverage gap and the filename advisory not reported.
- **Set aside (act A4):** an earlier session's report on the same head, after follow-up messages
  stated the record to it. It is not a verdict, is not cited and adds no round.
- **Counted:** no round. Rubric milestone 1 stays at **5**. Rubric milestone 4 stays at **3**.
- **Not authorized here:** leaving draft or merging PR #119, M15 closure and Task 36. Each needs a
  separate Founder act.

## Task 36 review verdict PASS (rubric milestone 1 round 5, rubric milestone 4 round 3, unchanged)

- **Recorded:** 2026-10-09, under FOUNDER-ACT-20261009-TASK36-REVIEW-ACCEPTANCE
  (`docs/decisions/DEC-20261009-02-task36-review-acceptance.md`) C1, for the review of
  FOUNDER-ACT-20261009-TASK36-EXECUTION-AUTHORIZATION Part E5.
- **Plan milestone:** M15, Task 36. **Rubric milestones:** 4 and 1.
- **Head reviewed:** `64c9a7b1c5914dfae1dde8b5103963ff8b4e4518`, the Task 36 commit on PR #129, built by
  `session:codex/m15-task36-r1`.
- **Reviewer:** `gemini-antigravity`, launched as `gemini-3.1-pro-high` and reporting the same model id,
  in a fresh session and clone. The model is a self-report and the launch setting.
- **Verdict text SHA-256:** `ece8da6e31979cdb93a9a66527b01df314af65cb5280a72499f6f1937ab5a69d`, from the
  Founder's saved copy. The text is posted on PR #129 under act C2.
- **Result:** PASS on all eight items. The reviewer reports `tsc` exit 0, 7 pass in the focused file,
  176 pass in 15 files across storage and protocol, and 1,578 pass, 0 fail in 97 files in the full
  suite on macOS with Bun 1.4.2. It reports each of the five required breaks failing its target test.
- **Advisory (act A3, B4):** no test fails if the module reads the clock; the act requires none.
- **Gaps (act A4):** the read list and the act hash not shown, the item 3 match not stated, the
  write-side parse rejection identified by name, and the B9 statement left out.
- **Rulings during the build (act A2):** the harness and model report; the sandbox rerun; five
  nested-sandbox failures, with the Founder's run outside any sandbox at 0 fail; and the removal of
  one blank line `bun install` inserted in `bun.lock`.
- **Counted:** no round. Rubric milestone 1 stays at **5**. Rubric milestone 4 stays at **3**.
- **Not authorized here:** leaving draft or merging PR #129, and M15 closure. Each needs a separate
  Founder act.

## M15 review checkpoint closed (rubric milestone 1 round 5, rubric milestone 4 round 3, unchanged)

- **Recorded:** 2026-10-10, under FOUNDER-ACT-20261010-M15-CHECKPOINT-CLOSURE
  (`docs/decisions/DEC-20261010-01-m15-checkpoint-closure.md`) C1, as
  FOUNDER-ACT-20261009-TASK36-EXECUTION-AUTHORIZATION E7 requires.
- **Plan milestone:** M15, Tasks 35 and 36. **Rubric milestones:** 4 and 1.
- **Closed at:** `28ce9bf9272a5ff864469081704a855a22f3027f`, the PR #129 merge commit.
- **Basis:** the accepted `gemini-antigravity` PASS on Task 35 at
  `35b8b96c8e8636304df4836c85d4f534c9be579d` (verdict SHA-256
  `414d1e5b9ba9dfa0351d0b2b9308067797bb28894dcdc21200ab4eb070c67b13`) and on Task 36 at
  `64c9a7b1c5914dfae1dde8b5103963ff8b4e4518` (verdict SHA-256
  `ece8da6e31979cdb93a9a66527b01df314af65cb5280a72499f6f1937ab5a69d`). Every path outside `docs/` on
  `main` at the closing head equals the Task 36 reviewed head. No further milestone review was held
  (act A5).
- **Advisories carried (act B2):** the Task 35 setter case; the `requested_model` coverage gap; no test
  for a clock read in the store; the directory path race on PR #129.
- **Discharged (act B3):** the filename defect of DEC-20261006-01 B2.
- **Notes (act A6):** the PR #130 merge authorization and thread reply were posted outside the guarded
  command, the authorization with its list numbering and header layout lost; one re-run each of a
  cancelled duplicate `code-review` run on PR #128 and PR #129.
- **Counted:** no round. Rubric milestone 1 stays at **5**. Rubric milestone 4 stays at **3**.
- **Not authorized here:** Task 37, M16 and every later task.

## Task 37 review verdict PASS (rubric milestone 1 round 5, rubric milestone 4 round 3, unchanged)

- **Recorded:** 2026-10-10, under FOUNDER-ACT-20261010-TASK37-REVIEW-ACCEPTANCE
  (`docs/decisions/DEC-20261010-04-task37-review-acceptance.md`) C1, for the review of
  FOUNDER-ACT-20261010-TASK37-EXECUTION-AUTHORIZATION Part E5.
- **Plan milestone:** M16, Task 37. **Rubric milestone:** 4.
- **Head reviewed:** `6af09a91bd9f1d4a2b8129a51eb142a3991b6b48`, the Task 37 commit on PR #134, built by
  `session:codex/m16-task37-r1` on the Founder's Ubuntu PC.
- **Reviewer:** `gemini-antigravity`, in a fresh session and clone on the Ubuntu PC, reporting the
  Antigravity CLI and Gemini 3.1 Pro (High). The model is a self-report; the act names no model.
- **Verdict text SHA-256:** `3841221592796c3b573e308404de07667946154f4203f28092b9fb873d307f32`, from the
  Founder's saved copy. The text is posted on PR #134 under act C2.
- **Result:** PASS on all eight items, no findings. The reviewer reports `tsc` exit 0, 5 pass in the
  focused file, 195 pass and 0 fail across protocol and architecture, and the six named breaks each
  failing a test. Its full suite showed 3 failures at the head and the same 3 at the base.
- **Gaps (act A5):** output summarized where verbatim output was required, runs outside a sandbox
  not stated, the act hash not shown, and the B10 statement left out.
- **Rulings during the build (act A2):** session skills loaded; `git fetch`, `bun install`,
  `git commit` and the full suite run outside the sandbox with approval; six pre-existing Ubuntu host
  failures at the base; and three corrections to the builder's own uncommitted test file.
- **Earlier attempt (act A6):** one INCONCLUSIVE review that stopped before reading code, kept with
  SHA-256 `9256b8aa68c8e9d8f87be5bf6e9b28e97c468acb71e4aaab59c17954b386a15b`. Not a verdict.
- **Linux evidence (act B4):** six full-suite failures at the base on the Ubuntu PC, three of which
  passed in the reviewer's run. Not taken up here.
- **Counted:** no round. Rubric milestone 1 stays at **5**. Rubric milestone 4 stays at **3**.
- **Not authorized here:** leaving draft or merging PR #134, and M16 closure. Each needs a separate
  Founder act.

## M16 review checkpoint closed (rubric milestone 1 round 5, rubric milestone 4 round 3, unchanged)

- **Recorded:** 2026-10-11, under FOUNDER-ACT-20261011-M16-CHECKPOINT-CLOSURE
  (`docs/decisions/DEC-20261011-01-m16-checkpoint-closure.md`) C1, as
  FOUNDER-ACT-20261010-TASK37-EXECUTION-AUTHORIZATION E7 requires.
- **Plan milestone:** M16, Task 37. **Rubric milestone:** 4.
- **Closed at:** `6ef0f18408e39e9d1aa14137afb76d9c09580e16`, the PR #134 merge commit.
- **Basis:** the accepted `gemini-antigravity` PASS on Task 37 at
  `6af09a91bd9f1d4a2b8129a51eb142a3991b6b48` (verdict SHA-256
  `3841221592796c3b573e308404de07667946154f4203f28092b9fb873d307f32`). Each of the six Task 37 files on
  `main` at the closing head equals the reviewed head. No further milestone review was held (act A5).
- **Finding after the review (act A4):** Copilot found that `redact` can expose a secret value through
  an earlier replacement marker. Ruled a binding advisory in the PR #134 merge authorization, comment
  6110189285, item 3, because no production allowlist has a `secret: true` variable. Not a counted
  review, so no round.
- **Advisories carried (act B2):** the redaction collision, binding on any act that adds a
  `secret: true` variable; the six Ubuntu host failures, before the Ubuntu spike run; and the four
  advisories of DEC-20261010-01 B2, unchanged.
- **Notes (act A6):** the merge command first run before the authorization was posted, stopping
  without effect; one re-run of a code-review run cancelled by the thread reply.
- **Counted:** no round. Rubric milestone 1 stays at **5**. Rubric milestone 4 stays at **3**.
- **Not authorized here:** the Linux amendment, the Ubuntu spike run, Task 45 and every later task.

## Task 45 review verdict PASS (rubric milestone 1 round 5, rubric milestone 4 round 3, rubric milestone 6 round 0, unchanged)

- **Recorded:** 2026-10-15, under FOUNDER-ACT-20261015-M20-CHECKPOINT-CLOSURE
  (`docs/decisions/DEC-20261015-03-m20-checkpoint-closure.md`) C1, as
  FOUNDER-ACT-20261013-TASK45-EXECUTION-AUTHORIZATION E6 requires.
- **Plan milestone:** M20, Task 45. **Rubric milestone:** 6.
- **Head reviewed:** `b3e6b885dcac855ef7c63eac673e0d3cac7f61ed`, two commits on PR #151 built by
  `session:codex/m20-task45-r1` on the Founder's Ubuntu PC: the Task 45 build
  `55970568fd96a46015d906a84eaf85500bd00585`, and the correction of DEC-20261015-01 after Verify (macOS)
  failed on the first commit.
- **Reviewer:** `gemini-antigravity`, in a fresh session and clone on the Ubuntu PC, reporting
  Antigravity and Gemini 4 Argon (Medium). The model is a self-report; the act names no model.
- **Verdict text SHA-256:** `d94042d1fdf99189bf840ee8e74e041597cd0e523554e9367c9ba277fdcecf8a`, from the
  Founder's saved copy. The text is posted on PR #151 as comment 6200725068, with the reviewer id and
  the head SHA.
- **Result:** PASS on all eight items. The reviewer reports `tsc` exit 0, 48 pass in
  `packages/supervisor`, 225 pass across protocol, storage and architecture, the full suite at 1,625 pass
  with only the known test 4 failing as at the base, and all nine named breaks each failing a test.
- **Finding:** one, classified as not counting under plan section 11.3: no test asserts that the plan's
  `repositoryFingerprint` is frozen, although the code freezes it.
- **Gaps:** a base-worktree suite run in the background and removed before it ended, then run cleanly;
  two labels on the finding; and the evidence copy made in the review session after the verdict.
- **Counted:** no round. Rubric milestone 1 stays at **5**. Rubric milestone 4 stays at **3**. Rubric
  milestone 6 stays at **0**.

## M20 review checkpoint closed (rubric milestone 1 round 5, rubric milestone 4 round 3, rubric milestone 6 round 0, unchanged)

- **Recorded:** 2026-10-15, under FOUNDER-ACT-20261015-M20-CHECKPOINT-CLOSURE
  (`docs/decisions/DEC-20261015-03-m20-checkpoint-closure.md`) C1, as
  FOUNDER-ACT-20261013-TASK45-EXECUTION-AUTHORIZATION E7 requires.
- **Plan milestone:** M20, Task 45. **Rubric milestone:** 6.
- **Closed at:** `78b6ec749f5141128e6a6159fbd97c7dd41341e4`, the PR #151 merge commit.
- **Basis:** the accepted `gemini-antigravity` PASS on Task 45 at
  `b3e6b885dcac855ef7c63eac673e0d3cac7f61ed` (verdict SHA-256
  `d94042d1fdf99189bf840ee8e74e041597cd0e523554e9367c9ba277fdcecf8a`). Each of the eight Task 45 files on
  `main` at the closing head equals the reviewed head. No further milestone review was held (act A5).
- **Findings after the review:** Copilot found that preflight does not check each execution's
  `independence_domain` against its registration, as spec section 9.1 requires, and that the
  envelope's repository identity is not bound to the checkout preflight examines. Ruled in the PR #151
  merge authorization, comment 6202101854, item 3: the first a binding advisory, the second an open
  design question. Not a counted review, so no round.
- **Advisories carried (act B5):** the supported-version range change of DEC-20261015-02 B5; the
  independence-domain check, binding on any act that authorizes a caller of `runPurePreflight`; the
  envelope repository binding; the fingerprint freeze assertion; and the advisories of DEC-20261011-01 B2,
  unchanged.
- **Counted:** no round. Rubric milestone 1 stays at **5**. Rubric milestone 4 stays at **3**. Rubric
  milestone 6 stays at **0**.
- **Not authorized here:** Task 46 before the filing pull request of act C1 has merged, Task 47 and
  every later task.

## Task 46 review verdict FAIL (rubric milestone 6 round 1 for the new builder)

- **Recorded:** 2026-10-16, under FOUNDER-ACT-20261016-TASK46-CORRECTION
  (`docs/decisions/DEC-20261016-02-task46-correction.md`) B1 and C1, for the review of
  FOUNDER-ACT-20261014-TASK46-EXECUTION-AUTHORIZATION
  (`docs/decisions/DEC-20261014-03-task46-transactional-build.md`) E4.
- **Plan milestone:** M21, Task 46. **Rubric milestone:** 6.
- **Head reviewed:** `2acdab6ab0930ecb5e280088a957157da904ee22`, the Task 46 round 1 commit on PR #155
  (`build/m21-task46-r1`), built by `session:antigravity/m21-task46-r1` from binding base
  `be996b1fd7ccbc1f5fdee914b1e9de31020b8461`.
- **Reviewer:** `codex`, independent and non-authoring, in a fresh session and clone on the Founder's
  Ubuntu PC.
- **Verdict text SHA-256:** `206b7ae9575c9f8d6a187d180050e99745ebf56e66a28627c5acb50267a2865c`, 14,507
  bytes, 262 lines, posted on PR #155 as comment 6207017331. That comment omitted the header lines
  naming the reviewer id, the head and the verdict, which DEC-20261016-02 A1 records: reviewer id
  `codex`, head `2acdab6ab0930ecb5e280088a957157da904ee22`, verdict FAIL.
- **Result:** FAIL. Items 2 to 6 of E4 returned PASS and item 1 returned FAIL on four substantive
  findings:
  1. `lifelines` created unbound placeholder records while `spawnPtyHost` in `hosts` created the
     anonymous lifeline, the host and the child launch in one call, leaving partial state on a failure
     injected at `children` without child records;
  2. an exception thrown by a caller-supplied observer after `session_activated` or
     `fencing_token_issued`, or at `storage`, changed the returned result, omitted resources or
     rejected the promise;
  3. `detail` copied raw text from a failing attester and from a thrown exception where metadata only
     was required;
  4. the package index exported `runTransactionalBuild(input)` with test-only seams (`registration`,
     `spawnHost`, `sources`, `terminateProcess`, `observers`) on the public input.
  The reviewer also showed that removing the provider comparison from `reattest` left all four tests
  passing.
- **Counted:** one round under rubric milestone 6 for the new builder (DEC-20261014-01 B2,
  DEC-20261014-03 B10, DEC-20261016-02 B1): round **1** of 2 for the new builder under rubric
  milestone 6 (total rubric milestone 6 rounds: **1**). Rubric milestone 1 stays at **5** prior to the
  Task 56 entry below. Rubric milestone 4 stays at **3**.
- **Ruling:** DEC-20261016-02 accepts the verdict, fixes the step/resource mapping and public/internal
  interface split in B2 to B6, and authorizes one correction commit on `build/m21-task46-r1`
  (`session:antigravity/m21-task46-r2`) on the Founder's MacBook, followed by a fresh Codex re-review
  (`codex`) on the MacBook.
- **Not authorized here:** Task 47, leaving draft or merging PR #155, or closing M21.

## Task 56 review verdict FAIL (rubric milestone 1 round 1 for the new builder)

- **Recorded:** 2026-10-16, under FOUNDER-ACT-20261016-TASK56-CORRECTION-AND-MACBOOK-HOST
  (`docs/decisions/DEC-20261016-03-task56-correction.md`) B1 and C1, for the review of
  FOUNDER-ACT-20261015-TASK56-EXECUTION-AUTHORIZATION
  (`docs/decisions/DEC-20261015-04-task56-antigravity-investigation.md`) E4.
- **Plan milestone:** M25, Task 56. **Rubric milestone:** 1.
- **Head reviewed:** `9302c8247cfad2b14cfded49ef382ce85bf0760a`, the Task 56 round 1 commit on PR #157
  (`build/m25-task56-r1`), built by `session:antigravity/m25-task56-r1` from binding base
  `be996b1fd7ccbc1f5fdee914b1e9de31020b8461` on the Founder's MacBook. Stored capability record
  `/Users/michaeldaley/Library/Application Support/MADVentures/madventures-tui/capability/antigravity/2026-10-16T03:11:04.805Z-827ba22b4aa3.json`,
  SHA-256 `704f23d9b6d82834bc23bd84e3ee4a58dcb7732e200ce5b74a3ad24a19982cbb`.
- **Reviewer:** `codex`, independent and non-authoring, in a fresh session and clone on the Founder's
  MacBook (host ratified by DEC-20261016-03 B1), reporting a model based on GPT-6 with no exact model
  identifier exposed.
- **Verdict text SHA-256:** `91b5e64a4e912bbfeb85762bc5ceeac970dc16eecda5054b8ca64d32f09c1b2b`, 40,433
  bytes, 745 lines, posted verbatim on PR #157 as comment 6214276402.
- **Result:** FAIL. Items 1, 3, 4, 6 and 7 of E4 returned PASS (including item 4 with zero required B6
  field discrepancies on the stored capability record) and items 2 and 5 returned FAIL on two
  substantive findings:
  1. documented nested subcommand help (`agy mcp <subcommand> --help`, `agy plugin <subcommand> --help`,
     `agy remote-control <subcommand> --help`, and `help` and `-h` forms) and `-h` flag forms were
     omitted from the captured probe set;
  2. `command -v agy` and the pre-probe and post-probe
     `shasum -a 256 /Users/michaeldaley/.local/bin/agy` fingerprint checks were summarized in Section 1
     without their full command, exit status, stdout and stderr capture blocks.
  Two advisory findings (narrative wording on `init.model`, and four synthetic probe gaps in
  `test/phase3a/evidence-pipeline.test.ts`) and one non-counting documentation finding (Task 60 `agy`
  version cited as `1.1.13` instead of `1.1.12`) were also reported.
- **Counted:** one round under rubric milestone 1 for the new builder (DEC-20261014-01 B2,
  DEC-20261015-04 B13, DEC-20261016-03 B1): round **1** of 2 for the new builder under rubric
  milestone 1 (overall rubric milestone 1 historical entries: **6**, consisting of 5 pre-reset rounds
  plus round 1 for the new builder). Rubric milestone 4 stays at **3**. Rubric milestone 6 stands at
  **1** (round 1 for the new builder).
- **Ruling:** DEC-20261016-03 accepts the verdict, preserves the stored capability record
  `2026-10-16T03:11:04.805Z-827ba22b4aa3.json` (`704f23d9b6d82834bc23bd84e3ee4a58dcb7732e200ce5b74a3ad24a19982cbb`)
  and its embedded JSON block byte-for-byte unchanged, authorizes one correction commit on
  `build/m25-task56-r1` (`session:antigravity/m25-task56-r2`) on the Founder's MacBook to complete the
  help and fingerprint captures and strengthen `test/phase3a/evidence-pipeline.test.ts`, followed by a
  fresh Codex re-review (`codex`) on the MacBook, and sets the MacBook host and runtime reading for
  DEC-20261016-01.
- **Not authorized here:** leaving draft or merging PR #157, closing M25, or certifying Antigravity for
  live Phase 3A roles.

## Task 56 review verdict FAIL (rubric milestone 1 round 2 for the new builder)

- **Recorded:** 2026-10-16, under FOUNDER-ACT-20261016-TASK56-REVIEW-CORRECTION
  (`docs/decisions/DEC-20261016-06-task56-review-correction.md`) B1 and C1, for the review of
  FOUNDER-ACT-20261016-TASK56-HELP-SCOPE-CORRECTION
  (`docs/decisions/DEC-20261016-05-task56-help-scope-correction.md`) B8.
- **Plan milestone:** M25, Task 56. **Rubric milestone:** 1.
- **Head reviewed:** `e1f3cda892250b91ccb25b6e0409dcb5a2a10da9`, the Task 56 round 2 commit on PR #157
  (`build/m25-task56-r1`), built by `session:antigravity/m25-task56-r2` from binding base
  `be996b1fd7ccbc1f5fdee914b1e9de31020b8461` on the Founder's MacBook. Stored capability record
  `/Users/michaeldaley/Library/Application Support/MADVentures/madventures-tui/capability/antigravity/2026-10-16T20:43:50.078Z-a4502aaf310b.json`,
  SHA-256 `0b7e9d47a31d4e9439ad1846f949f57518defcebfe3ef6ab0dbbfa98673ee983`. Superseded record
  `2026-10-16T03:11:04.805Z-827ba22b4aa3.json` (`704f23d9b6d82834bc23bd84e3ee4a58dcb7732e200ce5b74a3ad24a19982cbb`).
- **Reviewer:** `codex`, independent and non-authoring, in a fresh session and clone on the Founder's
  MacBook (`/Users/michaeldaley/madventures-tui-m25-task56-codex-r2`), reporting a model based on GPT-6
  with no exact model identifier exposed.
- **Verdict text SHA-256:** `6dd5f67cc191ffaedb13f3f9d5756c42e57f39ce244ba337a1c8014ce498891a`, 31,163
  bytes, 391 lines, saved at `/Users/michaeldaley/task56-r2-input/codex-review-r2.md`.
- **Result:** FAIL. Items 1 to 6 returned PASS (all 79 permitted help commands captured once, 92 total
  capture blocks, capability record verified, required failure fields match). Item 7 halted at failure
  stop before deliberate break testing. Findings:
  1. Substantive / blocking stop: `packages/supervisor/test/attestation.test.ts:71` failed in `bun test`
     and on a single foreground rerun (20 pass, 1 fail) due to the known macOS timer race analyzed in
     `DEC-20261016-01` A3;
  2. Substantive builder defect: `assertNoUnacceptedIdentityClaim` in
     `test/phase3a/evidence-pipeline.test.ts` split on punctuation including internal periods, consuming
     the dot in `init.model` and allowing `init.model is accepted as identity evidence.` to bypass
     rejection;
  3. Non-counting documentary gap: tests did not cite the two ratified stop and command evidence records
     (`builder-stop-r2-reinvestigation.txt` and `builder-step3-commands-r2.txt`).
- **Counted:** one round under rubric milestone 1 for the new builder (DEC-20261014-01 B2,
  DEC-20261015-04 B13, DEC-20261016-05 B8, DEC-20261016-06 B1): round **2** of 2 for the new builder
  under rubric milestone 1 (overall rubric milestone 1 historical entries: **7**, consisting of 5
  pre-reset rounds plus rounds 1 and 2 for the new builder). Rubric milestone 4 stays at **3**. Rubric
  milestone 6 stands at **1** (round 1 for the new builder).
- **Ruling:** DEC-20261016-06 accepts the review stop, clarifies the macOS supervisor attestation test
  timing race rule (up to 3 foreground runs satisfying verification if at least 1 passes 21/21 clean),
  preserves the verified 92 probe captures and capability record `2026-10-16T20:43:50.078Z-a4502aaf310b.json`
  unchanged, authorizes one correction commit on `build/m25-task56-r1` (`session:antigravity/m25-task56-r3`)
  on the Founder's MacBook to correct `assertNoUnacceptedIdentityClaim` and add documentary evidence
  citations in `test/phase3a/evidence-pipeline.test.ts`, followed by fresh Codex re-review (`codex`) on
  the MacBook.
- **Not authorized here:** leaving draft or merging PR #157, closing M25, or certifying Antigravity for
  live Phase 3A roles.

## Task 56 review verdict FAIL (rubric milestone 1 round 2 unchanged under DEC-20261017-01)

- **Recorded:** 2026-10-17, under FOUNDER-ACT-20261017-TASK56-R4-CORRECTION
  (`docs/decisions/DEC-20261017-01-task56-r4-correction.md`) B1 and C1, for the review of
  FOUNDER-ACT-20261016-TASK56-REVIEW-CORRECTION
  (`docs/decisions/DEC-20261016-06-task56-review-correction.md`) B8.
- **Plan milestone:** M25, Task 56. **Rubric milestone:** 1.
- **Head reviewed:** `2736998a9bff5ff88f3f55b20e93587716d65316`, the Task 56 round 3 commit on PR #157
  (`build/m25-task56-r1`), built by `session:antigravity/m25-task56-r3` from binding base
  `be996b1fd7ccbc1f5fdee914b1e9de31020b8461` on the Founder's MacBook. Stored capability record
  `/Users/michaeldaley/Library/Application Support/MADVentures/madventures-tui/capability/antigravity/2026-10-16T20:43:50.078Z-a4502aaf310b.json`,
  SHA-256 `0b7e9d47a31d4e9439ad1846f949f57518defcebfe3ef6ab0dbbfa98673ee983`. Superseded record
  `2026-10-16T03:11:04.805Z-827ba22b4aa3.json` (`704f23d9b6d82834bc23bd84e3ee4a58dcb7732e200ce5b74a3ad24a19982cbb`).
- **Reviewer:** `codex`, independent and non-authoring, in a fresh session and clone on the Founder's
  MacBook (`/Users/michaeldaley/madventures-tui-m25-task56-codex-r2`), reporting a model based on GPT-6
  with no exact model identifier exposed.
- **Verdict text SHA-256:** `108b0e559a25a6c5a2cfad31221ddab201ea3cfef50e9a7ca153f2e49da0540c`, 28,885
  bytes, 282 lines, saved at `/Users/michaeldaley/task56-r2-input/codex-review-r3.md`.
- **Result:** FAIL. Items 1 to 6 returned PASS. Item 8 halted at failure stop:
  1. Blocking verification stop: `packages/supervisor/test/attestation.test.ts:50:79` (`post-spawn cancellation reaps within the cleanup budget`) failed in `bun test` with observed signals `SIGTERM` instead of `SIGTERM, SIGKILL` due to the known macOS timer race analyzed in `DEC-20261016-01` A3, outside the narrow line 71 wording of `DEC-20261016-06` B2;
  2. Substantive source defect: `assertNoUnacceptedIdentityClaim` in `test/phase3a/evidence-pipeline.test.ts` permitted positive identity-acceptance claims when preceded by an unrelated negation without an enumerated conjunction (counterexample: `No provider metadata is present so init.model is accepted as identity evidence.`);
  3. Non-counting documentary discrepancy in report §4.93 regarding skipped command explanations.
- **Counted:** no round under Plan §11.3 (the builder followed verbatim B3 instructions, and full verification was halted by the out-of-scope harness race before deliberate breaks could run; resolved as a prompt and specification gap by specifying the exact robust assertion). Rubric milestone 1 stays at round **2** of 2 for the new builder (overall rubric milestone 1 historical entries: **8**, consisting of 5 pre-reset rounds plus rounds 1 and 2 for the new builder). Rubric milestone 4 stays at **3**. Rubric milestone 6 stands at **1** (round 1 for the new builder).
- **Ruling:** DEC-20261017-01 accepts the review stop, clarifies the macOS supervisor attestation test timing race rule to cover line 50 alongside line 71, specifies the exact robust assertion for `assertNoUnacceptedIdentityClaim`, preserves the verified 92 probe captures and capability record unchanged, authorizes one correction commit on `build/m25-task56-r1` (`session:antigravity/m25-task56-r4`) on the Founder's MacBook, followed by fresh Codex re-review (`codex`) on the MacBook. Any substantive defect in Round 4 requires immediate reassignment under Spec §7.6.
- **Not authorized here:** leaving draft or merging PR #157, closing M25, or certifying Antigravity for live Phase 3A roles.

## Task 56 review verdict FAIL (rubric milestone 1 round 3 for the builder, reassignment under Spec §7.6)

- **Recorded:** 2026-10-17, under FOUNDER-ACT-20261017-TASK56-REASSIGNMENT
  (`docs/decisions/DEC-20261017-02-task56-reassignment.md`) B1 and C1, for the review of
  FOUNDER-ACT-20261017-TASK56-R4-CORRECTION
  (`docs/decisions/DEC-20261017-01-task56-r4-correction.md`) B7.
- **Plan milestone:** M25, Task 56. **Rubric milestone:** 1.
- **Head reviewed:** `ae1bc8178c6ce78f750925443c54422d359a2ff7`, the Task 56 round 4 commit on PR #157
  (`build/m25-task56-r1`), built by `session:antigravity/m25-task56-r4` from binding base
  `be996b1fd7ccbc1f5fdee914b1e9de31020b8461` on the Founder's MacBook. Stored capability record
  `/Users/michaeldaley/Library/Application Support/MADVentures/madventures-tui/capability/antigravity/2026-10-16T20:43:50.078Z-a4502aaf310b.json`,
  SHA-256 `0b7e9d47a31d4e9439ad1846f949f57518defcebfe3ef6ab0dbbfa98673ee983`. Superseded record
  `2026-10-16T03:11:04.805Z-827ba22b4aa3.json` (`704f23d9b6d82834bc23bd84e3ee4a58dcb7732e200ce5b74a3ad24a19982cbb`).
- **Reviewer:** `codex`, independent and non-authoring, in a fresh session and clone on the Founder's
  MacBook (`/Users/michaeldaley/madventures-tui-m25-task56-codex-r2`), reporting a model based on GPT-6
  with no exact model identifier exposed.
- **Verdict text SHA-256:** `c89a4050d0af828c92eff2610ab8528a5cd68d9d0e204a7383ae7437c45eb6ed`, 34,862
  bytes, 326 lines, saved at `/Users/michaeldaley/task56-r2-input/codex-review-r4.md`.
- **Result:** FAIL. Items 1 to 6 returned PASS. Full test suite verification satisfied under `DEC-20261017-01`
  B2 (line 50 signal mismatch in full suite, isolated attempt 2 passed 21 pass, 0 fail). Finding:
  1. Substantive test-guard defect: `assertNoUnacceptedIdentityClaim` in `test/phase3a/evidence-pipeline.test.ts`
     permitted affirmative identity-acceptance claims separated from the primitive by parenthetical punctuation
     (reproduced counterexample: `No provider metadata is present; init.model, however, is accepted as identity evidence.`).
- **Counted:** one round under rubric milestone 1 (DEC-20261017-01 B1/B7, Spec §7.6): round **3** of 2 for
  Gemini Antigravity under rubric milestone 1 (overall rubric milestone 1 historical entries: **9**, consisting
  of 5 pre-reset rounds plus 4 post-reset Task 56 verdict entries: 3 counted rounds for Gemini Antigravity
  and 1 uncounted round under DEC-20261017-01). Reassignment is mandatory under Spec §7.6
  ("more than two correction rounds on one milestone" and "the same substantive defect recurs after a claimed
  correction"). Rubric milestone 4 stays at **3**. Rubric milestone 6 stands at **1**.
- **Ruling:** DEC-20261017-02 accepts the review report, reassigns Gemini Antigravity under Spec §7.6,
  preserves the sound implementation, 92 probe captures, report markdown, and capability records unchanged under
  Plan §11.4, amends DEC-20261014-01 B4 to permit independent Gemini Antigravity Tier-2 review of Codex work,
  authorizes successor builder Codex CLI (`session:codex/m25-task56-r5`) on the Founder's MacBook
  to apply the exact correction for `assertNoUnacceptedIdentityClaim` on top of `ae1bc8178c6ce78f750925443c54422d359a2ff7`,
  followed by fresh independent Tier-2 review by Gemini Antigravity (`antigravity`) on the MacBook.
- **Not authorized here:** leaving draft or merging PR #157, closing M25, or certifying Antigravity for live Phase 3A roles.

## Task 46 review verdict FAIL (rubric milestone 6 round 2 for the builder, reassignment under Spec §7.6)

- **Recorded:** 2026-10-17, under FOUNDER-ACT-20261017-TASK46-REASSIGNMENT
  (`docs/decisions/DEC-20261017-03-task46-reassignment.md`) B1 and C1, for the review of
  FOUNDER-ACT-20261016-TASK46-CORRECTION
  (`docs/decisions/DEC-20261016-02-task46-correction.md`) B10.
- **Plan milestone:** M21, Task 46. **Rubric milestone:** 6.
- **Head reviewed:** `eb36c0a391e1d9113a612c72279d2b685cfeb07c`, the Task 46 round 2 commit on PR #155
  (`build/m21-task46-r1`), built by `session:antigravity/m21-task46-r2` from binding base
  `1ee5a1d5c37fb2c1a77f8b9bf952179c3530f438` on the Founder's MacBook.
- **Reviewer:** `codex`, independent and non-authoring, in a fresh session and clone on the Founder's
  MacBook (`/Users/michaeldaley/madventures-tui-m21-task46-codex-r2`), reporting a model based on GPT-6
  with no exact model identifier exposed.
- **Verdict text SHA-256:** `d91ea907898b053ffb4afc50d16bf81e4c2d7fe60c1a8a79a9f8ed548017c107`, 26,031
  bytes, 261 lines, saved at `/Users/michaeldaley/task46-r2-input/codex-review-r2.md`.
- **Result:** FAIL. Items 1 to 5 returned PASS. Items 6 and 8 halted on verification stops:
  1. Substantive source defect: in `packages/supervisor/src/build.ts:878-885` and line 941, if
     `activeSnapshot = await client.getSnapshot()` rejects or throws after `session_activated` is
     committed to SQLite, `build.ts` falls through to
     `if (activeSnapshot === null || activeSnapshot.phase !== "active") return failAt("activate", "activation_failed")`,
     returning a failure result after a durable activation, breaching DEC-20261016-02 B4 and Addendum 3 Reading B item 2;
  2. Blocking verification stop: `packages/supervisor/test/attestation.test.ts:84`
     (`malformed JSON and every incorrect auth predicate fail closed`) timed out at 5011.63 ms under
     multi-file test load on macOS Darwin arm64, outside the narrow signal-sequence exception of
     DEC-20261017-02 B5.
- **Counted:** one round under rubric milestone 6 for Gemini Antigravity (DEC-20261016-02 B10,
  Spec §7.6): round **2** of 2 for Gemini Antigravity under rubric milestone 6 (total rubric milestone 6
  rounds: **2**). Reassignment is mandatory under Spec §7.6 ("the same substantive defect recurs after a
  claimed correction"). Rubric milestone 1 stands at **3** (reassigned). Rubric milestone 4 stays at **3**.
  Rubric milestone 6 stands at **2** (reassigned).
- **Ruling:** DEC-20261017-03 accepts the review report, reassigns Gemini Antigravity under Spec §7.6,
  preserves the sound implementation of B2, B3, B5, and B6 in candidate commit `eb36c0a391e1d9113a612c72279d2b685cfeb07c`
  unchanged under Plan §11.4, amends DEC-20261014-01 B4 to permit independent Gemini Antigravity Tier-2 review
  of Codex work on Task 46, expands the macOS supervisor attestation test timing exception to cover process-scheduling
  load timeouts on `attestation.test.ts:84` when verified by isolated rerun, authorizes successor builder
  Codex CLI (`session:codex/m21-task46-r3`) on the Founder's MacBook to implement the durable-activation snapshot
  fallback on top of `eb36c0a391e1d9113a612c72279d2b685cfeb07c`, followed by fresh independent Tier-2 review
  by Gemini Antigravity (`antigravity`) on the MacBook.
- **Not authorized here:** leaving draft or merging PR #155, closing M21, or Task 47.

## Task 46 review verdict PASS (rubric milestone 6, no round, recorded after the merge)

- **Recorded:** 2026-10-20, under FOUNDER-ACT-20261020-PHASE-3A-ORDER-AND-RECORDS
  (`docs/decisions/DEC-20261020-01-phase-3a-order-and-records.md`) B7.
- **Plan milestone:** M21, Task 46. **Rubric milestone:** 6.
- **Head reviewed:** `75f46426a05e7f0f9d02399093969872814691f3`, the Task 46 round 3 commit on PR #155,
  built by `session:codex/m21-task46-r3` under FOUNDER-ACT-20261017-TASK46-REASSIGNMENT.
- **Reviewer:** `antigravity`, a fresh Gemini 4 Argon (High) session on the Founder's MacBook, under
  `DEC-20261017-03` B7.
- **Verdict text SHA-256:** `ffb231658d0a78f26e90cf8fb75e1e7f2f7316c47231780daea1ee031fcf473d`, 22,333
  bytes, 384 lines, saved at `/Users/michaeldaley/task46-r2-input/gemini-review-r3.md`, posted on PR #155
  as comment 6294194476 after PR #155 merged as `fda8cfb67daca8faa5c589711d8c1f34f82178c7`.
- **Result:** PASS. **Counted:** no round. Rubric milestone 6 stands at **2** for Gemini Antigravity,
  reassigned.

## Task 56 review verdict PASS (rubric milestone 1, no round, recorded after the merge)

- **Recorded:** 2026-10-20, under `DEC-20261020-01` B7.
- **Plan milestone:** M25, Task 56. **Rubric milestone:** 1.
- **Head reviewed:** `d4a1d679f64464523b24a54deae3baa1bd7b0500`, the Task 56 round 5 commit on PR #157,
  built by `session:codex/m25-task56-r5` under FOUNDER-ACT-20261017-TASK56-REASSIGNMENT.
- **Reviewer:** `antigravity`, a fresh Gemini 4 Argon (High) session on the Founder's MacBook, under
  `DEC-20261017-02` B7.
- **Verdict text SHA-256:** `77cfaab4fe142c1f286314400b67012a3f7a7502cb6209d1a068bd85dc16a361`, 24,688
  bytes, 205 lines, saved at `/Users/michaeldaley/task56-r2-input/gemini-review-r5.md`, posted on PR #157
  as comment 6294195487 after PR #157 merged as `911d44aa18a7ba5b332d469683faae22d29e3b73`.
- **Result:** PASS. The investigation's overall verdict is fail, as spec section 9.13 expected.
  **Counted:** no round. Rubric milestone 1 stands at **3** for Gemini Antigravity, reassigned.

## Task 47 review verdict PASS (rubric milestone 6, no round)

- **Recorded:** 2026-10-20, under `DEC-20261020-01` B7.
- **Plan milestone:** M21, Task 47. **Rubric milestone:** 6.
- **Head reviewed:** `6f2bc887d5fc44e425205d62d95e47f67e2f10c8` on PR #167, built by
  `session:codex/m21-task47-r1` under FOUNDER-ACT-20261018-TASK47-EXECUTION-AUTHORIZATION.
- **Reviewer:** `antigravity`, a fresh Gemini 4 Argon (High) session on the Founder's MacBook.
- **Verdict text SHA-256:** `ab7e94ab9ce9d1b1f39df2ae81b997d78fed63d4e67f064dab14b703a753c134`, 13,042
  bytes, 188 lines, saved at `/Users/michaeldaley/task47-r1-input/gemini-review-r1.md`, posted on PR #167
  as comment 6251538502 by `daley40-lab`.
- **Result:** PASS. **Counted:** no round.

## Task 48 prerequisite review verdict PASS (rubric milestone 10, no round)

- **Recorded:** 2026-10-20, under `DEC-20261020-01` B7.
- **Plan milestone:** M22, Task 48 prerequisite. **Rubric milestone:** 10.
- **Head reviewed:** `57a4516ad68f7ea0429d7de54d179ccb6a29b024` on PR #172, built by
  `session:codex/m22-task48-r1`.
- **Reviewer:** `antigravity`, a fresh Gemini Antigravity session on the Founder's MacBook.
- **Verdict text SHA-256:** `503fd93edff19d053247bf464e8f442977f35716f3610fc5fe8eb1e32ed5be39`, 4,008
  bytes, 63 lines, saved at `/Users/michaeldaley/task48-pair-seam-r1-pr/gemini-review-r1.md`, posted on
  PR #172 as comment 6257337808 by `daley40-lab`.
- **Result:** PASS. **Counted:** no round.

## Task 48 review verdict PASS (rubric milestone 10, no round)

- **Recorded:** 2026-10-20, under `DEC-20261020-01` B7.
- **Plan milestone:** M22, Task 48. **Rubric milestone:** 10.
- **Head reviewed:** `1e7abbe2ac1bd48efd3181b79244f1e9821ecc2c` on PR #174, built by
  `session:codex/m22-task48-r1` under FOUNDER-ACT-20261018-TASK48-EXECUTION-AUTHORIZATION.
- **Reviewer:** `antigravity`, a fresh Gemini Antigravity session on the Founder's MacBook.
- **Verdict text SHA-256:** `0502af9de84b8271149de8c41bc01ddd52b56b4eaa3af761cbbed153a45fffa9`, 5,632
  bytes, 73 lines, saved at `/Users/michaeldaley/task48-r1-pr/gemini-review-r1.md`, posted on PR #174 as
  comment 6258827316 by `daley40-lab`.
- **Result:** PASS. **Counted:** no round. `DEC-20261020-01` B2 records that the act authorizing this task
  authorized a preflight caller before the change `DEC-20261015-03` B5 item 2 requires.

## Task 49 prerequisite review verdict PASS (rubric milestone 10, no round)

- **Recorded:** 2026-10-20, under `DEC-20261020-01` B7.
- **Plan milestone:** M22, Task 49 prerequisite. **Rubric milestone:** 10.
- **Head reviewed:** `c569fc609ec62a72a6cd62d9bd5077f2c6097c95` on PR #177, built by
  `session:codex/m22-task49-prereq-r1`.
- **Reviewer:** `antigravity`, a fresh Gemini Antigravity session on the Founder's MacBook.
- **Verdict text SHA-256:** `2bb13e682f3a0a5e747880cf52e8cc64b88ef312a546dcbd28bad37a988fbc35`, 7,985
  bytes, 117 lines, saved at `/Users/michaeldaley/task49-r1-pr/gemini-review-r1.md`, posted on PR #177 as
  comment 6278664190 by `daley40-lab`.
- **Result:** PASS. **Counted:** no round. `DEC-20261020-01` B5 files the approval under which this change
  projects the snapshot's `executions` member as the ruling on plan question (iii).

## M22 corrections review verdict PASS (rubric milestone 10, no round)

- **Recorded:** 2026-10-28, under `DEC-20261028-01` C1.
- **Plan milestone:** M22, the corrections of `DEC-20261027-01` B2 to B4. **Rubric milestone:** 10.
- **Head reviewed:** `5ef992f6ad6e53d18db493ed051d2fa59d5d2c5f` on PR #198, built by
  `session:codex/m22-corrections-r1`.
- **Reviewer:** `antigravity`, a fresh Gemini Antigravity session on the Founder's MacBook.
- **Verdict text SHA-256:** `93877eb1b1b9b4cb39be64723d46303eeab164e4388a2cdc5c7db26db91ef275`, 62,662
  bytes, 961 lines, saved at `/Users/michaeldaley/builds/m22-corrections-review-r1.md`, posted on PR #198
  as comments 6440061248 and 6440061784 by `decivantiq`.
- **Result:** PASS, no findings. **Counted:** no round. Merged at
  `ce4b276aa49bb36c7736c82136de24db88360903` under the authorization in comment 6452577539.

## Task 49 review verdict PASS (rubric milestone 10, no round)

- **Recorded:** 2026-10-28, under `DEC-20261028-01` C1.
- **Plan milestone:** M22, Task 49. **Rubric milestone:** 10.
- **Head reviewed:** `06fa371bae8195afa6524da6a02b35448fe8e8bb` on PR #201, built by
  `session:codex/m22-task49-r1`.
- **Reviewer:** `antigravity`, a fresh Gemini Antigravity session on the Founder's MacBook.
- **Verdict text SHA-256:** `c2e975c544cfd7cdeec5dfbacff4c734046b3d705ed47b6c706fd2b95c70b453`, 68,047
  bytes, 824 lines, saved at `/Users/michaeldaley/builds/m22-task49-review-r1.md`, posted on PR #201 as
  comments 6455139522 and 6455140002 by `decivantiq`.
- **Result:** PASS, no findings; three unclassified results ruled advisory by the merge authorization in
  comment 6457665692. **Counted:** no round. Merged at `2e62ebbb173d9649de999e5ef22c48812f36e6d0`.

## Task 50 review verdict PASS (rubric milestone 10, no round)

- **Recorded:** 2026-10-28, under `DEC-20261028-01` C1.
- **Plan milestone:** M22, Task 50. **Rubric milestone:** 10.
- **Head reviewed:** `c7eabf0ec8ad676e2d3ecc63075eedae9bfc3535` on PR #202, built by
  `session:codex/m22-task50-r1`.
- **Reviewer:** `antigravity`, a fresh Gemini Antigravity session on the Founder's MacBook.
- **Verdict text SHA-256:** `509229fa3e48c8ba79dba517420d858e466cc931c3bccdea038170012c98d0ae`, 77,265
  bytes, 894 lines, saved at `/Users/michaeldaley/builds/m22-task50-review-r1.md`, posted on PR #202 as
  comments 6466766561 and 6466767164 by `decivantiq`.
- **Result:** PASS, three advisory findings. **Counted:** no round. Merged at
  `2b47fea87a766c345ab295ffb3342d6be445c231` under the authorization in comment 6468466154.

## M22 review checkpoint closed (rubric milestone 10, count unchanged)

- **Recorded:** 2026-10-28, under `DEC-20261028-01` B2 and C1.
- **Plan milestone:** M22, Tasks 48 to 50. **Rubric milestone:** 10.
- **Closed at:** `2b47fea87a766c345ab295ffb3342d6be445c231`, the merge of PR #202.
- **Count:** rubric milestone 10 stays at 0 correction rounds.
- **Carried forward (act B4):** the PTY host's loading of a `.env` file from the repository root, and
  the production routing of `pty_input` and `pty_resize`, both in `packages/broker`; tests of a failing
  duplicate lookup in `publish` and `publishIncident`, and of a refused duplicate that builds no record;
  a `packages/pty-host` test of the child's environment when the host's holds more; `test/phase3a` tests
  of refused input and resize, a clean exit on SIGINT, the returned session by `Reflect.ownKeys`, and a
  refused command in the third environment test; and the items of `DEC-20261027-01` B9, unchanged.
- **Limitations stated:** the PTY host environment capture is what the build hands the host; no session
  path exercises the redaction of a secret-marked value; the Task 49 fixture uses Bun's `_refreshSize`.

## M23 and M24 review verdict FAIL (rubric milestone 10, round 1, recorded after the merge)

- **Recorded:** 2026-11-01, under `DEC-20261101-01` B1 and C1.
- **Plan milestone:** M23 and M24, Tasks 51 to 55. **Rubric milestone:** 10.
- **Head reviewed:** `03b31247374cba31fc70f5fa64e018b1b62ec651` on PR #205, built by
  `session:codex/m23-m24-r1` and `session:codex/m23-m24-r2`.
- **Reviewer:** `antigravity`, a fresh Gemini 4 session on Antigravity on the Founder's MacBook.
- **Verdict text SHA-256:** `8a30d88ab446662cfc39d54b1e1d3922d063841c4ddbb41a9febaf81f03f8882`, 66,928
  bytes, 603 lines, saved at `/Users/michaeldaley/builds/m23-m24-review-r1.md`, posted on PR #205 as
  comments 6520305862 and 6520306444 by `decivantiq`.
- **Result:** FAIL, three substantive and three advisory findings. **Counted:** one round. Rubric
  milestone 10 stands at **1**. The Founder authorized one correction commit under `DEC-20261028-02` B12.

## M23 and M24 review verdict FAIL (rubric milestone 10, round 2, recorded after the merge)

- **Recorded:** 2026-11-01, under `DEC-20261101-01` B1 and C1.
- **Plan milestone:** M23 and M24, Tasks 51 to 55. **Rubric milestone:** 10.
- **Head reviewed:** `c4526065216ac86a0c10c1bbcba13b04e36486de` on PR #205, the correction round 1
  commit, built by `session:codex/m23-m24-r3`.
- **Reviewer:** `antigravity`, a fresh Gemini 4 session on Antigravity on the Founder's MacBook.
- **Verdict text SHA-256:** `c2206bce0c8b565fe6339e91282849b6100d80ed1b13f9051435cea74dc9bdaa`, 93,217
  bytes, 972 lines, saved at `/Users/michaeldaley/builds/m23-m24-review-r2.md`, posted on PR #205 as
  comments 6542800271 and 6542800622 by `decivantiq` on 2026-10-31, after the branch had moved past
  that head.
- **Result:** FAIL, three substantive and two advisory findings. **Counted:** one round. Rubric
  milestone 10 stands at **2**. The Founder ruled on the second FAIL under `DEC-20261028-02` B12 and
  authorized one more correction commit.

## M23 and M24 review verdict PASS (rubric milestone 10, no round, recorded after the merge)

- **Recorded:** 2026-11-01, under `DEC-20261101-01` B1 and C1.
- **Plan milestone:** M23 and M24, Tasks 51 to 55. **Rubric milestone:** 10.
- **Head reviewed:** `29a6d8e8dda5e4b54c8c73207aa2b68221099682` on PR #205, after the correction round 2
  commit and two continuous-integration fix commits, all built by `session:codex/m23-m24-r4`.
- **Reviewer:** `antigravity`, a fresh Gemini 4 session on Antigravity on the Founder's MacBook.
- **Verdict text SHA-256:** `e5941fa9a9f75c348ffdee1c928b11bdf797bb1700b1d8664c3ff7fc4cc9f4b2`, 101,890
  bytes, 1,229 lines, saved at `/Users/michaeldaley/builds/m23-m24-review-r3.md`, posted on PR #205 as
  comments 6561055183 and 6561055498 by `decivantiq`.
- **Result:** PASS, one advisory finding and two findings that do not count. **Counted:** no round.
  Rubric milestone 10 stays at **2**. Accepted despite Hermes running when the review began, against
  `DEC-20261028-01` B5, as the merge authorization records. Merged at
  `92dd83de6cca9141c7ae53166cdce4ace9da643e` under the authorization in comment 6561961475.

## M23 and M24 review checkpoints closed (rubric milestone 10, count 2)

- **Recorded:** 2026-11-01, under `DEC-20261101-01` B2 and C1.
- **Plan milestone:** M23 and M24, Tasks 51 to 55. **Rubric milestone:** 10.
- **Closed at:** `92dd83de6cca9141c7ae53166cdce4ace9da643e`, the merge of PR #205, under
  `DEC-20261028-02` B13 and the authorization in comment 6561961475.
- **Count:** rubric milestone 10 stands at **2** correction rounds for the Codex builder sessions of
  that build. The next verdict with a substantive finding on rubric milestone 10 work by those builders
  requires reassignment under spec §7.6.
- **Carried forward (authorization item 7):** no test fails when the checks of the session's ledger and
  output subdirectories are deleted; the export into a pre-created `sanitized-evidence` directory; an
  end-to-end malformed-frame scenario through a production receive path, once one exists; the
  authentication-expiry and attestation scenarios through a production detector, once one exists; the
  relative import of `packages/supervisor/src` by `export-evidence.ts`; and the three advisory findings
  of the first review: a silent but running host, a `manifest_hash` that does not cover
  `redaction_rules_applied`, and a lost exit code in the build log.
- **Limitations stated:** among those the PR body states, on Linux the descriptor test cannot check
  that the supervisor holds each host's write end, and no allowlist marks a variable secret.

## M20 corrections review verdict PASS (rubric milestone 6, no round, recorded after the merge)

- **Recorded:** 2026-11-01, under `DEC-20261101-01` B3 and C1.
- **Plan milestone:** M20, the corrections of `DEC-20261016-01`. **Rubric milestone:** 6.
- **Head reviewed:** `b7cbce50f3494f2b9bae1e3de9844a558af86360` on PR #183, built by
  `session:codex/m20-corrections-r1`.
- **Reviewer:** `antigravity`, a fresh Gemini 4 session on Antigravity on the Founder's MacBook.
- **Verdict text SHA-256:** `0cb46d7b77d87498f61cb7b0cb4632f90685f521107db8132cf56c83c16ae597`, 44,550
  bytes, 698 lines, saved at `/Users/michaeldaley/m20-corrections-review-r1.md`, posted on PR #183 as
  comment 6330234977 by `decivantiq`.
- **Result:** PASS, no findings. **Counted:** no round. Merged at
  `3dc42f8b687fbd41cca45456f127e66114ce212c` under the authorization in comment 6331179117.

## Task 24 review verdict PASS (rubric milestone 7, no round, recorded after the merge)

- **Recorded:** 2026-11-01, under `DEC-20261101-01` B3 and C1.
- **Plan milestone:** M10, Task 24. **Rubric milestone:** 7.
- **Head reviewed:** `c201cde18077b789b8aefe7c5f88db61d44649e5` on PR #188, built by
  `session:codex/m10-task24-r1`.
- **Reviewer:** `antigravity`, a fresh Gemini 4 session on Antigravity on the Founder's MacBook.
- **Verdict text SHA-256:** `4db3d56c28eccf1aa6c224b3b58f378c53469a5642a0cb126eedb565e3351c1f`, 49,079
  bytes, 628 lines, saved at `/Users/michaeldaley/m10-task24-review-r1.md`, posted on PR #188 as comment
  6375320541 by `decivantiq`.
- **Result:** PASS. **Counted:** no round. The correction of `DEC-20261023-01` Part C followed, which
  its C8 rules adds no round.

## Task 24 correction review verdict PASS (rubric milestone 7, no round, recorded after the merge)

- **Recorded:** 2026-11-01, under `DEC-20261101-01` B3 and C1.
- **Plan milestone:** M10, Task 24, the correction of `DEC-20261023-01` Part C. **Rubric milestone:** 7.
- **Head reviewed:** `85dbf6162b930d775d9023df9c8cb4f4bee61ac1` on PR #188, built by
  `session:codex/m10-task24-r2`.
- **Reviewer:** `antigravity`, a fresh Gemini 4 session on Antigravity on the Founder's MacBook.
- **Verdict text SHA-256:** `8047ebd0567bb65bdfdff9ade986b70c3860218f4473ec4e3f96e64488744fd6`, 44,545
  bytes, 691 lines, saved at `/Users/michaeldaley/m10-task24-review-r2.md`, posted on PR #188 as comment
  6388953643 by `decivantiq`.
- **Result:** PASS. **Counted:** no round. Merged at `7e4572c95d90c19b5403c07c8d4cd146c6d37d98` under the
  authorization in comment 6389032475.

## Task 25 review verdict PASS (rubric milestone 7, no round, recorded after the merge)

- **Recorded:** 2026-11-01, under `DEC-20261101-01` B3 and C1.
- **Plan milestone:** M10, Task 25. **Rubric milestone:** 7.
- **Head reviewed:** `899b73c8aa9e07425b8da1a92978eb020c67ddee` on PR #193, built by
  `session:codex/m10-task25-r1`.
- **Reviewer:** `antigravity`, a fresh Gemini 4 session on Antigravity on the Founder's MacBook.
- **Verdict text SHA-256:** `9d1cfef449efd478c6d8211a247d8d6a2c837bfd8e263bb94cb0e6ee45b611d9`, 68,570
  bytes, 1,453 lines, saved at `/Users/michaeldaley/m10-task25-review-r1.md`, posted on PR #193 as
  comments 6399327909 and 6399328180 by `decivantiq`.
- **Result:** PASS, one advisory finding. **Counted:** no round. Merged at
  `418a0269b5d360690e3c5cd7c83663f022d1eba7` under the authorization in comment 6404998399.

## Stabilization build review verdict PASS (no rubric milestone, no round, recorded after the merge)

- **Recorded:** 2026-11-01, under `DEC-20261101-01` B3 and C1.
- **Plan milestone:** none; the stabilization build of `DEC-20261023-01` Part D, not a plan task.
  **Rubric milestone:** none.
- **Head reviewed:** `101de437ae37d76dfc4e8e957e4bf9a82d761d31` on PR #195, built by
  `session:codex/stabilization-r1`.
- **Reviewer:** `antigravity`, a fresh Gemini 4 session on Antigravity on the Founder's MacBook.
- **Verdict text SHA-256:** `bc2d42755468e2a1299b966ce34f1801d5ac64f8ca31d6e7de4b6fa942a049e0`, 82,182
  bytes, 1,349 lines, saved at `/Users/michaeldaley/builds/stabilization-review-r1.md`, posted on PR #195
  as comments 6428934617 and 6428935159 by `decivantiq`.
- **Result:** PASS, no findings. **Counted:** no round. Merged at
  `23ce34bce1e74c9f462e4e4f3c96695e2aa78f72` under the authorization in comment 6431310144.

## M21 review checkpoint closed (rubric milestone 6, count unchanged)

- **Recorded:** 2026-11-01, under `DEC-20261101-01` B4 and C1.
- **Plan milestone:** M21, Tasks 46 and 47. **Rubric milestone:** 6.
- **Closed at:** `0da8119820b2ad6d8111c725250dd20e840a7b82`, the merge of PR #167, on the Task 46 and
  Task 47 entries above, under `DEC-20261020-01` B8.
- **Count:** rubric milestone 6 stays at **2**, reassigned.

## Hardening A review verdict PASS (no rubric milestone, no round)

- **Recorded:** 2026-11-02, under `DEC-20261102-04` B1 and C1.
- **Plan milestone:** none; Hardening A of `DEC-20261102-02`, items 1, 3, 4, 7, 8, 9 and 10 of
  `DEC-20261102-01`, not a plan task. **Rubric milestone:** none.
- **Head reviewed:** `7e1d094ca53797fb88d591d1f05cab677b4332f4` on PR #211, built by
  `session:codex/hardening-a-r1`.
- **Reviewer:** `antigravity`, a fresh session on Antigravity on the Founder's MacBook. The harness did
  not show the model; the Founder confirmed Gemini 4 to the session before it read any file.
- **Verdict text SHA-256:** `c165b71b57cbd7a65eaec2779f03895e8e2bc8b7ca5f49d71f60ac758a22c54e`, 82,221
  bytes, 1,029 lines, saved at `/Users/michaeldaley/builds/review-pr211-r1.md`, posted on PR #211 as
  comments 6583571337 and 6583572134 by `decivantiq`.
- **Result:** PASS, no findings. **Counted:** no round. Copilot's three later findings are ruled in
  `DEC-20261102-04` B2. Merged at `e051ed90802f754495d3f3374192b304e29a6218` under `DEC-20261102-02` B7.

## Hardening B review verdict PASS, round 1 (no rubric milestone, no round)

- **Recorded:** 2026-11-02, under `DEC-20261102-04` B1 and C1.
- **Plan milestone:** none; Hardening B of `DEC-20261102-02`, items 5, 12, 13 and 17 of
  `DEC-20261102-01`, not a plan task. Item 18 was not built and is closed by `DEC-20261102-04` B4.
  **Rubric milestone:** none.
- **Head reviewed:** `0a80144047b64fffdc684d437b49adbe5f0fac9f` on PR #213, built by
  `session:claude-code/hardening-b-r1`.
- **Reviewer:** `antigravity`, a fresh session on Antigravity on the Founder's MacBook, started with
  Gemini 4. The harness did not show the model.
- **Verdict text SHA-256:** `177315d22be33b77ad4d81181b9f3051450958c178669bd4cf4b499183148f6d`, 59,593
  bytes, 680 lines, saved at `/Users/michaeldaley/builds/review-pr213-r1.md`, posted on PR #213 as
  comments 6583234970 and 6583235767 by `decivantiq`.
- **Result:** PASS, four advisory findings, carried under `DEC-20261102-04` B3. **Counted:** no round.
  A later Copilot finding led to one correction commit under Hardening B builder addendum 1.

## Hardening B review verdict PASS, round 2 (no rubric milestone, no round)

- **Recorded:** 2026-11-02, under `DEC-20261102-04` B1 and C1.
- **Plan milestone:** none; the correction of Hardening B under its builder addendum 1, part of item 13
  of `DEC-20261102-01`, not a plan task. **Rubric milestone:** none.
- **Head reviewed:** `7a23f9cd085e12ea6ad29ab5e3d8957de1e1baed` on PR #213, one commit on
  `0a80144047b64fffdc684d437b49adbe5f0fac9f`, built by `session:claude-code/hardening-b-r1`.
- **Reviewer:** `antigravity`, a fresh session on Antigravity on the Founder's MacBook, showing the
  model Gemini 4 Argon (High).
- **Verdict text SHA-256:** `1c5ec2de4362ea97ccd482f96b16e8715c12be5c8688def97f0b5bde64570234`, 43,905
  bytes, 627 lines, saved at `/Users/michaeldaley/builds/review-pr213-r2.md`, posted on PR #213 as
  comment 6586956420 by `decivantiq`.
- **Result:** PASS, two findings classed as not counting under plan §11.3. **Counted:** no round.
  Rubric milestone 10's total stays at **2**. Merged at `cb0bc264b0224b2943250e138570aa43f17efbae`
  under `DEC-20261102-02` B7.

## Hardening C review verdict PASS (no rubric milestone, no round)

- **Recorded:** 2026-11-03, under `DEC-20261103-01` B1 and C1.
- **Plan milestone:** none; Hardening C of `DEC-20261102-04` B5, the acknowledgement deadline of
  `escalateWedgedHost` and the calibration of the temporary-path recorder, not a plan task.
  **Rubric milestone:** none.
- **Head reviewed:** `038b995de6deee7c67df90276c36d9a8fbb3526e` on PR #215, built by
  `session:codex/hardening-c-r1`.
- **Reviewer:** `antigravity`, a fresh session on Antigravity on the Founder's MacBook, started with
  Gemini 4. The harness did not show the model.
- **Verdict text SHA-256:** `4c1c8ed99751da227932846338388f8f28b988120665235c2f2f18043e67121f`, 62,094
  bytes, 800 lines, saved at `/Users/michaeldaley/builds/review-pr215-r1.md`, posted on PR #215 as
  comments 6595656310 and 6595656646 by `decivantiq`.
- **Result:** PASS, four advisory findings; three are taken into Hardening D and one is closed under
  `DEC-20261103-01` B2. The report's description of the deadline test and two of its quotations of
  `DEC-20261102-04` are inaccurate, as `DEC-20261103-01` A2 item 2 records; the Founder accepted the PASS
  on the runs its logs record. **Counted:** no round. Rubric milestone 10's total stays at **2**. Merged
  at `b0722bf0bf6ae81c78ea14443a01add32880554a` under `DEC-20261102-02` B7.

## Hardening D review verdict PASS (no rubric milestone, no round)

- **Recorded:** 2026-11-03, under `DEC-20261103-03` B1 and C1.
- **Plan milestone:** none; Hardening D of `DEC-20261103-01` B6, the Linux oracle of the
  environment-forwarding test, the ordering of the refused-input test, the acknowledgement-deadline
  test and the lifeline-EOF timer, not a plan task. **Rubric milestone:** none.
- **Head reviewed:** `de72c2e18a437301a081253376c6ad36d55ce87f` on PR #217, built by
  `session:claude-code/hardening-d-r1`.
- **Reviewer:** `antigravity`, a fresh session on Antigravity on the Founder's MacBook, started with
  Gemini 4.
- **Verdict text SHA-256:** `bc250015e197c65c348cd4df318f72820e38d8472acf5514e2c3d31690551023`, 62,255
  bytes, 946 lines, saved at `/Users/michaeldaley/builds/review-pr217-r1.md`, posted on PR #217 as
  comments 6616468245 and 6616468694 by `decivantiq`.
- **Result:** PASS, no findings. Item 2 of the review prompt was worded wrongly by the drafting
  assistant, and the reviewer applied `DEC-20261103-01` B6 item 3 instead; the build log's section for
  item 1 says "Deviations: none" while the builder's description lists three, as `DEC-20261103-03` A2
  item 5 records. The first run of Verify at this head failed one test outside the pull request, at
  `test/phase3a/runtime-harness.ts` line 490, and its one re-run passed. **Counted:** no round. Rubric
  milestone 10's total stays at **2**. Merged at `fe471b844bdfbfd43aff89841ac1f34c3201f63d` under
  `DEC-20261102-02` B7.

## Task 57 review verdict PASS (rubric milestone 1, no round, recorded after the merge)

- **Recorded:** 2026-11-04, under `DEC-20261104-01` B1 and C1.
- **Plan milestone:** M25, Task 57. **Rubric milestone:** 1.
- **Head reviewed:** `df2baba9130f121c8fbc5c83d0406f9b5e8f5202` on PR #219, built by
  `session:codex/m25-task57-r1` under `DEC-20261103-02` and its Addendum 1.
- **Reviewer:** `antigravity`, a fresh session on Antigravity on the Founder's MacBook, with Gemini 4
  Argon selected in the harness's settings.
- **Verdict text SHA-256:** `c699805e751301fb2a4520143f4b066483ec59eb4fe905ce8cc651ddc23834a1`, 65,087
  bytes, 1,190 lines, saved at `/Users/michaeldaley/builds/review-pr219-r1.md`, posted on PR #219 as
  comments 6621443632 and 6621443978 by `decivantiq`.
- **Result:** PASS, no substantive finding, three advisory findings. The investigation's overall result
  is pass: the first clause of spec section 2.2 is not established and the second is met. Copilot's
  three comments were closed by the Founder's note, comment 6623244436. **Counted:** no round. Rubric
  milestone 1's count is unchanged. Merged at `5d86f42cc396a5fa06b299bd166dc6fd4d3f79f9` under
  `DEC-20261103-02` E6.

## M25 review checkpoint closed (rubric milestone 1, count unchanged)

- **Recorded:** 2026-11-04, under `DEC-20261104-01` B2 and C1.
- **Plan milestone:** M25, Tasks 56 and 57. **Rubric milestone:** 1.
- **Closed at:** the merge of the pull request that files `DEC-20261104-01`, on the Task 56 and Task 57
  entries above.
- **Count:** rubric milestone 1's count is unchanged.
- **Carried forward (act B3):** the three advisory findings of the Task 57 review: test 1 does not
  require a `system/init` event in items 9 and 11, nor check the model and provider of item 10's
  responses; test 3's label check misses some ways of writing the labels; and test 2 gives no partial
  role list. Copilot's comment 4463136336: test 1 does not check the exit status of items 6, 7 and 9 to
  13. The suggestions in the overview of Copilot's review 5762676488: assert each capture's metadata,
  item 13's fallback, and the identity metadata of items 10 and 11.
- **Carried to Phase 3B (act B4):** live attestation for `claude-code` checks the model of every
  response, and a fallback to another model ends the session as an identity mismatch.

## Hardening E review verdict PASS (no rubric milestone, no round)

- **Recorded:** 2026-11-04, under `DEC-20261104-01` B5 and C1.
- **Plan milestone:** none; Hardening E of `DEC-20261103-03` B2, the atomic write of the fixture's
  descendant record and the retried parse of its wait, not a plan task. **Rubric milestone:** none.
- **Head reviewed:** `4d752aa805f4a41e5c17c4b1e5c8f1144890ed9c` on PR #221, built by
  `session:claude-code/hardening-e-r1`.
- **Reviewer:** `antigravity`, a fresh session on Antigravity on the Founder's MacBook, with Gemini 4
  Argon at the high setting selected in the harness.
- **Verdict text SHA-256:** `0bac54a4696001b5f80d657df793f47cc7125d3324eec136d6d1862387f29a91`, 66,892
  bytes, 1,152 lines, saved at `/Users/michaeldaley/builds/review-pr221-r1.md`, posted on PR #221 as
  comments 6636729420 and 6636730124 by `decivantiq`.
- **Result:** PASS, no substantive finding, three advisory findings: no test catches the wait
  accepting an unusable pid, the fixture writing the record directly under its final name, or the wait
  accepting a partly written record or outliving its deadline. Section 4 of the report quotes three
  logs wrongly; the logs hold real output, and every other quoted result checked is in its log, as
  `DEC-20261104-01` A5 item 4 records. **Counted:** no round. Merged at
  `fef6e64048c30e8df0ba9f44437fc077d8dcaf1e` under `DEC-20261103-03` B2 item 7. The hunt at that merge
  passed 40 of 40 runs on the two certification hosts.

## M25 closing merge recorded (rubric milestone 1, count unchanged)

- **Recorded:** 2026-11-04, under `DEC-20261104-02` B1 and C1.
- **Plan milestone:** M25, Tasks 56 and 57. **Rubric milestone:** 1.
- **Closing merge:** `27d8e83ceca252be753d7994872a3dca50494782`, the merge of PR #222, which filed
  `DEC-20261104-01` and put the entry headed "M25 review checkpoint closed" on `main` under its B2.
- **Count:** rubric milestone 1's count is unchanged.

## Hardening F review verdict PASS (no rubric milestone, no round)

- **Recorded:** 2026-11-05, under `DEC-20261105-01` B1 and C1.
- **Plan milestone:** none; Hardening F of `DEC-20261104-02` B3, as its Addenda 1 and 2 amend it, the
  printed termination and grace timings of the PTY host signal tests, not a plan task. **Rubric
  milestone:** none.
- **Head reviewed:** `d8c91a25978fe8c3b748dd06ac3f87b01e835817` on PR #224, built in two commits by
  `session:claude-code/hardening-f-r1`.
- **Reviewer:** `antigravity`, a fresh session on Antigravity on the Founder's MacBook, with Gemini 4
  Argon (High) as the harness showed it.
- **Verdict text SHA-256:** `9427abda1f715fa62f7ec185e3c1441cde89a5c86392b826a40839d182254cb2`, 52,041
  bytes, 812 lines, saved at `/Users/michaeldaley/builds/review-pr224-r1.md`, posted on PR #224 as
  comment 6658119243 by `decivantiq`.
- **Result:** PASS, no findings. The smallest `grace_ms` in an unmodified run was 2004.90; a probe that
  blocked the test's event loop for 50 ms printed 1956.79, the limitation the build log records.
  **Counted:** no round. Merged at `ffcecaf9dbb6b2de3b406e475825137ddfe726b7` under `DEC-20261104-02` B3
  item 6. That merge is Task 58's candidate commit under `DEC-20261104-02` B5.

## Task 58 review verdict PASS (rubric milestones 2 and 10, no round, recorded after the merge)

- **Recorded:** 2026-11-05, under `DEC-20261105-02` B1, B2 and C1.
- **Plan milestone:** M26, Task 58. **Rubric milestones:** 2 and 10.
- **Head reviewed:** `b40223570e9483559068fd6d2739e83203ccb4be` on PR #225, built by
  `session:claude-code/m26-task58-r1` under `DEC-20261104-02` B9 and its Addenda 1 to 3.
- **Reviewer:** `antigravity`, a fresh session on Antigravity on the Founder's MacBook, with Gemini 4
  Argon · high selected in the harness.
- **Verdict text SHA-256:** `980e66538ac90e8324652b0b913a8299f854b2346318367004bc02ced35cc4f9`, 68,881
  bytes, 859 lines, saved at `/Users/michaeldaley/builds/review-pr225-r1.md`, posted on PR #225 as
  comments 6670880450 and 6670880905 by `decivantiq`.
- **Result:** PASS, no substantive finding, four advisory findings: no test requires an
  operating-system version, a complete rather than filtered suite count, the grace row's `grace_ms`,
  or the same changed-file list in both reports. Copilot's comments 4486725048 and 4486725131 were
  answered by Addendum 4 to `DEC-20261104-02`. **Counted:** no round. Rubric milestone 2's count is
  unchanged, and Claude Code's count under rubric milestone 10 stays at 0. Merged at
  `8095767f51c2ca3dc098f5bfc9ccf519a85a2369` under `DEC-20261104-01` B10 item 3. The tightening of the
  six tests is carried to the first Phase 3B act under Addendum 4 B3.

## Task 59 review verdict PASS (rubric milestones 2 and 10, no round, recorded after the merge)

- **Recorded:** 2026-11-07, under `DEC-20261107-01` B1, B2 and C1.
- **Plan milestone:** M26, Task 59. **Rubric milestones:** 2 and 10.
- **Head reviewed:** `1d5438202c88f6b76b3b0e3746ac36d9416e7ad2` on PR #228, built by
  `session:claude-code/m26-task59-r1` under `DEC-20261106-01` B5.
- **Reviewer:** `antigravity`, a fresh session in the Antigravity command line on the Founder's
  MacBook, with Gemini 4 Argon · high selected in the harness.
- **Verdict text SHA-256:** `5baf1774da6d769c0ea054f0c7227d89dd67e189d654050ecb3c1bea79dfe091`, 52,233
  bytes, 806 lines, saved at `/Users/michaeldaley/builds/review-pr228-r1.md`, posted on PR #228 as
  comment 6695108029 by `decivantiq`.
- **Result:** PASS, no substantive finding, one advisory finding: if the test-only harness skips
  closing a fixture session's ledger, all six tests still pass. Copilot's comments 4497468572,
  4497468630 and 4497468674 were answered by `DEC-20261106-02` B5. **Counted:** no round. Rubric
  milestone 2's count is unchanged, and Claude Code's count under rubric milestone 10 stays at 0.
  Approved under `DEC-20261106-02` B7, the final merge review, and merged at
  `a7dbc7def0cd67568b2765c894ff91894707801c`. The advisory finding and Copilot's three findings are
  carried to the first Phase 3B act under its B2 and B5.

## M26 review checkpoint closed and Phase 3A merged (rubric milestones 2 and 10, count unchanged)

- **Recorded:** 2026-11-07, under `DEC-20261107-01` B3, B4 and C1.
- **Plan milestone:** M26, Tasks 58 and 59. **Rubric milestones:** 2 and 10.
- **Closed at:** the merge of the pull request that files `DEC-20261107-01`, on the Task 58 and Task 59
  entries above.
- **Count:** rubric milestones 2 and 10 keep their counts.
- **Phase 3A merged:** at `a7dbc7def0cd67568b2765c894ff91894707801c`, the merge of PR #228, with
  `1d5438202c88f6b76b3b0e3746ac36d9416e7ad2` approved as the candidate SHA by `DEC-20261106-02` B7.
  This records a merge, not a certification: production `start` still returns
  `live_runtime_not_certified`, and removing the gate is a Phase 3B certification event under spec
  §4.2 and §6.9.
- **Carried to Phase 3B (act B3):** the items quoted in section 6 of the Task 59 evidence; the
  residual census detects a fixture ledger left open before its storage is removed (`DEC-20261106-02`
  B2); item 13's check covers the whole module set the shipped entry point loads for `start`; item
  15's importer check resolves each specifier; and item 15's test fails when a sweep reports an error
  (`DEC-20261106-02` B5).

## H1 first review verdict FAIL (rubric milestone 10, round 1, recorded after the merge)

- **Recorded:** 2026-11-12, under `DEC-20261112-01` B1, B2 and C1.
- **Plan milestone:** Phase 3B slice H1, plan §2D items 6 to 11. **Rubric milestone:** 10.
- **Head reviewed:** `8c7afeae7e3209be8033ad6315b4be313f907713` on PR #234 (`build/h1-r1`), built by
  `session:codex/h1-r1` from binding base `1678f1839c600cacd38fd426f755afae021861bf` under
  `DEC-20261108-03` and its Addenda 1 to 8.
- **Reviewer:** `antigravity`, a fresh Gemini session in Antigravity on the Founder's MacBook, with
  Gemini 4 Carbon selected by the Founder; the report records the model as not shown. Review prompt
  SHA-256 `47aa83bbb8427a340feaaafb6bab54cfba1cfacd78939e8f3c9b29164ae53653`.
- **Verdict text SHA-256:** `6a20836e8fd506720caaf17cffb86c32704fad3c4203a0e29e853c7d440fefed`, 79,667
  bytes, 916 lines, saved at `/Users/michaeldaley/builds/review-h1-r1-r2.md`, posted on PR #234 as
  comments 6800079155 and 6800079742 by `decivantiq`. It is the session's second report, written
  after the Founder's message asking for a change of format only (Addendum 9 A2 and B1).
- **Result:** FAIL, one substantive and two advisory findings. Finding 1: in the build log, the load
  reading given before log 225 of the sixth session is not the one that log holds, and the block
  quoting that log's command holds 147 lines where the report gives the command as 212. Findings 2
  and 3: a `createRequire` load of a file under `packages/pty-host/` by a module that
  `apps/madbridge/src/cli.ts` loads, and a lazy `import()` of `packages/broker/src/socket.ts` in
  `test/phase3a/runtime-harness.ts`, pass the checks of `DEC-20261108-03` B5 items 9 and 10.
  **Counted:** one round, H1's first, under rubric milestone 10 (Addendum 9 B2). H1's count stands at
  **1**. Phase 3A's counts are unchanged and do not carry into H1 (`DEC-20261108-01` B9 item 2).
- **Ruling:** Addendum 9 to `DEC-20261108-03`: one correction commit, of the build log alone, by a
  seventh builder session; Findings 2 and 3 carried to the act that records H1's merge.

## H1 second review verdict FAIL (rubric milestone 10, no round, recorded after the merge)

- **Recorded:** 2026-11-12, under `DEC-20261112-01` B1, B2 and C1.
- **Plan milestone:** Phase 3B slice H1, plan §2D items 6 to 11. **Rubric milestone:** 10.
- **Head reviewed:** `915dd0c4431e8f51458556c9f7ee64f6d8c303c6` on PR #234, the correction round 1
  commit, which changes only the build log, built by `session:codex/h1-r1` in its seventh session under
  Addendum 9 B4.
- **Reviewer:** `antigravity`, a fresh Gemini session in the Antigravity command-line interface on the
  Founder's MacBook, with Gemini 4 Carbon selected by the Founder; the report records the model as not
  shown. Review prompt SHA-256 `e971c6d96159cd7b1e6ff47efa265bfd2d02b9240b33754bf8fdacc50fd890c0`. An
  earlier session started for this review in Antigravity's remote environment stopped at its identity
  check and is set aside.
- **Verdict text SHA-256:** `844716e3022f284889534a662021ff8b8f932cbfe9145b110993e85245a3e1de`, 44,406
  bytes, 490 lines, saved at `/Users/michaeldaley/builds/review-h1-r2.md`, posted on PR #234 as
  comment 6808073618 by `decivantiq`.
- **Result:** FAIL, one substantive finding: the session record of the seventh session records
  `cli_version` 0.167.1, against Addendum 2 B1. Its item 8 finds Finding 1 of the first verdict
  corrected. **Counted:** no round: the finding requires no implementation or required-test change
  (design §7.3, Addendum 10 B4). H1's count stays at **1**. Not a disqualifier under design §7.6, and
  not a recurrence of the first verdict's Finding 1.
- **Ruling:** Addendum 10 to `DEC-20261108-03`: the sixth session from 2026-11-10T21:46:10Z and the
  whole seventh session ran under Codex 0.167.1 in a background app server of the governed
  configuration that updated itself; the Founder accepts that version as a material deviation, and
  the read-only sandbox of the sixth session's turn from 21:51:00Z as a change of the governed
  configuration that the Founder did not make (B2); no further commit (B3); the environment fix of B5
  before any further governed Codex session; and a third review, of item 6 alone (B7).

## H1 third review verdict PASS and H1 merged (rubric milestone 10, no round, count 1)

- **Recorded:** 2026-11-12, under `DEC-20261112-01` B1, B2, B4, B6 and C1.
- **Plan milestone:** Phase 3B slice H1, plan §2D items 6 to 11. **Rubric milestone:** 10.
- **Head reviewed:** `915dd0c4431e8f51458556c9f7ee64f6d8c303c6` on PR #234, as in the second review.
- **Reviewer:** `antigravity`, a fresh Gemini session in the Antigravity command-line interface on the
  Founder's MacBook, with Gemini 4 Carbon selected by the Founder; the report records the model as not
  shown. Review prompt SHA-256 `0cd7f0957899631dd0873decbff339c5d0ae526e0c2c15cc5f87f674b7726941`, on
  item 6 of the second review alone, under Addendum 10 B7.
- **Verdict text SHA-256:** `08cc87d596734223b6051c4b5a512e68d87f61481fedeb0c3037ed10fb59a7c7`, 46,619
  bytes, 535 lines, saved at `/Users/michaeldaley/builds/review-h1-r3.md`, posted on PR #234 as
  comment 6811012944 by `decivantiq`.
- **Result:** PASS, no finding. **Counted:** no round. H1's count under rubric milestone 10 closes at
  **1**. No verdict of H1 is a disqualifier.
- **Checks at the head:** Verify, code-review, tui-chaos on both hosts, attribution-shape,
  validate-code-review, CodeQL and every Analyze job succeeded, and Verify (macOS) succeeded on one
  re-run, job 130704966691, after its first attempt, job 130694824207, failed the test carried below.
  The Founder's run of `DEC-20261108-03` B12 passed: 1914 pass, 0 fail, across 140 files.
- **Merged:** PR #234 was marked ready at that head on 2026-11-12, after the PASS was posted, and
  Copilot's review 5867422948 there opened no thread. Under the Founder's merge authorization in
  comment 6811281202, SHA-256 `93b3f1bfc230973fb90e0b2c168a25f2422e471569a5b04047f74ed892f9209d`, it
  merged at `a7251235f94dcc4a3149b638a1acdac69236a26d`, with parents
  `aeca237eea1062c31b2c4a63f487349f2fc8f633` and `915dd0c4431e8f51458556c9f7ee64f6d8c303c6`, changing
  exactly the five paths of `DEC-20261108-03` B7. Every run on the merge commit succeeded.
- **Harness:** the first to fifth builder sessions ran under Codex 0.167.0, the sixth under 0.167.0
  and then 0.167.1, and the seventh under 0.167.1. Every turn of the six session records names the
  model `gpt-6.1-sol`; the effort is `xhigh` in records 1 to 5 and `ultra` in record 6.
- **Carried to a hardening act issued before M6 (`DEC-20261112-01` B6):** Finding 2 of the first
  verdict (`createRequire`); Finding 3 of the first verdict (lazy `import()`); and the cause of the one
  failure of `packages/broker/test/pty-host-supervisor.test.ts:631` on Verify (macOS).

## H2 review verdict PASS and H2 merged (rubric milestone 4, no round, count 0)

- **Recorded:** 2026-11-13, under `DEC-20261113-01` B1 to B3, B5, B9 and C1.
- **Plan milestone:** Phase 3B slice H2, the Linux capability record (plan §3 H2, `DEC-20261108-04`
  B5 and C1). **Rubric milestone:** 4.
- **Head reviewed:** `ea39a3a069191f848dc9f7937985f706a8e91146` on PR #238 (`build/3b-h2-r1`), built by
  `session:codex/3b-h2-r1` from binding base `a7251235f94dcc4a3149b638a1acdac69236a26d` under
  `DEC-20261108-04`, `DEC-20261112-03` and its Addenda 1 and 2.
- **Reviewer:** `antigravity`, a fresh Gemini session in the Antigravity command-line interface on the
  Founder's MacBook, with Gemini 4 Carbon selected by the Founder; the report records the model as not
  shown. Review prompt SHA-256 `67f5c25aff7177153285b4a95ad7bdc51f65a2f2c812ddadd7b6b6dbe257de54`.
- **Verdict text SHA-256:** `daf9a325a111b7553dac2fe8546199c673ae3d4d394133ce1cc14d38b6a1bee7`, 58,025
  bytes, 611 lines, saved at `/Users/michaeldaley/builds/review-h2-r1.md`, posted on PR #238 as
  comments 6853131015 and 6853131615 by `decivantiq`.
- **Result:** PASS, items 1 to 14, no SUBSTANTIVE and no ADVISORY finding, and four findings the
  reviewer classifies NOT COUNTING under Phase 3A plan §11.3. Findings 1 to 3: no test pins the check
  of a Linux host's keys with `Reflect.ownKeys`, the guard at line 423 of `capability-record.ts`, or
  the comparison of the whole binary hash in `latestFreshRecord`. Finding 4: twelve quoted blocks of
  the build log join lines from different parts of a log without marking the gap. The Founder rules
  all four NOT COUNTING (`DEC-20261113-01` B3). **Counted:** no round. The builder's halts and stops
  add no round. H2's count under rubric milestone 4 closes at **0**. No verdict of H2 is a
  disqualifier.
- **Checks at the head:** Verify, Verify (macOS), tui-chaos on both hosts, attribution-shape,
  validate-code-review, code-review, CodeQL and every Analyze job succeeded on their first attempt.
  The Founder's runs of `DEC-20261108-04` B9 passed on the MacBook and on the Ubuntu PC: 1945 pass,
  0 fail, across 142 files on each.
- **Merged:** PR #238 was marked ready at that head on 2026-11-13, after the PASS was posted.
  Copilot's review 5891232740 there opened one thread, comment 4563404681, which the Founder's note in
  comment 6859583757 closed with no change. Under the Founder's merge authorization in comment
  6859585534, SHA-256 `0ccb2ead5d1d2edf76e60ee69bb0431954cae73e9ac83585f91694ff36bd6094`, it merged at
  `0825a1e349ca5ea6427eea5f2de79dff234dc8f7`, with parents `9115b63d97cef972f6bdfb0da0c0ee5931d10bf0`
  and `ea39a3a069191f848dc9f7937985f706a8e91146`, changing exactly seven paths, all within
  `DEC-20261112-03` B3. Every run on the merge commit succeeded.
- **Harness:** one builder session under Codex 0.167.0, the governed build of `DEC-20261108-03`
  Addendum 11. Every turn of its one session record names the model `gpt-6.1-sol` and the effort
  `xhigh`; one turn ran with a read-only sandbox and no call, which Addendum 1 to `DEC-20261112-03`
  accepts.
- **Carried to a hardening act issued before M6 (`DEC-20261113-01` B9):** the cause of the one failure
  of `test/phase3a/adversarial/ledger-failure.test.ts:50` in the builder's log 187; tests for Findings
  1 to 3; and the check of the Linux host values in `capabilityRecordFilename` (Copilot's comment
  4563404681).

## madv-surface 0.1.1 review verdict PASS and release (no rubric milestone, no round)

- **Recorded:** 2026-11-15, under `DEC-20261115-01` B1 to B5 and C1.
- **What it reviews:** the madv-surface 0.1.1 follow-up build of `DEC-20261114-01`, in
  `MADVenturesLLC/madventures-surface`; not a Phase 3B slice. **Rubric milestone:** none
  (`DEC-20261114-01` B5).
- **Head reviewed:** `a249da6dbeab879b2d68b97975e8a9a42db07437` on pull request 2 of
  `MADVenturesLLC/madventures-surface` (`build/v0.1.1`), built by `session:codex/surface-0.1.1-r1` from
  `d259cb5f9797101868391a0e4e81fc3a40ad3ea4` under builder prompt SHA-256
  `084f7a3a7af6692a03fdb5d653ba8bdb3de4e27b7dd4ff25a045ce8899a7c77f` and one resume message, SHA-256
  `15da73708241a0c78f77ee13e7d68264e647c6958e3175fe17c51d9f2c8468f9`, after one halt on the width of a
  commit message line.
- **Reviewer:** `antigravity`, a fresh session in Antigravity on the Founder's MacBook, with a Gemini
  model the Founder selected; the report records the model as not shown. Review prompt SHA-256
  `f739865f8bf6e0d1db60f862bab0f929836ad1f39bb095948fcad620da4e331f`; the Founder's message 1, SHA-256
  `29fc9757f324c87afadf6f7f288e61b67bd7fba1d0ad285859bcaa8a1a7d324b`, replaced its load rule with that
  of `DEC-20261102-02` B4.
- **Verdict text SHA-256:** `fee768e75b957363ba2eb12465039f7599bb57ba912b7242c3fe0eef274f23ce`, 61,230
  bytes, 654 lines, saved at `/Users/michaeldaley/builds/review-surface-0.1.1-r1.md`, posted on pull
  request 2 of `MADVenturesLLC/madventures-surface` as comments 6888455782 and 6888455972 by
  `decivantiq`.
- **Result:** PASS, items 1 to 12, no finding. The report records three attempts that keep every test it
  ran passing: a cut before redaction at the cap plus 25 characters, a rule written to the ten listed
  Claude ids, and a fixed `localhost` in place of the recorded host. The Founder rules them, and the
  Claude ids the rule does not match, limits of the tests and not defects, carried to the act of any
  later build of madv-surface (`DEC-20261115-01` B4). One mutation run, log 033, started after a wait
  that ended without a reading below 2.0; it is recorded and does not change item 2 (`DEC-20261115-01`
  B3). **Counted:** no round, under no rubric milestone. The builder's halt adds no round.
- **Checks at the head:** the repository has no CI. Every gate of `DEC-20261114-01` B3 passed in the
  build: 126 pass, 0 fail, across 23 files. The Founder's runs of `DEC-20261114-01` B4 passed on the
  MacBook under Bun 1.4.2 and on the Ubuntu PC under the custodied Bun 1.4.1: 126 pass, 0 fail, across
  23 files on each, with the TLS test's assertion on a reused connection run on both.
- **Merged and tagged:** pull request 2 was marked ready at that head on 2026-11-15, after the PASS was
  posted. Under the Founder's merge authorization in comment 6888592205, SHA-256
  `72e149a30e1888eafbe8f007bbac3f5e65773eb492b988b058d607fa7d0548e4`, it merged at
  `91bfb38549bcab37740d2c4564c371ee390a63e7`, with parents `d259cb5f9797101868391a0e4e81fc3a40ad3ea4`
  and `a249da6dbeab879b2d68b97975e8a9a42db07437` and the head's tree, changing exactly the ten paths of
  `DEC-20261114-01` B1, and was tagged `v0.1.1`, the release commit. Copilot's review 5908857167 came
  after the merge, opened no thread and changes nothing (`DEC-20261115-01` B7).
- **Release builds (`DEC-20261114-01` B7):** MacBook, Bun 1.4.2, SHA-256
  `daf7ffe5922a3b538d69e6408d4c14c96978b17d16aca2cdeb57e7b6f1852024`, 62,292,978 bytes; Ubuntu PC, the
  custodied Bun 1.4.1, SHA-256 `8dcced0bbc3b6ff3e7372977cae2d48036fa8dabae03e6aa5485efc1bc766a63`,
  80,573,976 bytes. Evidence: `docs/verification/2026-11-15-madv-surface-0.1.1-release.md`.
- **Harness:** one builder session under Codex 0.167.0, the governed build of `DEC-20261108-03` Addendum
  11. Both turns of its one session record name the model `gpt-6.1-sol` and the effort `xhigh`.

## M0 review verdict PASS and M0 merged (rubric milestones 1 and 3, no round, count 0)

- **Recorded:** 2026-11-19, under `DEC-20261119-01` B1 to B9 and C1.
- **Plan milestone:** Phase 3B slice M0, madv-surface admission and the Claude Code version (plan §3 M0,
  `DEC-20261115-02`). **Rubric milestones:** 1 and 3 (`DEC-20261108-01` B9 item 2, as `DEC-20261115-02`
  B1 item 4 places it).
- **Head reviewed:** `6da70bc5892f6d2ab27475afdc348b32835b3f7e` on PR #245 (`build/3b-m0-r1`), built by
  `session:codex/3b-m0-r1` from binding base `0825a1e349ca5ea6427eea5f2de79dff234dc8f7` under
  `DEC-20261115-02` and its Addenda 1 to 7, the builder prompt with SHA-256
  `286664ccb06fc164d7c939dba2f3fa3498793bdb84e0ee9ea51f986855f88824` and four resume messages, the last
  with SHA-256 `cb86844f8850efce9da4f17f4623fb9eac8a897d9c4caf442bc198f96339dfac`. Phase 1 ends at
  `7f94c272a4fd7fc3b4ab1d18920b80ac95c677d3`. Before Phase 2 the session halted five times, each with a
  report (`DEC-20261119-01` A3).
- **Reviewer:** `antigravity`, a fresh session in Antigravity on the Founder's MacBook, with a Gemini
  model the report shows as Gemini 4 Hydrogen (XHigh). Review prompt SHA-256
  `07a6f5061bbf780d76dae08ad739841c1471ae4201ae50b052db4be59ae4bbd4`. The report records two errors in
  the prompt's wording; the reviewer applied the acts, and neither changes the verdict (`DEC-20261119-01`
  B5).
- **Verdict text SHA-256:** `a7dbbd08556349339acecf4e01d6870c2b2f0a6d05d2c3bccfcb9120d26ef169`, 58,789
  bytes, 578 lines, saved at `/Users/michaeldaley/builds/review-m0-r1.md`, posted on PR #245 as comments
  6989765680 and 6989766234 by `decivantiq`.
- **Result:** PASS, items 1 to 13, no SUBSTANTIVE finding, and three findings the reviewer classifies
  ADVISORY, each from an attempt that broke what an item checks while every test of that item still
  passed: shorter cleanup and grace intervals for madv-surface's probes (item 3); a variable outside
  `DEC-20261115-02` B6 added to `madv-surface-v1` (item 4); and the status file of capture 05 of the
  Ubuntu PC changed from exit 1 to exit 0 (item 6). The Founder rules all three limits of the tests, not
  defects (`DEC-20261119-01` B3). **Counted:** no round. The builder's halts and the stops of the
  Founder's record checks add no round. M0's count closes at **0**. No verdict of M0 is a
  disqualifier.
- **Checks at the head:** the runs of 2026-11-17 and of the first reopen on 2026-11-18 failed in the
  expiry guard of the CI action and count for nothing (`DEC-20261115-02` Addendum 8 and its authorization
  1). After the second reopen, on the test merge of the head into
  `be78eea1db2d2f103ba70627298a1be94fd9f758`, Verify and Verify (macOS) passed with 2027 pass, 0 fail,
  across 147 files, and tui-chaos on both hosts, attribution-shape, validate-code-review and code-review
  succeeded; CodeQL and every Analyze job had succeeded on the first run. The Founder's runs of
  `DEC-20261115-02` B12 passed on the MacBook under Bun 1.4.2 and on the Ubuntu PC under the custodied
  build: 2027 pass, 0 fail, across 147 files on each, log manifests SHA-256
  `e450855bb70c40d2bb64ac1c2b672ef66af5fcc10a694f4a5809dce856576a19` and
  `0222c9c07c40e2b7736d63e03a2c234869ef708479dc5966e90e2400438dc1a3`.
- **Merged:** PR #245 was marked ready at that head on 2026-11-18, after the PASS was posted. Copilot's
  review 5964503161 there opened one thread, comment 4620336234: the identity parser does not require a
  non-empty `response_id`. Item 4 d of the Founder's merge authorization answered it with no change. The
  Founder's merge command resolved the thread and re-ran the held code-review runs 44391417116 and
  44391418123, each of which succeeded. Under the merge authorization in comment 6994037612, SHA-256
  `80fbf22aaa17b5167307803166365b7028013d522f3a3fc0069c9abffdcc823a`, it merged at
  `453229b168ef60735973074aaadd100e435455df`, with parents `be78eea1db2d2f103ba70627298a1be94fd9f758`
  and `6da70bc5892f6d2ab27475afdc348b32835b3f7e`, changing exactly 53 paths, 41 added and 12 modified,
  all within `DEC-20261115-02` B7 item 3 and Addendum 1 B1. Every run on the merge commit succeeded.
- **Harness:** one builder session under Codex 0.167.0, the governed build of `DEC-20261108-03` Addendum
  11. Every turn of its one session record, nine in all, names the model `gpt-6.1-sol` and the effort
  `xhigh`.
- **Carried to the act that admits madv-surface under Addendum 7 B4 (`DEC-20261119-01` B3 and B4):**
  tests for the three ADVISORY findings, or a ruling that closes each; and whether the identity parser
  of madv-surface requires a non-empty `response_id` (Copilot's comment 4620336234).
- **M1 (`DEC-20261119-01` B8 and B9):** `DEC-20261119-01` is M1's act of record, and its A9 records
  the preflight lines at M0's merge. `DEC-20261108-04` B4 item 3 is not met: madv-surface is
  registered and not admitted, and no madv-surface record is stored or filed; the Claude Code records
  for `2.1.325` pass on both hosts. M1 to M6 do not start until the act of Addendum 7 B4 has admitted
  madv-surface and its records are filed, or a later act of the Founder changes that item. B4 item 2
  also stands.

## madv-surface 0.1.2 review verdict PASS and release (no rubric milestone, no round)

- **Recorded:** 2026-11-21, under `DEC-20261121-01` B1 to B9 and C1.
- **What it reviews:** the madv-surface 0.1.2 build of `DEC-20261119-03`, in
  `MADVenturesLLC/madventures-surface`; not a Phase 3B slice. **Rubric milestone:** none
  (`DEC-20261119-03` B5).
- **Head reviewed:** `341eb058f537c887aa599f5051e0437f57bcc6bf` on pull request 3 of
  `MADVenturesLLC/madventures-surface` (`build/v0.1.2`), built by `session:codex/surface-0.1.2-r1` from
  `91bfb38549bcab37740d2c4564c371ee390a63e7` under builder prompt SHA-256
  `d8dfe09baa4b51f189d519a0e2814413e6693c84a603f300ef39859c8b90ad0a`, five resume messages, the last
  with SHA-256 `ef566fa3b5a5d87df80702984e75a11908c2702eb2bba65db2c97016c16f6d99`, and Addenda 1 and 2
  of `DEC-20261119-03`, SHA-256 `82340832ae8b482000536a40549f9ba84cc13e9b4434798188590092faaaf962` and
  `32b83de9c7bc3a8a515b3fc4b22082ff8f042937a13e9ce404500d7027d07bbe`. The session halted four times
  and twice asked the Founder to quiet the MacBook (`DEC-20261121-01` A3).
- **Reviewer:** `antigravity`, a fresh session in Antigravity on the Founder's MacBook; the report
  records the model as not shown. Review prompt SHA-256
  `cae856afcfb294f2dcde2b257fe5105054a2f7e810349d369bdec3532ca54315`.
- **Verdict text SHA-256:** `0c24ddd8ff4f072b7e07430b5de31fba5b3b6f907b7d749d1da5b4c3c37c5f72`, 59,073
  bytes, 614 lines, saved at `/Users/michaeldaley/builds/review-surface-0.1.2-r1.md`, posted on pull
  request 3 of `MADVenturesLLC/madventures-surface` as comments 7056131487 and 7056131738 by
  `decivantiq`.
- **Result:** PASS, items 1 to 13, no SUBSTANTIVE and no ADVISORY finding, and two findings the reviewer
  classes NOT COUNTING: `README.md` lines 114 to 116 and 216 still state the 0.1.1 rule and omit
  `unexpected_tool_call`, and no test sends a later `no_tools` `true` after a first message without it.
  Both are carried to the act of any later build of madv-surface (`DEC-20261121-01` B5). Of the five
  attempts that keep every test passing, the Founder closes the cut at the cap plus 280 characters, the
  rule written to the tested prefixes and the unreachable second turn, and carries the two fixed host
  names with the IPv6 endpoint (`DEC-20261121-01` B6). The review prompt set a load wait where
  `DEC-20261115-01` B9 sets the rule of `DEC-20261102-02` B4; that drafting error does not change any
  item (`DEC-20261121-01` B4). **Counted:** no round, under no rubric milestone. The builder's halts add
  no round.
- **Checks at the head:** the repository has no CI. Every gate of `DEC-20261119-03` B3 passed in the
  build: 142 pass, 0 fail, across 25 files. The breaks the builder declined, 1, 2, 7 and 8, the Founder
  made before the push, each failing its target test and restored (comment 7054067610). The Founder's
  runs of `DEC-20261119-03` B4 passed on the MacBook under Bun 1.4.2 and on the Ubuntu PC under the
  custodied Bun 1.4.1: 142 pass, 0 fail, across 25 files on each, with the TLS test's assertion on a
  reused connection run on both.
- **Merged and tagged:** pull request 3 was marked ready at that head on 2026-11-21, after the PASS was
  posted. Copilot's review 6002455016 came before the merge, with one comment, 4650214135: an IPv6
  address keeps its brackets in `URL.hostname`, so `::1` in brackets is still sent as a TLS server
  name. A release build refuses test endpoints and every profile host is a DNS name, so it touches no
  release binary; it is carried with the IPv6 endpoint (`DEC-20261121-01` A9 and B7). Under the
  Founder's merge authorization in comment 7056702446, SHA-256
  `bf3b457187cfc11abfa8218ed83d4dc1d289f11f5aed06eaab7ef68a478e8546`, it merged at
  `05f2b35b813a322e60f4a5154cc5671e8319aada`, with parents `91bfb38549bcab37740d2c4564c371ee390a63e7`
  and `341eb058f537c887aa599f5051e0437f57bcc6bf` and the head's tree, changing exactly the sixteen
  paths of `DEC-20261119-03` B1 with its item 9, and was tagged `v0.1.2`, the release commit.
- **Release builds (`DEC-20261119-03` B7):** MacBook, Bun 1.4.2, SHA-256
  `c9a9d800386a7c418f90d3597701c903914b93d152e9a09bae6f640e993f6725`, 62,292,978 bytes; Ubuntu PC, the
  custodied Bun 1.4.1, SHA-256 `94537feb12c0d3918d25297ea34f6a55dc58e11ccfd7857856770b751bf263b7`,
  80,573,976 bytes. Evidence: `docs/verification/2026-11-21-madv-surface-0.1.2-release.md`.
- **Harness:** one builder session under Codex 0.167.0, the governed build of `DEC-20261108-03` Addendum
  11. All seven turns of its one session record name the model `gpt-6.2-astra` and the effort `xhigh`.
- **Carried:** to the act of any later build of madv-surface, the two findings, the IPv6 endpoint with
  Copilot's comment and the two fixed host names (`DEC-20261121-01` B5 to B7); to the act of
  `DEC-20261115-02` Addendum 7 B4, the NUL bytes at the start of the Ubuntu run's help log
  (`DEC-20261121-01` B3).

## madv-surface admission review verdict PASS and admission build merged (rubric milestones 1 and 3, no round, count 0)

- **Recorded:** 2026-11-23, under `DEC-20261123-01` B1 to B15 and C1.
- **Plan milestone:** the admission build of Phase 3B slice M0, which admits madv-surface on its 0.1.2
  release (`DEC-20261121-02`). **Rubric milestones:** 1 and 3 (`DEC-20261108-01` B9 item 2, as
  `DEC-20261121-02` B1 item 4 places it).
- **Head reviewed:** `68d78a60338d9ff27ffab7b275aa3395e2a1c9bd` on PR #252 (`build/3b-m0-admission-r1`),
  built by `session:codex/3b-m0-admission-r1` from `0678bd4412d5aaed963ae20f101959bd92f79811` under
  `DEC-20261121-02` and its Addenda 1 and 2, SHA-256
  `b6b9563ed1a2e154b4ef3b4d9ffe7666e6fd9870d82b87486f772d65f7f167aa` and
  `5dc0fddf411f8abce1e20df834ce21d0676b1fcd538fe12ad3d49a34ffa8be81`, the builder prompt with SHA-256
  `abf0766764f3587d9dd3de096749c2aa6249fc55cd455c3563e22c4744f300d2` and three resume messages, the last
  with SHA-256 `0e54e70e354dd478ad43f40e47136cab7d6b6a136c990759831fbbc909d2a1a4`. Phase 1 ends at
  `664c5678e516197fa1a14da3487e27821753ff48`. In Phase 1 the session halted twice, each with a report:
  when the Founder's installation of other tools replaced the runtime during the session, and when its
  full run failed three tests of `test/phase3a/harness-separation.test.ts`, whose line 24 pins the
  registry digest, which Addendum 2 then let change (`DEC-20261123-01` A3 and B1).
- **Reviewer:** `antigravity`, a fresh session in Antigravity on the Founder's MacBook, with a Gemini
  model the report shows as Gemini 4 Hydrogen (Medium). Review prompt SHA-256
  `b5ae6dffc2459bfa03c45a622eccb7fd325aa4c729cf7429ade27105b874e30c`. The Founder's check of Phase 3B
  plan section 2C failed on the first report, SHA-256
  `17287543e21c8e51e48bce7cd298548a6cc0c7998a8442606be35016dbcb9073`, which was not posted and is not a
  verdict. Founder message 1, SHA-256
  `086fa7a7cbdd4bfab99c38020e4ca647221d41504090e64efe3edcc6a319e5c3`, named the three points that failed
  without stating any value, and the corrected report passed the check (`DEC-20261123-01` A8 and B5).
- **Verdict text SHA-256:** `c58d5779ee3251e0c2efd745dfe47adccf94628f069d0efdd9cbe8b32075fee4`, 40,965
  bytes, 440 lines, saved at `/Users/michaeldaley/builds/review-m0-admission-r1.md`, posted on PR #252
  as comment 7089533924 by `decivantiq`.
- **Result:** PASS, items 1 to 13, no SUBSTANTIVE or NOT COUNTING finding, and three findings the
  reviewer classifies ADVISORY, each from an attempt that kept every test it ran passing: no test pins
  that `model_refused` and `domain_unresolved` come before the `response_id` check (item 3);
  `packages/supervisor/test/madv-allowlist.test.ts` holds the names of `madv-surface-v1` but not their
  `required` and `secret` attributes (item 4); and `recorded-0.1.2.test.ts` leaves to
  `fixture-integrity.test.ts` the bytes it does not assert (item 5). The Founder rules all three limits
  of the tests, not defects: M1 answers the first two with tests, and the third is closed with no change
  (`DEC-20261123-01` B12). The reviewer started its four Bun check scripts while its own foreground
  `bun test` ran, and ran its mutations and attempts through one script under one load reading; no
  result turned on either, and later Tier-2 review prompts ask for each gate run's start and end times
  and a load reading before each Bun test run (`DEC-20261123-01` A8 item 4 and B5). **Counted:** no
  round. The builder's halts, the first report and Founder message 1 add no round. The admission build's
  count closes at **0**.
- **Checks at the head:** on the test merge of the head into `main`,
  `74a6c57481737317eba75d5eb1b3b31be9e0c023`, Verify and Verify (macOS) passed with 2048 pass, 0 fail,
  across 151 files, and tui-chaos on both hosts, validate-code-review, code-review, CodeQL and every
  Analyze job succeeded. The first attribution-shape run, check run 137339434137, failed in its PR-body
  mode because the description did not end with a trailer block; after the Founder's command appended
  the builder's three trailers, check run 137340096594 succeeded. The Founder's runs of
  `DEC-20261121-02` B10 passed on the MacBook under Bun 1.4.2 and on the Ubuntu PC under the custodied
  Bun 1.4.1: 2048 pass, 0 fail, across 151 files on each, log manifests SHA-256
  `c79d39a2577c54f2d8e5653bfe41660eeb2175c693d494548ad766a39df59235` and
  `7ebd2f8688666deb059e6314cd9dae2055f76cd9af7ba26315c1dc8aec0d2514`.
- **Merged:** PR #252 was marked ready at that head on 2026-11-23, after the PASS was posted, and GitHub
  then requested reviews from the owners team and from Copilot. Copilot's review 6015855571, state
  COMMENTED, opened no thread; the owners team did not review. Under the Founder's merge authorization
  in comment 7090138257, SHA-256 `f32875a17fcaee142966da5dd870ed00de9e8c1f5c09b951a82c89625aa1b2ee`, it
  merged at `60faaf8e35cf7f85078bccad73d563262736117b`, with parents
  `0678bd4412d5aaed963ae20f101959bd92f79811` and `68d78a60338d9ff27ffab7b275aa3395e2a1c9bd`, changing
  exactly 44 paths, 37 added and 7 modified. Every run on the merge commit succeeded.
- **Records (`DEC-20261121-02` B8):** the Founder's commands made the build's ten live calls, five on
  each host, and stored one madv-surface capability record on each certification host, SHA-256
  `5c0fd4fc850366d2107555a73487c734f912fc333c1590e7ec39c6bc7a3f36ea` on the MacBook and
  `4482839a8aca025d9e2f545a309fea7ff57971684d5e18f1ebdde4eacf0148a3` on the Ubuntu PC, each passing
  identity, auth readiness and overall for the role `independent-reviewer` and expiring on 2026-12-22.
  Evidence: `docs/verification/phase-3b-m0-admission-investigation.md`.
- **Harness:** one builder session under Codex 0.167.0, the governed build of `DEC-20261108-03` Addendum
  11. All five turns of its one session record name the model `gpt-6.2-astra` and the effort `xhigh`.
- **M1 (`DEC-20261123-01` B8 to B15):** `DEC-20261108-04` B4 item 3 is met, and stays met. The items
  carried to `DEC-20261121-02` B13 are closed. `DEC-20261123-01` is M1's act: M1's binding base is the
  merge commit of the pull request that files it; its builder is `session:codex/3b-m1-r1` and its
  reviewer `antigravity`; and its verdicts count under rubric milestone 6, in a count that starts at
  zero.

## M1 review verdicts FAIL and PASS and M1 merged (rubric milestone 6, one round, count 1)

- **Recorded:** 2026-11-25, under `DEC-20261125-01` B1 to B14 and C1, and `DEC-20261123-01` Addendum 3
  B2.
- **Plan milestone:** Phase 3B slice M1, live composition, health barrier and live attesters, offline
  (`DEC-20261123-01` B13 to B26). **Rubric milestone:** 6 (`DEC-20261108-01` B9 item 2), in M1's own
  count (`DEC-20261123-01` B15 item 3).
- **Heads reviewed:** `4630152f763baca0259d84c0d5817d0cea501145`, then
  `2fb92148c361ab7434d1e62e87cdeb9e59842b3f`, on PR #254 (`build/3b-m1-r1`), built by
  `session:codex/3b-m1-r1` from binding base `75aec139d503cbe1d34d0c6f3ac5bd514339570e` under
  `DEC-20261123-01` and its Addenda 1 to 3, SHA-256
  `5cd930a3f2dbb8f3a85c63cfba5ed95f8088418ee132e89872d57e63fad75666`,
  `f524cb055c363c57dbcaf25dc037645989d453a942f3ce120c7083735e6cc52c` and
  `b7ff8171407289c4b4db9be9c76dfa049fdd8b0fe4f80076613f9aa6b48e43f7`, the builder prompt with SHA-256
  `683951e9534f1517f68b690ceec554a3908a8dd6cebd2bd97f8791e56e6e4733` and four resume messages, the last
  with SHA-256 `3a05d0983a06b908afcae236f0e57a0816d0a31c99b4f935319dab11e41961fa`. Before the first
  review the session halted three times: when its runtime check ran a barred Bun; when a break wrote
  values of its environment to log 124, which the Founder deleted under Addendum 1; and when the PTY
  host echoed the prompt before the stand-in read it, which Addendum 2 resolved by clearing the echo bit
  (`DEC-20261125-01` A3 and B1).
- **First reviewer:** `antigravity`, a fresh Gemini session in Antigravity on the Founder's MacBook; the
  report records the model as not shown. Review prompt SHA-256
  `9a5c4f50358fe8646af345327dfbc3a6576a4f27eb244dc551721c1c99f4254a`.
- **First verdict text SHA-256:** `882bb886a52bdfc6064af8fba96c7e986f6eaa4f778e266c076613bca2fecfae`,
  83,621 bytes, 854 lines, saved at `/Users/michaeldaley/builds/review-m1-r1.md`, posted on PR #254 as
  comments 7152608903 and 7152609315 by `decivantiq`.
- **First result:** FAIL, two SUBSTANTIVE and three ADVISORY findings. Findings 1 and 2: no test gave
  the attesters the `claude-code` cause `auth_failed`, or `madv-surface`'s causes from its events and
  exit codes, which `DEC-20261123-01` B17 item 4 and B21 item 3 require. Findings 3 to 5: log numbers
  the build log did not account for, a `skillOverrides` test that accepted `"on"`, and a cancellation
  test without SIGINT and SIGTERM. **Counted:** one round, M1's first, under rubric milestone 6, and not
  a disqualifier (`DEC-20261123-01` Addendum 3 B2 and B3).
- **Correction round 1:** in the same builder session, under Addendum 3 B4 and the fourth resume
  message: one commit, `d8818704410a72e277fc05a3a40535528b5da710`, adding 11 tests to four test files,
  each shown failing on its prescribed break, and one scenario to the helper
  `test/phase3b/scenarios.ts`; and one commit appending the round to the build log, the head. No
  production file changed.
- **Second reviewer:** `antigravity`, a fresh Gemini session in Antigravity on the Founder's MacBook,
  with a model the report shows as Gemini 4 Neon (High). Review prompt SHA-256
  `574991a7ee72772dee80f9b3b2293f19802b7f54b998a2107a04b9720f6bd173`, under Addendum 3 B8.
- **Second verdict text SHA-256:** `96c697b746951c30b042a55f43ab6a6456d6faf74f7421c0a31844103f213796`,
  54,417 bytes, 436 lines, saved at `/Users/michaeldaley/builds/review-m1-r2.md`, posted on PR #254 as
  comment 7170917360 by `decivantiq`.
- **Second result:** PASS, items 1 to 9, no SUBSTANTIVE finding. Finding 1, NOT COUNTING: the build
  log's quote of one log drops a trailing space on two lines without saying so. Findings 2 and 3,
  ADVISORY: no test that a `system`/`api_retry` error the registration does not name gives no
  `auth_failed`, and none of a `madv-surface` exit code other than 1, 5 and 9 or of an exit by signal;
  M2 answers both with tests (`DEC-20261125-01` B5). **Counted:** no round. M1's count under rubric
  milestone 6 closes at **1**. No verdict of M1 is a disqualifier.
- **Checks at the heads:** on the test merges of the first head and of the head into `main`,
  `23883050ef06775975fb7331131b1115aaa62a6f` and `92bb1e328f8e9aed779396783a8cc4584c1a8420`, Verify and
  Verify (macOS) passed with 2078 and then 2089 pass, 0 fail, across 160 files, and tui-chaos on both
  hosts, validate-code-review, code-review, attribution-shape, CodeQL and every Analyze job succeeded.
  The Founder's runs of `DEC-20261123-01` B24 passed at each head on the MacBook under Bun 1.4.2 and on
  the Ubuntu PC under the custodied Bun 1.4.1; at the head, 2089 pass, 0 fail, across 160 files on each,
  log manifests SHA-256 `f1c7438ac8abc89f4a2d053f281a7e991179500f82e7a5744b6ed143b10dd5d3` and
  `3baa609394e758ad5d01455c1bcfba846ba79e83c16fe8db0b97e98f0c3b0c12`.
- **Merged:** PR #254 was marked ready at the head on 2026-11-25, after the PASS was posted, and GitHub
  then requested Copilot's review. Copilot's review 6063305332 opened two threads, on how each surface's
  monitor treats the end of its child after activation. The Founder's note on that review, comment
  7174298371, SHA-256 `f4d5ab0c7f6ee6471297fae2f709845081dfa8fc45e56d9d4888153896b3dc18`, found each
  right in substance and neither a breach of a ruling, and carried both to `DEC-20261125-01`; the
  Founder's command resolved both threads. Under the Founder's merge authorization in comment
  7174648832, SHA-256 `652873058530601b8ad79c5f05576a5dbc9e3bdfa29911a5e6261e2e7ba6ef79`, it merged at
  `b091b668af7db6142c5afeff16a628080885f63b`, with parents `75aec139d503cbe1d34d0c6f3ac5bd514339570e`
  and `2fb92148c361ab7434d1e62e87cdeb9e59842b3f`, changing exactly 36 paths, 26 added and 10 modified.
  Every run on the merge commit succeeded.
- **Harness:** one builder session under Codex 0.167.0, the governed build of `DEC-20261108-03` Addendum
  11. All twelve turns of its one session record, the two resumed turns included, name the model
  `gpt-6.2-astra` and the effort `xhigh`.
- **The end of the child after activation (`DEC-20261125-01` A11, B8 and B9):** no production path ended
  a live session when its governed child exited or its PTY host died after activation, though Phase 3A
  design section 3.3 requires it. The Founder ruled that from the handover each monitor watches its
  child, that an exit to which the parser or reader gives no cause is `child_exited` and a fact stream
  that ends with no exit is `host_exited`, and that before activation these fail the build as
  `reattestation_failed` and after it interrupt the session with `child_failure` and `pty_host_failure`.
  M2 builds it, before M3 routes input to the PTY hosts and before M4's session controls
  (`DEC-20261125-01` B9).
- **M2 (`DEC-20261125-01` B10 to B14):** `DEC-20261108-04` B4 item 4 is confirmed for M2's base.
  `DEC-20261125-01` is M2's act: M2's binding base is the merge commit of the pull request that files
  it; its builder is `session:codex/3b-m2-r1` and its reviewer `antigravity`; and its verdicts count
  under rubric milestone 7, in a count that starts at zero.

## M2 review verdict PASS and M2 merged (rubric milestone 7, no round, count 0)

- **Recorded:** 2026-11-27, under `DEC-20261127-01` B1 to B12 and C1.
- **Plan milestone:** Phase 3B slice M2, snapshot projection and the end of the child after activation,
  offline (`DEC-20261125-01` B12 to B24). **Rubric milestone:** 7 (`DEC-20261108-01` B9 item 2), in M2's
  own count (`DEC-20261125-01` B14 item 3).
- **Head reviewed:** `6b3a38365854ed39a4bd291be1d48d5045cd109e` on PR #256 (`build/3b-m2-r1`), built by
  `session:codex/3b-m2-r1` from binding base `c383353885abb526a5471ef764be3cffc558a6ff` under
  `DEC-20261125-01`, the builder prompt with SHA-256
  `92540f1a8ff60f3a2bc68e9c4b9cdbcc121f967c2273791e61eddb8e7b8e4945` and one resume message, SHA-256
  `f9f431738c29b2fea9b485d779fb9f4540c70d4553e55e3ee999dd6425eda3d0`. The session halted once, at its
  precondition 3 and before any edit, on whether "null as null" in `DEC-20261125-01` B16 item 3 covers
  `repositoryFingerprint`, which the client declares never null; the resume message upheld the halt and
  ruled how B16 reads. Its first full run failed its type check at the eighth commit, and the ninth,
  `53c80aad02ac89131d7a0bcd8188ae1c66653902`, a self-fix under `DEC-20261023-01` B4, added one non-null
  assertion at line 68 of `test/phase3b/subscribe.test.ts` (`DEC-20261127-01` A3 and B1).
- **Reviewer:** `antigravity`, a fresh Gemini session in Antigravity on the Founder's MacBook; the
  report records the model as not shown, and the Founder chose Gemini 4 Hydrogen (High). Review prompt
  SHA-256 `9a0fecedf7f7ef3e20bdea8a6127d2f0341395f2e9bc7eb16aaf0472d1633c73`.
- **Verdict text SHA-256:** `d1907cb08ad6c26cb66b7d1a62b8efa18dc7a8e88354c04856b2530810a1a614`, 57,931
  bytes, 629 lines, saved at `/Users/michaeldaley/builds/review-m2-r1.md`, posted on PR #256 as comments
  7206983505 and 7206983775 by `decivantiq`.
- **Result:** PASS, items 1 to 15, no SUBSTANTIVE finding, and four findings the reviewer classifies
  ADVISORY, each from an attempt that broke what an item checks while every test of that item still
  passed: no test rejects an execution state outside its declared set (item 2); no test renders a null
  fencing token under the ownership kinds `transfer-requested` and `sender-released` (item 3); no test
  shows the pacing wait settling at once on unsubscribe (item 4); and no test shows a registration's
  exit-code rule applying after the handover beyond the code the parser also maps (item 5). The Founder
  rules all four limits of the tests, not defects of the code: M3 answers Findings 2 and 3 with tests,
  and Findings 1 and 4 are recorded and require nothing (`DEC-20261127-01` B4). **Counted:** no round.
  The halt, the resume message, the Founder's answer to the session about the load and Copilot's review
  add no round. M2's count under rubric milestone 7 closes at **0** (`DEC-20261127-01` B6).
- **Checks at the head:** on the test merge `ba5ad0b36f4df11a5be240f0b774e18d325a1109` of the head into
  `main` at `c383353885abb526a5471ef764be3cffc558a6ff`, Verify and Verify (macOS) passed with 2139 pass,
  0 fail, across 168 files, and tui-chaos on both hosts, validate-code-review, code-review,
  attribution-shape, CodeQL and every Analyze job succeeded. The Founder's runs of `DEC-20261125-01` B22
  passed at the head on the MacBook under Bun 1.4.2 and on the Ubuntu PC under the custodied Bun 1.4.1:
  2139 pass, 0 fail, across 168 files on each, log manifests SHA-256
  `dd7cb69b2dbed3552dfee610456b2839ca825f439e61d56e55d1470c7ebba7a6` and
  `b9019a862a730f4b29e7e4e909894b243e9e0701cc95aa30830e1ead99fd3e72`.
- **Merged:** PR #256 was marked ready at the head on 2026-11-27, after the PASS was posted, and GitHub
  then requested Copilot's review. Copilot's review 6082231961 opened one thread, on the writer and
  fencing token the status bar shows beside NOT CONNECTED when a read fails after a projection has been
  given. The Founder's note on that review, comment 7208418772, SHA-256
  `3d0e6f87a2b73527e4398c1df41fac9b4398216ff0d53a2e61dfb4b7aaf2a434`, found it right as to what the
  status bar shows and a breach of no ruling, and carried it to `DEC-20261127-01`; the Founder's command
  resolved the thread. Under the Founder's merge authorization in comment 7208755074, SHA-256
  `70746b3b7b323d7561aa1653a2e2b5a333a254d747f55886bb6e2049ae36aa8a`, it merged at
  `2026cfd96ff34b6ebc44161479f23f105febc102`, with parents `c383353885abb526a5471ef764be3cffc558a6ff`
  and `6b3a38365854ed39a4bd291be1d48d5045cd109e`, changing exactly 36 paths, 19 added and 17 modified.
  Every run on the merge commit succeeded.
- **Harness:** one builder session under Codex 0.167.0, the governed build of `DEC-20261108-03` Addendum
  11. All four turns of its one session record name the model `gpt-6.2-astra`; the first names the
  effort `xhigh` and the other three `ultra`, a change the Founder made after the first turn, which is
  recorded and is neither a stop nor a deviation (`DEC-20261127-01` B2).
- **The status bar of an ended stream (`DEC-20261127-01` A11, B7 and B16):** when the subscribe adapter
  gives its last projection again with `connected` false, the status bar showed the last writer and its
  token beside NOT CONNECTED, as if current. The Founder ruled that when a projection's `connected` is
  false no reader under `apps/madbridge/src/tui/` presents a writer, an ownership or a fencing token as
  current, and that it shows STREAM ENDED in their place; a null `connected` and a connected projection
  render as before. This amends the last paragraph of `DEC-20261125-01` B16 for that case. M3 builds it,
  before M6 gives the adapter a caller.
- **The tests of Findings 2 and 3 (`DEC-20261127-01` B4, and B18 items 13 and 14):** M3 adds a test that
  a null fencing token under `transfer-requested` and `sender-released` renders as absence in each
  reader that shows the token, and a test that unsubscribing settles the adapter's pacing wait at once.
- **M3 (`DEC-20261127-01` B8 to B12):** `DEC-20261108-04` B4 item 4 is confirmed for M3's base.
  `DEC-20261127-01` is M3's act: M3's binding base is the merge commit of the pull request that files
  it; its builder is `session:codex/3b-m3-r1` and its reviewer `antigravity`; and its verdicts count
  under rubric milestones 5 and 7, in a count that starts at zero.

## M3 review verdict PASS and M3 merged (rubric milestones 5 and 7, no round, count 0)

- **Recorded:** 2026-11-29, under `DEC-20261129-01` B1 to B10, B15 to B17 and C1.
- **Plan milestone:** Phase 3B slice M3, ordered output frames, input ownership and encoding, their
  production routing and the madv-surface pane, offline (`DEC-20261127-01` B10 to B23). **Rubric
  milestones:** 5 and 7 (`DEC-20261108-01` B9 item 2), in M3's own count (`DEC-20261127-01` B12 item 3).
- **Head reviewed:** `47c1ffb6b71292dc86284781964af190bfc795fc` on PR #258 (`build/3b-m3-r1`), fifteen
  commits built by `session:codex/3b-m3-r1` from binding base `a7ceccbe96950b63646edc1dc6cc8590c957bf28`
  under `DEC-20261127-01`, the builder prompt with SHA-256
  `ed699228da7e9924d7d175c89b0ca3d3accd1f1385b36e6cc41de9b0d8fbb1ca` and six resume messages, SHA-256
  `e7d8676a52790218b18997d9808f9c93731a2b2d2851762e73f58c3e7cc47d92`,
  `5774d3f07e3c3475d539f027cdaef9ce76154403cd76b5a47d40f3ae33b6c6eb`,
  `bddce6b1e9ea86017dbcace9cec2d76388468204cf60e78fd2b682332b3d29da`,
  `ba7d3036565ad4beaab34b551c6ce453a3913374d057fb8c209a0ca6ca8ecda3`,
  `b00d12c38d17bbed2d8c26c171637235f0014130344f00fc12b255b25d2a796e` and
  `6634ea039914c62817d82242c403168d3c5e4a472ec22ea68171c93d00cdf58f`.
- **Halts:** four, each upheld by the resume message that answered it (`DEC-20261129-01` A3 items 1 to 4
  and B1): at R3, when the first attempt at the break of a bridge installed on the clients of the
  execution principals stopped every live build at its adapters step before the target assertion; when
  the session declined to make that break, which fell to the Founder; when run 292, whose first load
  reading was 2.16, failed four new tests of the session's own uncommitted R4 code, which the third
  resume message ruled the builder's to correct at any load; and when its full run failed two tests of
  the binding base that compare the fixture TUI's screen with two golden files, whose stamp line and
  dock line the fourth resume message let the builder change. The fourth resume message replaced a
  signed earlier text, SHA-256 `999f8ad1eb43319136f6ee60411da911393aa3f553c304d62c677f3e410f4160`, that
  never reached the session.
- **Corrections:** two intermittent failures of the builder's committed work, each ruled by a resume
  message and corrected under `DEC-20261023-01` B4 (`DEC-20261129-01` A3 items 6 and 7 and B1): the
  stand-in handled SIGTERM only in its fixture mode, corrected by the twelfth commit,
  `e4dc4042a8b6f58c167ba5311eef6c41bb1225c9`, in `test/phase3b/unbridged-stand-in.ts` alone; and the R7
  helper sampled the outcome after a fixed wait while the injected fact could still be pending,
  corrected by the fourteenth commit, `5cd9c7277c3e73fe53da4d7a5618b325e7a562db`, in
  `test/phase3b/malformed-observation.ts` alone, after which fifty runs of the file and two bare suites
  passed.
- **The Founder's break of the declined item (`DEC-20261129-01` A5):** the live build's host bridges
  passed to `createInProcessBrokerClient` at the adapters step of `packages/supervisor/src/build.ts`,
  patch SHA-256 `b2c9f33449eb39d09deb55c01927cef1730b9a66240195e88e01767c386f392c`, made in a disposable
  clone at each of the three deliveries and caught each time at line 84 of
  `test/phase3b/dispatch.test.ts`. At the first delivery the restored file then failed once, the defect
  the twelfth commit corrected; at the second delivery and at the head it passed 4 of 4.
- **Reviewer:** `antigravity`, a fresh Gemini session in Antigravity on the Founder's MacBook; the
  report records the model as Gemini 4 Neon (XHigh), as the harness showed it. Review prompt SHA-256
  `5c42e499db2ca74b3687e1fcb43af51d8b67f26d31d43fc2603b57680e299813`.
- **Verdict text SHA-256:** `b7f27906ab3a69fc3cbb02fbbb26e786922f6cc729b59b8f6cca22cfbb8e809f`, 103,486
  bytes, 1,138 lines, saved at `/Users/michaeldaley/builds/review-m3-r1.md`, posted on PR #258 as
  comments 7251526069 and 7251526364 by `decivantiq`.
- **Result:** PASS, items 1 to 18, no SUBSTANTIVE finding, and nine findings the reviewer classifies
  ADVISORY, each from a mutation or an attempt that broke what an item checks while the tests it ran
  still passed: no test gives `App` both a client and `onPtyWrite` (Finding 1); no test fails when
  `apps/madbridge/src/cli.ts` imports a file M3 adds under `apps/madbridge/src/tui/live/` (2); the
  `madv-surface` sender's refusal after its monitor closes is tested only on a monitor that had already
  failed (3); no test shows that the parsers read output before the adapters pass it on (4); no test
  counts a line ended by a lone carriage return (5); no test submits a line or a resize with `connected`
  false and a retained token (6); no test sends two commands of one execution at once (7); the
  ended-stream test shows `connected` false only under the ownership kind `owned` (8); and the
  `madv-surface` reason `malformed_stream` is checked from the source of its catch site rather than at
  run time (9). The Founder rules all nine limits of the tests, not defects of the code: M4 answers
  Findings 1, 2 and 4 to 8 with tests, and Findings 3 and 9 are recorded and require nothing
  (`DEC-20261129-01` B4). **Counted:** no round. The halts, the resume messages, the two corrections,
  the Founder's answers on the load and Copilot's review add no round. M3's count under rubric
  milestones 5 and 7 closes at **0** (`DEC-20261129-01` B6).
- **Checks at the head:** in run 46218531429, Verify passed with 2159 pass, 0 fail, across 178 files,
  and Verify (macOS) passed both suites, the second with 2159 pass, 0 fail, across 178 files; tui-chaos
  on both hosts, both attribution-shape runs, validate-code-review, code-review, CodeQL and every
  Analyze job succeeded. At `42852df9bb10b0fe59e42c46c7432f8f7356d4cb`, Verify (macOS) had failed its
  second suite once, with 2158 pass and 1 fail, the failure the fourteenth commit corrected. The
  Founder's runs of `DEC-20261127-01` B21 passed at the head on the MacBook under Bun 1.4.2 and on the
  Ubuntu PC under the custodied Bun 1.4.1: 2159 pass, 0 fail, across 178 files on each, log manifests
  SHA-256 `e5370e5f9958c54e710734055f2f1dedf098732b8bdd389472c838a9e2df2663` and
  `319698d0ce9cfd21567a175aa8ef2fc27bd4bdf54550b31bf0dc47df83cd6f9b`. The Founder's runs at
  `42852df9bb10b0fe59e42c46c7432f8f7356d4cb` had also passed on both hosts, log manifests SHA-256
  `b69ccee1476d84026cdef42e84eeac811776f3e963d0e49b39c7a20afefc9af2` and
  `b574e0ca88e8d713af7c60681573d332c220cd6d1f21e1cc552c99930934e195`, and stand as recorded
  (`DEC-20261129-01` A7 item 1 and B3).
- **Merged:** PR #258 was marked ready at the head on 2026-11-29, after the PASS was posted, and
  Copilot's review was then requested. Copilot's review 6101673991 opened three threads: on the live
  client the TUI is not yet given, on a retained chunk it said goes stale, and on the fixture's
  execution id. The Founder's note on that review, comment 7257309335, SHA-256
  `ae8b619d912af4ace6619e3e7f911cd8dcf48183b6af7708bf7fa5a9cd9eb0bf`, stands as signed
  (`DEC-20261129-01` A2 item 9 and B5). As signed, it found the first right as to the code and as
  `DEC-20261127-01` requires until M6, the second not to reproduce, and the third right and a breach of
  no ruling, and it carried the point of the third to `DEC-20261129-01` (A1 and A12); the Founder's
  command resolved the three threads and re-ran the four held code-review runs to success. Under the
  Founder's merge authorization in comment 7257563398, SHA-256
  `cd749064be1456c2544a159194b1880c1761506adba39cab22c6edab01f8b44f`, it merged at
  `afa547eba09f7bef7186a4c1b50eb31051520504`, with parents `a7ceccbe96950b63646edc1dc6cc8590c957bf28`
  and `47c1ffb6b71292dc86284781964af190bfc795fc`, changing exactly 50 paths, 25 added and 25 modified.
  Every run on the merge commit succeeded.
- **Harness:** one builder session under Codex 0.167.0, the governed build of `DEC-20261108-03` Addendum
  11, in one session record across the Founder's two resumptions. All twelve turns of that record name
  the model `gpt-6.2-astra` and the effort `ultra` (`DEC-20261129-01` B2).
- **The fixture's execution id (`DEC-20261129-01` A12, B7 and B21 item 3):** M3 named the fixture
  snapshot's `madv-surface` execution `exec-madv-surface`, while every other event the fixture streams
  names `exec-antigravity`. The Founder ruled that the snapshot gives that execution the id
  `exec-antigravity`, as the base did, so that the snapshot and the events name the same execution, with
  `apps/madbridge/src/fixture/` unchanged. M4 builds it.
- **M4 and M5 joined (`DEC-20261129-01` B10):** M4 and M5 are one slice, M4, built on one branch, in one
  pull request, under one review, one merge authorization and one merge. Its verdicts count under rubric
  milestones 7 and 10, in one count that starts at zero. M6's binding base becomes a branch from the
  merge of M4, and the act that records M4's merge is M6's act of record.
- **M4 (`DEC-20261129-01` B8 and B15 to B17):** `DEC-20261108-04` B4 item 4 is confirmed for M4's base.
  `DEC-20261129-01` is M4's act: M4's binding base is the merge commit of the pull request that files
  it, and its builder is `session:codex/3b-m4-r1` and its reviewer `antigravity`.

## M4 review verdict PASS and M4 merged (rubric milestones 7 and 10, no round, count 0)

- **Recorded:** 2026-12-01, under `DEC-20261201-01` B1 to B10, B14 to B26 and C1.
- **Plan milestone:** Phase 3B slice M4, session controls, approval commands that fail closed and the
  negative controls, with tests of seven findings of M3's review and the fixture's execution id, offline
  (`DEC-20261129-01` B10 to B27). **Rubric milestones:** 7 and 10 (`DEC-20261108-01` B9 item 2, as
  `DEC-20261129-01` B10 amends it), in M4's own count (`DEC-20261129-01` B10 and B17 item 3).
- **Head reviewed:** `6ac5b5eb8633deb02230935b5190f2f7229b40d8` on PR #260 (`build/3b-m4-r1`), ten
  commits built by `session:codex/3b-m4-r1` from binding base `97b8b4c67a4170c942dc1c3db96379783f718773`
  under `DEC-20261129-01`, the builder prompt with SHA-256
  `2bd27a317100d9b73dbf874657ea0b40d33e2272880a63032e460f3ce41b175c` and two resume messages, SHA-256
  `94847e7ca805178e09f6d5b34487f105493098f9a30c401316938147e8ea0acb` and
  `f7f03c24aeed1bcdefff6a11fa98dabd45674ab132faeb7fd9ca0eba7e0b1e5f`.
- **Halts:** two, each upheld by the resume message that answered it (`DEC-20261201-01` A3 items 1 and 2
  and B1): after its baseline, 2159 pass and 0 fail across 178 files, and before its first commit, when
  the session declined breaks 6.9a and 6.11, which `DEC-20261129-01` B11 item 4 made a halt; and after
  R1, at `7ec47abee9d517d8ad8537650fbdf356561b850d`, because `DEC-20261129-01` B18 item 3 required a
  close to await its result until the governed processes are gone, which the broker at the binding base
  does not do and which the paths of `DEC-20261129-01` B23 cannot change.
- **Amendments, each for M4 alone (`DEC-20261201-01` B9):** the first resume message, item 2d, amended
  the second sentence of `DEC-20261129-01` B11 item 4, "Declining one is a halt, not a deviation", and
  the words "a break is declined" of its B27, so that a builder that would decline another break did not
  halt but recorded the break with its reason, the change, the test it targets and the line of its
  assertion, and went on, and the break fell to the Founder under `DEC-20261129-01` B12 item 2; a break
  that stayed inconclusive still halted. The second resume message, item 2a, amended the sentence of
  `DEC-20261129-01` B18 item 3 "A close awaits its result until the governed processes are gone." to
  read "A close, as a pause or a resume, shows the verb as sent until its request returns; the pane
  makes no claim about the governed processes.", and its item 2b had the evidence packet state the order
  of `session_closed` as a limitation.
- **The declined breaks and the Founder's breaks (`DEC-20261201-01` A3 item 3, A5 and B3):** the builder
  made and restored the 39 breaks its build log lists and declined fourteen: 6.9a and 6.11 at its first
  halt, and, under the first resume message, item 2d, without a halt, 6.5, 6.7d, 6.7e, 6.8, 6.12, 5b,
  6.1, 6.2, 7.1, 7.4, 7.6 and 7.7. Each fell to the Founder, whose delivery command made each at the
  head, before any push, in a disposable clone under Bun 1.4.2, from the patches of
  `transfer/m4/founder-breaks/`, transfer commit `76414822fd1889ffda6b55ceb91a53219f5d68fa`, each
  checked against its SHA-256. Thirteen were caught at their target lines; 7.6 timed out before its
  assertion and was made again within the file it touches as 7.6b, which caught the same test at line 63
  of `test/phase3b/m4-findings.test.tsx`; each restored file passed. Break record SHA-256
  `ab35af642a5ccff47eb09da1b6afd603f0546e61165e435a858e2c76f3d40d5f`.
- **Reviewer:** `antigravity`, a fresh Gemini session in Antigravity on the Founder's MacBook; the
  report records the model as Gemini 4 Hydrogen (Medium), as the harness showed it. Review prompt
  SHA-256 `7ae17c9f96620f9cd1b6adac6135ee6aa386219df23c88096a3f910a3b268e8f`.
- **Verdict text SHA-256:** `1902dae2fbe9c19a96885ad42cf76d7080fed3f7b0134784d6a4464d9de8bb90`, 25,801
  bytes, 213 lines, saved at `/Users/michaeldaley/builds/review-m4-r1.md`, posted on PR #260 in one part
  as comment 7294641914 by `decivantiq`.
- **Result:** PASS, items 1 to 18, no SUBSTANTIVE finding, and seven findings the reviewer classifies
  ADVISORY, each a change to the code at the head that the tests M4 adds do not catch, drawn from the
  four of its 29 deliberate mutations that no test caught and from its six attempts: a chosen control no
  longer confirmed by a line feed, which `apps/madbridge/src/tui/live/session-control.ts` accepts beside
  a carriage return (Finding 1); the control word removed from the governance pane of a projection that
  is not connected (2); the `reason` of a close emptied, where the tests assert the `reason` of a pause
  alone (3); the branch of the approval check for an approval that is pending, which Phase 3B does not
  reach, changed (4); the profile check of the `madv-surface` identity removed (5); the sixth condition
  of the approval guard removed (6); and a carriage return followed by a line feed counted as two line
  ends in the retention buffer (7). The Founder rules all seven limits of the tests M4 adds, not defects
  of the code: H3 answers Findings 2 and 3, which the merge authorization had carried to M6, with tests,
  and Findings 1 and 4 to 7 are recorded, and none of them is carried (`DEC-20261201-01` B4). The one
  disagreement of section 9 of the report concerns the wording of the review prompt, not M4, and changes
  nothing. **Counted:** no round. The two halts, the two resume messages, the builder's corrections of
  its own work, the Founder's first setup command for the review, the follow-ups of the delivery command
  and Copilot's review add no round. M4's count under rubric milestones 7 and 10 closes at **0**
  (`DEC-20261201-01` B6).
- **Checks at the head:** in run 46465469247, Verify passed with 2197 pass, 0 fail, across 190 files,
  and Verify (macOS) passed both suites, each with 2197 pass, 0 fail, across 190 files; tui-chaos on
  both hosts, attribution-shape, validate-code-review, code-review, CodeQL and every Analyze job
  succeeded. The builder's gates at the head gave the same count, with every one of the 2159 tests of
  the binding base passing under its original file and name and 38 tests in 12 files added. The
  Founder's runs of `DEC-20261129-01` B25 passed at the head from fresh clones on the MacBook under Bun
  1.4.2 and on the Ubuntu PC under the custodied Bun 1.4.1, the second over ssh from the MacBook by the
  second follow-up of the Founder's delivery command: 2197 pass, 0 fail, across 190 files on each, none
  skipped, log manifests SHA-256 `5553c386ba29b29585adc80aa25ba0cd4e44d8a37b939fd8070261c6e5558a97` and
  `fc611d2500ef4dd3ebb8413889110c223725b454d662fbb6814a5626b6e8a946`. The earlier attempts to reach the
  Ubuntu PC started nothing there and count for nothing (`DEC-20261201-01` A3, A6 to A8 and B3).
- **Merged:** PR #260 was opened as a draft by the Founder's delivery command and marked ready at the
  head on 2026-11-30, after the PASS was posted, and Copilot's review was then requested. Copilot's
  review 6122206665 opened one thread, rated low, on the approval excerpt at line 25 of
  `docs/verification/phase-3b-m4-evidence.md`, which does not match the output of the observer that
  produced it. The Founder's note on that review, comment 7295424447, SHA-256
  `ae45f7989a39e3beeb54f594c6637c624519ed0e15df81b2a192fcfec1408f06`, stands as signed
  (`DEC-20261201-01` A2 item 5 and B5). As signed, it found the comment right: the excerpt condenses
  into one field the three ledger heads the observer returns and does not say so, a defect of the packet
  that breaches no ruling and calls for no correction commit; and it carried its point to
  `DEC-20261201-01` (A1 and A12). The Founder's command resolved the thread and re-ran the two held
  code-review runs to success. Under the Founder's merge authorization in comment 7295673490, SHA-256
  `f0419c7c4bebb0d1a0a24ccb32cb952d32094b0663f8bef99300124dd72b32f6`, it merged at
  `cc5452c637f212931b3c369e738069fab73f13d5`, with parents `97b8b4c67a4170c942dc1c3db96379783f718773`
  and `6ac5b5eb8633deb02230935b5190f2f7229b40d8`, changing exactly 32 paths, 28 added and 4 modified.
  Every run on the merge commit succeeded.
- **Harness:** one builder session under Codex 0.167.0, the governed build of `DEC-20261108-03` Addendum
  11, in one session record across the Founder's two resumptions. All six turns of that record name the
  model `gpt-6.2-astra` and the effort `ultra`; the harness showed the model as OpenAI GPT-6 and showed
  neither its exact identifier nor the effort, which the builder reported as not shown
  (`DEC-20261201-01` B2).
- **What an excerpt states of its source (`DEC-20261201-01` B7):** the evidence packet of H3, and of
  every slice after it, states beside each excerpt every condensation or substitution it makes of its
  source, naming the source field and what replaced it. This answers item 2 of the Founder's note.
- **`DEC-20261129-01` A13 item 3 corrected (`DEC-20261201-01` A13 item 1 and B8):** as the second resume
  message, item 2a, ruled, the Founder struck its words "and a close returns only after the governed
  processes are gone". At the binding base and at M4's merge, the broker's `founderClose` records
  `session_closing` and the invalidation of the fencing token, awaits the live build's terminator, which
  closes each host's input and signals its process group without waiting for any process to exit, and
  then records `session_closed`. `DEC-20261129-01` B18 item 3 stands as that resume message amended it
  for M4.
- **The items M4 carries (`DEC-20261201-01` A13, B10 and B21 to B23):** the order of `session_closed`,
  which the second resume message made a limitation of M4 and carried to the act that commissions M6,
  and a legal `pty_terminate` through the in-process client, which returns success and does nothing and
  which `DEC-20261129-01` B19 item 4 carried to that act, stand at M4's merge and come to H3. In H3 the
  live build's terminator resolves only once every governed host, child PID and child process group the
  build launched is gone, within the outer bound of 5,000 ms, and otherwise rejects, so that a founder
  close, an interruption and `publishIncident` append `session_closed` only after the governed processes
  are gone and, when it rejects, end at durable `session_closing`, with `runtime-broker.ts` unchanged;
  the composition's close waits on each host no longer than that bound and always releases the adapters,
  the client and the ledger; and every client that `bindClient` makes refuses a legal `pty_terminate`
  with `invariant_failure` and the detail "pty termination unavailable", for which one assertion of an
  existing test, line 713 of `packages/broker/test/in-process-client.test.ts`, changes. Findings 2 and 3
  become tests H3 adds.
- **The three failures of process timing (`DEC-20261201-01` B25 and B26):**
  `packages/broker/test/pty-host-supervisor.test.ts:631`,
  `test/phase3a/adversarial/supervisor-death.test.ts:115` and
  `test/phase3a/adversarial/ledger-failure.test.ts:50` each failed once on macOS: in Verify (macOS) at
  H1's head, in Verify (macOS) at the head of pull request 237, and in H2's bare `bun test`, log 187.
  `DEC-20261112-01` B6, `DEC-20261112-03` Addendum 2 B6, `DEC-20261113-01` B9 and the Founder's merge
  authorization of pull request 237, item 2, carried them to the hardening act before M6. Since the last
  of them, the acts that record H2 to M4 record at least 36 full-suite runs of bare `bun test` on macOS,
  each with 0 fail. The Founder rules each a single occurrence with no defect shown, closed without a
  named cause; if any of them fails in a later slice, that failure is a halt of that slice.
- **H3 commissioned (`DEC-20261201-01` B14 to B24):** `DEC-20261201-01` is H3's act, for one offline
  Phase 3B slice before M6, and the hardening act that `DEC-20261112-01` B6, `DEC-20261112-03` Addendum
  2 B6 and `DEC-20261113-01` B9 require before M6 starts. H3's deliverable is the four items M4 carries,
  the rule of B7 binding its packet among them, and, under B24, `DEC-20261112-01` B6 items 1 and 2 and
  `DEC-20261113-01` B9 items 2 to 5: the walk of merge gate item 13 failing on a load through
  `createRequire`, the importer check of merge gate item 15 matching a lazy `import()`, three new tests
  of the capability record and its store, and `capabilityRecordFilename` reading each host value once
  and rejecting any that is not a non-empty string. `DEC-20261108-04` B4 item 4 is confirmed for H3's
  base (B19 item 1 and A11). H3's binding base is the merge commit of the pull request that files
  `DEC-20261201-01`; its branch is `build/3b-h3-r1`, its builder `session:codex/3b-h3-r1` and its
  reviewer `antigravity`; and its verdicts count under rubric milestones 4, 5, 7 and 10, in H3's own
  count, which starts at zero (B19 item 1 and B20).
- **M6 re-based (`DEC-20261201-01` B19 item 2):** M6's binding base becomes a branch from the merge of
  H3, not from the merge of M4, and the act that records H3's merge, not `DEC-20261201-01`, is M6's act
  of record under `DEC-20261108-04` B4 item 4.

## H3 review verdicts PASS and PASS and H3 merged (rubric milestones 4, 5, 7 and 10, no round, count 0)

- **Recorded:** 2026-12-10, under `DEC-20261210-01` B1 to B10, B14 to B36 and C1, and `DEC-20261201-01`
  Addendum 1 B1, B2 and B10.
- **Plan milestone:** Phase 3B slice H3, the hardening slice before M6: the order of `session_closed`
  after the governed processes are gone, a legal `pty_terminate` refused, Findings 2 and 3 of M4's
  review as tests, and `DEC-20261112-01` B6 items 1 and 2 and `DEC-20261113-01` B9 items 2 to 5, offline
  (`DEC-20261201-01` B14 to B33). **Rubric milestones:** 4, 5, 7 and 10 (`DEC-20261108-01` B9 item 2, as
  `DEC-20261201-01` B20 item 3 adds H3), in H3's own count.
- **Heads reviewed:** `65883f2f137efc7eff2ea47bc0cee27975216d80`, then
  `890785108109294fb51302f39e736abdea27eb21`, on PR #262 (`build/3b-h3-r1`), fifteen commits built by
  `session:codex/3b-h3-r1` in two builder sessions from binding base
  `af3099e187e8f87b9e751eade18f8641fd5ffd3c`, the merge of PR #261, under `DEC-20261201-01` and its
  Addendum 1, SHA-256 `66388d9a15aa76343266bd9bd37cfb8105935f6a8982ed20863f3c7500804d0f`; the builder
  prompt with SHA-256 `3b6589907775c8b8fb8d9b13281171450b77ed4db4d0e00a578e7885aa2fd43f` and one resume
  message, SHA-256 `285581fa4b594e79b3e8e54ed0b105d5bd62b63c46d7704038730d0422c29c2b`; and the
  second-session prompt, SHA-256 `1da054fef893e2974a4b16891231bf67c04cc19ba7bb44321126b24b92a2c59b`, and
  two resume messages of the second session, SHA-256
  `bfb421b7838de48e2725de28a360f2e891297b2f0bf2f15de688eabba7b2f5d1` and
  `857a89840a269b225a36fef2ff882f1b05f0439eb1f546ee1e963b12aa21266f`.
- **The first session and its halt (`DEC-20261210-01` A3, B1 and B9 item 3):** eleven commits, from
  `19c35fb4b0d98184f00aba3423e066f78e8b72a9` to `65883f2f137efc7eff2ea47bc0cee27975216d80`. Its baseline
  ended with 2197 pass and 0 fail across 190 files. It halted after its full run at
  `f257369bb25dac654892b9bcac8ce26e5f507ca2`, with 2217 pass and 2 fail across 198 files: two tests of
  `test/phase3b/dispatch.test.ts` failed in their cleanup, through `closeOfflineBuild` of
  `test/phase3b/offline.ts`, a helper `DEC-20261201-01` B28 kept. The first resume message upheld the
  halt and, in its item 2a, amended `DEC-20261201-01` B28 for H3 so that `test/phase3b/offline.ts`
  changes in `closeOfflineBuild` alone, at its decision whether to close the session. After that
  correction its full run and its bare `bun test` at the head each ended with 2219 pass and 0 fail
  across 198 files.
- **The reinstall and Addendum 1 (`DEC-20261210-01` A4 and B2):** on 2026-12-03 the Founder erased his
  MacBook and installed macOS again. The first session's folder, with its logs, transcripts and session
  record, the folders of his delivery, his breaks, his run of `DEC-20261201-01` B30 on the MacBook and
  his first review, and the governed build, its launcher, its configuration and the Bun runtime were
  lost; the branch, the pull request and the copies on the transfer branch survive. Addendum 1, signed
  2026-12-04, rules the reinstall an event of the Founder's environment that adds no round (B1); keeps
  the first session's record through its index of logs, SHA-256
  `72555b4450c07b7f99dad5024e86ae927d04a92a6e122dea0019470362d75d49`, and its `evidence/SHA256.txt`,
  `ff933a4b63bf64e02c179fcd105a3255bb6324b824705dcad3a8f174b88144d3`, and has the act that records H3's
  merge state the lost logs and transcripts as a limitation of H3's record, which `DEC-20261210-01` B2
  does (B2); had `h3-env-rebuild.sh`, SHA-256
  `1c1b743795df32863fc61b9fff2dbf3e35defb742fc864e1d6e49668ef363a07`, make the governed build, its
  configuration, the launcher and the Bun runtime again (B5); and continued H3 in a second session with
  the same Actor-Id (B6). It is filed unchanged with `DEC-20261210-01` (Addendum 1 B10).
- **The second session and its two halts (`DEC-20261210-01` A4, A5, B1 and B9 item 5):** four commits on
  `65883f2f137efc7eff2ea47bc0cee27975216d80`: commit A, `b6cf05934c09340159c6f84ccb426d0986b1c384`,
  items 2a, 2b and 2f of the second-session prompt; commit B,
  `20561e8031e7e5ca05debed7303783b30c6a03cd`, item 2c; commit C,
  `40e73d58b0f563404f121350e070e00c248015cc`, the evidence packet alone; and the closing commit
  `890785108109294fb51302f39e736abdea27eb21`, the build log alone. It halted twice, as caused by the
  Founder's prompt and by his environment, not by the builder's work, and a resume message upheld each
  halt: before its identity report, because the prompt had it read three texts before its first command
  and also make its identity report before its first command, and the first resume message of the second
  session accepted those reads; and when `command -v bunx` found `/opt/homebrew/bin/bunx`, and the
  second resume message recorded the link `/Users/michaeldaley/.bun/bin/bunx` to `bun` that the Founder
  made on 2026-12-07 in a terminal that is not an agent session. It recorded `Darwin arm64`, macOS
  27.2.1, build 26B131, and Node.js v26.14.0. Its baseline at the first head ended with 2219 pass and 0
  fail across 198 files, and its one full run, at commit C, and its bare `bun test` at the head each
  with 2226 pass and 0 fail across 198 files.
- **The rulings of the second-session prompt (`DEC-20261210-01` B7 and B9 item 4):** items 2a and 2b
  corrected the live terminator and item 2c `closeActive`; item 2d answered comment 4765109238 with no
  change; item 2e named their paths. Item 2c amended, for H3 and for the path of a close already in
  flight alone, `DEC-20261201-01` B21 item 4 and B27 item 3, so that on that path the bound's timer is
  cleared when the phase is closed, or runs out at the bound, which `DEC-20261210-01` B7 records as the
  Founder's note on Copilot's first review, item 3, requires; B9 item 4 records that it amended ruling 1
  and R2 of the builder prompt for that path too. Item 2f excepted from R1 of the builder prompt, for
  the test of item 2b alone, stand-in host handles reporting a launched child process group of 0 or 1 or
  a child PID of 0. Its items 3, 4 and 6 set in place of the builder prompt the checks and the baseline
  at `65883f2f137efc7eff2ea47bc0cee27975216d80`, logs numbered from 488, commits A, B and C as
  corrections with one full run at commit C, and the pull request's title and body and the final report
  written again.
- **The declined breaks and the Founder's breaks (`DEC-20261210-01` A3 item 3, A5 item 4, A7, B1 and
  B4):** the first session made and restored thirteen breaks, 1c to 1g, 2a, 2b, 3a, 3b and 4.6a to 4.6d,
  and declined seven under `DEC-20261201-01` B15, without a halt: 1a, 1b and 4.1 to 4.5. The second
  session made and restored breaks 5a to 5f, made 1c to 1g again at the corrected `composition.ts`, and
  restated 1a and 1b for the corrected `build.ts`. The seven fell to the Founder. Version 1 of his
  delivery command stopped at break 1a, attempt 1, `BREAK_UNCLEAR`, before any push; version 2, after he
  signed attempt 2 of 1a, made the seven at `65883f2f137efc7eff2ea47bc0cee27975216d80`, and version 3
  made them again at `890785108109294fb51302f39e736abdea27eb21`, with 1a and 1b as restated, each in a
  disposable clone under Bun 1.4.2 from the patches of `transfer/h3/founder-breaks/` and
  `transfer/h3/founder-breaks-2/`, each checked against its SHA-256. Each was caught at its target line:
  1a in `test/phase3b/h3-founder-close.test.ts`, 1b in the four tests of
  `packages/supervisor/test/h3-termination.test.ts` it targets, 4.1 and 4.2 in merge gate items 13 and
  15 of `test/phase3a/architecture-phase3a.test.ts`, 4.3 and 4.4 in
  `packages/protocol/test/h3-capability-record.test.ts` and 4.5 in
  `packages/storage/test/h3-capability-store.test.ts`; each restored file passed. Break records SHA-256
  `529a2db121c33ed10c3b7302649fad2ff600f65029167e948274c2dcd52c631e` and
  `316671f18284fbe0ba174350bf01e9490d9702e86adbdcaf0289d360af442d2f`.
- **Reviewer:** `antigravity`, a fresh Gemini session in Antigravity on the Founder's MacBook, for each
  verdict; each report records the harness as Antigravity and the model as Gemini 4 Hydrogen (Medium),
  as the harness showed them. Review prompts SHA-256
  `8c6fccbc0dd58a55097ac8ebb3189c7e9e3237dd760a911fb88c97f6517442c3` and
  `5886a0c372e766721f8ef58d7101defdbacabab841b25608e9cfcebcbd13e967`.
- **First verdict text SHA-256:** `608a8259c7a1c0b0fe31fd96f57e8e585c83d003a7ab3895f0eb831a5e58a4ca`,
  24,755 bytes, 162 lines, saved at `/Users/michaeldaley/builds/review-h3-r1.md`, at the first head,
  posted on PR #262 in one part as comment 7335707659 by `decivantiq`.
- **First result:** PASS, items 1 to 18, no SUBSTANTIVE finding, and three findings the reviewer
  classifies ADVISORY, each a change to the code at that head that the tests H3 adds do not catch: the
  kill of the group in the drain of the live terminator when the host was bypassed removed (Finding 1);
  the rethrow of a rejected `adapter.disconnect()` in `closeActive` removed (2); and extra text appended
  to the control word of `apps/madbridge/src/tui/panes/GovernancePane.tsx` line 56, which the assertion
  `toContain` of `apps/madbridge/test/h3-governance.test.tsx` allows (3). Its own run of bare `bun test`
  ended with 2213 pass and 6 fail, in two files of `apps/madv-agent` that H3 does not change, where a
  proxy of its session answered requests to `127.0.0.1` (`DEC-20261210-01` A11). **Counted:** no round.
- **Second verdict text SHA-256:** `774b8dd221d3c55a999ee0c95708ae1bbb0dc977c50314286a5b0f0dbdc27631`,
  28,717 bytes, 190 lines, saved at `/Users/michaeldaley/builds/review-h3-r2.md`, at the head, posted on
  PR #262 in one part as comment 7568636476 by `decivantiq`.
- **Second result:** PASS, items 1 to 22, no SUBSTANTIVE finding, and three findings it lists under the
  label ADVISORY: Finding 2 of the first report at the corrected code (Finding 1); the refusal of
  `pty_terminate` bypassed in the paused phase, `packages/broker/src/in-process-client.ts` lines 385 and
  386 (2); and the catch around the second call of `escalateWedgedHost`, after the outer bound, removed,
  `packages/supervisor/src/build.ts` lines 614 to 617 (3). Its own run of bare `bun test` ended with
  2220 pass and 6 fail, in the same two files and for the same cause. The Founder's check passed with
  two exceptions he accepted on 2026-12-09, which change neither the verdict nor what the report checks
  and which the note posted with it states: its section 7 gives for `logs/12-e3-e4-summary.log` only 57
  of the 64 characters of its SHA-256,
  `e81cd5e7b11f21e650397f7215e249665508f47700483098227f7932adef70a9`, with its characters 34 to 40
  missing; and its section 3 classifies its findings by the group labels above them, not on each finding
  (`DEC-20261210-01` A12 and B5). The first verdict does not cover the corrected head; the second does.
  The Founder rules the failures of each reviewer's own run of bare `bun test` failures of its
  environment, neither findings nor a gate of `DEC-20261201-01` B30 (`DEC-20261210-01` B5). **Counted:**
  no round.
- **The findings (`DEC-20261210-01` B6):** each ADVISORY, a limit of the tests H3 adds, not a defect of
  the code. Finding 1 of the first report and Finding 3 of the second, of the live terminator, and
  Finding 2 of the first report, which is Finding 1 of the second, of `closeActive`, are carried to M6
  as tests; Finding 2 of the second report is carried to M6 as a test, with no change of
  `packages/broker/src/in-process-client.ts`; and Finding 3 of the first report is recorded and carried
  nowhere.
- **Checks at the heads:** in run 46795410203 at the first head, Verify passed with 2219 pass, 0 fail,
  across 198 files, and Verify (macOS) passed both suites, each with the same count. In run 48059710976
  at the head, Verify passed with 2226 pass, 0 fail, across 198 files, and Verify (macOS) passed both
  suites, each with the same count; tui-chaos on both hosts, attribution-shape, CodeQL and every Analyze
  job succeeded, and fork-pr-notice was skipped. The first attempt of the code-review run 48059710716
  failed because the four threads of Copilot's first review were unresolved; its second attempt
  succeeded. The Founder's runs of `DEC-20261201-01` B30 passed at each head from fresh clones, in a
  terminal that is not an agent session, on the MacBook under Bun 1.4.2 and on the Ubuntu PC under the
  custodied Bun 1.4.1, the second over ssh from the MacBook, none skipped: 2219 pass, 0 fail, across 198
  files on each at the first head, and 2226 pass, 0 fail, across 198 files on each at the head
  (`DEC-20261210-01` A9, A10 and B4).
- **Merged:** PR #262 was opened as a draft by the Founder's delivery command on 2026-12-02 and marked
  ready at the first head that day, after the first PASS was posted. Copilot's review 6145199039 at that
  head opened four threads, on `apps/madbridge/src/tui/live/composition.ts` and
  `packages/supervisor/src/build.ts`. The Founder's note on it, comment 7498689011, SHA-256
  `0fc68b62b6558dbfe94248e590d1b267de74356b3c920ca551fde2ecf407e0c9`, answered three by the corrections
  of the second-session prompt and one with no change, and his command returned the pull request to
  draft on 2026-12-07. His delivery command, version 3, pushed the corrected head as a fast-forward.
  After the second PASS was posted, his command resolved the four threads with no reply, re-ran the
  code-review run and marked the pull request ready at the head on 2026-12-09; GitHub then requested
  Copilot's review under a setting of the Founder's account, not by his command and not by a rule of the
  repository, which he turned off that day (`DEC-20261210-01` B7). Copilot's review 6270917298 opened
  four threads: comment 4865059830, rated high, on `composition.ts` lines 54 to 56, and comments
  4865059887, rated high, 4865059923, rated high, and 4865059966, rated medium, on `build.ts`. The
  Founder's note on it, comment 7570995135, SHA-256
  `a3c3bd247ae421a86589b9da7b6a3888d5e27e2079a2aa606bfbe235bcb22035`, found comments 4865059830,
  4865059887 and 4865059966 right and carried each to `DEC-20261210-01`, and answered 4865059923 with no
  change; his command resolved the four threads with no reply and re-ran the five held code-review runs,
  each to success. Neither Copilot review is a countable verdict, and neither adds a round
  (`DEC-20261210-01` B7). Under the Founder's merge authorization in comment 7571662141, SHA-256
  `947ab5ef6148dc96b8f964c130ea9659ba0f069d8ee4d385ef5c8b95104d97e3`, it merged on 2026-12-10 at
  `998bf121e7b83aeca6ed9c84618ccc632760dc82`, with parents `af3099e187e8f87b9e751eade18f8641fd5ffd3c`
  and `890785108109294fb51302f39e736abdea27eb21`, changing exactly 32 paths, 24 added and 8 modified.
  Every run on the merge commit succeeded (`DEC-20261210-01` A8 and A13).
- **Harness (`DEC-20261210-01` B3):** two builder sessions under Codex 0.167.0, the governed build of
  `DEC-20261108-03` Addendum 11, the second as Addendum 1 B5 made it again, whose configuration sets
  neither a model nor an effort. All six turns of the first session's record name the model
  `gpt-6.2-astra` and the effort `xhigh`; all three turns of the second session's record name the model
  `gpt-6.2-sol` and record no effort. The harness showed the model as OpenAI GPT-6 in both sessions and
  showed neither its exact identifier nor the effort, which each builder reported as not shown. Under
  `DEC-20261112-02` B4 no act fixes a builder session's effort, and the effort the second record does
  not name is recorded and is neither a stop nor a deviation. The Founder rules that no act fixes a
  builder session's model either, and that the change of model between H3's two sessions is neither a
  stop nor a deviation.
- **H3's count (`DEC-20261210-01` B8):** H3's count under rubric milestones 4, 5, 7 and 10 closes at
  **0**: each of its two verdicts is PASS with no SUBSTANTIVE finding. The corrections of the
  second-session prompt answer Copilot's review, which is not a countable verdict, and add no round. The
  three halts, the resume messages, the second-session prompt, the reinstall and the rebuild, the
  corrections of the builders' own work, the stops of the Founder's commands and Copilot's two reviews
  add no round.
- **The rulings of H3's texts, recorded (`DEC-20261210-01` B9 and B10):** ruling 1 of the builder
  prompt: `DEC-20261201-01` B21 item 4 authorizes one bound, and no other timer, under
  `apps/madbridge/src/tui/`, despite `DEC-20261129-01` A13 item 6; `closeActive` waits with
  `scheduler.wait` of `node:timers/promises` under an `AbortSignal` it aborts as soon as `facts()`
  settles, or, on the path of a close already in flight, as soon as the phase is closed; and the build
  log and the evidence packet state that `composition.ts` holds this one timer. Ruling 2: for the test
  of `DEC-20261201-01` B27 item 4 alone, a stand-in of the module `packages/supervisor/src/index` made
  with `mock.module` of `bun:test` in a child process, which changes no production file and adds no
  test-only seam. These rulings, the amendment of the first resume message, item 2a, the rulings of the
  second-session prompt, items 2a to 2g, and the two resume messages of the second session with the link
  of the second, which under Addendum 1 B5 item 4 is part of the Bun runtime, are each made for H3
  alone, widen nothing H3 was commissioned to do and bind no later slice, except as B10 and B16 say.
  `DEC-20261201-01` B7 bound H3's evidence packet; each review checked its excerpts against their
  transcripts and passed the item; it binds M6's packet (B10).
- **The three comments M6 takes:** comments 4865059830, 4865059887 and 4865059966 of Copilot's second
  review, on `closeActive` waiting for every host's fact stream, a failed fact stream recorded as an
  error, and the close of the drain's iteration requested at the bound, become the first three changes
  of M6, and comment 4865059923 stands answered with no change (`DEC-20261210-01` B21 to B23 and B34).
- **`DEC-20261108-04` B4 item 4 confirmed (`DEC-20261210-01` A14 and B15):** for M6's base,
  `998bf121e7b83aeca6ed9c84618ccc632760dc82`, where `test/phase3a/runtime-harness.ts`,
  `packages/supervisor/src/preflight.ts` and `packages/supervisor/test/preflight.test.ts` are the git
  blobs `DEC-20261201-01` A11 records at M4's merge, which H3 did not change. Items 2 and 3 of that B4
  stay met under `DEC-20261119-02` B7 and `DEC-20261123-01` B8.
- **M6 commissioned (`DEC-20261210-01` B14 to B36):** `DEC-20261210-01` is M6's act of record under
  `DEC-20261108-04` B4 item 4 and C7, as `DEC-20261201-01` B19 item 2 makes it. M6, the certification
  candidate, is built on `build/3b-m6-r1` from binding base `998bf121e7b83aeca6ed9c84618ccc632760dc82`,
  the merge of H3, by `session:codex/3b-m6-r1`, with reviewer `antigravity`. Its deliverable is the
  three changes of B21 to B23, each with its tests and breaks; the four findings of B6, as tests (B24);
  and then the candidate commit of plan section 3 M6, which replaces the `start` placeholder with the
  certified composition and changes the tests that assert the Phase 3A gate, M4's test of
  `DEC-20261201-01` B33 among them (B25), in the order of commits of B26, which amends plan section 3
  M6. Under `DEC-20261108-04` C7 the pull request stays a draft and is not merged in M6, and M7 does not
  start on `DEC-20261210-01`. M6's builder session starts only after the pull request that files
  `DEC-20261210-01` merges (B15 item 1). Its verdicts count under rubric milestone 9, in M6's own count,
  which starts at zero (B20 item 3).

## M6 review verdict PASS (rubric milestone 9, no round, count 0)

- **Recorded:** 2026-12-14, under `DEC-20261214-01` B1 to B8 and C1.
- **Plan milestone:** Phase 3B slice M6, the certification candidate: the three changes of
  `DEC-20261210-01` B21 to B23, each with its tests and breaks; the four findings of its B6, as tests
  (B24); and the candidate commit of plan section 3 M6, which replaces the `start` placeholder with the
  certified composition (B25), offline (`DEC-20261210-01` B14 to B36, as `DEC-20261212-01` and
  `DEC-20261210-01` Addenda 2 to 5 amend or read them). **Rubric milestone:** 9 (`DEC-20261210-01` B20
  item 3), in M6's own count, which starts at zero.
- **Head reviewed:** `71576fb428c0d50fb0ca4b024adcc42c7f91331f` on PR #264 (`build/3b-m6-r1`), ten
  commits built by `session:codex/3b-m6-r1` from binding base
  `998bf121e7b83aeca6ed9c84618ccc632760dc82`, the merge of PR #262, in the order of `DEC-20261210-01`
  B26 as its Addenda 3 and 4 read it, the candidate commit `fb08c6fce2516fd2a96bf9f15b894fcda1d8bfe9`
  among them; 30 paths, 12 changed and 18 added (`DEC-20261214-01` A1).
- **The builder session (`DEC-20261214-01` A1 and B1):** governed Codex 0.167.0, in
  `/Users/michaeldaley/builds/m6-r1` from 2026-12-12T16:37:30Z, under the builder prompt with SHA-256
  `e83adc1506ee0ab713a87ac6f1fba63bf4004c675ce81f3c560200611ef3b9f3` and the Founder's setup command
  with SHA-256 `08c4bcfdf2709a2d03b39495ada590afa25c97d498170aef79e22347e634757f`, which
  `DEC-20261210-01` Addendum 2 B3 made after the first, SHA-256
  `e0470cbf6a58a6b500d92dbcd4fbc241bac004ff3b856419356ea0d8e5ac279b`, stopped and made nothing. Its
  final report, SHA-256 `e30b7e66b276048dc375913bfd628d4647258a1da776473ce0dc40d960053f45`, gives its
  gates at the head: `bun.lock` unchanged, `bunx tsc --noEmit` clean and bare `bun test` 2264 pass, 0
  fail, across 204 files. It declined no break, so none fell to the Founder. The build stands within
  `DEC-20261210-01` B14 to B33 as `DEC-20261212-01` and Addenda 2 to 5 amend or read them.
- **The four halts (`DEC-20261214-01` A1 and B1):** each with FOUNDER_DECISION_REQUIRED, each correct
  and upheld as the texts that answered it ruled, and each resumed in the same session on a resume
  message of the Founder. First, on the host facts the candidate's `start` reads, report SHA-256
  `3c98ae82d4b40dfe45086108152f8987542d0ddfe4b70b9b55d5199ff4bd3d59`: answered by `DEC-20261212-01`,
  SHA-256 `72e5bb1c3a2133b81eea4997864ddf422f9b3caba30cffc4d0a8fd563e5d5236`, its design patch, SHA-256
  `1a69ec4a1cb85cb952bdfaabb660c22225e3183a409ae663ec6686f90997b8a7`, and resume message 1, SHA-256
  `72ebf53afda8cd2577ab8c2d6f7769af5fe43a4e4825eb59247b75d58748ca1f`. Second, an unexplained failure of
  the runtime check's `readlink`, report SHA-256
  `b599371448d1342460c39df174502751fc978283f76a1de6a64e431c40929873`: answered by resume message 2,
  SHA-256 `3e47007e1d7cb6b91a60c2795412974596bbf479804da1808537fdbdd7753a60`. Third, the malformed-host
  test against `DEC-20261210-01` B22, report SHA-256
  `b04c4cc125622629b9ece3096ab8649d071e4b3bb58e1799f6d5345549e0f80e`: answered by `DEC-20261210-01`
  Addendum 3, SHA-256 `c03f650ab551c8146179d41d4cb13dc94716096b13aecf331ccc8f0a65ae5151`, and resume
  message 3, SHA-256 `854e3ead0953ac5b320cb37db54af774d99850566b63be0b222d74a0b92a23a0`. Fourth, the
  capability-record guard after `DEC-20261212-01` and a rollback failure of the candidate's full run,
  report SHA-256 `0137db10134e617ed6b90418f614e921c9c68614626b8d9496776e5e5f0c1b9d`: answered by
  `DEC-20261210-01` Addendum 4, SHA-256
  `ae43e5da5d5429f2f7cbae6997ec8891c03a4738c210c6c9f5e5d181d4a50f8e`, and resume message 4, SHA-256
  `3064be8061671ce5b816120848bb3ad8ba29c166317320bf430ca6984c616576`. None is a verdict and none adds a
  round.
- **The configuration, the model and the effort (`DEC-20261214-01` A2 and B2):** as `DEC-20261210-01`
  Addendum 5 records, the builder ran every turn with the Founder's governed configuration at SHA-256
  `7c3b7e2a863ec3b423de16251a00d7d41a81bdfa56e1bb56ef88e2ae86ec3a78`, which his `/model` choice at the
  session's start made by adding `model = "gpt-6.2-sol"` and `model_reasoning_effort = "high"`; each of
  its six turns names the model `gpt-6.2-sol` and the effort `high`. The harness showed the model as
  OpenAI GPT-6 and showed neither its exact identifier nor the effort. As Addendum 5 B1 rules, each
  turn's model and effort is recorded, and neither is a stop or a deviation.
- **The Founder's delivery and runs (`DEC-20261214-01` A3 and B3):** version 1 of his delivery command,
  SHA-256 `bca335885b2e487c40bd2787134285ce98b9380abb36fe12fe035e96704a646a`, run on 2026-12-13 at 23:03
  (-0500), stopped at its check of the configuration and pushed nothing (`DEC-20261210-01` Addendum 5
  A1). Version 2, SHA-256 `afde1501a1c96e266bcd23754ffc284d907339b165f69cc836c3d305ade30e6e`, ran from
  2026-12-14T13:25:41Z on his MacBook, with Hermes stopped. It passed its part 1: the ten commits, the
  paths, the diff, SHA-256 `fddc3fb4314bac8f102c9a0e2815a4fc9b9b65aa749f0d55c67979582d63146d`, and every
  deliverable at its SHA-256; the configuration at
  `7c3b7e2a863ec3b423de16251a00d7d41a81bdfa56e1bb56ef88e2ae86ec3a78`; and his check of the session
  record, `CHECK_OK` over the one record of the build folder, with 304 exec calls, and the count of code
  from a string, `B4_OK`, 0 inputs unparsed, 0 of the six names. No break fell to him; it pushed
  `build/3b-m6-r1` at the head for the first time and opened draft PR #264 as `decivantiq`; it ran
  `DEC-20261210-01` B31 from fresh clones at the head, on the MacBook, macOS 27.2.1 (26B131), under Bun
  1.4.2 and Node.js v26.14.0, and on the Ubuntu PC over ssh under Bun 1.4.1 and Node.js v22.22.1, each
  with the frozen install, `bun.lock` unchanged, `bunx tsc --noEmit` clean and bare `bun test` 2264
  pass, 0 fail, across 204 files, with no skip or todo, log manifests SHA-256
  `35f50e40a8b624d81ca5027387bd34057cd8072958ec5f09b9c547869652a623` and
  `56cae796532e7df5bba2905ecf897d6f5b3990a077f02229b650898a7913d65a`; and it copied its record, eight
  files, to `transfer/m6/founder-delivery/run-20261214T132541Z/`. The Ubuntu run counted 6 processes
  naming Hermes on that PC, which uses no `decivantiq` credential. Version 2 meets `DEC-20261210-01` B17
  items 1 to 5 at the head, and B31 is met on both certification hosts there; version 1's stop counts
  for nothing beyond Addendum 5 A1 to A3.
- **Checks at the head (`DEC-20261214-01` A3 and B3):** in run 49296877757, Verify, job 151678502661,
  passed with 2264 pass, 0 fail, across 204 files, and Verify (macOS), job 151678503291, passed both
  suites, each with 2264 pass, 0 fail, across 204 files; tui-chaos on both hosts, attribution-shape,
  validate-code-review, code-review, CodeQL and every Analyze job succeeded, and fork-pr-notice was
  skipped. The code-review quote is comment 7700621105 by `github-actions`, posted at 13:33:01 UTC on
  2026-12-14. The check of the GitHub app `cursor` also succeeded; under `DEC-20261112-01` B7 it is not
  a check, review or gate, and nothing here rests on it. PR #264 has no review and no review comment.
- **Reviewer:** `antigravity`, a fresh Gemini session in Antigravity on the Founder's MacBook, which
  reviewed `71576fb428c0d50fb0ca4b024adcc42c7f91331f`; its report records the harness as Antigravity and
  the model as Gemini 4 Hydrogen (Medium), the workspaces the harness showed and the declaration of the
  prompt, and no compaction. Review prompt SHA-256
  `61e5a6684ba5f7f6b595ca8d7cbf839097f4f9c6d0a8d49c7576af3bac351e42`; the Founder's setup command
  `m6-review-setup.sh`, SHA-256 `6cb47be646c48af93873e39d91b9f7231e646415ae1149f64ca5db58558b778b`,
  built `/Users/michaeldaley/builds/review-m6-r1` from that prompt (`DEC-20261214-01` A4).
- **The first report and its stop (`DEC-20261214-01` A4, A5 item 1 and B4):** SHA-256
  `6f8cac6aa1ee35de7060cd711303b1de9d4a2ea77d511a382f1a8636810fc39a`, 38,259 bytes, 407 lines, saved at
  `/Users/michaeldaley/builds/review-m6-r1.md`. Version 1 of the Founder's post command, `m6-post.sh`,
  SHA-256 `f04cf2a903dead36597eda57c95b4aff99b6197b047ee234b89edab94ca483a5`, checked it and stopped
  before any call to GitHub, posting nothing: the quoted block of mutation 6.4 in its section 5 was not
  in its source, `logs/029-item6-mutations.log`, as contiguous lines. His read-only check of that block
  found its code lines in the log but its `index` line and its hunk header not: the block names the
  objects `3e10996..579f8fc`, which are not in the repository, and the function
  `createInProcessBrokerClient` at line 382, where the log has `index 7b87ef8..88259a3` and `bindClient`
  at line 383. His read-only checks also found that its section 7 gives for `logs/012-check-item14.log`
  63 of the 64 hexadecimal characters of its SHA-256, that its section 7 is not headed by the title the
  prompt gives it, and that it quotes 13 of the 30 breaks, mutations and attempts it made, where the
  prompt asks that every one be quoted. On 2026-12-14 he had accepted the last three for that report
  before the stop; none of them was posted. The first report was not posted and is not a verdict, as the
  prompt's HOW TO QUOTE says.
- **Correction 1 (`DEC-20261214-01` A5 item 2 and B4):** by the Founder's correction 1, SHA-256
  `5a4c827faf774e3e160894fc30758b0ed0e29942b7570fb4ab3c5a3eb9c19376`, given to the same session, the
  reviewer was to change no result and run nothing but two `shasum` runs, copy the quote of mutation 6.4
  from its log, quote every other mutation, break and attempt from its log, give section 7 from a fresh
  `shasum` run under the prompt's title, and record the correction in a line of section 1 and a line of
  section 4. Correction 1 is not a review, changed no result and adds no round.
- **Verdict text SHA-256:** `60f07cf8ba13794b401f935f6517113616c4a019971347a0e4a4d6ac4cd058c1`, 51,239
  bytes, 730 lines, the corrected report, saved at `/Users/michaeldaley/builds/review-m6-r1.md` in place
  of the first, at the head, posted on PR #264 in one part as comment 7714518725 by `decivantiq` at
  2026-12-14T21:29:54Z. Version 2 of the Founder's post command, `m6-post-2.sh`, SHA-256
  `a40f2d00f3b8fef71035a76c80756087fbbe1ed6c62cd99e9522bee969c6c045`, checked it as its prompt requires,
  with the one exception below, posted it with his note naming that exception and the correction, and
  read it back unchanged (`DEC-20261214-01` A5 items 2 and 4). It has the same verdict, items and
  findings as the first; its section 5 quotes each of the 30 breaks, mutations and attempts, the block
  of mutation 6.4 now another; its section 7 has the prompt's title and its 40 lines unchanged. Besides
  what correction 1 asked, it adds the word "own" in item 15 of section 2 and shortens the line of
  attempt 5.A in section 5 to "passed `m6-iterator-close.test.ts` (Finding 3)", where the first report
  named both test files, as its finding 3 still does; its line of section 1, in the words correction 1
  gave it, names only section 5, section 7 and itself, though section 4 also changed as correction 1
  asked.
- **Result (`DEC-20261214-01` A4 and B4):** PASS, items 1 to 22 PASS, no SUBSTANTIVE finding, and six
  findings the reviewer classifies ADVISORY, each a change to the code at the head that no test catches:
  the aggregate rejection of `closeActive` dropped when two hosts' streams reject,
  `apps/madbridge/src/tui/live/composition.ts` line 77 (Finding 1); `closeStdin` moved after the kill of
  the group in `terminateLiveGovernedProcesses`, `packages/supervisor/src/build.ts` lines 606 to 607
  (2); the `.catch` on the requested close of the drain's iteration removed, `build.ts` line 621 (3);
  the error of the second escalation of a wedged host swallowed, `build.ts` lines 625 to 626 (4); a
  second environment variable, which the report calls `MADV_ALT_STORAGE`, as a fallback for the storage
  root in `start`, `apps/madbridge/src/commands/start.ts` line 84 (5); and a missing `SHELL` defaulted
  in `observeHostFacts`, `apps/madbridge/src/commands/host-facts.ts` line 46 (6). Its own run of bare
  `bun test` at the head ended with 2258 pass and 6 fail across 204 files, in
  `apps/madv-agent/test/model-client.test.ts` and `apps/madv-agent/test/cli.test.ts`, which M6 does not
  change, through the harness's proxy on loopback, as `DEC-20261210-01` A11 and A12 record for H3's
  reviews. The corrected report is M6's Tier-2 verdict under `DEC-20261210-01` B32: PASS at the head,
  comment 7714518725. It is not the exact-SHA verdict of plan section 3 M7. The Founder rules the six
  failures of the reviewer's own run failures of its environment, in files M6 does not change, which
  every other run at the head passed; they are neither findings nor a gate of `DEC-20261210-01` B31.
  **Counted:** no round.
- **The exception (`DEC-20261214-01` A5 item 3 and B4):** the corrected report's section 7 still gives
  for `logs/012-check-item14.log` the same 63 characters: that file's SHA-256,
  `bd15e71a71b19132f62ed11d3470efc6059000328ba1e2aa56f1b39a39ad833e`, with its twelfth character, `1`,
  missing; the other 39 values match the review folder. The Founder accepted this on 2026-12-14; it
  changes neither the verdict nor what the report checks.
- **The findings (`DEC-20261214-01` A8 and B5):** each ADVISORY, and none a defect of the code, which at
  the head is as `DEC-20261210-01` B21 to B25 and the rulings of the texts that answered the four halts
  require: Findings 1, 2, 3, 5 and 6 are limits of the tests M6 adds, and Finding 4, whose mutation
  behaves exactly as the code at the head does because after its bound
  `packages/supervisor/src/build.ts` throws the same rejection whatever its list of errors holds (lines
  624 to 629), is an equivalent mutation. They are not carried past Phase 3B: the act of the Founder
  that commissions the correction of the candidate takes each into it, Findings 1, 2, 3, 5 and 6 each as
  a test with its break and Finding 4 recorded as an equivalent mutation, with no change of code,
  together with the change of the Claude identity probe below. Until that act, nothing changes for them.
- **The Claude identity probe (`DEC-20261214-01` A7):** after the review, the drafting assistant found,
  and a fresh agent of the same kind checked, that at the head `packages/supervisor/src/attestation.ts`,
  which M6 does not change, ends the Claude identity probe, once its standard output holds the
  `system/init` event, by `SIGTERM` and, 500 milliseconds later, `SIGKILL` (lines 136 to 165), within a
  deadline of 5 seconds (line 47), and then requires exit code 0 and no signal, as `DEC-20261013-01` B3
  has it: once that event is read, the runner ends the probe through the cleanup path, within the bounds
  `PLAN-OPEN-2` sets, and a clean result is still required. `DEC-20261013-05` A2 records a live run of
  the same sequence, made by Task 45's host-facts script on Claude Code 2.1.296 on the Ubuntu PC: the
  probe did not end within 500 milliseconds of `SIGTERM` and was ended by `SIGKILL`, as the bounded
  runner of that B3 provides. Left to finish, Claude Code 2.1.325 answered and exited 0 with no signal
  in each of the eleven runs of M0's captures with stream-JSON input and output that reached a result,
  reporting durations of 3,577 to 5,135 milliseconds; one more such run, on the Ubuntu PC before a
  plugin there was disabled, had no result within 120 seconds and was timed out. As the Founder reads
  these, every live `start` at the head would stop at its Claude identity probe. This is not a finding
  of the review, and no test at the head runs Claude Code.
- **The Founder's choices (`DEC-20261214-01` A8):** on 2026-12-14, after a memo of the drafting
  assistant on the Claude identity probe, he chose that the probe no longer ends Claude Code early but
  waits for its own exit, within a longer deadline, still requiring a clean result, which departs from
  that cleanup path of `DEC-20261013-01` B3 and from the deadline of `PLAN-OPEN-2`; that the six
  findings go into the same correction of the candidate rather than being carried past Phase 3B, as
  above; and that the correction's builder run on the second governed build with the model
  `gpt-6.3-astra`. A later act of the Founder commissions that correction; `DEC-20261214-01` does not.
- **M6's count (`DEC-20261214-01` B6):** M6's count under rubric milestone 9, in its own count, is **0**
  correction rounds: its verdict is PASS with no SUBSTANTIVE finding. The four halts, the Founder's
  resume messages, `DEC-20261212-01`, `DEC-20261210-01` Addenda 2 to 5, the stops of the Founder's
  commands, the first report, correction 1, the exception above and what the Claude identity probe and
  the Founder's choices above record are not verdicts and add no round. How the correction of the
  candidate counts is for the act that commissions it.
- **The correction, then M7, each by its own act (`DEC-20261214-01` B7):** the Founder amends the
  sentence of `DEC-20261210-01` B32 "The act that records M6's verdict and commissions M7 follows; it
  names every live call before any is made": `DEC-20261214-01` records M6's verdict and does not
  commission M7. Before M7, a later act of the Founder commissions the correction of the candidate for
  the Claude identity probe and the six findings. M7 is made at the candidate's head that correction
  delivers, after that head's own Tier-2 verdict, and starts only on a later act of the Founder that
  commissions it and names every live call before any is made, as plan section 0A item 6 requires, with
  the rulings plan section 3 M7 cites. Until that act, no live call is made for M7, and under
  `DEC-20261108-04` C7 PR #264 stays a draft, is not marked ready and is not merged.
- **The governed builds (`DEC-20261214-01` B8):** `DEC-20261210-01` Addendum 5 B1 stands: no governed
  session starts or resumes on the first build until an act of the Founder rules on the two lines his
  `/model` choice added to its configuration. The Founder intends the correction's builder to run on the
  second build, installed and probed under `DEC-20261213-01` as its addenda amend it; that is for the
  act that commissions the correction. Under `DEC-20261213-01` B11, that act may name the second build
  only after that probe has passed and the texts of its B12 are signed, and only for a slice every
  session of which runs on that build. That act rules whether the correction is a slice of its own or a
  correction of M6, and how it counts; if a correction of M6, it amends for it, among others,
  `DEC-20261210-01` B20 item 1 and B29, `DEC-20261213-01` B11, B12, B14 and the seventh item of its Part
  D, `DEC-20261210-01` Addendum 5 B1 and, as to M6's count, `DEC-20261214-01` B6. `DEC-20261214-01`
  seats no builder and authorizes no install, sign-in, probe or session on either build.

## M6 correction commissioned (rubric milestone 9, no round, count 0)

- **Recorded:** 2026-12-15, under `DEC-20261215-01` B1 to B26 and C1.
- **Plan milestone:** Phase 3B slice M6, the certification candidate: the correction of its candidate,
  for the change of the Claude identity probe and the six findings of M6's review, offline
  (`DEC-20261215-01` B1 and B14 to B24, under `DEC-20261108-04` B4 item 4 and C7). **Rubric milestone:**
  9 (`DEC-20261108-01` B9 item 2; `DEC-20261210-01` B20 item 3), in M6's own count, which stands at
  zero.
- **Starting head:** `71576fb428c0d50fb0ca4b024adcc42c7f91331f` on PR #264 (`build/3b-m6-r1`), M6's ten
  commits built by `session:codex/3b-m6-r1` from binding base
  `998bf121e7b83aeca6ed9c84618ccc632760dc82`, the merge of PR #262, the candidate commit
  `fb08c6fce2516fd2a96bf9f15b894fcda1d8bfe9` among them, with M6's verdict, PASS, as comment 7714518725
  (`DEC-20261215-01` A1, A2 and B4 item 1). The correction adds commits on that head, makes no candidate
  commit and does not re-base the branch.
- **The correction commissioned, as work of M6 (`DEC-20261215-01` B1 and B2):** the Founder commissions
  the correction of M6's candidate under `DEC-20261108-04` B4 item 4 and C7, as `DEC-20261214-01` B7 and
  B8 leave it to an act of his: first the change of the Claude identity probe in
  `packages/supervisor/src/attestation.ts`, with its tests and breaks (B14 and B15), then the six
  findings of M6's review (B16), in commits after M6's ten in the order of B17, within the paths of B20,
  with the build log `docs/verification/phase-3b-m6-correction-build-log.md` as its evidence (B21). It
  is work of M6, the certification candidate, and not a slice of its own: plan section 2A and
  `DEC-20261108-01` B9 item 2 name the slices H1 to M7 and no other; plan section 3 M7 has any change to
  the candidate make a new head of it; a slice of its own based on M6's head would stop under
  `DEC-20261108-04` Part D item 2, since that head is not a merge at `main`; and H3's second session
  took the same course on PR #262. M6's binding base stays `998bf121e7b83aeca6ed9c84618ccc632760dc82`.
  The builder session starts only after this act is on `main` and the Founder's setup command has run
  (B4 item 2). Under `DEC-20261108-04` C7, PR #264 stays a draft and is not merged in the correction,
  and M7 does not start on this act.
- **On the second governed Codex build (`DEC-20261215-01` B5 and B7):** the probe of `DEC-20261213-01`
  B8 has passed and the texts of its B12 are signed, so under its B11 the act names the second build for
  the correction. It amends that B11 for M6: M6's builder session ran on the first build and stays as
  recorded, and every session of the correction runs on the second build and none on the first (B5 item
  1); it amends the opening words of `DEC-20261213-01` B12 and the seventh item of its Part D for the
  correction, and its B14 so that the filing of the act files it with its Addenda 1 and 2 (B5 items 2 to
  4). The builder is governed Codex 0.177.4 on the Founder's MacBook, the second governed build of
  `DEC-20261213-01` B1, with its configuration, SHA-256
  `2066eed52bc2d2269050633e2768117fb2f2b98515fd18badb65e6f07139d1cc`, and its launcher
  `/Users/michaeldaley/builds/codex-governed-2`, SHA-256
  `409e6f9021cc05cf123157eb569ad4257d38dd945b665b12968f6ccd9a4cd75b`, started only by its form
  `-s workspace-write -a on-request`, Actor-Id `session:codex/3b-m6-c1`, in
  `/Users/michaeldaley/builds/m6-c1`, with the git identity `daley40-lab`, no MCP server and no GitHub
  call, under the builder prompt of A6 item 3. It makes no live call and runs no production `start`; the
  only live calls the act authorizes are the messages and turns of that builder session through the
  second build (B5 item 5).
- **Its harness, calls and model (`DEC-20261215-01` B7 items 1 to 5):** the configuration fixes the
  model `gpt-6.3-astra`; a turn or event whose record names another model, or records a reroute, a
  fallback model or a switch of model, halts the correction; no act fixes the reasoning effort, and a
  record that holds none is neither a stop nor a deviation. The harness is exactly that of
  `DEC-20261213-01` Addendum 2 B1: in the namespace `functions`, `wait`, `request_user_input_async`,
  `send_message_to_user_async` and `exec`; inside `exec`, `apply_patch`, `exec_command`,
  `list_mcp_resource_templates`, `list_mcp_resources`, `read_mcp_resource`, `view_image`, `write_stdin`
  and `clock__curr_time`; in the namespace `clock`, `sleep`; in the namespace `collaboration`,
  `followup_task`, `interrupt_agent`, `list_agents`, `send_message`, `spawn_agent` and `wait_agent`; and
  the deferred namespaces `mcp__codex_tui` and `message_user`. The builder calls only `exec`, with
  `exec_command`, `write_stdin`, `apply_patch` and `clock__curr_time` inside it, `wait`, `sleep`, and
  `request_user_input_async` where a halt needs the Founder's answer; a call of `request_user_input`,
  `send_message_to_user_async`, `message_user` or a tool of `collaboration` or `mcp__codex_tui` halts
  the correction. It reads neither governed configuration folder, uses no skill, and reports its
  harness, its model and every other identifier and skill the harness shows, and the output of
  `codex --version`, before its first command.
- **Counting (`DEC-20261215-01` B3):** the correction adds no round: it carries the Founder's choices of
  A7, new Founder rulings made after M6's implementation, which Phase 3A design section 7.3 does not
  count, and findings that M6's verdict classified ADVISORY, each breaching no requirement. M6's count
  under rubric milestone 9 stands at **0**. The correction's Tier-2 verdict of B23 counts under rubric
  milestone 9, in M6's own count; a FAIL, or a verdict with a SUBSTANTIVE finding, is round 1 of that
  count, under Phase 3A design sections 7.3 and 7.6, read per builder under `DEC-20261108-02` B1, the
  builder of M6 and of its correction being Codex in governed Codex CLI sessions on the Founder's
  MacBook. As to M6's count, the act amends `DEC-20261214-01` B6 so that its sentence "How the
  correction of B5 and B7 counts is for the act that commissions it" is read as B3. M6's verdict stays
  the verdict of `71576fb428c0d50fb0ca4b024adcc42c7f91331f`.
- **The probe of the second build, passed (`DEC-20261215-01` A5):** under `DEC-20261213-01`, SHA-256
  `b3d16b636e4fa051dc6319cbd92628f64f6f9b746c35acf5f41f40cd3bc0c5df`, its Addendum 1, SHA-256
  `d1cf9e44b2f18f61369d1344245e19eecb8bf515bae815077f04a61aa0e5bfca`, and its Addendum 2, SHA-256
  `ee47d33c89192e61e7fffd00a38752873b0074966dcb1f75d767e3788d36d48a`. On 2026-12-14 version 2 of the
  Founder's install command made the second build, he signed it in with ChatGPT, and he made the probe
  of `DEC-20261213-01` B8, whose record is
  `rollout-2026-12-14T16-05-38-01a27660-185d-78e2-a735-5294bb799589.jsonl`, SHA-256
  `47206d80e6dd2eb4246ab659a67087f23a31a78096d9e4e1ba8097616839a138`. On 2026-12-15, from 00:05:56Z,
  while no governed session on either build ran, version 3 of his probe check, `probe-check-2-v3.sh`,
  SHA-256 `5638cfb80dbde884f3d015c1e45bf853418a13b65110970ed2e64ecc4c954396`, from transfer commit
  `672d8aaf15e828e1b0f3488d0adf083bb35ad857`, ran once over that record and ended `PROBE_CHECK_OK`, with
  its record folder `/Users/michaeldaley/builds/governed-probe-0.177.4-20261215T000556Z`, whose
  `MANIFEST.sha256` has SHA-256 `cf015844aeaf3e731cb281bd1eebd44c23a106882ea9f168e5d908061a803530`; its
  line naming the probe record gave `47206d80e6dd2eb4246ab659a67087f23a31a78096d9e4e1ba8097616839a138`.
  His comparison of B8 step 9 was "Report equal to the harness of Addendum 2 B1; no MCP server.". The
  model cache in `/Users/michaeldaley/.codex-governed-2` had SHA-256
  `9794e0151e6e45a1fe2bf56db6cfcae29732db3b604723d46dabcdaf3d53326f` when version 2 of his probe check
  ran and `d690623c3e80e6b55151ab327e9803038b661a431923a724686d812557a0917d` when version 3 ran, at the
  same size, which he reads as Codex rewriting its cache when the probe session quit, a reading not
  checked against Codex's source; the second governed configuration stayed at
  `2066eed52bc2d2269050633e2768117fb2f2b98515fd18badb65e6f07139d1cc`. The probe has passed as Addendum 2
  B5 defines it, and the change of the model cache is among the probe session's own writes and is not a
  stop, a finding or a deviation (B5 item 6).
- **The texts of `DEC-20261213-01` B12 (`DEC-20261215-01` A6):** signed by the Founder, each as a text,
  before the act, and held on the transfer branch: under its item 1, his record check for the session
  records of a slice on the second build, `record-check-2-slice.mjs`, SHA-256
  `b7d8fbf98c6e6347017b89bff99d3ed60e937462435095f56237883e571d2574`, with its self-test; under its item
  2, the correction's setup command, `m6-c1-setup.sh`, SHA-256
  `e5aee71be5835636cb23bcd6b36121b76e9be7f851a3889998c73f9be8df6ea8`; under its item 3, the correction's
  builder prompt, `builder-prompt-m6-c1-codex-macbook.md`, SHA-256
  `b2f4bb4b224689f3a693ea490a7cdd6c08e30ccc4fda022ffe8ddb48393a86a7`, whose first section, FIRST, is the
  section that item requires; and under its item 4, version 3 of his M6 delivery command,
  `m6-deliver-3.sh`, SHA-256 `1e275bc5a02731e19a6f97da05b8e84d37923bee46de131a1097e7eaf5fd0f25`, which
  B11 names. None names the SHA-256 of the act, which names theirs; the setup command and version 3 of
  the delivery command each check the act at `main` against its copy on the transfer branch.
- **`DEC-20261013-01` B3 and `DEC-20261115-02` B3 item 5 amended (`DEC-20261215-01` B14 and B15):** as
  the Founder chose on 2026-12-15 (A7), Claude Code's identity probe is no longer woken at its first
  `system/init` event and ended through the cleanup path: it waits for the process's own exit and the
  reaping of both streams within an execution deadline of 30,000 milliseconds, measured as `PLAN-OPEN-2`
  measures the auth-readiness probe's, with the same cleanup budget, output limits, cancellation and
  reaping rules; a clean result is still required, an exit by the process itself with code 0 and no
  signal; a probe that has not exited by its deadline is ended through the cleanup path and fails; and
  the first `system/init` event stays the identity evidence. The first sentence of `DEC-20261013-01` B3
  and its last sentence but one are amended so; the words of `DEC-20261115-02` B3 item 5 "Claude Code's
  probes keep 5 seconds" are read as "Claude Code's auth-readiness probe keeps 5 seconds, and its
  identity probe has 30 seconds under `DEC-20261215-01` B15"; and `DEC-20261014-02` B2 is read with that
  deadline for the identity probe. Claude Code's auth-readiness probe keeps 5,000 milliseconds, and
  `PLAN-OPEN-2` is not amended. These take effect in code at the correction's head alone and reach
  `main` only through the merge of M7.
- **The six findings given to the correction (`DEC-20261215-01` B16):** none is answered by a change of
  the code it concerns: `packages/supervisor/src/build.ts`,
  `apps/madbridge/src/tui/live/composition.ts`, `apps/madbridge/src/commands/start.ts` and
  `apps/madbridge/src/commands/host-facts.ts` do not change. Findings 1, 2, 3, 5 and 6 each become a new
  test whose break is the attempt the finding names: Finding 1, attempt 2.A, that `closeActive` rejects
  with an `AggregateError` of both failures when two hosts' fact streams reject; Finding 2, attempt 3.A,
  that `terminateLiveGovernedProcesses` closes a host's standard input before it kills the group;
  Finding 3, attempt 5.A, that the terminator rejects with exactly "live host containment incomplete"
  and that no unhandled rejection reaches the process when the requested close of a host's iterator
  rejects; Finding 5, attempt 8.A, a read of the source of `start.ts` with the TypeScript compiler API
  that fails unless `MADV_STORAGE_DIR` is the one member of the environment it reads by name; and
  Finding 6, attempt 9.A, that `observeHostFacts` fails closed on a missing or empty `SHELL`, and
  `start` on a missing one. Finding 4, attempt 6.A, is recorded in the build log as an equivalent
  mutation of the code at the head, with the tests shown passing under it, and no test is added for it;
  if any test fails under it, the builder halts. With these, `DEC-20261214-01` B5's taking of the six
  findings into the correction ends.
- **The verdict of the correction (`DEC-20261215-01` C1 and B23):** it is not entered here; the act that
  records it enters it. The Tier-2 reviewer is a fresh Gemini session in Antigravity, reviewer id
  `antigravity`, that took no part in M6's review, at the exact head the Founder's delivery command
  pushes. PR #264 stays a draft and is not merged in the correction, and M7 starts only on the act of
  `DEC-20261214-01` B7, which names every live call before any is made.

## M6 correction verdict PASS (rubric milestone 9, no round, count 0)

- **Recorded:** 2026-12-16, under `DEC-20261216-01` B1 to B7 and C1.
- **Plan milestone:** Phase 3B slice M6, the certification candidate: the correction of its candidate,
  for the change of the Claude identity probe and the six findings of M6's review, offline
  (`DEC-20261215-01` B1 and B14 to B24, as its Addendum 1 amends and reads them). **Rubric milestone:**
  9 (`DEC-20261108-01` B9 item 2; `DEC-20261210-01` B20 item 3), in M6's own count, which stands at zero
  after M6's verdict.
- **Head reviewed:** `cefbef52bdc17b7b10d2292dbf88ae91d7a8922d` on PR #264 (`build/3b-m6-r1`), four
  commits on M6's head `71576fb428c0d50fb0ca4b024adcc42c7f91331f`, built by `session:codex/3b-m6-c1`:
  `427dc509b48679d90eb2062d1aaaedf2e6336359`, `d57b543058e29d98a19bec1715e9f0746c29bf34`,
  `94ff1145f930a4935bda58277c167b487ca45670` and `cefbef52bdc17b7b10d2292dbf88ae91d7a8922d`, with the
  build log `docs/verification/phase-3b-m6-correction-build-log.md` at the head at SHA-256
  `d95b96cb5d3952f9de058908a2dd13f88037206a4ae2014c0ef0bc70768ea3dc` (`DEC-20261216-01` A1).
- **The builder session (`DEC-20261216-01` A1 and B1):** the new builder session of `DEC-20261215-01`
  Addendum 1 B6, governed Codex 0.177.4 on the second governed build, through its launcher
  `/Users/michaeldaley/builds/codex-governed-2`, with its configuration at
  `2066eed52bc2d2269050633e2768117fb2f2b98515fd18badb65e6f07139d1cc`, Actor-Id `session:codex/3b-m6-c1`,
  in `/Users/michaeldaley/builds/m6-c1`, under the builder prompt with SHA-256
  `b2f4bb4b224689f3a693ea490a7cdd6c08e30ccc4fda022ffe8ddb48393a86a7`. Its record,
  `rollout-2026-12-15T10-27-49-01a27a51-290f-7a83-a06d-e249bf1fa0a9.jsonl`, started at
  2026-12-15T15:27:49.027Z and holds 298 calls; each of its six turns names the model `gpt-6.3-astra`
  and records no effort, and none records a reroute, a fallback model or a switch of model. Its final
  report, SHA-256 `fa85c38e0d64306c4d6c99dfe6c42acd56cb3201ba11aadfa4e50ca2a7eae7f3`, gives the head;
  `pr-title.txt`, SHA-256 `0dee2309d95c108fb34256470f8d3796030ae4498e27c70d64b292aa932d2bff`,
  `pr-body.md`, SHA-256 `c04080466973371a6c94fc3bfde91ada0f15bdb51db874dd5a326ae09434aa16`, and
  `declined-breaks.txt`, SHA-256 `fcf33dfbe13c2354bf0e1b063f9fb422747a46cee00b7420bceff2b81457b345`,
  which reads "none". Its baseline at the starting head was bare `bun test` 2264 pass, 0 fail, across
  204 files; at the head, with `bun.lock` unchanged and `bunx tsc --noEmit` clean, 2274 pass, 0 fail,
  across 206 files. Before the commit of its change it corrected under `DEC-20261215-01` B10 the fake
  clock of one test of `packages/supervisor/test/m6-identity.test.ts`, changing no assertion or
  deadline; the test then passed in 50 trials. Its logs are 001 to 222, less 092 and 097. The build
  stands within `DEC-20261215-01` B1 and B14 to B24 as its Addendum 1 amends and reads them; the model
  rule of its B7 item 1 is met, and that no turn records an effort is recorded under `DEC-20261213-01`
  Addendum 2 B3 and is neither a stop nor a deviation. The correction of the fake clock is the builder's
  under B10.
- **The four halts and the Founder's rulings (`DEC-20261216-01` A2 and B1):** each raised by
  `request_user_input_async`, as `DEC-20261215-01` B24 requires, with no change to the repository, and
  each resumed in the same open session on a ruling the Founder typed into it on 2026-12-15. Halt 1,
  report SHA-256 `37f9f7485f4420c81c9b1fe221135eb2fc7bfbd4aabcc2611321d557208e251a`: the harness showed
  a model catalog naming other models; ruled not a turn or event of the session under item 2 of the
  builder prompt's FIRST, its naming of other models recorded and neither a stop nor a deviation. Halt
  2, report SHA-256 `43609afc1f4cfcc80e4e313342dcdfccd46e44a9ce359fa25f116de6d7ceb132`: the Halt 1
  ruling as typed named one of the six names of `DEC-20261213-01` Addendum 2 B4; ruled that the build
  log records it verbatim but for that one name, written as "the six names of Addendum 2 B4". Halt 3,
  report SHA-256 `5f4dd802b2d1ec4a2b87f53f987bae9821e8d7c315f8c3a01c270418405b720c`: the timing of the
  `--version` output under `DEC-20261215-01` B7 item 5; ruled that the item, read as FIRST carries it
  out, means the identity report before any command and then `--version`, the commands HOW YOU HALT
  required, which ran before it, being consistent with it. Halt 4, report SHA-256
  `3506e901f61d10760b8075f0e34f5e95e1e7c967a9bd4ba4be36ae13f13809f6`: the builder prompt's own checks
  for a resume, which ran before `--version`; ruled that the Halt 3 ruling covers every command the
  prompt prescribes for a halt and a resume, for that halt and every later one. As the Founder states,
  the session's six user messages are the builder prompt, a first reply to Halt 1 that held only the
  Founder's signature and no ruling, which is a message `DEC-20261215-01` B5 item 5 authorizes and
  nothing more, and the four rulings. The build log records each ruling verbatim, the first with the
  substitution of the second, at SHA-256
  `427cc5a5c579de9fa49750a72357ddcc2e66c395c4ef85d427bc6ebcb7b36913`,
  `b5bb61b6100d8283367c66d44684e21bbffac93ec2e13c99377c47d85835e295`,
  `5bc7c459f913f07551954bc29747ad636494a2b0f79ff20395a393ef4f2899c2` and
  `1eedea1e3339f50b7bfe1d22c4daa19faa107c632e06804ced1bc4100b6ef39d`. Each ruling stands as the Founder
  made it, and `DEC-20261216-01` does not rule on them again. None is a verdict and none adds a round.
- **The refused start and Addendum 1 (`DEC-20261216-01` A3 and B2):** one start of the correction's
  builder session was refused, as `DEC-20261215-01` Addendum 1, SHA-256
  `2039ca7f11259d0f983809848ed2eb969bcbab815033d0c8f005a33a484387a7`, records in its A2 and A3: its
  record `rollout-2026-12-15T00-18-01-01a27822-e1c8-7f21-80a7-4c2ee1b2948a.jsonl`, SHA-256
  `2a1ea906587c6bf3a1fe54c2a2ae6de6e652c66813190ca24237437c92178408`, holds no call. The start, its
  record and Addendum 1 stand as Addendum 1 B1 and B2 ruled them; as its B2 item 4 says,
  `DEC-20261216-01` records them and does not rule on them again. Addendum 1 B2 item 2's advance
  acceptance of one more such record was not used: his delivery's record check found two records whose
  starting folder is `/Users/michaeldaley/builds/m6-c1`, that one and the builder's. No other record of
  that folder holds no call, so nothing is left to `DEC-20261216-01` under `DEC-20261215-01` B5 item 7.
- **The checks before the new session (`DEC-20261216-01` A4 and B1):** on 2026-12-15, in one terminal on
  his MacBook, before the new session, the Founder ran, as he states, in this order, his check of the
  refused record, `failrec-v4.sh`, SHA-256
  `4fe274327eaec7d176a85f90c356f2afd11002c361e3c61cf12295cd32a7fb42`, which ended `FAILREC_COMPATIBLE`
  after its self-test of 366 cases; his check of the folder, `m6-c1-failcheck.sh`, SHA-256
  `982d6b6de1a1e127d0fcd476c86145bbc3b7ccaf1d72b8c5d88989644f7061c2`, which ended
  `FAILCHECK_AS_EXPECTED`, with the folder as the setup left it, one record naming it, the refused
  record, the model cache at `51b4e562587448a4716137f5aa7c073c3176f721b81c8969144ab1bd986da44c` and its
  section (g) giving `FAILREC_INCOMPATIBLE` under version 3; and the second launcher's `login status`,
  which printed "Logged in using ChatGPT", so that he made no second sign-in. Addendum 1 has
  `login status` first and the check of the folder before that of the record. Addendum 1 B4 to B6 were
  met before the new session started: the order of the three checks meets its B4 and B5, since all three
  ran read-only before the session started and each gave the result they require. Before it started, as
  he states, he copied the builder prompt again by a command that checked its SHA-256, as Addendum 1 B6
  item 1 requires.
- **The Founder's delivery and runs (`DEC-20261216-01` A5 and B3):** version 4 of his delivery command,
  `m6-deliver-4.sh`, SHA-256 `991ba4432ac10806f1b4cff64b0f26bb35dda3171763df2f26506be6f57066b3`, with
  version 4 of his record check, `record-check-2-slice.mjs`, SHA-256
  `b2366a292b34ac789895e41b673ef7f42005d0c5dab08306b600f8b11964c8d3`, both from transfer commit
  `334994ef089e2299865ecc70ee52a205f36ab353`, ran on his MacBook on 2026-12-15, run stamp
  `20261215T192446Z`, after he quit the builder session, and ended, as he states, "M6 CORRECTION
  DELIVERED, B22 PASSED on both hosts". It passed its part 1: the record check, after its self-test of
  366 cases, ended `CHECK_OK` over the two records, the refused one holding no call and the builder's
  298, the model `gpt-6.3-astra` in each of their seven turns and the second governed configuration
  unchanged; the count of code from a string, `B4_OK`, over 71 exec inputs, 0 not parsed and 0 of the
  six names; and the branch, its four commits, its paths and its deliverables. No break fell to the
  Founder, and no note. As `decivantiq` it pushed `build/3b-m6-r1` from
  `71576fb428c0d50fb0ca4b024adcc42c7f91331f` to the head as a fast-forward, set the title and body of
  PR #264 from the builder's files, and left it an open draft with no auto-merge. It ran
  `DEC-20261215-01` B22 from fresh clones at the head, on the MacBook and on the Ubuntu PC over ssh, log
  manifests SHA-256 `43e80139159409f8b0ff744be1d97ca43d66c2dd9afeb3ae6e67c895567a6f75` and
  `4b33071fc399a51d2c006d4e19edea72da285a17cd3e9a0076366319764c3a46`, each with the frozen install,
  `bun.lock` unchanged, `bunx tsc --noEmit` clean and bare `bun test` 2274 pass, 0 fail, across 206
  files, with no skip or todo; the Ubuntu run counted 13 processes naming Hermes, a count only. It
  copied its record, eight files, to `transfer/m6/founder-delivery-4/run-20261215T192446Z/`, the last in
  transfer commit `33ba6b34e14229007f893e0ea22326921a2e209a`. Version 4 meets `DEC-20261215-01` B11 at
  the head, as Addendum 1 B3 reads it, and B22 is met on both certification hosts there.
- **Checks at the head (`DEC-20261216-01` A5 and B3):** every check run succeeded but fork-pr-notice,
  which was skipped, Verify and Verify (macOS) in run 49640936660 among them. The check of the GitHub
  app `cursor` also succeeded; under `DEC-20261112-01` B7 it is not a check, review or gate, and nothing
  here rests on it. The code-review quote, comment 7700621105 by `github-actions`, was updated at
  2026-12-15T20:40:47Z for the head. PR #264 has no review and no review comment.
- **Reviewer:** `antigravity`, a fresh Gemini session in Antigravity, which took no part in M6's review
  and reviewed `cefbef52bdc17b7b10d2292dbf88ae91d7a8922d`; its report records the harness Antigravity,
  the model Gemini 4 Hydrogen (Medium), the active workspaces the harness showed, `/Users/michaeldaley`
  and `/Users/michaeldaley/MADVenturesOPs` besides the review folder, and its declaration that it read
  nothing outside that folder. Review prompt `review-prompt-m6-c1-antigravity-r1.md`, SHA-256
  `f5bdd2113fc03c5b647f5b85a74090855897c51a21a5b369e2fefcd871f3bf0a`; the Founder's setup command
  `m6c-review-setup.sh`, SHA-256 `e8475c74a6682e9ec317745a189b9c63b317421f4c57c2be823c01155bab0b9f`,
  both signed on 2026-12-15, transfer commit `b723041481e32863e76f3b2cc51cddea747b643f`, built
  `/Users/michaeldaley/builds/review-m6-c1` from that prompt. The setup reads the Founder's M Plan key
  file for an exact-value leak check, as M6's review setup did; that read makes no call, printed nothing
  of the key and is not a use of the key under Part D of `DEC-20261215-01`; the Founder accepted that
  read when he signed the setup (`DEC-20261216-01` A6 and B4).
- **The first report and correction 1 (`DEC-20261216-01` A6 items 1 and 2 and B4):** the first report,
  SHA-256 `ed40a876ee09fb28826b6aa5b1cf36db6139a6adfb029bb3bbdaa673162180d1`, gave PASS, items 1 to 21
  PASS, with no finding. The Founder's read-only check found that its section 7 gave, for
  `logs/002-target-git-checks.log` and `logs/015-break-3.A.log`, values that were not 64 hexadecimal
  characters and not those files' SHA-256, and that four lines of its section 5 outside a fenced block
  began with `###`, breaking the prompt's HOW TO QUOTE and FINAL REPORT. It was not posted and is not a
  verdict. The Founder's correction 1, `review-correction-m6-c1-r1-1.md`, SHA-256
  `95438e091dab87550bd5d1e047873292574216fe349ecd8d43516cfb72033aad`, signed on 2026-12-15, transfer
  commit `15feeea16498828513534dd9c89f5535d52145ec`, was given to the same session and changed no
  result. Correction 1 is not a review and adds no round.
- **Verdict text SHA-256:** `cf962505cf79185b1d8fe4eab9f0da94dcfd9ee7477a3de16420e3110cb599c4`, 56,129
  bytes, 759 lines, the corrected report, which replaces the first with the same verdict and items and
  no finding; the Founder's check found its section 7 matching for 38 of its 38 files, and, outside
  fenced blocks, only its title and its nine section headings beginning with `#`. His upload command
  `m6c-review-upload.sh`, SHA-256 `9b5737dc5b3f5356f5ba8b3f82132c6b9a00d0a698e612da42d32f7457052748`,
  signed on 2026-12-16, transfer commit `531d92f5f2cb7256589170510edf44cfa21b64f2`, copied it to
  `transfer/m6/review-c1/review-m6-c1-correction-1.md` in transfer commit
  `e2ec05331426aaba2f869b073531e48f011e4f0c`. His post command `m6c-post.sh`, SHA-256
  `992f4f89cb814dadd3f1cc7fee3e66dcb72ea0ebdcd0592b4edc82ba93015cd1`, signed on 2026-12-16, transfer
  commit `bd4a2d5ff3be77676d62cd6c2a970dbd5ebcec6c`, checked the report and its folder as the prompt
  requires, with no exception, `SECTION_2C_CHECK PASSED`, 31 quoted blocks found and 38 files matching,
  posted it as `decivantiq` on PR #264 with his note, as comment 7757016351 at 2026-12-16T02:29:59Z, and
  read it back byte for byte; PR #264 stayed an open draft at the head, with no auto-merge
  (`DEC-20261216-01` A6 items 2 to 4). Among what its section 8 lists as not run or not verified is the
  live run of Claude Code 2.1.325 through the changed probe, which `DEC-20261215-01` B18 bars and its
  B25 item 1 carries to M7.
- **Result (`DEC-20261216-01` B4):** PASS, items 1 to 21 PASS, no finding. The corrected report is the
  correction's Tier-2 verdict under `DEC-20261215-01` B23: PASS at
  `cefbef52bdc17b7b10d2292dbf88ae91d7a8922d`, comment 7757016351. It is not the exact-SHA verdict of
  plan section 3 M7, which follows M7's runs. **Counted:** no round.
- **M6's count (`DEC-20261216-01` B5):** under `DEC-20261215-01` B3, the correction's verdict counts
  under rubric milestone 9, in M6's own count; it is neither a FAIL nor a verdict with a SUBSTANTIVE
  finding, so M6's count stays at **0** correction rounds. M6's verdict of `DEC-20261214-01` B4 stays
  the verdict of `71576fb428c0d50fb0ca4b024adcc42c7f91331f`, and the verdict of `DEC-20261216-01` B4 is
  the verdict of `cefbef52bdc17b7b10d2292dbf88ae91d7a8922d`. The halts, the rulings, the refused start,
  the first report, correction 1 and the slips below are not verdicts and add no round.
- **The drafting assistant's slips (`DEC-20261216-01` A7 and B6):** none changed a result, a check or a
  pin, none is a finding, and none adds to M6's count: the check of the folder and the check of the
  refused record, which Addendum 1 A7 and B8 item 1 say the transfer branch holds, were never pushed,
  and the Founder ran both from the files the drafting assistant sent him; `DEC-20261215-01` B7 item 5
  asks for the `--version` output "before its first command", which cannot be met as written and caused
  Halts 3 and 4; the Halt 1 ruling as drafted named a tool of the six names and asked to be recorded
  verbatim, which caused Halt 2; the Halt 3 ruling as drafted covered only the commands of HOW YOU HALT
  and FIRST, which caused Halt 4; the builder prompt names the delivery command as version 3, and
  version 4 ran in its place, as Addendum 1 B3 has it; the ready command for pull request 266,
  `pr266-ready.sh`, SHA-256 `4c4acdca64fbf36c646da1c473d5fe8155890e8257a1b7390b4e778f1e0379b6`, printed
  a line carried over from that for pull request 265; and version 4 of the delivery command let git open
  its pager on the diffs its section 1b shows. The first is put right: with `DEC-20261216-01` the
  drafting assistant adds both checks, at those SHA-256 values, to the transfer branch as
  `transfer/m6-c1-failcheck.sh` and `transfer/failrec-v4.sh`. For the second, as a note and not a
  ruling, for any later act that seats a builder: the identity report before any command, then
  `--version`, in the order the builder prompt prescribes for its first sequence and for a resume.
- **The filings (`DEC-20261216-01` C2):** one docs-only pull request adds, each unchanged,
  `DEC-20261216-01` as `docs/decisions/DEC-20261216-01-m6-correction-verdict.md`; `DEC-20261215-01`
  Addendum 1 as `docs/decisions/DEC-20261215-01-addendum-1-model-refused.md`, as its B8 item 1 requires;
  and version 4 of the Founder's record check, from transfer commit
  `334994ef089e2299865ecc70ee52a205f36ab353`, as
  `docs/decisions/DEC-20261215-01-record-check-2-slice-v4.mjs.txt`, the path Addendum 1 B8 item 2 has
  the act name, text filed and not run; and it appends this entry.
  `docs/decisions/DEC-20261213-01-record-check-2-slice.mjs.txt` stays as filed. The eighth item of Part
  D of `DEC-20261213-01` does not reach that filing and binds everything else as it did. It touches
  `docs/decisions/`, so it merges only by an act of the Founder naming its exact head.
- **What the act does not take (`DEC-20261216-01` B7):** `DEC-20261215-01` B25 stands: its items 1 and 2
  are for the act that commissions M7 under `DEC-20261214-01` B7, among them the live identity probe of
  its item 1, which that act names and counts before any live call, and its items 3 and 4 are not taken
  by `DEC-20261216-01`. Under `DEC-20261108-04` C7, PR #264 stays a draft, is not marked ready and is
  not merged by `DEC-20261216-01`. M7 starts only on its own act, which names every live call before any
  is made.

## M6 second correction commissioned (rubric milestone 9, no round, count 0)

- **Recorded:** 2026-12-28, under `DEC-20261228-01` B1 to B21 and C1.
- **Plan milestone:** Phase 3B slice M6, the certification candidate: the second correction of its
  candidate, for the limit on the standard output of Claude Code's identity probe, offline
  (`DEC-20261228-01` B1 and B10 to B17, under `DEC-20261108-04` B4 item 4 and C7). **Rubric
  milestone:** 9 (`DEC-20261108-01` B9 item 2), in M6's own count, which stands at zero.
- **Starting head:** `cefbef52bdc17b7b10d2292dbf88ae91d7a8922d` on PR #264 (`build/3b-m6-r1`), M6's
  ten commits and the first correction's four on binding base
  `998bf121e7b83aeca6ed9c84618ccc632760dc82`, with M6's verdict, PASS at
  `71576fb428c0d50fb0ca4b024adcc42c7f91331f`, as comment 7714518725, and the first correction's
  verdict, PASS with no finding at the head, as comment 7757016351 (`DEC-20261228-01` A2 and B4 item
  1). The correction adds commits on that head, makes no candidate commit and does not re-base the
  branch.
- **M7's stop on the Founder's Ubuntu PC (`DEC-20261228-01` A3):** as he states, on 2026-12-28, under
  `DEC-20261227-01`, SHA-256 `5b373ea43365b1e868f10834c3bc9b7525f8424c36e785fbca27e4d9d6e9f24d`, his
  pre-checks and offline tests passed there, and his runs command stopped at Run 1 of that act's B14:
  record `m7-ubuntu-runs-20261228T144652Z`, manifest SHA-256
  `4eb9ab94cb6dd0c63e6e5d4e43e263652da76c45dcdd2978d02fa436d68b3b4c`. `start` ended with status 1
  after 1.3 seconds, wrote `Start failed (start_component_failed): preflight.` and made no session.
  The six calls of that start are marked, so that 16 of the 33 calls of that act's B13 item 4 are
  marked on that PC. His Halt Ruling, SHA-256
  `299e821c24457105b103996d84fc5b99eb771e1327655d0df70e2473c4048136`, halts M7 at
  `cefbef52bdc17b7b10d2292dbf88ae91d7a8922d` on both hosts. No step of `DEC-20261227-01` has been made
  on his MacBook.
- **Its cause, as the Founder reads it (`DEC-20261228-01` A4 and A5):** at the head, `runBoundedProbe`
  of `packages/supervisor/src/attestation.ts` holds each stream of every probe to 65,536 raw bytes
  (line 50) and ends the probe at the first byte beyond them. In the captures of his records command
  of 2026-12-28 on that PC, as he states, Claude Code 2.1.325 wrote 84,437, 91,900 and 92,277 bytes of
  standard output in primitives 9, 10 and 11, of which one `system/commands_changed` event, directly
  after its `system/init` event, is 75,106 to 76,004. So its identity probe passes the limit before
  its reply, and the runner ends it. No record of the run names the probe or its byte counts, so this
  reading rests on the code at the head and on those sizes; whatever stopped that start, the probe
  cannot pass at the head. His replay of the captures through the candidate's own parsers and
  attesters accepted those three, so that, on those captures, nothing but that limit stands between
  Claude Code 2.1.325 and a passing preflight and attestation. A replay of captures is not a live run.
- **The correction commissioned, as work of M6 (`DEC-20261228-01` B1, B2 and B10 to B16):** the
  Founder commissions the second correction of M6's candidate under `DEC-20261108-04` B4 item 4 and
  C7, as `DEC-20261227-01` B2 item 1 and B18 item 4 and `DEC-20261215-01` B8 item 2 and B17 item 4
  leave it to an act of his. It makes one change: the limit on the standard output of Claude Code's
  identity probe becomes 1,048,576 raw bytes, with exactly that many permitted, and the first byte
  beyond them fails the probe as `identity_mismatch`. The limit stays 65,536 raw bytes on that probe's
  standard error and on both streams of Claude Code's auth-readiness probe and of each of
  madv-surface's two probes, and no deadline, interval, parser, input or diagnostic changes. It
  changes `packages/supervisor/src/attestation.ts`; `packages/supervisor/test/attestation.test.ts`, by
  added lines alone, with the tests and breaks of B14; and its build log,
  `docs/verification/phase-3b-m6-correction-2-build-log.md`; and no other path. It is work of M6, the
  certification candidate, and not a slice of its own, and M6's binding base stays
  `998bf121e7b83aeca6ed9c84618ccc632760dc82`. The builder session starts only after this act is on
  `main` and the Founder's setup command has run (B4 item 2). Under `DEC-20261108-04` C7, PR #264
  stays a draft and is not merged in the correction, and M7 does not start again on this act.
- **On the second governed Codex build (`DEC-20261228-01` B5 to B7):** the builder is governed Codex
  0.177.4 on the Founder's MacBook, the second governed build of `DEC-20261213-01`, on the model
  `gpt-6.3-astra`, with the configuration, SHA-256
  `2066eed52bc2d2269050633e2768117fb2f2b98515fd18badb65e6f07139d1cc`, and the launcher
  `/Users/michaeldaley/builds/codex-governed-2`, SHA-256
  `409e6f9021cc05cf123157eb569ad4257d38dd945b665b12968f6ccd9a4cd75b`, that the first correction's
  builder had, started only by its form `-s workspace-write -a on-request`, Actor-Id
  `session:codex/3b-m6-c2`, in `/Users/michaeldaley/builds/m6-c2`, with the git identity
  `daley40-lab`, no MCP server and no GitHub call. If Codex refuses that model or shows a model picker
  when the session starts, the Founder chooses nothing and quits the session, and the correction halts
  for his ruling (B6 item 3). The builder makes no live call and runs no production `start`; the only
  live calls the act authorizes are the messages and turns of that builder session through the second
  build (B5 item 3 and B21). B5 item 3 names the items of Part D of seven earlier acts that do not
  reach this correction, for what it names and nothing else.
- **Counting (`DEC-20261228-01` B3):** the correction adds no round: the limit at the head is the
  limit that `DEC-20261013-01` B3 and `DEC-20261215-01` B14 item 4 required, neither verdict above
  found against it, and raising it is a new Founder ruling made after M6's implementation, which Phase
  3A design section 7.3 does not count. M6's count under rubric milestone 9 stands at **0**. This
  correction's Tier-2 verdict of B18 counts under rubric milestone 9, in M6's own count; a FAIL, or a
  verdict with a SUBSTANTIVE finding, is round 1 of that count, under Phase 3A design sections 7.3 and
  7.6, read per builder under `DEC-20261108-02` B1. The two verdicts above stay the verdicts of the
  heads they name.
- **The texts of `DEC-20261213-01` B12 (`DEC-20261228-01` A7):** signed by the Founder, each as a
  text, before the act, and held on the transfer branch: under its item 1, nothing new, but version 4
  of his record check, `record-check-2-slice.mjs`, SHA-256
  `b2366a292b34ac789895e41b673ef7f42005d0c5dab08306b600f8b11964c8d3`, filed as
  `docs/decisions/DEC-20261215-01-record-check-2-slice-v4.mjs.txt` and used unchanged; under its item
  2, this correction's setup command, `m6-c2-setup.sh`, SHA-256
  `8c088fa82601b0c12ec8ea1c7e23c45035a85961f6bb23b1f656a93392694df5`; under its item 3, its builder
  prompt, `builder-prompt-m6-c2-codex-macbook.md`, SHA-256
  `eaa8672753ed31aa081057609d2dc3ce0ee8d19a2219dcdfdb5e9750666eb247`, whose first section, FIRST, is
  the section that item requires; and under its item 4, version 5 of his M6 delivery command,
  `m6-deliver-5.sh`, SHA-256 `2307ba92ff7e129a1aa3928e10a640b9857f7c9dcfb463a13baee700e1e2e78f`, which
  B9 names. None of the three new texts names the SHA-256 of the act, which names theirs; the setup
  command and version 5 of the delivery command each check the act at `main` against its copy on the
  transfer branch.
- **The clauses amended (`DEC-20261228-01` B11):** as the Founder chose on 2026-12-28 (A6), the first
  sentence of `DEC-20261013-01` B3, as `DEC-20261215-01` B15 item 1 reads it, is read with a limit of
  1,048,576 raw bytes on the standard output of Claude Code's identity probe and of 65,536 raw bytes
  on its standard error, counted as `PLAN-OPEN-2` counts the auth-readiness probe's; "with both output
  limits kept", in the sentence `DEC-20261215-01` B15 item 2 put into that B3, is read with those two
  limits; the words of `DEC-20261115-02` B3 item 5 on "the output limit of every probe" are read with
  that one exception; `DEC-20261014-02` B2 is read with that limit for the identity probe; and the
  words of `DEC-20261215-01` B14 item 4 "the limit of 65,536 bytes on each stream (line 50)" stand for
  what the first correction left unchanged and are read with that limit from this correction's head.
  `PLAN-OPEN-2` is not amended. These take effect in code at this correction's head alone and reach
  `main` only through the merge of M7.
- **The verdict of the correction, and M7 (`DEC-20261228-01` C1, B18 and B20):** the verdict is not
  entered here; the act that records it enters it. The Tier-2 reviewer is a fresh Gemini session in
  Antigravity, reviewer id `antigravity`, that took no part in M6's review or in the first
  correction's, at the exact head the Founder's delivery command pushes. M7 starts again only on the
  new act of `DEC-20261227-01` B2 item 1, which names every live call before any is made. Whether a
  real Claude Code passes the changed probe is first shown by M7's runs.

## M6 second correction verdict PASS (rubric milestone 9, no round, count 0)

- **Recorded:** 2026-12-29, under `DEC-20261229-01` B1 to B8 and C1.
- **Plan milestone:** Phase 3B slice M6, the certification candidate: the second correction of its
  candidate, for the limit on the standard output of Claude Code's identity probe, offline
  (`DEC-20261228-01` B1 and B10 to B17, with its Addenda 1 and 2). **Rubric milestone:** 9
  (`DEC-20261108-01` B9 item 2; `DEC-20261228-01` B3), in M6's own count, which stood at zero.
- **Head reviewed:** `b22909b96b5a6066769430e40e2486da18884498` on PR #264 (`build/3b-m6-r1`), root
  tree `23724728609678f8fdf8d149cf908c6fa84fca0b`: three commits on the first correction's head
  `cefbef52bdc17b7b10d2292dbf88ae91d7a8922d`, built by `session:codex/3b-m6-c2`:
  `461fe63de0db63c2a6fdd3a64475d9afbbea95a8`, `1da14cd842320e2e1b51ad2c62e41e97720431f5` and
  `b22909b96b5a6066769430e40e2486da18884498` (`DEC-20261229-01` A1 item 2).
- **The change (`DEC-20261229-01` A1 item 2 and B1):** in `packages/supervisor/src/attestation.ts`,
  the limit of `DEC-20261228-01` B10 is one new constant and one choice of limit for each stream: the
  standard output of Claude Code's identity probe may reach 1,048,576 raw bytes, and every other limit
  of 65,536 raw bytes stays. Five tests are added to `packages/supervisor/test/attestation.test.ts`,
  which loses no line, and the build log `docs/verification/phase-3b-m6-correction-2-build-log.md`,
  SHA-256 `8ea6e8f04213e873cf575f3c96c6549b6ca86c712de8d173d7c5d476b7da25a2`. No other path changes.
- **The builder session (`DEC-20261229-01` A1 and B1):** governed Codex 0.177.4 on the second governed
  build, in `/Users/michaeldaley/builds/m6-c2`, which the Founder's setup command `m6-c2-setup.sh`,
  SHA-256 `8c088fa82601b0c12ec8ea1c7e23c45035a85961f6bb23b1f656a93392694df5`, had made, under the
  builder prompt with SHA-256 `eaa8672753ed31aa081057609d2dc3ce0ee8d19a2219dcdfdb5e9750666eb247`. Its
  record, `rollout-2026-12-28T17-18-58-01a2bebc-40cb-7050-a170-73ea91da2d14.jsonl`, the only one that
  starts in that folder, started at 2026-12-28T22:18:58.127Z and holds one turn, one message of the
  Founder's, the builder prompt, and 207 calls. The model is `gpt-6.3-astra` in each of the 128 fields
  that name one, with no reroute, fallback model or switch of model, and the turn records the effort
  `persistent`. Its final report has SHA-256
  `47861723138df861d8d4fb6bfc261365a1b8c952b0dbb8130003b8919adee60b`, `pr-title.txt`
  `708cbf6ae63768cf1d3434b81d04dee2238357d108271e5f6317372b8284eb3e`, `pr-body.md`
  `a9d11bd7ef0fda0339770830eb0726ff1a87da7179360219058ff9df01be272a`, and `declined-breaks.txt`, which
  reads "none", `fcf33dfbe13c2354bf0e1b063f9fb422747a46cee00b7420bceff2b81457b345`; its logs are 001
  to 243. Bare `bun test` gave 2274 pass, 0 fail, across 206 files at the starting head, and 2279
  pass, 0 fail, across 206 files after the change, with `bun.lock` unchanged and `bunx tsc --noEmit`
  clean. Each of the six breaks failed the tests `DEC-20261228-01` B14 names and was restored. It
  raised no halt, corrected no failure of its own work after a commit and declined no break. The build
  stands within `DEC-20261228-01` B1, B4 to B8, B10 to B16 and B19, as Addendum 1 reads them; the
  model rule of its B6 is met, and the recorded effort is neither a stop nor a deviation.
- **The changed configuration and Addendum 1 (`DEC-20261229-01` A2 and B2):** as Addendum 1 of
  `DEC-20261228-01`, SHA-256 `af03e7af9351ec212b01d683e2e7015fabe33fdcc0ed033a54e164b05f2e6ea5`,
  records, the Founder turned on the effort `persistent` and the speed `fast` inside Codex before he
  sent the builder prompt. So the builder ran with `/Users/michaeldaley/.codex-governed-2/config.toml`
  at SHA-256 `ac2edbdc569ca62519a81c78b3b0f27a0f257099f8e7e2837e63d27152b87be5`, and version 5 of his
  delivery command stopped on that file before any push. Addendum 1 B1, B2 and B4 ruled on the changed
  configuration, which B1 records as a deviation and accepts for that session alone, on the persistent
  mode and on that stop, and `DEC-20261229-01` records them and does not rule on them again. As he
  states, after version 6 of the delivery command had ended he ran `m6-c2-config-restore.sh`, SHA-256
  `46c2c32e7a767227800a9382fd498f42618dc3f892152d1506c9526a8653fc5c`, once, under Addendum 1 B5. It
  printed `RESTORED`: the file is at
  `2066eed52bc2d2269050633e2768117fb2f2b98515fd18badb65e6f07139d1cc` again, the configuration of
  `DEC-20261213-01` B2, and the one the builder ran in is kept as
  `/Users/michaeldaley/builds/m6-c2-config-record/config-the-builder-ran-in.toml`.
- **The Founder's delivery and runs (`DEC-20261229-01` A3 and B3):** version 6 of his delivery
  command, `m6-deliver-6.sh`, SHA-256
  `c6f335bca48b274540875905b6a2efdf36373cf503ab02fb7972c5b428b33329`, transfer commit
  `3f3623aae98662f7542ad4a8411f4da6ed104ecc`, ran on his MacBook, run stamp `20261229T021546Z`, after
  he quit the builder session, and ended "SECOND M6 CORRECTION DELIVERED, B17 PASSED on both hosts".
  It passed its part 1: version 4 of his record check, SHA-256
  `b2366a292b34ac789895e41b673ef7f42005d0c5dab08306b600f8b11964c8d3`, ended `CHECK_OK` over the
  builder's record after its self-test of 366 cases, with the configuration of Addendum 1 B1; the
  count of code from a string ended `B4_OK` over 97 exec inputs, 0 not parsed and 0 of the six names;
  and the branch, its three commits, its paths and its deliverables passed. No break fell to the
  Founder, and no note. As `decivantiq` it pushed `build/3b-m6-r1` from
  `cefbef52bdc17b7b10d2292dbf88ae91d7a8922d` to the head as a fast-forward, set the title and body of
  PR #264 from the builder's files, left it an open draft with no auto-merge, and changed none of its
  comments. It ran `DEC-20261228-01` B17 from fresh clones at the head, on the MacBook and on the
  Ubuntu PC over ssh, log manifests SHA-256
  `90010c35ebc151b5db235e3b9e28033d2b653c3aef951106f278b9b850c68ca5` and
  `824589e86822f61c15629522b5b2708e9128acdbdd2489e86ee90f0ca01f1307`, each with the frozen install,
  `bun.lock` unchanged, `bunx tsc --noEmit` clean and bare `bun test` 2279 pass, 0 fail, across 206
  files, with no skip or todo; the Ubuntu run counted 18 processes naming Hermes, a count only. It
  copied its record, eight files, to `transfer/m6/founder-delivery-6/run-20261229T021546Z/`, the last
  in transfer commit `621ca692552177ffc54cc0f01341c8cb45eb9cf8`. Version 6 meets `DEC-20261228-01` B9
  at the head, as Addendum 1 B3 reads it, and B17 is met on both certification hosts there. One record
  starts in the correction's folder, and it is the builder's, so nothing is left to `DEC-20261229-01`
  under `DEC-20261228-01` B6 item 3.
- **Checks at the head (`DEC-20261229-01` A3 and B3):** fourteen check runs: thirteen succeeded,
  Verify and Verify (macOS) among them, and fork-pr-notice was skipped.
- **Reviewer (`DEC-20261229-01` A4 items 1 and 2):** `antigravity`, a fresh Gemini session in
  Antigravity, which declares that it took no part in the review of M6 or of its first correction,
  reviewed `b22909b96b5a6066769430e40e2486da18884498`. Its report records the harness Antigravity, the
  model Gemini Hydrogen (Medium), and the active workspaces the harness showed, `/Users/michaeldaley`
  and `/Users/michaeldaley/MADVenturesOPs` besides the review folder. Under Addendum 2 of
  `DEC-20261228-01`, SHA-256 `4c631968e0df1ef8a93695af7ddeaf0936c0ccad8c84b046ed4bac4fe1348d13`, which
  rules on what the review may run and on the Founder's credential for its report and its verdict, his
  review setup command `m6c2-review-setup.sh`, SHA-256
  `f821c22bd0aa03790f8ed8e27d1739c0ab78103ba0416d466415209c2a8f176e`, built
  `/Users/michaeldaley/builds/review-m6-c2` from his review prompt
  `review-prompt-m6-c2-antigravity-r2.md`, SHA-256
  `22fbeddc418d31413be774bf027b7e9ce54a8e829a5280e990fe82ab48de6460`; all three were signed on
  2026-12-29, transfer commit `de6307f4022002db19ce50483aa2fe4c57475257`.
- **Verdict text SHA-256:** `f48e382f9e9df0686fb8b9180dcd3d2d775441f892d581fea65ef8546f390577`, 32,592
  bytes, 408 lines. It needed no correction of its form. The reviewer's own run of bare `bun test` at
  the head gave 2279 pass and 0 fail; it made the six breaks again with the results of the build log,
  and four mutations and two attempts of its own. The Founder's command `m6c2-review-post.sh`, SHA-256
  `d63f45b8504904ad2ff05fef0c43e151ebf25a8ab2ebe6079ecafaa4de0799f9`, signed on 2026-12-29, transfer
  commit `9838e7c0b96f9851ad15f86684394c7348f1ded0`, checked the report and its folder as plan section
  2C and the prompt require, 15 quoted blocks found and 54 files matching; uploaded the report as
  `transfer/m6/review-c2/review-m6-c2.md` in transfer commit
  `c2aaab1749e095cde89af8148436264e9e31a078`; and posted it as `decivantiq` on PR #264, after his
  note, as comment 8192190471 at 2026-12-29T16:26:44Z, and read both back. PR #264 stayed an open
  draft at the head, with no auto-merge (`DEC-20261229-01` A4 items 3 and 4).
- **Result (`DEC-20261229-01` B4):** PASS, items 1 to 14 PASS, no finding. The report is this
  correction's Tier-2 verdict under `DEC-20261228-01` B18: PASS at
  `b22909b96b5a6066769430e40e2486da18884498`, comment 8192190471. It is not the exact-SHA verdict of
  plan section 3 M7, which follows M7's runs. **Counted:** no round.
- **M6's count (`DEC-20261229-01` B5):** under `DEC-20261228-01` B3 this verdict counts under rubric
  milestone 9, in M6's own count; it is neither a FAIL nor a verdict with a SUBSTANTIVE finding, so
  M6's count stays at **0** correction rounds. M6's verdict of `DEC-20261214-01` B4 stays the verdict
  of `71576fb428c0d50fb0ca4b024adcc42c7f91331f`, the first correction's, of `DEC-20261216-01` B4, that
  of `cefbef52bdc17b7b10d2292dbf88ae91d7a8922d`, and the verdict of `DEC-20261229-01` B4 is that of
  `b22909b96b5a6066769430e40e2486da18884498`. Nothing else that act records is a verdict or adds a
  round.
- **Remarks on the report (`DEC-20261229-01` A5 and B6):** the drafting assistant made three; none is
  a finding or changes an item's result, and the report stands as posted. The reviewer's attempt A2, a
  limit that names Claude Code where the code excludes madv-surface, passes every test of the three
  probe test files and would refuse output of 65,537 to 1,048,576 bytes from the identity probe of a
  registration that is neither; the code at the head allows it, as `DEC-20261228-01` B10 item 1
  requires, and the Founder requires no test of it in this correction. The report gives the length of
  the pull request's title as 64 characters, and it is 68, within the limit of 72. For its item 6 it
  names two prefixes of a key, fewer than the shape the prompt cites; the setup had searched
  `prompt/`, E1 and E3 to E6 for strings of a key's shape before the review started, and stops if it
  finds one that no file of the repository holds.
- **The drafting assistant's slips (`DEC-20261229-01` A6 and B6):** none changed a result, a check or
  a pin, none is a finding, and none adds to M6's count: `DEC-20261228-01` B5 item 3 lifted bars for
  the builder and the Founder's runs and not for the reviewer, its report or its verdict; as he
  states, Plato found the first part, and Addendum 2, signed before the review started, rules on all
  of it. The builder prompt names the delivery command as version 5, and version 6 ran in its place,
  as Addendum 1 B3 has it. The read-only look at the session's record that Addendum 1 A3 names,
  `m6-c2-record-look.sh`, SHA-256 `66948f9121053f0c4286c23bff6b82cff2313f7b3e33d95857fd715589a290aa`,
  was never put on the transfer branch; with `DEC-20261229-01` it is added there as
  `transfer/m6-c2-record-look.sh`.
- **The filings (`DEC-20261229-01` C2):** one docs-only pull request adds, each unchanged,
  `DEC-20261229-01` as `docs/decisions/DEC-20261229-01-m6-correction-2-verdict.md`; Addendum 1 of
  `DEC-20261228-01` as `docs/decisions/DEC-20261228-01-addendum-1-configuration.md`; and its Addendum
  2 as `docs/decisions/DEC-20261228-01-addendum-2-review.md`; and it appends this entry. As
  `DEC-20261015-05` B3 allows, it also files `DEC-20261229-02`, the new act of `DEC-20261227-01` B2
  item 1, SHA-256 `27112913da18b061b907f18e8707f58acacd8baec76209b15b2cc5ca94f41ba8`, as
  `docs/decisions/DEC-20261229-02-m7-certification-2.md`, under that act's own Part C, which adds no
  entry of its own to this log. The items of Part D that `DEC-20261229-01` C4 names do not reach that
  filing and its merge, and bind everything else as they did. It touches `docs/decisions/`, so it
  merges only by an act of the Founder naming its exact head.
- **What the act does not take (`DEC-20261229-01` B7):** `DEC-20261228-01` B20 stands: whether a real
  Claude Code passes the changed probe is first shown by M7's runs. M7 starts again only on the new
  act of `DEC-20261227-01` B2 item 1, which commissions it at
  `b22909b96b5a6066769430e40e2486da18884498` and names every live call before any is made. Under
  `DEC-20261108-04` C7, PR #264 stays a draft, is not marked ready and is not merged by
  `DEC-20261229-01`.

## M6 third correction commissioned (rubric milestone 9, no round, count 0)

- **Recorded:** 2026-12-31, under `DEC-20261231-01` B1 to B21 and C1.
- **Plan milestone:** Phase 3B slice M6, the certification candidate: the third correction of its
  candidate, which connects each governed child to its PTY host by three pipes and no terminal and
  prints why a start failed, offline (`DEC-20261231-01` B1 and B10 to B16, under `DEC-20261108-04` B4
  item 4 and C7). **Rubric milestone:** 9 (`DEC-20261108-01` B9 item 2), in M6's own count, which
  stands at zero.
- **Starting head:** `b22909b96b5a6066769430e40e2486da18884498` on PR #264 (`build/3b-m6-r1`), root
  tree `23724728609678f8fdf8d149cf908c6fa84fca0b`: seventeen commits on M6's binding base
  `998bf121e7b83aeca6ed9c84618ccc632760dc82`, the fourteen of `DEC-20261228-01` A2 and the second
  correction's three. It carries three verdicts, each PASS, as comments 7714518725, 7757016351 and
  8192190471 (`DEC-20261231-01` A2 and B4). The correction adds commits on that head and does not
  re-base the branch, and the candidate commit stays `fb08c6fce2516fd2a96bf9f15b894fcda1d8bfe9` (its
  B1).
- **M7's stop on the Founder's Ubuntu PC (`DEC-20261231-01` A3):** as he states, in M7's second
  attempt, which `DEC-20261229-02`, SHA-256
  `27112913da18b061b907f18e8707f58acacd8baec76209b15b2cc5ca94f41ba8`, commissioned, every step up to
  the capability records passed there at that head, and Run 1, started on 2026-12-30 at 21:52:24 UTC,
  did not pass: `start` ended with status 1 and wrote
  `Start failed (start_component_failed): reattest.` Its record is `m7-ubuntu-runs-20261230T215224Z`,
  manifest SHA-256 `f286408b759060f5bde00ff59785a54d46d129e77e4888d455e930d95e7ddbff`. His command
  `m7-ubuntu-stdin-check-r1.py`, SHA-256
  `3d40650a5a5b05e9686a10d4b3939098e547b37c8dc0f02f829ff0fa40b065c3`, then passed there with no live
  call: record `m7-ubuntu-stdin-check-20261230T231143Z`, manifest SHA-256
  `b202409717ddbb3c3205594c3534c9bb918e5f52dac8c917b0c32849ee36d939`. His Halt Ruling of 2026-12-31,
  SHA-256 `85b0d63d7a1dc07f44d8f0fd9651a4e573a4220d17399f9d1a05e224c5470cf3`, halts M7 at that head on
  both hosts. No run was made on his MacBook.
- **Its cause (`DEC-20261231-01` A4 and A5):** at the head, `spawnGoverned` in
  `packages/pty-host/src/terminal.ts` (lines 53 to 86) makes one `Bun.Terminal` and gives it to the
  child as its input, its output and its errors, and the registry starts Claude Code with `--print`
  and with `stream-json` on its input and its output. Claude Code 2.1.325 refuses a terminal there and
  exits 1; the attester reads the line it writes as `attestation_malformed`, and the build stops at
  `reattest`. The Founder's check showed the refusal on the host. madv-surface takes a terminal and a
  pipe alike. The test stand-ins hid it: they took a terminal on their input as the sign of a live
  session, where the real program refuses one. A second defect is in the same place: a terminal passes
  at most 4,095 bytes of one line on Linux and drops the rest, so that a longer prompt typed in the
  TUI, which goes to the child as one line of JSON, would arrive cut. On macOS the documented limit is
  1,024 bytes, and nobody has tested it there.
- **The correction commissioned, as work of M6 (`DEC-20261231-01` B1, B2 and B10 to B15):** the
  Founder commissions the third correction of M6's candidate under `DEC-20261108-04` B4 item 4 and C7,
  as `DEC-20261229-02` B2 item 1 and `DEC-20261227-01` B18 item 4 leave it to an act of his. It has
  two deliverables. The first is the pipes: the child's input, output and errors are each a pipe, and
  no terminal is made; the child still leads its own session and process group; every byte of the
  input arrives, in order, whatever the length of a line; the bytes of both streams go to the one
  reader; the session's output ends only when both streams have ended, for which the host waits at
  most the 3,000 ms it has now, and if another process still holds a stream open then, it publishes
  neither `drained` nor `exited` and ends with a status other than 0; and a resize is accepted and
  acknowledged and has no effect on the child. The second is the printed cause: when the live session
  cannot be composed, `start` prints after the component what it knows, from closed lists alone, and
  no exit status changes. B14 has twelve tests, which must catch eleven breaks. The correction changes
  `packages/pty-host/src/terminal.ts`, and `packages/pty-host/src/main.ts` in `makeSessionCloser` and
  the comments on it alone, for the first; `apps/madbridge/src/tui/live/composition.ts` and
  `apps/madbridge/src/commands/start.ts` for the second; nine test helpers, five existing test files
  in the lines B15 item 5 gives and two new test files; and its build log,
  `docs/verification/phase-3b-m6-correction-3-build-log.md`; and no other path. It is work of M6, the
  certification candidate, and not a slice of its own. The builder session starts only after the pull
  request that files the act has merged (C1). PR #264 stays a draft and is not merged in the
  correction, and M7 does not start again on this act (B1).
- **The builder and its model (`DEC-20261231-01` A8, B4 to B6 and B20):** the builder is governed
  Codex 0.177.4 on the Founder's MacBook, the second governed build of `DEC-20261213-01`, on the model
  `gpt-6.3-astra`, with the configuration SHA-256
  `2066eed52bc2d2269050633e2768117fb2f2b98515fd18badb65e6f07139d1cc`, on the terms of
  `DEC-20261228-01` B5 and B6, Actor-Id `session:codex/3b-m6-c3`, in
  `/Users/michaeldaley/builds/m6-c3`. The Founder changes no setting inside Codex before or during the
  session, its effort and its speed among them (B5). In the build nothing runs `start` in a way that
  reaches `runPurePreflight`, and nothing launches or probes a real surface's executable; the trial of
  B17 is no part of the build (B6). The Founder signed three texts before the act, which the transfer
  branch holds: the setup command `m6-c3-setup.sh`, SHA-256
  `b983dc14ca7a1bbc6a9442568dd810cf389f8317a37870fa135ec611172e14df`; the builder prompt
  `builder-prompt-m6-c3-codex-macbook.md`, SHA-256
  `403adcb552dee90ebf591e33e4b16c6b3e9ae76e23d5a861ba474699e45a161b`; and version 7 of his M6 delivery
  command, `m6-deliver-7.sh`, SHA-256
  `ed59b016a3fcf5b7ffa4774a851b57040f221df4b6ec17663b61810b80b1daaa`. Version 4 of his record check,
  SHA-256 `b2366a292b34ac789895e41b673ef7f42005d0c5dab08306b600f8b11964c8d3`, is used unchanged. B20
  names the items of earlier acts that do not reach this correction, for what it names and nothing
  else.
- **Counting (`DEC-20261231-01` B3):** the correction adds no round: the terminal is what Phase 3A
  design section 3.6 required, none of the three verdicts above found against it, and replacing it is
  a new Founder ruling made after M6's implementation, which that design's section 7.3 does not count.
  M6's count under rubric milestone 9 stands at **0**. This correction's Tier-2 verdict counts under
  rubric milestone 9, in M6's own count; a FAIL, or a verdict with a SUBSTANTIVE finding, is round 1
  of that count.
- **The clauses amended (`DEC-20261231-01` B11):** as the Founder chose on 2026-12-31 (A7), for Claude
  Code and madv-surface, the two surfaces the registry starts non-interactively with `stream-json` on
  their input and output, Phase 3A design section 2.1 step 6 and section 3.3 item 6 are read with
  three new pipes and a new session and process group in place of a new PTY; "resize the PTY" in
  section 3.1 is read as to accept and acknowledge a resize, which has no effect on a child on pipes;
  and "No pipe-based fallback is allowed." in section 3.6 and "or a pipe fallback is not an
  implementation choice" in section 9.7 are read so that the three pipes of B10 are the approved
  design and no other pipe-based design is allowed. The host starts every child in that one way. For a
  surface that needs a terminal, sections 3.6 and 9.7 stand as written, and this host does not start
  one until an act of his rules on it. `DEC-20261123-01` Addendum 2 B1 to B3 and `DEC-20261103-01` B6
  item 3 are read as B11 items 3 and 4 say, because a child on pipes has no echo and reports no
  resize. The process group, the lifeline, the termination ladder, the deadlines of section 9.8 and
  the spike's record do not change. The design's own text is not edited in this correction. These
  readings take effect in code at this correction's head and reach `main` with the merge of M7.
- **The verdict, the offline trial and M7 (`DEC-20261231-01` B8, B17 and B19):** the verdict is not
  entered here; the act that records it follows and enters it. The Tier-2 reviewer is a fresh Gemini
  session in Antigravity, reviewer id `antigravity`, that took no part in the reviews of the three
  verdicts above. M7 does not start again before one guarded command of the Founder's has started the
  real Claude Code 2.1.325 through the candidate's own PTY host at this correction's head, with no
  login and no live call, and has passed on his Ubuntu PC, and on his MacBook too if B17 item 3 can be
  shown there. A failure of that trial returns to him; it is not a verdict and adds no round.
  Everything for M7's next act stays with that act, how the 32 calls marked on his Ubuntu PC count
  among it. An answer of a real model through the pipes is first shown by M7's runs.
