Phase 3B M3 · Sixth-resume builder report

Sixth resume SHA-256 6634ea039914c62817d82242c403168d3c5e4a472ec22ea68171c93d00cdf58f.

Branch build/3b-m3-r1 · head 47c1ffb6b71292dc86284781964af190bfc795fc · clean. The first and second delivery reports, m3-delivery-1-report.md and m3-delivery-2-report.md, stand except where this report replaces them.

1. Resume and host checks

The harness showed Codex based on OpenAI GPT-6. The exact model identifier and reasoning effort were not shown. Sandbox workspace-write. A separate approval setting was not shown. No loaded MCP server was shown. The Founder confirmed on-request and no MCP server. Working directory /Users/michaeldaley/builds/m3-r1. The governed CLI output follows.

WARNING: proceeding, even though we could not create PATH aliases: Operation not permitted (os error 1)
codex-cli 0.167.0

The seven prompt hashes and exact filenames verified. Branch and head matched. The tree and stash were empty. All prior PR-area files matched the signed hashes, each expected prior log number appeared once, and the six evidence files and manifest verified.

ed699228da7e9924d7d175c89b0ca3d3accd1f1385b36e6cc41de9b0d8fbb1ca  builder-prompt-m3-codex-macbook.md
e7d8676a52790218b18997d9808f9c93731a2b2d2851762e73f58c3e7cc47d92  resume-m3-1-principal-break.md
5774d3f07e3c3475d539f027cdaef9ce76154403cd76b5a47d40f3ae33b6c6eb  resume-m3-2-declined-break.md
bddce6b1e9ea86017dbcace9cec2d76388468204cf60e78fd2b682332b3d29da  resume-m3-3-own-work.md
ba7d3036565ad4beaab34b551c6ce453a3913374d057fb8c209a0ca6ca8ecda3  resume-m3-4-golden-grids-r2.md
b00d12c38d17bbed2d8c26c171637235f0014130344f00fc12b255b25d2a796e  resume-m3-5-stand-in-sigterm.md
6634ea039914c62817d82242c403168d3c5e4a472ec22ea68171c93d00cdf58f  resume-m3-6-injection-race.md

bf702bb1f6386ca9cbe43f783742a969550634b51c7ce29d1eeca18023013efb  pr/m3-delivery-1-report.md
b462016a6fe6d3f35b9923b6d61fc3d18892575f4f754b3377c71d6d49a8ed5a  pr/m3-delivery-2-report.md
3a6407778d508fea8e62d165a5b84f42ab25c21222a157ee96625162da214302  pr/m3-halt-1-report.md
72d3047839cf01c3339fab1eace2d04498db0143f33208ebbaffd723f87af7ee  pr/m3-halt-2-report.md
2b3b927859e936617abd01c8f302b43344de058e80a36f386e58c9cbf4805d16  pr/m3-halt-3-report.md
8c799d8bfb6f308b15b2cfc7be62b4ce2da0b03565d02365fba843705ce113df  pr/m3-halt-4-report.md
732ae5d9a262fcba19c66b34ef0f2bf2bf179512c6179b0dd85dbdc4faadddac  pr/pr-body.md
4f755fa41df3e98229b7a8c14e1b8039d92387ee7492a4d57b060f5152784596  pr/pr-title.txt

36bdc468f60f895bbe314450ca6844ddc13761cc9cf5f571647e337659b1af84  logs/714-fifth-delivery-receipt.log
Original log numbers verified through 714 with only 605, 606 and 646 unused.

7ac98c8586885f90346b8f6f57b0dae3bd7150e21a64c9bf8d2b419fd533aa8d  evidence/SHA256.txt
ended-streams.jsonl: OK
malformed-frames.jsonl: OK
ordered-frames.jsonl: OK
retention.jsonl: OK
transport.jsonl: OK
usable-input.jsonl: OK

The following are Founder-reported observations.

The Founder resumed session 01a21e44-af81-7971-81ca-19c10b94e4ff in the same record. At 42852df9bb10b0fe59e42c46c7432f8f7356d4cb the B22 record check returned CHECK_OK and B4_OK. The Founder repeated the execution-principal break. The guarded assertion at dispatch.test.ts line 84 received two host frames and failed. The other three tests passed. After restoration all four passed. The Founder pushed the branch and opened draft pull request 258. The Founder reports fresh-clone B21 passes on the MacBook with Bun 1.4.2 and Ubuntu with Bun 1.4.1, each 2,159 passes across 178 files with zero failures, skips and todos. Verify passed. Verify (macOS) run 46151388582, job 140998586061, used Bun 1.4.1. Its first suite passed, including the R7 test in 1361.63 ms. Its second suite had 2,158 passes and one failure across 178 files. The payload case expected MalformedFrameError: ready carries no payload at malformed-host.test.ts line 10 and received null. The R7 test ran for 2588.95 ms. The signed sixth resume supplies these CI and Founder observations.

DEC-20261127-01 and the sixth resume authorize the R7 correction and its before-and-after runs, with every assertion intact. Standing leave covers an M3-added test, helper or seam that fails on a builder, Founder or PR 258 CI run, within B19, until merge. A base-test failure still halts. The corrected file runs, consecutive suites, any required break and the final gates are subject to the specific halt conditions in item 2e. This is a builder correction, with no review verdict or added review round.

2. Before-correction runs

At 42852df9bb10b0fe59e42c46c7432f8f7356d4cb, 0 of 20 file runs failed. In addition, 0 of the two consecutive bare suites failed. These are descriptive samples on the pinned Mac Bun 1.4.2. CI ran Bun 1.4.1.

728-sixth-before-batch.log · SHA-256 23e4265e287fe87de30b2908f850fc063d12e9749b0cb9a0edf85027dd72058d — 20 sequential runs of bun test test/phase3b/malformed-host.test.ts — 19:45  up 7 days, 11:13, 1 user, load averages: 1.89 2.77 2.39 — Sun Nov 29 00:45:25 UTC 2026 to Sun Nov 29 00:45:59 UTC 2026 — exit status 0. Wait 727-sixth-before-wait.log.
(lines omitted)
Run 1 start
(lines omitted)
 1 pass
 0 fail
 26 expect() calls
(lines omitted)
Run 1 exit 0
(lines omitted)
Run 2 start
(lines omitted)
 1 pass
 0 fail
 26 expect() calls
(lines omitted)
Run 2 exit 0
(lines omitted)
Run 3 start
(lines omitted)
 1 pass
 0 fail
 26 expect() calls
(lines omitted)
Run 3 exit 0
(lines omitted)
Run 4 start
(lines omitted)
 1 pass
 0 fail
 26 expect() calls
(lines omitted)
Run 4 exit 0
(lines omitted)
Run 5 start
(lines omitted)
 1 pass
 0 fail
 26 expect() calls
(lines omitted)
Run 5 exit 0
(lines omitted)
Run 6 start
(lines omitted)
 1 pass
 0 fail
 26 expect() calls
(lines omitted)
Run 6 exit 0
(lines omitted)
Run 7 start
(lines omitted)
 1 pass
 0 fail
 26 expect() calls
(lines omitted)
Run 7 exit 0
(lines omitted)
Run 8 start
(lines omitted)
 1 pass
 0 fail
 26 expect() calls
(lines omitted)
Run 8 exit 0
(lines omitted)
Run 9 start
(lines omitted)
 1 pass
 0 fail
 26 expect() calls
(lines omitted)
Run 9 exit 0
(lines omitted)
Run 10 start
(lines omitted)
 1 pass
 0 fail
 26 expect() calls
(lines omitted)
Run 10 exit 0
(lines omitted)
Run 11 start
(lines omitted)
 1 pass
 0 fail
 26 expect() calls
(lines omitted)
Run 11 exit 0
(lines omitted)
Run 12 start
(lines omitted)
 1 pass
 0 fail
 26 expect() calls
(lines omitted)
Run 12 exit 0
(lines omitted)
Run 13 start
(lines omitted)
 1 pass
 0 fail
 26 expect() calls
(lines omitted)
Run 13 exit 0
(lines omitted)
Run 14 start
(lines omitted)
 1 pass
 0 fail
 26 expect() calls
(lines omitted)
Run 14 exit 0
(lines omitted)
Run 15 start
(lines omitted)
 1 pass
 0 fail
 26 expect() calls
(lines omitted)
Run 15 exit 0
(lines omitted)
Run 16 start
(lines omitted)
 1 pass
 0 fail
 26 expect() calls
(lines omitted)
Run 16 exit 0
(lines omitted)
Run 17 start
(lines omitted)
 1 pass
 0 fail
 26 expect() calls
(lines omitted)
Run 17 exit 0
(lines omitted)
Run 18 start
(lines omitted)
 1 pass
 0 fail
 26 expect() calls
(lines omitted)
Run 18 exit 0
(lines omitted)
Run 19 start
(lines omitted)
 1 pass
 0 fail
 26 expect() calls
(lines omitted)
Run 19 exit 0
(lines omitted)
Run 20 start
(lines omitted)
 1 pass
 0 fail
 26 expect() calls
(lines omitted)
Run 20 exit 0
(lines omitted)
Original timing lines are in 728-sixth-before-batch.log · SHA-256 23e4265e287fe87de30b2908f850fc063d12e9749b0cb9a0edf85027dd72058d.

731-sixth-before-suite.log · SHA-256 87eeff79633100420d29481df6ad588c56559dbb2b6f6ef0541a10d673c73d22 — bun test — 20:05  up 7 days, 11:33, 1 user, load averages: 1.96 2.09 2.11 — Sun Nov 29 01:05:37 UTC 2026 to Sun Nov 29 01:10:21 UTC 2026 — exit status 0. Wait 730-sixth-before-suite-wait.log.
(lines omitted)
 2159 pass
 0 fail
 28721 expect() calls
(lines omitted)
The original test count, file count and timing line are in 731-sixth-before-suite.log · SHA-256 87eeff79633100420d29481df6ad588c56559dbb2b6f6ef0541a10d673c73d22.

734-sixth-before-suite.log · SHA-256 3eb2916e614995417015b1c7fa0db0feb0bdf394166c05f666d4a74ae30b85e1 — bun test — 20:11  up 7 days, 11:38, 1 user, load averages: 1.70 2.29 2.24 — Sun Nov 29 01:11:11 UTC 2026 to Sun Nov 29 01:15:53 UTC 2026 — exit status 0. Wait 733-sixth-before-suite-wait.log.
(lines omitted)
 2159 pass
 0 fail
 28720 expect() calls
(lines omitted)
The original test count, file count and timing line are in 734-sixth-before-suite.log · SHA-256 3eb2916e614995417015b1c7fa0db0feb0bdf394166c05f666d4a74ae30b85e1.

3. Cause, correction, commits and checks

The committed seam queues one of the two recorded facts. factStream checks that queue only after a real stdout read returns with data and the old decoder buffer is empty. A clean EOF exits before that check. The stand-in polls for its next output filename and advances the sequence even if it read an empty file. The original writer created the wake filename before writing its contents. There was no acknowledgement that the child emitted it or the decoder examined it. Independently, the helper sampled the monitor cause and ledger after at most 1,700 ms, then closed the broker and obtained the decoder result during cleanup. Teardown could therefore determine what the test reported.

In the temporary diagnostic the wake file was visible empty before its contents were written. The injected fixture remained pending, the session remained active, and the failure count was zero at the sampling point. Cleanup caused a real read with zero undecoded bytes, and only then was the fixture decoded. The decoder-error assertion passed, but line 12 observed a null monitor cause instead of claude-code attestation_malformed. CI observed null at line 10. This experiment establishes the missed-wake and premature-teardown race. The CI excerpt does not distinguish an EOF, an incomplete buffered fact or the wake-file interleaving on that particular run.

Full unabridged diff including bracketed source in 742-sixth-diagnostic-diff.log · SHA-256 f3ce5c9f0abca3281b6912f418d680f396d287a1ccc7628d0744dc7a822a7ffb.
(lines omitted)
diff --git a/packages/broker/src/pty-host-supervisor.ts b/packages/broker/src/pty-host-supervisor.ts
(lines omitted)
--- a/packages/broker/src/pty-host-supervisor.ts
+++ b/packages/broker/src/pty-host-supervisor.ts
@@ -389,6 +389,7 @@ async function* factStream(proc: Bun.Subprocess, read: FaultRead): AsyncGenerato
(lines omitted)
+      if (read.pending) console.log("diagnostic: read while fixture pending", done ? "EOF" : "data", "undecoded bytes", buffer.length);
(lines omitted)
diff --git a/test/phase3b/malformed-observation.ts b/test/phase3b/malformed-observation.ts
(lines omitted)
--- a/test/phase3b/malformed-observation.ts
+++ b/test/phase3b/malformed-observation.ts
@@ -66,13 +66,17 @@ export async function malformedObservation(surface: Surface, fault: keyof typeof
(lines omitted)
+    t.release(surface, 2, "");
+    await Bun.sleep(150);
(lines omitted)
+    console.log("diagnostic: completed the previously empty wake file");
(lines omitted)
+    console.log("diagnostic: phase before cleanup", endPhase, "monitor failures", t.failures.length);
(lines omitted)

745-sixth-diagnostic-test.log · SHA-256 18b8bac4c675852a951378f3c42f2fab40cd2acc3b7212fc1c013374ade78c1c — bun test test/phase3b/malformed-host.test.ts — 20:26  up 7 days, 11:53, 1 user, load averages: 1.96 2.78 2.70 — Sun Nov 29 01:26:12 UTC 2026 to Sun Nov 29 01:26:15 UTC 2026 — exit status 1. Wait 744-sixth-diagnostic-wait.log.
(lines omitted)
diagnostic: completed the previously empty wake file
diagnostic: phase before cleanup active monitor failures 0
diagnostic: read while fixture pending data undecoded bytes 0
(lines omitted)
error: expect(received).toBe(expected)
(lines omitted)
Expected: "claude-code attestation_malformed"
Received: null
(lines omitted)
      at <anonymous> (/Users/michaeldaley/builds/m3-r1/tui/test/phase3b/malformed-host.test.ts:12:28)
(lines omitted)
 0 pass
 1 fail
(lines omitted)

Log 748 restored the supervisor. The restore helper accepts one path. The independent comparison in 749 detected the observer still modified. Log 750 restored it and 751 verified the clean tree and both original hashes. The supervisor SHA-256 is 53e326aca9d90d8cb8ffe625554fda88095c4237e583c656816be899c431d71f. The observer before correction is 688083b745c66e3a8ffb77e064d239446b899040f3fe2c8dfa1808090558dd12. The fix changes the latter to fade1a936629e25564abbdbd0d6cd21c6c1930f65304eb9777e910ee8c97464d.

Only test/phase3b/malformed-observation.ts changed in 5cd9c7277c3e73fe53da4d7a5618b325e7a562db. The helper atomically renames the completed positive-control file into place and waits for its two bytes on the founder client. A real resize acknowledgement establishes a complete host fact after that control. Only then does the helper queue the existing fixture and request a second resize. That command wakes the read without adding output bytes. The helper captures MalformedFrameError from the active fact subscription and observes session closure before reading the cause and ledger. A second successfully decoded acknowledgement yields no decoder-error observation. The 1,700 ms watchdog rejects an incomplete observation, and cleanup only drains the streams. The test, all its assertions, the two allowed fault records, the production read path and the evidence files retain their first-delivery contents relative to the fifth-round head.

Full unabridged diff including bracketed source in 753-sixth-fix-diff.log · SHA-256 464ed41d63c5af5570ba99bb854eaf6af3ff2c3e6a2154f0a1e6a5490dbba87b.
(lines omitted)
diff --git a/test/phase3b/malformed-observation.ts b/test/phase3b/malformed-observation.ts
(lines omitted)
--- a/test/phase3b/malformed-observation.ts
+++ b/test/phase3b/malformed-observation.ts
@@ -1,4 +1,5 @@
-import { readFileSync } from "node:fs";
+import { readFileSync, renameSync, writeFileSync } from "node:fs";
+import { join } from "node:path";
(lines omitted)
@@ -33,6 +34,30 @@ export async function malformedObservation(surface: Surface, fault: keyof typeof
(lines omitted)
+  let observing = true;
+  async function observeHostFault() {
+    // This fresh transport has issued no resize. Its first acknowledgement
+    // marks a complete fact after the positive control; the second command
+    // wakes the next read without generating any client output.
+    const resize = { kind: "resize", cols: 80, rows: 24 } as const;
+    let armed = false;
+    host.handle.send(resize);
+    try {
+      for await (const fact of host.handle.facts()) {
+        if (!observing) return;
+        if (fact.kind !== "ack" || fact.ofKind !== "resize") continue;
+        if (armed) return; // Both acks decoded: the fixture did not reject.
(lines omitted)
+        armed = true;
+        host.handle.send(resize);
+      }
+    } catch (error) {
+      if (!armed || !(error instanceof MalformedFrameError)) throw error;
+      failure.decodeError = error.name + ": " + error.message;
+      await observed(async () => !observing || (await t.client.getSnapshot()).phase === "closed");
+    }
+  }
+
(lines omitted)
@@ -43,7 +68,6 @@ export async function malformedObservation(surface: Surface, fault: keyof typeof
(lines omitted)
-          failure.decodeError = error.name + ": " + error.message;
(lines omitted)
@@ -60,22 +84,26 @@ export async function malformedObservation(surface: Surface, fault: keyof typeof
(lines omitted)
+  let watchdog: ReturnType<typeof setTimeout> | undefined;
(lines omitted)
-    t.release(surface, 1, " \t");
-    await observed(() => frames.length > 0);
(lines omitted)
-    // A genuine stand-in output wakes the supervisor's pending stdout read.
-    t.release(surface, 2, "  \t");
-    const deadline = performance.now() + 1700;
-    do {
-      endPhase = (await t.client.getSnapshot()).phase;
-      if (endPhase === "closed") break;
-      await Bun.sleep(5);
-    } while (performance.now() < deadline);
+    // Publish the complete marker before the stand-in can open its file.
+    const marker = join(t.root, surface + "-output-1");
+    writeFileSync(marker + ".tmp", " \t");
+    renameSync(marker + ".tmp", marker);
(lines omitted)
+    const deadline = new Promise<never>((_, reject) => {
+      watchdog = setTimeout(() => reject(new Error("malformed host observation deadline")), 1700);
+    });
(lines omitted)
+    endPhase = (await t.client.getSnapshot()).phase;
(lines omitted)
-  } finally { await t.close(closeAndDrain); }
+  } finally {
+    observing = false;
+    clearTimeout(watchdog);
+    await t.close(closeAndDrain);
+  }
(lines omitted)

5cd9c7277c3e73fe53da4d7a5618b325e7a562db · parent 42852df9bb10b0fe59e42c46c7432f8f7356d4cb
fix(test): synchronize malformed fact observation with host reads
47c1ffb6b71292dc86284781964af190bfc795fc · parent 5cd9c7277c3e73fe53da4d7a5618b325e7a562db
docs(verification): record the R7 observation correction

Message width and all three final trailers verified for each commit.

Sixth resume item 2b requires repeating an R7 break only when the correction changes a file the break changed. The production-import break 451 changed in-process-client.ts. The discarded-fixture and exposed-bytes breaks 458 and 465 changed pty-host-supervisor.ts. The correction changed only the R7 observation helper. Their path intersection is empty, as verified in 763-sixth-break-scope.log · SHA-256 fd0c826ee5ba0addd362acd581ceb3bd169aaa720a1b0eb9a401a77d1061b0c4. No R7 break required repetition. The temporary diagnostic was restored separately.

4. After-correction file runs and consecutive suites

At 5cd9c7277c3e73fe53da4d7a5618b325e7a562db, all 50 R7 file runs passed. Both consecutive bare suites and the subsequent full run each passed 2,159 tests across 178 files with zero failures.

762-sixth-after-batch.log · SHA-256 8959980033eb621438ccf6f519af5aa7c2737892cdb49eddb9290cde8a802df5 — 50 sequential runs of bun test test/phase3b/malformed-host.test.ts — 20:41  up 7 days, 12:09, 1 user, load averages: 1.95 3.66 4.20 — Sun Nov 29 01:41:39 UTC 2026 to Sun Nov 29 01:43:00 UTC 2026 — exit status 0. Wait 761-sixth-after-wait.log.
(lines omitted)
Run 1 start
(lines omitted)
 1 pass
 0 fail
 26 expect() calls
(lines omitted)
Run 1 exit 0
(lines omitted)
Run 2 start
(lines omitted)
 1 pass
 0 fail
 26 expect() calls
(lines omitted)
Run 2 exit 0
(lines omitted)
Run 3 start
(lines omitted)
 1 pass
 0 fail
 26 expect() calls
(lines omitted)
Run 3 exit 0
(lines omitted)
Run 4 start
(lines omitted)
 1 pass
 0 fail
 26 expect() calls
(lines omitted)
Run 4 exit 0
(lines omitted)
Run 5 start
(lines omitted)
 1 pass
 0 fail
 26 expect() calls
(lines omitted)
Run 5 exit 0
(lines omitted)
Run 6 start
(lines omitted)
 1 pass
 0 fail
 26 expect() calls
(lines omitted)
Run 6 exit 0
(lines omitted)
Run 7 start
(lines omitted)
 1 pass
 0 fail
 26 expect() calls
(lines omitted)
Run 7 exit 0
(lines omitted)
Run 8 start
(lines omitted)
 1 pass
 0 fail
 26 expect() calls
(lines omitted)
Run 8 exit 0
(lines omitted)
Run 9 start
(lines omitted)
 1 pass
 0 fail
 26 expect() calls
(lines omitted)
Run 9 exit 0
(lines omitted)
Run 10 start
(lines omitted)
 1 pass
 0 fail
 26 expect() calls
(lines omitted)
Run 10 exit 0
(lines omitted)
Run 11 start
(lines omitted)
 1 pass
 0 fail
 26 expect() calls
(lines omitted)
Run 11 exit 0
(lines omitted)
Run 12 start
(lines omitted)
 1 pass
 0 fail
 26 expect() calls
(lines omitted)
Run 12 exit 0
(lines omitted)
Run 13 start
(lines omitted)
 1 pass
 0 fail
 26 expect() calls
(lines omitted)
Run 13 exit 0
(lines omitted)
Run 14 start
(lines omitted)
 1 pass
 0 fail
 26 expect() calls
(lines omitted)
Run 14 exit 0
(lines omitted)
Run 15 start
(lines omitted)
 1 pass
 0 fail
 26 expect() calls
(lines omitted)
Run 15 exit 0
(lines omitted)
Run 16 start
(lines omitted)
 1 pass
 0 fail
 26 expect() calls
(lines omitted)
Run 16 exit 0
(lines omitted)
Run 17 start
(lines omitted)
 1 pass
 0 fail
 26 expect() calls
(lines omitted)
Run 17 exit 0
(lines omitted)
Run 18 start
(lines omitted)
 1 pass
 0 fail
 26 expect() calls
(lines omitted)
Run 18 exit 0
(lines omitted)
Run 19 start
(lines omitted)
 1 pass
 0 fail
 26 expect() calls
(lines omitted)
Run 19 exit 0
(lines omitted)
Run 20 start
(lines omitted)
 1 pass
 0 fail
 26 expect() calls
(lines omitted)
Run 20 exit 0
(lines omitted)
Run 21 start
(lines omitted)
 1 pass
 0 fail
 26 expect() calls
(lines omitted)
Run 21 exit 0
(lines omitted)
Run 22 start
(lines omitted)
 1 pass
 0 fail
 26 expect() calls
(lines omitted)
Run 22 exit 0
(lines omitted)
Run 23 start
(lines omitted)
 1 pass
 0 fail
 26 expect() calls
(lines omitted)
Run 23 exit 0
(lines omitted)
Run 24 start
(lines omitted)
 1 pass
 0 fail
 26 expect() calls
(lines omitted)
Run 24 exit 0
(lines omitted)
Run 25 start
(lines omitted)
 1 pass
 0 fail
 26 expect() calls
(lines omitted)
Run 25 exit 0
(lines omitted)
Run 26 start
(lines omitted)
 1 pass
 0 fail
 26 expect() calls
(lines omitted)
Run 26 exit 0
(lines omitted)
Run 27 start
(lines omitted)
 1 pass
 0 fail
 26 expect() calls
(lines omitted)
Run 27 exit 0
(lines omitted)
Run 28 start
(lines omitted)
 1 pass
 0 fail
 26 expect() calls
(lines omitted)
Run 28 exit 0
(lines omitted)
Run 29 start
(lines omitted)
 1 pass
 0 fail
 26 expect() calls
(lines omitted)
Run 29 exit 0
(lines omitted)
Run 30 start
(lines omitted)
 1 pass
 0 fail
 26 expect() calls
(lines omitted)
Run 30 exit 0
(lines omitted)
Run 31 start
(lines omitted)
 1 pass
 0 fail
 26 expect() calls
(lines omitted)
Run 31 exit 0
(lines omitted)
Run 32 start
(lines omitted)
 1 pass
 0 fail
 26 expect() calls
(lines omitted)
Run 32 exit 0
(lines omitted)
Run 33 start
(lines omitted)
 1 pass
 0 fail
 26 expect() calls
(lines omitted)
Run 33 exit 0
(lines omitted)
Run 34 start
(lines omitted)
 1 pass
 0 fail
 26 expect() calls
(lines omitted)
Run 34 exit 0
(lines omitted)
Run 35 start
(lines omitted)
 1 pass
 0 fail
 26 expect() calls
(lines omitted)
Run 35 exit 0
(lines omitted)
Run 36 start
(lines omitted)
 1 pass
 0 fail
 26 expect() calls
(lines omitted)
Run 36 exit 0
(lines omitted)
Run 37 start
(lines omitted)
 1 pass
 0 fail
 26 expect() calls
(lines omitted)
Run 37 exit 0
(lines omitted)
Run 38 start
(lines omitted)
 1 pass
 0 fail
 26 expect() calls
(lines omitted)
Run 38 exit 0
(lines omitted)
Run 39 start
(lines omitted)
 1 pass
 0 fail
 26 expect() calls
(lines omitted)
Run 39 exit 0
(lines omitted)
Run 40 start
(lines omitted)
 1 pass
 0 fail
 26 expect() calls
(lines omitted)
Run 40 exit 0
(lines omitted)
Run 41 start
(lines omitted)
 1 pass
 0 fail
 26 expect() calls
(lines omitted)
Run 41 exit 0
(lines omitted)
Run 42 start
(lines omitted)
 1 pass
 0 fail
 26 expect() calls
(lines omitted)
Run 42 exit 0
(lines omitted)
Run 43 start
(lines omitted)
 1 pass
 0 fail
 26 expect() calls
(lines omitted)
Run 43 exit 0
(lines omitted)
Run 44 start
(lines omitted)
 1 pass
 0 fail
 26 expect() calls
(lines omitted)
Run 44 exit 0
(lines omitted)
Run 45 start
(lines omitted)
 1 pass
 0 fail
 26 expect() calls
(lines omitted)
Run 45 exit 0
(lines omitted)
Run 46 start
(lines omitted)
 1 pass
 0 fail
 26 expect() calls
(lines omitted)
Run 46 exit 0
(lines omitted)
Run 47 start
(lines omitted)
 1 pass
 0 fail
 26 expect() calls
(lines omitted)
Run 47 exit 0
(lines omitted)
Run 48 start
(lines omitted)
 1 pass
 0 fail
 26 expect() calls
(lines omitted)
Run 48 exit 0
(lines omitted)
Run 49 start
(lines omitted)
 1 pass
 0 fail
 26 expect() calls
(lines omitted)
Run 49 exit 0
(lines omitted)
Run 50 start
(lines omitted)
 1 pass
 0 fail
 26 expect() calls
(lines omitted)
Run 50 exit 0
(lines omitted)
Original timing lines are in 762-sixth-after-batch.log · SHA-256 8959980033eb621438ccf6f519af5aa7c2737892cdb49eddb9290cde8a802df5.

771-sixth-pair-a-suite.log · SHA-256 0a24ae60cb1afde58772ef49698ce5476778c07a95ebd48624b7b6c2b5c42e77 — bun test — 20:44  up 7 days, 12:12, 1 user, load averages: 1.97 2.95 3.79 — Sun Nov 29 01:44:56 UTC 2026 to Sun Nov 29 01:49:37 UTC 2026 — exit status 0. Wait 770-sixth-pair-a-wait.log.
(lines omitted)
 2159 pass
 0 fail
 28750 expect() calls
(lines omitted)
The original test count, file count and timing line are in 771-sixth-pair-a-suite.log · SHA-256 0a24ae60cb1afde58772ef49698ce5476778c07a95ebd48624b7b6c2b5c42e77.

774-sixth-pair-b-suite.log · SHA-256 5ca6092bdfb250e547f6ffb5f14a0502f6ec788aa3aff0aee2f261dfcacd40bb — bun test — 20:52  up 7 days, 12:20, 1 user, load averages: 1.53 2.16 3.02 — Sun Nov 29 01:52:41 UTC 2026 to Sun Nov 29 01:57:23 UTC 2026 — exit status 0. Wait 773-sixth-pair-b-wait.log.
(lines omitted)
 2159 pass
 0 fail
 28721 expect() calls
(lines omitted)
The original test count, file count and timing line are in 774-sixth-pair-b-suite.log · SHA-256 5ca6092bdfb250e547f6ffb5f14a0502f6ec788aa3aff0aee2f261dfcacd40bb.

5. Full run and final gates

784-sixth-full-test.log · SHA-256 36225806ee2338a528fcfe3388c6f5a61f521354cad2717c71647b8fea33bb44 — bun test — 21:03  up 7 days, 12:31, 1 user, load averages: 1.73 2.00 2.42 — Sun Nov 29 02:03:46 UTC 2026 to Sun Nov 29 02:08:37 UTC 2026 — exit status 0. Wait 783-sixth-full-wait.log.
(lines omitted)
 2159 pass
 0 fail
 28751 expect() calls
(lines omitted)
The original test count, file count and timing line are in 784-sixth-full-test.log · SHA-256 36225806ee2338a528fcfe3388c6f5a61f521354cad2717c71647b8fea33bb44.

787-sixth-full-comparison.log · SHA-256 af2552ee6480f9cbfb37ebaafe0c5c1a3c507f11fcf7e2481e6dd4b051d85392 — python3 /private/tmp/m3-build.U6WP3RU0/compare.py compare logs/784-sixth-full-test.log — 21:08  1 user, load averages: 2.63 2.21 2.36 — Sun Nov 29 02:08:44 UTC 2026 to Sun Nov 29 02:08:44 UTC 2026 — exit status 0.
(lines omitted)
Baseline tests 2139 files 168
Baseline occurrences missing or changed 0
Head tests 2159 files 178
Tests: 2139 + 20 = 2159
Files: 168 + 10 = 178
Every baseline file and full test name passed; zero skips and zero todos.
(lines omitted)

The full run verified the lock, TypeScript, scope, importers, whitespace and clean tree. Both the full run and head gates passed 2,159 tests across 178 files with no skips or todos.

803-sixth-gate-runtime.log · SHA-256 0075534dd8b765019c27f50ee4eec55ef80851144fef3c49f249cf2321894c25 — Pinned Bun runtime check — 21:09  up 7 days, 12:36, 1 user, load averages: 2.35 2.17 2.34 — Sun Nov 29 02:09:22 UTC 2026 to Sun Nov 29 02:09:22 UTC 2026 — exit status 0.
804-sixth-gate-install.log · SHA-256 b4603e140933e1b0be02660d8dc6a6356a9eee5fc8cc13322f1b52861de68b4e — bun install --frozen-lockfile — 21:10  up 7 days, 12:37, 1 user, load averages: 1.80 2.06 2.29 — Sun Nov 29 02:10:09 UTC 2026 to Sun Nov 29 02:10:10 UTC 2026 — exit status 0.
805-sixth-gate-install-state.log · SHA-256 7daa3dfdd3e2e51aa28b7982d6186ff41973ee55dc12d7b14e3aced1478b6a6a — post_install — 21:10  1 user, load averages: 1.90 2.08 2.30 — Sun Nov 29 02:10:10 UTC 2026 to Sun Nov 29 02:10:10 UTC 2026 — exit status 0.
806-sixth-gate-tsc.log · SHA-256 a2bfdc1f570955d8f6c65d5eadd0cb504a8b5ca02a6ab0cc3e823e59f61af9cb — bunx tsc --noEmit — 21:11  up 7 days, 12:38, 1 user, load averages: 1.65 1.99 2.25 — Sun Nov 29 02:11:00 UTC 2026 to Sun Nov 29 02:11:03 UTC 2026 — exit status 0.
807-sixth-gate-suite-runtime.log · SHA-256 2f30f22394667c05635afdd06ceaad6c2f2d140fe52b62773d00e090b5438de1 — Pinned Bun runtime check — 21:11  up 7 days, 12:38, 1 user, load averages: 1.62 1.97 2.24 — Sun Nov 29 02:11:10 UTC 2026 to Sun Nov 29 02:11:11 UTC 2026 — exit status 0.
808-sixth-gate-wait.log · SHA-256 53fc209d0b7a58f694e9ac557554fc8a17ef7072869560ea4999f05d0e7788cb — zsh /private/tmp/m3-build.U6WP3RU0/quiet.zsh — 21:11  up 7 days, 12:38, 1 user, load averages: 1.57 1.95 2.23 — Sun Nov 29 02:11:13 UTC 2026 to Sun Nov 29 02:11:13 UTC 2026 — exit status 0.
809-sixth-gate-suite.log · SHA-256 68be8d7d56f73820fd75b96c6bc7283bcc6a4799e0f2c5b80f94c86b87e12301 — bun test — 21:11  up 7 days, 12:38, 1 user, load averages: 1.57 1.95 2.23 — Sun Nov 29 02:11:13 UTC 2026 to Sun Nov 29 02:15:55 UTC 2026 — exit status 0. Wait 808-sixth-gate-wait.log.
Checked 87 installs across 131 packages (no changes). Original timing in 804-sixth-gate-install.log · SHA-256 b4603e140933e1b0be02660d8dc6a6356a9eee5fc8cc13322f1b52861de68b4e.
809-sixth-gate-suite.log · SHA-256 68be8d7d56f73820fd75b96c6bc7283bcc6a4799e0f2c5b80f94c86b87e12301 — bun test — 21:11  up 7 days, 12:38, 1 user, load averages: 1.57 1.95 2.23 — Sun Nov 29 02:11:13 UTC 2026 to Sun Nov 29 02:15:55 UTC 2026 — exit status 0. Wait 808-sixth-gate-wait.log.
(lines omitted)
 2159 pass
 0 fail
 28751 expect() calls
(lines omitted)
The original test count, file count and timing line are in 809-sixth-gate-suite.log · SHA-256 68be8d7d56f73820fd75b96c6bc7283bcc6a4799e0f2c5b80f94c86b87e12301.

813-sixth-gate-comparison.log · SHA-256 f5205e845914f255f2c8e4209098c89b23183929ccd683898a510c4ee3841064 — python3 /private/tmp/m3-build.U6WP3RU0/compare.py compare logs/809-sixth-gate-suite.log — 21:16  1 user, load averages: 2.24 2.32 2.33 — Sun Nov 29 02:16:05 UTC 2026 to Sun Nov 29 02:16:05 UTC 2026 — exit status 0.
(lines omitted)
Baseline tests 2139 files 168
Baseline occurrences missing or changed 0
Head tests 2159 files 178
Tests: 2139 + 20 = 2159
Files: 168 + 10 = 178
Every baseline file and full test name passed; zero skips and zero todos.
(lines omitted)

6. Delivery, deviations and log account

tui/docs/verification/phase-3b-m3-build-log.md · SHA-256 5ec6ecb6ce20312da032c5ce7a1f7f565bacb30643ee3ebf8f1668501050e5cb

tui/docs/verification/phase-3b-m3-evidence.md · SHA-256 6bdc7fa2a766a2f6788cccbc092cfdfcd8fda359c7a114fc4af4c5799020e91b

evidence/SHA256.txt · SHA-256 7ac98c8586885f90346b8f6f57b0dae3bd7150e21a64c9bf8d2b419fd533aa8d

pr/pr-title.txt · SHA-256 4f755fa41df3e98229b7a8c14e1b8039d92387ee7492a4d57b060f5152784596

pr/pr-body.md · SHA-256 af429a6a2743a69e23e601be9755536191d1475759a8e6446bedf3500c6049e8

pr/m3-delivery-1-report.md · SHA-256 bf702bb1f6386ca9cbe43f783742a969550634b51c7ce29d1eeca18023013efb

pr/m3-delivery-2-report.md · SHA-256 b462016a6fe6d3f35b9923b6d61fc3d18892575f4f754b3377c71d6d49a8ed5a

815-sixth-prbody-attribution.log · SHA-256 ed0d52523dcdb884bd43b36032b2ef8bb8bdd244cb218c673f4b06c237140029 — check_prbody — 21:16  1 user, load averages: 2.24 2.32 2.33 — Sun Nov 29 02:16:06 UTC 2026 to Sun Nov 29 02:16:06 UTC 2026 — exit status 0.

816-sixth-branch-attribution.log · SHA-256 e1785ac119f919926fff6c9a3b1a2532026298fae980ccaf28ddc4c5e912927d — check_branch — 21:16  1 user, load averages: 2.24 2.32 2.33 — Sun Nov 29 02:16:06 UTC 2026 to Sun Nov 29 02:16:07 UTC 2026 — exit status 0.

Both attribution-shape checks passed. The branch range contains all fifteen file-changing commits since the binding base. This round records the macOS CI failure, the controlled diagnostic, the two-step restoration and the R7 observer correction. The actual CI read scheduling was not captured. The sixth-resume run receipts follow.

Each number from 715 onward identifies one receipt. Sequential Bun commands reserved their numbers together. Independent source reads, report preparation and scope checks sometimes opened higher-numbered logs before all the reserved runs had started. For example, the scope check in 810 began before the pre-suite runtime in 807. Use each receipt’s UTC times for execution order. All Bun runs were serial.

715-sixth-prompt-hashes.log · SHA-256 1b050e5525533cf6fc3652d39951f5d01abf189e0c43b1a3c1b446c2b2d5f195 — (cd prompt && shasum -a 256 -c SHA256.txt) — 19:41  1 user, load averages: 2.66 2.27 2.02 — Sun Nov 29 00:41:15 UTC 2026 to Sun Nov 29 00:41:15 UTC 2026 — exit status 0.
716-sixth-prompt-list.log · SHA-256 f56d1d0ed3958eb69dfeb4b3197008222a4caffc46c01c20b11df351ca018f0c — ls -A prompt — 19:41  1 user, load averages: 5.78 2.99 2.29 — Sun Nov 29 00:41:49 UTC 2026 to Sun Nov 29 00:41:49 UTC 2026 — exit status 0.
717-sixth-prompt-set.log · SHA-256 e36593bc22d6594e97311e7ed249b238e7e0b00a0ecfae2809cbb5680c04507d — python3 - — 19:41  1 user, load averages: 5.78 2.99 2.29 — Sun Nov 29 00:41:49 UTC 2026 to Sun Nov 29 00:41:49 UTC 2026 — exit status 0.
718-sixth-version.log · SHA-256 aebd884150a59b54654089bb40c8fe687617d583ce85145b4633e1fdc5b83867 — version_check — 19:41  1 user, load averages: 5.78 2.99 2.29 — Sun Nov 29 00:41:49 UTC 2026 to Sun Nov 29 00:41:49 UTC 2026 — exit status 0.
719-sixth-head.log · SHA-256 b48c9984e7c32f44c458011199004203aed92ac31fc15e4faefdb4c90636ffa1 — head_check — 19:41  1 user, load averages: 5.78 2.99 2.29 — Sun Nov 29 00:41:49 UTC 2026 to Sun Nov 29 00:41:49 UTC 2026 — exit status 0.
720-sixth-branch.log · SHA-256 0ee01913fbffdbef4d38f649f372c99ca8b180b190370e0f102f792f5950f793 — branch_check — 19:41  1 user, load averages: 5.78 2.99 2.29 — Sun Nov 29 00:41:49 UTC 2026 to Sun Nov 29 00:41:49 UTC 2026 — exit status 0.
721-sixth-tree.log · SHA-256 b1ce27b50254687f065d50ee58ccd3be06a149f6af0f6735986b738bcd23ca8b — tree_check — 19:41  1 user, load averages: 5.78 2.99 2.29 — Sun Nov 29 00:41:49 UTC 2026 to Sun Nov 29 00:41:49 UTC 2026 — exit status 0.
722-sixth-stash.log · SHA-256 7b75c749594469aab19f5c1954ee73e1dd4536ab33db56484f26771d141d301a — stash_check — 19:41  1 user, load averages: 5.78 2.99 2.29 — Sun Nov 29 00:41:49 UTC 2026 to Sun Nov 29 00:41:49 UTC 2026 — exit status 0.
723-sixth-pr-files.log · SHA-256 9219ea04470abeed8e21b05e057b8a6e41c731796b6c2875c625cc0de1d77f2e — python3 - — 19:41  1 user, load averages: 5.78 2.99 2.29 — Sun Nov 29 00:41:49 UTC 2026 to Sun Nov 29 00:41:50 UTC 2026 — exit status 0.
724-sixth-log-set.log · SHA-256 a5cfd6cb8837d0c1c96bae2698ed057b6922a07fa68da272c66f6e25bb9dcb73 — python3 - — 19:41  1 user, load averages: 5.78 2.99 2.29 — Sun Nov 29 00:41:50 UTC 2026 to Sun Nov 29 00:41:50 UTC 2026 — exit status 0.
725-sixth-evidence.log · SHA-256 6798e2473bac79a1f8508ead1b1ba6214403e5cddbe702e26254898eafdbffa1 — evidence_check — 19:41  1 user, load averages: 5.78 2.99 2.29 — Sun Nov 29 00:41:50 UTC 2026 to Sun Nov 29 00:41:50 UTC 2026 — exit status 0.
726-sixth-before-runtime.log · SHA-256 d0d9d15099841a73cfcea941dee50f185323cbd9561212d2732c8dfffb0d112d — Pinned Bun runtime check — 19:42  up 7 days, 11:09, 1 user, load averages: 6.90 3.59 2.54 — Sun Nov 29 00:42:23 UTC 2026 to Sun Nov 29 00:42:24 UTC 2026 — exit status 0.
727-sixth-before-wait.log · SHA-256 8adac3e82b05ca5a17c224f5a8677377c5b734c3de88b224970218606e8c5daf — zsh /private/tmp/m3-build.U6WP3RU0/quiet.zsh — 19:42  up 7 days, 11:10, 1 user, load averages: 6.90 3.59 2.54 — Sun Nov 29 00:42:25 UTC 2026 to Sun Nov 29 00:45:25 UTC 2026 — exit status 0.
728-sixth-before-batch.log · SHA-256 23e4265e287fe87de30b2908f850fc063d12e9749b0cb9a0edf85027dd72058d — 20 sequential runs of bun test test/phase3b/malformed-host.test.ts — 19:45  up 7 days, 11:13, 1 user, load averages: 1.89 2.77 2.39 — Sun Nov 29 00:45:25 UTC 2026 to Sun Nov 29 00:45:59 UTC 2026 — exit status 0. Wait 727-sixth-before-wait.log.
729-sixth-before-suite-runtime.log · SHA-256 98b8ca260e163399adb473dcdbfbcfe7dc964d264596405f2ad36bd29fb1c26c — Pinned Bun runtime check — 20:03  up 7 days, 11:31, 1 user, load averages: 2.91 2.03 2.09 — Sun Nov 29 01:03:35 UTC 2026 to Sun Nov 29 01:03:36 UTC 2026 — exit status 0.
730-sixth-before-suite-wait.log · SHA-256 844a9b678052c6465d53d9ebefcf5b117d68516bb9d03461ef722e93ac92b0ca — zsh /private/tmp/m3-build.U6WP3RU0/quiet.zsh — 20:03  up 7 days, 11:31, 1 user, load averages: 3.16 2.10 2.11 — Sun Nov 29 01:03:37 UTC 2026 to Sun Nov 29 01:05:37 UTC 2026 — exit status 0.
731-sixth-before-suite.log · SHA-256 87eeff79633100420d29481df6ad588c56559dbb2b6f6ef0541a10d673c73d22 — bun test — 20:05  up 7 days, 11:33, 1 user, load averages: 1.96 2.09 2.11 — Sun Nov 29 01:05:37 UTC 2026 to Sun Nov 29 01:10:21 UTC 2026 — exit status 0. Wait 730-sixth-before-suite-wait.log.
732-sixth-before-suite-runtime.log · SHA-256 7bf81babbe3c6dfd096872d4b5c618af51396fc13097aceafc2cff4810813b9c — Pinned Bun runtime check — 20:10  up 7 days, 11:38, 1 user, load averages: 2.29 2.45 2.29 — Sun Nov 29 01:10:38 UTC 2026 to Sun Nov 29 01:10:38 UTC 2026 — exit status 0.
733-sixth-before-suite-wait.log · SHA-256 b95acbd9e92f4dd071611b4b633f774f8895db7f328b7f88a4575cfbac9a02b1 — zsh /private/tmp/m3-build.U6WP3RU0/quiet.zsh — 20:10  up 7 days, 11:38, 1 user, load averages: 2.29 2.45 2.29 — Sun Nov 29 01:10:40 UTC 2026 to Sun Nov 29 01:11:10 UTC 2026 — exit status 0.
734-sixth-before-suite.log · SHA-256 3eb2916e614995417015b1c7fa0db0feb0bdf394166c05f666d4a74ae30b85e1 — bun test — 20:11  up 7 days, 11:38, 1 user, load averages: 1.70 2.29 2.24 — Sun Nov 29 01:11:11 UTC 2026 to Sun Nov 29 01:15:53 UTC 2026 — exit status 0. Wait 733-sixth-before-suite-wait.log.
735-sixth-observation-sources.log · SHA-256 f59511c7064f2c2e40de51492065e9fd0750aa5defec04379bef08e7334eeff4 — read_r7 — 20:11  1 user, load averages: 2.39 2.41 2.28 — Sun Nov 29 01:11:43 UTC 2026 to Sun Nov 29 01:11:43 UTC 2026 — exit status 0.
736-sixth-decoder-lifecycle.log · SHA-256 13e9a9342740deab3e58d2fd22b11e9d83b5086659688d0d22034041b345e4f5 — remaining_sources — 20:11  1 user, load averages: 2.25 2.38 2.27 — Sun Nov 29 01:11:49 UTC 2026 to Sun Nov 29 01:11:49 UTC 2026 — exit status 0.
737-sixth-fact-and-test-contract.log · SHA-256 1c2550aa8eb635d611032318ab3618d29272e8d6a10beb6674e47bfe197a70d6 — r7_facts — 20:12  1 user, load averages: 2.16 2.35 2.27 — Sun Nov 29 01:12:13 UTC 2026 to Sun Nov 29 01:12:13 UTC 2026 — exit status 0.
738-sixth-settlement-contract.log · SHA-256 ec73fe1329cf8092a3164a56c02fea55344841b3c74ffc5c642474fed82c42b4 — more — 20:13  1 user, load averages: 2.04 2.27 2.24 — Sun Nov 29 01:13:28 UTC 2026 to Sun Nov 29 01:13:28 UTC 2026 — exit status 0.
739-sixth-monitor-order.log · SHA-256 0116681b490d1f387dcf1cd2a446261051333849bf420f1e036bc06454e19568 — check_scheduling — 20:15  1 user, load averages: 4.34 2.93 2.49 — Sun Nov 29 01:15:42 UTC 2026 to Sun Nov 29 01:15:42 UTC 2026 — exit status 0.
740-sixth-before-summary.log · SHA-256 7196d21e1769db4548d138f6db3614e38801a06f4cc47abce82829efc4f6fdc4 — python3 /private/tmp/m3-build.U6WP3RU0/round5-batch.py logs/728-sixth-before-batch.log — 20:16  1 user, load averages: 3.19 2.80 2.46 — Sun Nov 29 01:16:19 UTC 2026 to Sun Nov 29 01:16:19 UTC 2026 — exit status 0.
741-sixth-diagnostic-setup.log · SHA-256 5156fb0e35f9fc472300e32f3dfa6b79fc9a894017c295bb79f6bbdcd5a80692 — python3 - — 20:16  1 user, load averages: 3.19 2.80 2.46 — Sun Nov 29 01:16:19 UTC 2026 to Sun Nov 29 01:16:19 UTC 2026 — exit status 0.
742-sixth-diagnostic-diff.log · SHA-256 f3ce5c9f0abca3281b6912f418d680f396d287a1ccc7628d0744dc7a822a7ffb — git -C tui diff -- packages/broker/src/pty-host-supervisor.ts test/phase3b/malformed-observation.ts — 20:16  1 user, load averages: 3.19 2.80 2.46 — Sun Nov 29 01:16:19 UTC 2026 to Sun Nov 29 01:16:19 UTC 2026 — exit status 0.
743-sixth-diagnostic-runtime.log · SHA-256 3afdf55284674013ab770cd705fd0afd2f6a05be51d67fe53449929b2c791683 — Pinned Bun runtime check — 20:18  up 7 days, 11:46, 1 user, load averages: 3.76 3.12 2.64 — Sun Nov 29 01:18:40 UTC 2026 to Sun Nov 29 01:18:41 UTC 2026 — exit status 0.
744-sixth-diagnostic-wait.log · SHA-256 9f405760b6ce015941c7011eca8a22198298e4b815dceedf0ae504db959c4800 — zsh /private/tmp/m3-build.U6WP3RU0/quiet.zsh — 20:18  up 7 days, 11:46, 1 user, load averages: 3.76 3.12 2.64 — Sun Nov 29 01:18:42 UTC 2026 to Sun Nov 29 01:26:12 UTC 2026 — exit status 0.
745-sixth-diagnostic-test.log · SHA-256 18b8bac4c675852a951378f3c42f2fab40cd2acc3b7212fc1c013374ade78c1c — bun test test/phase3b/malformed-host.test.ts — 20:26  up 7 days, 11:53, 1 user, load averages: 1.96 2.78 2.70 — Sun Nov 29 01:26:12 UTC 2026 to Sun Nov 29 01:26:15 UTC 2026 — exit status 1. Wait 744-sixth-diagnostic-wait.log.
746-sixth-diagnostic-progress.log · SHA-256 26893d7d74aa4f4cc794f6a020fd01a87cf7cf2f1c3ff9ca88d9d891853a8043 — diag_progress — 20:22  1 user, load averages: 3.39 3.30 2.82 — Sun Nov 29 01:22:55 UTC 2026 to Sun Nov 29 01:22:55 UTC 2026 — exit status 0.
747-sixth-prepare-run-records.log · SHA-256 14e9aad172b8e957fb5b8bf556fae4ff3810bf0ccbee2cb8dbfd0874908bf314 — new_file /private/tmp/m3-build.U6WP3RU0/m6-records.py — 20:23  1 user, load averages: 2.28 3.01 2.73 — Sun Nov 29 01:23:37 UTC 2026 to Sun Nov 29 01:23:37 UTC 2026 — exit status 0.
748-sixth-diagnostic-restore.log · SHA-256 de66d4c011563b705cfc2e104408cc458e4fce46c7f5b2b98a1d00d6357b8793 — zsh /private/tmp/m3-build.U6WP3RU0/restore.zsh packages/broker/src/pty-host-supervisor.ts test/phase3b/malformed-observation.ts — 20:26  1 user, load averages: 2.09 2.78 2.70 — Sun Nov 29 01:26:24 UTC 2026 to Sun Nov 29 01:26:24 UTC 2026 — exit status 0.
749-sixth-restore-verified.log · SHA-256 92e89769eb97b141353a71ef09912ab7ac075f90dd1bcdfb1f6c8bea20d5295a — check_restore — 20:26  1 user, load averages: 2.09 2.78 2.70 — Sun Nov 29 01:26:24 UTC 2026 to Sun Nov 29 01:26:24 UTC 2026 — exit status 1.
750-sixth-observer-restored.log · SHA-256 e056a8c2dd6d379c6a35754a9676ba326038b61ff5277ca02a4c333c36c1e0ed — zsh /private/tmp/m3-build.U6WP3RU0/restore.zsh test/phase3b/malformed-observation.ts — 20:26  1 user, load averages: 2.16 2.78 2.70 — Sun Nov 29 01:26:29 UTC 2026 to Sun Nov 29 01:26:29 UTC 2026 — exit status 0.
751-sixth-diagnostic-clean.log · SHA-256 104de2052a2eb1294eb067a0a10ff43c5a67dd7f8e6ac3238929338333e42016 — verify — 20:26  1 user, load averages: 2.16 2.78 2.70 — Sun Nov 29 01:26:29 UTC 2026 to Sun Nov 29 01:26:29 UTC 2026 — exit status 0.
752-sixth-fix-observation.log · SHA-256 5b71751466b5a2ac814b79a83e6309071451fe9534aed4c9b7f2d66b2b022822 — python3 - — 20:27  1 user, load averages: 1.69 2.48 2.59 — Sun Nov 29 01:27:46 UTC 2026 to Sun Nov 29 01:27:46 UTC 2026 — exit status 0.
753-sixth-fix-diff.log · SHA-256 464ed41d63c5af5570ba99bb854eaf6af3ff2c3e6a2154f0a1e6a5490dbba87b — git -C tui diff -- test/phase3b/malformed-observation.ts — 20:27  1 user, load averages: 1.69 2.48 2.59 — Sun Nov 29 01:27:46 UTC 2026 to Sun Nov 29 01:27:46 UTC 2026 — exit status 0.
754-sixth-fix-message.log · SHA-256 3706b267f5805ddbc09a78b00a26cd04d3ba4cbdc1cfb61303d9c0868d93123b — write_new /private/tmp/m3-build.U6WP3RU0/message-sixth-fix — 20:27  1 user, load averages: 1.69 2.48 2.59 — Sun Nov 29 01:27:46 UTC 2026 to Sun Nov 29 01:27:46 UTC 2026 — exit status 0.
755-sixth-fix-message-check.log · SHA-256 0e97de724360545f6b2f1c8245f628e9cc78509ecb720d9d54cd5fb85699a5a3 — zsh /private/tmp/m3-build.U6WP3RU0/check-message.zsh /private/tmp/m3-build.U6WP3RU0/message-sixth-fix — 20:27  1 user, load averages: 1.69 2.48 2.59 — Sun Nov 29 01:27:46 UTC 2026 to Sun Nov 29 01:27:46 UTC 2026 — exit status 0.
756-sixth-fix-scope.log · SHA-256 3e1df85b4401f598013b06ba3ae511d915a23097d4732745f71ac2db05c25af7 — check_fix — 20:27  1 user, load averages: 1.69 2.48 2.59 — Sun Nov 29 01:27:46 UTC 2026 to Sun Nov 29 01:27:46 UTC 2026 — exit status 0.
757-sixth-stage-fix.log · SHA-256 ee68f797e005c37bd4ec1fca54a519203331b235d9ec3127ba2ebf9853645f54 — git -C tui add -- test/phase3b/malformed-observation.ts — 20:27  1 user, load averages: 1.69 2.48 2.59 — Sun Nov 29 01:27:46 UTC 2026 to Sun Nov 29 01:27:46 UTC 2026 — exit status 0.
758-sixth-commit-fix.log · SHA-256 e79119fb5c3f315bfae9481be3ff3dae3b2bef638edfa9d513d7fc8332cc9add — git -C tui commit -F /private/tmp/m3-build.U6WP3RU0/message-sixth-fix — 20:27  1 user, load averages: 1.69 2.48 2.59 — Sun Nov 29 01:27:46 UTC 2026 to Sun Nov 29 01:27:46 UTC 2026 — exit status 0.
759-sixth-fix-head.log · SHA-256 001c0c09bc55aff6d36048826e6ee9c38075212203a51f308702ac71cfd6a662 — head_fix — 20:27  1 user, load averages: 1.69 2.48 2.59 — Sun Nov 29 01:27:46 UTC 2026 to Sun Nov 29 01:27:46 UTC 2026 — exit status 0.
760-sixth-after-runtime.log · SHA-256 f646556be79f87864611e4de66eeac318e3e71396553779954f53e6b6dfbb53e — Pinned Bun runtime check — 20:30  up 7 days, 11:58, 1 user, load averages: 2.18 2.29 2.48 — Sun Nov 29 01:30:36 UTC 2026 to Sun Nov 29 01:30:37 UTC 2026 — exit status 0.
761-sixth-after-wait.log · SHA-256 49b2f4d1a5afbe7c4b0b260832d4013d44e83bed255b319f899fcddcbbd2587e — zsh /private/tmp/m3-build.U6WP3RU0/quiet.zsh — 20:30  up 7 days, 11:58, 1 user, load averages: 2.18 2.29 2.48 — Sun Nov 29 01:30:38 UTC 2026 to Sun Nov 29 01:41:39 UTC 2026 — exit status 0.
762-sixth-after-batch.log · SHA-256 8959980033eb621438ccf6f519af5aa7c2737892cdb49eddb9290cde8a802df5 — 50 sequential runs of bun test test/phase3b/malformed-host.test.ts — 20:41  up 7 days, 12:09, 1 user, load averages: 1.95 3.66 4.20 — Sun Nov 29 01:41:39 UTC 2026 to Sun Nov 29 01:43:00 UTC 2026 — exit status 0. Wait 761-sixth-after-wait.log.
763-sixth-break-scope.log · SHA-256 fd0c826ee5ba0addd362acd581ceb3bd169aaa720a1b0eb9a401a77d1061b0c4 — python3 - — 20:30  1 user, load averages: 17.09 5.41 3.58 — Sun Nov 29 01:30:51 UTC 2026 to Sun Nov 29 01:30:51 UTC 2026 — exit status 0.
764-sixth-full-check-setup.log · SHA-256 45534b7cde17454b16c54fc12df93a0e7b19e5d501027f19d5a45ba5deb72c77 — python3 - — 20:30  1 user, load averages: 17.09 5.41 3.58 — Sun Nov 29 01:30:51 UTC 2026 to Sun Nov 29 01:30:51 UTC 2026 — exit status 0.
765-sixth-prepare-delivery.log · SHA-256 bc78891a02641b9260692091107a95c8e78fc92a05ff1d82ba5d826fc0ebfa2f — append_source — 20:32  1 user, load averages: 19.56 9.96 5.53 — Sun Nov 29 01:32:02 UTC 2026 to Sun Nov 29 01:32:02 UTC 2026 — exit status 0.
766-sixth-log-message.log · SHA-256 5caffb29f49c51639addf931232a8c60cd7d8882c7a4c5aedbd6a44bba56a14d — new_file /private/tmp/m3-build.U6WP3RU0/message-sixth-log — 20:33  1 user, load averages: 8.06 8.56 5.41 — Sun Nov 29 01:33:30 UTC 2026 to Sun Nov 29 01:33:30 UTC 2026 — exit status 0.
767-sixth-prepare-final-check.log · SHA-256 54ee68bd3f802a217b6d85302151c422f98990a116341a84a6ece8de393e45da — new_file /private/tmp/m3-build.U6WP3RU0/m6-final-check.py — 20:33  1 user, load averages: 8.06 8.56 5.41 — Sun Nov 29 01:33:30 UTC 2026 to Sun Nov 29 01:33:30 UTC 2026 — exit status 0.
768-sixth-corrected-progress.log · SHA-256 dbb8043774eddbc75438424ab7dc9d6770411ef6a9a1ee9a7f36012e2b9995ad — summary_progress — 20:38  1 user, load averages: 2.06 4.89 4.67 — Sun Nov 29 01:38:34 UTC 2026 to Sun Nov 29 01:38:34 UTC 2026 — exit status 0.
769-sixth-pair-a-runtime.log · SHA-256 7d7345ab054fa3ae77a00c776bee8dab736de6221d642f15ee703eeddf20ac2e — Pinned Bun runtime check — 20:44  up 7 days, 12:12, 1 user, load averages: 2.27 3.11 3.87 — Sun Nov 29 01:44:25 UTC 2026 to Sun Nov 29 01:44:25 UTC 2026 — exit status 0.
770-sixth-pair-a-wait.log · SHA-256 cc78e847a9d16b7284e7b718fe2e92c433916b7946ab708188fd2cec5bdee3ef — zsh /private/tmp/m3-build.U6WP3RU0/quiet.zsh — 20:44  up 7 days, 12:12, 1 user, load averages: 2.27 3.11 3.87 — Sun Nov 29 01:44:26 UTC 2026 to Sun Nov 29 01:44:56 UTC 2026 — exit status 0.
771-sixth-pair-a-suite.log · SHA-256 0a24ae60cb1afde58772ef49698ce5476778c07a95ebd48624b7b6c2b5c42e77 — bun test — 20:44  up 7 days, 12:12, 1 user, load averages: 1.97 2.95 3.79 — Sun Nov 29 01:44:56 UTC 2026 to Sun Nov 29 01:49:37 UTC 2026 — exit status 0. Wait 770-sixth-pair-a-wait.log.
772-sixth-pair-b-runtime.log · SHA-256 db061c56d6162c7f0e3d2725080c306d7a8aed0308bb0bc2242e44d80594fc5a — Pinned Bun runtime check — 20:49  up 7 days, 12:17, 1 user, load averages: 2.16 2.37 3.27 — Sun Nov 29 01:49:40 UTC 2026 to Sun Nov 29 01:49:40 UTC 2026 — exit status 0.
773-sixth-pair-b-wait.log · SHA-256 0c662291870f93a2657bd60a0cde5bb65016a04836bc7e1b255e2fce5d48f2bf — zsh /private/tmp/m3-build.U6WP3RU0/quiet.zsh — 20:49  up 7 days, 12:17, 1 user, load averages: 2.07 2.35 3.25 — Sun Nov 29 01:49:41 UTC 2026 to Sun Nov 29 01:52:41 UTC 2026 — exit status 0.
774-sixth-pair-b-suite.log · SHA-256 5ca6092bdfb250e547f6ffb5f14a0502f6ec788aa3aff0aee2f261dfcacd40bb — bun test — 20:52  up 7 days, 12:20, 1 user, load averages: 1.53 2.16 3.02 — Sun Nov 29 01:52:41 UTC 2026 to Sun Nov 29 01:57:23 UTC 2026 — exit status 0. Wait 773-sixth-pair-b-wait.log.
775-sixth-fifty-verification.log · SHA-256 5b5ab20ac1a69f134e8b06164bd4d3ba363cb5fd183c35363c413d1888fd0aa0 — python3 - — 20:50  1 user, load averages: 2.13 2.33 3.18 — Sun Nov 29 01:50:43 UTC 2026 to Sun Nov 29 01:50:43 UTC 2026 — exit status 0.
776-sixth-second-progress.log · SHA-256 74e77bf5eae7f638f877c5758819c975e927e84b7162a7db4791a9e6e1b869d0 — stage — 20:55  1 user, load averages: 1.28 1.75 2.67 — Sun Nov 29 01:55:49 UTC 2026 to Sun Nov 29 01:55:49 UTC 2026 — exit status 0.
777-sixth-full-start.log · SHA-256 b88a9f3ac50a2d485a761e680e645bce41a44a302426eb87d577e58107b1f5b1 — full_start — 20:57  1 user, load averages: 2.64 2.08 2.69 — Sun Nov 29 01:57:32 UTC 2026 to Sun Nov 29 01:57:32 UTC 2026 — exit status 0.
778-sixth-full-runtime.log · SHA-256 5c06dab2c86897d3813ee95b451df6addd1307b12b2ad57aa26961099a8e6991 — Pinned Bun runtime check — 20:58  up 7 days, 12:26, 1 user, load averages: 1.49 1.84 2.54 — Sun Nov 29 01:58:52 UTC 2026 to Sun Nov 29 01:58:52 UTC 2026 — exit status 0.
779-sixth-full-install.log · SHA-256 6c364111074973a38eca4da90c571300cfd6fb0714a93e814da40ff546cb507d — bun install --frozen-lockfile — 20:58  up 7 days, 12:26, 1 user, load averages: 1.49 1.84 2.54 — Sun Nov 29 01:58:54 UTC 2026 to Sun Nov 29 01:58:54 UTC 2026 — exit status 0.
780-sixth-full-install-state.log · SHA-256 9b865e7e43a4e31549041607341798e2928e9449198d6ea5e47b32ce86015fab — post_install — 20:58  1 user, load averages: 1.49 1.84 2.54 — Sun Nov 29 01:58:54 UTC 2026 to Sun Nov 29 01:58:54 UTC 2026 — exit status 0.
781-sixth-full-tsc.log · SHA-256 abc9ea22a83ad40fb69ea2fcc94017bb016a15f28dd80b8c916aecd3920aa03c — bunx tsc --noEmit — 20:58  up 7 days, 12:26, 1 user, load averages: 1.69 1.87 2.55 — Sun Nov 29 01:58:57 UTC 2026 to Sun Nov 29 01:59:00 UTC 2026 — exit status 0.
782-sixth-full-suite-runtime.log · SHA-256 c2936cfe41b53b1ddd8953af733c5ee8429924b883b300b5b853cd2d4077175b — Pinned Bun runtime check — 21:02  up 7 days, 12:29, 1 user, load averages: 2.39 2.03 2.46 — Sun Nov 29 02:02:15 UTC 2026 to Sun Nov 29 02:02:15 UTC 2026 — exit status 0.
783-sixth-full-wait.log · SHA-256 41c7ad197f05e8e3c218d788a96897fb117bcc9fb06d475aa4cd9e6e32113de8 — zsh /private/tmp/m3-build.U6WP3RU0/quiet.zsh — 21:02  up 7 days, 12:29, 1 user, load averages: 2.39 2.03 2.46 — Sun Nov 29 02:02:16 UTC 2026 to Sun Nov 29 02:03:46 UTC 2026 — exit status 0.
784-sixth-full-test.log · SHA-256 36225806ee2338a528fcfe3388c6f5a61f521354cad2717c71647b8fea33bb44 — bun test — 21:03  up 7 days, 12:31, 1 user, load averages: 1.73 2.00 2.42 — Sun Nov 29 02:03:46 UTC 2026 to Sun Nov 29 02:08:37 UTC 2026 — exit status 0. Wait 783-sixth-full-wait.log.
785-sixth-record-account.log · SHA-256 3a34d86030ea58c3223e1f9f68c2966358c06a728a080d5cc2a0d040b2fe6869 — python3 - — 21:03  1 user, load averages: 1.95 2.06 2.44 — Sun Nov 29 02:03:35 UTC 2026 to Sun Nov 29 02:03:35 UTC 2026 — exit status 0.
786-sixth-full-list.log · SHA-256 a125fd78f51e5b95be8a8154e4a0d4901f6612baf208a913ea4349f9b1cd0e1b — python3 /private/tmp/m3-build.U6WP3RU0/compare.py list logs/784-sixth-full-test.log — 21:08  1 user, load averages: 2.63 2.21 2.36 — Sun Nov 29 02:08:44 UTC 2026 to Sun Nov 29 02:08:44 UTC 2026 — exit status 0.
787-sixth-full-comparison.log · SHA-256 af2552ee6480f9cbfb37ebaafe0c5c1a3c507f11fcf7e2481e6dd4b051d85392 — python3 /private/tmp/m3-build.U6WP3RU0/compare.py compare logs/784-sixth-full-test.log — 21:08  1 user, load averages: 2.63 2.21 2.36 — Sun Nov 29 02:08:44 UTC 2026 to Sun Nov 29 02:08:44 UTC 2026 — exit status 0.
788-sixth-full-whitespace.log · SHA-256 0a435c352b0e5f617f476aed8607cdc4569452dcea28aa1d40fa3285b53813f1 — git -C tui diff --check a7ceccbe96950b63646edc1dc6cc8590c957bf28 HEAD — 21:08  1 user, load averages: 2.63 2.21 2.36 — Sun Nov 29 02:08:44 UTC 2026 to Sun Nov 29 02:08:44 UTC 2026 — exit status 0.
789-sixth-full-paths.log · SHA-256 428c15f0db669e8f18244b68f68de8dd349e218d515955cd1628b8d05cb9fce4 — git -C tui diff --name-status a7ceccbe96950b63646edc1dc6cc8590c957bf28 HEAD — 21:08  1 user, load averages: 2.63 2.21 2.36 — Sun Nov 29 02:08:44 UTC 2026 to Sun Nov 29 02:08:44 UTC 2026 — exit status 0.
790-sixth-full-pin.log · SHA-256 4f854ea3509bf248eff3d3a1372a611f15d6bd1e8837fbd26c5c0a715ea10dfc — git -C tui diff a7ceccbe96950b63646edc1dc6cc8590c957bf28 HEAD -- test/phase3a/harness-separation.test.ts — 21:08  1 user, load averages: 2.63 2.21 2.36 — Sun Nov 29 02:08:44 UTC 2026 to Sun Nov 29 02:08:44 UTC 2026 — exit status 0.
791-sixth-full-protected.log · SHA-256 5cd516a23e19da31abd711b39d140b15d2e0ba2383d15d3e0a4eca0f58664075 — Command in source receipt — 21:08  1 user, load averages: 2.63 2.21 2.36 — Sun Nov 29 02:08:45 UTC 2026 to Sun Nov 29 02:08:45 UTC 2026 — exit status 0.
792-sixth-full-packages.log · SHA-256 6143c349a79da38dd7b3993f95953435eb8ddbe7a1f3570b6125ca3eb0f3cd6d — git -C tui diff --stat a7ceccbe96950b63646edc1dc6cc8590c957bf28 HEAD -- '*package.json' '*tsconfig*' bun.lock — 21:08  1 user, load averages: 2.63 2.21 2.36 — Sun Nov 29 02:08:45 UTC 2026 to Sun Nov 29 02:08:45 UTC 2026 — exit status 0.
793-sixth-full-existing.log · SHA-256 70f9a78376b31f31ab3019d475c24a3269b184f8754d6a4dac70d8a4951891cd — git -C tui diff --name-only --diff-filter=M a7ceccbe96950b63646edc1dc6cc8590c957bf28 HEAD -- '*.test.ts' '*.test.tsx' — 21:08  1 user, load averages: 2.63 2.21 2.36 — Sun Nov 29 02:08:45 UTC 2026 to Sun Nov 29 02:08:45 UTC 2026 — exit status 0.
794-sixth-full-importers.log · SHA-256 0900969b9d6b235ea8f04638f85adff15f01c5162d0b914e994683f337d77d00 — python3 /private/tmp/m3-build.U6WP3RU0/imports.py — 21:08  1 user, load averages: 2.63 2.21 2.36 — Sun Nov 29 02:08:45 UTC 2026 to Sun Nov 29 02:08:45 UTC 2026 — exit status 0.
795-sixth-full-status.log · SHA-256 ff44a05f54c6a60977d795878dbb4705d693ed8d295f57dbda1dfc36b0766bf1 — git -C tui status -sb — 21:08  1 user, load averages: 2.63 2.21 2.36 — Sun Nov 29 02:08:45 UTC 2026 to Sun Nov 29 02:08:45 UTC 2026 — exit status 0.
796-sixth-full-untracked.log · SHA-256 4fd3df4fcb9eab808583d8ce906019b8f3fc80eaf68f565c7bdd254294d0edbb — git -C tui ls-files --others --exclude-standard — 21:08  1 user, load averages: 2.63 2.21 2.36 — Sun Nov 29 02:08:45 UTC 2026 to Sun Nov 29 02:08:45 UTC 2026 — exit status 0.
797-sixth-log-message-check.log · SHA-256 39a6a7f381b5688592092b4afdd0a63ddefb2105767a78cdd112f919e3b89096 — zsh /private/tmp/m3-build.U6WP3RU0/check-message.zsh /private/tmp/m3-build.U6WP3RU0/message-sixth-log — 21:08  1 user, load averages: 2.35 2.16 2.34 — Sun Nov 29 02:08:59 UTC 2026 to Sun Nov 29 02:08:59 UTC 2026 — exit status 0.
798-sixth-log-append.log · SHA-256 2a68de78991049350989dfc18a4d305dbebefc42400950366b28e3d59116bc4d — python3 /private/tmp/m3-build.U6WP3RU0/m6-records.py close 797 — 21:08  1 user, load averages: 2.35 2.16 2.34 — Sun Nov 29 02:08:59 UTC 2026 to Sun Nov 29 02:09:01 UTC 2026 — exit status 0.
799-sixth-log-prefix.log · SHA-256 2e5e5b1f0f17dc9057a14ea43e144982a23e20eccdf1ed2800322de9a1e013c8 — validate_append — 21:09  1 user, load averages: 2.35 2.16 2.34 — Sun Nov 29 02:09:01 UTC 2026 to Sun Nov 29 02:09:01 UTC 2026 — exit status 0.
800-sixth-stage-log.log · SHA-256 6bdab502067ada7e06163366d28ce498368fe758ec5e52b23a726f6f8aae7ceb — git -C tui add -- docs/verification/phase-3b-m3-build-log.md — 21:09  1 user, load averages: 2.35 2.16 2.34 — Sun Nov 29 02:09:01 UTC 2026 to Sun Nov 29 02:09:01 UTC 2026 — exit status 0.
801-sixth-commit-log.log · SHA-256 d3f69b4dd2e36c1dc3c92505404a7db432d60f3a822a24922599a0a698146a09 — git -C tui commit -F /private/tmp/m3-build.U6WP3RU0/message-sixth-log — 21:09  1 user, load averages: 2.35 2.16 2.34 — Sun Nov 29 02:09:01 UTC 2026 to Sun Nov 29 02:09:01 UTC 2026 — exit status 0.
802-sixth-gate-start.log · SHA-256 313a901f8ba352bec1ee17352840ee9adb38fc59ea36848153eb071cb2829bbe — verify_head — 21:09  1 user, load averages: 2.35 2.16 2.34 — Sun Nov 29 02:09:01 UTC 2026 to Sun Nov 29 02:09:01 UTC 2026 — exit status 0.
803-sixth-gate-runtime.log · SHA-256 0075534dd8b765019c27f50ee4eec55ef80851144fef3c49f249cf2321894c25 — Pinned Bun runtime check — 21:09  up 7 days, 12:36, 1 user, load averages: 2.35 2.17 2.34 — Sun Nov 29 02:09:22 UTC 2026 to Sun Nov 29 02:09:22 UTC 2026 — exit status 0.
804-sixth-gate-install.log · SHA-256 b4603e140933e1b0be02660d8dc6a6356a9eee5fc8cc13322f1b52861de68b4e — bun install --frozen-lockfile — 21:10  up 7 days, 12:37, 1 user, load averages: 1.80 2.06 2.29 — Sun Nov 29 02:10:09 UTC 2026 to Sun Nov 29 02:10:10 UTC 2026 — exit status 0.
805-sixth-gate-install-state.log · SHA-256 7daa3dfdd3e2e51aa28b7982d6186ff41973ee55dc12d7b14e3aced1478b6a6a — post_install — 21:10  1 user, load averages: 1.90 2.08 2.30 — Sun Nov 29 02:10:10 UTC 2026 to Sun Nov 29 02:10:10 UTC 2026 — exit status 0.
806-sixth-gate-tsc.log · SHA-256 a2bfdc1f570955d8f6c65d5eadd0cb504a8b5ca02a6ab0cc3e823e59f61af9cb — bunx tsc --noEmit — 21:11  up 7 days, 12:38, 1 user, load averages: 1.65 1.99 2.25 — Sun Nov 29 02:11:00 UTC 2026 to Sun Nov 29 02:11:03 UTC 2026 — exit status 0.
807-sixth-gate-suite-runtime.log · SHA-256 2f30f22394667c05635afdd06ceaad6c2f2d140fe52b62773d00e090b5438de1 — Pinned Bun runtime check — 21:11  up 7 days, 12:38, 1 user, load averages: 1.62 1.97 2.24 — Sun Nov 29 02:11:10 UTC 2026 to Sun Nov 29 02:11:11 UTC 2026 — exit status 0.
808-sixth-gate-wait.log · SHA-256 53fc209d0b7a58f694e9ac557554fc8a17ef7072869560ea4999f05d0e7788cb — zsh /private/tmp/m3-build.U6WP3RU0/quiet.zsh — 21:11  up 7 days, 12:38, 1 user, load averages: 1.57 1.95 2.23 — Sun Nov 29 02:11:13 UTC 2026 to Sun Nov 29 02:11:13 UTC 2026 — exit status 0.
809-sixth-gate-suite.log · SHA-256 68be8d7d56f73820fd75b96c6bc7283bcc6a4799e0f2c5b80f94c86b87e12301 — bun test — 21:11  up 7 days, 12:38, 1 user, load averages: 1.57 1.95 2.23 — Sun Nov 29 02:11:13 UTC 2026 to Sun Nov 29 02:15:55 UTC 2026 — exit status 0. Wait 808-sixth-gate-wait.log.
810-sixth-final-scope.log · SHA-256 31552eb2d22e79ebf1109af53d4ff03d0311752d3ea95cb5bc71bfdf298f2893 — check_scope — 21:09  1 user, load averages: 2.14 2.13 2.32 — Sun Nov 29 02:09:33 UTC 2026 to Sun Nov 29 02:09:33 UTC 2026 — exit status 0.
811-sixth-receipt-chronology.log · SHA-256 27ea03e28b6341dfaaeaf8e2a35c4ea12e4f74a15ead7dffc5f00011758ea00a — python3 - — 21:12  1 user, load averages: 2.29 2.08 2.26 — Sun Nov 29 02:12:13 UTC 2026 to Sun Nov 29 02:12:13 UTC 2026 — exit status 0.
812-sixth-gate-list.log · SHA-256 9bce9cb50ead275757a80f798025b9aa8d4ccac9a95445629a2efb8537c57a93 — python3 /private/tmp/m3-build.U6WP3RU0/compare.py list logs/809-sixth-gate-suite.log — 21:16  1 user, load averages: 2.24 2.32 2.33 — Sun Nov 29 02:16:05 UTC 2026 to Sun Nov 29 02:16:05 UTC 2026 — exit status 0.
813-sixth-gate-comparison.log · SHA-256 f5205e845914f255f2c8e4209098c89b23183929ccd683898a510c4ee3841064 — python3 /private/tmp/m3-build.U6WP3RU0/compare.py compare logs/809-sixth-gate-suite.log — 21:16  1 user, load averages: 2.24 2.32 2.33 — Sun Nov 29 02:16:05 UTC 2026 to Sun Nov 29 02:16:05 UTC 2026 — exit status 0.
814-sixth-pr-files.log · SHA-256 a649f534a3aee026811d46d3a90083873b6e30ec021b7c611a0aacca0ee89bf3 — python3 /private/tmp/m3-build.U6WP3RU0/m6-records.py pr — 21:16  1 user, load averages: 2.24 2.32 2.33 — Sun Nov 29 02:16:05 UTC 2026 to Sun Nov 29 02:16:06 UTC 2026 — exit status 0.
815-sixth-prbody-attribution.log · SHA-256 ed0d52523dcdb884bd43b36032b2ef8bb8bdd244cb218c673f4b06c237140029 — check_prbody — 21:16  1 user, load averages: 2.24 2.32 2.33 — Sun Nov 29 02:16:06 UTC 2026 to Sun Nov 29 02:16:06 UTC 2026 — exit status 0.
816-sixth-branch-attribution.log · SHA-256 e1785ac119f919926fff6c9a3b1a2532026298fae980ccaf28ddc4c5e912927d — check_branch — 21:16  1 user, load averages: 2.24 2.32 2.33 — Sun Nov 29 02:16:06 UTC 2026 to Sun Nov 29 02:16:07 UTC 2026 — exit status 0.

The report write and its independent digest check follow the inventory. The final delivery receipt and the delivery message supply this report’s SHA-256.

7. Single next Founder decision

At 47c1ffb6b71292dc86284781964af190bfc795fc check the session record and repeat the execution-principal break before pushing the new head to draft PR 258 and rerunning B21 on both certification hosts.
