# Tier-2 Review: Phase 3B M6 Certification Candidate (`MADVenturesLLC/madventures-tui#264`)

## 1. Identity and head

- **Reviewer-Id:** `antigravity`
- **Role-Id:** `reviewer`
- **Reviewed SHA:** `71576fb428c0d50fb0ca4b024adcc42c7f91331f`
- **Checkout HEAD:** `71576fb428c0d50fb0ca4b024adcc42c7f91331f` (detached, branch `build/3b-m6-r1`, 10 commits on binding base `998bf121e7b83aeca6ed9c84618ccc632760dc82`, `main` at `b8e39d52dcf85839332acfc612ebe8e6dcc109e5`)
- **Harness:** Antigravity
- **Model:** Gemini 4 Hydrogen (Medium)
- **Active workspaces (as shown by harness):**
  - `/Users/michaeldaley`
  - `/Users/michaeldaley/MADVenturesOPs`
  - `/Users/michaeldaley/builds/review-m6-r1`
- **Declaration:** I read nothing outside `/Users/michaeldaley/builds/review-m6-r1` and wrote nothing outside it except `/Users/michaeldaley/builds/review-m6-r1.md` and what `bun install` and `bun test` write to Bun's cache and their own temporary folders. I did not write, plan, or direct any part of this work, and this session saw no material of it before the review prompt.
- **Host:** macOS 27.2.1 (build `26B131`), Darwin `arm64`, Node.js `v26.14.0`, Bun `1.4.2` (`744846f844374847c902b5e7fd59b4342a51ef99`, `/Users/michaeldaley/.bun/bin/bun`, SHA-256 `35d20dd0263e5c950194434b925454fdfa9ba6e4467da960410fa05b08a7a5b5`).
- **Folder checks:** All SHA-256 manifests (`prompt/SHA256.txt`, `E1/builder-files.sha256`, `E1/prompt-SHA256.txt`, `E2/SHA256.txt`, `E3/MANIFEST.sha256`, `E4/MANIFEST.sha256`, `E5/MANIFEST.sha256`, `E6/SHA256.txt`, `E7/SHA256.txt`) passed (`logs/001-folder-checks.log`), and manifest completeness matched (`logs/002-completeness-and-target.log`). Applying `prompt/spec-host-facts-branch.patch` to a copy of `2026-08-12-phase-3a-runtime-foundation-design.md` produced `scratch/phase-3a-design-patched.md` with SHA-256 `80a7a829c725468de42614376615af9f6c8cd76204f362af247dec86a8e9045c` (`logs/003-authority-and-patch.log`). All embedded scripts and configs in `prompt/m6-deliver.sh` and `prompt/m6-deliver-2.sh` matched their expected SHA-256 digests (`logs/004-embedded-sha256.log`).
- **Order of reading:** Items 1 to 16, 19, and 20, and the code/log/evidence parts of items 17 and 18, were reviewed before reading `prompt/pr-264-description.md`, `E1/pr/m6-report.md`, and `E1/pr/m6-halt-1-report.md` through `m6-halt-4-report.md`, which were read starting at `2026-12-14T16:34:42Z` (`logs/034-reports-check.log`).
Correction 1: this report replaces the report of SHA-256 6f8cac6aa1ee35de7060cd711303b1de9d4a2ea77d511a382f1a8636810fc39a; it changes only section 5's quotes, section 7 and this line, under the Founder's correction 1.

## 2. Verdict

**PASS**

- Item 1 (Scope and attribution): PASS — Exactly the 30 paths allowed by `DEC-20261210-01` B29, `DEC-20261212-01` B4, Addendum 3 B1, and Addendum 4 B1 changed across the 10 commits in B26 order; all immutable paths are untouched; all 10 commits have author `daley40-lab`, lines <= 72 chars, and exact trailers (`logs/009-git-scope-and-commits.log`, `logs/016-commit-messages-check.log`).
- Item 2 (Part A, closeActive waits for every host): PASS — `closeActive` settles all host fact streams via `Promise.allSettled` under the 5,000 ms `AbortController`, waits for `closed` after settling on `closeInFlight`, releases adapters, client, and ledger in `finally`, rethrows single/aggregated errors, leaves `composeLiveSession` unchanged, passes H3 tests, and catches break 1a and 3 mutations (`logs/022-break-1a.log`, `logs/025-item2-mutations.log`).
- Item 3 (Part B, a failed fact stream is an error): PASS — `terminateLiveGovernedProcesses` records stream rejections into `errors`, rejects leaving durable `session_closing`, keeps `"live host containment incomplete"` at the outer bound, keeps `closeStdin`, and catches break 2a (in both `m6-termination.test.ts` and `malformed-host.test.ts:15`) and 3 mutations (`logs/023-break-2a.log`, `logs/026-item3-mutations.log`).
- Item 4 (Addendum 3): PASS — `test/phase3b/malformed-host.test.ts` changes only at line 15 plus `session_closing`/`session_closed` assertions; `test/phase3b/malformed-observation.ts` changes only as B1 item 2 permits using `brokerPrototype.interrupt` wrapper (`interruptionSettled`); bare `bun test` ran before R2 commit (`E1/logs/273-addendum-3-suite.log`, 2229 pass, 0 fail, 200 files).
- Item 5 (Part C, the iterator's close is requested at the bound): PASS — `terminateLiveGovernedProcesses` retains `facts` from `host.handle.facts()`, invokes `facts?.return?.().catch(() => {})` at the bound without awaiting it, keeps the single computed call at line 465 and pin at `test/phase3a/harness-separation.test.ts:30` (`210ba11211e152c6de15ba6210e3a39a464e1e2166072fa6f697de18b989854f`), and catches break 3a and 3 mutations (`logs/024-break-3a.log`, `logs/027-item5-mutations.log`, `logs/028-item5-mutation3.log`).
- Item 6 (Part D, the findings B6 carries): PASS — Four dedicated tests in `test/phase3b/m6-findings.test.ts` guard all four carried findings; the repeated B24 item 1 check ran in `E1/logs/158..211`; all 4 mutations fail at their target assertions (`logs/029-item6-mutations.log`).
- Item 7 (The one bound, no import and no timer word): PASS — `composition.ts` keeps its single 5,000 ms bound and 10 ms `scheduler.wait` polls, gains no import, no file under `apps/madbridge/src/tui/` names the five timer words or animation modules, `tui-writers-stage.test.tsx` and `tui-governance-surfaces.test.tsx` pass and catch both planted mutations (`logs/030-item7-mutations.log`), and `test/phase3b/h3-composition-child.ts` is the sole `mock.module` file (`logs/011-git-grep-clean.log`).
- Item 8 (Part E, the candidate's start): PASS — `apps/madbridge/src/commands/start.ts` replaces the 28-line placeholder with the certified composition, validates arguments, folders, `observeHostFacts`, executable digest, and capability record `cli_version` before `composeLiveSession`, presents via `apps/madbridge/src/tui/live/present.tsx` after the health barrier, updates `cli.ts:59`, cites Phase 3B design §3 rows 1–2 and §5 in the candidate commit message, and catches 3 mutations within B27 (`logs/031-item8-mutations.log`, `logs/032-item8-mutation2.log`).
- Item 9 (The reader of the host's facts): PASS — `apps/madbridge/src/commands/host-facts.ts` holds `observeHostFacts`, `parseOsRelease`, and `HostFactError` and nothing else, matches `DEC-20261212-01` B2–B5, leaves the design file unchanged, and catches 3 mutations within B27 (`logs/033-item9-mutations.log`).
- Item 10 (The tests of A15 item 7 and of B28 item 5): PASS — All changed gate tests in `architecture-phase3a.test.ts`, `cli-gate.test.ts`, `cli.test.ts`, and `m4-findings.test.tsx` match B25 item 3 and B29 item 3 (`logs/018-existing-test-diffs.log`), and `test/phase3b/m6-start-inputs.test.ts` covers every fail-closed input case before `runPurePreflight`.
- Item 11 (What may run): PASS — No test, gate, script, or command runs `start` past `runPurePreflight` or probes a real surface executable; `scripts/phase3b/m6-evidence.ts` calls none of `composeLiveSession`, `runPurePreflight`, `runLiveTransactionalBuild`, or `startCommand`; `/usr/bin/sw_vers` runs only through `observeHostFacts` on `darwin`.
- Item 12 (Addendum 4): PASS — `test/phase3a/evidence-pipeline.test.ts:935` is updated in its own commit `769e86d3b66e3b939f7036d8c00a53c755448957` after the candidate commit; `start.ts` is the only new production caller; `E1/logs/464-rollback-measurement.log` records 20 consecutive runs of `exit-causes.test.ts` with 0/20 failures; B6 carries the rollback race to M7.
- Item 13 (The tests and their breaks): PASS — All new tests use stand-ins and disposable roots (`privateFixture`, `offlineStart`), all 15 breaks (`1a`, `2a`, `3a`, `4.1`–`4.4`, `5a`–`5h`) failed at assertions and were restored, and 0 breaks were declined.
- Item 14 (The evidence): PASS — `scripts/phase3b/m6-evidence.ts` is unreachable from `cli.ts`, and `scratch/check_item14.py` (`logs/012-check-item14.log`) verified every SHA-256, field, value, condensation, and limitation in `docs/verification/phase-3b-m6-evidence.md` against `E2/`.
- Item 15 (The full runs, the gates and the load): PASS — Builder baseline (`E1/logs/028`: 2226 pass, 0 fail, 198 files), Addendum 3 bare run (`E1/logs/273`: 2229 pass, 0 fail, 200 files), candidate full run (`E1/logs/436`: 2262 pass, 2 fail, 204 files), amended full run (`E1/logs/472`: 2264 pass, 0 fail, 204 files), and final gates (`E1/logs/505`–`512`: 2264 pass, 0 fail, 204 files) all match; `bun.lock` is unchanged (`a4456b4e2133404912b477ccf0196e4cfa41aed132f117d5ef85d4a25ce99830`) and `bunx tsc --noEmit` is clean. Reviewer's own bare `bun test` (`logs/008-gate-test.log`) ended 2258 pass / 6 fail across 204 files due to the Antigravity harness HTTP proxy on `127.0.0.1` in unchanged `apps/madv-agent/test/model-client.test.ts` and `apps/madv-agent/test/cli.test.ts` (same environment failure recorded in `DEC-20261210-01` A11/A12/B5).
- Item 16 (No live call and no key): PASS — No live call, real surface probe, or real key; `logs/017-key-scan.log` scanned 1,485 files across `repo/`, `E1/`, `E2/`, `E5/`, `E6/`, and `E7/` and found 333 matches across 26 benign repository literals/filenames/test fixtures.
- Item 17 (The evidence against the logs): PASS — `scratch/check_item17.py` (`logs/019-check-item17.log`) confirmed 0 trailing-whitespace lines, 0 forbidden 6 names, 426 E1 logs with the exact 97 missing numbers, and 610 `(log, sha256)` pairs in `docs/verification/phase-3b-m6-build-log.md` with 0 mismatches.
- Item 18 (The halts and the resumptions): PASS — All 4 halts were upheld by resume messages; `scratch/check_item18.py` (`logs/013-check-item18.log`) verified all logs, halt reports, and `logs-index.txt` entries in `E7/halt-1/` through `E7/halt-4/` match `E1/` byte for byte.
- Item 19 (The Founder's runs): PASS — `E3/` (MacBook, 398.58s, Bun 1.4.2) and `E4/` (Ubuntu, 323.58s, Bun 1.4.1) each passed `bun install --frozen-lockfile`, `bunx tsc --noEmit`, and bare `bun test` with 2264 pass, 0 fail, and 0 skipped/todo across 204 files (`logs/020-check-e1-e3-e4.log`).
- Item 20 (The Founder's check and his delivery command): PASS — `scratch/check_item20.py` (`logs/014-check-item20.log`) verified `E5/check.txt` (`CHECK_OK`, 1 record, 6 turns `gpt-6.2-sol`/`high`, 304 exec calls), `E5/b4.txt` (`B4_OK`, 304 parsed, 0 unparsed, 0 forbidden), `E5/selftest.txt` (`SELFTEST_OK`, 66/66), `E5/governed-config.txt` matching Addendum 5 B1 (`7c3b7e2a863ec3b423de16251a00d7d41a81bdfa56e1bb56ef88e2ae86ec3a78`), `E6/` recording version 1's stop at check 1d, and `E7/founder-delivery/run-20261214T132541Z/` matching `E5/`, `E3/`, `E4/`, `E1/`, and the head.
- Item 21 (The description and the reports): PASS — `E1/pr/pr-title.txt` is 1 line / 36 bytes (`<= 72`), `E1/pr/m6-report.md` has 0 `[` and 0 `---` lines, `prompt/pr-264-description.md` ends with the 3 trailers and matches `E1/pr/pr-body.md`, and both attribution checks (`E1/logs/520`, `E1/logs/521`) passed at the head.
- Item 22 (The deviations the description and the reports list): PASS — All deviations (4 halts, `DEC-20261212-01`, Addenda 3 and 4, log 215/resume-2 rule, interrupted+repeated B24.1 check, R4 and R6 corrections, B16 standing rulings) match the acts and logs, with no unlisted deviation.

## 3. Findings

1. **Finding 1 (ADVISORY, Item 2):** `apps/madbridge/src/tui/live/composition.ts` line 77 (`if (failures.length > 1) throw new AggregateError(failures, "host fact drains failed");`). Dropping `AggregateError` in favor of `throw failures[0]` when multiple hosts reject (Attempt 2.A) still passes all 8 tests in `test/phase3b/m6-close-active.test.ts` and `test/phase3b/h3-close-active.test.ts` because no test exercises simultaneous rejection of two host fact streams. No breach of `DEC-20261210-01` B21 (which requires a rejection whose form the build log names).
2. **Finding 2 (ADVISORY, Item 3):** `packages/supervisor/src/build.ts` lines 606–607. Swapping `attempt(() => host.handle.closeStdin());` after `if (bypassed) killGroup();` (Attempt 3.A) passes all 12 tests across `m6-termination.test.ts`, `malformed-host.test.ts`, `h3-termination.test.ts`, and `h3-founder-close.test.ts`. No breach of `DEC-20261210-01` B22.
3. **Finding 3 (ADVISORY, Item 5):** `packages/supervisor/src/build.ts` line 621. Removing `.catch(() => {})` on `facts?.return?.()` (Attempt 5.A) passes `m6-iterator-close.test.ts` and `harness-separation.test.ts` because no test rejects the promise returned by `return()` at the bound. No breach of `DEC-20261210-01` B23.
4. **Finding 4 (ADVISORY, Item 6):** `packages/supervisor/src/build.ts` lines 625–626. Swallowing the error in `catch { /* swallowed */ }` around the second `escalateWedgedHost` call without `errors.push(error)` (Attempt 6.A) passes `m6-findings.test.ts` because `throw incomplete` immediately follows `killGroup()`. No breach of `DEC-20261210-01` B24 item 3.
5. **Finding 5 (ADVISORY, Item 8):** `apps/madbridge/src/commands/start.ts` line 84. Adding a fallback `?? ambient.MADV_ALT_STORAGE` to `storageRootOverride` (Attempt 8.A) passes all 70 tests across `m6-start-inputs.test.ts`, `m4-findings.test.tsx`, `cli-gate.test.ts`, and `cli.test.ts` because `MADV_ALT_STORAGE` is unset in those tests. No breach of `DEC-20261210-01` B25 item 1.
6. **Finding 6 (ADVISORY, Item 9):** `apps/madbridge/src/commands/host-facts.ts` line 46. Defaulting a missing `SHELL` (`environment.SHELL ?? "/bin/zsh"`) instead of throwing `HostFactError("shell")` (Attempt 9.A) passes all 29 tests in `m6-host-facts.test.ts` and `m6-start-inputs.test.ts` because `m6-start-inputs.test.ts` tests missing `TERM` only and `m6-host-facts.test.ts` always supplies both `TERM` and `SHELL`. No breach of `DEC-20261212-01` B2 item 6 or B5.

## 4. What you executed

- Folder & manifest checks (`logs/001-folder-checks.log`, `logs/002-completeness-and-target.log`, `logs/003-authority-and-patch.log`, `logs/004-embedded-sha256.log`): exit 0.
- Git scope, diff, grep, pin, and commit-message checks (`logs/009-git-scope-and-commits.log`, `logs/010-git-grep-and-pins.log`, `logs/011-git-grep-clean.log`, `logs/016-commit-messages-check.log`, `logs/017-key-scan.log`, `logs/018-existing-test-diffs.log`, `logs/020-check-e1-e3-e4.log`, `logs/021-test-inventory-compare.log`, `logs/034-reports-check.log`): exit 0.
- Python verification scripts (`logs/012-check-item14.log`, `logs/013-check-item18.log`, `logs/014-check-item20.log`, `logs/015-check-e7-final.log`, `logs/019-check-item17.log`): exit 0.
- B31 gates at the head:
  - Runtime check (`logs/005-gate-runtime.log`): uptime `1.51`, start `2026-12-14T16:21:51Z`, end `2026-12-14T16:21:52Z`, exit 0.
  - `bun install --frozen-lockfile` (`logs/006-gate-install.log`): uptime `1.71`, start `2026-12-14T16:21:58Z`, end `2026-12-14T16:21:58Z`, exit 0 (`bun.lock` unchanged at `a4456b4e2133404912b477ccf0196e4cfa41aed132f117d5ef85d4a25ce99830`; `packages/founder-act/src/main.ts` restored with `git checkout`).
  - `bunx tsc --noEmit` (`logs/007-gate-typecheck.log`): uptime `1.57`, start `2026-12-14T16:22:02Z`, end `2026-12-14T16:22:04Z`, exit 0 (no output).
  - Bare `bun test` (`logs/008-gate-test.log`): uptime `1.53`, start `2026-12-14T16:22:08Z`, end `2026-12-14T16:28:46Z`, exit 1 — 2258 pass, 6 fail, 29354 `expect()` calls, 204 files (`[398.69s]`). Not rerun. The 6 failures are in `apps/madv-agent/test/model-client.test.ts` (2 tests) and `apps/madv-agent/test/cli.test.ts` (4 tests), unchanged in M6, caused by the Antigravity harness HTTP proxy on `127.0.0.1` (same environment failure recorded in `DEC-20261210-01` A11/A12/B5).
- Break replays (`logs/022`–`024`), deliberate mutations (`logs/025`–`033`), and attempts (`logs/025`–`029`, `031`, `033`): every Bun run logged `uptime` (all `< 2.0`, ranging `0.93` to `1.98`) before execution, ran in the foreground one at a time, and restored `repo/` cleanly.
- Compaction re-reads: none (no compaction occurred).
- Correction 1 verification: ran `shasum -a 256 prompt/review-prompt-m6-antigravity-r1.md` (`61e5a6684ba5f7f6b595ca8d7cbf839097f4f9c6d0a8d49c7576af3bac351e42`, matching `prompt/SHA256.txt`) and `shasum -a 256 logs/* scratch/*` (output to neither `logs/` nor `scratch/`).

## 5. Mutations, builder's breaks made again, and attempts

### Builder's breaks made again

- **Break 1a** (`logs/022-break-1a.log`): `B27` note: `m6-close-active.test.ts` calls `closeActive` directly with stand-ins and never calls `start`; any run of `start` ends fail-closed before `runPurePreflight`. Failed `test/phase3b/m6-close-active.test.ts:7:41` (`beforePeerSettled` included adapter/client/ledger releases), matching `E1/logs/072-break-1a-test.log`. Restored `composition.ts` to `b3db5116edbbc4ab1730fca70dd9bd14d74f40fd4ad290000c7da9b4dd759056`.

Source: logs/022-break-1a.log
```diff
diff --git a/apps/madbridge/src/tui/live/composition.ts b/apps/madbridge/src/tui/live/composition.ts
index d1ebb7f..63fc02c 100644
--- a/apps/madbridge/src/tui/live/composition.ts
+++ b/apps/madbridge/src/tui/live/composition.ts
@@ -51,7 +51,7 @@ export async function closeActive(state: PartialBuildState): Promise<void> {
     } finally {
       const controller = new AbortController();
       try {
-        const drained = Promise.allSettled(state.hosts.map(async host => {
+        const drained = Promise.all(state.hosts.map(async host => {
           for await (const _ of host.handle.facts()) { /* Drain until the host finishes. */ }
         }));
         let waitingForClosed = false;
```

- **Break 2a** (`logs/023-break-2a.log`): `B27` note: `m6-termination.test.ts` and `malformed-host.test.ts` do not call `start`; `terminateLiveGovernedProcesses` is never reached before `runPurePreflight`. Failed `m6-termination.test.ts:6:28`, `m6-termination.test.ts:13:28`, and `malformed-host.test.ts:15:31` (`Expected: "closing"`, `Received: "closed"`), matching `E1/logs/282-break-2a-test.log`. Restored `build.ts` to `210ba11211e152c6de15ba6210e3a39a464e1e2166072fa6f697de18b989854f`.

Source: logs/023-break-2a.log
```diff
diff --git a/packages/supervisor/src/build.ts b/packages/supervisor/src/build.ts
index 9537be4..7c77be7 100644
--- a/packages/supervisor/src/build.ts
+++ b/packages/supervisor/src/build.ts
@@ -590,10 +590,7 @@ export async function terminateLiveGovernedProcesses(
       }
     };
     // A failed pump is terminal too. Neither stream outcome proves PID absence.
-    void drain().then(() => { ended = true; }, error => {
-      errors.push(error);
-      ended = true;
-    });
+    void drain().then(() => { ended = true; }, () => { ended = true; });
     const pgid = child?.pgid ?? 0;
     let delegated = false;
     try {
```

- **Break 3a** (`logs/024-break-3a.log`): `B27` note: `m6-iterator-close.test.ts` does not call `start`; `terminateLiveGovernedProcesses` is never reached before `runPurePreflight`. Failed `test/phase3b/m6-iterator-close.test.ts:9:35` (`Expected length: 1`, `Received length: 0`), matching `E1/logs/295-break-3a-test.log`. Restored `build.ts` to `210ba11211e152c6de15ba6210e3a39a464e1e2166072fa6f697de18b989854f`.

Source: logs/024-break-3a.log
```diff
diff --git a/packages/supervisor/src/build.ts b/packages/supervisor/src/build.ts
index 9537be4..c85ea5a 100644
--- a/packages/supervisor/src/build.ts
+++ b/packages/supervisor/src/build.ts
@@ -616,11 +616,6 @@ export async function terminateLiveGovernedProcesses(
     }
     // A delegated ladder that exhausted its completion bound permits bypass.
     bypassed = true;
-    if (!ended) {
-      // A pending read can delay the generator's return beyond containment.
-      try { void facts?.return?.().catch(() => {}); }
-      catch { /* Preserve the containment error at the bound. */ }
-    }
     if (delegated) {
       try { await escalateWedgedHost(host.handle, pgid, host.hostPid); }
       catch (error) { errors.push(error); }
```

### Deliberate mutations and attempts

- **Item 2 (`logs/025-item2-mutations.log`):**
  - Mutation 2.1 (only drain first host): failed `m6-close-active.test.ts:7:41`.

Source: logs/025-item2-mutations.log
```diff
diff --git a/apps/madbridge/src/tui/live/composition.ts b/apps/madbridge/src/tui/live/composition.ts
index d1ebb7f..80fc83f 100644
--- a/apps/madbridge/src/tui/live/composition.ts
+++ b/apps/madbridge/src/tui/live/composition.ts
@@ -51,7 +51,7 @@ export async function closeActive(state: PartialBuildState): Promise<void> {
     } finally {
       const controller = new AbortController();
       try {
-        const drained = Promise.allSettled(state.hosts.map(async host => {
+        const drained = Promise.allSettled(state.hosts.slice(0, 1).map(async host => {
           for await (const _ of host.handle.facts()) { /* Drain until the host finishes. */ }
         }));
         let waitingForClosed = false;
```

  - Mutation 2.2 (release client before adapters): failed `m6-close-active.test.ts:8:29`.

Source: logs/025-item2-mutations.log
```diff
diff --git a/apps/madbridge/src/tui/live/composition.ts b/apps/madbridge/src/tui/live/composition.ts
index d1ebb7f..fd3ad82 100644
--- a/apps/madbridge/src/tui/live/composition.ts
+++ b/apps/madbridge/src/tui/live/composition.ts
@@ -78,8 +78,11 @@ export async function closeActive(state: PartialBuildState): Promise<void> {
       } finally { controller.abort(); }
     }
   } finally {
-    const releases = await Promise.allSettled(state.adapters.map(async adapter => adapter.disconnect()));
-    try { await state.client?.close(); } finally { state.ledger?.close(); }
+    let releases: PromiseSettledResult<void>[] = [];
+    try { await state.client?.close(); } finally {
+      releases = await Promise.allSettled(state.adapters.map(async adapter => adapter.disconnect()));
+      state.ledger?.close();
+    }
     for (const release of releases) if (release.status === "rejected") throw release.reason;
   }
 }
```

  - Mutation 2.3 (shorten outer bound to 10 ms): failed `h3-close-active.test.ts:38:29` and `56:44`.

Source: logs/025-item2-mutations.log
```diff
diff --git a/apps/madbridge/src/tui/live/composition.ts b/apps/madbridge/src/tui/live/composition.ts
index d1ebb7f..7406ba1 100644
--- a/apps/madbridge/src/tui/live/composition.ts
+++ b/apps/madbridge/src/tui/live/composition.ts
@@ -64,7 +64,7 @@ export async function closeActive(state: PartialBuildState): Promise<void> {
           }
         };
         // HOST_DEADLINES_MS.outerBound in packages/pty-host/src/signals.ts.
-        const deadline = scheduler.wait(5000, { signal: controller.signal }).then(() => {
+        const deadline = scheduler.wait(10, { signal: controller.signal }).then(() => {
           throw new Error(waitingForClosed ? "session close deadline" : "host fact drain deadline");
         });
         const completed = closeInFlight ? drained.then(async results => {
```

  - Attempt 2.A (drop `AggregateError` when `failures.length > 1`): passed 8/8 across `h3-close-active.test.ts` and `m6-close-active.test.ts` (Finding 1).

Source: logs/025-item2-mutations.log
```diff
diff --git a/apps/madbridge/src/tui/live/composition.ts b/apps/madbridge/src/tui/live/composition.ts
index d1ebb7f..f03e259 100644
--- a/apps/madbridge/src/tui/live/composition.ts
+++ b/apps/madbridge/src/tui/live/composition.ts
@@ -73,8 +73,7 @@ export async function closeActive(state: PartialBuildState): Promise<void> {
         }) : drained;
         const results = await Promise.race([completed, deadline]);
         const failures = results.flatMap(result => result.status === "rejected" ? [result.reason] : []);
-        if (failures.length === 1) throw failures[0];
-        if (failures.length > 1) throw new AggregateError(failures, "host fact drains failed");
+        if (failures.length >= 1) throw failures[0];
       } finally { controller.abort(); }
     }
   } finally {
```

- **Item 3 (`logs/026-item3-mutations.log`):**
  - Mutation 3.1 (suppress throwing `errors` in `terminateLiveGovernedProcesses`): failed `m6-termination.test.ts:6:28`, `13:28`, and `malformed-host.test.ts:15:31`.

Source: logs/026-item3-mutations.log
```diff
diff --git a/packages/supervisor/src/build.ts b/packages/supervisor/src/build.ts
index 9537be4..d9f4fd0 100644
--- a/packages/supervisor/src/build.ts
+++ b/packages/supervisor/src/build.ts
@@ -609,7 +609,7 @@ export async function terminateLiveGovernedProcesses(
     while (performance.now() < deadline) {
       if (ended && [...pids].every(pid => !(pid > 0 && rollbackProcessAlive(pid)))
         && [...groups].every(group => !(group > 1 && rollbackProcessAlive(-group)))) {
-        if (errors.length > 0) throw new AggregateError(errors, "live host containment failed");
+        /* suppressed errors */
         return;
       }
       await Bun.sleep(Math.min(10, Math.max(1, deadline - performance.now())));
```

  - Mutation 3.2 (alter `"live host containment incomplete"` message): failed 4 tests in `h3-termination.test.ts`.

Source: logs/026-item3-mutations.log
```diff
diff --git a/packages/supervisor/src/build.ts b/packages/supervisor/src/build.ts
index 9537be4..5db308a 100644
--- a/packages/supervisor/src/build.ts
+++ b/packages/supervisor/src/build.ts
@@ -564,7 +564,7 @@ export async function terminateLiveGovernedProcesses(
   children: readonly BuildChildResource[],
 ): Promise<void> {
   const deadline = performance.now() + HOST_DEADLINES_MS.outerBound;
-  const incomplete = new Error("live host containment incomplete");
+  const incomplete = new Error("live host containment altered");
   const results = await Promise.allSettled(hosts.map(async host => {
     const errors: unknown[] = [];
     const attempt = (action: () => void): void => {
```

  - Mutation 3.3 (remove `closeStdin` after first escalation): failed `h3-termination.test.ts:52:25`.

Source: logs/026-item3-mutations.log
```diff
diff --git a/packages/supervisor/src/build.ts b/packages/supervisor/src/build.ts
index 9537be4..e43177b 100644
--- a/packages/supervisor/src/build.ts
+++ b/packages/supervisor/src/build.ts
@@ -603,7 +603,7 @@ export async function terminateLiveGovernedProcesses(
       errors.push(error);
     }
     bypassed = !delegated;
-    attempt(() => host.handle.closeStdin());
+    /* removed closeStdin */
     if (bypassed) killGroup();
 
     while (performance.now() < deadline) {
```

  - Attempt 3.A (swap `closeStdin` after `killGroup`): passed 12/12 across 4 files (Finding 2).

Source: logs/026-item3-mutations.log
```diff
diff --git a/packages/supervisor/src/build.ts b/packages/supervisor/src/build.ts
index 9537be4..42c6c41 100644
--- a/packages/supervisor/src/build.ts
+++ b/packages/supervisor/src/build.ts
@@ -603,8 +603,8 @@ export async function terminateLiveGovernedProcesses(
       errors.push(error);
     }
     bypassed = !delegated;
-    attempt(() => host.handle.closeStdin());
     if (bypassed) killGroup();
+    attempt(() => host.handle.closeStdin());
 
     while (performance.now() < deadline) {
       if (ended && [...pids].every(pid => !(pid > 0 && rollbackProcessAlive(pid)))
```

- **Item 5 (`logs/027-item5-mutations.log`, `logs/028-item5-mutation3.log`):**
  - Mutation 5.1 (await `facts?.return?.()` at bound): failed `m6-iterator-close.test.ts:7:31` (`Received: "ceiling"`).

Source: logs/027-item5-mutations.log
```diff
diff --git a/packages/supervisor/src/build.ts b/packages/supervisor/src/build.ts
index 9537be4..03e0a38 100644
--- a/packages/supervisor/src/build.ts
+++ b/packages/supervisor/src/build.ts
@@ -618,7 +618,7 @@ export async function terminateLiveGovernedProcesses(
     bypassed = true;
     if (!ended) {
       // A pending read can delay the generator's return beyond containment.
-      try { void facts?.return?.().catch(() => {}); }
+      try { await facts?.return?.().catch(() => {}); }
       catch { /* Preserve the containment error at the bound. */ }
     }
     if (delegated) {
```

  - Mutation 5.2 (element access `(facts as any)?.["return"]?.()`): failed `harness-separation.test.ts:271:84`.

Source: logs/027-item5-mutations.log
```diff
diff --git a/packages/supervisor/src/build.ts b/packages/supervisor/src/build.ts
index 9537be4..b3cdf0c 100644
--- a/packages/supervisor/src/build.ts
+++ b/packages/supervisor/src/build.ts
@@ -618,7 +618,7 @@ export async function terminateLiveGovernedProcesses(
     bypassed = true;
     if (!ended) {
       // A pending read can delay the generator's return beyond containment.
-      try { void facts?.return?.().catch(() => {}); }
+      try { void (facts as any)?.["return"]?.().catch(() => {}); }
       catch { /* Preserve the containment error at the bound. */ }
     }
     if (delegated) {
```

  - Mutation 5.3 (invert `if (!ended)` to `if (ended)`): failed `m6-iterator-close.test.ts:9:35`.

Source: logs/028-item5-mutation3.log
```diff
diff --git a/packages/supervisor/src/build.ts b/packages/supervisor/src/build.ts
index 9537be4..420b82a 100644
--- a/packages/supervisor/src/build.ts
+++ b/packages/supervisor/src/build.ts
@@ -616,7 +616,7 @@ export async function terminateLiveGovernedProcesses(
     }
     // A delegated ladder that exhausted its completion bound permits bypass.
     bypassed = true;
-    if (!ended) {
+    if (ended) {
       // A pending read can delay the generator's return beyond containment.
       try { void facts?.return?.().catch(() => {}); }
       catch { /* Preserve the containment error at the bound. */ }
```

  - Attempt 5.A (remove `.catch(() => {})` on `facts?.return?.()`): passed `m6-iterator-close.test.ts` (Finding 3).

Source: logs/027-item5-mutations.log
```diff
diff --git a/packages/supervisor/src/build.ts b/packages/supervisor/src/build.ts
index 9537be4..bd2a178 100644
--- a/packages/supervisor/src/build.ts
+++ b/packages/supervisor/src/build.ts
@@ -618,7 +618,7 @@ export async function terminateLiveGovernedProcesses(
     bypassed = true;
     if (!ended) {
       // A pending read can delay the generator's return beyond containment.
-      try { void facts?.return?.().catch(() => {}); }
+      try { void facts?.return?.(); }
       catch { /* Preserve the containment error at the bound. */ }
     }
     if (delegated) {
```

- **Item 6 (`logs/029-item6-mutations.log`):**
  - Mutation 6.1 (remove `if (bypassed) killGroup();` on late `launched`): failed `m6-findings.test.ts:8:24`.

Source: logs/029-item6-mutations.log
```diff
diff --git a/packages/supervisor/src/build.ts b/packages/supervisor/src/build.ts
index 9537be4..911a242 100644
--- a/packages/supervisor/src/build.ts
+++ b/packages/supervisor/src/build.ts
@@ -586,7 +586,7 @@ export async function terminateLiveGovernedProcesses(
         if (fact.kind !== "launched") continue;
         pids.add(fact.childPid);
         groups.add(fact.pgid);
-        if (bypassed) killGroup();
+        /* removed killGroup */
       }
     };
     // A failed pump is terminal too. Neither stream outcome proves PID absence.
```

  - Mutation 6.2 (remove rethrow of rejected `adapter.disconnect()`): failed `m6-findings.test.ts:14:26`.

Source: logs/029-item6-mutations.log
```diff
diff --git a/apps/madbridge/src/tui/live/composition.ts b/apps/madbridge/src/tui/live/composition.ts
index d1ebb7f..14aba10 100644
--- a/apps/madbridge/src/tui/live/composition.ts
+++ b/apps/madbridge/src/tui/live/composition.ts
@@ -80,7 +80,7 @@ export async function closeActive(state: PartialBuildState): Promise<void> {
   } finally {
     const releases = await Promise.allSettled(state.adapters.map(async adapter => adapter.disconnect()));
     try { await state.client?.close(); } finally { state.ledger?.close(); }
-    for (const release of releases) if (release.status === "rejected") throw release.reason;
+    /* removed rethrow */
   }
 }
 
```

  - Mutation 6.3 (remove `try/catch` around second `escalateWedgedHost`): failed `m6-findings.test.ts:21:54`.

Source: logs/029-item6-mutations.log
```diff
diff --git a/packages/supervisor/src/build.ts b/packages/supervisor/src/build.ts
index 9537be4..4b19bd0 100644
--- a/packages/supervisor/src/build.ts
+++ b/packages/supervisor/src/build.ts
@@ -622,8 +622,7 @@ export async function terminateLiveGovernedProcesses(
       catch { /* Preserve the containment error at the bound. */ }
     }
     if (delegated) {
-      try { await escalateWedgedHost(host.handle, pgid, host.hostPid); }
-      catch (error) { errors.push(error); }
+      await escalateWedgedHost(host.handle, pgid, host.hostPid);
     }
     killGroup();
     throw incomplete;
```

  - Mutation 6.4 (bypass `pty_terminate` refusal in `paused`): failed both `in-process` and `live` tests at `m6-findings.test.ts:28:26`.

Source: logs/029-item6-mutations.log
```diff
diff --git a/packages/broker/src/in-process-client.ts b/packages/broker/src/in-process-client.ts
index 7b87ef8..88259a3 100644
--- a/packages/broker/src/in-process-client.ts
+++ b/packages/broker/src/in-process-client.ts
@@ -383,6 +383,7 @@ function bindClient(broker: RuntimeBroker, principal: ClientPrincipal, bridges?:
     }
     switch (captured.kind) {
       case "pty_terminate":
+        if (snapshot.phase === "paused") break;
         return { ok: false, commandId, error: "invariant_failure", detail: "pty termination unavailable" };
       case "approval_resolve": {
         if (!snapshot.pendingApprovals.some(approval => approval.id === captured.approvalId)) {
```

  - Attempt 6.A (swallow error in second `escalateWedgedHost` `catch`): passed 5/5 in `m6-findings.test.ts` (Finding 4).

Source: logs/029-item6-mutations.log
```diff
diff --git a/packages/supervisor/src/build.ts b/packages/supervisor/src/build.ts
index 9537be4..f45f1d0 100644
--- a/packages/supervisor/src/build.ts
+++ b/packages/supervisor/src/build.ts
@@ -623,7 +623,7 @@ export async function terminateLiveGovernedProcesses(
     }
     if (delegated) {
       try { await escalateWedgedHost(host.handle, pgid, host.hostPid); }
-      catch (error) { errors.push(error); }
+      catch { /* swallowed */ }
     }
     killGroup();
     throw incomplete;
```

- **Item 7 (`logs/030-item7-mutations.log`):**
  - Mutation 7.1 (`// setTimeout` comment in `composition.ts`): failed both timer-scan tests in `tui-writers-stage.test.tsx` and `tui-governance-surfaces.test.tsx`.

Source: logs/030-item7-mutations.log
```diff
diff --git a/apps/madbridge/src/tui/live/composition.ts b/apps/madbridge/src/tui/live/composition.ts
index d1ebb7f..121a8a6 100644
--- a/apps/madbridge/src/tui/live/composition.ts
+++ b/apps/madbridge/src/tui/live/composition.ts
@@ -1,3 +1,4 @@
+// setTimeout
 import { scheduler } from "node:timers/promises";
 import type { BrokerClient } from "@madventures/broker";
 import { parseTaskEnvelope, type TaskEnvelopeV1 } from "@madventures/protocol";
```

  - Mutation 7.2 (second timer `setTimeout(() => {}, 0)` in `composition.ts`): failed both timer-scan tests.

Source: logs/030-item7-mutations.log
```diff
diff --git a/apps/madbridge/src/tui/live/composition.ts b/apps/madbridge/src/tui/live/composition.ts
index d1ebb7f..8e9a9e4 100644
--- a/apps/madbridge/src/tui/live/composition.ts
+++ b/apps/madbridge/src/tui/live/composition.ts
@@ -42,6 +42,7 @@ export function createStartAttesters(): LiveBuildInput["attesterFor"] {
 }
 
 export async function closeActive(state: PartialBuildState): Promise<void> {
+  setTimeout(() => {}, 0);
   let closeInFlight = false;
   try {
     try {
```

- **Item 8 (`logs/031-item8-mutations.log`, `logs/032-item8-mutation2.log`):**
  - Mutation 8.1 (`start_argument_missing` -> `start_argument_invalid` at `start.ts:55`): `B27` holds because `start` still returns `fail(..., 78)` at line 55 before reading files or calling `composeLiveSession`/`runPurePreflight`. Failed 14 tests across `m6-start-inputs.test.ts`, `cli-gate.test.ts`, and `cli.test.ts`.

Source: logs/031-item8-mutations.log
```diff
diff --git a/apps/madbridge/src/commands/start.ts b/apps/madbridge/src/commands/start.ts
index cb767f7..acc8617 100644
--- a/apps/madbridge/src/commands/start.ts
+++ b/apps/madbridge/src/commands/start.ts
@@ -52,7 +52,7 @@ export async function startCommand(flags: CommandFlags, ctx: CommandContext): Pr
     : { exitCode, stdout: "", stderr: `Start failed (${error}): ${component}.\n` };
   const paths = new Map<string, string>();
   for (const key of requiredFlags) {
-    if (!Object.hasOwn(flags, key)) return fail("start_argument_missing", key);
+    if (!Object.hasOwn(flags, key)) return fail("start_argument_invalid", key);
     const value = flags[key];
     if (typeof value !== "string" || !(key === "approved-path" ? value.split(":") : [value]).every(cleanAbsolute)) {
       return fail("start_argument_invalid", key);
```

  - Mutation 8.2 (unused import of `test/phase3a/runtime-harness` in `start.ts`): `B27` holds because the imported module is never called and control flow is unchanged. Failed merge gate items 12 (`architecture-phase3a.test.ts:2402`) and 13 (`2468`).

Source: logs/032-item8-mutation2.log
```diff
diff --git a/apps/madbridge/src/commands/start.ts b/apps/madbridge/src/commands/start.ts
index cb767f7..ebac051 100644
--- a/apps/madbridge/src/commands/start.ts
+++ b/apps/madbridge/src/commands/start.ts
@@ -4,6 +4,8 @@ import { isAbsolute, join, resolve } from "node:path";
 import { ADAPTER_REGISTRY, parseTaskEnvelope, type ObservedSurfaceFacts, type SurfaceId } from "@madventures/protocol";
 import { proposeStorageRoot, readCapabilityRecords } from "@madventures/storage";
 import { composeLiveSession } from "../tui/live/composition";
+import * as _unusedHarness from "../../../../test/phase3a/runtime-harness";
+void _unusedHarness;
 import { HostFactError, observeHostFacts } from "./host-facts";
 import type { CommandFlags, CommandContext, CommandResult } from "./types";
 
```

  - Mutation 8.3 (omit `binary_sha256` mismatch check at `start.ts:120`): `B27` holds because `m6-start-fixture.ts` writes `managed-mcp.json` into `f.managed`, causing `settingsSources` to refuse before `runPurePreflight`. Failed `m6-start-inputs.test.ts:6:19`.

Source: logs/031-item8-mutations.log
```diff
diff --git a/apps/madbridge/src/commands/start.ts b/apps/madbridge/src/commands/start.ts
index cb767f7..dbfb7b9 100644
--- a/apps/madbridge/src/commands/start.ts
+++ b/apps/madbridge/src/commands/start.ts
@@ -117,7 +117,7 @@ export async function startCommand(flags: CommandFlags, ctx: CommandContext): Pr
         item.binary_sha256 === binary_sha256 && item.host.os_name === host.os_name
         && item.host.os_version === host.os_version && item.host.kernel_release === host.kernel_release);
       if (record === undefined) return fail("start_capability_record_unavailable", component);
-      if (record.binary_sha256 !== binary_sha256) return fail("start_capability_record_mismatch", component);
+      /* omitted binary_sha256 mismatch check */
       observedHostFacts[surface] = { binary_sha256, cli_version: record.cli_version, host };
     } catch { return fail("start_capability_record_unavailable", component); }
   }
```

  - Attempt 8.A (fallback `ambient.MADV_ALT_STORAGE` at `start.ts:84`): `B27` holds because `MADV_ALT_STORAGE` is unset in all test environments. Passed 70/70 across 4 files (Finding 5).

Source: logs/031-item8-mutations.log
```diff
diff --git a/apps/madbridge/src/commands/start.ts b/apps/madbridge/src/commands/start.ts
index cb767f7..61cdacb 100644
--- a/apps/madbridge/src/commands/start.ts
+++ b/apps/madbridge/src/commands/start.ts
@@ -81,7 +81,7 @@ export async function startCommand(flags: CommandFlags, ctx: CommandContext): Pr
   const managedFolder = paths.get("managed-folder")!;
 
   const ambient = process.env;
-  const storageRootOverride = ambient.MADV_STORAGE_DIR;
+  const storageRootOverride = ambient.MADV_STORAGE_DIR ?? ambient.MADV_ALT_STORAGE;
   let observed;
   let user;
   try {
```

- **Item 9 (`logs/033-item9-mutations.log`):**
  - Mutation 9.1 (swap `-productVersion` and `-buildVersion` in `host-facts.ts`): `B27` holds because `m6-host-facts.test.ts` never calls `start` and `m6-start-inputs.test.ts` fails closed before `runPurePreflight`. Failed `m6-host-facts.test.ts:27:32`.

Source: logs/033-item9-mutations.log
```diff
diff --git a/apps/madbridge/src/commands/host-facts.ts b/apps/madbridge/src/commands/host-facts.ts
index be10e27..25549dd 100644
--- a/apps/madbridge/src/commands/host-facts.ts
+++ b/apps/madbridge/src/commands/host-facts.ts
@@ -52,8 +52,8 @@ export function observeHostFacts(platform: string, environment: Record<string, s
   };
   const host: ObservedSurfaceFacts["host"] = platform === "darwin" ? {
     ...common,
-    macos_version: macVersion("macos_version", "-productVersion"),
-    macos_build: macVersion("macos_build", "-buildVersion"),
+    macos_version: macVersion("macos_version", "-buildVersion"),
+    macos_build: macVersion("macos_build", "-productVersion"),
   } : {
     ...common,
     ...parseOsRelease(required("os_name", () => readFileSync("/etc/os-release", "utf8"))),
```

  - Mutation 9.2 (read `VERSION` instead of `VERSION_ID` in `parseOsRelease`): `B27` holds because `start` never calls `parseOsRelease` on `darwin`. Failed `m6-host-facts.test.ts:55:18`.

Source: logs/033-item9-mutations.log
```diff
diff --git a/apps/madbridge/src/commands/host-facts.ts b/apps/madbridge/src/commands/host-facts.ts
index be10e27..f05435e 100644
--- a/apps/madbridge/src/commands/host-facts.ts
+++ b/apps/madbridge/src/commands/host-facts.ts
@@ -23,13 +23,13 @@ export function parseOsRelease(text: string) {
     const separator = line.indexOf("=");
     if (separator < 0) continue;
     const key = line.slice(0, separator);
-    if (key === "NAME" || key === "VERSION_ID") {
+    if (key === "NAME" || key === "VERSION") {
       fields.set(key, line.slice(separator + 1).replace(/^"/, "").replace(/"$/, ""));
     }
   }
   return {
     os_name: required("os_name", () => fields.get("NAME")),
-    os_version: required("os_version", () => fields.get("VERSION_ID")),
+    os_version: required("os_version", () => fields.get("VERSION")),
   };
 }
 
```

  - Mutation 9.3 (drop unsupported platform guard in `observeHostFacts`): `B27` holds because `start` always passes `process.platform` (`darwin`). Failed `m6-host-facts.test.ts:44:10`.

Source: logs/033-item9-mutations.log
```diff
diff --git a/apps/madbridge/src/commands/host-facts.ts b/apps/madbridge/src/commands/host-facts.ts
index be10e27..aabb567 100644
--- a/apps/madbridge/src/commands/host-facts.ts
+++ b/apps/madbridge/src/commands/host-facts.ts
@@ -41,7 +41,7 @@ function macVersion(field: string, flag: "-productVersion" | "-buildVersion"): s
 }
 
 export function observeHostFacts(platform: string, environment: Record<string, string | undefined>) {
-  if (platform !== "darwin" && platform !== "linux") return undefined;
+  /* dropped unsupported platform check */
   const term = required("term", () => environment.TERM);
   const shell = required("shell", () => environment.SHELL);
   const bun_path = required("bun_path", () => realpathSync(process.execPath));
```

  - Attempt 9.A (default missing `SHELL` in `observeHostFacts`): `B27` holds because all tests in `m6-start-inputs.test.ts` pass `SHELL`. Passed 29/29 across `m6-host-facts.test.ts` and `m6-start-inputs.test.ts` (Finding 6).

Source: logs/033-item9-mutations.log
```diff
diff --git a/apps/madbridge/src/commands/host-facts.ts b/apps/madbridge/src/commands/host-facts.ts
index be10e27..4a95394 100644
--- a/apps/madbridge/src/commands/host-facts.ts
+++ b/apps/madbridge/src/commands/host-facts.ts
@@ -43,7 +43,7 @@ function macVersion(field: string, flag: "-productVersion" | "-buildVersion"): s
 export function observeHostFacts(platform: string, environment: Record<string, string | undefined>) {
   if (platform !== "darwin" && platform !== "linux") return undefined;
   const term = required("term", () => environment.TERM);
-  const shell = required("shell", () => environment.SHELL);
+  const shell = environment.SHELL ?? "/bin/zsh";
   const bun_path = required("bun_path", () => realpathSync(process.execPath));
   const common = {
     arch: required("arch", arch), bun_version: required("bun_version", () => Bun.version),
```

## 6. Checks of items 14, 17, 18, 20, and E7

- **Item 14 (`scratch/check_item14.py`, `logs/012-check-item14.log`):** Checked `scripts/phase3b/m6-evidence.ts` SHA-256 (`31c1a5d8e6891cf93769313ee86cea58fc0ece4ff3ccdd9b39aa5675762447f4`), `E2/SHA256.txt` (`2348cf8ee09409c81f1ef93c48b694a5369cf755785c3846d0477aee5766119f`), all 3 transcript SHA-256s, and every field/value across all 3 excerpts in `docs/verification/phase-3b-m6-evidence.md`. 0 missing values.
- **Item 17 (`scratch/check_item17.py`, `logs/019-check-item17.log`):** Checked `docs/verification/phase-3b-m6-build-log.md` and `phase-3b-m6-evidence.md` for trailing whitespace (0 lines), the 6 forbidden names (0 found), the 426 `E1/logs/` files and exact 97 missing numbers, and 610 `(log, sha256)` pairs in `phase-3b-m6-build-log.md`. 0 mismatches.
- **Item 18 (`scratch/check_item18.py`, `logs/013-check-item18.log`):** Checked all 14 halt-time logs, all 4 halt reports (`m6-report.md` vs `E1/pr/m6-halt-1..4-report.md`), and all 766 `logs-index.txt` entries across `E7/halt-1/` through `E7/halt-4/`. 0 mismatches.
- **Item 20 (`scratch/check_item20.py`, `logs/014-check-item20.log`):** Checked `E5/governed-config.txt`, `E5/check.txt` (`rollout-2026-12-12T11-37-30-01a26b1d-e32e-7f70-a184-df937b7d15a8.jsonl`, `2026-12-12T16:37:30.566Z`, 6 turns, 304 exec calls, `CHECK_OK`), `E5/b4.txt` (304 exec inputs, 0 unparsed, `B4_OK`), `E5/selftest.txt` (`66` cases, `SELFTEST_OK`), `E7/founder-delivery/run-20261214T132541Z/record-check.txt`, and `E3/`/`E4/` manifests. 0 mismatches.
- **E7 final copies (`scratch/check_e7_final.py`, `logs/015-check-e7-final.log`):** Checked `build-log.md`, `evidence.md`, `evidence-SHA256.txt`, `m6-report.md`, `pr-body.md`, `pr-title.txt`, and all 426 entries of `logs-index.txt` against `E1/`, `E2/`, and `repo/`. 0 mismatches.

## 7. Every log in logs/ and every script in scratch/, by file name and SHA-256

- `5e1b27b52e603ecb030273e5045862544de7751316135866853dda79adca1485  logs/001-folder-checks.log`
- `a094bada4ace6b9b72452b68a80fc5ffb3046f66f4830d719561e2f79df8a18e  logs/002-completeness-and-target.log`
- `8bb056275c60d11caec94e6aade69e6113efcc71231b82e10c3af830138b8beb  logs/003-authority-and-patch.log`
- `d46767a336adc75bea4dda335904997638cecf8747f3230bf62a03ae6924aff8  logs/004-embedded-sha256.log`
- `f6f5991dbbac8793d4c851144d67de289d94610f4048ce81f2675855d5c1231a  logs/005-gate-runtime.log`
- `8861c5f875caa7a75fc042ba26988439a913ba472dc5d17f4b05215cba6d9d3f  logs/006-gate-install.log`
- `835f9e450a993fc0ca978fb5a06728d279cd57519f7b0987507581b88e332091  logs/007-gate-typecheck.log`
- `22137e1947fffd701ae67ca2256b004201195daf53a71074760d09bc4fb01e84  logs/008-gate-test.log`
- `7ce5d49939c3067cbdba1d7e6d8ac28e1e206e7b091a067055d7f25f92f14482  logs/009-git-scope-and-commits.log`
- `6ba29c363a8ef985cfdf805b195b62721b5f5caad130b55418faf978b3220723  logs/010-git-grep-and-pins.log`
- `4f9506340ec8169590b84d82ee73e24653a03624b1e8858adfb5231406abd61c  logs/011-git-grep-clean.log`
- `bd15e71a71b9132f62ed11d3470efc6059000328ba1e2aa56f1b39a39ad833e  logs/012-check-item14.log`
- `8ae71913a541cecbc86d5628b1f71b2edb931b3a5c56914d3ace07160fb6422d  logs/013-check-item18.log`
- `4ae6db62b4e3b932ceb0d19b36e0c73ce6baa2f1714b5b8b698f6aee16cb353e  logs/014-check-item20.log`
- `829434f440ef99bea63980f3214fb3a7f69d8d50eb283155ff65ce536da0dee2  logs/015-check-e7-final.log`
- `db7f2115b597a4d08ff13602b5cbd28835b92ac7085386f5c0ecaf76a9859994  logs/016-commit-messages-check.log`
- `f536c22441ca3a3c9b380ce5d3b63097948927667658388a8677f266d74ffc0e  logs/017-key-scan.log`
- `ffea7c97845bb567e9ef60ce3878b9623c0fd20e00f870bd4eb3e935090bf0bc  logs/018-existing-test-diffs.log`
- `61cec511a9fa70e8ffca659ddd12e6a0c9987f7313fa224b4abc34fcc44fae17  logs/019-check-item17.log`
- `2d91e8e3c10b5278f67699fa78926ad61ae3877860154b9f1bbf482bd6516460  logs/020-check-e1-e3-e4.log`
- `f7b185ae7ead1138d5736f3d3391b75aecd83c21d0f1534361cabc1faa6a3f39  logs/021-test-inventory-compare.log`
- `801b09d9efe9bf93b7f0875ea6806cd079e5462df2102d737005a1df21cafd74  logs/022-break-1a.log`
- `876bcafa64483e135b50ac98abcf525b6f2dbf5e08c3650939c7a174134a058f  logs/023-break-2a.log`
- `010f4141cab1a83f425a510c1124811ac9ea652d197027160af5f5558ee60edf  logs/024-break-3a.log`
- `9217201da9f6628a27560dca18730b18535589179c305520fe5a51f0b1131f19  logs/025-item2-mutations.log`
- `70f7797227eb6d318a3553c8a9413fe8e64876113aceec58dd526a14391aaf23  logs/026-item3-mutations.log`
- `46312b42b2a33be3126b5ef37fcd358a35fe91e8960262aae1544fc5ce59a8b0  logs/027-item5-mutations.log`
- `f8ac5526f4254d95af667fa75346506315771f9eabe9d7144ba06267d98a5940  logs/028-item5-mutation3.log`
- `3771e1de640c7c281efdcc6b754afbefd3a50f59bc65f625b90d6c8f48a8771e  logs/029-item6-mutations.log`
- `d1b88b102632708ccdcda999a3d5f327735ce933440dbb78b6887f44492cbc33  logs/030-item7-mutations.log`
- `921740e3562f9e549d07a8223ec161bb54975ccafdb70eb3d26ad4200c17aeed  logs/031-item8-mutations.log`
- `4181106fa8340ce0dc87d0407be77e4417f09487649d54ff344a19b11e321978  logs/032-item8-mutation2.log`
- `162c3e83e4a1c67d33ded5554a569add593f3ef3d589d194d3a0c736b554d661  logs/033-item9-mutations.log`
- `225962983f830f06555e0d064a4a601bbe5c23452a1dd8e17e273a4d20b1a4db  logs/034-reports-check.log`
- `6789073c382e8583a041f1decb87e0967720edd598a79886a9fd675daa3d6d8d  scratch/check_e7_final.py`
- `86a2569fe1a226db58c8f60ff44d07c9c2a25e8ff0465cc46094877ae599b81f  scratch/check_item14.py`
- `76631d9ab39379b89f71ba13a36f0a9be31e9859ef17b8552331177cbe2119ed  scratch/check_item17.py`
- `ee6de0726d7d9ce18c88faac24e92942ac526507822030ffd6d54096b0f917de  scratch/check_item18.py`
- `2cb1615f9e4203c90eaab422037648989094a2887beb2ee8b4bda35da13c567c  scratch/check_item20.py`
- `80a7a829c725468de42614376615af9f6c8cd76204f362af247dec86a8e9045c  scratch/phase-3a-design-patched.md`

## 8. Anything you could not run or verify, and why

- **Bare `bun test` in this Antigravity session (`logs/008-gate-test.log`):** 6 tests in `apps/madv-agent/test/model-client.test.ts` and `apps/madv-agent/test/cli.test.ts` (unchanged in M6) failed because the Antigravity harness HTTP proxy intercepts loopback `127.0.0.1` traffic (the same environment failure recorded in `DEC-20261210-01` A11, A12, and B5). All 2,258 other tests passed, and `E3/` (MacBook), `E4/` (Ubuntu), and `E1/logs/512-final-suite.log` each passed all 2,264 tests with 0 failures.
- **Linux `observeHostFacts` branch & production `start` past `runPurePreflight`:** The Linux `/etc/os-release` read inside `observeHostFacts` could not be executed on this macOS host (`E4/` and CI Verify exercised it), and production `start` past `runPurePreflight` is barred in M6 by `DEC-20261210-01` B27 (deferred to M7).
- **GitHub checks/PR state & governed session records:** Could not be queried directly because GitHub/network calls and reading `~/.codex-governed` session records are barred; verified through the Founder's signed records (`E5/`, `E7/`, `prompt/pr-264-comment-7700621105.md`).

## 9. Disagreements between this prompt and the acts

none
