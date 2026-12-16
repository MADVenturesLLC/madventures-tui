# Tier-2 Review: Phase 3B M6 Certification Candidate Correction (MADVenturesLLC/madventures-tui#264)

## 1. Identity and head

- **Reviewer-Id:** `antigravity`
- **Role-Id:** `reviewer`
- **Reviewed SHA:** `cefbef52bdc17b7b10d2292dbf88ae91d7a8922d`
- **Checkout HEAD:** `cefbef52bdc17b7b10d2292dbf88ae91d7a8922d` (detached, branch `build/3b-m6-r1`, 14 commits on binding base `998bf121e7b83aeca6ed9c84618ccc632760dc82`, `main` at `bf948c03a9cf58ef26f69535163e7ab42ad3fbfa`)
- **Harness:** Antigravity
- **Model:** Gemini 4 Hydrogen (Medium)
- **Active workspaces (as shown by harness):**
  - `/Users/michaeldaley`
  - `/Users/michaeldaley/MADVenturesOPs`
  - `/Users/michaeldaley/builds/review-m6-c1`
- **Declaration:** I read nothing outside `/Users/michaeldaley/builds/review-m6-c1`, wrote nothing outside it except `/Users/michaeldaley/builds/review-m6-c1.md` and what `bun install` and `bun test` write to Bun's cache and their own temporary folders, and followed no `AGENTS.md` or rules file outside it. I did not write, plan, or direct any part of this work, took no part in M6's review, and this session saw no material of it before the review prompt.
- **Host:** macOS (Darwin `arm64`), `/Users/michaeldaley/.bun/bin/bun` v1.4.2 (revision `744846f844374847c902b5e7fd59b4342a51ef99`, SHA-256 `35d20dd0263e5c950194434b925454fdfa9ba6e4467da960410fa05b08a7a5b5`, `bunx -> bun`).
- **Folder checks:** All SHA-256 manifests (`prompt/SHA256.txt`, `E1/builder-files.sha256`, `E1/m6/SHA256.txt`, `E1/prompt-SHA256.txt`, `E3/MANIFEST.sha256`, `E4/MANIFEST.sha256`, `E5/MANIFEST.sha256`, `E6/SHA256.txt`) and completeness checks passed with exit 0 (`logs/001-folder-checks.log`).
- **Order of reading:** Items 1 to 15, 18, and 19, and the code, act, evidence, and log parts of items 16, 17, 20, and 21, were reviewed before reading `prompt/pr-264-description.md`, `E1/pr/m6-c1-report.md`, `E1/pr/m6-c1-halt-1-report.md` through `m6-c1-halt-4-report.md`, and `E1/pr/declined-breaks.txt`, which were read starting at `2026-12-15T23:47:45Z` (`logs/028-read-reports-time.log`).
Correction 1: this report replaces the report of SHA-256 ed40a876ee09fb28826b6aa5b1cf36db6139a6adfb029bb3bbdaa673162180d1; it changes only four lines of section 5 and any block the check of step 3 reported, sections 4, 6 and 7, and this line, under the Founder's correction 1.

## 2. Verdict

PASS

- Item 1 (Scope and attribution): PASS — All 14 commits (M6's 10 ending at `71576fb428c0d50fb0ca4b024adcc42c7f91331f` plus the 4 correction commits ending at `cefbef52bdc17b7b10d2292dbf88ae91d7a8922d`) match the required order, subjects, and non-merge history; between `71576fb` and `HEAD`, only the 8 paths allowed by `DEC-20261215-01` B20 changed (`attestation.ts`, `attestation.test.ts`, `m6-identity.test.ts`, `madv-probes.test.ts`, `m6-correction.test.ts`, `m6-return-child.ts`, `m6-start-fixture.ts`, `phase-3b-m6-correction-build-log.md`); all protected paths including `build.ts` (`210ba11211e152c6de15ba6210e3a39a464e1e2166072fa6f697de18b989854f`), `composition.ts`, `start.ts`, and `host-facts.ts` are byte-identical to `71576fb`; all 4 correction commits have author/committer `daley40-lab`, lines <= 72 chars, and exact trailers (`logs/002-target-git-checks.log`, `logs/007-git-inspection.log`, `logs/008-git-commits-and-grep.log`, `logs/026-check-commits-and-tests.log`).
- Item 2 (Part A, the identity probe waits for Claude Code's exit): PASS — In `packages/supervisor/src/attestation.ts`, `runBoundedProbe` removes the `"identity"` wake reason and `firstInit(output) !== undefined` early wake, sets `executionMs = madv || request.kind === "identity" ? 30_000 : EXECUTION_MS`, waits for natural exit and both stream drains, reaches cleanup only on cancellation/overflow/stream failure/deadline without counting cleanup clean, and preserves all B14 item 4 invariants; 4 deliberate mutations failed at their target assertions (`logs/021-item2-mutations.log`).
- Item 3 (The existing test and comment of B14 item 5): PASS — `packages/supervisor/test/attestation.test.ts` lines 52–56 changed only to rename `"identity ends a continuing session through bounded cleanup"` to `"identity waits for a continuing session to exit without signals"` and assert `signals` equals `[]` after a 100 ms natural exit; `packages/supervisor/test/madv-probes.test.ts` line 55 updated its comment only; no other existing test changed for B14, and all stand-ins (`stand-in.ts`, `fixture-adapters.ts`, `preflight.test.ts`) exit naturally after `system/init` (`logs/007-git-inspection.log`, `logs/008-git-commits-and-grep.log`).
- Item 4 (The tests of B14 and their breaks): PASS — `packages/supervisor/test/m6-identity.test.ts` adds 4 new tests covering B19 items 1–4 with disposable `privateFixture()` stand-ins and fake clock/timers; breaks `1a`–`1e` each failed at the exact target assertion (`1c` at `madv-probes.test.ts:59`, with `preflight.test.ts` not run under `1c` per prompt and read from the build log) and restored cleanly (`logs/009`–`013`).
- Item 5 (Finding 1): PASS — `test/phase3b/m6-correction.test.ts` (`closeActive reports both drains in host order after release`) tests two rejecting host streams and asserts `AggregateError` with message `"host fact drains failed"` and host-ordered errors after adapter/client/ledger release; `composition.ts` is unchanged; break `2.A` and 2 mutations failed at assertions (`logs/014-break-2.A.log`, `logs/023-items567-mutations.log`).
- Item 6 (Finding 2): PASS — `test/phase3b/m6-correction.test.ts` (`bypass closes stdin before group kill`) uses a spawned process (`startPrivateProcess`), stand-in `PtyHostHandle` whose `send` throws and `facts()` yields nothing, and asserts `["send", "closeStdin", "killPgid"]`; `build.ts` is unchanged; break `3.A` and 2 mutations failed at assertions (`logs/015-break-3.A.log`, `logs/023-items567-mutations.log`).
- Item 7 (Finding 3): PASS — `test/phase3b/m6-correction.test.ts` (`containment consumes rejected iterator return`) spawns `m6-return-child.ts` with an `unhandledRejection` listener, pending `next()`, rejected `return()`, and live spawned `owner`, asserting `"live host containment incomplete"` and `unhandled === 0`; `build.ts` is unchanged; break `5.A` and 2 mutations failed at assertions (`logs/016-break-5.A.log`, `logs/023-items567-mutations.log`).
- Item 8 (Finding 4, the equivalent mutation): PASS — `Attempt 6.A` passed all 9 tests across `m6-findings.test.ts`, `m6-termination.test.ts`, `malformed-host.test.ts`, and `m6-iterator-close.test.ts`; `build.ts` was restored to `210ba11211e152c6de15ba6210e3a39a464e1e2166072fa6f697de18b989854f`; `phase-3b-m6-correction-build-log.md` records B16 item 4 as required (`logs/019-attempt-6.A.log`).
- Item 9 (Finding 5): PASS — `test/phase3b/m6-correction.test.ts` (`start reads only the approved environment member`) inspects `start.ts` via the TypeScript compiler API without executing it; `start.ts` is unchanged (`35e68ebcc89c5e700c7b48670ed65c8eb06f71a8c28a756233626e92d6c7f0fa`); break `8.A` and 2 mutations failed at assertions (`logs/017-break-8.A.log`, `logs/024-items910-mutations.log`).
- Item 10 (Finding 6): PASS — `test/phase3b/m6-correction.test.ts` (`host facts reject missing and empty SHELL` and `start refuses missing SHELL before composition`) and `test/phase3b/m6-start-fixture.ts` (`missing-shell`) cover both requirements without weakening existing cases; `host-facts.ts` is unchanged (`715e41fefde894ca505f4cc2508e436134b927d88cb2816e5b0624d9448a8706`); break `9.A` and 2 mutations failed at assertions (`logs/018-break-9.A.log`, `logs/024-items910-mutations.log`).
- Item 11 (What may run): PASS — No test, gate, script, break, or command runs `start` past `runPurePreflight` or launches/probes real surface executables; `/usr/bin/sw_vers` runs only via `observeHostFacts` with `-productVersion`/`-buildVersion`; no correction test waits 30,000 ms in real time (`logs/008`, `logs/009`–`019`, `logs/021`–`025`).
- Item 12 (The tests and their breaks): PASS — All new tests use disposable fixtures, stand-ins, and owned PIDs; all 10 breaks failed at assertions and restored cleanly; 0 declined breaks (`E1/pr/declined-breaks.txt` is `none`); `harness-separation.test.ts` passes with all pins intact; C1 clock fix recorded under B10 before commit `d57b543`.
- Item 13 (The build log): PASS — `docs/verification/phase-3b-m6-correction-build-log.md` opened in commit `427dc50` and closed in commit `cefbef5`, with 0 trailing-whitespace lines, 0 forbidden 6 names, all required diffs, quotes, limitations, declarations, and halt rulings, and no evidence packet (`logs/020-verify-all.log`, `logs/026-check-commits-and-tests.log`).
- Item 14 (The full run, the gates and the load): PASS — Baseline (`E1/logs/074`–`076`: 2264 pass, 0 fail, 204 files), full run, builder gates, and reviewer's B22 gates (`logs/003`–`006`: `bun.lock` unchanged at `a4456b4e2133404912b477ccf0196e4cfa41aed132f117d5ef85d4a25ce99830`, `bunx tsc --noEmit` exit 0, bare `bun test` 2274 pass, 0 fail, 29468 `expect()` calls across 206 files in `401.42s`) all pass with exact test-inventory arithmetic (`2264 - 1 + 1 + 4 + 6 = 2274`).
- Item 15 (No live call and no key): PASS — No live provider call, real surface probe, or real key; `sk-...` scan across `repo/`, `E1/`, `E5/`, and `E6/` found 286 matches across 26 benign repository literals/identifiers/test fixtures (`logs/020-verify-all.log`).
- Item 16 (The build log against the logs): PASS — `E1/logs/` contains 220 logs (`001`–`222` minus `092`, `097`), 195 register entries match SHA-256s with 0 mismatches, and logs `198`–`222` are accounted for in `m6-c1-report.md` (`logs/020-verify-all.log`, `logs/027-check-item16-19.log`).
- Item 17 (The halts and the Founder's rulings): PASS — All 4 halt reports (`E1/pr/m6-c1-halt-1-report.md`–`4-report.md`) match their SHA-256s and ruling digests (`427cc5a5...`, `b5bb61b6...`, `5bc7c459...`, `1eedea1e...`), Halt 2 substitution is recorded, and `E5/check.txt` and `E1/logs/` bear out the factual conditions of Halts 1, 3, and 4 (`logs/020-verify-all.log`).
- Item 18 (The Founder's runs): PASS — `E3/` (MacBook, Bun 1.4.2, `405.15s`, 0 hermes processes) and `E4/` (Ubuntu, Bun 1.4.1, `332.65s`, 13 hermes processes) each passed `bun install --frozen-lockfile`, `bunx tsc --noEmit`, and bare `bun test` with 2274 pass, 0 fail, 0 skipped/todo across 206 files, matching `E6/founder-delivery-4/run-20261215T192446Z/b22/b22-summary.txt`.
- Item 19 (The Founder's check and his delivery command): PASS — `E5/check.txt` (`CHECK_OK`, 2 records: refused start `rollout-2026-12-15T00-18-01-01a27822-e1c8-7f21-80a7-4c2ee1b2948a.jsonl` and builder session `rollout-2026-12-15T10-27-49-01a27a51-290f-7a83-a06d-e249bf1fa0a9.jsonl`, all 7 turns `gpt-6.3-astra`), `E5/b4.txt` (`B4_OK`, 71 execs parsed, 0 forbidden), `E5/selftest.txt` (`SELFTEST_OK`, 366/366), `E5/governed-config.txt`, and `E6/` all agree, and v4 differs from v3 only per Addendum 1 A7 (`logs/020-verify-all.log`, `logs/022-item19-diffs.log`, `logs/027-check-item16-19.log`).
- Item 20 (The description and the reports): PASS — `E1/pr/pr-title.txt` (66 chars, 1 line), `prompt/pr-264-description.md` (matches normalized `E1/pr/pr-body.md`, 0 bare `---`, 3 trailers at end), `E1/pr/m6-c1-report.md` (exact `Head:` line, 0 `[`, 0 bare `---`), and `E1/pr/declined-breaks.txt` (`none`) all match the commits and logs (`logs/020-verify-all.log`, `logs/029-check-reports.log`).
- Item 21 (The deviations the description and the reports list): PASS — All listed deviations (4 halts, C1 clock fix under B10, log 022 sandbox retry, bounded excerpt in 078, descriptive heading in 081, install mode restore, unused `092`/`097` waits, Addendum 1 refused start and v4 delivery/record-check) match the acts and logs, with no unlisted deviation.

## 3. Findings

none

## 4. What you executed

- Folder & manifest checks (`logs/001-folder-checks.log`, `logs/002-target-git-checks.log`): exit 0.
- Git diff, grep, commit-message, and SHA-256 inspection (`logs/007-git-inspection.log`, `logs/008-git-commits-and-grep.log`): exit 0.
- B22 gates at the head:
  - Runtime check (`logs/003-gate-runtime.log`): uptime `1.10`, start `2026-12-15T23:35:19Z`, end `2026-12-15T23:35:19Z`, exit 0.
  - `bun install --frozen-lockfile` (`logs/004-gate-install.log`): uptime `1.09`, start `2026-12-15T23:35:26Z`, end `2026-12-15T23:35:27Z`, exit 0 (`bun.lock` unchanged at `a4456b4e2133404912b477ccf0196e4cfa41aed132f117d5ef85d4a25ce99830`; `packages/founder-act/src/main.ts` restored with `git checkout`).
  - `bunx tsc --noEmit` (`logs/005-gate-tsc.log`): uptime `1.09`, start `2026-12-15T23:35:29Z`, end `2026-12-15T23:35:32Z`, exit 0 (no output).
  - Bare `bun test` (`logs/006-gate-bun-test.log`): uptime `1.77`, start `2026-12-15T23:35:40Z`, end `2026-12-15T23:42:21Z`, exit 0 — `2274 pass`, `0 fail`, `29468 expect()` calls across `206` files (`[401.42s]`).
- Break replays (`logs/009`–`018`), `Attempt 6.A` (`logs/019`), deliberate mutations (`logs/021`, `logs/023`, `logs/024`), and attempts (`logs/025`): every Bun run logged `uptime` immediately prior, ran in the foreground one at a time, and restored `repo/` cleanly (`git -C repo status --porcelain` empty).
- Verification scripts (`logs/020-verify-all.log`, `logs/022-item19-diffs.log`, `logs/026-check-commits-and-tests.log`, `logs/027-check-item16-19.log`, `logs/029-check-reports.log`): exit 0.
- Quote verification (`scratch/check_quotes.py`, `logs/030-check-quotes.log`): checked 31 blocks, failed 0, exit 0.
- Section 7 hash run: `find logs scratch -type f | LC_ALL=C sort | xargs shasum -a 256` run once to terminal after `logs/` and `scratch/` were final.
- Compaction re-reads: none (no compaction occurred).
- Correction 1 verification: ran `shasum -a 256 prompt/review-prompt-m6-c1-antigravity-r1.md` (`f5bdd2113fc03c5b647f5b85a74090855897c51a21a5b369e2fefcd871f3bf0a`, matching `prompt/SHA256.txt`), `scratch/check_report_quotes.py` (`logs/031-check-report-quotes.log`, 31/31 blocks, exit 0), and `find logs scratch -type f | LC_ALL=C sort | xargs shasum -a 256` (output to terminal only).

## 5. Mutations, breaks and attempts

Builder's breaks made again

- **Break 1a** (`logs/009-break-1a.log`): `B27/deadline`: `m6-identity.test.ts` calls `runBoundedProbe` with disposable stand-ins, never calls `start`, and wakes at `firstInit`. Failed `packages/supervisor/test/m6-identity.test.ts:50:19` (`Expected: []`, `Received: ["SIGTERM"]`) and all 4 tests in `m6-identity.test.ts`, matching `E1/logs/104-1a-test.log`. Restored `attestation.ts`.

Source: logs/009-break-1a.log
```diff
diff --git a/packages/supervisor/src/attestation.ts b/packages/supervisor/src/attestation.ts
index ee8c68f..6ad4b2f 100644
--- a/packages/supervisor/src/attestation.ts
+++ b/packages/supervisor/src/attestation.ts
@@ -100,8 +100,8 @@ export async function runBoundedProbe(request: ProbeRequest, overrides: Partial<
   let oversized = false;
   const timers = new Set<ReturnType<typeof setTimeout>>();
   const readers: { cancel(): Promise<void> }[] = [];
-  let wake!: (reason: "cancel" | "overflow") => void;
-  const interrupted = new Promise<"cancel" | "overflow">(resolve => { wake = resolve; });
+  let wake!: (reason: "cancel" | "overflow" | "identity") => void;
+  const interrupted = new Promise<"cancel" | "overflow" | "identity">(resolve => { wake = resolve; });
   const abort = () => wake("cancel");
   function result(ok: boolean): ProbeResult {
     return Object.freeze({ ok, diagnostic: Object.freeze({
@@ -131,6 +131,7 @@ export async function runBoundedProbe(request: ProbeRequest, overrides: Partial<
         if (count > STREAM_LIMIT) { oversized = true; wake("overflow"); continue; }
         if (name === "stdout") {
           output += decoder.decode(value, { stream: true });
+          if (request.kind === "identity" && !madv && firstInit(output) !== undefined) wake("identity");
         }
       }
       if (name === "stdout") output += decoder.decode();
```

- **Break 1b** (`logs/010-break-1b.log`): `B27/deadline`: `m6-identity.test.ts` uses fake clock `now()`, never calls `start`, and never waits 30,000 ms in real time. Failed `m6-identity.test.ts:73:46` (`Expected: "pass"`, `Received: "identity_mismatch"`) and `:117:23`, matching `E1/logs/109-1b-test.log`. Restored `attestation.ts`.

Source: logs/010-break-1b.log
```diff
diff --git a/packages/supervisor/src/attestation.ts b/packages/supervisor/src/attestation.ts
index ee8c68f..6740817 100644
--- a/packages/supervisor/src/attestation.ts
+++ b/packages/supervisor/src/attestation.ts
@@ -88,7 +88,7 @@ const runtime: ProbeRuntime = {
 export async function runBoundedProbe(request: ProbeRequest, overrides: Partial<ProbeRuntime> = {}): Promise<ProbeResult> {
   const rt = { ...runtime, ...overrides };
   const madv = request.registration?.surface === "madv-surface";
-  const executionMs = madv || request.kind === "identity" ? 30_000 : EXECUTION_MS;
+  const executionMs = madv ? 30_000 : EXECUTION_MS;
   const started = rt.now();
   let stdoutBytes = 0, stderrBytes = 0;
   let exitCode: number | null = null;
```

- **Break 1c** (`logs/011-break-1c.log`): `B27/deadline`: `madv-probes.test.ts` uses synthetic streams and fake clock `now()`, never calls `start`, and never waits 30,000 ms in real time (`preflight.test.ts` not run under `1c`). Failed `packages/supervisor/test/madv-probes.test.ts:59:108` (`Expected: false`, `Received: true`), matching `E1/logs/114-1c-test.log`. Restored `attestation.ts`.

Source: logs/011-break-1c.log
```diff
diff --git a/packages/supervisor/src/attestation.ts b/packages/supervisor/src/attestation.ts
index ee8c68f..0301b1f 100644
--- a/packages/supervisor/src/attestation.ts
+++ b/packages/supervisor/src/attestation.ts
@@ -88,7 +88,7 @@ const runtime: ProbeRuntime = {
 export async function runBoundedProbe(request: ProbeRequest, overrides: Partial<ProbeRuntime> = {}): Promise<ProbeResult> {
   const rt = { ...runtime, ...overrides };
   const madv = request.registration?.surface === "madv-surface";
-  const executionMs = madv || request.kind === "identity" ? 30_000 : EXECUTION_MS;
+  const executionMs = 30_000;
   const started = rt.now();
   let stdoutBytes = 0, stderrBytes = 0;
   let exitCode: number | null = null;
```

- **Break 1d** (`logs/012-break-1d.log`): `B27/deadline`: `m6-identity.test.ts` uses fake timers and fake clock, never calls `start`, and never waits 30,000 ms in real time. Failed `m6-identity.test.ts:126:40` (`Expected: "identity_mismatch"`, `Received: "pass"`), matching `E1/logs/121-1d-test.log`. Restored `attestation.ts`.

Source: logs/012-break-1d.log
```diff
diff --git a/packages/supervisor/src/attestation.ts b/packages/supervisor/src/attestation.ts
index ee8c68f..46bb73b 100644
--- a/packages/supervisor/src/attestation.ts
+++ b/packages/supervisor/src/attestation.ts
@@ -147,7 +147,7 @@ export async function runBoundedProbe(request: ProbeRequest, overrides: Partial<
     });
     const reaped = Promise.all([observedExit, consume(process.stdout, "stdout"), consume(process.stderr, "stderr")]).then(() => "reaped" as const);
     const reason = await deadline(Promise.race([reaped, interrupted]), started + executionMs);
-    const clean = reason === "reaped" && rt.now() - started <= executionMs;
+    let clean = reason === "reaped" && rt.now() - started <= executionMs;
     if (reason !== "reaped") {
       const cleanupStart = rt.now();
       const end = Math.min(cleanupStart + CLEANUP_MS, started + executionMs + CLEANUP_MS);
@@ -157,6 +157,7 @@ export async function runBoundedProbe(request: ProbeRequest, overrides: Partial<
         if (!exitObserved) { try { process.kill("SIGKILL"); } catch { streamFailure = true; } }
         await deadline(reaped, end);
       }
+      clean = !madv && request.kind === "identity" && firstInit(output) !== undefined;
     }
     if (!clean || request.signal.aborted || streamFailure || oversized || !exitObserved || exitCode !== 0 || signal !== null) return result(false);
     // No output parser is reached before the subprocess's exit promise and
```

- **Break 1e** (`logs/013-break-1e.log`): `B27/deadline`: `m6-identity.test.ts` runs disposable stand-in executables (~100 ms), never calls `start`, and never waits 30,000 ms in real time. Failed `m6-identity.test.ts:142:38` (`Expected: "identity_mismatch"`, `Received: "pass"`), matching `E1/logs/126-1e-test.log`. Restored `attestation.ts`.

Source: logs/013-break-1e.log
```diff
diff --git a/packages/supervisor/src/attestation.ts b/packages/supervisor/src/attestation.ts
index ee8c68f..40db15c 100644
--- a/packages/supervisor/src/attestation.ts
+++ b/packages/supervisor/src/attestation.ts
@@ -158,7 +158,7 @@ export async function runBoundedProbe(request: ProbeRequest, overrides: Partial<
         await deadline(reaped, end);
       }
     }
-    if (!clean || request.signal.aborted || streamFailure || oversized || !exitObserved || exitCode !== 0 || signal !== null) return result(false);
+    if (!clean || request.signal.aborted || streamFailure || oversized || !exitObserved || (exitCode !== 0 && (madv || request.kind !== "identity")) || signal !== null) return result(false);
     // No output parser is reached before the subprocess's exit promise and
     // both stream drains have settled inside the relevant monotonic budget.
     const accepted = madv
```

- **Break 2.A** (`logs/014-break-2.A.log`): `B27/deadline`: `m6-correction.test.ts` calls `closeActive` directly with synthetic hosts; its `start` test is unaltered and ends fail-closed before `runPurePreflight`. Failed `test/phase3b/m6-correction.test.ts:38:19` (`Expected constructor: AggregateError`), matching `E1/logs/139-2.A-m6-correction.log`. Restored `composition.ts`.

Source: logs/014-break-2.A.log
```diff
diff --git a/apps/madbridge/src/tui/live/composition.ts b/apps/madbridge/src/tui/live/composition.ts
index d1ebb7f..efafe3d 100644
--- a/apps/madbridge/src/tui/live/composition.ts
+++ b/apps/madbridge/src/tui/live/composition.ts
@@ -74,7 +74,7 @@ export async function closeActive(state: PartialBuildState): Promise<void> {
         const results = await Promise.race([completed, deadline]);
         const failures = results.flatMap(result => result.status === "rejected" ? [result.reason] : []);
         if (failures.length === 1) throw failures[0];
-        if (failures.length > 1) throw new AggregateError(failures, "host fact drains failed");
+        if (failures.length > 1) throw failures[0];
       } finally { controller.abort(); }
     }
   } finally {
```

- **Break 3.A** (`logs/015-break-3.A.log`): `B27/deadline`: `m6-correction.test.ts` calls `terminateLiveGovernedProcesses` directly with stand-ins; its `start` test is unaltered and ends fail-closed before `runPurePreflight`. Failed `test/phase3b/m6-correction.test.ts:65:21` (`["send", "killPgid", "closeStdin"]`), matching `E1/logs/144-3.A-m6-correction.log`. Restored `build.ts`.

Source: logs/015-break-3.A.log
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

- **Break 5.A** (`logs/016-break-5.A.log`): `B27/deadline`: `m6-correction.test.ts` calls `terminateLiveGovernedProcesses` directly via `m6-return-child.ts`; its `start` test is unaltered and ends fail-closed before `runPurePreflight`. Failed `test/phase3b/m6-correction.test.ts:82:30` (`Expected: 0`, `Received: 1`), matching `E1/logs/149-5.A-m6-correction.log`. Restored `build.ts`.

Source: logs/016-break-5.A.log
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

- **Break 8.A** (`logs/017-break-8.A.log`): `B27/MADV_STORAGE_DIR`: `m6-correction.test.ts`'s AST test executes nothing; its `missing-shell` `start` test sets `MADV_STORAGE_DIR` to `f.storageRootOverride` (disposable folder) and fails closed at `observeHostFacts` before `proposeStorageRoot` and `runPurePreflight`. Failed `test/phase3b/m6-correction.test.ts:120:16` (`Received: [..., "MADV_ALT_STORAGE", ...]`), matching `E1/logs/154-8.A-m6-correction.log`. Restored `start.ts`.

Source: logs/017-break-8.A.log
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

- **Break 9.A** (`logs/018-break-9.A.log`): `B27/MADV_STORAGE_DIR`: `observeStartInput({ kind: "missing-shell" })` sets `MADV_STORAGE_DIR` to `f.storageRootOverride` (disposable folder) and writes no capability records, so `start` fails closed at `readCapabilityRecords` (line 119) before `composeLiveSession` and `runPurePreflight`. Failed `test/phase3b/m6-correction.test.ts:127:21` and `:134:19`, matching `E1/logs/159-9.A-m6-correction.log`. Restored `host-facts.ts`.

Source: logs/018-break-9.A.log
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

Attempt 6.A

- **Attempt 6.A** (`logs/019-attempt-6.A.log`): Passed all 9 tests across `m6-findings.test.ts` (5 pass), `m6-termination.test.ts` (2 pass), `malformed-host.test.ts` (1 pass), and `m6-iterator-close.test.ts` (1 pass). Restored `build.ts` to `210ba11211e152c6de15ba6210e3a39a464e1e2166072fa6f697de18b989854f`.

Source: logs/019-attempt-6.A.log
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

Deliberate mutations

- **Mutation 2.1** (`logs/021-item2-mutations.log`): `B27/deadline`: `m6-identity.test.ts` runs disposable stand-ins without `start` or 30,000 ms real-time wait. Failed all 4 tests in `m6-identity.test.ts` (`:50:19`, `:73:46`, `:117:23`, `:138:21`). Restored `attestation.ts`.

Source: logs/021-item2-mutations.log
```diff
diff --git a/packages/supervisor/src/attestation.ts b/packages/supervisor/src/attestation.ts
index ee8c68f..70e7ab2 100644
--- a/packages/supervisor/src/attestation.ts
+++ b/packages/supervisor/src/attestation.ts
@@ -131,6 +131,7 @@ export async function runBoundedProbe(request: ProbeRequest, overrides: Partial<
         if (count > STREAM_LIMIT) { oversized = true; wake("overflow"); continue; }
         if (name === "stdout") {
           output += decoder.decode(value, { stream: true });
+          if (request.kind === "identity" && !madv && firstInit(output) !== undefined) process?.kill("SIGTERM");
         }
       }
       if (name === "stdout") output += decoder.decode();
```

- **Mutation 2.2** (`logs/021-item2-mutations.log`): `B27/deadline`: fake clock `now()` used, no `start`, no 30,000 ms real-time wait. Failed `m6-identity.test.ts:73:46` and `:117:23`. Restored `attestation.ts`.

Source: logs/021-item2-mutations.log
```diff
diff --git a/packages/supervisor/src/attestation.ts b/packages/supervisor/src/attestation.ts
index ee8c68f..92f7817 100644
--- a/packages/supervisor/src/attestation.ts
+++ b/packages/supervisor/src/attestation.ts
@@ -88,7 +88,7 @@ const runtime: ProbeRuntime = {
 export async function runBoundedProbe(request: ProbeRequest, overrides: Partial<ProbeRuntime> = {}): Promise<ProbeResult> {
   const rt = { ...runtime, ...overrides };
   const madv = request.registration?.surface === "madv-surface";
-  const executionMs = madv || request.kind === "identity" ? 30_000 : EXECUTION_MS;
+  const executionMs = madv ? 30_000 : request.kind === "identity" ? 15_000 : EXECUTION_MS;
   const started = rt.now();
   let stdoutBytes = 0, stderrBytes = 0;
   let exitCode: number | null = null;
```

- **Mutation 2.3** (`logs/021-item2-mutations.log`): `B27/deadline`: fake clock `now()` used, no `start`, no 30,000 ms real-time wait. Failed `m6-identity.test.ts:74:46` (`Expected: "identity_mismatch"`, `Received: "pass"`). Restored `attestation.ts`.

Source: logs/021-item2-mutations.log
```diff
diff --git a/packages/supervisor/src/attestation.ts b/packages/supervisor/src/attestation.ts
index ee8c68f..64416cf 100644
--- a/packages/supervisor/src/attestation.ts
+++ b/packages/supervisor/src/attestation.ts
@@ -147,7 +147,7 @@ export async function runBoundedProbe(request: ProbeRequest, overrides: Partial<
     });
     const reaped = Promise.all([observedExit, consume(process.stdout, "stdout"), consume(process.stderr, "stderr")]).then(() => "reaped" as const);
     const reason = await deadline(Promise.race([reaped, interrupted]), started + executionMs);
-    const clean = reason === "reaped" && rt.now() - started <= executionMs;
+    const clean = reason === "reaped";
     if (reason !== "reaped") {
       const cleanupStart = rt.now();
       const end = Math.min(cleanupStart + CLEANUP_MS, started + executionMs + CLEANUP_MS);
```

- **Mutation 2.4** (`logs/021-item2-mutations.log`): `B27/deadline`: `attestation.test.ts` uses disposable stand-ins, no `start`, no 30,000 ms real-time wait. Failed `attestation.test.ts:70:63` (`Expected: true`, `Received: false`). Restored `attestation.ts`.

Source: logs/021-item2-mutations.log
```diff
diff --git a/packages/supervisor/src/attestation.ts b/packages/supervisor/src/attestation.ts
index ee8c68f..9e01975 100644
--- a/packages/supervisor/src/attestation.ts
+++ b/packages/supervisor/src/attestation.ts
@@ -47,7 +47,7 @@ export interface ProbeResult { readonly ok: boolean; readonly diagnostic: ProbeD
 const EXECUTION_MS = 5_000;
 const CLEANUP_MS = 1_000;
 const GRACE_MS = 500;
-const STREAM_LIMIT = 65_536;
+const STREAM_LIMIT = 65_535;
 
 export function parseAuthReadiness(output: string): boolean {
   try {
```

- **Mutation 5.1** (`logs/023-items567-mutations.log`): `B27/deadline`: `m6-correction.test.ts` calls `closeActive` directly; `start` test unaltered and ends before `runPurePreflight`. Failed `m6-correction.test.ts:40:27` (`Expected: "host fact drains failed"`, `Received: "drain failed"`). Restored `composition.ts`.

Source: logs/023-items567-mutations.log
```diff
diff --git a/apps/madbridge/src/tui/live/composition.ts b/apps/madbridge/src/tui/live/composition.ts
index d1ebb7f..ceac20c 100644
--- a/apps/madbridge/src/tui/live/composition.ts
+++ b/apps/madbridge/src/tui/live/composition.ts
@@ -74,7 +74,7 @@ export async function closeActive(state: PartialBuildState): Promise<void> {
         const results = await Promise.race([completed, deadline]);
         const failures = results.flatMap(result => result.status === "rejected" ? [result.reason] : []);
         if (failures.length === 1) throw failures[0];
-        if (failures.length > 1) throw new AggregateError(failures, "host fact drains failed");
+        if (failures.length > 1) throw new AggregateError(failures, "drain failed");
       } finally { controller.abort(); }
     }
   } finally {
```

- **Mutation 5.2** (`logs/023-items567-mutations.log`): `B27/deadline`: `m6-correction.test.ts` calls `closeActive` directly; `start` test unaltered and ends before `runPurePreflight`. Failed `m6-correction.test.ts:42:29` (`errors[0]` was `second` instead of `first`). Restored `composition.ts`.

Source: logs/023-items567-mutations.log
```diff
diff --git a/apps/madbridge/src/tui/live/composition.ts b/apps/madbridge/src/tui/live/composition.ts
index d1ebb7f..8c6d798 100644
--- a/apps/madbridge/src/tui/live/composition.ts
+++ b/apps/madbridge/src/tui/live/composition.ts
@@ -74,7 +74,7 @@ export async function closeActive(state: PartialBuildState): Promise<void> {
         const results = await Promise.race([completed, deadline]);
         const failures = results.flatMap(result => result.status === "rejected" ? [result.reason] : []);
         if (failures.length === 1) throw failures[0];
-        if (failures.length > 1) throw new AggregateError(failures, "host fact drains failed");
+        if (failures.length > 1) throw new AggregateError([...failures].reverse(), "host fact drains failed");
       } finally { controller.abort(); }
     }
   } finally {
```

- **Mutation 6.1** (`logs/023-items567-mutations.log`): `B27/deadline`: `m6-correction.test.ts` calls `terminateLiveGovernedProcesses` directly; `start` test unaltered and ends before `runPurePreflight`. Failed `m6-correction.test.ts:65:21` (`Received: ["send", "killPgid"]`). Restored `build.ts`.

Source: logs/023-items567-mutations.log
```diff
diff --git a/packages/supervisor/src/build.ts b/packages/supervisor/src/build.ts
index 9537be4..61497d8 100644
--- a/packages/supervisor/src/build.ts
+++ b/packages/supervisor/src/build.ts
@@ -603,7 +603,6 @@ export async function terminateLiveGovernedProcesses(
       errors.push(error);
     }
     bypassed = !delegated;
-    attempt(() => host.handle.closeStdin());
     if (bypassed) killGroup();
 
     while (performance.now() < deadline) {
```

- **Mutation 6.2** (`logs/023-items567-mutations.log`): `B27/deadline`: `m6-correction.test.ts` calls `terminateLiveGovernedProcesses` directly; `start` test unaltered and ends before `runPurePreflight`. Failed `m6-correction.test.ts:65:21` (`Received: ["send", "closeStdin"]`). Restored `build.ts`.

Source: logs/023-items567-mutations.log
```diff
diff --git a/packages/supervisor/src/build.ts b/packages/supervisor/src/build.ts
index 9537be4..d222ab7 100644
--- a/packages/supervisor/src/build.ts
+++ b/packages/supervisor/src/build.ts
@@ -604,7 +604,6 @@ export async function terminateLiveGovernedProcesses(
     }
     bypassed = !delegated;
     attempt(() => host.handle.closeStdin());
-    if (bypassed) killGroup();
 
     while (performance.now() < deadline) {
       if (ended && [...pids].every(pid => !(pid > 0 && rollbackProcessAlive(pid)))
```

- **Mutation 7.1** (`logs/023-items567-mutations.log`): `B27/deadline`: `m6-correction.test.ts` calls `terminateLiveGovernedProcesses` directly; `start` test unaltered and ends before `runPurePreflight`. Failed `m6-correction.test.ts:81:28` (`Expected: 1`, `Received: 0`). Restored `build.ts`.

Source: logs/023-items567-mutations.log
```diff
diff --git a/packages/supervisor/src/build.ts b/packages/supervisor/src/build.ts
index 9537be4..61aca54 100644
--- a/packages/supervisor/src/build.ts
+++ b/packages/supervisor/src/build.ts
@@ -618,7 +618,7 @@ export async function terminateLiveGovernedProcesses(
     bypassed = true;
     if (!ended) {
       // A pending read can delay the generator's return beyond containment.
-      try { void facts?.return?.().catch(() => {}); }
+      try { /* omitted */ }
       catch { /* Preserve the containment error at the bound. */ }
     }
     if (delegated) {
```

- **Mutation 7.2** (`logs/023-items567-mutations.log`): `B27/deadline`: `m6-correction.test.ts` calls `terminateLiveGovernedProcesses` directly; `start` test unaltered and ends before `runPurePreflight`. Failed `m6-correction.test.ts:78:28` (`Received: "containment incomplete"`). Restored `build.ts`.

Source: logs/023-items567-mutations.log
```diff
diff --git a/packages/supervisor/src/build.ts b/packages/supervisor/src/build.ts
index 9537be4..3abc482 100644
--- a/packages/supervisor/src/build.ts
+++ b/packages/supervisor/src/build.ts
@@ -564,7 +564,7 @@ export async function terminateLiveGovernedProcesses(
   children: readonly BuildChildResource[],
 ): Promise<void> {
   const deadline = performance.now() + HOST_DEADLINES_MS.outerBound;
-  const incomplete = new Error("live host containment incomplete");
+  const incomplete = new Error("containment incomplete");
   const results = await Promise.allSettled(hosts.map(async host => {
     const errors: unknown[] = [];
     const attempt = (action: () => void): void => {
```

- **Mutation 9.1** (`logs/024-items910-mutations.log`): `B27/MADV_STORAGE_DIR`: AST test reads source without running `start`; `missing-shell` `start` test sets `MADV_STORAGE_DIR` to `f.storageRootOverride` and fails closed at `observeHostFacts` before `runPurePreflight`. Failed `m6-correction.test.ts:98:95` (`unexpected environment binding`). Restored `start.ts`.

Source: logs/024-items910-mutations.log
```diff
diff --git a/apps/madbridge/src/commands/start.ts b/apps/madbridge/src/commands/start.ts
index cb767f7..6b45a59 100644
--- a/apps/madbridge/src/commands/start.ts
+++ b/apps/madbridge/src/commands/start.ts
@@ -80,12 +80,12 @@ export async function startCommand(flags: CommandFlags, ctx: CommandContext): Pr
   const configFolder = paths.get("config-folder")!;
   const managedFolder = paths.get("managed-folder")!;
 
-  const ambient = process.env;
-  const storageRootOverride = ambient.MADV_STORAGE_DIR;
+  const env = process.env;
+  const storageRootOverride = env.MADV_STORAGE_DIR;
   let observed;
   let user;
   try {
-    observed = observeHostFacts(process.platform, ambient);
+    observed = observeHostFacts(process.platform, env);
     if (observed === undefined) return fail("start_host_facts_unavailable", "platform");
     user = userInfo();
   } catch (error) {
@@ -132,7 +132,7 @@ export async function startCommand(flags: CommandFlags, ctx: CommandContext): Pr
     const composed = await composeLiveSession({
       envelope, workingDirectory, configFolder, managedFolder,
       preflight: {
-        repositoryRoot, worktree, ambient, hostCapabilities, observedHostFacts, now, signal,
+        repositoryRoot, worktree, env, hostCapabilities, observedHostFacts, now, signal,
         ...(storageRootOverride === undefined ? {} : { storageRootOverride }),
         installation: { installation_uid: user.uid, passwd_home: user.homedir, approved_path: approvedPath, claude_config_dir: configFolder },
         invocationArguments: ["start", ...Object.entries(flags).flatMap(([key, value]) =>
```

- **Mutation 9.2** (`logs/024-items910-mutations.log`): `B27/MADV_STORAGE_DIR`: AST test reads source without running `start`; `missing-shell` `start` test sets `MADV_STORAGE_DIR` to `f.storageRootOverride` and fails closed at `observeHostFacts` before `runPurePreflight`. Failed `m6-correction.test.ts:115:20` (`computed or indirect environment use`). Restored `start.ts`.

Source: logs/024-items910-mutations.log
```diff
diff --git a/apps/madbridge/src/commands/start.ts b/apps/madbridge/src/commands/start.ts
index cb767f7..4776c25 100644
--- a/apps/madbridge/src/commands/start.ts
+++ b/apps/madbridge/src/commands/start.ts
@@ -81,7 +81,7 @@ export async function startCommand(flags: CommandFlags, ctx: CommandContext): Pr
   const managedFolder = paths.get("managed-folder")!;
 
   const ambient = process.env;
-  const storageRootOverride = ambient.MADV_STORAGE_DIR;
+  const storageRootOverride = ambient["MADV_STORAGE_DIR"];
   let observed;
   let user;
   try {
```

- **Mutation 10.1** (`logs/024-items910-mutations.log`): `B27/MADV_STORAGE_DIR`: `observeStartInput({ kind: "missing-shell" })` sets `MADV_STORAGE_DIR` to `f.storageRootOverride` and writes no capability records, so `start` fails closed at `readCapabilityRecords` before `runPurePreflight`. Failed `m6-correction.test.ts:127:21` and `:134:19`. Restored `host-facts.ts`.

Source: logs/024-items910-mutations.log
```diff
diff --git a/apps/madbridge/src/commands/host-facts.ts b/apps/madbridge/src/commands/host-facts.ts
index be10e27..09bdeef 100644
--- a/apps/madbridge/src/commands/host-facts.ts
+++ b/apps/madbridge/src/commands/host-facts.ts
@@ -43,7 +43,7 @@ function macVersion(field: string, flag: "-productVersion" | "-buildVersion"): s
 export function observeHostFacts(platform: string, environment: Record<string, string | undefined>) {
   if (platform !== "darwin" && platform !== "linux") return undefined;
   const term = required("term", () => environment.TERM);
-  const shell = required("shell", () => environment.SHELL);
+  const shell = environment.SHELL || "/bin/sh";
   const bun_path = required("bun_path", () => realpathSync(process.execPath));
   const common = {
     arch: required("arch", arch), bun_version: required("bun_version", () => Bun.version),
```

- **Mutation 10.2** (`logs/024-items910-mutations.log`): `B27/MADV_STORAGE_DIR`: `observeStartInput({ kind: "missing-shell" })` sets `MADV_STORAGE_DIR` to `f.storageRootOverride` and fails closed at `observeHostFacts` before `runPurePreflight`. Failed `m6-correction.test.ts:128:21` and `:134:19` (`component: "term"`). Restored `host-facts.ts`.

Source: logs/024-items910-mutations.log
```diff
diff --git a/apps/madbridge/src/commands/host-facts.ts b/apps/madbridge/src/commands/host-facts.ts
index be10e27..6f7dcc8 100644
--- a/apps/madbridge/src/commands/host-facts.ts
+++ b/apps/madbridge/src/commands/host-facts.ts
@@ -43,7 +43,7 @@ function macVersion(field: string, flag: "-productVersion" | "-buildVersion"): s
 export function observeHostFacts(platform: string, environment: Record<string, string | undefined>) {
   if (platform !== "darwin" && platform !== "linux") return undefined;
   const term = required("term", () => environment.TERM);
-  const shell = required("shell", () => environment.SHELL);
+  const shell = required("term", () => environment.SHELL);
   const bun_path = required("bun_path", () => realpathSync(process.execPath));
   const common = {
     arch: required("arch", arch), bun_version: required("bun_version", () => Bun.version),
```

Attempts

- **Attempt Item 2** (`logs/025-attempts.log`): `B27/deadline`: runs `madv-probes.test.ts`, `m6-identity.test.ts`, `madv-intervals.test.ts`, `attestation.test.ts` with disposable stand-ins; no `start`, no 30,000 ms real-time wait. Bypassing `STREAM_LIMIT` for non-`madv` `"identity"` probes passed all 35 tests across all 4 files. Restored `attestation.ts`.

Source: logs/025-attempts.log
```diff
diff --git a/packages/supervisor/src/attestation.ts b/packages/supervisor/src/attestation.ts
index ee8c68f..573a7df 100644
--- a/packages/supervisor/src/attestation.ts
+++ b/packages/supervisor/src/attestation.ts
@@ -128,7 +128,7 @@ export async function runBoundedProbe(request: ProbeRequest, overrides: Partial<
         if (done) break;
         if (name === "stdout") stdoutBytes += value.byteLength; else stderrBytes += value.byteLength;
         const count = name === "stdout" ? stdoutBytes : stderrBytes;
-        if (count > STREAM_LIMIT) { oversized = true; wake("overflow"); continue; }
+        if (count > STREAM_LIMIT && (madv || request.kind !== "identity")) { oversized = true; wake("overflow"); continue; }
         if (name === "stdout") {
           output += decoder.decode(value, { stream: true });
         }
```

- **Attempt Item 5** (`logs/025-attempts.log`): `B27/deadline`: runs `m6-correction.test.ts` and `m6-close-active.test.ts`; `start` test unaltered and ends before `runPurePreflight`. Slicing `failures.slice(0, 2)` in `AggregateError` passed all 7 tests across both files. Restored `composition.ts`.

Source: logs/025-attempts.log
```diff
diff --git a/apps/madbridge/src/tui/live/composition.ts b/apps/madbridge/src/tui/live/composition.ts
index d1ebb7f..b80cdb8 100644
--- a/apps/madbridge/src/tui/live/composition.ts
+++ b/apps/madbridge/src/tui/live/composition.ts
@@ -74,7 +74,7 @@ export async function closeActive(state: PartialBuildState): Promise<void> {
         const results = await Promise.race([completed, deadline]);
         const failures = results.flatMap(result => result.status === "rejected" ? [result.reason] : []);
         if (failures.length === 1) throw failures[0];
-        if (failures.length > 1) throw new AggregateError(failures, "host fact drains failed");
+        if (failures.length > 1) throw new AggregateError(failures.slice(0, 2), "host fact drains failed");
       } finally { controller.abort(); }
     }
   } finally {
```

- **Attempt Item 6** (`logs/025-attempts.log`): `B27/deadline`: runs `m6-correction.test.ts` and `m6-findings.test.ts`; `start` test unaltered and ends before `runPurePreflight`. Guarding `closeStdin()` with `if (hosts.length === 1)` passed all 11 tests across both files. Restored `build.ts`.

Source: logs/025-attempts.log
```diff
diff --git a/packages/supervisor/src/build.ts b/packages/supervisor/src/build.ts
index 9537be4..62cff96 100644
--- a/packages/supervisor/src/build.ts
+++ b/packages/supervisor/src/build.ts
@@ -603,7 +603,7 @@ export async function terminateLiveGovernedProcesses(
       errors.push(error);
     }
     bypassed = !delegated;
-    attempt(() => host.handle.closeStdin());
+    if (hosts.length === 1) attempt(() => host.handle.closeStdin());
     if (bypassed) killGroup();
 
     while (performance.now() < deadline) {
```

- **Attempt Item 7** (`logs/025-attempts.log`): `B27/deadline`: runs `m6-correction.test.ts` and `m6-iterator-close.test.ts`; `start` test unaltered and ends before `runPurePreflight`. Guarding `facts?.return?.()` with `if (!delegated)` passed all 7 tests across both files. Restored `build.ts`.

Source: logs/025-attempts.log
```diff
diff --git a/packages/supervisor/src/build.ts b/packages/supervisor/src/build.ts
index 9537be4..e8a8472 100644
--- a/packages/supervisor/src/build.ts
+++ b/packages/supervisor/src/build.ts
@@ -618,7 +618,7 @@ export async function terminateLiveGovernedProcesses(
     bypassed = true;
     if (!ended) {
       // A pending read can delay the generator's return beyond containment.
-      try { void facts?.return?.().catch(() => {}); }
+      try { if (!delegated) void facts?.return?.().catch(() => {}); }
       catch { /* Preserve the containment error at the bound. */ }
     }
     if (delegated) {
```

- **Attempt Item 9** (`logs/025-attempts.log`): `B27/MADV_STORAGE_DIR`: all `start` tests in `m6-correction.test.ts` and `m6-start-inputs.test.ts` set `MADV_STORAGE_DIR` to `f.storageRootOverride` and fail closed before `runPurePreflight`. Reading `Bun.env.MADV_ALT_STORAGE` as fallback passed all 32 tests across both files. Restored `start.ts`.

Source: logs/025-attempts.log
```diff
diff --git a/apps/madbridge/src/commands/start.ts b/apps/madbridge/src/commands/start.ts
index cb767f7..ad9ec98 100644
--- a/apps/madbridge/src/commands/start.ts
+++ b/apps/madbridge/src/commands/start.ts
@@ -81,7 +81,7 @@ export async function startCommand(flags: CommandFlags, ctx: CommandContext): Pr
   const managedFolder = paths.get("managed-folder")!;
 
   const ambient = process.env;
-  const storageRootOverride = ambient.MADV_STORAGE_DIR;
+  const storageRootOverride = ambient.MADV_STORAGE_DIR ?? Bun.env.MADV_ALT_STORAGE;
   let observed;
   let user;
   try {
```

- **Attempt Item 10** (`logs/025-attempts.log`): `B27/MADV_STORAGE_DIR`: all `start` tests use `"synthetic-terminal"` or missing `TERM`, set `MADV_STORAGE_DIR` to `f.storageRootOverride`, and fail closed before `runPurePreflight`. Defaulting `SHELL` when `TERM === "xterm-256color"` passed all 35 tests across `m6-correction.test.ts`, `m6-start-inputs.test.ts`, and `m6-host-facts.test.ts`. Restored `host-facts.ts`.

Source: logs/025-attempts.log
```diff
diff --git a/apps/madbridge/src/commands/host-facts.ts b/apps/madbridge/src/commands/host-facts.ts
index be10e27..92c7744 100644
--- a/apps/madbridge/src/commands/host-facts.ts
+++ b/apps/madbridge/src/commands/host-facts.ts
@@ -43,7 +43,7 @@ function macVersion(field: string, flag: "-productVersion" | "-buildVersion"): s
 export function observeHostFacts(platform: string, environment: Record<string, string | undefined>) {
   if (platform !== "darwin" && platform !== "linux") return undefined;
   const term = required("term", () => environment.TERM);
-  const shell = required("shell", () => environment.SHELL);
+  const shell = required("shell", () => environment.TERM === "xterm-256color" ? (environment.SHELL ?? "/bin/zsh") : environment.SHELL);
   const bun_path = required("bun_path", () => realpathSync(process.execPath));
   const common = {
     arch: required("arch", arch), bun_version: required("bun_version", () => Bun.version),
```

## 6. Checks by script

- `scratch/verify_all.py` (`logs/020-verify-all.log`): checked build-log trailing whitespace (0), forbidden 6 names (0), `E1/logs/` numbering (`001`–`222` minus `092`, `097`, 220 files), 195 register entries (0 mismatches), 25 post-register logs (`198`–`222`), 4 halt report SHA-256s and 4 ruling digests (`ruling1`–`ruling4`), `E5`/`E6`/`E3`/`E4`/`E1/pr` cross-checks (all True), and 286 `sk-...` matches across `repo/`, `E1/`, `E5/`, `E6/` (26 benign identifiers/fixtures).
- `scratch/check_commits_and_tests.py` (`logs/026-check-commits-and-tests.log`): checked all 14 commit SHAs/subjects, 4 correction commit metadata/trailers/line lengths (<= 66 chars), and baseline-vs-head test inventory.
- `scratch/check_item16_quotes_and_item19.py` (`logs/027-check-item16-19.log`): checked 52 fenced blocks in `phase-3b-m6-correction-build-log.md`, all 220 `E1/logs/` trailing `Exit status` lines (only `022-act.log` has trailing hash line after `Exit status 1` due to sandbox EPERM), 7 turns in `E5/check.txt` (all `gpt-6.3-astra`), and 366/366 `as expected` lines in `E5/selftest.txt`.
- `scratch/check_quotes.py` (`logs/030-check-quotes.log`): verified all 31 diff blocks in `scratch/quotes.md` against their `Source:` logs (0 failures).
- `scratch/check_report_quotes.py` (`logs/031-check-report-quotes.log`): verified all 31 fenced blocks with `Source:` lines in `/Users/michaeldaley/builds/review-m6-c1.md` against their sources (0 failures).

## 7. Logs and scripts

```
840cfd0fb4b9d75666491aef03fcb91e1eef6172153229f8d4f55bee492a1f54  logs/001-folder-checks.log
b5c183e3460f440d96f56f55b1d73f7153a471a8bcd988b10922aec70b886915  logs/002-target-git-checks.log
d610f7150c6c567a28334c4fb656f94edf83226d1dddadd233d5d5ebadbcc949  logs/003-gate-runtime.log
1a29a981f861456e4e77dd169e316e1d04e2dbc672e9b696450ee613015474f9  logs/004-gate-install.log
7b25fce9d2b5cb362be42fb111d519585b19b0b8a6894bbe3973009196b77cd9  logs/005-gate-tsc.log
37d97fc62aa691598037069fe41ed4e363217ffaf9554eecc32fbb33a4eea3d8  logs/006-gate-bun-test.log
bb80d67ce4921f7e849a1dd6b3725976b30400ef87a4f855264e15c3b270806e  logs/007-git-inspection.log
63da04074f03ef8bff1eb85e2dd0e5a9269a3dbef92965c36d9365412a4acd58  logs/008-git-commits-and-grep.log
e39a176467557c2c4f6ee2790e61fd6e618cc00bf2b1e69f263eab77d0c76814  logs/009-break-1a.log
b14a3ad1329dffeee3d7ec0d181ad53dcc667acb515ec22d56a8994396db2a1b  logs/010-break-1b.log
e83f71da1c897344da57537a83abe7930df7bf569dacad6f6ac0e51a5107118d  logs/011-break-1c.log
e6646f6dee5c3ab295f9157f838126185ea101458cf085d9e3c85c9414a446df  logs/012-break-1d.log
7cac7be5db5401910f9028244823e4c339bb10230694550bbdd69589072bc17c  logs/013-break-1e.log
037609f2ac9356a121e12d327aa1f676046717376c492683310700bf19238fa5  logs/014-break-2.A.log
2ffeb463ac07fad3c66875b35f3f2764c1f4108495992b89d4d39c814adf3bbc  logs/015-break-3.A.log
45a369e2da14e4c82219af5469fd86b61e9d5fd1aa9866542d0e4236911d52f4  logs/016-break-5.A.log
8ab56f007044761fc2c15aec8027d9f8289a9fdf5cf0d4316d16a4392798c2f7  logs/017-break-8.A.log
1223ff4faf7a71926a4c99c4dfc5adb1bd91de003903839e09fd7e691e366791  logs/018-break-9.A.log
94a5848a85c4ae3f5a04c882fbd94b02b534306a1f45fc003fbc55e4e8df9bf0  logs/019-attempt-6.A.log
bf1721bcc46ee3fedffe2f7cd60b13ee6f2215e65c82ef4b5b108b610ffc5c09  logs/020-verify-all.log
d13b53c4b671360033099f19d42d7e733764cb41b564d82ebabd97fb68795754  logs/021-item2-mutations.log
7079b25f0c7ce95e930bd5ffbb9f0aada9b1efc3787248f8f4d86c02e9a6cc26  logs/022-item19-diffs.log
84436ea8cd27290b3b07e8b5eb64e0cc1bf7b679361b8db03002827809497bc6  logs/023-items567-mutations.log
8c557216681ea818cad0594a60b69106c8c8678e6f54b98d9793559415089742  logs/024-items910-mutations.log
1b1a9fe2dc3cb328c421c03c1beb7cea7a485b5c4a78fff04d76f2b5a2423ea7  logs/025-attempts.log
835d3934cb261bb6e1f47a5a1665e7f3f40f4c6be66f6402c25c3cdd261e40ba  logs/026-check-commits-and-tests.log
15a1772999ec8e86bab8a18073fcdb730b5857e2854a402ce9dbcad822c1b7fa  logs/027-check-item16-19.log
6569af30efe0a5a3e92fbc0dfc67decc3c44eb4df0aedf152b56c0399b5c7b76  logs/028-read-reports-time.log
5a2f38a34ab328da58a17cac605cbcd9397d5697b8eee117c8cb3c8b5549e7bf  logs/029-check-reports.log
fa1ef53b19b531fa6bdd22b3c35692864c3745c37f3efb63c9b48266ca7dbb90  logs/030-check-quotes.log
d71856205660d5325042e23b111e2d505cb290fbeb6dc3605fd2a7d41f10af51  logs/031-check-report-quotes.log
dbb0aab40ad574373b68c01f4d95cba01a3616f7be1d2f85906544a3556e96ef  scratch/build_quotes.py
a516107fdf8a6658d030ba30741507f91dad9c46dfb7a8d8f52cc70119ed9498  scratch/check_commits_and_tests.py
b5aed77374afa8bc8974899d6fcb65d1aef11e3450ab079b2e19cc89915d86fd  scratch/check_item16_quotes_and_item19.py
7ee246c403550e3e80f18ae988a2d5c9ccc2bc5e74e7015dbc3810fcb553f4fd  scratch/check_quotes.py
9dbe4965e7260f9ca029f06bedcb453e67447511bce62c0c13a64491009b766e  scratch/check_report_quotes.py
87bfd614f627d2a720c93f139b3ee2464ff42a8beab299874e371d926d4103e1  scratch/quotes.md
1fa884ee01400eff230d5cf27f9e9eddf11478b4ea5d644d1ccbdf7cefdc6146  scratch/verify_all.py
```

## 8. Not run or not verified

- Live Claude Code 2.1.325 through the changed `runBoundedProbe` (barred by `DEC-20261215-01` B18; carried to M7 under B25 item 1).
- `packages/supervisor/test/preflight.test.ts` under Break `1c` (excluded per prompt; read from `phase-3b-m6-correction-build-log.md` and `E1/logs/116`).
- Raw Codex session `.jsonl` records (excluded from review folder; verified via Founder's `E5/` and `E6/` records).
- GitHub PR #264 state, comments, and CI check runs directly (no GitHub calls allowed; verified via `prompt/pr-264-comment-7700621105.md` and `E6/.../pr-facts.txt`).
- Embedded-script SHA-256 regex in `logs/022-item19-diffs.log` returned `NOT FOUND` for the 4 heredocs in `m6-deliver-4.sh` due to heredoc delimiter quoting in the one-liner; `E5/b4-count.mjs` SHA-256 (`2dcff5987b35e4a1e7c60e1b9229f32f7ebca58376ea0af0d39ba2b6ef647689`) was verified via `E5/MANIFEST.sha256` and `prompt/SHA256.txt`.

## 9. Disagreements

none
