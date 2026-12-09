# Tier-2 Review Report: PR #262 (Phase 3B Slice H3, Second Builder Session)

## 1. Identity and head

- **Reviewer-Id:** `antigravity`
- **Role-Id:** `reviewer`
- **SHA reviewed:** `890785108109294fb51302f39e736abdea27eb21` (branch `build/3b-h3-r1`, 15 commits on binding base `af3099e187e8f87b9e751eade18f8641fd5ffd3c`, 4 commits on first-session head `65883f2f137efc7eff2ea47bc0cee27975216d80`)
- **SHA in checkout:** `890785108109294fb51302f39e736abdea27eb21`
- **Harness:** Antigravity
- **Model:** Gemini 4 Hydrogen (Medium)
- **Active workspaces as shown:** `/Users/michaeldaley`, `/Users/michaeldaley/MADVenturesOPs`, `/Users/michaeldaley/builds/review-h3-r2`
- **Host:** macOS (`Darwin arm64`), `pwd` `/Users/michaeldaley/builds/review-h3-r2`
- **Folder checks (`logs/01-folder-checks.log`, `logs/02-target-checks.log`):**
  - `prompt/SHA256.txt`: all entries `OK`, including `E1/builder-files.sha256`, `E2/SHA256.txt`, `E3/MANIFEST.sha256`, `E4/MANIFEST.sha256`, `E5/MANIFEST.sha256`, `E6/MANIFEST.sha256`, `E6/break-record.txt`, `E7/SHA256.txt`, and all `AUTHORITY` texts.
  - `E1/builder-files.sha256`: all 219 listed files `OK` (213 numbered logs `488`–`717` minus the 17 unused numbers, 4 files in `pr/`, 2 files in `first-session/`); zero unlisted files under `logs/`, `pr/`, `first-session/`.
  - `E2/SHA256.txt`: 4 lines, all `OK`, zero unlisted files in `E2/`.
  - `E3/MANIFEST.sha256` & `E4/MANIFEST.sha256`: all `.log` files and `../load-waits.log` `OK`, zero unlisted `.log` files.
  - `E5/MANIFEST.sha256`: all files `OK`, zero unlisted files in `E5/`.
  - `E6/MANIFEST.sha256`: all files under `patches/` (7) and `logs/` (36) `OK`, zero unlisted files under `patches/` or `logs/`.
  - `E7/SHA256.txt`: 110 lines, all `OK`, zero unlisted files in `E7/`.
  - `TARGET`: `rev-list --reverse af3099e187e8f87b9e751eade18f8641fd5ffd3c..HEAD` lists 15 non-merge commits in exact order, first parent `af3099e187e8f87b9e751eade18f8641fd5ffd3c`, 11th `65883f2f137efc7eff2ea47bc0cee27975216d80`, `65883f2f..HEAD` lists 4 commits; `af3099e1^1` is `cc5452c637f212931b3c369e738069fab73f13d5`; `diff --name-only cc5452c6..af3099e1` lists only `docs/decisions/DEC-20261201-01-m4-records-and-h3.md` and `docs/verification/phase-3a-correction-rounds.md`; `git -C repo status --porcelain` is empty.
- **Independence declaration:** I did not write, plan, or direct any part of this work, and this session saw no material of it before this message. I read nothing outside `/Users/michaeldaley/builds/review-h3-r2` and wrote nothing outside it except `/Users/michaeldaley/builds/review-h3-r2.md` and Bun's cache/temporary test directories.
- **When claims were read:** Items 1 to 16 and 19 to 21, and the code/act/evidence/log parts of items 17, 18, and 22, were reviewed first from the code, acts, evidence, logs, gates, E6 breaks, mutations, and attempts; `git log` commit bodies, `prompt/pr-262-description.md`, `E1/pr/h3-report.md`, `E1/pr/h3-report-1.md`, and `E1/pr/h3-halt-1-report.md` were read afterward starting at `2026-12-09T03:21:20Z` (`logs/25-commit-messages.log`).

## 2. Verdict

**PASS**

- Item 1 (Scope and attribution): PASS — exactly the paths B28 (as amended by resume message 1 item 2a and read by second-session prompt item 2e) allows are changed across the 15 ordered commits; `65883f2f..HEAD` touches only item 2e paths; all 15 commit messages are <= 72 chars/line, authored by `daley40-lab`, and end with the three trailers.
- Item 2 (Part A, the live terminator): PASS — `terminateLiveGovernedProcesses` is a plain function exported from `packages/supervisor/src/build.ts` only, selected only when `executeBuild` runs live with no seam-supplied terminator, awaits monotonic 5,000 ms containment via `escalateWedgedHost` and `killPgid` with `facts()` drained and `signal 0` absence, and leaves `runtime-broker.ts` and `session-control.ts` unchanged; `harness-separation.test.ts` line 30 matches `build.ts` SHA-256 at both commits.
- Item 3 (Part A, composition's close and its failures): PASS — `closeActive` bounds `host.handle.facts()` (and on the item 2c path, the wait for `closed`) to 5,000 ms using `scheduler.wait` from `node:timers/promises` with `AbortController`, releases adapters, client, and ledger in `finally`, and `composeLiveSession` catches `close()` rejections at `activate` and `present` returning `failed`; zero forbidden timer names appear under `apps/madbridge/src/tui/`, and Ruling 2's `mock.module` stand-in lives solely in `test/phase3b/h3-composition-child.ts`.
- Item 4 (Part B, pty_terminate fails closed): PASS — `packages/broker/src/in-process-client.ts` refuses legal `pty_terminate` with `{ ok: false, commandId, error: "invariant_failure", detail: "pty termination unavailable" }`, preserves all prior legality checks, leaves `BrokerClient` and `BrokerErrorCode` unchanged, and `packages/broker/test/in-process-client.test.ts` line 713 alone changes to expect that refusal.
- Item 5 (Part C, Findings 2 and 3 of M4's review): PASS — `apps/madbridge/test/h3-governance.test.tsx` tests `connected: false`, `connected: null`, and confirmed close `reason` (`"Operator confirmed session control."`) without modifying `GovernancePane.tsx` or `session-control.ts`.
- Item 6 (Part D, the walk and the importer check): PASS — `test/phase3a/architecture-phase3a.test.ts` modifies only `findModuleSpecifierImporters`, `moduleReach`, and `runtimeModuleSet` to catch `createRequire` / `node:module` loaders and lazy `import()`, keeping all merge-gate test names and assertions intact and passing at both base and head.
- Item 7 (Part D, the capability record and store): PASS — `packages/protocol/src/capability-record.ts` changes only `capabilityRecordFilename` to read `record.host` and Linux host fields once, reject non-string or empty values with `CapabilityRecordError`, and preserve valid filenames; new tests in `packages/protocol/test/h3-capability-record.test.ts` and `packages/storage/test/h3-capability-store.test.ts` cover B24 items 3–6 using disposable storage roots.
- Item 8 (The cleanup amendment): PASS — `test/phase3b/offline.ts` changes only `closeOfflineBuild`'s closing decision in commit `d81ed2eba02140a012fb7598b1e7a8cf3f223200`, waiting up to 10,000 ms for `closed` before `founderClose` is skipped; `E7/halt-1/362-full-suite.log` confirms the two `dispatch.test.ts` cleanup failures at lines 64 and 124.
- Item 9 (The tests and their breaks): PASS — all tests use disposable `privateFixture()` roots under `userInfo().homedir`, explicit environments, and owned processes; first-session breaks `1c`–`1g`, `2a`–`2b`, `3a`–`3b`, and `4.6a`–`4.6d` are recorded in the build log, and the 7 declined breaks (`1a`, `1b`, `4.1`–`4.5`) are recorded per B15 (first-session logs verified via `E7/delivery/logs-index.txt` per Addendum 1 B2).
- Item 10 (The Founder's breaks): PASS — `E6/patches/` match `E6/logs/<label>/break.diff` (ignoring git `index` abbreviation length), all 356 quoted lines in `E6/break-record.txt` appear in `E6/logs/`, and our replay of all 7 E6 breaks failed at the exact target lines and restored cleanly; `E7/founder-delivery/breaks/` records the first-head breaks.
- Item 11 (The evidence): PASS — `scripts/phase3b/h3-evidence.ts` is unreachable from `cli.ts` and unchanged since `65883f2f`; all 4 JSON excerpts in `docs/verification/phase-3b-h3-evidence.md` match `E2/corrected-2/*.json` with every omission/condensation stated beside each excerpt, all cited SHA-256s match `E2/SHA256.txt` and `E1/first-session/evidence-SHA256.txt`, and all required limitations are stated.
- Item 12 (The full runs, the gates and the load): PASS — second-session baseline (`537-baseline-suite.log`: 2219 pass, 0 fail, 198 files), derived base list (`551-base-test-list.log`: 2197 pass, 190 files), single full run at commit C (`672-full-suite.log`: 2226 pass, 0 fail, 198 files), and closing gates (`706-gate-suite.log`: 2226 pass, 0 fail, 198 files) all passed under load < 2.0 with `bun.lock` unchanged; first-session runs verified via build log and `E7/delivery/logs-index.txt` per Addendum 1 B2.
- Item 13 (No live call by an agent and no key): PASS — no live provider call, surface, production `start`, or external network call (other than `bun install`) occurs; zero real key-shaped strings appear in `repo/`, `E1/`, `E2/`, `E6/`, or `E7/`.
- Item 14 (The evidence against the logs): PASS — build log opening (1839 lines) and first-session part (3625 lines) are immutable at `65883f2f` and `HEAD`; all 228 second-session receipt SHA-256s match `E1/logs/`; 478/480 first-session receipt lines match `E7/delivery/logs-index.txt` (the other 2 lines name a second log/commit SHA); `E1/logs/` covers `488`–`717` minus the 17 accounted-for unused numbers; zero trailing whitespace and zero six-name occurrences in build log and packet.
- Item 15 (The Founder's runs): PASS — `E3` (MacBook, Bun 1.4.2, Node `v26.14.0`, macOS `27.2.1` `26B131`, 0 Hermes) and `E4` (Ubuntu PC, Bun `1.4.1-canary.1`, Node `v22.22.1`, 4 Hermes) both passed `bun install --frozen-lockfile`, `bunx tsc --noEmit`, and bare `bun test` with `2226 pass`, `0 fail` across 198 files, matching `E7/founder-delivery-2/run-20261208T121948Z/b30/`.
- Item 16 (The Founder's check): PASS — `E5/check.txt` (`CHECK_OK`, 1 record, 3 turns, `gpt-6.2-sol`, `effort undefined`, 151 exec calls, 0 six-name text) and `E5/b4.txt` (`B4_OK`, 151 exec inputs, 0 unparsed, 0 barred calls) match `h2-record-check.mjs`, `b4-count.mjs`, and `E5/selftest.txt` (`SELFTEST_OK`, 66 cases); `E7/founder-delivery/record-check.txt` records the first session's 3 records (`gpt-6.2-astra`, `xhigh`, 243 exec calls, `CHECK_OK`, `B4_OK`).
- Item 17 (The description and the reports): PASS — `E1/pr/pr-title.txt` is 1 line (55 chars); `prompt/pr-262-description.md` covers all required deliverables, diffs, tests, breaks, limitations, rulings, and deviations and ends with the three trailers; `E1/pr/h3-report.md` has 0 square brackets and 0 bare `---` lines and supersedes `h3-report-1.md`; `714-prbody-attribution.log` and `715-branch-attribution.log` both passed.
- Item 18 (The deviations): PASS — every deviation listed in `pr-262-description.md` and `h3-report.md` matches the acts, the two builder-prompt rulings, resume message 1, Addendum 1, the second-session prompt, its two resume messages, and the Founder's second note.
- Item 19 (The corrections of the second session): PASS — commit A (`b6cf0593`) wraps escalation/closeStdin/killPgid in `try/catch`, awaits hosts with `Promise.allSettled`, preserves `"live host containment incomplete"` when all failures are incomplete, and guards `signal 0` probes (`pid > 0`, `group > 1`); commit B (`20561e80`) updates `closeActive` for `interrupted`/`closing` to await `closed` via 10 ms `scheduler.wait` under the shared 5,000 ms `AbortController`; commit C (`40e73d58`) updates the packet only; all 7 new tests pass and breaks `5a`–`5f` all fail at their target lines.
- Item 20 (The breaks of the first session made again, and 1a and 1b restated): PASS — breaks `1c`–`1g` were replayed at the corrected `composition.ts` (`622`–`651`), each failing at its target assertion and restoring cleanly; `1a` (`build.ts:766` -> `h3-founder-close.test.ts:11`) and `1b` (`build.ts:619` -> `h3-termination.test.ts:19`) are restated per B15 and match `E6/patches/1a.patch`, `E6/patches/1b.patch`, and `E6/break-record.txt`.
- Item 21 (The second session under the reinstall addendum): PASS — `h3-env-rebuild.sh` and `h3-s2-setup.sh` match Addendum 1 B5 and B6; the second session worked in `/Users/michaeldaley/builds/h3-r1` as `session:codex/3b-h3-r1` (`daley40-lab`), logged from `488`, halted twice (before `488` on unlogged reads; at `494` on missing `~/.bun/bin/bunx` symlink), resumed cleanly after both resume messages, recorded `Darwin arm64`, macOS `27.2.1` `26B131`, and Node `v26.14.0`, and ran its baseline at `65883f2f` before any edit.
- Item 22 (The record of the first session): PASS — all comparisons between `E1/first-session/`, `E1/pr/h3-report-1.md`, `E1/pr/h3-halt-1-report.md`, `E7/delivery/`, `E7/halt-1/`, `E7/founder-delivery/record-check.txt`, and `repo` at `65883f2f` match with 0 differences (`logs/17-check-item22.log`).

## 3. Findings

**SUBSTANTIVE:** none.

**ADVISORY:**
1. **Unexercised `adapter.disconnect()` rejection rethrow** (Item 3, `repo/apps/madbridge/src/tui/live/composition.ts:74-76`): Removing `for (const release of releases) if (release.status === "rejected") throw release.reason;` (attempt `A3`) still passes all 8 tests in `test/phase3b/h3-close-active.test.ts` and `test/phase3b/h3-composition-failures.test.ts` because no test exercises a rejecting `adapter.disconnect()`.
2. **Unexercised `pty_terminate` in `paused` phase** (Item 4, `repo/packages/broker/src/in-process-client.ts:385-386`): Bypassing the `pty_terminate` refusal when `snapshot.phase === "paused"` (attempt `A4`) still passes all 15 tests in `test/phase3b/h3-pty-terminate.test.ts` and `packages/broker/test/in-process-client.test.ts` because `h3-pty-terminate.test.ts` tests `active`, `wrong-session`, and `closed-session` only.
3. **Unexercised post-bound `escalateWedgedHost` throw** (Item 19, `repo/packages/supervisor/src/build.ts:614-617`): Removing the `try/catch` around the second `escalateWedgedHost` call after the outer bound (attempt `A19`) still passes all 8 tests in `packages/supervisor/test/h3-termination.test.ts` because no test exercises a throwing second escalation after the bound.

## 4. What you executed

1. **Folder & target checks** (`logs/01-folder-checks.log`, `logs/02-target-checks.log`, exit `0`).
2. **Gate 1 — Runtime check** (`logs/03-runtime-check.log`, exit `0`):
   - `UPTIME_BEFORE`: `22:05  up 3 days,  1:02, 5 users, load averages: 7.24 4.27 3.47`
   - `START_UTC`: `2026-12-09T03:05:45Z`, `END_UTC`: `2026-12-09T03:05:45Z`
   - `bun`: `/Users/michaeldaley/.bun/bin/bun`, `bunx`: `/Users/michaeldaley/.bun/bin/bunx` (`readlink`: `bun`), SHA-256 `35d20dd0263e5c950194434b925454fdfa9ba6e4467da960410fa05b08a7a5b5`, version `1.4.2`, revision `744846f844374847c902b5e7fd59b4342a51ef99`.
3. **Gate 2 — `bun install --frozen-lockfile`** (`logs/04-bun-install.log`, exit `0`):
   - `UPTIME_BEFORE`: `22:05  up 3 days,  1:02, 5 users, load averages: 6.90 4.25 3.46`
   - `START_UTC`: `2026-12-09T03:05:49Z`, `END_UTC`: `2026-12-09T03:05:50Z`
   - `bun.lock` SHA-256 before and after: `a4456b4e2133404912b477ccf0196e4cfa41aed132f117d5ef85d4a25ce99830`; `packages/founder-act/src/main.ts` mode change restored with `git -C repo checkout -- packages/founder-act/src/main.ts`, leaving `git -C repo status --porcelain` empty.
4. **Gate 3 — `bunx tsc --noEmit`** (`logs/05-tsc.log`, exit `0`):
   - `UPTIME_BEFORE`: `22:05  up 3 days,  1:02, 5 users, load averages: 8.11 4.54 3.57`
   - `START_UTC`: `2026-12-09T03:05:57Z`, `END_UTC`: `2026-12-09T03:05:59Z`, no diagnostics.
5. **Gate 4 — bare `bun test`** (`logs/06-bun-test.log`, exit `1`):
   - `UPTIME_BEFORE`: `22:06  up 3 days,  1:02, 5 users, load averages: 7.62 4.50 3.56`
   - `START_UTC`: `2026-12-09T03:06:02Z`, `END_UTC`: `2026-12-09T03:12:28Z`
   - Counts: `2220 pass`, `6 fail`, `29274 expect() calls`, `Ran 2226 tests across 198 files. [386.10s]`.
   - Not rerun (per gate and load rules). All 6 failures were in `apps/madv-agent/test/model-client.test.ts` (2) and `apps/madv-agent/test/cli.test.ts` (4) due to an ambient session HTTP proxy intercepting `127.0.0.1` (`400: Direct IP access is not allowed`), unrelated to load or H3:

Source: logs/06-bun-test.log
```
6 tests failed:
(fail) proxy-down refusal (design §6) > unreachable proxy ⇒ ProxyRefusedError naming the URL, never a fallback [6.17ms]
(fail) proxy-down refusal (design §6) > runTurn surfaces the refusal instead of writing an assistant event [4.71ms]
(fail) session listing (--resume alone) > lists sessions with event counts and chain integrity [9.24ms]
(fail) scripted prompt end to end (bites a + b + d at CLI level) > one prompt streams deltas live and appends a verifying hash chain [5.61ms]
(fail) proxy-down refusal through the CLI > exit code 5, the refusal names the proxy URL, no assistant fallback [4.64ms]
(fail) a malformed SSE frame is an error, not a reply (D4, end to end) > --prompt exits 6, stderr names the frame, stdout carries no reply summary [4.44ms]

 2220 pass
 6 fail
 29274 expect() calls
Ran 2226 tests across 198 files. [386.10s]
```

6. **Git inspections, grep checks, pin checks, E1/E3/E4 summaries, key check, commit messages** (`logs/07`–`logs/12`, `logs/18`–`logs/20`, `logs/25`, all exit `0`).
7. **Verification scripts for items 10, 11, 14, 16, 22** (`logs/13`–`logs/17`, all exit `0`).
8. **E6 Founder breaks replayed** (`logs/21-e6-breaks.log`, exit `0`; `uptime` logged before each `bun test`).
9. **Deliberate mutations and attempts** (`logs/22-mutations-and-attempts.log`, `logs/23-mutations-extra.log`, `logs/24-mutations-extra2.log`; `uptime` logged before each `bun test`).
10. **Compaction re-reads:** none (session did not compact).

## 5. Mutations, Founder's breaks made again, and attempts

### Founder's E6 breaks made again (`logs/21-e6-breaks.log`)

- **1a** (`test/phase3b/h3-founder-close.test.ts`, load `2.36`): `1 fail` at `h3-founder-close.test.ts:11:34`; restored `build.ts` `6008fbf3...`.
- **1b** (`packages/supervisor/test/h3-termination.test.ts`, load `2.51`): `4 fail` at `h3-termination.test.ts:19:31`; `4 pass`; restored `build.ts` `6008fbf3...`.
- **4.1** (`test/phase3a/architecture-phase3a.test.ts`, load `2.15`): `fail` on `merge gate item 13` at `architecture-phase3a.test.ts:2491:8` (54 pass, 1 fail); restored `doctor.ts` `b67d0468...`.
- **4.2** (`test/phase3a/architecture-phase3a.test.ts`, load `2.45`): `fail` on `no production or harness file imports socket.ts` (`1358:23`) and `merge gate item 15` (`2582:63`) (53 pass, 2 fail); restored `runtime-harness.ts` `785486c5...`.
- **4.3** (`packages/protocol/test/h3-capability-record.test.ts`, load `2.28`): `1 fail` (`Linux records reject a non-enumerable macOS host field`) at `h3-capability-record.test.ts:11:66` (5 pass); restored `capability-record.ts` `cd97e39b...`.
- **4.4** (`packages/protocol/test/h3-capability-record.test.ts`, load `2.28`): `1 fail` (`Mixed Linux and macOS observations make a macOS record stale`) at `h3-capability-record.test.ts:18:78` (5 pass); restored `capability-record.ts` `cd97e39b...`.
- **4.5** (`packages/storage/test/h3-capability-store.test.ts`, load `2.28`): `1 fail` at `h3-capability-store.test.ts:16:113`; restored `capability-store.ts` `d81ba19a...`.

### Deliberate mutations (`logs/22-mutations-and-attempts.log`, `logs/23-mutations-extra.log`, `logs/24-mutations-extra2.log`)

All 24 effective mutations (3 per item for items 2–8 and 19) failed their target assertions and restored cleanly (`STATUS_AFTER: ''`):
- **Item 2:** `M2.1` (omit `ended &&` in `build.ts:605`, 4 fail in `h3-termination.test.ts`); `M2.2` (omit `closeStdin()` in `build.ts:601`, 1 fail in `h3-termination.test.ts`); `M2.3` (omit `terminateGovernedProcesses` in `runtime-broker.ts` `founderClose` passed `h3-founder-close.test.ts` because `openTransport` drains `facts()`, replaced by `M2.3b` which hit wrong `outerBound` in `build.ts`, replaced by `M2.3c` setting `deadline = performance.now() + 100` in `build.ts:566`, 7 fail in `h3-termination.test.ts`).
- **Item 3:** `M3.1` (`// setTimeout` comment in `composition.ts:66`, 2 fail across `tui-writers-stage.test.tsx` and `tui-governance-surfaces.test.tsx`); `M3.2` (`scheduler.wait(7000,` in `composition.ts:67`, 4 fail in `h3-close-active.test.ts`); `M3.3` (omit `state.client?.close()` in `composition.ts:75`, 7 fail across `h3-close-active.test.ts` and `h3-composition-failures.test.ts`).
- **Item 4:** `M4.1` (wrong `detail` in `in-process-client.ts:386`, 2 fail across `h3-pty-terminate.test.ts` and `in-process-client.test.ts`); `M4.2` (wrong `error` in `in-process-client.ts:386`, 2 fail); `M4.3` (allow `pty_terminate` in `closed` phase in `command-legality.ts:216`, 1 fail in `h3-pty-terminate.test.ts`).
- **Item 5:** `M5.1` (omit `{controlWord}` in `GovernancePane.tsx:56`, 2 fail in `h3-governance.test.tsx`); `M5.2` (empty `reason` in `session-control.ts:6`, 1 fail in `h3-governance.test.tsx`); `M5.3` (matched comment line 7, replaced by `M5.3b` changing `"GOVERNANCE | NOT CONNECTED"` to `"GOVERNANCE | OFFLINE"` at `GovernancePane.tsx:55`, 1 fail in `h3-governance.test.tsx`).
- **Item 6:** `M6.1` (namespace import of `node:module` in `doctor.ts`, 1 fail on `merge gate item 13`); `M6.2` (aliased `createRequire` from `module` in `doctor.ts`, 1 fail on `merge gate item 13`); `M6.3` (lazy `import("../../../packages/broker/src/socket.ts")` in `cli.ts`, 3 fail in `architecture-phase3a.test.ts`).
- **Item 7:** `M7.1` (matched `readString` line 248, replaced by `M7.1b` removing `value.length === 0` in `capability-record.ts:456`, 1 fail in `h3-capability-record.test.ts`); `M7.2` (read `record.host` twice in `capability-record.ts:451`, 1 fail); `M7.3` (read `host` fields a second time in `capability-record.ts:459`, 1 fail).
- **Item 8:** `M8.1` (disable `phase === "closing"` in `offline.ts:78`, 2 fail in `dispatch.test.ts`); `M8.2` (shorten `10_000` to `1` in `offline.ts:79`, 2 fail in `dispatch.test.ts`); `M8.3`/`M8.3b` (passed `h3-founder-close.test.ts`/`dispatch.test.ts`, replaced by `M8.3c` omitting `founderClose` in `offline.ts:86` on `dispatch.test.ts`, 1 fail).
- **Item 19:** `M19.1` (`group > 0` in `build.ts:606`, 1 fail in `h3-termination.test.ts`); `M19.2` (unguarded `rollbackProcessAlive(pid)` in `build.ts:605`, 1 fail in `h3-termination.test.ts`); `M19.3` (`closeInFlight = false` in `composition.ts:49`, 2 fail in `h3-close-active.test.ts`).

### Attempts (`logs/22-mutations-and-attempts.log`, `logs/23-mutations-extra.log`)

- **A2** (omit `if (errors.length > 0)` in `build.ts:607`) failed `h3-termination.test.ts` (caught); replaced by **A2b** (omit `if (failures.length === 1) throw failures[0];` in `build.ts:624`), passed all 9 tests in `h3-termination.test.ts` and `h3-founder-close.test.ts`.
- **A3** (`composition.ts:76` disconnect rethrow omitted): passed all 8 tests.
- **A4** (`in-process-client.ts:385` `paused` bypass): passed all 15 tests.
- **A5** (`GovernancePane.tsx:56` hide `controlWord` when `!active`): passed all 3 tests.
- **A6** (`runtime-harness.ts` non-literal `import(sock)`): passed all 55 tests.
- **A7** (`capability-record.ts:444` double read of `record.evaluated_at`): passed all 7 tests.
- **A8** (`offline.ts:79` `20_000` ms deadline): passed all 4 tests.
- **A19** (`build.ts:615` unguarded second `escalateWedgedHost`): passed all 8 tests.

## 6. Checks of items 10, 11, 14, 16, and 22

- **Item 10 (`scratch/check_item10.py`, `logs/13-check-item10.log`):** Compared all 7 `E6/patches/*.patch` with `E6/logs/*/break.diff` (0 mismatches after normalizing git `index` hash abbreviation length 8 vs 7) and checked 356 quoted lines in `E6/break-record.txt` against `E6/logs/` (0 missing).
- **Item 11 (`scratch/check_item11.py`, `logs/14-check-item11.log`):** Checked all 6 SHA-256s and all 19 top-level JSON excerpt fields across the 4 excerpt blocks in `docs/verification/phase-3b-h3-evidence.md` against `E2/corrected-2/*.json`, `E2/SHA256.txt`, and `E1/first-session/evidence-SHA256.txt` (0 missing/mismatched; omissions match each excerpt's note).
- **Item 14 (`scratch/check_item14.py`, `logs/15-check-item14.log`):** Checked 228 second-session log SHA-256 receipts against `E1/logs/` (0 mismatches), 480 first-session receipts against `E7/delivery/logs-index.txt` (478 matched; 2 lines at `3207` and `3258` cite a second log/commit SHA at line end rather than the named log's SHA), log numbering `488`–`717` minus 17 unused (`True`, 213 files), build-log opening/first-session immutability (`True`), and trailing whitespace / six names (`0` in build log and packet).
- **Item 16 (`scratch/check_item16.py`, `logs/16-check-item16.log`):** Extracted all record names, start times, and exec input counts from `E5/check.txt` (`1` record, `2026-12-07T23:07:37.659Z`), `E5/b4.txt` (`151` exec inputs), and `E7/founder-delivery/record-check.txt` (`3` records, `243` exec inputs).
- **Item 22 (`scratch/check_item22.py`, `logs/17-check-item22.log`):** Performed all 12 file, git-tree, commit-list, diff, halt-log, and record-check comparisons (`Total differences: 0`).

## 7. Logs and scratch scripts

- `logs/01-folder-checks.log`: `add763055e30c4bd740a1ccf2ca354b740c3906090e80ca511ec479a74ce0679`
- `logs/02-target-checks.log`: `9d22e04dc6db19549e918c6e4ece022e546205c1a50a7b6be88cc8d72a535881`
- `logs/03-runtime-check.log`: `c9feaaa8051ea9234ee6b151f96dd86fad4815584309633aaa9e7161de0fa165`
- `logs/04-bun-install.log`: `3c0f082d36030df354d764cf82ac144470d4729c17c243eba52852ab3576fe33`
- `logs/05-tsc.log`: `98b81693e807eaf732f4eb800bcb16194bc179979405d90269d5fdac8c674be5`
- `logs/06-bun-test.log`: `970ce87e6340a041f779daefdca1e5cee79312faf754d3d7fd281f0b62455e85`
- `logs/07-git-inspection.log`: `839481c6b89d355ed0cbc4b4342bfa441023c36ae73c1501a24db106aef5f544`
- `logs/08-git-commits-and-greps.log`: `78770348e31a508044d69091aafd8cfc4ff65b68c539e85f98e741b6e025018e`
- `logs/09-modified-diffs.log`: `012d5a8bdc78de2495f3384eef0eb6837da543264344f7fc87731fa213fbc1a0`
- `logs/10-s2-diff.log`: `a463bbd4f2152d05804103078de293737224ca72bf2d2565c8286146662c194a`
- `logs/11-pin-checks.log`: `64d3da2c3fdd86e6787c72b0a1a6ef13a7edd6f0badc9fdc17f3a4948ce041dc`
- `logs/12-e3-e4-summary.log`: `e81cd5e7b11f21e650397f7215e24966500483098227f7932adef70a9`
- `logs/13-check-item10.log`: `a3411143849c61879c3491321651ba2f31aa1901638b46e8baf05a035f38c481`
- `logs/14-check-item11.log`: `828f143c6e69eccec0b5b7e25fb273c049e74c345525749cbe98bbc909f3cbd7`
- `logs/15-check-item14.log`: `2515540312691b2add3be22d609316735e259f909a7d04d9b96d1048cbf1baca`
- `logs/16-check-item16.log`: `a447e5d6c72051bbbe769f832bbfca2b7f3e37ef0434a5c83d7ce59eea8dde2f`
- `logs/17-check-item22.log`: `4048581f90c43d5d562442b0ecb9aeb38c5d876e6d71968064cda1dcb9001612`
- `logs/18-e1-summary.log`: `902fda7c8e9305aab1adacce8b9013af1ced8558cd37b6434aae8161b921e572`
- `logs/19-key-check.log`: `884c2aa3ca4ab5b00831a075f6eaa6ccb3d4109b0d668ca5445e2ca86b22c179`
- `logs/20-e1-s2-breaks.log`: `479b2663d02afbfb104af19ed9bca5b4b21b4218741a6b91427c4bf656e66c81`
- `logs/21-e6-breaks.log`: `03d8a679ddca6d8028995dc11639a3c9afcc4d01d47f3c00fef062049aa0b533`
- `logs/22-mutations-and-attempts.log`: `9680a7fe368bf22231822a681581f88fb29e687ca7bd75dedfe002e54eae460b`
- `logs/23-mutations-extra.log`: `a83ce8cc1853431a5af468fd48ae7978b8c5096f7875c5d5f95dd1a49d80de2a`
- `logs/24-mutations-extra2.log`: `bbd09c0763cb5cece7719ccf5353f1d53d0d628a8e3f890fe49b2153e8b66fba`
- `logs/25-commit-messages.log`: `050ad9804462396df49743a79b84f990ebde13b00315f540dfb6c9fe33d53df8`
- `scratch/check_item10.py`: `e7f86d59835251dfcde55d693a6cd858e3b97bfcd41c8553ae2108a030f15a66`
- `scratch/check_item11.py`: `53a0e062f5c122eca56e369fe48f143785d945c69f92db02100e3ca27ae80ef9`
- `scratch/check_item14.py`: `af6e38cb19dc9af49c464987bafc0b5621cf750ae3106489f829456192297bf2`
- `scratch/check_item16.py`: `fab62d6425e2345d1934ef4019b249bfb737fac365e6c3f80d37537584edaea8`
- `scratch/check_item22.py`: `33746f15fd3804d250026ab8cf4f9d2d7bc4d05fec327a1ba39a6c2a8792a907`
- `scratch/run_e6_breaks.sh`: `b84d37f1d7a38573f48bf5e9e28a9d3ce18dbdf0e53133ff53ad1fd5d26d0428`
- `scratch/run_mutations_extra.sh`: `2752988fad65e31f8d82bbdc476a55de036cb42ce2babf35a04864e5adc61458`
- `scratch/run_mutations.sh`: `0546ffdaf3e1832e33dc150679fd4f21f59a6fada9a1bf2e12fe16a6110d0ca8`

## 8. Anything you could not run or verify, and why

- **First-session logs and transcripts (Addendum 1 B2):** Removed by the MacBook reinstall (Addendum 1 A3); verified via `E7/delivery/logs-index.txt`, `E1/first-session/evidence-SHA256.txt`, `E7/halt-1/`, and `E7/founder-delivery/`. This is a record limitation under Addendum 1 B2, not a finding against the builder.
- **Reviewer's bare `bun test` gate (`logs/06-bun-test.log`):** 6 tests in `apps/madv-agent/test/{model-client,cli}.test.ts` failed because an ambient session HTTP proxy intercepted `http://127.0.0.1:...` (`400: Direct IP access is not allowed`); not rerun per gate rules. Both certification hosts (`E3`, `E4`) passed `2226 pass`, `0 fail` across 198 files at this exact head.
- **GitHub PR state, checks, and Ubuntu certification host:** Not directly queried/executed from this MacBook review session; verified from `E4/` and `E7/founder-delivery-2/run-20261208T121948Z/`.

## 9. Disagreements between this prompt and the acts

none
