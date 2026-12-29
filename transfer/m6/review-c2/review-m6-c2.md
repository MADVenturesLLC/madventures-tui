# Tier-2 Review of PR 264 (Phase 3B M6 Second Correction) at b22909b96b5a6066769430e40e2486da18884498

## 1. Identity and head

- Reviewer-Id: antigravity
- Role-Id: reviewer
- Reviewed head: b22909b96b5a6066769430e40e2486da18884498 (tree `23724728609678f8fdf8d149cf908c6fa84fca0b`)
- Checkout HEAD: `b22909b96b5a6066769430e40e2486da18884498` (`git -C repo rev-parse HEAD`, working tree clean)
- Binding base: `998bf121e7b83aeca6ed9c84618ccc632760dc82`
- Starting head of correction: `cefbef52bdc17b7b10d2292dbf88ae91d7a8922d` (tree `6d2acf7a734978b91fa8a0ff761a337b283eab9f`)
- Local main at push: `f590d2aebddf7cf73cd65fb79763a9ba144ec5ab` (parents `72ec411b535bde34b141dcfb9c4b79c2dadf63ea` and `158d702088728d41b7bd6274839666e03d7d9522`)
- Harness: Antigravity
- Model: Gemini Hydrogen (Medium)
- Active workspaces as shown by harness: `/Users/michaeldaley`, `/Users/michaeldaley/MADVenturesOPs`, `/Users/michaeldaley/builds/review-m6-c2` (Command Working Directory: `/Users/michaeldaley/builds/review-m6-c2`)
- Host: Darwin arm64 (macOS, `pwd` = `/Users/michaeldaley/builds/review-m6-c2`)
- Folder checks: all `shasum -a 256 -c` checks in `prompt/`, `E1/`, `E1/m6/`, `prompt/` vs `E1/prompt-SHA256.txt`, `E3/logs/`, `E4/logs/`, `E5/`, and `E6/` passed with no unlisted files (E5 `MANIFEST.sha256` uses `./` prefixes for its 6 listed files, all 6 verified OK).
- Independence: I did not write, plan, or direct any part of this work, took no part in the review of M6 or of its first correction, and saw no material of either before this session's prompt.
- Claims read timestamp: Review items 1 to 7 and 9 to 12 were reviewed from the code, acts, evidence, and logs before reading the commit messages, PR description, and final report at `2026-12-29T14:49:13Z` (`logs/046-read-claims-and-commits.log`).

## 2. Verdict

PASS

Item 1 (The branch, and what is unchanged): PASS — `git -C repo rev-list --reverse 998bf121e7b83aeca6ed9c84618ccc632760dc82..HEAD` lists exactly the 17 commits in order, each with a single parent, starting from `998bf121e7b83aeca6ed9c84618ccc632760dc82`. From `cefbef52bdc17b7b10d2292dbf88ae91d7a8922d` to `HEAD`, only `packages/supervisor/src/attestation.ts` (M), `packages/supervisor/test/attestation.test.ts` (M), and `docs/verification/phase-3b-m6-correction-2-build-log.md` (A) changed; all other files and all four `test/phase3a/harness-separation.test.ts` pins match byte-for-byte.
Item 2 (The commits): PASS — Commit 1 (`461fe63de0db63c2a6fdd3a64475d9afbbea95a8`) adds `docs/verification/phase-3b-m6-correction-2-build-log.md` alone; commit 2 (`1da14cd842320e2e1b51ad2c62e41e97720431f5`) modifies `packages/supervisor/src/attestation.ts` and `packages/supervisor/test/attestation.test.ts` alone; commit 3 (`b22909b96b5a6066769430e40e2486da18884498`) modifies the build log alone. All three have author and committer `daley40-lab <293512385+daley40-lab@users.noreply.github.com>`, all lines <= 72 chars, item/clause/file citations, and exact final trailers `Role-Id: builder`, `Actor-Id: session:codex/3b-m6-c2`, `Execution-Surface: codex`.
Item 3 (The limit): PASS — `CLAUDE_IDENTITY_STDOUT_LIMIT = 1_048_576` is selected in `consume` only when `name === "stdout" && request.kind === "identity" && !madv`, permitting exactly 1,048,576 raw bytes and failing on byte 1,048,577 as `identity_mismatch`; all other streams/probes keep `STREAM_LIMIT = 65_536`. Deadlines, cleanup/grace, clean-result predicate, post-exit parsing, fixed inputs, `firstInit`/`parseIdentity`, and 6-field diagnostics are unchanged; no computed calls or imports were added and `harness-separation.test.ts` passes.
Item 4 (The new tests): PASS — `packages/supervisor/test/attestation.test.ts` adds 114 lines after line 107 with 0 lines removed or modified. All five tests prove B14 items 1–5 (with multi-byte UTF-8 characters in T2 and T3), route through the local `runBoundedProbe` helper at lines 23–29 (B14.7), and `madv-probes.test.ts` lines 88–98 are unchanged (B14.6). No test is skipped/only/todo, waits in real time, reads Founder folders, or uses a real key.
Item 5 (The breaks): PASS — All six breaks L1–L6 were applied after commit 2, failed the exact target assertions (L1 at lines 151 and 174; L2 at line 177; L3 at line 189; L4 at line 198; L5 at `madv-probes.test.ts:93`; L6 at lines 198, 214, and `madv-probes.test.ts:93`) and not by timeout, and each was restored to `80c66540aea9915e3d1a756a10c27449ad7e9d6e312512634bab6580c0dc0ea6` before the next. `E1/pr/declined-breaks.txt` is `none`.
Item 6 (What may run): PASS — No test, gate, break, or delivery command ran `start` past `runPurePreflight`, probed a real surface, made a live call, used a real key, added an approval source, or sent network traffic other than `bun install --frozen-lockfile`. No real capture or key-shaped string (`sk-cp-`/`sk-ant-`) appears in changed files or E1/E5/E6.
Item 7 (The build log): PASS — Opening section (lines 1–995) was unchanged by commit 3; closing section records all diffs, test table, B14.6 proof, L1–L6 diffs/results/restores, full run, B16 limitations, declarations, standing-ruling uses, and deviations; gaps are marked, no trailing whitespace, none of the six names, no Founder config paths, and no secrets.
Item 8 (The build log against the logs): PASS — All 159 register entries (001–159) exist in `E1/logs/` with matching SHA-256; logs 001–243 each appear once; logs 160–233 are accounted for in `E1/pr/m6-c2-report.md` (logs 234–243 were written after the immutable report while auditing it); 42 of 43 quoted log blocks match their logs verbatim (the 1 non-match is `(empty output)` representing the 0-byte `logs/010-agents-status.log`).
Item 9 (The gates and the load): PASS — Baseline (`2274 pass, 0 fail across 206 files`), full run at C1 (`2279 pass, 0 fail`), and gates at head (`2279 pass, 0 fail`, `bun.lock` unchanged at `a4456b4e2133404912b477ccf0196e4cfa41aed132f117d5ef85d4a25ce99830`, `bunx tsc --noEmit` silent) all passed with runtime checks and logged load waits < 2.0, and no test was rerun unchanged after failure.
Item 10 (The Founder's runs): PASS — `E3` (MacBook, Bun 1.4.2) and `E4` (Ubuntu, Bun 1.4.1) each show frozen install, silent `bunx tsc --noEmit`, and bare `bun test` passing `2279 pass, 0 fail across 206 files` with 0 skipped/todo; `E6/.../b17/` agrees with `E3` and `E4` on head, runtime, `bun.lock`, counts, and results.
Item 11 (The session record and the configuration): PASS — `E5/check.txt` and `E5/b4.txt` record 1 session (`rollout-2026-12-28T17-18-58-01a2bebc-40cb-7050-a170-73ea91da2d14.jsonl`), 1 turn, `gpt-6.3-astra` in all 128 model fields, `effort persistent`, `on-request`, `user`, `workspace-write`, `network access false`, 97 `exec` and 25 `wait` calls, 0 unparsed inputs, 0 occurrences of the six names, 0 `eval`/`Function`/`load`/`store`/computed-callee calls, and `CHECK_OK` / `B4_OK`; `E5/selftest.txt` shows 366/366 cases as expected (`SELFTEST_OK`); `E5/governed-config.txt` and `E6` record `ac2edbdc569ca62519a81c78b3b0f27a0f257099f8e7e2837e63d27152b87be5`, bound by Addendum 1 B1 and B2.
Item 12 (The delivery): PASS — `m6-deliver-6.sh` differs from `m6-deliver-5.sh` only as Addendum 1 B3 states; `E6` confirms all pre-push checks passed before fast-forward push to `b22909b96b5a6066769430e40e2486da18884498`, PR 264 title/body update while remaining a draft with comments `7700621105`, `7714518725`, `7757016351` unchanged, and `E6` manifests/hashes match `E3`, `E4`, `E1`, `prompt/`, and `repo/`.
Item 13 (The description and the report): PASS — `E1/pr/pr-title.txt` is 1 line of 64 chars (<= 72, no `[`); `prompt/pr-264-description.md` covers the whole branch, preserves M6's earlier text where unchanged, documents B10–B17, limitations, deviations, and ends with the three trailers; `E1/pr/m6-c2-report.md` has one `Head:` line (`b22909b96b5a6066769430e40e2486da18884498`), no square brackets, no bare `---` lines, and matches the commits and logs.
Item 14 (The deviations): PASS — Listed deviations (DEC-20261129-01 B11.2–5 uses, `founder-act` mode bit restore, wait excerpt completion in log 166, and Addendum 1 B1–B2 configuration/persistent mode) match the logs and records; no unlisted deviation was found.

## 3. Findings

none

## 4. What you executed

- Folder & manifest checksum checks (`logs/001-initial-and-folder-checks.log`): exit 0, all `shasum -a 256 -c` checks passed.
- Target, git ancestry, diff, grep, and separation pin checks (`logs/002-target-and-git-checks.log`, `logs/007-code-diff-and-s.log`, `logs/008-deliver-diff-and-buildlog-checks.log`, `logs/046-read-claims-and-commits.log`, `logs/047-report-checks.log`, `logs/048-pr-body-diff.log`): exit 0.
- Bun runtime check (`logs/003-runtime-check.log`): exit 0 (`/Users/michaeldaley/.bun/bin/bun`, version `1.4.2`, revision `744846f844374847c902b5e7fd59b4342a51ef99`, SHA-256 `35d20dd0263e5c950194434b925454fdfa9ba6e4467da960410fa05b08a7a5b5`, `bunx -> bun`).
- Gate 1: `bun install --frozen-lockfile` (`logs/004-gate-install.log`): uptime `9:38  up 9 days, 15:36, 10 users, load averages: 1.68 2.55 2.85`, start `2026-12-29T14:38:49Z`, end `2026-12-29T14:38:49Z`, exit 0, `bun.lock` unchanged at `a4456b4e2133404912b477ccf0196e4cfa41aed132f117d5ef85d4a25ce99830`, `packages/founder-act/src/main.ts` mode `100644 -> 100755` restored via `git checkout`.
- Gate 2: `bunx tsc --noEmit` (`logs/005-gate-tsc.log`): uptime `9:38  up 9 days, 15:36, 10 users, load averages: 1.68 2.55 2.85`, start `2026-12-29T14:38:53Z`, end `2026-12-29T14:38:55Z`, exit 0, no output.
- Gate 3: bare `bun test` (`logs/006-gate-bun-test.log`, `logs/009-gate-bun-test-summary.log`): uptime `9:38  up 9 days, 15:36, 10 users, load averages: 2.05 2.60 2.86`, start `2026-12-29T14:38:59Z`, end `2026-12-29T14:45:41Z`, exit 0, `2279 pass`, `0 fail`, `29524 expect() calls` across `206` files, 0 skipped/todo.

Source: logs/006-gate-bun-test.log
```text
(pass) finding 2 — usage errors are decided before any connection > valid usage through runCli connects exactly once and sends exactly one CreateRoom [0.24ms]

 2279 pass
 0 fail
 29524 expect() calls
```

- Breaks L1–L6 (`logs/010-L1-diff.log` to `logs/023-L6-madv-test.log`): each ran with `uptime` logged before Bun, restored and verified to `80c66540aea9915e3d1a756a10c27449ad7e9d6e312512634bab6580c0dc0ea6`.
- Mutations M1–M4 and attempts A1–A2 (`logs/024-M1-diff.log` to `logs/041-A2-m6id-test.log`): each ran with `uptime` logged before Bun, restored and verified to `80c66540aea9915e3d1a756a10c27449ad7e9d6e312512634bab6580c0dc0ea6`.
- Item 8, 11, 12 check scripts (`logs/043-check-item-8.log` to `logs/045-check-item-12.log`): uptime `9:49  up 9 days, 15:46, 10 users, load averages: 1.85 2.30 2.56`, all exit 0.
- Quote verification script (`logs/049-check-quotes.log`): uptime `9:49  up 9 days, 15:46, 10 users, load averages: 2.21 2.31 2.55`, `quotes_checked=15 failed=0`, exit 0.
- Section 7 `find logs scratch -type f | LC_ALL=C sort | xargs shasum -a 256`: run once to terminal after `logs/` and `scratch/` were final.
- `HOW TO DELIVER` checks (`awk` heading count and Section 7 `grep` verification): run to terminal after writing `/Users/michaeldaley/builds/review-m6-c2.md`.
- Compaction re-reads: none (no compaction occurred).

## 5. Mutations, breaks and attempts

Code under review at head:

Source: repo/packages/supervisor/src/attestation.ts:47-51
```ts
const EXECUTION_MS = 5_000;
const CLEANUP_MS = 1_000;
const GRACE_MS = 500;
const STREAM_LIMIT = 65_536;
const CLAUDE_IDENTITY_STDOUT_LIMIT = 1_048_576;
```

Source: repo/packages/supervisor/src/attestation.ts:123-139
```ts
  async function consume(stream: ReadableStream<Uint8Array>, name: "stdout" | "stderr") {
    const limit = name === "stdout" && request.kind === "identity" && !madv
      ? CLAUDE_IDENTITY_STDOUT_LIMIT : STREAM_LIMIT;
    const reader = stream.getReader(); readers.push(reader);
    const decoder = new TextDecoder();
    try {
      while (true) {
        const { value, done } = await reader.read();
        if (done) break;
        if (name === "stdout") stdoutBytes += value.byteLength; else stderrBytes += value.byteLength;
        const count = name === "stdout" ? stdoutBytes : stderrBytes;
        if (count > limit) { oversized = true; wake("overflow"); continue; }
        if (name === "stdout") {
          output += decoder.decode(value, { stream: true });
        }
      }
      if (name === "stdout") output += decoder.decode();
```

Builder's breaks L1 to L6

L1 (restore Claude identity stdout limit to `65_536`): failed `attestation.test.ts` (24 pass, 2 fail) at lines 151 and 174 (`logs/011-L1-test.log`), matching the build log.

Source: logs/010-L1-diff.log
```diff
diff --git a/packages/supervisor/src/attestation.ts b/packages/supervisor/src/attestation.ts
index d4c0f4f..3e4cbb3 100644
--- a/packages/supervisor/src/attestation.ts
+++ b/packages/supervisor/src/attestation.ts
@@ -48,7 +48,7 @@ const EXECUTION_MS = 5_000;
 const CLEANUP_MS = 1_000;
 const GRACE_MS = 500;
 const STREAM_LIMIT = 65_536;
-const CLAUDE_IDENTITY_STDOUT_LIMIT = 1_048_576;
+const CLAUDE_IDENTITY_STDOUT_LIMIT = 65_536;
 
 export function parseAuthReadiness(output: string): boolean {
   try {
```

L2 (raise Claude identity stdout limit to `1_048_577`): failed `attestation.test.ts` (25 pass, 1 fail) at line 177 (`logs/013-L2-test.log`), matching the build log.

Source: logs/012-L2-diff.log
```diff
diff --git a/packages/supervisor/src/attestation.ts b/packages/supervisor/src/attestation.ts
index d4c0f4f..a6e81f4 100644
--- a/packages/supervisor/src/attestation.ts
+++ b/packages/supervisor/src/attestation.ts
@@ -48,7 +48,7 @@ const EXECUTION_MS = 5_000;
 const CLEANUP_MS = 1_000;
 const GRACE_MS = 500;
 const STREAM_LIMIT = 65_536;
-const CLAUDE_IDENTITY_STDOUT_LIMIT = 1_048_576;
+const CLAUDE_IDENTITY_STDOUT_LIMIT = 1_048_577;
 
 export function parseAuthReadiness(output: string): boolean {
   try {
```

L3 (extend `1_048_576` to Claude identity stderr): failed `attestation.test.ts` (25 pass, 1 fail) at line 189 (`logs/015-L3-test.log`), matching the build log.

Source: logs/014-L3-diff.log
```diff
diff --git a/packages/supervisor/src/attestation.ts b/packages/supervisor/src/attestation.ts
index d4c0f4f..7bf7773 100644
--- a/packages/supervisor/src/attestation.ts
+++ b/packages/supervisor/src/attestation.ts
@@ -121,7 +121,7 @@ export async function runBoundedProbe(request: ProbeRequest, overrides: Partial<
     });
   }
   async function consume(stream: ReadableStream<Uint8Array>, name: "stdout" | "stderr") {
-    const limit = name === "stdout" && request.kind === "identity" && !madv
+    const limit = request.kind === "identity" && !madv
       ? CLAUDE_IDENTITY_STDOUT_LIMIT : STREAM_LIMIT;
     const reader = stream.getReader(); readers.push(reader);
     const decoder = new TextDecoder();
```

L4 (extend `1_048_576` to all non-madv stdout, including Claude auth): failed `attestation.test.ts` (25 pass, 1 fail) at line 198 (`logs/017-L4-test.log`), matching the build log.

Source: logs/016-L4-diff.log
```diff
diff --git a/packages/supervisor/src/attestation.ts b/packages/supervisor/src/attestation.ts
index d4c0f4f..9200a56 100644
--- a/packages/supervisor/src/attestation.ts
+++ b/packages/supervisor/src/attestation.ts
@@ -121,7 +121,7 @@ export async function runBoundedProbe(request: ProbeRequest, overrides: Partial<
     });
   }
   async function consume(stream: ReadableStream<Uint8Array>, name: "stdout" | "stderr") {
-    const limit = name === "stdout" && request.kind === "identity" && !madv
+    const limit = name === "stdout" && !madv
       ? CLAUDE_IDENTITY_STDOUT_LIMIT : STREAM_LIMIT;
     const reader = stream.getReader(); readers.push(reader);
     const decoder = new TextDecoder();
```

L5 (extend `1_048_576` to all identity stdout, including madv-surface): passed `attestation.test.ts` (26 pass, 0 fail, `logs/019-L5-test.log`) and failed `madv-probes.test.ts` (7 pass, 1 fail) at line 93 (`logs/020-L5-madv-test.log`), matching the build log.

Source: logs/018-L5-diff.log
```diff
diff --git a/packages/supervisor/src/attestation.ts b/packages/supervisor/src/attestation.ts
index d4c0f4f..7e4a83e 100644
--- a/packages/supervisor/src/attestation.ts
+++ b/packages/supervisor/src/attestation.ts
@@ -121,7 +121,7 @@ export async function runBoundedProbe(request: ProbeRequest, overrides: Partial<
     });
   }
   async function consume(stream: ReadableStream<Uint8Array>, name: "stdout" | "stderr") {
-    const limit = name === "stdout" && request.kind === "identity" && !madv
+    const limit = name === "stdout" && request.kind === "identity"
       ? CLAUDE_IDENTITY_STDOUT_LIMIT : STREAM_LIMIT;
     const reader = stream.getReader(); readers.push(reader);
     const decoder = new TextDecoder();
```

L6 (extend `1_048_576` to all stdout): failed `attestation.test.ts` (24 pass, 2 fail) at lines 198 and 214 (`logs/022-L6-test.log`) and failed `madv-probes.test.ts` (7 pass, 1 fail) at line 93 (`logs/023-L6-madv-test.log`), matching the build log.

Source: logs/021-L6-diff.log
```diff
diff --git a/packages/supervisor/src/attestation.ts b/packages/supervisor/src/attestation.ts
index d4c0f4f..bcabf02 100644
--- a/packages/supervisor/src/attestation.ts
+++ b/packages/supervisor/src/attestation.ts
@@ -121,7 +121,7 @@ export async function runBoundedProbe(request: ProbeRequest, overrides: Partial<
     });
   }
   async function consume(stream: ReadableStream<Uint8Array>, name: "stdout" | "stderr") {
-    const limit = name === "stdout" && request.kind === "identity" && !madv
+    const limit = name === "stdout"
       ? CLAUDE_IDENTITY_STDOUT_LIMIT : STREAM_LIMIT;
     const reader = stream.getReader(); readers.push(reader);
     const decoder = new TextDecoder();
```

Reviewer's deliberate mutations M1 to M4

M1 (comparison at the limit, `count >= limit`): failed `attestation.test.ts` (22 pass, 4 fail) at lines 70, 174, 186, and 210 (`logs/025-M1-test.log`).

Source: logs/024-M1-diff.log
```diff
diff --git a/packages/supervisor/src/attestation.ts b/packages/supervisor/src/attestation.ts
index d4c0f4f..d59fef6 100644
--- a/packages/supervisor/src/attestation.ts
+++ b/packages/supervisor/src/attestation.ts
@@ -131,7 +131,7 @@ export async function runBoundedProbe(request: ProbeRequest, overrides: Partial<
         if (done) break;
         if (name === "stdout") stdoutBytes += value.byteLength; else stderrBytes += value.byteLength;
         const count = name === "stdout" ? stdoutBytes : stderrBytes;
-        if (count > limit) { oversized = true; wake("overflow"); continue; }
+        if (count >= limit) { oversized = true; wake("overflow"); continue; }
         if (name === "stdout") {
           output += decoder.decode(value, { stream: true });
         }
```

M2 (how bytes are counted, decoded UTF-16 `.length` instead of raw `value.byteLength`): failed `attestation.test.ts` (24 pass, 2 fail) at lines 175 and 187 (`logs/027-M2-test.log`) due to multi-byte UTF-8 characters (`é`) in T2 and T3.

Source: logs/026-M2-diff.log
```diff
diff --git a/packages/supervisor/src/attestation.ts b/packages/supervisor/src/attestation.ts
index d4c0f4f..2dbf31e 100644
--- a/packages/supervisor/src/attestation.ts
+++ b/packages/supervisor/src/attestation.ts
@@ -129,7 +129,7 @@ export async function runBoundedProbe(request: ProbeRequest, overrides: Partial<
       while (true) {
         const { value, done } = await reader.read();
         if (done) break;
-        if (name === "stdout") stdoutBytes += value.byteLength; else stderrBytes += value.byteLength;
+        const charLen = new TextDecoder().decode(value).length; if (name === "stdout") stdoutBytes += charLen; else stderrBytes += charLen;
         const count = name === "stdout" ? stdoutBytes : stderrBytes;
         if (count > limit) { oversized = true; wake("overflow"); continue; }
         if (name === "stdout") {
```

M3 (which stream gets which limit, `stderr` instead of `stdout` for Claude identity): failed `attestation.test.ts` (23 pass, 3 fail) at lines 151, 174, and 189 (`logs/029-M3-test.log`).

Source: logs/028-M3-diff.log
```diff
diff --git a/packages/supervisor/src/attestation.ts b/packages/supervisor/src/attestation.ts
index d4c0f4f..967e972 100644
--- a/packages/supervisor/src/attestation.ts
+++ b/packages/supervisor/src/attestation.ts
@@ -121,7 +121,7 @@ export async function runBoundedProbe(request: ProbeRequest, overrides: Partial<
     });
   }
   async function consume(stream: ReadableStream<Uint8Array>, name: "stdout" | "stderr") {
-    const limit = name === "stdout" && request.kind === "identity" && !madv
+    const limit = name === "stderr" && request.kind === "identity" && !madv
       ? CLAUDE_IDENTITY_STDOUT_LIMIT : STREAM_LIMIT;
     const reader = stream.getReader(); readers.push(reader);
     const decoder = new TextDecoder();
```

M4 (B10 item 2 unchanged 30s deadline reduced to `5_000`): passed `attestation.test.ts` (26 pass, 0 fail, `logs/031-M4-test.log`), failed `madv-probes.test.ts` (7 pass, 1 fail) at line 57 (`logs/032-M4-madv-test.log`), and failed `m6-identity.test.ts` (2 pass, 2 fail) at lines 73 and 117 (`logs/033-M4-m6id-test.log`).

Source: logs/030-M4-diff.log
```diff
diff --git a/packages/supervisor/src/attestation.ts b/packages/supervisor/src/attestation.ts
index d4c0f4f..a0cfd37 100644
--- a/packages/supervisor/src/attestation.ts
+++ b/packages/supervisor/src/attestation.ts
@@ -89,7 +89,7 @@ const runtime: ProbeRuntime = {
 export async function runBoundedProbe(request: ProbeRequest, overrides: Partial<ProbeRuntime> = {}): Promise<ProbeResult> {
   const rt = { ...runtime, ...overrides };
   const madv = request.registration?.surface === "madv-surface";
-  const executionMs = madv || request.kind === "identity" ? 30_000 : EXECUTION_MS;
+  const executionMs = madv || request.kind === "identity" ? 5_000 : EXECUTION_MS;
   const started = rt.now();
   let stdoutBytes = 0, stderrBytes = 0;
   let exitCode: number | null = null;
```

Reviewer's attempts A1 and A2

A1 (remove `oversized = true` at line 134): all three test files passed (`26/26` in `logs/035-A1-test.log`, `8/8` in `logs/036-A1-madv-test.log`, `4/4` in `logs/037-A1-m6id-test.log`). No input gives a wrong result: `wake("overflow")` runs synchronously on the same line inside `consume` (which is awaited by `reaped`), so `Promise.race([reaped, interrupted])` always resolves to `"overflow"` (not `"reaped"`), making `clean = false` and failing the probe in all cases.

Source: logs/034-A1-diff.log
```diff
diff --git a/packages/supervisor/src/attestation.ts b/packages/supervisor/src/attestation.ts
index d4c0f4f..cc0650d 100644
--- a/packages/supervisor/src/attestation.ts
+++ b/packages/supervisor/src/attestation.ts
@@ -131,7 +131,7 @@ export async function runBoundedProbe(request: ProbeRequest, overrides: Partial<
         if (done) break;
         if (name === "stdout") stdoutBytes += value.byteLength; else stderrBytes += value.byteLength;
         const count = name === "stdout" ? stdoutBytes : stderrBytes;
-        if (count > limit) { oversized = true; wake("overflow"); continue; }
+        if (count > limit) { wake("overflow"); continue; }
         if (name === "stdout") {
           output += decoder.decode(value, { stream: true });
         }
```

A2 (require `request.registration?.surface === "claude-code"` instead of `!madv` in `consume`): all three test files passed (`26/26` in `logs/039-A2-test.log`, `8/8` in `logs/040-A2-madv-test.log`, `4/4` in `logs/041-A2-m6id-test.log`). Concrete failing input under A2: a `ProbeRequest` with `kind: "identity"`, `registration: undefined` (or any surface other than `"madv-surface"` and `"claude-code"`), and 65,537 bytes of valid `system/init` stdout fails as `identity_mismatch` under A2 instead of passing with the 1,048,576-byte limit required by B10 item 1 ("registration other than madv-surface's").

Source: logs/038-A2-diff.log
```diff
diff --git a/packages/supervisor/src/attestation.ts b/packages/supervisor/src/attestation.ts
index d4c0f4f..9d00bf3 100644
--- a/packages/supervisor/src/attestation.ts
+++ b/packages/supervisor/src/attestation.ts
@@ -121,7 +121,7 @@ export async function runBoundedProbe(request: ProbeRequest, overrides: Partial<
     });
   }
   async function consume(stream: ReadableStream<Uint8Array>, name: "stdout" | "stderr") {
-    const limit = name === "stdout" && request.kind === "identity" && !madv
+    const limit = name === "stdout" && request.kind === "identity" && request.registration?.surface === "claude-code"
       ? CLAUDE_IDENTITY_STDOUT_LIMIT : STREAM_LIMIT;
     const reader = stream.getReader(); readers.push(reader);
     const decoder = new TextDecoder();
```

## 6. Checks by script

- `scratch/check-item-8.mjs` (`logs/043-check-item-8.log`): checked all 243 log filenames (`001`–`243`, 0 missing, 0 duplicates), all 159 register entries in `docs/verification/phase-3b-m6-correction-2-build-log.md` against `E1/logs/` by name and SHA-256 (159 found, 0 missing, 0 SHA-256 mismatches), and 43 quoted log blocks against their source logs (42 matched verbatim; 1 reported not found at build-log line 44 because `logs/010-agents-status.log` is 0 bytes and the build log writes `(empty output)`).
- `scratch/check-item-11.mjs` (`logs/044-check-item-11.log`): checked all 28 lines of `E5/check.txt` against `E6/founder-delivery-6/run-20261229T021546Z/record-check.txt` (0 missing), verified configuration SHA-256 `ac2edbdc569ca62519a81c78b3b0f27a0f257099f8e7e2837e63d27152b87be5` in both `E5/governed-config.txt` and `E6`, and extracted record `rollout-2026-12-28T17-18-58-01a2bebc-40cb-7050-a170-73ea91da2d14.jsonl @ 2026-12-28T22:18:58.127Z`, turn settings (`gpt-6.3-astra | persistent | on-request | user | workspace-write | false | /Users/michaeldaley/builds/m6-c2`), and top-level calls (`25 function_call wait; 97 custom_tool_call exec`).
- `scratch/check-item-12.mjs` (`logs/045-check-item-12.log`): checked `E3/MANIFEST.sha256` == `E6/.../b17-macbook-MANIFEST.sha256` (`true`), `E4/MANIFEST.sha256` == `E6/.../b17-ubuntu-MANIFEST.sha256` (`true`), `E6/.../pr-facts.txt` against `E1/pr/pr-title.txt` (`708cbf6ae63768cf1d3434b81d04dee2238357d108271e5f6317372b8284eb3e`) and `E1/pr/pr-body.md` (`a9d11bd7ef0fda0339770830eb0726ff1a87da7179360219058ff9df01be272a`) (`true`), and `E6/.../record-check.txt` against `HEAD`, build log (`8ea6e8f04213e873cf575f3c96c6549b6ca86c712de8d173d7c5d476b7da25a2`), title, body, builder prompt (`eaa8672753ed31aa081057609d2dc3ce0ee8d19a2219dcdfdb5e9750666eb247`), and prompt list (`39a04154c392ee4ecd2d2e06813fbf90051d694115c005912f95c1d396c03f59`) (all `true`). The script's `norm_body_eq_norm_desc` returned `false` because the script stripped trailing whitespace per line whereas `prompt/pr-264-description.md` has trailing whitespace stripped at EOF (`f893110db382aeea4de70c0afa802762e637f1e5f348ce333bf2b360e1f7a7f9`, matching `pr-facts.txt`).

## 7. Logs and scripts

e3a8a010d8e6967072082da81697db3b0cdb32232475190bb59965abed329217  logs/001-initial-and-folder-checks.log
e63265b25a9308dc74df0058446cb52db829f6bc6f25fbd37e694211abd44e55  logs/002-target-and-git-checks.log
f686b3fed72cf362e913f56a5105d44566be1f68f9aac4e2c7868431f8ca4728  logs/003-runtime-check.log
ec296af58b726f9198c2e7f2d52851a25f25905b1870b12eb4570d52c2d66cbe  logs/004-gate-install.log
81b7a7c0e881af0a830b6fd2b5076f96149c454e14c5f8bcb3b14f07eb738e5d  logs/005-gate-tsc.log
ed4d47c17e22913246aed2982e6b75d78401b5aac03ead196c03fc000bcad1fe  logs/006-gate-bun-test.log
db13d6e719cedb09d172055f740dbedda0ee0397aea5fb720f303866a0d14149  logs/007-code-diff-and-s.log
db4d969575fcb6bccbe0ae71e48aede983276749051f630c8377692ce84a36f5  logs/008-deliver-diff-and-buildlog-checks.log
410eea6ce61214162ae7413a2dd453cb046a4e088a82d527bfdab94e1ba3f748  logs/009-gate-bun-test-summary.log
a1af66473a7c84e9b4d6fbe8b72963a4c578b6dbc8b1ade2422afcecf3fd1703  logs/010-L1-diff.log
b52c50d31d730a06c980d2896e2a7a19acbfc721a6c1cd9fd1335d89fef9507b  logs/011-L1-test.log
648cda4b98957127b6a31ce51029fd7ff5dcbb3fa926acb3c80b0ba5244c1189  logs/012-L2-diff.log
3a47d7f6d98fb04c6ac1ffc5f742bb06ab198d27ce183290b7dc17b38fdf8adf  logs/013-L2-test.log
dc75ce3e25bfb334f2a92945dc894bd8e5f1f756fced36153172688d70fa46b5  logs/014-L3-diff.log
2e411cc89957c992c16c8f94c39963116876fab41c397b025f5c4108b6a88f7c  logs/015-L3-test.log
08a3bbb3850501cd86a6ebd922024c7116112aa5f1b26acd577e26b9b8f03f3b  logs/016-L4-diff.log
8863dbb239e118c5e7230a0a5e72d8fbe433bc0017482a99b9caa5c84d4a007a  logs/017-L4-test.log
788faa276b3b52ada2eb1407100b25561e852c5082700b8c79e0fb64d6df5598  logs/018-L5-diff.log
b89c66673899d18dd44ca3ccf42346bab505425314cc007f9c0a64aa220cb044  logs/019-L5-test.log
463374bb2931cc8b2df1cdd4d726f828df5c4a5e8858823bb2816bafc552751b  logs/020-L5-madv-test.log
a58de05d710ae1383c25eb456931d8e682fa9323612f1c63e751cb0658328ce2  logs/021-L6-diff.log
3509466c46ff733dc666a19379bfcaab3f91175d496549478f19ff30d07d6511  logs/022-L6-test.log
f8113e0b39c691bdcd29e914eafbbb169dddedeab0ec1e6f34a01799bc131f25  logs/023-L6-madv-test.log
d2cc799033980682429365da4238dd266dd839a5387aa64dc3e20615f68f4c43  logs/024-M1-diff.log
b66479777771d7e612633ee3d688fd3e5d88a63caea6651310327ab32e1164e8  logs/025-M1-test.log
3eb617dc0c3b194d5061fb16549d455ca3feb9724c3c8958d9272c22d91e6903  logs/026-M2-diff.log
5f4f5e8248cd5bec278630dfa7a3f40877829d09a255325e13b5b545fa0b2b2e  logs/027-M2-test.log
969e367ed47ef858d5a1fe83c51d8a0f133653de7c397011a17d6ace2c6e113d  logs/028-M3-diff.log
c4228dd4dc7fc425f6de9edd037e51283c88941d3a63ebf4eb87e94d83a19372  logs/029-M3-test.log
a456f43f46bfa80e39c0d2fc86e87de7ec8a25958e47b8922ed57fed28a5896c  logs/030-M4-diff.log
19ef82c1c7e4870eea1f1c75bf9ed7fdf25a71a5a3d2b0dae49c5c6831c17474  logs/031-M4-test.log
2f39e70f49b773f4e7fbbffd663ba921f66a26786ed9ac1f7cae49ce1828800b  logs/032-M4-madv-test.log
b1659fd805f2bc16d21f501283c7250be06a33bc721f0d4e398172f1a8b579ea  logs/033-M4-m6id-test.log
351e3b839bbc477f76b9f1279722e7d8a2720d7b0cd2be26d597100b12a1191f  logs/034-A1-diff.log
91e13a85e29ba4c073a2bb8a86302fdf61c9630b399bc855f27a6a8b2e38ff4b  logs/035-A1-test.log
766c70295f934c2a37cd3245f698c55a1c00623e26213ffab9a351f84a8e0d4a  logs/036-A1-madv-test.log
b11e78a2660a72fae80102e8f52e5a0225069b6201518bfeb711ca39db042625  logs/037-A1-m6id-test.log
f2d317450c7ae910d3c5b46efd3da38dc9992eede0d74eb638fd197a8c1928b0  logs/038-A2-diff.log
4510eef8dda4ad34745599925ee40bbaae1895d777de2b6e87912ad4354fd7a3  logs/039-A2-test.log
4ea69038c496249813b8be7a1cf0c4e16e4c548e03a92f80ad519aa78ee2a13a  logs/040-A2-madv-test.log
48db08e3d99e387cf8c3f0c18fedc5efdd2bb173b4ad643d8316544d6774090b  logs/041-A2-m6id-test.log
0b37548259a0a43fc2c41d6c8f38593e46dfd45eab816e487f9bf8d2834f5396  logs/042-breaks-mutations-attempts-summary.log
de51e48a8b3a5957f6669f268480486ea6e4ad39e1028ed66841a3cbcc24e407  logs/043-check-item-8.log
37ea629308eb95ea38114b61de06158696f8fde2b2a3d35ee92c5f27079919e6  logs/044-check-item-11.log
342ca73fceb0bcac4b3be84f1e4261ab08d6262ff134d50ad73943cce4023cd5  logs/045-check-item-12.log
e800332a428a01bb3c5001e1c0222e68601fbf27a9471794af3849f2db399ffb  logs/046-read-claims-and-commits.log
c351a597fc1f03c1371016707c3d665728e259e517ba33f40a001b9f240cda05  logs/047-report-checks.log
dd09ecba7b7e58fcbdcc62e698194a95177d2fc9ac1440ea8a9af8c70b57691f  logs/048-pr-body-diff.log
29e27590931f07b54000218d8df060d75f41a1eb2b7de4dbd231da1a8b2219db  logs/049-check-quotes.log
22a5c178450a48a1b1361d53326a0ae354c4681154feb8bbee1f42fca1fe099e  scratch/check-item-11.mjs
53a0197ca22d92cd6e3960db425d0375648442e2ae88de74c62ba066baa5c0fe  scratch/check-item-12.mjs
e65413293834a1a353a76b1a852167e961c09c99a5b88d076e07023dad2f962f  scratch/check-item-8.mjs
e79dbc4458fc74fa52cad578995e296891da4539fd6cd5f09b6d6857cc2df14c  scratch/check-quotes.mjs
6b5882f5d71b339626fea1ca8583d2fd1413c00938fe36406ff00313c595f98d  scratch/quotes.md

## 8. Not run or not verified

- Live Claude Code 2.1.325 execution through the changed probe and live session attestation: not run (`DEC-20261228-01` B13 and B20 item 1 leave live runs to M7 under a new act).
- GitHub PR 264 check runs (14 checks) and comments (`7714518725`, `7757016351`): not queried directly (no GitHub calls permitted); verified via the Founder's `E6/.../pr-facts.txt` and `prompt/pr-264-comment-7700621105.md`.
- Raw builder session record (`rollout-2026-12-28T17-18-58-01a2bebc-40cb-7050-a170-73ea91da2d14.jsonl`) and raw M0/M7 captures: not read (excluded from review folder); verified via `E5/` and `E6/`.

## 9. Disagreements

none
