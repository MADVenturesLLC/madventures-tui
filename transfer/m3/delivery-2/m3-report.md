Phase 3B M3 · Fifth-resume builder report under DEC-20261127-01

Final head 42852df9bb10b0fe59e42c46c7432f8f7356d4cb on build/3b-m3-r1. Working directory /Users/michaeldaley/builds/m3-r1. The rest of m3-delivery-1-report.md stands, with the fifth-resume correction to its account of log 209.

1. Resume checks

Signed fifth resume, SHA-256 b00d12c38d17bbed2d8c26c171637235f0014130344f00fc12b255b25d2a796e. First delivery report SHA-256 bf702bb1f6386ca9cbe43f783742a969550634b51c7ce29d1eeca18023013efb.

The harness showed workspace-write, restricted network, and no loaded MCP server. A distinct approval setting was not shown. The Founder supplied on-request and approved each Bun command. The governed version output follows.

WARNING: proceeding, even though we could not create PATH aliases: Operation not permitted (os error 1)
codex-cli 0.167.0

The exact prompt file set and six hashes verified, the delivered head and branch matched, status was empty and no stash existed. All seven prior PR-area files matched their expected hashes. Logs 001–631 were present once each except 605 and 606. The six evidence sources and their list verified. The following are the recorded checks.

ed699228da7e9924d7d175c89b0ca3d3accd1f1385b36e6cc41de9b0d8fbb1ca  builder-prompt-m3-codex-macbook.md
e7d8676a52790218b18997d9808f9c93731a2b2d2851762e73f58c3e7cc47d92  resume-m3-1-principal-break.md
5774d3f07e3c3475d539f027cdaef9ce76154403cd76b5a47d40f3ae33b6c6eb  resume-m3-2-declined-break.md
bddce6b1e9ea86017dbcace9cec2d76388468204cf60e78fd2b682332b3d29da  resume-m3-3-own-work.md
ba7d3036565ad4beaab34b551c6ce453a3913374d057fb8c209a0ca6ca8ecda3  resume-m3-4-golden-grids-r2.md
b00d12c38d17bbed2d8c26c171637235f0014130344f00fc12b255b25d2a796e  resume-m3-5-stand-in-sigterm.md

bf702bb1f6386ca9cbe43f783742a969550634b51c7ce29d1eeca18023013efb  pr/m3-delivery-1-report.md
3a6407778d508fea8e62d165a5b84f42ab25c21222a157ee96625162da214302  pr/m3-halt-1-report.md
72d3047839cf01c3339fab1eace2d04498db0143f33208ebbaffd723f87af7ee  pr/m3-halt-2-report.md
2b3b927859e936617abd01c8f302b43344de058e80a36f386e58c9cbf4805d16  pr/m3-halt-3-report.md
8c799d8bfb6f308b15b2cfc7be62b4ce2da0b03565d02365fba843705ce113df  pr/m3-halt-4-report.md
f2957a3cd086dbb21ae3e7931a76cfcac73eb6b7b9a3480337deb2b53cea7701  pr/pr-body.md
4f755fa41df3e98229b7a8c14e1b8039d92387ee7492a4d57b060f5152784596  pr/pr-title.txt

a87d02da0d8879fd25b4330f525e350a54a9f327c7556f3ea121ab378094d1a6  logs/631-final-delivery-receipt.log
Original logs 001 through 631 except 605 and 606, once each. This resume starts at 632.

7ac98c8586885f90346b8f6f57b0dae3bd7150e21a64c9bf8d2b419fd533aa8d  evidence/SHA256.txt
ended-streams.jsonl: OK
malformed-frames.jsonl: OK
ordered-frames.jsonl: OK
retention.jsonl: OK
transport.jsonl: OK
usable-input.jsonl: OK

632-resume-prompt-hashes.log · SHA-256 adf5e4814d4ef30ad4bef53e9e35d5a1387c25eb2c576b2a1fc77fd5849e5575 — (cd prompt && shasum -a 256 -c SHA256.txt) — 22:14  1 user, load averages: 2.14 2.57 2.42 — Sat Nov 28 03:14:19 UTC 2026 to Sat Nov 28 03:14:19 UTC 2026 — exit status 0.
633-resume-prompt-list.log · SHA-256 2d2703fbf213d571a55bdb057753d7c3ed2f1b3f88372bcf57a0b370503fa94e — ls -A prompt — 22:14  1 user, load averages: 2.91 2.72 2.48 — Sat Nov 28 03:14:50 UTC 2026 to Sat Nov 28 03:14:50 UTC 2026 — exit status 0.
634-resume-prompt-set.log · SHA-256 4441ae3482b5f33afb39de6d7ba70cb2a940844625a043f6f08613c30aadcad9 — verify_prompt — 22:14  1 user, load averages: 2.91 2.72 2.48 — Sat Nov 28 03:14:50 UTC 2026 to Sat Nov 28 03:14:51 UTC 2026 — exit status 0.
635-resume-version.log · SHA-256 6d410d62ecd556dda9b20d50aa89033e35af2d02a2da9117d32d58037533158e — version_check — 22:14  1 user, load averages: 2.91 2.72 2.48 — Sat Nov 28 03:14:51 UTC 2026 to Sat Nov 28 03:14:51 UTC 2026 — exit status 0.
636-resume-head.log · SHA-256 f404c6cdd7a1ae8f0797a29c73c2eef3ee36edeb4dd0b4237966ec5d946961ab — head_check — 22:14  1 user, load averages: 2.91 2.72 2.48 — Sat Nov 28 03:14:51 UTC 2026 to Sat Nov 28 03:14:51 UTC 2026 — exit status 0.
637-resume-branch.log · SHA-256 da292d702b498573eb9057831e5828331e03aa0f5ac3823c468a69734ac997c3 — branch_check — 22:14  1 user, load averages: 2.91 2.72 2.48 — Sat Nov 28 03:14:51 UTC 2026 to Sat Nov 28 03:14:51 UTC 2026 — exit status 0.
638-resume-tree.log · SHA-256 9d37d01c662257da26e41f6352bf225f42af97c7e660d2043633ac3903863a04 — clean_check — 22:14  1 user, load averages: 2.91 2.72 2.48 — Sat Nov 28 03:14:51 UTC 2026 to Sat Nov 28 03:14:51 UTC 2026 — exit status 0.
639-resume-stash.log · SHA-256 1af6f08351d83079520dd299bbcfaafb165b2c8a709e71c5f25b5d4b906c6fb7 — stash_check — 22:14  1 user, load averages: 2.91 2.72 2.48 — Sat Nov 28 03:14:51 UTC 2026 to Sat Nov 28 03:14:51 UTC 2026 — exit status 0.
640-resume-pr.log · SHA-256 f33615b685fc4421102c5722d420db0a0a82bba5ce3321a89dfa67321a547c00 — python3 - — 22:14  1 user, load averages: 2.91 2.72 2.48 — Sat Nov 28 03:14:51 UTC 2026 to Sat Nov 28 03:14:51 UTC 2026 — exit status 0.
641-resume-log-set.log · SHA-256 b394abe913185211e9cea6943d6a9af3d4de9e475125a44887cc98288ef75eff — python3 - — 22:14  1 user, load averages: 2.91 2.72 2.48 — Sat Nov 28 03:14:51 UTC 2026 to Sat Nov 28 03:14:51 UTC 2026 — exit status 0.
642-resume-evidence.log · SHA-256 6e1af9991f1e385b3ec36b6921e1c30dab7d5b54d81490bfd428a3a7d5766760 — verify_evidence — 22:14  1 user, load averages: 2.91 2.72 2.48 — Sat Nov 28 03:14:52 UTC 2026 to Sat Nov 28 03:14:52 UTC 2026 — exit status 0.

2. Founder check, break and restored-code observation

The Founder resumed the same governed record, 01a21e44-af81-7971-81ca-19c10b94e4ff. The prior B22 session check returned CHECK_OK and B4_OK. In a disposable clone at 67dce10bb771092743664dbdafa873e38748b5d4 with Bun 1.4.2, the Founder made the declined execution-principal bridge break. The target in test/phase3b/dispatch.test.ts failed at line 84: the host received two frames where the assertion allowed zero. The three other tests passed. After restoration, at a first one-minute load of 1.79, the same target failed at line 94 in originalBuildInput with FixturePreflightFailed:identity_mismatch. The prior B21 results stand as measured at that commit.

Founder-supplied records on the transfer branch: transfer/m3/founder-break/break-record.txt, SHA-256 2decfd5b972392b0e03b3f3039ec4c5aa4168a4ce0f63f4fb10d62221b7a7364; transfer/m3/founder-break/07-restored-test.log, SHA-256 27de213c436e0c6b6a51deb2715707fd3daf64f40fecd4634a035e2e66e59cf1. The signed fifth resume supplies these observations and digests.

Log 209. The restored run establishes an intermittent stand-in identity-probe failure on committed code. runBoundedProbe can send SIGTERM after reading the identity line while exit is still pending. It requires status zero with no terminating signal. The committed identity-mode stand-in had installed no SIGTERM handler. The Phase 3A fixture installs its handler before mode selection. The earlier attribution of this observation only to the early-ack break is superseded. The acknowledgement assertion caught its intended break in 209.

DEC-20261023-01 B4 and fifth resume item 2 authorize moving the existing SIGTERM registration above the stand-in mode selection. Child, auth and identity modes then share the zero-exit handler. The test assertions, production files and evidence remain byte-identical to the first delivery.

3. Filtered runs and correction

Log 645 exhausted the twenty-minute load wait before Bun started. The Founder directed the builder to repeat the wait. Number 646, reserved for the first batch, had no log. Log 656 is the repeated wait. 645-before-batch-wait.log · SHA-256 2bc92b1609b6f6cd2633c950cf5aa1ea65b20aaf881b78bc91c64307c85dde8d.

Before correction, 0 of 20 filtered runs failed and 20 passed. At e4dc4042a8b6f58c167ba5311eef6c41bb1225c9, all 20 filtered runs passed. A zero-failure sample alone cannot exclude the original timing race.

Twenty-run command: bun test test/phase3b/dispatch.test.ts -t "execution clients and the original build have no host bridge". Each batch ran sequentially in the foreground after its own wait.

656-before-quiet-wait.log · SHA-256 51e6849b73c87e9d199132cb019bc23c70d48ab1a916cb606f44d25d523c3957 — zsh /private/tmp/m3-build.U6WP3RU0/quiet.zsh — 6:49  up 6 days, 22:17, 1 user, load averages: 2.19 1.81 1.83 — Sat Nov 28 11:49:29 UTC 2026 to Sat Nov 28 11:49:59 UTC 2026 — exit status 0.

657-before-batch.log · SHA-256 206dcbe347f9a4323a737bc2e7735460d17f961712419cd3945387caa83a644a — 20 sequential bun test test/phase3b/dispatch.test.ts -t "execution clients and the original build have no host bridge" — 6:49  up 6 days, 22:17, 1 user, load averages: 1.51 1.69 1.78 — Sat Nov 28 11:49:59 UTC 2026 to Sat Nov 28 11:50:24 UTC 2026 — exit status 0.
(lines omitted)
Run 1 start
(lines omitted)
 1 pass
 3 filtered out
 0 fail
 14 expect() calls
(lines omitted)
Run 1 exit 0
(lines omitted)
Run 2 start
(lines omitted)
 1 pass
 3 filtered out
 0 fail
 14 expect() calls
(lines omitted)
Run 2 exit 0
(lines omitted)
Run 3 start
(lines omitted)
 1 pass
 3 filtered out
 0 fail
 14 expect() calls
(lines omitted)
Run 3 exit 0
(lines omitted)
Run 4 start
(lines omitted)
 1 pass
 3 filtered out
 0 fail
 14 expect() calls
(lines omitted)
Run 4 exit 0
(lines omitted)
Run 5 start
(lines omitted)
 1 pass
 3 filtered out
 0 fail
 14 expect() calls
(lines omitted)
Run 5 exit 0
(lines omitted)
Run 6 start
(lines omitted)
 1 pass
 3 filtered out
 0 fail
 14 expect() calls
(lines omitted)
Run 6 exit 0
(lines omitted)
Run 7 start
(lines omitted)
 1 pass
 3 filtered out
 0 fail
 14 expect() calls
(lines omitted)
Run 7 exit 0
(lines omitted)
Run 8 start
(lines omitted)
 1 pass
 3 filtered out
 0 fail
 14 expect() calls
(lines omitted)
Run 8 exit 0
(lines omitted)
Run 9 start
(lines omitted)
 1 pass
 3 filtered out
 0 fail
 14 expect() calls
(lines omitted)
Run 9 exit 0
(lines omitted)
Run 10 start
(lines omitted)
 1 pass
 3 filtered out
 0 fail
 14 expect() calls
(lines omitted)
Run 10 exit 0
(lines omitted)
Run 11 start
(lines omitted)
 1 pass
 3 filtered out
 0 fail
 14 expect() calls
(lines omitted)
Run 11 exit 0
(lines omitted)
Run 12 start
(lines omitted)
 1 pass
 3 filtered out
 0 fail
 14 expect() calls
(lines omitted)
Run 12 exit 0
(lines omitted)
Run 13 start
(lines omitted)
 1 pass
 3 filtered out
 0 fail
 14 expect() calls
(lines omitted)
Run 13 exit 0
(lines omitted)
Run 14 start
(lines omitted)
 1 pass
 3 filtered out
 0 fail
 14 expect() calls
(lines omitted)
Run 14 exit 0
(lines omitted)
Run 15 start
(lines omitted)
 1 pass
 3 filtered out
 0 fail
 14 expect() calls
(lines omitted)
Run 15 exit 0
(lines omitted)
Run 16 start
(lines omitted)
 1 pass
 3 filtered out
 0 fail
 14 expect() calls
(lines omitted)
Run 16 exit 0
(lines omitted)
Run 17 start
(lines omitted)
 1 pass
 3 filtered out
 0 fail
 14 expect() calls
(lines omitted)
Run 17 exit 0
(lines omitted)
Run 18 start
(lines omitted)
 1 pass
 3 filtered out
 0 fail
 14 expect() calls
(lines omitted)
Run 18 exit 0
(lines omitted)
Run 19 start
(lines omitted)
 1 pass
 3 filtered out
 0 fail
 14 expect() calls
(lines omitted)
Run 19 exit 0
(lines omitted)
Run 20 start
(lines omitted)
 1 pass
 3 filtered out
 0 fail
 14 expect() calls
(lines omitted)
Run 20 exit 0
(lines omitted)
The original timing lines are in 657-before-batch.log · SHA-256 206dcbe347f9a4323a737bc2e7735460d17f961712419cd3945387caa83a644a.

661-stand-in-diff.log · SHA-256 3169100223e9873adedbc7b85e951b2a964bc938ada745a051dc595e83c7b24e — git -C tui diff -- test/phase3b/unbridged-stand-in.ts — 6:50  1 user, load averages: 2.08 1.80 1.82 — Sat Nov 28 11:50:38 UTC 2026 to Sat Nov 28 11:50:38 UTC 2026 — exit status 0.

diff --git a/test/phase3b/unbridged-stand-in.ts b/test/phase3b/unbridged-stand-in.ts
index 196f043..f3f3acb 100644
--- a/test/phase3b/unbridged-stand-in.ts
+++ b/test/phase3b/unbridged-stand-in.ts
@@ -1,8 +1,8 @@
 // Private Phase 3A fixture child and probes. Never record a process environment.
 import { basename } from "node:path";
 if (import.meta.main) {
+  process.on("SIGTERM", () => process.exit(0));
   if (process.argv.includes("--fixture-run")) {
-    process.on("SIGTERM", () => process.exit(0));
     process.stdin.setRawMode(true);
     process.stdin.on("data", data => process.stdout.write(data));
     process.stdin.on("end", () => process.exit(0));

Diff quoted with trailing whitespace removed.

668-after-batch-wait.log · SHA-256 4a30a7912defe79ca126e0a4c6c4959505a0d38476f04e5ce8a021550302302d — zsh /private/tmp/m3-build.U6WP3RU0/quiet.zsh — 7:59  up 6 days, 23:27, 1 user, load averages: 2.00 1.88 1.79 — Sat Nov 28 12:59:51 UTC 2026 to Sat Nov 28 13:00:21 UTC 2026 — exit status 0.

669-after-batch.log · SHA-256 b6ee36a562947b0e96b8afa800026a72730ed850979b852ff1d0c23c32d1ce79 — 20 sequential bun test test/phase3b/dispatch.test.ts -t "execution clients and the original build have no host bridge" — 8:00  up 6 days, 23:27, 1 user, load averages: 1.90 1.86 1.79 — Sat Nov 28 13:00:21 UTC 2026 to Sat Nov 28 13:00:47 UTC 2026 — exit status 0.
(lines omitted)
Run 1 start
(lines omitted)
 1 pass
 3 filtered out
 0 fail
 14 expect() calls
(lines omitted)
Run 1 exit 0
(lines omitted)
Run 2 start
(lines omitted)
 1 pass
 3 filtered out
 0 fail
 14 expect() calls
(lines omitted)
Run 2 exit 0
(lines omitted)
Run 3 start
(lines omitted)
 1 pass
 3 filtered out
 0 fail
 14 expect() calls
(lines omitted)
Run 3 exit 0
(lines omitted)
Run 4 start
(lines omitted)
 1 pass
 3 filtered out
 0 fail
 14 expect() calls
(lines omitted)
Run 4 exit 0
(lines omitted)
Run 5 start
(lines omitted)
 1 pass
 3 filtered out
 0 fail
 14 expect() calls
(lines omitted)
Run 5 exit 0
(lines omitted)
Run 6 start
(lines omitted)
 1 pass
 3 filtered out
 0 fail
 14 expect() calls
(lines omitted)
Run 6 exit 0
(lines omitted)
Run 7 start
(lines omitted)
 1 pass
 3 filtered out
 0 fail
 14 expect() calls
(lines omitted)
Run 7 exit 0
(lines omitted)
Run 8 start
(lines omitted)
 1 pass
 3 filtered out
 0 fail
 14 expect() calls
(lines omitted)
Run 8 exit 0
(lines omitted)
Run 9 start
(lines omitted)
 1 pass
 3 filtered out
 0 fail
 14 expect() calls
(lines omitted)
Run 9 exit 0
(lines omitted)
Run 10 start
(lines omitted)
 1 pass
 3 filtered out
 0 fail
 14 expect() calls
(lines omitted)
Run 10 exit 0
(lines omitted)
Run 11 start
(lines omitted)
 1 pass
 3 filtered out
 0 fail
 14 expect() calls
(lines omitted)
Run 11 exit 0
(lines omitted)
Run 12 start
(lines omitted)
 1 pass
 3 filtered out
 0 fail
 14 expect() calls
(lines omitted)
Run 12 exit 0
(lines omitted)
Run 13 start
(lines omitted)
 1 pass
 3 filtered out
 0 fail
 14 expect() calls
(lines omitted)
Run 13 exit 0
(lines omitted)
Run 14 start
(lines omitted)
 1 pass
 3 filtered out
 0 fail
 14 expect() calls
(lines omitted)
Run 14 exit 0
(lines omitted)
Run 15 start
(lines omitted)
 1 pass
 3 filtered out
 0 fail
 14 expect() calls
(lines omitted)
Run 15 exit 0
(lines omitted)
Run 16 start
(lines omitted)
 1 pass
 3 filtered out
 0 fail
 14 expect() calls
(lines omitted)
Run 16 exit 0
(lines omitted)
Run 17 start
(lines omitted)
 1 pass
 3 filtered out
 0 fail
 14 expect() calls
(lines omitted)
Run 17 exit 0
(lines omitted)
Run 18 start
(lines omitted)
 1 pass
 3 filtered out
 0 fail
 14 expect() calls
(lines omitted)
Run 18 exit 0
(lines omitted)
Run 19 start
(lines omitted)
 1 pass
 3 filtered out
 0 fail
 14 expect() calls
(lines omitted)
Run 19 exit 0
(lines omitted)
Run 20 start
(lines omitted)
 1 pass
 3 filtered out
 0 fail
 14 expect() calls
(lines omitted)
Run 20 exit 0
(lines omitted)
The original timing lines are in 669-after-batch.log · SHA-256 b6ee36a562947b0e96b8afa800026a72730ed850979b852ff1d0c23c32d1ce79.

4. Commits and corrected full run

e4dc4042a8b6f58c167ba5311eef6c41bb1225c9 · parent 67dce10bb771092743664dbdafa873e38748b5d4
fix(test): let unbridged identity probes exit cleanly on SIGTERM
42852df9bb10b0fe59e42c46c7432f8f7356d4cb · parent e4dc4042a8b6f58c167ba5311eef6c41bb1225c9
docs(verification): record the M3 stand-in correction

Both commit messages passed line-width and final trailer validation. The first changes only test/phase3b/unbridged-stand-in.ts. The second appends only to docs/verification/phase-3b-m3-build-log.md.

678-repeat5-full-test.log · SHA-256 f817a18c38d4e16b8caffe7da4db8000f149ed4fcca77529ac6632ab72b4baeb — bun test — 8:04  up 6 days, 23:32, 1 user, load averages: 1.75 2.29 2.05 — Sat Nov 28 13:04:54 UTC 2026 to Sat Nov 28 13:09:33 UTC 2026 — exit status 0.

(lines omitted)
 2159 pass
 0 fail
 28751 expect() calls
(lines omitted)

The full timing line is in 678-repeat5-full-test.log · SHA-256 f817a18c38d4e16b8caffe7da4db8000f149ed4fcca77529ac6632ab72b4baeb.

683-repeat5-comparison.log · SHA-256 485b254525ea0716754b44bdf6224fee9dcfd4a0bbf78b1d44fbec69e2694417 — python3 /private/tmp/m3-build.U6WP3RU0/compare.py compare logs/678-repeat5-full-test.log — 8:09  1 user, load averages: 3.18 2.40 2.15 — Sat Nov 28 13:09:41 UTC 2026 to Sat Nov 28 13:09:41 UTC 2026 — exit status 0.

(lines omitted)
Baseline tests 2139 files 168
Baseline occurrences missing or changed 0
Head tests 2159 files 178
Tests: 2139 + 20 = 2159
Files: 168 + 10 = 178
Every baseline file and full test name passed; zero skips and zero todos.
(lines omitted)

The full run completed the frozen install with the base lock digest, silent tsc, bare suite, base-name comparison, permitted-path and importer inventories, and clean status. All 2,159 tests in 178 files passed. Counts are 2,139 baseline plus 20 from M3, and 168 baseline files plus ten from M3.

5. B21 gates at the final head

699-gate5-runtime.log · SHA-256 451f85470234a1a53b8e394aea638188ac3e76e80ee39b5b4ff21538e83eea07 — Pinned Bun runtime check — 8:10  up 6 days, 23:37, 1 user, load averages: 2.75 2.37 2.14 — Sat Nov 28 13:10:17 UTC 2026 to Sat Nov 28 13:10:17 UTC 2026 — exit status 0.

700-gate5-install.log · SHA-256 7892ae44bb93a541dc02523b78d2a4b8c1703ba1bfb3744857c73a7fea78d3a3 — bun install --frozen-lockfile — 8:10  up 6 days, 23:37, 1 user, load averages: 2.75 2.37 2.14 — Sat Nov 28 13:10:19 UTC 2026 to Sat Nov 28 13:10:19 UTC 2026 — exit status 0.

701-gate5-install-state.log · SHA-256 18db07b8e3650eedc9d9754a2ab306371602e3298b79611fb1c47b20b2eb4f10 — post_install — 8:10  1 user, load averages: 2.75 2.37 2.14 — Sat Nov 28 13:10:19 UTC 2026 to Sat Nov 28 13:10:20 UTC 2026 — exit status 0.

702-gate5-tsc.log · SHA-256 25b5e73e049e836c39c86ae6942affbe16ed96b7c5bb3e5ced4927c89d6b34da — bunx tsc --noEmit — 8:10  up 6 days, 23:37, 1 user, load averages: 2.75 2.37 2.14 — Sat Nov 28 13:10:21 UTC 2026 to Sat Nov 28 13:10:24 UTC 2026 — exit status 0.

703-gate5-suite-runtime.log · SHA-256 ab3456e73c942cd08652295a506a95742c41264bd1378ca5726619702a1b524f — Pinned Bun runtime check — 8:10  up 6 days, 23:38, 1 user, load averages: 2.85 2.40 2.15 — Sat Nov 28 13:10:26 UTC 2026 to Sat Nov 28 13:10:26 UTC 2026 — exit status 0.

704-gate5-wait.log · SHA-256 3ddddea176130560ed397e913c42445c4bf08bd7ff81ecb13b0a2c710643af12 — zsh /private/tmp/m3-build.U6WP3RU0/quiet.zsh — 8:10  up 6 days, 23:38, 1 user, load averages: 2.86 2.41 2.16 — Sat Nov 28 13:10:29 UTC 2026 to Sat Nov 28 13:12:59 UTC 2026 — exit status 0.

705-gate5-suite.log · SHA-256 d0aa2c4b10aeccbee38a17ab7ce12c2bc49d734de91c3f5c9e4d860301b7d34d — bun test — 8:12  up 6 days, 23:40, 1 user, load averages: 1.99 2.23 2.13 — Sat Nov 28 13:12:59 UTC 2026 to Sat Nov 28 13:17:38 UTC 2026 — exit status 0.

Checked 87 installs across 131 packages (no changes). Timing line in 700-gate5-install.log · SHA-256 7892ae44bb93a541dc02523b78d2a4b8c1703ba1bfb3744857c73a7fea78d3a3.

(lines omitted)
 2159 pass
 0 fail
 28751 expect() calls
(lines omitted)

The timing line is in 705-gate5-suite.log · SHA-256 d0aa2c4b10aeccbee38a17ab7ce12c2bc49d734de91c3f5c9e4d860301b7d34d.

709-gate5-comparison.log · SHA-256 02a0f043c7af303fef56e18f73ffeffb45732890d9efa5e053fb94f37261683b — python3 /private/tmp/m3-build.U6WP3RU0/compare.py compare logs/705-gate5-suite.log — 8:17  1 user, load averages: 1.48 1.95 2.04 — Sat Nov 28 13:17:51 UTC 2026 to Sat Nov 28 13:17:51 UTC 2026 — exit status 0.

(lines omitted)
Baseline tests 2139 files 168
Baseline occurrences missing or changed 0
Head tests 2159 files 178
Tests: 2139 + 20 = 2159
Files: 168 + 10 = 178
Every baseline file and full test name passed; zero skips and zero todos.
(lines omitted)

Both pinned runtime checks passed. The frozen install preserved a4456b4e2133404912b477ccf0196e4cfa41aed132f117d5ef85d4a25ce99830. TypeScript exited zero without diagnostics. No test was skipped or marked todo.

6. Delivery and numbered receipts

PR title SHA-256 4f755fa41df3e98229b7a8c14e1b8039d92387ee7492a4d57b060f5152784596. PR body SHA-256 732ae5d9a262fcba19c66b34ef0f2bf2bf179512c6179b0dd85dbdc4faadddac.

711-fifth-prbody-attribution.log · SHA-256 ef15c92f9fdd54f44d9cfa32771c7a091eaec731dc5de603565cb779e71c2b7c — check_prbody — 8:17  1 user, load averages: 1.48 1.95 2.04 — Sat Nov 28 13:17:51 UTC 2026 to Sat Nov 28 13:17:52 UTC 2026 — exit status 0.

712-fifth-branch-attribution.log · SHA-256 52e9d6ea4a6b04653508d86a4dd936f9f492e1f50acf2d59e2a8da8275ef1398 — check_branch — 8:17  1 user, load averages: 1.48 1.95 2.04 — Sat Nov 28 13:17:52 UTC 2026 to Sat Nov 28 13:17:53 UTC 2026 — exit status 0.

Both attribution checks passed. The branch check examined all thirteen file-changing commits since the binding base.

Build log SHA-256 0c8c4b0c858903fc308d74b468cb349c1272380d96deaf6faebb35db1ab19be0. Evidence packet SHA-256 6bdc7fa2a766a2f6788cccbc092cfdfcd8fda359c7a114fc4af4c5799020e91b. Source manifest SHA-256 7ac98c8586885f90346b8f6f57b0dae3bd7150e21a64c9bf8d2b419fd533aa8d.

632-resume-prompt-hashes.log · SHA-256 adf5e4814d4ef30ad4bef53e9e35d5a1387c25eb2c576b2a1fc77fd5849e5575 — (cd prompt && shasum -a 256 -c SHA256.txt) — 22:14  1 user, load averages: 2.14 2.57 2.42 — Sat Nov 28 03:14:19 UTC 2026 to Sat Nov 28 03:14:19 UTC 2026 — exit status 0.
633-resume-prompt-list.log · SHA-256 2d2703fbf213d571a55bdb057753d7c3ed2f1b3f88372bcf57a0b370503fa94e — ls -A prompt — 22:14  1 user, load averages: 2.91 2.72 2.48 — Sat Nov 28 03:14:50 UTC 2026 to Sat Nov 28 03:14:50 UTC 2026 — exit status 0.
634-resume-prompt-set.log · SHA-256 4441ae3482b5f33afb39de6d7ba70cb2a940844625a043f6f08613c30aadcad9 — verify_prompt — 22:14  1 user, load averages: 2.91 2.72 2.48 — Sat Nov 28 03:14:50 UTC 2026 to Sat Nov 28 03:14:51 UTC 2026 — exit status 0.
635-resume-version.log · SHA-256 6d410d62ecd556dda9b20d50aa89033e35af2d02a2da9117d32d58037533158e — version_check — 22:14  1 user, load averages: 2.91 2.72 2.48 — Sat Nov 28 03:14:51 UTC 2026 to Sat Nov 28 03:14:51 UTC 2026 — exit status 0.
636-resume-head.log · SHA-256 f404c6cdd7a1ae8f0797a29c73c2eef3ee36edeb4dd0b4237966ec5d946961ab — head_check — 22:14  1 user, load averages: 2.91 2.72 2.48 — Sat Nov 28 03:14:51 UTC 2026 to Sat Nov 28 03:14:51 UTC 2026 — exit status 0.
637-resume-branch.log · SHA-256 da292d702b498573eb9057831e5828331e03aa0f5ac3823c468a69734ac997c3 — branch_check — 22:14  1 user, load averages: 2.91 2.72 2.48 — Sat Nov 28 03:14:51 UTC 2026 to Sat Nov 28 03:14:51 UTC 2026 — exit status 0.
638-resume-tree.log · SHA-256 9d37d01c662257da26e41f6352bf225f42af97c7e660d2043633ac3903863a04 — clean_check — 22:14  1 user, load averages: 2.91 2.72 2.48 — Sat Nov 28 03:14:51 UTC 2026 to Sat Nov 28 03:14:51 UTC 2026 — exit status 0.
639-resume-stash.log · SHA-256 1af6f08351d83079520dd299bbcfaafb165b2c8a709e71c5f25b5d4b906c6fb7 — stash_check — 22:14  1 user, load averages: 2.91 2.72 2.48 — Sat Nov 28 03:14:51 UTC 2026 to Sat Nov 28 03:14:51 UTC 2026 — exit status 0.
640-resume-pr.log · SHA-256 f33615b685fc4421102c5722d420db0a0a82bba5ce3321a89dfa67321a547c00 — python3 - — 22:14  1 user, load averages: 2.91 2.72 2.48 — Sat Nov 28 03:14:51 UTC 2026 to Sat Nov 28 03:14:51 UTC 2026 — exit status 0.
641-resume-log-set.log · SHA-256 b394abe913185211e9cea6943d6a9af3d4de9e475125a44887cc98288ef75eff — python3 - — 22:14  1 user, load averages: 2.91 2.72 2.48 — Sat Nov 28 03:14:51 UTC 2026 to Sat Nov 28 03:14:51 UTC 2026 — exit status 0.
642-resume-evidence.log · SHA-256 6e1af9991f1e385b3ec36b6921e1c30dab7d5b54d81490bfd428a3a7d5766760 — verify_evidence — 22:14  1 user, load averages: 2.91 2.72 2.48 — Sat Nov 28 03:14:52 UTC 2026 to Sat Nov 28 03:14:52 UTC 2026 — exit status 0.
643-before-runtime.log · SHA-256 9120606ebdde08de0468749d73e1752e500f3411304d56de37f66be36bba5fc5 — Pinned Bun runtime check — 22:16  up 6 days, 13:43, 1 user, load averages: 4.25 3.16 2.67 — Sat Nov 28 03:16:17 UTC 2026 to Sat Nov 28 03:16:18 UTC 2026 — exit status 0.
644-correction-sources.log · SHA-256 1dac9bfd79872ac4b569f3e291bd0163f4d0bbafba1e7f8bf8e2959b8fd21dd2 — read_correction — 22:16  1 user, load averages: 4.39 3.21 2.69 — Sat Nov 28 03:16:26 UTC 2026 to Sat Nov 28 03:16:26 UTC 2026 — exit status 0.
645-before-batch-wait.log · SHA-256 2bc92b1609b6f6cd2633c950cf5aa1ea65b20aaf881b78bc91c64307c85dde8d — zsh /private/tmp/m3-build.U6WP3RU0/quiet.zsh — 22:16  up 6 days, 13:44, 1 user, load averages: 3.50 3.10 2.67 — Sat Nov 28 03:16:48 UTC 2026 to Sat Nov 28 03:36:49 UTC 2026 — exit status 2.
647-review-round-delivery.log · SHA-256 ed8d50f6ea9254cc45ef7d016592b0a2496db8f20b770749667ca4ddbffc1f12 — doc_shape — 22:16  1 user, load averages: 3.18 3.05 2.65 — Sat Nov 28 03:16:58 UTC 2026 to Sat Nov 28 03:16:58 UTC 2026 — exit status 0.
648-round-logging-helper.log · SHA-256 a8e972d4f9699f758a5238df3b03e618f30cbe2584ce875c318b25940725ad71 — new_file /private/tmp/m3-build.U6WP3RU0/round5-logging.zsh — 22:17  1 user, load averages: 2.85 2.98 2.64 — Sat Nov 28 03:17:25 UTC 2026 to Sat Nov 28 03:17:25 UTC 2026 — exit status 0.
649-prepare-batch-reader.log · SHA-256 78f68bae1c35b2422f7b4a155194be182db9d73e2b15934195783a16483aecd6 — new_file /private/tmp/m3-build.U6WP3RU0/round5-batch.py — 22:17  1 user, load averages: 2.85 2.98 2.64 — Sat Nov 28 03:17:25 UTC 2026 to Sat Nov 28 03:17:25 UTC 2026 — exit status 0.
650-prepare-round-record.log · SHA-256 9f50d48a0d38cab098100827f404757429e30800de53bb2eed7cd0101695fb18 — new_file /private/tmp/m3-build.U6WP3RU0/round5-record.py — 22:18  1 user, load averages: 3.68 3.08 2.70 — Sat Nov 28 03:18:51 UTC 2026 to Sat Nov 28 03:18:51 UTC 2026 — exit status 0.
651-prepare-correction-message.log · SHA-256 f9e2c3b8ea797b7fa2b1a1431152324774d25905cba9c5f888300cbab4980dad — new_file /private/tmp/m3-build.U6WP3RU0/message-fifth-fix — 22:19  1 user, load averages: 4.43 3.27 2.77 — Sat Nov 28 03:19:04 UTC 2026 to Sat Nov 28 03:19:04 UTC 2026 — exit status 0.
652-prepare-addendum-message.log · SHA-256 28a582ce4f6694daecca30de27a6db7707d2b8ddfe1980d3bc2ebba9a7e7b56c — new_file /private/tmp/m3-build.U6WP3RU0/message-fifth-log — 22:19  1 user, load averages: 4.43 3.27 2.77 — Sat Nov 28 03:19:04 UTC 2026 to Sat Nov 28 03:19:04 UTC 2026 — exit status 0.
653-before-batch-progress.log · SHA-256 061979502a659c7c8f2bcab5e954a28edf678031b7ee1e1049a265e5134ab207 — show_wait — 22:21  1 user, load averages: 3.16 3.29 2.85 — Sat Nov 28 03:21:09 UTC 2026 to Sat Nov 28 03:21:09 UTC 2026 — exit status 0.
654-prepare-full-git-checks.log · SHA-256 d5346597b541b0c4116f096f0da32225007e89ea46296bc9a4dd93d43c4ebd75 — new_file /private/tmp/m3-build.U6WP3RU0/round5-git.zsh — 22:21  1 user, load averages: 3.46 3.35 2.88 — Sat Nov 28 03:21:26 UTC 2026 to Sat Nov 28 03:21:26 UTC 2026 — exit status 0.
655-before-load-observations.log · SHA-256 2a53593a419141c937f7ad4388ec6436593bd4785a8e5fc62d63feb6dda271b3 — awk '/load averages:/{samples++; last=$0; if (samples==1) first=$0} END{print "First",first; print "Most recent",last; print "Uptime lines including receipt header",samples}' logs/645-before-batch-wait.log — 22:27  1 user, load averages: 3.65 4.85 3.83 — Sat Nov 28 03:27:32 UTC 2026 to Sat Nov 28 03:27:32 UTC 2026 — exit status 0.
656-before-quiet-wait.log · SHA-256 51e6849b73c87e9d199132cb019bc23c70d48ab1a916cb606f44d25d523c3957 — zsh /private/tmp/m3-build.U6WP3RU0/quiet.zsh — 6:49  up 6 days, 22:17, 1 user, load averages: 2.19 1.81 1.83 — Sat Nov 28 11:49:29 UTC 2026 to Sat Nov 28 11:49:59 UTC 2026 — exit status 0.
657-before-batch.log · SHA-256 206dcbe347f9a4323a737bc2e7735460d17f961712419cd3945387caa83a644a — 20 sequential bun test test/phase3b/dispatch.test.ts -t "execution clients and the original build have no host bridge" — 6:49  up 6 days, 22:17, 1 user, load averages: 1.51 1.69 1.78 — Sat Nov 28 11:49:59 UTC 2026 to Sat Nov 28 11:50:24 UTC 2026 — exit status 0.
658-round-wait-record.log · SHA-256 705c50220f29bb9dd0168e3527efcd8f8eab0905e7b79af2ccc851070f6f9e09 — python3 - — 6:49  1 user, load averages: 1.92 1.77 1.81 — Sat Nov 28 11:49:38 UTC 2026 to Sat Nov 28 11:49:38 UTC 2026 — exit status 0.
659-before-results.log · SHA-256 65f036e0045c3132a50ebc59fd092351f2e4787542d17323e449b984771cf959 — python3 /private/tmp/m3-build.U6WP3RU0/round5-batch.py logs/657-before-batch.log — 6:50  1 user, load averages: 2.08 1.80 1.82 — Sat Nov 28 11:50:38 UTC 2026 to Sat Nov 28 11:50:38 UTC 2026 — exit status 0.
660-move-stand-in-handler.log · SHA-256 c4586b52288bbc3877a8394a44dd1ef73071eb2bb2f2358507f37027fb9a4b19 — python3 - — 6:50  1 user, load averages: 2.08 1.80 1.82 — Sat Nov 28 11:50:38 UTC 2026 to Sat Nov 28 11:50:38 UTC 2026 — exit status 0.
661-stand-in-diff.log · SHA-256 3169100223e9873adedbc7b85e951b2a964bc938ada745a051dc595e83c7b24e — git -C tui diff -- test/phase3b/unbridged-stand-in.ts — 6:50  1 user, load averages: 2.08 1.80 1.82 — Sat Nov 28 11:50:38 UTC 2026 to Sat Nov 28 11:50:38 UTC 2026 — exit status 0.
662-fifth-fix-message.log · SHA-256 f55ec9c7315675ea3fbba242050c0606d43c6367ca4124df32f774e3b886721b — zsh /private/tmp/m3-build.U6WP3RU0/check-message.zsh /private/tmp/m3-build.U6WP3RU0/message-fifth-fix — 6:50  1 user, load averages: 2.08 1.80 1.82 — Sat Nov 28 11:50:38 UTC 2026 to Sat Nov 28 11:50:38 UTC 2026 — exit status 0.
663-fifth-stage-fix.log · SHA-256 fd3e606b2bf0e5cbb1ddcb3f3d0b0903884c0f342d205c393068fa308a39d693 — git -C tui add -- test/phase3b/unbridged-stand-in.ts — 6:50  1 user, load averages: 2.08 1.80 1.82 — Sat Nov 28 11:50:38 UTC 2026 to Sat Nov 28 11:50:38 UTC 2026 — exit status 0.
664-fifth-fix-scope.log · SHA-256 e528e9b357162d6021b95ebb00f16c4b240c735b84870f5f4723367951b2e3be — check_fix — 6:50  1 user, load averages: 2.08 1.80 1.82 — Sat Nov 28 11:50:38 UTC 2026 to Sat Nov 28 11:50:38 UTC 2026 — exit status 0.
665-fifth-fix-commit.log · SHA-256 f2add22951ebfc4ee1f6d02acf3c814bf6faa8da7c9e3ecce1ae08c58aa544db — git -C tui commit -F /private/tmp/m3-build.U6WP3RU0/message-fifth-fix — 6:50  1 user, load averages: 2.08 1.80 1.82 — Sat Nov 28 11:50:38 UTC 2026 to Sat Nov 28 11:50:38 UTC 2026 — exit status 0.
666-fifth-fix-head.log · SHA-256 8dfddb9b0dbd0b0d890905e098449896d281ba03d08479ec0fcf1a41aba1c9cd — check_head — 6:50  1 user, load averages: 2.08 1.80 1.82 — Sat Nov 28 11:50:38 UTC 2026 to Sat Nov 28 11:50:38 UTC 2026 — exit status 0.
667-after-runtime.log · SHA-256 1539a947f2fd2108ff2b592c5ad3c6bc46b62a03bb1e344d89583aacb3e45263 — Pinned Bun runtime check — 7:59  up 6 days, 23:26, 1 user, load averages: 1.47 1.77 1.75 — Sat Nov 28 12:59:22 UTC 2026 to Sat Nov 28 12:59:23 UTC 2026 — exit status 0.
668-after-batch-wait.log · SHA-256 4a30a7912defe79ca126e0a4c6c4959505a0d38476f04e5ce8a021550302302d — zsh /private/tmp/m3-build.U6WP3RU0/quiet.zsh — 7:59  up 6 days, 23:27, 1 user, load averages: 2.00 1.88 1.79 — Sat Nov 28 12:59:51 UTC 2026 to Sat Nov 28 13:00:21 UTC 2026 — exit status 0.
669-after-batch.log · SHA-256 b6ee36a562947b0e96b8afa800026a72730ed850979b852ff1d0c23c32d1ce79 — 20 sequential bun test test/phase3b/dispatch.test.ts -t "execution clients and the original build have no host bridge" — 8:00  up 6 days, 23:27, 1 user, load averages: 1.90 1.86 1.79 — Sat Nov 28 13:00:21 UTC 2026 to Sat Nov 28 13:00:47 UTC 2026 — exit status 0.
670-after-results.log · SHA-256 97224d91f2e2c14281d42ab1451d8bcb73d4909736af82e31f4875d4f666a70a — python3 /private/tmp/m3-build.U6WP3RU0/round5-batch.py logs/669-after-batch.log require-pass — 8:00  1 user, load averages: 2.94 2.13 1.89 — Sat Nov 28 13:00:53 UTC 2026 to Sat Nov 28 13:00:53 UTC 2026 — exit status 0.
671-repeat5-start.log · SHA-256 9915b99fda745e7092364b45c266d3f6b4468d87e3181e7199014784f1ad5466 — full_start — 8:00  1 user, load averages: 2.94 2.13 1.89 — Sat Nov 28 13:00:53 UTC 2026 to Sat Nov 28 13:00:53 UTC 2026 — exit status 0.
672-repeat5-runtime.log · SHA-256 858327939ba74422e46ded3e594c57ec017ea5566d664d43fe0a1773c3dd1dd4 — Pinned Bun runtime check — 8:01  up 6 days, 23:28, 1 user, load averages: 3.93 2.41 1.99 — Sat Nov 28 13:01:13 UTC 2026 to Sat Nov 28 13:01:13 UTC 2026 — exit status 0.
673-repeat5-install.log · SHA-256 c2e621dd7bb47e6d769b140c8795d6b359972581509ce631927ad654511a2fc3 — bun install --frozen-lockfile — 8:01  up 6 days, 23:28, 1 user, load averages: 3.93 2.41 1.99 — Sat Nov 28 13:01:15 UTC 2026 to Sat Nov 28 13:01:15 UTC 2026 — exit status 0.
674-repeat5-install-state.log · SHA-256 c5547a57472d19dc31499ae34d992e22ea7b8457ff9f4225b3f895e824e862ba — post_install — 8:01  1 user, load averages: 3.93 2.41 1.99 — Sat Nov 28 13:01:15 UTC 2026 to Sat Nov 28 13:01:15 UTC 2026 — exit status 0.
675-repeat5-tsc.log · SHA-256 126d4e17ea7102b200b64a41fba7767efb8f1ec93489c2105fdaf9f4b43c753d — bunx tsc --noEmit — 8:01  up 6 days, 23:28, 1 user, load averages: 3.62 2.37 1.98 — Sat Nov 28 13:01:17 UTC 2026 to Sat Nov 28 13:01:20 UTC 2026 — exit status 0.
676-repeat5-suite-runtime.log · SHA-256 19f007193aae73cf2a1fa2c5fc428ae92b621538d34b78c19de412355bfd6df7 — Pinned Bun runtime check — 8:01  up 6 days, 23:28, 1 user, load averages: 3.33 2.33 1.97 — Sat Nov 28 13:01:22 UTC 2026 to Sat Nov 28 13:01:22 UTC 2026 — exit status 0.
677-repeat5-full-wait.log · SHA-256 631a4edb76300a27bfa44c6587707ac692d2b100f5c52101cd9c0b4214008faa — zsh /private/tmp/m3-build.U6WP3RU0/quiet.zsh — 8:01  up 6 days, 23:28, 1 user, load averages: 3.33 2.33 1.97 — Sat Nov 28 13:01:23 UTC 2026 to Sat Nov 28 13:04:54 UTC 2026 — exit status 0.
678-repeat5-full-test.log · SHA-256 f817a18c38d4e16b8caffe7da4db8000f149ed4fcca77529ac6632ab72b4baeb — bun test — 8:04  up 6 days, 23:32, 1 user, load averages: 1.75 2.29 2.05 — Sat Nov 28 13:04:54 UTC 2026 to Sat Nov 28 13:09:33 UTC 2026 — exit status 0.
679-fifth-receipt-checker.log · SHA-256 63df79c4086ed7f27d0d56101b193499e9ceb7d9c1d557378a01d625c002fd4b — new_file /private/tmp/m3-build.U6WP3RU0/round5-check.py — 8:04  1 user, load averages: 1.86 2.34 2.06 — Sat Nov 28 13:04:36 UTC 2026 to Sat Nov 28 13:04:36 UTC 2026 — exit status 0.
680-fifth-full-progress.log · SHA-256 b2ce862ff59b8f5f01dc36b18c2db40ad17566aa388ce042a5671b969fc015c4 — suite_status — 8:05  1 user, load averages: 2.92 2.50 2.14 — Sat Nov 28 13:05:45 UTC 2026 to Sat Nov 28 13:05:45 UTC 2026 — exit status 0.
681-fifth-record-receipts.log · SHA-256 4da3b589481d08bcd186224ce6998bfd6da1b01306517be0ede1230009e6afd2 — python3 - — 8:05  1 user, load averages: 2.41 2.40 2.11 — Sat Nov 28 13:05:58 UTC 2026 to Sat Nov 28 13:05:58 UTC 2026 — exit status 0.
682-repeat5-list.log · SHA-256 3a04c10d2e04c7983eb42a2eb46f0cac1882c7e529f17074470d572ef2cdd633 — python3 /private/tmp/m3-build.U6WP3RU0/compare.py list logs/678-repeat5-full-test.log — 8:09  1 user, load averages: 3.18 2.40 2.15 — Sat Nov 28 13:09:41 UTC 2026 to Sat Nov 28 13:09:41 UTC 2026 — exit status 0.
683-repeat5-comparison.log · SHA-256 485b254525ea0716754b44bdf6224fee9dcfd4a0bbf78b1d44fbec69e2694417 — python3 /private/tmp/m3-build.U6WP3RU0/compare.py compare logs/678-repeat5-full-test.log — 8:09  1 user, load averages: 3.18 2.40 2.15 — Sat Nov 28 13:09:41 UTC 2026 to Sat Nov 28 13:09:41 UTC 2026 — exit status 0.
684-repeat5-whitespace.log · SHA-256 f4bdb802575e146beb83a15c723f7c2b72157de4514dc99ff88da9c708a67696 — git -C tui diff --check a7ceccbe96950b63646edc1dc6cc8590c957bf28 HEAD — 8:09  1 user, load averages: 3.18 2.40 2.15 — Sat Nov 28 13:09:41 UTC 2026 to Sat Nov 28 13:09:41 UTC 2026 — exit status 0.
685-repeat5-paths.log · SHA-256 51bd33d5e40d6c2a61a5bbe31ef2e59be186b1f96c4d762faeae4f98d503b45f — git -C tui diff --name-status a7ceccbe96950b63646edc1dc6cc8590c957bf28 HEAD — 8:09  1 user, load averages: 3.18 2.40 2.15 — Sat Nov 28 13:09:41 UTC 2026 to Sat Nov 28 13:09:41 UTC 2026 — exit status 0.
686-repeat5-pin.log · SHA-256 fca1bcca6728c59bd08da5e83d1453098163f96c58c0aa2dad0f3e8178a3dc49 — git -C tui diff a7ceccbe96950b63646edc1dc6cc8590c957bf28 HEAD -- test/phase3a/harness-separation.test.ts — 8:09  1 user, load averages: 3.18 2.40 2.15 — Sat Nov 28 13:09:41 UTC 2026 to Sat Nov 28 13:09:41 UTC 2026 — exit status 0.
687-repeat5-protected.log · SHA-256 0bb423266cea972b590885cfa9fe1e734b4658031cb73338fcc00d41df4aa287 — Full command in cited log — 8:09  1 user, load averages: 3.18 2.40 2.15 — Sat Nov 28 13:09:41 UTC 2026 to Sat Nov 28 13:09:41 UTC 2026 — exit status 0.
688-repeat5-packages.log · SHA-256 86621fc936eb79a721b7f8d3e617b6f5b392aeed0037d8bb3179a554569574b3 — git -C tui diff --stat a7ceccbe96950b63646edc1dc6cc8590c957bf28 HEAD -- '*package.json' '*tsconfig*' bun.lock — 8:09  1 user, load averages: 3.18 2.40 2.15 — Sat Nov 28 13:09:41 UTC 2026 to Sat Nov 28 13:09:41 UTC 2026 — exit status 0.
689-repeat5-existing.log · SHA-256 23fd7d973f889caf14192a2d352198406a7878a3de6a582b5f52c2a52147f598 — git -C tui diff --name-only --diff-filter=M a7ceccbe96950b63646edc1dc6cc8590c957bf28 HEAD -- '*.test.ts' '*.test.tsx' — 8:09  1 user, load averages: 3.18 2.40 2.15 — Sat Nov 28 13:09:41 UTC 2026 to Sat Nov 28 13:09:41 UTC 2026 — exit status 0.
690-repeat5-importers.log · SHA-256 89d0ca1d4f25f9c7b42504f32e05ff96ac1272bd9abc033dcfc8dd97f383d3a1 — python3 /private/tmp/m3-build.U6WP3RU0/imports.py — 8:09  1 user, load averages: 3.18 2.40 2.15 — Sat Nov 28 13:09:41 UTC 2026 to Sat Nov 28 13:09:41 UTC 2026 — exit status 0.
691-repeat5-status.log · SHA-256 c348f392d3282d17619dc63c4e200011995df88fd80847d1309b1f93547a4b0a — git -C tui status -sb — 8:09  1 user, load averages: 3.18 2.40 2.15 — Sat Nov 28 13:09:41 UTC 2026 to Sat Nov 28 13:09:41 UTC 2026 — exit status 0.
692-repeat5-untracked.log · SHA-256 a6404570a7b0cf9c8ad2f7538b7db636fc6e2c5b3e890f309d551b09014f2c30 — git -C tui ls-files --others --exclude-standard — 8:09  1 user, load averages: 3.18 2.40 2.15 — Sat Nov 28 13:09:41 UTC 2026 to Sat Nov 28 13:09:41 UTC 2026 — exit status 0.
693-fifth-log-message.log · SHA-256 47c75b5a208422ce549b22ae87b92d6a012e61f3835dcf4f5d7a10e892da7acc — zsh /private/tmp/m3-build.U6WP3RU0/check-message.zsh /private/tmp/m3-build.U6WP3RU0/message-fifth-log — 8:09  1 user, load averages: 2.77 2.35 2.13 — Sat Nov 28 13:09:55 UTC 2026 to Sat Nov 28 13:09:55 UTC 2026 — exit status 0.
694-fifth-log-append.log · SHA-256 6aa7cab88e53da60474eb47cbb3e5bbee4de0979538d5dd00f941148dadc7295 — python3 /private/tmp/m3-build.U6WP3RU0/round5-record.py close 693 — 8:09  1 user, load averages: 2.77 2.35 2.13 — Sat Nov 28 13:09:55 UTC 2026 to Sat Nov 28 13:09:56 UTC 2026 — exit status 0.
695-fifth-append-check.log · SHA-256 afb4b1faee47862d3e34440c98300f014ef80a2eced068836d8d521149607859 — validate_append — 8:09  1 user, load averages: 2.77 2.35 2.13 — Sat Nov 28 13:09:56 UTC 2026 to Sat Nov 28 13:09:56 UTC 2026 — exit status 0.
696-fifth-stage-log.log · SHA-256 91991cf49d36a2f19817e1925fe34e6caf788b2d8c863f69b17a6a27759cf244 — git -C tui add -- docs/verification/phase-3b-m3-build-log.md — 8:09  1 user, load averages: 2.77 2.35 2.13 — Sat Nov 28 13:09:56 UTC 2026 to Sat Nov 28 13:09:56 UTC 2026 — exit status 0.
697-fifth-log-commit.log · SHA-256 8439dd192f43a19df94da6e3f0d34a8cee59e4c49ad207ea75d1155753e26d47 — git -C tui commit -F /private/tmp/m3-build.U6WP3RU0/message-fifth-log — 8:09  1 user, load averages: 2.77 2.35 2.13 — Sat Nov 28 13:09:56 UTC 2026 to Sat Nov 28 13:09:56 UTC 2026 — exit status 0.
698-gate5-start.log · SHA-256 9efc1120f4be4d2e3ec6261cd0ba1ec51713e9bdde759842ef138a92400a2e44 — verify_head — 8:09  1 user, load averages: 2.77 2.35 2.13 — Sat Nov 28 13:09:56 UTC 2026 to Sat Nov 28 13:09:56 UTC 2026 — exit status 0.
699-gate5-runtime.log · SHA-256 451f85470234a1a53b8e394aea638188ac3e76e80ee39b5b4ff21538e83eea07 — Pinned Bun runtime check — 8:10  up 6 days, 23:37, 1 user, load averages: 2.75 2.37 2.14 — Sat Nov 28 13:10:17 UTC 2026 to Sat Nov 28 13:10:17 UTC 2026 — exit status 0.
700-gate5-install.log · SHA-256 7892ae44bb93a541dc02523b78d2a4b8c1703ba1bfb3744857c73a7fea78d3a3 — bun install --frozen-lockfile — 8:10  up 6 days, 23:37, 1 user, load averages: 2.75 2.37 2.14 — Sat Nov 28 13:10:19 UTC 2026 to Sat Nov 28 13:10:19 UTC 2026 — exit status 0.
701-gate5-install-state.log · SHA-256 18db07b8e3650eedc9d9754a2ab306371602e3298b79611fb1c47b20b2eb4f10 — post_install — 8:10  1 user, load averages: 2.75 2.37 2.14 — Sat Nov 28 13:10:19 UTC 2026 to Sat Nov 28 13:10:20 UTC 2026 — exit status 0.
702-gate5-tsc.log · SHA-256 25b5e73e049e836c39c86ae6942affbe16ed96b7c5bb3e5ced4927c89d6b34da — bunx tsc --noEmit — 8:10  up 6 days, 23:37, 1 user, load averages: 2.75 2.37 2.14 — Sat Nov 28 13:10:21 UTC 2026 to Sat Nov 28 13:10:24 UTC 2026 — exit status 0.
703-gate5-suite-runtime.log · SHA-256 ab3456e73c942cd08652295a506a95742c41264bd1378ca5726619702a1b524f — Pinned Bun runtime check — 8:10  up 6 days, 23:38, 1 user, load averages: 2.85 2.40 2.15 — Sat Nov 28 13:10:26 UTC 2026 to Sat Nov 28 13:10:26 UTC 2026 — exit status 0.
704-gate5-wait.log · SHA-256 3ddddea176130560ed397e913c42445c4bf08bd7ff81ecb13b0a2c710643af12 — zsh /private/tmp/m3-build.U6WP3RU0/quiet.zsh — 8:10  up 6 days, 23:38, 1 user, load averages: 2.86 2.41 2.16 — Sat Nov 28 13:10:29 UTC 2026 to Sat Nov 28 13:12:59 UTC 2026 — exit status 0.
705-gate5-suite.log · SHA-256 d0aa2c4b10aeccbee38a17ab7ce12c2bc49d734de91c3f5c9e4d860301b7d34d — bun test — 8:12  up 6 days, 23:40, 1 user, load averages: 1.99 2.23 2.13 — Sat Nov 28 13:12:59 UTC 2026 to Sat Nov 28 13:17:38 UTC 2026 — exit status 0.
706-final-round-scope.log · SHA-256 f383bf36024b1b0e88bbdad4fc716596e9b674d0ca6556795b972f50475b5e2a — verify_final_scope — 8:11  1 user, load averages: 2.59 2.38 2.16 — Sat Nov 28 13:11:28 UTC 2026 to Sat Nov 28 13:11:28 UTC 2026 — exit status 0.
707-fifth-gate-receipts.log · SHA-256 9ac4079a6843ce2a6fa80ee6ad26f1130c78de3bb203442ac045bc8c4cd6f216 — python3 - — 8:12  1 user, load averages: 1.89 2.23 2.12 — Sat Nov 28 13:12:46 UTC 2026 to Sat Nov 28 13:12:46 UTC 2026 — exit status 0.
708-gate5-list.log · SHA-256 299148aaa110d12a5233475930ba1809c991a992c7c5cf80831b62f73c19f89f — python3 /private/tmp/m3-build.U6WP3RU0/compare.py list logs/705-gate5-suite.log — 8:17  1 user, load averages: 1.48 1.95 2.04 — Sat Nov 28 13:17:51 UTC 2026 to Sat Nov 28 13:17:51 UTC 2026 — exit status 0.
709-gate5-comparison.log · SHA-256 02a0f043c7af303fef56e18f73ffeffb45732890d9efa5e053fb94f37261683b — python3 /private/tmp/m3-build.U6WP3RU0/compare.py compare logs/705-gate5-suite.log — 8:17  1 user, load averages: 1.48 1.95 2.04 — Sat Nov 28 13:17:51 UTC 2026 to Sat Nov 28 13:17:51 UTC 2026 — exit status 0.
710-fifth-pr-files.log · SHA-256 261d7305819f4069b2da1eaceeb9d9d4e58ec3013a4a4c67a730932916eba265 — python3 /private/tmp/m3-build.U6WP3RU0/round5-record.py pr — 8:17  1 user, load averages: 1.48 1.95 2.04 — Sat Nov 28 13:17:51 UTC 2026 to Sat Nov 28 13:17:51 UTC 2026 — exit status 0.
711-fifth-prbody-attribution.log · SHA-256 ef15c92f9fdd54f44d9cfa32771c7a091eaec731dc5de603565cb779e71c2b7c — check_prbody — 8:17  1 user, load averages: 1.48 1.95 2.04 — Sat Nov 28 13:17:51 UTC 2026 to Sat Nov 28 13:17:52 UTC 2026 — exit status 0.
712-fifth-branch-attribution.log · SHA-256 52e9d6ea4a6b04653508d86a4dd936f9f492e1f50acf2d59e2a8da8275ef1398 — check_branch — 8:17  1 user, load averages: 1.48 1.95 2.04 — Sat Nov 28 13:17:52 UTC 2026 to Sat Nov 28 13:17:53 UTC 2026 — exit status 0.

This report’s SHA-256 is supplied in the independent delivery receipt and the final message. The Founder repeats the session-record check and the declined execution-principal break at 42852df9bb10b0fe59e42c46c7432f8f7356d4cb before the guarded draft pull request and both certification hosts’ B21 runs.
