Phase 3B M6 builder completion
Final branch head 71576fb428c0d50fb0ca4b024adcc42c7f91331f

1. Identity and runtime

Harness Codex. OpenAI GPT-6. Exact model variant and reasoning effort were not shown. Sandbox workspace-write with restricted network. Approval on-request, with the Founder handling escalations. Shell zsh. No MCP server loaded. Git identity daley40-lab, 293512385+daley40-lab@users.noreply.github.com. Attribution session:codex/3b-m6-r1. Governed build codex-cli 0.167.0. Log 001 and the resumption version logs preserve the full output including the allowed PATH-alias warning.

Functions names were wait, request_user_input, request_user_input_async, send_message_to_user_async and exec. The allowed nested operations actually used were exec_command and write_stdin. apply_patch and clock__curr_time were available. The clock namespace showed sleep. Collaboration showed followup_task, interrupt_agent, list_agents, send_message and wait_agent, plus the relevant one of the six names of Addendum 2 B4. The deferred namespace and remaining tools of that set are represented here by the phrase the six names of Addendum 2 B4. No barred tool was called. No exec input contained a name from that set, and exec did not run code from a JavaScript string. Bash or zsh commands were not inserted between the pinned export and Bun. The requested Bun revision expression was run where specified.

Bun 1.4.2, revision 744846f844374847c902b5e7fd59b4342a51ef99. Binary SHA-256 35d20dd0263e5c950194434b925454fdfa9ba6e4467da960410fa05b08a7a5b5. Binary /Users/michaeldaley/.bun/bin/bun, bunx /Users/michaeldaley/.bun/bin/bunx, link target bun. Log 215 records the upheld, unexplained failed readlink prerequisite. The actual pinned values and status of each subsequent prerequisite are included in the named logs. Runtime check log index follows.

- logs/299-r4-runtime.log SHA-256 b9b61bcc716deaa57e9baf0027015f4ea1b1afcfc306c595459fdb0d01655cff
- logs/025-baseline-suite-runtime.log SHA-256 abbe3a850b27ae136cb835441716ecaa2145c202c37b3001bce918ee85349b72
- logs/394-break-5c-runtime.log SHA-256 823dc637dbf8ad6a7ac90c40657ae91767e2e199ba0aedab491bfcc52bbd40e6
- logs/433-candidate-suite-runtime.log SHA-256 6c509f7113bc2dcdeccb1cbe6b9496e9da75de9297caca7edbd497c446f9bf45
- logs/379-break-5a-runtime.log SHA-256 274a9e46f81c2b544ae4f9ad7f079df6a3fe0ea9cac323074c75c0e469970812
- logs/007-runtime.log SHA-256 91d0afbd28eba963dd81a48dca98d7f700012ac095cb7b129557ac332a142518
- logs/330-r5-runtime.log SHA-256 3eb9186176470b69ca7cd5e40fab684272e8359a16545c126e8dabeb2a1ea91e
- logs/400-break-5d-runtime.log SHA-256 7f066b571ab98ddfbd13081e5df97ca31801e07875b58655a0350e22752cfe6d
- logs/215-r2-runtime.log SHA-256 42c6c303f6e266962bd6f658229fdd6d385f2fa90856d034de0580b076a427e2
- logs/159-repeat-break-41-runtime.log SHA-256 96a3b8aff7206e33289a86509d1a3dafa516c1a0122d8fe98730dd2d0d80d355
- logs/256-resume-runtime.log SHA-256 bc82920a2e1b46f9336308b87600d917f92372c6dd838c71b705c78dbc692a89
- logs/324-r4-break-44-runtime.log SHA-256 92d8f61a3717281262d095eba529151ac80449f63f2e548eb4133400c186c41f
- logs/353-r6-runtime.log SHA-256 752cf4672f0b5a9543dd3975f3d7599ba0dab3a5073711437326a29bc9547236
- logs/509-final-suite-runtime.log SHA-256 5271fa112b4de933ff047ceb74ab0df5225c8ed258dd539cb2c90c6edb9ae487
- logs/505-final-runtime.log SHA-256 c899c6712873ba3bfde8f45f93a9f0b4cb7b174d911c71e9fce129ff8a63afac
- logs/312-r4-break-42-runtime.log SHA-256 9cd3f59f38d7fbd533ecce7856e04bfa31839e99632b51287701397795c8f769
- logs/306-r4-break-41-runtime.log SHA-256 ae83230d6851042decd3c0a96e78b6f15dbe8827f13b43c92db67660e2010db6
- logs/418-break-5g-runtime.log SHA-256 ac7bdb4e4a96214baf2f983d3a504782445f2b9a4b9d9d171bc5e94e44080d1e
- logs/424-break-5h-runtime.log SHA-256 828b030b699d1b1a6204179c77d615ca92e31474ec19c424fddd1ff5bedfedbf
- logs/461-rollback-runtime.log SHA-256 1156590e53fc3d46d8e74f8e691245d58ae2fbbab253cd42bcc9338c83d15ffb
- logs/292-break-3a-runtime.log SHA-256 45da20f18949577bd598488604e47ca3c21c65beb8f0016a856910ad8ff247db
- logs/279-break-2a-runtime.log SHA-256 636422e9904a39ef125ecccb45a61f0a3e2dd0a4c20d34dc2be192037511cae8
- logs/469-amended-suite-runtime.log SHA-256 72e994efc419622c584a7aa3e601bac7d4cd6d0f26268ee88ff61ffe7e4a274d
- logs/270-addendum-3-suite-runtime.log SHA-256 ff8e9add51732c1535310fc7b11d3999845fdc0aa0f8e1167d1724409845ffc8
- logs/318-r4-break-43-runtime.log SHA-256 1b5c4735072751a31d0c08273b0c74e431b2c0b47d6119bdd9e57e273ed4f75b
- logs/406-break-5e-runtime.log SHA-256 79d9e1fef1762e3d70e2d42bd50d8810ccc068ba53c1a1cfff0a0fadada74a98
- logs/069-break-1a-runtime.log SHA-256 c0a3a69feff31ddbcf4254ae529fbf42914811a1e189daea91de07e63f902ad7
- logs/155-resume-runtime.log SHA-256 bac8b5bb56f5297c6c70baba527ac97b2b8ba172bc9746103488bfd171005a34
- logs/076-break-41-runtime.log SHA-256 5c82251861869dc5c858f20102d2e63f64a830bd55b12aaa57abaf22d9a9d647
- logs/429-candidate-runtime.log SHA-256 bdfe8730cfaffe70a9b43d34b601e3f37330008456d83c4e2a46adfb4e12916d
- logs/388-break-5b-runtime.log SHA-256 dd7d7ffb2012304a82c13521aaa362457dc731e1219eae06eab2b41d2a860981
- logs/285-r3-runtime.log SHA-256 3f2680a89e05d38d5710040fde5d38509a813e20bfc8684788f15d60ec2ecdc4
- logs/453-resume-pinned-runtime.log SHA-256 2aab753a5ff783caeb186646fe4ed3fc1433ce9539d8d40086bb748c7d5f6021
- logs/412-break-5f-runtime.log SHA-256 e75e361c1f45aa6fb608eebc410fc6ffe3b35c52ebc6d9fedac68f960b0f4268
- logs/062-r1-runtime.log SHA-256 359c3918b2bc73549b82af6e40e5014f496fa469866926db3018a75fb6c00168
- logs/465-amended-full-runtime.log SHA-256 ed60bd54a7e8915489fd3355b3f2639d271c4c08985870d3a089685589508036

2. Workspace and preconditions

Working directory /Users/michaeldaley/builds/m6-r1. Checkout tui, branch build/3b-m6-r1. Binding base 998bf121e7b83aeca6ed9c84618ccc632760dc82. origin/main b8e39d52dcf85839332acfc612ebe8e6dcc109e5. Candidate implementation fb08c6fce2516fd2a96bf9f15b894fcda1d8bfe9. Amended full-run head 769e86d3b66e3b939f7036d8c00a53c755448957. Final head 71576fb428c0d50fb0ca4b024adcc42c7f91331f. Clean checkout and absent stash. Initial host Darwin arm64, macOS 27.2.1, build 26B131, Node.js v26.14.0.

Precondition 1 verified base and main topology, exact initial changed paths, clean status and initial workspace inventory. Precondition 2 verified the SHA-256 and signature of each named authority and the main copies. Precondition 3 quoted referenced base lines and recorded preflight blobs in log 018 and the opening build log. Precondition 4 recorded the expected imports, scans and pins. Precondition 5 recorded OS and Node versions. Precondition 6 passed, with the summary below. The cited preflight blobs were 8e63d73f723c3fa7eea2e300c3e378e107957b0b, 2edb02c049dea7b65e5d546bdac35b0933eeb95b and 67f95abdcf8fa75f8c296bc8cbf4fb5e378ce214. The opening records the earlier item 12 and 13 line references 2372 and 2397 versus actual 2389 and 2414, the prompt's eight-call wording versus the nine listed call sites, and the success object of break 4.4 using deliveredSeq for acceptedSnapshotSeq. The cited code excerpts containing square brackets are preserved in full in the source logs.

- logs/001-governed-version.log SHA-256 615de64b49feae2b4f45792e6296d760ecdd9c37004d1cca0f93946d94fd7745
- logs/002-pwd.log SHA-256 3c4ae2a16f7fc7ce416a6c23d4a5d5245f11c62f1f496fff9a0c3bde3dde4a4a
- logs/003-branch.log SHA-256 24e14b4615dbcff83e4c26d244e3612450ea0543cb7e30ca7ad8a567e7841133
- logs/004-head.log SHA-256 07279db802cef9faf84f69419d6eb4f2d32d84f3d1151ea97bb093d77382b6a8
- logs/005-git-name.log SHA-256 e4e52332fba9de23be2ff048de22d16df8209ee388ce337bec34e9d355ead4fc
- logs/006-git-email.log SHA-256 8ec2f19c159692b7c0d0002abc8066a0608f906a0d3ef5d99748d5ad1490b061
- logs/008-act.log SHA-256 4f649fdff6475beb2193762a2c367a857c4bec7a5de075ac06177b57f58d983a
- logs/009-topology.log SHA-256 1875389747965fb52758a55684e0754120c93227cb0a48547817f02e003b73ca
- logs/010-source-inventory.log SHA-256 44c8b8e1efa8a5b79b43b700500d62dabcaac4790f39f2025b43a415b0b43d06
- logs/011-authority-digests.log SHA-256 37006c6889fed8e31b136a02215c4a795eaeafb4b337ad607c306291fd2a6264
- logs/013-uname.log SHA-256 5b60f283662be38204adf6e80e12c123a9da4a212fc02f5b42065025348896db
- logs/014-macos-version.log SHA-256 458d57efd501f509d85dde6cb6dae154dbc1181198802afff55624e2322c05e5
- logs/015-macos-build.log SHA-256 832b307e7c0b0c8b07033fdab5bc017320493aa0e3258be1969ca17b5760ccb2
- logs/016-node-version.log SHA-256 cffcef3339f5f67b97f9381106c2d3e2ca7f4b23a129ab970185841b7849b069
- logs/017-start-scope.log SHA-256 a72221674993649ccd1c76bd721e3201b98a8a0a60b384e9e5d9d7213c88e1d9
- logs/018-base-excerpts.log SHA-256 4fdc874a939d2ac66a4b2df8e509c5ef848beb7e5d15a0c80938bc8b8bc39352
- logs/019-authority-signatures.log SHA-256 235bd839e466ce88d6f6e56e233233426e98a1b21763aa429372f8e07dce5713
- logs/021-authority-signature-formats.log SHA-256 eaf9239b55ba85d1d2a96f63be728309e0001740b34a1795d0d01a567cba32d1
- logs/044-authority-full.log SHA-256 a11267c61eb7543b49191f16e1b88aa248d2d64c97da988cbb849a19cfaebb0f
- logs/048-host-spike-digests.log SHA-256 37c87b11efb17286da19fe0f392e79f0c80a572af2a94bf69157e891f6e8646c
- logs/441-resume-prompt-manifest.log SHA-256 7b52f01652ddf889f0457c1f4ea932af3ffc1e21d9b976413efaebeca823822b
- logs/443-resume-prompt-entries.log SHA-256 d23fe8435c03adce41a0f7fafa7b92b897d182e3acb5352b3db77acbd53c8318
- logs/444-resume-governed-version.log SHA-256 85fe3d3bc45333d8d75521fb2019050c57ec074eab9e42dffd16f81a08a4b0c9
- logs/446-resume-head.log SHA-256 dd8b26be69888babaf66fe5a2b88eb94c650526096d3011973a2f536ab50b490
- logs/447-resume-main.log SHA-256 431faf47ead2407e86a9f5163425bcd9f431d37e1fa5cbe7b68f744befa1f0b7
- logs/448-resume-status.log SHA-256 b9c78f53a1f80b99c76977c9cb9d9f3a5fd8955dd75246a6930607329c7d3c7f
- logs/449-resume-stash.log SHA-256 0bc1e5f65671972e856ec149bf0d019932bb6608d6b731ed5cc7aa2592cc9466
- logs/450-resume-pr-state.log SHA-256 df609f765fe0401f16aff992c62662a0afd9229a80ab42f2088edae791afe6e7
- logs/451-resume-log-state.log SHA-256 1e66d30f633cf5fca8d5e43d11491e89f4f10f75ee177197430df285d2d516f9
- logs/452-resume-evidence-state.log SHA-256 d4c94cef86910b0d02687097c3a3eef3ab984d78d8d52baa684bc331d05f8e7a
- logs/453-resume-pinned-runtime.log SHA-256 2aab753a5ff783caeb186646fe4ed3fc1433ce9539d8d40086bb748c7d5f6021
- logs/454-preserve-fourth-halt.log SHA-256 481902a3233b692d54b352ecc3aa783571b849398dcbd2cdf06d780939dcaf33

3. Baseline

Bun install --frozen-lockfile and bunx tsc --noEmit passed. bun.lock remained at a4456b4e2133404912b477ccf0196e4cfa41aed132f117d5ef85d4a25ce99830. The known install mode-only change was restored. Log 026 recorded load 1.75. Bare Bun passed 2226 tests across 198 files without skips or todos. Source result and timestamps follow. The log digest identifies the exact summary including the omitted bracketed duration.

11:53  up 6 days, 14:50, 9 users, load averages: 1.75 1.47 1.45
Sat Dec 12 16:53:23 UTC 2026
 2226 pass
 0 fail
 29306 expect calls
Ran 2226 tests across 198 files.
Sat Dec 12 17:00:11 UTC 2026
Exit status: 0

- logs/022-baseline-install.log SHA-256 75710627a755afd2c9ee5e31ad664cc438a9cfd51d1cb6ba69090a7943737ab8
- logs/023-restore-install-mode.log SHA-256 b5e82263a8906a3e40d24576de6bc1b285ab5b4c32c913f104c326617c61c577
- logs/024-baseline-typecheck.log SHA-256 fb810d2be1e6fce532c248ed714edc98a935c2a255639fbcf953c7ff2044e33f
- logs/025-baseline-suite-runtime.log SHA-256 abbe3a850b27ae136cb835441716ecaa2145c202c37b3001bce918ee85349b72
- logs/026-baseline-wait.log SHA-256 83a96492d2956b8716858c87977789a1a143896d6a7bd62b4bde34a0a0daa6db
- logs/028-baseline-suite.log SHA-256 fd71848bb9306f81c0a7db264f30ca40419ab8882e5e5a94a8c4f0410dcce0e8
- logs/056-base-list.log SHA-256 e4c1696d3c98d65dbe549a93d89b135f707f0fe65acbee4abad0326d1c2204de
- logs/057-baseline-log-digests.log SHA-256 9c0a0dba70a140a8c26da2b7e61e4777c8fe28dd8de216d1ea474dc106ff7fde

4. B21 through B25, tests and breaks

R1 covers B21 and B28 item 1. R2 covers B22 and B28 item 2. R3 covers B23 and B28 item 3. R4 covers B24 and B28 item 4. R5 supplies B30 evidence. R6 covers B25 and B28 item 5. The test file names identify each requirement. The malformed-host test is retained under Addendum 3 and checks durable rows after settlement. The evidence-pipeline guard change is Addendum 4 B1. The complete proof and restored breaks are in the build log.

A single stream rejection is propagated, with multiple causes aggregated in host order. The iterator return request is issued before the second escalation and its completion is never awaited at the bound. The start flags specify the envelope, folders and approved executable search path. The host reader follows DEC-20261212-01, and start binds the recorded CLI version to the resolved binary digest. The presentation callback imports the renderer after the health barrier, then lifecycle completion is followed by the composed close.

- test/phase3b/m6-close-active.test.ts — closeActive releases every resource after the last host stream settles despite a rejected peer
- test/phase3b/m6-findings.test.ts — a throwing second escalation still attempts the group kill and rejects at the outer bound
- test/phase3b/m6-findings.test.ts — closeActive rethrows adapter disconnect failure after client and ledger release
- test/phase3b/m6-findings.test.ts — late launched facts after escalation bypass kill the reported process group
- test/phase3b/m6-findings.test.ts — the in-process founder client refuses legal PTY termination in active and paused
- test/phase3b/m6-findings.test.ts — the live founder client refuses legal PTY termination in active and paused
- test/phase3b/m6-host-facts.test.ts — Running-platform host facts use the Bun binary and the correct OS sources
- test/phase3b/m6-host-facts.test.ts — The os-release parser preserves the last exact assignments and rejects missing fields
- test/phase3b/m6-host-facts.test.ts — Unsupported host platform returns no facts and reads nothing
- test/phase3b/m6-iterator-close.test.ts — the live terminator requests its pending drain close once at the bound without awaiting it
- test/phase3b/m6-start-inputs.test.ts — start refuses a capability record for a different binary before composition
- test/phase3b/m6-start-inputs.test.ts — start refuses a file as --approved-path before preflight
- test/phase3b/m6-start-inputs.test.ts — start refuses a file as --config-folder before preflight
- test/phase3b/m6-start-inputs.test.ts — start refuses a file as --managed-folder before preflight
- test/phase3b/m6-start-inputs.test.ts — start refuses a file as --repository-root before preflight
- test/phase3b/m6-start-inputs.test.ts — start refuses a file as --working-directory before preflight
- test/phase3b/m6-start-inputs.test.ts — start refuses a file as --worktree before preflight
- test/phase3b/m6-start-inputs.test.ts — start refuses a malformed envelope before preflight
- test/phase3b/m6-start-inputs.test.ts — start refuses a missing TERM before composition
- test/phase3b/m6-start-inputs.test.ts — start refuses a missing envelope file before preflight
- test/phase3b/m6-start-inputs.test.ts — start refuses an empty capability store before composition
- test/phase3b/m6-start-inputs.test.ts — start refuses an unresolved surface executable before composition
- test/phase3b/m6-start-inputs.test.ts — start refuses malformed --approved-path before preflight
- test/phase3b/m6-start-inputs.test.ts — start refuses malformed --config-folder before preflight
- test/phase3b/m6-start-inputs.test.ts — start refuses malformed --envelope before preflight
- test/phase3b/m6-start-inputs.test.ts — start refuses malformed --managed-folder before preflight
- test/phase3b/m6-start-inputs.test.ts — start refuses malformed --repository-root before preflight
- test/phase3b/m6-start-inputs.test.ts — start refuses malformed --working-directory before preflight
- test/phase3b/m6-start-inputs.test.ts — start refuses malformed --worktree before preflight
- test/phase3b/m6-start-inputs.test.ts — start refuses missing --approved-path before preflight
- test/phase3b/m6-start-inputs.test.ts — start refuses missing --config-folder before preflight
- test/phase3b/m6-start-inputs.test.ts — start refuses missing --envelope before preflight
- test/phase3b/m6-start-inputs.test.ts — start refuses missing --managed-folder before preflight
- test/phase3b/m6-start-inputs.test.ts — start refuses missing --repository-root before preflight
- test/phase3b/m6-start-inputs.test.ts — start refuses missing --working-directory before preflight
- test/phase3b/m6-start-inputs.test.ts — start refuses missing --worktree before preflight
- test/phase3b/m6-termination.test.ts — a failed fact stream leaves founder close at durable session_closing
- test/phase3b/m6-termination.test.ts — the live terminator rejects a failed fact stream after its processes exit

The B24 item 1 base check was interrupted after the first two files passed and the third wait did not start Bun. The first pass is preserved in logs 075–085 and 139. Its results were excluded. The complete repeat in logs 158–211 passed 90 tests across 17 files. R4 therefore added its own late-launch test.

Break 1a. early release when a peer stream remained open.
logs/068-break-1a-diff.log SHA-256 7498d30fa77c4aff1c09058c1c806c06bd3c2864779ac1b621279d12c78e4163
logs/072-break-1a-test.log SHA-256 30ed430202c8fcb42fac7cd4f20924cba4198bec9685688c038819b6ff796131
logs/073-break-1a-restore.log SHA-256 10115a06971af995a662342af28d7ced0f840bc6f6d915909ee9a0cd216a825e
(fail) closeActive releases every resource after the last host stream settles despite a rejected peer
b3db5116edbbc4ab1730fca70dd9bd14d74f40fd4ad290000c7da9b4dd759056  - b3db5116edbbc4ab1730fca70dd9bd14d74f40fd4ad290000c7da9b4dd759056  tui/apps/madbridge/src/tui/live/composition.ts
Break 2a. lost rejection and durable phase assertions, including the Addendum 3 test.
logs/278-break-2a-diff.log SHA-256 b4cd6041b159e6f369a46f1705d8b899ae8c204f891239f2d804986bed0755d3
logs/282-break-2a-test.log SHA-256 26fb5d9659280908b9a312c967d0b7028d107f638f9f024d0ac2222a3f8debee
logs/283-break-2a-restore.log SHA-256 7d9cf4a694c38c4cbe91acca4a0c4196468d1318cbdabe145aa901c63293d12a
(fail) the live terminator rejects a failed fact stream after its processes exit
(fail) a failed fact stream leaves founder close at durable session_closing
(fail) malformed payloads and unknown tags interrupt each live monitor without client bytes
c66967631900251b96cce3aa398de294679ef71f7984f6c86d849701e1976799  -
c66967631900251b96cce3aa398de294679ef71f7984f6c86d849701e1976799  tui/packages/supervisor/src/build.ts
Break 3a. missing iterator return at the bound.
logs/291-break-3a-diff.log SHA-256 3198bc59a7e0c1af7cb42f64625810e9ddfc785816726322fd01800d545c9e7e
logs/295-break-3a-test.log SHA-256 1cb8bed9fe2e94d8e9d00b4bb64fc5962229a8178cd5c9d3e33c7657ebb16959
logs/296-break-3a-restore.log SHA-256 31b1ae90339fe47e2e855c74a62fc8a7eec4677324ee5a4333196e1fcac21cbf
(fail) the live terminator requests its pending drain close once at the bound without awaiting it
210ba11211e152c6de15ba6210e3a39a464e1e2166072fa6f697de18b989854f  -
210ba11211e152c6de15ba6210e3a39a464e1e2166072fa6f697de18b989854f  tui/packages/supervisor/src/build.ts
Break 4.1. missing kill of the late-launched group.
logs/305-r4-break-41-diff.log SHA-256 39fad9cc534dd2d929a7c9343b9def29f9527a3365b39067581abe752658d08f
logs/309-r4-break-41-test.log SHA-256 91d9857bd38f0065141a7a5708ac5f1feedcdfd0738a14d292d0df55b5def605
logs/310-r4-break-41-restore.log SHA-256 c5068ed746f73bb3b52b7813762c91cf886bb98520cd0fcfefbe8e15c219c3ec
(fail) late launched facts after escalation bypass kill the reported process group
210ba11211e152c6de15ba6210e3a39a464e1e2166072fa6f697de18b989854f  -
210ba11211e152c6de15ba6210e3a39a464e1e2166072fa6f697de18b989854f  tui/packages/supervisor/src/build.ts
Break 4.2. swallowed disconnect failure.
logs/311-r4-break-42-diff.log SHA-256 1d4e01ddb0549115d83f988a4a0bd42a4b3b56f8acefc1f9c83a0b284c7df895
logs/315-r4-break-42-test.log SHA-256 aa19830a46f2d757fc8c2394fb482afc3ce788729e2ce9081faa69baffaeef7e
logs/316-r4-break-42-restore.log SHA-256 88e52cc2c0e3e5d1c3b96d3d874c831cd587db67969d296bfccadfab3569446e
(fail) closeActive rethrows adapter disconnect failure after client and ledger release
b3db5116edbbc4ab1730fca70dd9bd14d74f40fd4ad290000c7da9b4dd759056  -
b3db5116edbbc4ab1730fca70dd9bd14d74f40fd4ad290000c7da9b4dd759056  tui/apps/madbridge/src/tui/live/composition.ts
Break 4.3. missing fallback group kill after escalation threw.
logs/317-r4-break-43-diff.log SHA-256 3019429efdc10cde7d65de5f14dc112149d79fb066789dc3dafcb905d683125e
logs/321-r4-break-43-test.log SHA-256 7ff1bf0ec9eeb530664b8e628ff0168745a1da7e4b165ac72bce625608d3a336
logs/322-r4-break-43-restore.log SHA-256 a9c8a0efefb9036cec72c463f32a894fd5db917a5978b48173988f39e9fe4a42
(fail) a throwing second escalation still attempts the group kill and rejects at the outer bound
210ba11211e152c6de15ba6210e3a39a464e1e2166072fa6f697de18b989854f  -
210ba11211e152c6de15ba6210e3a39a464e1e2166072fa6f697de18b989854f  tui/packages/supervisor/src/build.ts
Break 4.4. false success in both paused-client cases.
logs/323-r4-break-44-diff.log SHA-256 497fb5b832a88500107b5fa15e5a41bd871da2f99727adca250080a201097fba
logs/327-r4-break-44-test.log SHA-256 ab618cbca9d9da91efe4eeceb3b9991c161eba7748ac3129c100af66d865668d
logs/328-r4-break-44-restore.log SHA-256 70063755cdcee52b67f20d27b3613b57ce94a306d8db7eca9d444386332d8f24
(fail) the in-process founder client refuses legal PTY termination in active and paused
(fail) the live founder client refuses legal PTY termination in active and paused
92788b825a891d447f7c8e7f32387e759c3a9c593eafa05e784bf9587cae67c9  -
92788b825a891d447f7c8e7f32387e759c3a9c593eafa05e784bf9587cae67c9  tui/packages/broker/src/in-process-client.ts
Break 5a. restored placeholder fails item 12 and the M4 walk in log 385.
logs/378-break-5a-diff.log SHA-256 bd846e84c6e98b963ec835ffd2b6c980a5ff9ff1db4f939437ffdc29cf3726f7
logs/382-break-5a-architecture.log SHA-256 184a46b4ee31cca0c367886d5d97c4493a4b30b12b7747329500f42b3f615867
logs/386-break-5a-restore.log SHA-256 27101ef6831c782356c0aef49fc42474f91edc6ee15ee32c3cd80992f626fea5
logs/385-break-5a-m4.log SHA-256 3d87a38dd9e5d338f65ca533eb04bbd670fdf661bfd74962214b24825dd92dc1
(fail) Task 34: no broker.sock path is reachable > launching every production entry point in bounded isolated processes creates no broker.sock
(fail) Phase 3A merge gate > merge gate item 12: production start reaches composition and refuses missing input
(fail) Phase 3A merge gate > merge gate item 13: production start reaches only production runtime modules
(fail) Phase 3A merge gate > merge gate item 15: no production or harness path creates broker.sock
35e68ebcc89c5e700c7b48670ed65c8eb06f71a8c28a756233626e92d6c7f0fa  tui/apps/madbridge/src/commands/start.ts
35e68ebcc89c5e700c7b48670ed65c8eb06f71a8c28a756233626e92d6c7f0fa  -
Break 5b. injected harness edge fails item 13.
logs/387-break-5b-diff.log SHA-256 5a3e32d9a49d94b4786458d55779635916c1ab7b9b3b87b40101084a3a54b163
logs/391-break-5b-test.log SHA-256 fc085a2b67ba07d1e7f528b68bcbe5e3d5b16c163b5498c3a7617902c8a21187
logs/392-break-5b-restore.log SHA-256 54bdd6a1d6ca7807836015bff15f3a8de0af77267a6e290d9dec20843a692923
35e68ebcc89c5e700c7b48670ed65c8eb06f71a8c28a756233626e92d6c7f0fa  tui/apps/madbridge/src/commands/start.ts
35e68ebcc89c5e700c7b48670ed65c8eb06f71a8c28a756233626e92d6c7f0fa  -
Break 5c. macOS product-version and build outputs exchanged.
logs/393-break-5c-diff.log SHA-256 0bcbef10e18c044e5395d993c52e3a16befb83faee377159f3f11a97c8bbcb9a
logs/397-break-5c-test.log SHA-256 7f05421b34c0172d6b880dc73a0987ecd42aefe0bdc7436cf26d2b8e8e707f53
logs/398-break-5c-restore.log SHA-256 d6bc26e429ebf2cb7a0567ebcae112b8abbb079d404598795eba38a9751dc6e8
(fail) Running-platform host facts use the Bun binary and the correct OS sources
715e41fefde894ca505f4cc2508e436134b927d88cb2816e5b0624d9448a8706  tui/apps/madbridge/src/commands/host-facts.ts
715e41fefde894ca505f4cc2508e436134b927d88cb2816e5b0624d9448a8706  -
Break 5d. VERSION used in place of VERSION_ID.
logs/399-break-5d-diff.log SHA-256 5ed1fd082011dda01f76af2e36616f8ffe9a6fee6e396381e96daf524330542a
logs/403-break-5d-test.log SHA-256 c9ca01c22c1a68b801c475e858f170b883c889bd27e3e2fe6f03d8cc2055a6a4
logs/404-break-5d-restore.log SHA-256 c55db6a7da8b290da0e8786a2bd2cf2c2ebad8aac7afe070dd21b60f880e5a83
(fail) The os-release parser preserves the last exact assignments and rejects missing fields
715e41fefde894ca505f4cc2508e436134b927d88cb2816e5b0624d9448a8706  tui/apps/madbridge/src/commands/host-facts.ts
715e41fefde894ca505f4cc2508e436134b927d88cb2816e5b0624d9448a8706  -
Break 5e. unsupported platform follows the Darwin branch.
logs/405-break-5e-diff.log SHA-256 80bcebd571e3a0f359ee03c52eb2de587bce032033960f78eefdc3f9d8cd6feb
logs/409-break-5e-test.log SHA-256 bb6e4cf606720da8fe9a7249b4b8fdb7b6ddc923ed5fe9f2962544feae4dd079
logs/410-break-5e-restore.log SHA-256 43ae5bad647db4e0892a566415ac4f8df0759649245cd862c68c5281e97cb81f
(fail) Unsupported host platform returns no facts and reads nothing
715e41fefde894ca505f4cc2508e436134b927d88cb2816e5b0624d9448a8706  tui/apps/madbridge/src/commands/host-facts.ts
715e41fefde894ca505f4cc2508e436134b927d88cb2816e5b0624d9448a8706  -
Break 5f. missing TERM names the wrong component.
logs/411-break-5f-diff.log SHA-256 5bc2ca07a22e0dafce8945b3921ceec1cf6e13f2f00ca99d8bb1416fb6442efb
logs/415-break-5f-test.log SHA-256 00017a01f5ffa4c41a79e4a720cc0a86a18d37ec3e90ecc737e1e7841e48655d
logs/416-break-5f-restore.log SHA-256 5cb3d45563576c1b1bdee20a1c712c6c096e918452094beee90ba44733070d95
(fail) start refuses a missing TERM before composition
35e68ebcc89c5e700c7b48670ed65c8eb06f71a8c28a756233626e92d6c7f0fa  tui/apps/madbridge/src/commands/start.ts
35e68ebcc89c5e700c7b48670ed65c8eb06f71a8c28a756233626e92d6c7f0fa  -
Break 5g. missing binary digest comparison reaches the disposable settings refusal before preflight.
logs/417-break-5g-diff.log SHA-256 319012851c9c61bf1ed5230518770e7693247f2aca7fd6fdbddca13a5cfb8b9c
logs/421-break-5g-test.log SHA-256 669da6c50cde67efd6434007fc087d50727f8e3ee529c37db62c9ffc85df40dd
logs/422-break-5g-restore.log SHA-256 0d70dd0918d8ec5f5f3e10b758f9b85be29ae27fe2ac17c8a7fd1ac150f16d24
(fail) start refuses a capability record for a different binary before composition
35e68ebcc89c5e700c7b48670ed65c8eb06f71a8c28a756233626e92d6c7f0fa  tui/apps/madbridge/src/commands/start.ts
35e68ebcc89c5e700c7b48670ed65c8eb06f71a8c28a756233626e92d6c7f0fa  -
Break 5h. 24 typed refusal assertions detect changed codes with the refusals intact.
logs/423-break-5h-diff.log SHA-256 59c737521d14a2ba5e069f0879e0e24f10c55286abc5d03b935abaa32d82898f
logs/427-break-5h-test.log SHA-256 bdca99f1f8291f5eafa558da7414139177fee31ca51b91e1936e55f6d0fb00a6
logs/428-break-5h-restore.log SHA-256 676e02e659a4234bf382e85d9bca2b300e180d4d332e07fe68ec55eb6a9e5e5c
(fail) start refuses missing --envelope before preflight
(fail) start refuses malformed --envelope before preflight
(fail) start refuses missing --repository-root before preflight
(fail) start refuses malformed --repository-root before preflight
(fail) start refuses a file as --repository-root before preflight
(fail) start refuses missing --worktree before preflight
(fail) start refuses malformed --worktree before preflight
(fail) start refuses a file as --worktree before preflight
(fail) start refuses missing --working-directory before preflight
(fail) start refuses malformed --working-directory before preflight
(fail) start refuses a file as --working-directory before preflight
(fail) start refuses missing --config-folder before preflight
(fail) start refuses malformed --config-folder before preflight
(fail) start refuses a file as --config-folder before preflight
(fail) start refuses missing --managed-folder before preflight
(fail) start refuses malformed --managed-folder before preflight
(fail) start refuses a file as --managed-folder before preflight
(fail) start refuses missing --approved-path before preflight
(fail) start refuses malformed --approved-path before preflight
(fail) start refuses a file as --approved-path before preflight
(fail) start refuses a missing envelope file before preflight
(fail) start refuses a malformed envelope before preflight
(fail) start refuses an unresolved surface executable before composition
(fail) start refuses an empty capability store before composition
35e68ebcc89c5e700c7b48670ed65c8eb06f71a8c28a756233626e92d6c7f0fa  tui/apps/madbridge/src/commands/start.ts
35e68ebcc89c5e700c7b48670ed65c8eb06f71a8c28a756233626e92d6c7f0fa  -

5. Existing file changes and renames

- apps/madbridge/test/cli-gate.test.ts — production start gate > start ignores every flag and argument → production start gate > start flags and positionals cannot bypass missing arguments
- apps/madbridge/test/cli-gate.test.ts — production start gate > start performs no filesystem read → production start gate > start refuses missing arguments before inspecting any named file
- apps/madbridge/test/cli-gate.test.ts — production start gate > start.ts imports no runtime module → production start gate > start.ts reaches composition and defers presentation
- apps/madbridge/test/cli-gate.test.ts — help truth surface > help does not claim start launches a session → help truth surface > help states what start launches and lists the required arguments
- apps/madbridge/test/cli.test.ts — start command — Phase 3A gate > start with --json reports live_runtime_not_certified → start command — Phase 3A gate > start with --json reports missing arguments
- test/phase3a/architecture-phase3a.test.ts — Phase 3A merge gate > merge gate item 12: production start still returns live_runtime_not_certified → Phase 3A merge gate > merge gate item 12: production start reaches composition and refuses missing input
- test/phase3a/architecture-phase3a.test.ts — Phase 3A merge gate > merge gate item 13: production start is structurally unable to reach the runtime or harness → Phase 3A merge gate > merge gate item 13: production start reaches only production runtime modules
- test/phase3b/m4-findings.test.tsx — No live TUI module is reachable from the command entry point → Only the candidate live TUI modules are reachable from the command entry point

The eight changed test files and helpers are accounted for in the path audit, including the two permitted Addendum 3 files and the one-line Addendum 4 guard. The exact existing diffs are in logs/488-amended-existing-file-diffs.log SHA-256 7baaf4ef857e8b15744884d0e7037749a7eda063aa5a0bf73f3669d4b8d6aec4. Their brackets and the full verbatim diffs are preserved in that log. The isolated guard passed all 36 tests in logs/458-addendum-4-guard-test.log SHA-256 92f8b442e638c03666268d970893bdb9afa84ef8d4c8b8f2739c185ecab653f5. The pin digest moved from 6008fbf34221558b40698831460c34dd516c1580ce7d9cacc49d298b3c7f7287 to c66967631900251b96cce3aa398de294679ef71f7984f6c86d849701e1976799 in R2, then to 210ba11211e152c6de15ba6210e3a39a464e1e2166072fa6f697de18b989854f in R3. Both exact single-line pin diffs and the bounded-file checks are in logs/499-bounded-files-and-pin-diffs.log SHA-256 5ec99356039a4b924f066d1b7a498e9138a55e59f6868fd8f1acbda25be8a533.

6. Commits and attribution checks

4695d61c447ec64e278909dd4ba78fbc5f96649f 998bf121e7b83aeca6ed9c84618ccc632760dc82 docs(verification): open the M6 build log
ec243635dc7bbb28e57114c97e9abaa650f7277a 4695d61c447ec64e278909dd4ba78fbc5f96649f fix(tui): settle all host fact streams before close cleanup
5834978e82295eb4cb1359abbaab2b3356ef13ff ec243635dc7bbb28e57114c97e9abaa650f7277a fix(supervisor): reject live close after a fact stream fails
36010ac6bb46c16fe07f36d31f30945e8c034a88 5834978e82295eb4cb1359abbaab2b3356ef13ff fix(supervisor): request fact iterator closure at the bound
095abeb95427c3061763b39537314e3935016c03 36010ac6bb46c16fe07f36d31f30945e8c034a88 test(phase3b): cover the four carried containment findings
bb677d16afcd1a54065af43f17c884f17ddbaa0b 095abeb95427c3061763b39537314e3935016c03 docs(verification): record M6 offline containment evidence
1022986a0cd9035b2c7cbcaff5076116770de9cb bb677d16afcd1a54065af43f17c884f17ddbaa0b test(phase3b): preserve the PTY refusal phase literals
fb08c6fce2516fd2a96bf9f15b894fcda1d8bfe9 1022986a0cd9035b2c7cbcaff5076116770de9cb feat(madbridge): wire the M6 certification candidate to start
769e86d3b66e3b939f7036d8c00a53c755448957 fb08c6fce2516fd2a96bf9f15b894fcda1d8bfe9 test(phase3a): include the authorized capability record reader
71576fb428c0d50fb0ca4b024adcc42c7f91331f 769e86d3b66e3b939f7036d8c00a53c755448957 docs(verification): record M6

Each line shows the full commit SHA, parent SHA and subject. The width and trailer checks were recorded before each commit.

- logs/059-opening-message.log SHA-256 1aab144fa7d498a3a976e6e39ab0b9a6c4193dfba1e511471c07624ad86c4685
- logs/066-r1-message.log SHA-256 21f7d4a08d2ebae2c1c1d2d01622e2643c3aa5184c012f9b772157e049a005d2
- logs/274-r2-commit-message.log SHA-256 30e4ec5c77b118ca2a62d978fc68a305dc7b0cf6257b95e01c814824eb46036f
- logs/289-r3-message.log SHA-256 9e54e3d9a619c5dee5725b293f6e3f5cf57b80ba8dd6e50f0faa191f88b069e8
- logs/303-r4-message.log SHA-256 649dc7c4d9f0f937d616abc5cf1654a8f9b378dcb1cba79d1f67f18cfa058b09
- logs/336-r5-message.log SHA-256 1d36bb701538d504fc2aa53e7790e2c89eb82e565475e02e0e4baf2d832d2095
- logs/366-r4-correction-message.log SHA-256 4ff4ed0908886657ea4a06f7ff0801ab71c94429194f0fcebc5b5c76863e16c7
- logs/376-r6-candidate-message-verified.log SHA-256 f47abd5389b1a64e56313e0b92fa85a8b869ccc642ef9768762a32d15e49a75c
- logs/459-addendum-4-guard-message.log SHA-256 3defa93b2fcbb54dce1cb7243a5072864b03e9dd4df608f80a73799b67cc225d
- logs/503-closing-message-check.log SHA-256 555b494fd57ca56c409a5c741c43db8e89417697361dee78c81dbeb167bb30d1

7. Offline evidence

- docs/verification/phase-3b-m6-build-log.md SHA-256 40ec83c6c590777a59a5d02414f917095d624a0d96b931a310af30e5e4a6316b
- docs/verification/phase-3b-m6-evidence.md SHA-256 6346f7709ea408722a8d26d865a2cfece5b98e09f42875136b840ea7d6b931e7

- evidence/SHA256.txt SHA-256 2348cf8ee09409c81f1ef93c48b694a5369cf755785c3846d0477aee5766119f
- evidence/close-active-drains.json SHA-256 113cf9de9d7bf747e4dc6c1598ffb014e8776f12e8fbefa0e79ea6bb8672572c
- evidence/terminator-iterator-close.json SHA-256 ea628f5aa84cf0d346c349dd0b73e3f4f17937e8dbde5394ee97830dbdc194e1
- evidence/terminator-stream-rejection.json SHA-256 2bdccce1a853c9ee29bbd50c233f94161645c8cd51722bdf4878c2d86b5cfd5e

- logs/329-r5-script.log SHA-256 a35ffbcf3ae67051e099b900bd01e0e7dc809822984df0294a158d195c7649c1
- logs/330-r5-runtime.log SHA-256 3eb9186176470b69ca7cd5e40fab684272e8359a16545c126e8dabeb2a1ea91e
- logs/331-r5-wait.log SHA-256 2ed8fe2c8ddd5b1a0e6cffa91f74b9f9b3599b985bff755f312c422b48cecdc7
- logs/333-r5-evidence-run.log SHA-256 a7fd1ccb172312720512f6d28d8def05a11a57a893e843348152ea514cba12a3
- logs/334-r5-transcripts.log SHA-256 349109fc321282fabe838b72541270ac2f7199430490dcb20f244c3b9d83984d
- logs/335-r5-packet.log SHA-256 e0e9a5f20e18ecfc79e7dc7f81ebebdd09de5f3a810521a2a251190f6af902c1
- logs/337-r5-commit.log SHA-256 bd5cbb8037630f233b15d10203c52f3c47588b5f36dc8fba5859f9c0c35ac9bd

The transcript processes were stand-ins. The evidence packet explains its substitutions and condensations and preserves the earlier relative source-import limitations. Composition holds the existing 5,000 ms bound that the named timer scans do not detect. B23 requests real-generator closure, which can take effect on the next fact or after the pump settles. Real host killPgid targets the group in the launched fact. Exact-head Track 4 evidence belongs to M7.

8. Full run, changes and comparison

The first candidate run's two failures remain in logs/436-candidate-full-suite.log SHA-256 c68da5ff6e6080ccaf866326353d38e22458f81150a906f60c43053c2c0b5b9d. The amended-head full run at 769e86d3b66e3b939f7036d8c00a53c755448957 passed after Addendum 4 B3 measured zero failed runs in twenty. The runtime check, frozen install and lock verification, TypeScript, runtime recheck, load wait and bare suite all passed. The exact Bun output including bracketed timings is in the cited log.

18:58  up 7 days, 21:54, 9 users, load averages: 1.91 2.37 2.16
Sun Dec 13 23:58:10 UTC 2026
 2264 pass
 0 fail
 29384 expect calls
Ran 2264 tests across 204 files.
Mon Dec 14 00:04:51 UTC 2026
Exit status: 0

- logs/429-candidate-runtime.log SHA-256 bdfe8730cfaffe70a9b43d34b601e3f37330008456d83c4e2a46adfb4e12916d
- logs/430-candidate-frozen-install.log SHA-256 ab5892f91645348bc2fe554e31cf593cf6d6e672e9c5d3f31fa2651890e3e6e7
- logs/431-candidate-frozen-lock.log SHA-256 635fe20e25804a19cc13b721a6d7d29e8fc6049adc86d440f7cb6c5c52dc77e4
- logs/432-candidate-typecheck.log SHA-256 a5bce227cddf899458070c34ca9240ccad8ba5ba09d096579de936effe7dce2e
- logs/433-candidate-suite-runtime.log SHA-256 6c509f7113bc2dcdeccb1cbe6b9496e9da75de9297caca7edbd497c446f9bf45
- logs/434-candidate-suite-wait.log SHA-256 0268aecf347fbb8a8e393202174e5ad85705cabcecaebe5a5e28b484e8528988
- logs/436-candidate-full-suite.log SHA-256 c68da5ff6e6080ccaf866326353d38e22458f81150a906f60c43053c2c0b5b9d
- logs/437-candidate-suite-failure-scope.log SHA-256 5bcd2b55d56aac4a6849c13e677ad1c132c422dc23710f426268c5e5dc6892ac
- logs/438-fourth-halt-cause.log SHA-256 e37fc9532b16748f4163b4d9760d263d422d277b1b3969e86b634b0070794950
- logs/439-fourth-halt-state.log SHA-256 1046fd6d8b517c29cf89c2ae6a44e1b3e5eda4a69b6169abf7211cec589cb05b
- logs/440-fourth-halt-report.log SHA-256 f237d50b3c313ce12184acd142420bfeed0f7f4af40d68fc591b49ae7d9d7bf1
- logs/455-addendum-4-guard-diff.log SHA-256 85e3e3dbc316b1ab400b727c5b0e27492f2a7de8659fdd9218159b6d0fe08d24
- logs/456-guard-wait.log SHA-256 76f686988fa9f1df11cdd9d4d515d625a0f7885af1be1f359c1e555a383fa68c
- logs/458-addendum-4-guard-test.log SHA-256 92f8b442e638c03666268d970893bdb9afa84ef8d4c8b8f2739c185ecab653f5
- logs/461-rollback-runtime.log SHA-256 1156590e53fc3d46d8e74f8e691245d58ae2fbbab253cd42bcc9338c83d15ffb
- logs/462-rollback-measure-wait.log SHA-256 a7273116c144c725f5a2554487b106add328eeb103a1a0906917eb7a00ca8c1e
- logs/464-rollback-measurement.log SHA-256 0600a01d7a6f1bcb78235a96e14dab7a0de9a53823f14e05fd6b1176fe4790e1
- logs/465-amended-full-runtime.log SHA-256 ed60bd54a7e8915489fd3355b3f2639d271c4c08985870d3a089685589508036
- logs/466-amended-frozen-install.log SHA-256 4632dc36122570f4de96c2084ab57c6e5e9a813b4f1f5de7c321b49b1c7ae649
- logs/467-amended-frozen-lock.log SHA-256 6abd92ecea36f0a4ea6f8afa24a025971f29083eb8742da873936d0ee3e88b30
- logs/468-amended-typecheck.log SHA-256 a75ab1841c3e4d1221113b6867cd6d1c39cb1b5f7056cdbc26c9dd5a13b4d90d
- logs/469-amended-suite-runtime.log SHA-256 72e994efc419622c584a7aa3e601bac7d4cd6d0f26268ee88ff61ffe7e4a274d
- logs/470-amended-suite-wait.log SHA-256 0d9a6538ae23d6f52c73fb9bde3b207e08ebee2e80f3c68dce8efd7b93f1418f
- logs/472-amended-full-suite.log SHA-256 8f0deb17d4135835877a16ebb4e47031b9c877364683e9f1494a1421eef7fdaa
- logs/479-amended-test-list.log SHA-256 fa06068f66853407663322cce84cc37b6e4f67dc9b8b06ad7df550aee9ee7302
- logs/480-amended-test-comparison.log SHA-256 fa4f677a27ba416890993b6f77b74ba1b83f65ad12471e7384b6f02e4d2e631b

2226 baseline tests plus 38 added tests equals 2264 passing tests. 198 baseline files plus six added files equals 204 files. All baseline tests were present under their original full names or the eight authorized renames.

- M apps/madbridge/src/cli.ts
- A apps/madbridge/src/commands/host-facts.ts
- M apps/madbridge/src/commands/start.ts
- M apps/madbridge/src/tui/live/composition.ts
- A apps/madbridge/src/tui/live/present.tsx
- M apps/madbridge/test/cli-gate.test.ts
- M apps/madbridge/test/cli.test.ts
- A docs/verification/phase-3b-m6-build-log.md
- A docs/verification/phase-3b-m6-evidence.md
- M packages/supervisor/src/build.ts
- A scripts/phase3b/m6-evidence.ts
- M test/phase3a/architecture-phase3a.test.ts
- M test/phase3a/evidence-pipeline.test.ts
- M test/phase3a/harness-separation.test.ts
- M test/phase3b/m4-findings.test.tsx
- A test/phase3b/m6-close-active.test.ts
- A test/phase3b/m6-close-observation.ts
- A test/phase3b/m6-finding-observations.ts
- A test/phase3b/m6-findings.test.ts
- A test/phase3b/m6-host-facts.test.ts
- A test/phase3b/m6-iterator-close.test.ts
- A test/phase3b/m6-iterator-observation.ts
- A test/phase3b/m6-process.ts
- A test/phase3b/m6-start-child.ts
- A test/phase3b/m6-start-fixture.ts
- A test/phase3b/m6-start-inputs.test.ts
- A test/phase3b/m6-termination-observation.ts
- A test/phase3b/m6-termination.test.ts
- M test/phase3b/malformed-host.test.ts
- M test/phase3b/malformed-observation.ts

- logs/481-amended-diff-check.log SHA-256 9472095ff6412b3c25f7d829c14b8387e6d17194200cdff5ca1c11dd8994fc0d
- logs/482-amended-name-status.log SHA-256 cf07cc38f02bfe64a1683d44a32105da3bbd3df967389b8842988b199c9b01a4
- logs/483-amended-no-extra-modifications.log SHA-256 e0360079c8d092cf9c19003864650344f35a4c822e9a5621e8d0f75c0a7e8c36
- logs/484-amended-pinned-paths.log SHA-256 9382f357115ad4a23b21d49318fde7ae5d85ca452f55381a2c484a080844f04f
- logs/485-amended-app-additions.log SHA-256 d498069abb78cd6954ba06ea9c4c61d6d787c4d0201b767032cd947e87d55a00
- logs/486-amended-package-additions.log SHA-256 adab1b132718396f6fe7483fb2c9cda404c853245fd8745f4d0baeba0b3a0985
- logs/487-amended-modified-tests.log SHA-256 187330d6ef293cd842e360d31604ebfc93b7de1a6e973762fdff6a310e4c55ae
- logs/488-amended-existing-file-diffs.log SHA-256 7baaf4ef857e8b15744884d0e7037749a7eda063aa5a0bf73f3669d4b8d6aec4
- logs/489-amended-commit-order.log SHA-256 dd64a73e279616749b326ec5cdca3d7b86a638bca03a0a0f0dce8a94380d4f96
- logs/490-amended-composition-imports-and-calls.log SHA-256 9d0abb6c485fad1f1832591bed9c3f0cdf84d917300534f0cda57612ea999c14
- logs/491-amended-module-stand-in.log SHA-256 848b0af6f1263a4b741aee5a4914aff162489f419c321e33c443e332490aa942
- logs/492-amended-tui-timer-scan.log SHA-256 b9a1b9d079341f8a89656c1b6c20046a3b3c56203395625da7cb988c91ad49ae
- logs/493-amended-supervisor-build-imports.log SHA-256 3010104d0995f4f5630c5ca32701ac45a4f584b4cf3c48cf26654112abcf9948
- logs/494-amended-app-harness-reference-comparison.log SHA-256 d7c4529ccf4dac53d4febd9c8e08fca5e27c424ee111c7cf4dbf300fb8bdc0a3
- logs/495-amended-branch-status.log SHA-256 c504792797e98a2b098019efda53ea83785ba2adc86a766d3c2658b3e97bff5e
- logs/496-amended-untracked-files.log SHA-256 d118e66ecbc5117ee321bc1f9c5d9dfe34c40db970ee7679c937482c4959ef81
- logs/497-amended-diff-stat-and-full-diff.log SHA-256 e41cf6aa497b1afce4b61175150721933c4173d8ac576ebbd8ec3c7aada27e49
- logs/498-closure-reference-check.log SHA-256 a6112cbea382ea2ab9c46e8ffd31c3ab768fb5d445ac8faced4a1a86778fbacf
- logs/499-bounded-files-and-pin-diffs.log SHA-256 5ec99356039a4b924f066d1b7a498e9138a55e59f6868fd8f1acbda25be8a533
- logs/500-closure-timing-and-results.log SHA-256 4f335d8d11ef36eb8d7f110cc36618ab486f714fedbd86472ff1a71c4254fef0

9. Gates at the final head

The frozen install retained the same lock hash after the known mode-only restore. The compiler emitted no diagnostics. The final bare suite passed with the same test counts and baseline mapping. Both the final test inventory and commit-order comparison passed. The final commit changes only the build log. Exact summary with timings in the source log.

20:17  up 7 days, 23:14, 9 users, load averages: 1.77 2.87 2.60
Mon Dec 14 01:17:27 UTC 2026
 2264 pass
 0 fail
 29409 expect calls
Ran 2264 tests across 204 files.
Mon Dec 14 01:24:12 UTC 2026
Exit status: 0

- logs/505-final-runtime.log SHA-256 c899c6712873ba3bfde8f45f93a9f0b4cb7b174d911c71e9fce129ff8a63afac
- logs/506-final-frozen-install.log SHA-256 181fbd1084635dae187cabde0cb9a2f92e3f3ff8300af256c6db052e17ec9d8c
- logs/507-final-frozen-lock.log SHA-256 9223bda828b4b39ea63046830ffa6a046ed167cf44e59e8701824ae572434580
- logs/508-final-typecheck.log SHA-256 852bda35809978fd28f7bed9a0ef60eb31454d5a5016d01d89f0caa88b6a8667
- logs/509-final-suite-runtime.log SHA-256 5271fa112b4de933ff047ceb74ab0df5225c8ed258dd539cb2c90c6edb9ae487
- logs/510-final-suite-wait.log SHA-256 55d405aa1336f013c5c4dbbc0e8dd37d0376454c91c95f5c69426bed2d2c5042
- logs/512-final-suite.log SHA-256 fcf43369e41c4af4d4a195a51f24814e330e019975db8e6ef13dc19097b821cd
- logs/515-final-test-comparison.log SHA-256 07663d713c3368abc3881401da0856fdfb7db3fee728933c3257b601efa9d3df
- logs/516-final-commit-order.log SHA-256 957737da6092631a6873692a350eeda9abec21a1745c8babfbfc79093747aee5
- logs/517-final-stat-and-full-diff.log SHA-256 d861e4ea8c83030c71ee25703983ea22e5412a95c30a22d351fc0ca611d7b4f5

10. Final diff

 apps/madbridge/src/cli.ts                  |    2 +-
 apps/madbridge/src/commands/host-facts.ts  |   63 +
 apps/madbridge/src/commands/start.ts       |  173 +-
 apps/madbridge/src/tui/live/composition.ts |   11 +-
 apps/madbridge/src/tui/live/present.tsx    |   25 +
 apps/madbridge/test/cli-gate.test.ts       |   38 +-
 apps/madbridge/test/cli.test.ts            |   11 +-
 docs/verification/phase-3b-m6-build-log.md | 7483 ++++++++++++++++++++++++++++
 docs/verification/phase-3b-m6-evidence.md  |  139 +
 packages/supervisor/src/build.ts           |   14 +-
 scripts/phase3b/m6-evidence.ts             |   29 +
 test/phase3a/architecture-phase3a.test.ts  |  105 +-
 test/phase3a/evidence-pipeline.test.ts     |    2 +-
 test/phase3a/harness-separation.test.ts    |    2 +-
 test/phase3b/m4-findings.test.tsx          |    7 +-
 test/phase3b/m6-close-active.test.ts       |   12 +
 test/phase3b/m6-close-observation.ts       |  100 +
 test/phase3b/m6-finding-observations.ts    |  145 +
 test/phase3b/m6-findings.test.ts           |   35 +
 test/phase3b/m6-host-facts.test.ts         |   66 +
 test/phase3b/m6-iterator-close.test.ts     |   14 +
 test/phase3b/m6-iterator-observation.ts    |   55 +
 test/phase3b/m6-process.ts                 |    3 +
 test/phase3b/m6-start-child.ts             |   28 +
 test/phase3b/m6-start-fixture.ts           |   87 +
 test/phase3b/m6-start-inputs.test.ts       |   47 +
 test/phase3b/m6-termination-observation.ts |   98 +
 test/phase3b/m6-termination.test.ts        |   18 +
 test/phase3b/malformed-host.test.ts        |    4 +-
 test/phase3b/malformed-observation.ts      |   27 +-
 30 files changed, 8728 insertions(+), 115 deletions(-)

The stat and full diff of every changed file except the build log and evidence packet are in logs/517-final-stat-and-full-diff.log SHA-256 d861e4ea8c83030c71ee25703983ea22e5412a95c30a22d351fc0ca611d7b4f5. The diff may contain square brackets and is cited by SHA-256.

11. Delivery artifact hashes and attribution

- docs/verification/phase-3b-m6-build-log.md SHA-256 40ec83c6c590777a59a5d02414f917095d624a0d96b931a310af30e5e4a6316b
- docs/verification/phase-3b-m6-evidence.md SHA-256 6346f7709ea408722a8d26d865a2cfece5b98e09f42875136b840ea7d6b931e7

- pr/pr-title.txt SHA-256 a0f43d71fead45d675672bb8985a9459610c5ca12b5a7370a29a923b385da47d
- pr/pr-body.md SHA-256 82b7a6ceafb3d8a51c1689369182a438d4dbcc534507e74e673eab3b0a5c93c1
- pr/m6-report.md SHA-256 is recorded separately when this file is closed.

- logs/520-draft-prbody-attribution.log SHA-256 4d44bd0bdeba31ea3dd5bb205d178422c4a728e764fe8fdc891788100287e1f4
- logs/521-draft-branch-attribution.log SHA-256 fbc3382556cb6ec21a9b901fe7b125cfb7ded72b59289a0826756e5f5b656a13

Both attribution checks passed. The PR attribution check covers every commit of the branch.

12. Log numbers, carry-forward and deviations

- First halt report, SHA-256 3c98ae82d4b40dfe45086108152f8987542d0ddfe4b70b9b55d5199ff4bd3d59. DEC-20261212-01 supplied authority for host-facts.ts and the exact record selection rule and had the B24 item 1 check repeated.
- Second halt report, SHA-256 b599371448d1342460c39df174502751fc978283f76a1de6a64e431c40929873. Log 215 stopped at an unexplained readlink failure. The successful diagnostic in log 235 and per-step runtime audit were added by the second resume message.
- Third halt report, SHA-256 b04c4cc125622629b9ece3096ab8649d071e4b3bb58e1799f6d5345549e0f80e. Addendum 3 authorized the exact malformed-host test and observer changes, three expected assertion failures under break 2a, and the successful pre-R2 suite.
- Fourth halt report, SHA-256 0137db10134e617ed6b90418f614e921c9c68614626b8d9496776e5e5f0c1b9d. Log 436 recorded the reader-guard mismatch and ENOTCONN on unchanged pre-activation rollback. Addendum 4 B1 amended only the exact caller expectation at line 935. Its isolated test had 36 pass and 0 fail. B3 measured 0 failed runs out of 20. B6 carries the existing rollback race to the M7 act.
- DEC-20261129-01 B11 items 1 and 3 governed correction placement and the combined logged load waits. The R4 phase-literal type correction is commit 1022986a0cd9035b2c7cbcaff5076116770de9cb. Before the candidate, the R6 test fixture was corrected for the process boundary and record horizon, and the structural scan admitted exactly the existing preflight seam edge. Logs 360, 362–367, 370 and 374 record those checks.
- B11 item 4 governed the restored breaks and the recorded exclusion of the interrupted B24.1 check. The complete repeated check ran 17 existing files and identified the need for the new late-launch assertion. Break 5h covers the remaining typed errors. All 15 completed mutations reached their targets and were restored. No breaks were declined.
- B11 item 5 records the incomplete patch and shell-wrapper logs while retaining their original bytes. The frozen install mode change was restored each time. B16 extends the H3 one-bound timer ruling and the associated import and name scans. There is no new module stand-in or golden change.
- The signed fourth resume message quote has observed SHA-256 3064be8061671ce5b816120848bb3ad8ba29c166317320bf430ca6984c616576. Addendum 4 is identified by the Founder-supplied SHA-256 ae43e5da5d5429f2f7cbae6997ec8891c03a4738c210c6c9f5e5d181d4a50f8e.

No live call, production start or start test beyond runPurePreflight took place. Test inputs and storage roots were disposable, governed child processes were stand-ins, and no real key or Founder configuration folder was read. No process was listed. Probe and containment signals appear in the tests, observers and logs. Network authorization was limited to downloads by the frozen install.

Unused reserved log numbers through 521: 027, 064, 071, 078, 083, 086, 087, 088, 089, 090, 091, 092, 093, 094, 095, 096, 097, 098, 099, 100, 101, 102, 103, 104, 105, 106, 107, 108, 109, 110, 111, 112, 113, 114, 115, 116, 117, 118, 119, 120, 121, 122, 123, 124, 125, 126, 127, 128, 129, 161, 164, 167, 170, 173, 176, 179, 182, 185, 188, 191, 194, 197, 200, 203, 206, 209, 237, 265, 268, 272, 281, 287, 294, 301, 308, 314, 320, 326, 332, 354, 355, 356, 359, 369, 381, 384, 390, 402, 408, 414, 420, 426, 435, 457, 463, 471, 511.
The opening, halt reports and closing build log account for the earlier reservations. Later omitted numbers are unused second load waits where the first saw load below 2.0. The log index through 521 follows.

logs/001-governed-version.log SHA-256 615de64b49feae2b4f45792e6296d760ecdd9c37004d1cca0f93946d94fd7745
logs/002-pwd.log SHA-256 3c4ae2a16f7fc7ce416a6c23d4a5d5245f11c62f1f496fff9a0c3bde3dde4a4a
logs/003-branch.log SHA-256 24e14b4615dbcff83e4c26d244e3612450ea0543cb7e30ca7ad8a567e7841133
logs/004-head.log SHA-256 07279db802cef9faf84f69419d6eb4f2d32d84f3d1151ea97bb093d77382b6a8
logs/005-git-name.log SHA-256 e4e52332fba9de23be2ff048de22d16df8209ee388ce337bec34e9d355ead4fc
logs/006-git-email.log SHA-256 8ec2f19c159692b7c0d0002abc8066a0608f906a0d3ef5d99748d5ad1490b061
logs/007-runtime.log SHA-256 91d0afbd28eba963dd81a48dca98d7f700012ac095cb7b129557ac332a142518
logs/008-act.log SHA-256 4f649fdff6475beb2193762a2c367a857c4bec7a5de075ac06177b57f58d983a
logs/009-topology.log SHA-256 1875389747965fb52758a55684e0754120c93227cb0a48547817f02e003b73ca
logs/010-source-inventory.log SHA-256 44c8b8e1efa8a5b79b43b700500d62dabcaac4790f39f2025b43a415b0b43d06
logs/011-authority-digests.log SHA-256 37006c6889fed8e31b136a02215c4a795eaeafb4b337ad607c306291fd2a6264
logs/012-standing-rules.log SHA-256 2fb51e07629240aa8d6703653f3554160cd9a69643c61f8d10ac20b8a2e03514
logs/013-uname.log SHA-256 5b60f283662be38204adf6e80e12c123a9da4a212fc02f5b42065025348896db
logs/014-macos-version.log SHA-256 458d57efd501f509d85dde6cb6dae154dbc1181198802afff55624e2322c05e5
logs/015-macos-build.log SHA-256 832b307e7c0b0c8b07033fdab5bc017320493aa0e3258be1969ca17b5760ccb2
logs/016-node-version.log SHA-256 cffcef3339f5f67b97f9381106c2d3e2ca7f4b23a129ab970185841b7849b069
logs/017-start-scope.log SHA-256 a72221674993649ccd1c76bd721e3201b98a8a0a60b384e9e5d9d7213c88e1d9
logs/018-base-excerpts.log SHA-256 4fdc874a939d2ac66a4b2df8e509c5ef848beb7e5d15a0c80938bc8b8bc39352
logs/019-authority-signatures.log SHA-256 235bd839e466ce88d6f6e56e233233426e98a1b21763aa429372f8e07dce5713
logs/020-standing-commission.log SHA-256 4e11243c6eb2518c1454bf90ee8cd938117abe092b49f1d4fc8d984bacad5e70
logs/021-authority-signature-formats.log SHA-256 eaf9239b55ba85d1d2a96f63be728309e0001740b34a1795d0d01a567cba32d1
logs/022-baseline-install.log SHA-256 75710627a755afd2c9ee5e31ad664cc438a9cfd51d1cb6ba69090a7943737ab8
logs/023-restore-install-mode.log SHA-256 b5e82263a8906a3e40d24576de6bc1b285ab5b4c32c913f104c326617c61c577
logs/024-baseline-typecheck.log SHA-256 fb810d2be1e6fce532c248ed714edc98a935c2a255639fbcf953c7ff2044e33f
logs/025-baseline-suite-runtime.log SHA-256 abbe3a850b27ae136cb835441716ecaa2145c202c37b3001bce918ee85349b72
logs/026-baseline-wait.log SHA-256 83a96492d2956b8716858c87977789a1a143896d6a7bd62b4bde34a0a0daa6db
logs/028-baseline-suite.log SHA-256 fd71848bb9306f81c0a7db264f30ca40419ab8882e5e5a94a8c4f0410dcce0e8
logs/029-seat-authority.log SHA-256 9a3bb9ebed2124d8426d3d559ee2d1a5954b924e8a1b74753b1e8662e15b1ba4
logs/030-preflight-inputs.log SHA-256 a1d32c45d4491af24e89b35f91a6050472abf8d0c56e7bd38f806045b3d594bf
logs/031-freshness-and-guards.log SHA-256 8c85eea89ca30183a18c08c77052e0f888cb7642eb77089a063fee99ca1b35ff
logs/032-facts-shape.log SHA-256 4b1fb3f3b6f11ab510ea645b25c1e4a5a1cd03a3674905de0551d16c7dc72de0
logs/033-freshness-comparison.log SHA-256 56993c0528e8d2b40ebb82d444cb15892ff0e3d6fb047496143f212be08708b1
logs/034-h3-stand-ins.log SHA-256 cadb28edf23fd53af844e6e2eb7c6cf2aba788591033a2f9f7a5e0c3c16d0299
logs/035-harness-authority.log SHA-256 4e634116873502b706262fa169c4955876ad2d8c56ba485c5e8af2b0dc28e0bc
logs/036-correction-and-lifecycle.log SHA-256 d671690997b2ef9977aa2ad2c076c546e39a43cc94bd91f9aebdb54e66b45839
logs/037-presentation-and-escalation.log SHA-256 6ad6ce138cfce6ffd235b3cc62ee49b64c17521c68603a9196d1cc6360e59689
logs/038-phase3b-design-and-plan.log SHA-256 3f5f497522a1bb13c5f945115fd996dc38c91de7b0974147aed37980d1a75524
logs/039-authority-size-and-import-reads.log SHA-256 b32f7646fce1c21cb25928c541a3b6bab30c07067adad8adc62799a7d7ba1171
logs/040-ladder-and-arguments.log SHA-256 4409bcdaec7da6f3fdf21dc3674d9ee09b94589f1dc581bd524cc2b84e59cd20
logs/041-escalation-ack.log SHA-256 bf93aea3393d8e22996444cefb3ac5cf040f235bc80c0d60c4bd89a953d23d25
logs/042-stand-in-ack-entry.log SHA-256 c84aa78e43f88544b4646ff0aa7f7a85e68d39893d679fdf89c88dc7e56d6c7c
logs/043-host-constructor.log SHA-256 096838422076f74464989da5de1755186232431045005d081295df5d740bbb95
logs/044-authority-full.log SHA-256 a11267c61eb7543b49191f16e1b88aa248d2d64c97da988cbb849a19cfaebb0f
logs/045-existing-termination-coverage.log SHA-256 3f23386e42f9cd4418396536d3bcf89785121a699da456f03e4b2d3ed618358a
logs/046-capability-paths-and-quit.log SHA-256 1765f8fa43963a0019853a408a1b3c6878239edd2477f6ba68dd125eb6874062
logs/047-baseline-timing-observation.log SHA-256 e6a6f541f0350815b638075888384b163e13eaf30c9b3565e5a9609ddbc4f6de
logs/048-host-spike-digests.log SHA-256 37c87b11efb17286da19fe0f392e79f0c80a572af2a94bf69157e891f6e8646c
logs/049-host-observation-conventions.log SHA-256 0323330a0d1e6090819403fe03558c6b398947f2e76126ae3b50a16e7550f584
logs/050-capability-citations.log SHA-256 061b71a38ce1cae2a0d2d08fe51fa3113040ecc6bab556f9452f2d1d52920abf
logs/051-renderer-teardown.log SHA-256 8f809c481da93c24c17ef960db261820eadd17bcf4034e293514b8512f0371be
logs/052-envelope-validation.log SHA-256 1ebe571f7850f6da07a8edeb36c0fdb85b63d86ad7ea3385a171c51af9ce9461
logs/053-close-call-paths.log SHA-256 d7bbea09044dddd3a34a3eabece1528fda66ee0983fbd8d8ee2f0dcc359dd435
logs/054-final-base-excerpts.log SHA-256 dd839d5c9d4a20009fb7e3ad5f6c01fcd0a384c07e510ed62d6a0ad99a73388f
logs/055-live-close-test-files.log SHA-256 fc58edfe0e56d148385b7944484d6fa25f6b95b526925b98c4b18a2c0d21b3ef
logs/056-base-list.log SHA-256 e4c1696d3c98d65dbe549a93d89b135f707f0fe65acbee4abad0326d1c2204de
logs/057-baseline-log-digests.log SHA-256 9c0a0dba70a140a8c26da2b7e61e4777c8fe28dd8de216d1ea474dc106ff7fde
logs/058-build-log-opening.log SHA-256 1a04626c45706d0d1565b6cc9ce23d97033c28e12a8840ff1eb25154a1604413
logs/059-opening-message.log SHA-256 1aab144fa7d498a3a976e6e39ab0b9a6c4193dfba1e511471c07624ad86c4685
logs/060-opening-commit.log SHA-256 52c8f3f8fd67234b98776f39dfe75f4af8faa76ba7fcae44d1a823129be579cd
logs/061-r1-edit.log SHA-256 1a5692f8b1594fbbc3a99be8b0e51ac2dfde107acc455451e47b924d29d19121
logs/062-r1-runtime.log SHA-256 359c3918b2bc73549b82af6e40e5014f496fa469866926db3018a75fb6c00168
logs/063-r1-wait.log SHA-256 26d90a5e38cd41aab981b5ea116a5e3b30a03266b1816f27da8d423f5228706b
logs/065-r1-test.log SHA-256 972f47a5455f34f012ebef881431f927a826565b44a8af77bfd1341f4ea16036
logs/066-r1-message.log SHA-256 21f7d4a08d2ebae2c1c1d2d01622e2643c3aa5184c012f9b772157e049a005d2
logs/067-r1-commit.log SHA-256 3c34a143f1c1810b71af051184586b864a6096f9cc319dcb875279a21618493e
logs/068-break-1a-diff.log SHA-256 7498d30fa77c4aff1c09058c1c806c06bd3c2864779ac1b621279d12c78e4163
logs/069-break-1a-runtime.log SHA-256 c0a3a69feff31ddbcf4254ae529fbf42914811a1e189daea91de07e63f902ad7
logs/070-break-1a-wait.log SHA-256 7d392396e365b3ca4f6f281d52e2e4a79e2c7e4cf2a8cffb206ccf4d8f15d128
logs/072-break-1a-test.log SHA-256 30ed430202c8fcb42fac7cd4f20924cba4198bec9685688c038819b6ff796131
logs/073-break-1a-restore.log SHA-256 10115a06971af995a662342af28d7ced0f840bc6f6d915909ee9a0cd216a825e
logs/074-live-close-resolution.log SHA-256 1fd2cd6d2d8d477226412d3bcb35c3b238ced6a94534663880544d9de75d3a1f
logs/075-break-41-diff.log SHA-256 6c71a66fcddb564becc3f773a5748184f45e019b48acc4526f2440537e3e409f
logs/076-break-41-runtime.log SHA-256 5c82251861869dc5c858f20102d2e63f64a830bd55b12aaa57abaf22d9a9d647
logs/077-break-41-termination-wait.log SHA-256 5ce82d4e46ad368d4ce7675617554072649428bb9286ee23bf38ef8ed4deea93
logs/079-break-41-termination-test.log SHA-256 18dca5cbc9323deff0fda6bee6961914117fc4243d2e3f8eec93f07977df07f4
logs/080-break-41-file-inventory.log SHA-256 9e306ce234c1a6377a3f5ad5113eebf6a33836d009d3116d9e632407a1c87187
logs/081-same-shell-logging.log SHA-256 19bc675b0e7d58d73f510d592348f9d43f178fed9faf3f547250be9a9c17ca71
logs/082-break-41-founder-close-wait.log SHA-256 ed69e0da02fcf4dbf0e717e07466824a545eb1ebebc262b65b22e2d82f81b798
logs/084-break-41-founder-close-test.log SHA-256 830516b30adeda45341204e9ce9df104cb3c0f3bd05e831b7946bd244b675798
logs/085-break-41-exit-causes-wait.log SHA-256 c5a68175c4da0919df623ef6d40f8ba71b3b24e981273fc11d79a9453c0480b8
logs/130-pty-cwd-and-renderer.log SHA-256 fd32e6274703d8b879782a7521a5a01f4ee38fe7c90d6871dbdb80f8321929c0
logs/131-installation-and-registration.log SHA-256 befc6ce0dc39860d6f9c0b29dd362ec2f073afed21d03cf9d558a1b1f90acfcd
logs/132-host-branch-authority.log SHA-256 f0c4fe92ea798c3f97c58e95e7f8e96461ff7cdd90819dc84a603b79186563e6
logs/133-current-host-readers.log SHA-256 4bc0ba503a5b7aa119ee146f4d96a86e2f084da5c55329a4b49a42dad4e9e0b5
logs/134-os-branch-rule.log SHA-256 bf30bd1e77a0d095a0ea3ecfb4af116e73ab6c38ef119bee78666bc4910866e8
logs/135-linux-rule-path.log SHA-256 b86f7f6e2c9a8e7e74272aaf34032858e2ccb09c7bc5e33770e2ced0add60d20
logs/136-linux-host-scope.log SHA-256 83f19e56bd1de2b6cded21002a37d740b6d90556029b1a487470e3b1386c3611
logs/137-host-branch-conflict.log SHA-256 7312c84f8bfa40b2e0faaf23b5b3a6f64964b75586169bc5fc7426ec486b9024
logs/138-host-reader-alternatives.log SHA-256 eaeacc76d88a2701228fecb80ddd95d8ff6ebda6400a2af14f5a179cbe803d9b
logs/139-break-41-restore-and-state.log SHA-256 eab0f047366046842229eb4c7565062281a574f7b814aa3699be53fc9c1561c2
logs/140-halt-log-digests.log SHA-256 1725efefc7f80991893b6aac779e98d14413329bf109d12f32efafd48c683f75
logs/141-halt-report.log SHA-256 4e461f574f98e7f377c4c309bca9a1ec492596f60bf7790f93e0c9225251f5b2
logs/142-resume-prompt-manifest.log SHA-256 69c296312d9c6c886371a19fa589f6daf3565c8b448a7ecbbc5c65dc33fa40f3
logs/143-resume-host-facts-digest.log SHA-256 5ff6eabbc2fb1b90e91ee806beb5577a4fc2c65e584c407416c222e4b16f9652
logs/144-resume-prompt-inventory.log SHA-256 20bdf71999f83767ccf24c98153c896f938ec9cd89dc4ecc305d04d61ce33c25
logs/145-resume-codex-version.log SHA-256 29c910eac6cea81ae39b162f94b4d9dcc0fcb5a097f267ccb55e29ca3bee4bb8
logs/146-resume-head.log SHA-256 effa2b16850bd0bf7970faa744df0c62fd6544f3788c5fce6795ef49c77b2987
logs/147-resume-branch.log SHA-256 93972b74b30610d044d332ac930343561f01402bc88f0adeda18cd0e6e6c4f63
logs/148-resume-main.log SHA-256 80cac9b779ba77c678e5f199bd3026d8b04b96b2174b0fbf0eedbbe4460b5cb2
logs/149-resume-tree.log SHA-256 c4957f9ae6f19a04c90ab1d43ba27a3b39b9e66a662b5e22b6d63e3f5ce5b742
logs/150-resume-pr-inventory.log SHA-256 71d7541beedddf00b9b62ecfc2db11be6f71acd4fa528c191c2b9446f5ae3015
logs/151-resume-pr-digest.log SHA-256 0e5f64c9cf77341f5e9b504bb43400fd4a558e9701e5a7fdb99c162ab8e38848
logs/152-resume-log-inventory.log SHA-256 8bdabf7af5d2a0e3d4607cc3738ac3b7ee6146d12d48c4baa36e168aff4e46ab
logs/153-resume-log-inventory-check.log SHA-256 1bb64064b3b2452648b55a459fe2449f24cb2a6f24d5d3b2feaadd18c5946509
logs/154-resume-evidence-inventory.log SHA-256 d086cedbb51a9524da8dafebeb67e06af63e06186192bafd12d760200b500247
logs/155-resume-runtime.log SHA-256 bac8b5bb56f5297c6c70baba527ac97b2b8ba172bc9746103488bfd171005a34
logs/156-preserve-first-halt-report.log SHA-256 23d0325bc9bd88890a0bbe15ccbd35fa03e904156707386c9ea1b3e51347cb04
logs/157-host-facts-act.log SHA-256 4e5b6727c2ad119b1900f4922139eab6bef76161dde2ddaf1d65504f74612f9a
logs/158-repeat-break-41-diff.log SHA-256 6579d7c198b8fcb74e9d59bc1b216db26b9ecb490082e4f5481547dee2d0c6cd
logs/159-repeat-break-41-runtime.log SHA-256 96a3b8aff7206e33289a86509d1a3dafa516c1a0122d8fe98730dd2d0d80d355
logs/160-repeat-41-termination-wait.log SHA-256 3cb85b3bf84c6bb82b88d2e25b2245d0c1de2feaf3d130474423671e325fec23
logs/162-repeat-41-termination-test.log SHA-256 49c98ce9de2071b2ee0ea89b6b3b6a0f240fb74e762a0552286958d3624a0517
logs/163-repeat-41-founder-close-wait.log SHA-256 873336f10d878365a36f318da1986f26d663d0008b835896ef6f63c9ca268f81
logs/165-repeat-41-founder-close-test.log SHA-256 79edc13bf3c3abf0fd6c5d226f8d1f589794213702f96dd6efd54fecd318f61b
logs/166-repeat-41-exit-causes-wait.log SHA-256 873336f10d878365a36f318da1986f26d663d0008b835896ef6f63c9ca268f81
logs/168-repeat-41-exit-causes-test.log SHA-256 6e0d0f3e4746e4b7ece88d9e63fd4b00ff8f3fb772763b4fcb4012416f63ecad
logs/169-repeat-41-live-port-wait.log SHA-256 18548ca827a3f4180b91c33758c486be8b359bb1223412448786882e463c91ef
logs/171-repeat-41-live-port-test.log SHA-256 0e50316c371af6be0cf23c1baf3a2983bf8c0e47fdabd77a355443c0e29c9a08
logs/172-repeat-41-child-end-wait.log SHA-256 18548ca827a3f4180b91c33758c486be8b359bb1223412448786882e463c91ef
logs/174-repeat-41-child-end-test.log SHA-256 d67441f5c300bc6ffcb3f71a27ef7f56c42fd6bd55be0fa88581a6200285b26b
logs/175-repeat-41-composition-wait.log SHA-256 222ab6bc351408e1dcfc830a6fa85f9ea73b1f82e54a4c5392b34b58a7964f0d
logs/177-repeat-41-composition-test.log SHA-256 83f597308e887f3c24e22eadf6da7f6199a0eb4dea913219aae31480cbbbb4d4
logs/178-repeat-41-dispatch-wait.log SHA-256 c2a2728634ee05b85ce9cdc9951943b4ff549d88346db839e97da88eb12123d3
logs/180-repeat-41-dispatch-test.log SHA-256 5b6e22ecb48cce9b7bda4c42c31b00a43d41db1fe3da7f62cab2b005de6ad955
logs/181-repeat-41-pty-terminate-wait.log SHA-256 6757a1b00050b2eb967ee03753371a9759b901a18e21d637a0245876a2f78d1f
logs/183-repeat-41-pty-terminate-test.log SHA-256 3b329b37df125083e5cfe6450db7938ab2692a4800d272dfd7c33a6317f8eb50
logs/184-repeat-41-controls-wait.log SHA-256 dc73bd8940749165a7c87f04819ef2cc73db2951cd8df607df37b89f61f76817
logs/186-repeat-41-controls-test.log SHA-256 c3a4ad9df2cf62d509e39af1b4751bb59ef39202cdeff9e22c8581ab95ca9808
logs/187-repeat-41-findings-wait.log SHA-256 dc73bd8940749165a7c87f04819ef2cc73db2951cd8df607df37b89f61f76817
logs/189-repeat-41-findings-test.log SHA-256 a4829ffa7f36c0f681e6d070b7defd302a44701fe22a7b456370e5d8f868095f
logs/190-repeat-41-identity-wait.log SHA-256 1a43913b6c3a3cfa9a32583080a75c596360831e4ba75d5c0f22222c843ec738
logs/192-repeat-41-identity-test.log SHA-256 19daad277791d365acd97a5b277ec7d4683087cede413213ed2131cab46e3d4a
logs/193-repeat-41-results-wait.log SHA-256 1a43913b6c3a3cfa9a32583080a75c596360831e4ba75d5c0f22222c843ec738
logs/195-repeat-41-results-test.log SHA-256 f8473962e4e952e3704008e1625152671b5c015aaa60e923aef2aae86e115327
logs/196-repeat-41-malformed-wait.log SHA-256 cb921ac3cd452f3cf8d57131413f715eef423ffb0c3ead2aea4ba9e86dc0d49c
logs/198-repeat-41-malformed-test.log SHA-256 90102bdab6a4bcb5b2784d3bffe57ad05ff5e106c9e880c256379f1c8981e166
logs/199-repeat-41-producer-wait.log SHA-256 cb921ac3cd452f3cf8d57131413f715eef423ffb0c3ead2aea4ba9e86dc0d49c
logs/201-repeat-41-producer-test.log SHA-256 c8c99626cf0dc132440b866dd1a3c514ebd8b0644fe21cb428685ea72327e896
logs/202-repeat-41-frames-wait.log SHA-256 26224efb8b2ed1102c7e4c49f806cc7658a6b9ea87cc79edb091e385412fd2dc
logs/204-repeat-41-frames-test.log SHA-256 bb07036bf4d3516bb3138a827a097628b7f827d2685aa9fb60d2f0dc95beec88
logs/205-repeat-41-separation-wait.log SHA-256 9cc5a6e382e0e6e3f4bd3d5e5fa077314bad48b2d393a4e96b8511adaa870674
logs/207-repeat-41-separation-test.log SHA-256 f69259b5e49c09fac759df1d728207becde2b923df2c5334740f77915489c557
logs/208-repeat-41-usable-input-wait.log SHA-256 9cc5a6e382e0e6e3f4bd3d5e5fa077314bad48b2d393a4e96b8511adaa870674
logs/210-repeat-41-usable-input-test.log SHA-256 e36f394d268c0511ff74fd57eff5a45db86b0cf2e35e5dcf1dd6f20d8b5e69c1
logs/211-repeat-break-41-restore.log SHA-256 2c2b3f56abef24db6413ced7a3e28d0e54a419878744d980b4080db40293d6a7
logs/212-malformed-host-compatibility.log SHA-256 06e63787964471e583d8a07ba461f7f5014474f8526555a0ad3d85249e48c53f
logs/213-malformed-stream-propagation.log SHA-256 9f40f4f5a405229cbae9f51121b8632e2fc6dda4f9bc7ec737819e1ceca71247
logs/214-r2-edit.log SHA-256 dc01a34dae0ba0fd0d4f0644957e8f5ce2e55c500c2f0bc00e321d5a40710e18
logs/215-r2-runtime.log SHA-256 42c6c303f6e266962bd6f658229fdd6d385f2fa90856d034de0580b076a427e2
logs/216-runtime-entry-inspection.log SHA-256 0ff1a41c4ff4c7831d47172383a44373aabec21962ec87961f57d358307f2bdf
logs/217-readlink-diagnosis.log SHA-256 5951981d09a3fd14826ccb16a18b7e29b4ffd03b2b4186f283a4c49b970c340e
logs/218-second-halt-state.log SHA-256 1358a80d15ececf7d71b8799c380cb004c0c9fae4ee747d6c6b91a448f6664f3
logs/219-second-halt-report.log SHA-256 ad2377e3dff4c80f853d4a824b5e20255a34f0960618b39ec3a3b50c50f735c9
logs/220-resume-prompt-manifest.log SHA-256 9b5cd99b4e33479e08b73bdd821c418ef1edf4bef78da3661edd574e330d20e9
logs/221-resume-host-facts-digest.log SHA-256 0570a4b44f9039fededaf94182dfe236ea520bc8aa9426f5bbb53c305997366b
logs/222-resume-prompt-inventory.log SHA-256 6b45f8d67800ed2fb48d7da9a385231c84edf07c792f119d64c93fb558b1c03b
logs/223-resume-version.log SHA-256 87923611f34c74b251ac6a698e4bc39328c0eccfc27b314705013437b2843927
logs/224-resume-head.log SHA-256 a761cba82b5db2166a7a021d92bc0dabcda675465778502fedf73f05a077c551
logs/225-resume-branch.log SHA-256 4681ec2f573cbfbf63229ee0a61c46bee3ff827e60807ccff8976d6c27474ae4
logs/226-resume-main.log SHA-256 f8121bf125eac878c32e827e3fc1d51d740bea714c5e47033c0e2e334d50d6f6
logs/227-resume-stash.log SHA-256 77bc4bdee858b95481a693a2fd3be9e15baa5cf403ba64827e52a8708f94fbab
logs/228-resume-worktree.log SHA-256 b49dfb393a3ef487f0c18e769f5089b74feaa9095f9357e9c168313fb309653f
logs/229-resume-worktree-digests.log SHA-256 af188375b4c6b3a3fb738f83771122a9dc3e3a586e83183f2043f0ce9e91054c
logs/230-resume-pr-inventory.log SHA-256 1ab04c905ce5b0045cdfa98e5c61ef7078c7709493aa9c1636e777fa3d979fd1
logs/231-resume-pr-digests.log SHA-256 e57638d00004464727ba98273100ed5eebc13279952428ad9ecab0866f117fac
logs/232-resume-log-inventory.log SHA-256 7e374d645aa65edc90a8ff31cf54ea8365d88f4e6ecb1cda639df27ef6ba1a54
logs/233-resume-evidence-inventory.log SHA-256 8e35173a92bfbdc4ec421c59449e1e57272b6d588315d09478dfb1abed577554
logs/234-preserve-second-halt-report.log SHA-256 8e629d80ceff5dde382aee65452b53ac2750d5bd0266c34b0f9cdb253d224890
logs/235-resume-runtime-diagnostic.log SHA-256 1cc0fafce2a0789aa41cdfec46a044884654655263d42694f5d8601322f0f292
logs/236-r2-wait.log SHA-256 72cbf58fb9f59d0c45135ad2da89449a191dd2e5df8b77af6e892b2fc59368f8
logs/238-r2-and-malformed-host-test.log SHA-256 83924cc92fb2082f6006da7e8fa1dfec184293d407eb3f09e4da55278af47129
logs/239-r2-source-trace.log SHA-256 b77efab1cd31e03a5a6c29ecc365af3beaf0c33331566a0b6c68ee629b35e5c4
logs/240-third-halt-state.log SHA-256 ab62e4685b0555b45ab1e4f03bc0a94bb41b74249db1907fbbbbfb0c8ffb960a
logs/241-third-halt-report.log SHA-256 620adb6bb4f588c3aba14c446c82c26a6c200621ff9b731210d8b219280bf950
logs/242-resume-prompt-manifest.log SHA-256 a0e8713c8c8e694190ba65093b37d0227ffc19597d97bb5f4c386e878762471d
logs/243-resume-host-facts-digest.log SHA-256 3b482036cfee2dd78e9ddd1ced40c09f6cc24f3361a6ffd1750a503ff67b3bad
logs/244-resume-prompt-inventory.log SHA-256 acdbfa74783aa6b2f8c3b2101a6c50f69ac31d67f03a1984e40a36a62d2b5818
logs/245-resume-version.log SHA-256 a7138c43593e97c80e41d6af3a2442fa7fff979849a8c000918d065bb5f8bd66
logs/246-resume-head.log SHA-256 6773ab995a10f71fe67423f4308e2bd7024823daba77d50a006ce1524fca719b
logs/247-resume-branch.log SHA-256 58decf6ddf5f5d28d72cfb03eac4a44c2275466bd39faf7a8cf9284b8a6a0487
logs/248-resume-main.log SHA-256 11f0ab442b32cb4ca679d1f0b27878c2b2133c75cc14bce2ae10efbc11398564
logs/249-resume-stash.log SHA-256 ec8561d3239f06d515c5f9fb1a1d10dd97cba984f2b378ad8594b888a6153740
logs/250-resume-worktree.log SHA-256 10cb0dc64ce516b0be7a97850459e2069faac955f6052d6f00c0b7c7aba191d0
logs/251-resume-worktree-digests.log SHA-256 2b80140748fd9f0c76484d7d2a0877ea5b6cc0790b066ecdef6db90333f98ed4
logs/252-resume-pr-inventory.log SHA-256 43fcd6b3fdeaadd8a114f1ffa859e44e3f4da20afca8ceddf221d1a98bf3a889
logs/253-resume-pr-digests.log SHA-256 bc3b7a4acf4ec71c3de5840c18576c25dfc1703fe4275b10c9f5c04b0af8e8c9
logs/254-resume-log-inventory.log SHA-256 3cc08422096ac24d0685f911781cca13844f414115382a2b7571d3c1880f2ba5
logs/255-resume-evidence.log SHA-256 5294213d3914f077ce8b2852c7b5f53a3f8a4fdeda05857689ce5370b51083b9
logs/256-resume-runtime.log SHA-256 bc82920a2e1b46f9336308b87600d917f92372c6dd838c71b705c78dbc692a89
logs/257-preserve-third-halt-report.log SHA-256 2af41bdbba8acf84f36249d462ca10afe7b83cc0cb85955770019aa59c2f00ca
logs/258-close-observation-trace.log SHA-256 ee4fc70410c37333135e8bfb2041e447f451e6e56068bfe3471a7a92707279b2
logs/259-interruption-dispatch.log SHA-256 62c3deb7af54c8fa98543ca9f301c2cf6da7f3c44b20b8ad70a31d4a5a229d07
logs/260-close-observation-identity.log SHA-256 8f8db0e3478c279d8095ea2e4574c2af7d3804fcbcbd640e00cadc7e96ba60bc
logs/261-addendum-3-task-detail.log SHA-256 86c6a9e3856556bb5b1a5bf3e68baa33138e111c167c53f66b224d6c30acc04a
logs/262-addendum-3-diff.log SHA-256 6cd2e37c8d86b00302eb025309236fc8ec9deda869b908e93fa9ece8b46132ac
logs/263-addendum-3-diff.log SHA-256 e3582044e5c3c0fa13b13d65a6c415c9d4d0844524278eba334cf23d4f0282d0
logs/264-r2-changed-wait.log SHA-256 630ab68351b3933296dc313db841522c54c4663ad7b1150ad31adbef79bb1c1b
logs/266-r2-changed-tests.log SHA-256 c53032fd6da6e31e01e713b1cc2c240cceff6de3fc7deebd40debbe15453dd65
logs/267-r2-revised-wait.log SHA-256 e46806306c46aa7eaaf015a0caa1cb731e581950442622051fb94c353d910d47
logs/269-r2-changed-tests.log SHA-256 f65896f224e28a14ba5b8b1fb76125a8e29be3604a14cf9326d8a61309f292d0
logs/270-addendum-3-suite-runtime.log SHA-256 ff8e9add51732c1535310fc7b11d3999845fdc0aa0f8e1167d1724409845ffc8
logs/271-addendum-3-suite-wait.log SHA-256 b896ba5057ad790867505bd886fc404d3b107e3db20f1d22d88acc414ccbd49b
logs/273-addendum-3-suite.log SHA-256 a30822d2144eaffcef6402c5df419d8a362f5a7683b9075ff94e5903510b1d3f
logs/274-r2-commit-message.log SHA-256 30e4ec5c77b118ca2a62d978fc68a305dc7b0cf6257b95e01c814824eb46036f
logs/275-pty-refusal-design.log SHA-256 d330d5f6b60cabecbf77d9676e87e71561424a85391753a1c29192387393e7d2
logs/276-r2-suite-interim.log SHA-256 dc1d0e5136fcfed8adb305e1aeb9275eb56551bc304defb2c6d1e8d6f7c137c1
logs/277-r2-commit.log SHA-256 d12acdadd5000fd0a87b35a000b73e16d86c602394a884c064d988042c7adce8
logs/278-break-2a-diff.log SHA-256 b4cd6041b159e6f369a46f1705d8b899ae8c204f891239f2d804986bed0755d3
logs/279-break-2a-runtime.log SHA-256 636422e9904a39ef125ecccb45a61f0a3e2dd0a4c20d34dc2be192037511cae8
logs/280-break-2a-wait.log SHA-256 c4544d962653fd3fb87e26504fbf8e4955b948fc29d17d156c543b963ed7f4a6
logs/282-break-2a-test.log SHA-256 26fb5d9659280908b9a312c967d0b7028d107f638f9f024d0ac2222a3f8debee
logs/283-break-2a-restore.log SHA-256 7d9cf4a694c38c4cbe91acca4a0c4196468d1318cbdabe145aa901c63293d12a
logs/284-r3-edit.log SHA-256 0f55aac20f94b49eb763352733c1af4f4b87d9254fedb95608ad7e32317fff3c
logs/285-r3-runtime.log SHA-256 3f2680a89e05d38d5710040fde5d38509a813e20bfc8684788f15d60ec2ecdc4
logs/286-r3-wait.log SHA-256 9878407a906afa8cc9430f648cf1d23d40ce60c68917d6c4f156f2b88bb76744
logs/288-r3-test.log SHA-256 ccc4cbc16d163c4245c020716b7b2003b826328d1149e931f8a46803c831af15
logs/289-r3-message.log SHA-256 9e54e3d9a619c5dee5725b293f6e3f5cf57b80ba8dd6e50f0faa191f88b069e8
logs/290-r3-commit.log SHA-256 81cce066589a4f026ba045201e422b368a3d28a6b2985ca2428eb53d88bc044e
logs/291-break-3a-diff.log SHA-256 3198bc59a7e0c1af7cb42f64625810e9ddfc785816726322fd01800d545c9e7e
logs/292-break-3a-runtime.log SHA-256 45da20f18949577bd598488604e47ca3c21c65beb8f0016a856910ad8ff247db
logs/293-break-3a-wait.log SHA-256 27f4e0d5669b54344fcfdcff0bd8a1bae16b2c8d74d0b34f94a32769800552a4
logs/295-break-3a-test.log SHA-256 1cb8bed9fe2e94d8e9d00b4bb64fc5962229a8178cd5c9d3e33c7657ebb16959
logs/296-break-3a-restore.log SHA-256 31b1ae90339fe47e2e855c74a62fc8a7eec4677324ee5a4333196e1fcac21cbf
logs/297-r4-edit.log SHA-256 cba4da0d5b119e34569e0f7db7cbaa80616167f78ded1850fbaa341fbc287222
logs/298-r4-edit.log SHA-256 ff133879e381313c0f2d952c3bdda96e9196de9d8a3992821d9ec0fe8a4891e2
logs/299-r4-runtime.log SHA-256 b9b61bcc716deaa57e9baf0027015f4ea1b1afcfc306c595459fdb0d01655cff
logs/300-r4-wait.log SHA-256 e7a2746abecf6548cfe27a59b9896103c9e40022cedcabc7ee4ca7d4a5cbef77
logs/302-r4-tests.log SHA-256 c3bbefe5ab84e73c530d2983b51a99a55ffeabf77da99aef2e0d197e37b55094
logs/303-r4-message.log SHA-256 649dc7c4d9f0f937d616abc5cf1654a8f9b378dcb1cba79d1f67f18cfa058b09
logs/304-r4-commit.log SHA-256 ceb703abdaf55326b130e7a0a3b54082f3723bf489bcd18f9a18e30b44bf4f27
logs/305-r4-break-41-diff.log SHA-256 39fad9cc534dd2d929a7c9343b9def29f9527a3365b39067581abe752658d08f
logs/306-r4-break-41-runtime.log SHA-256 ae83230d6851042decd3c0a96e78b6f15dbe8827f13b43c92db67660e2010db6
logs/307-r4-break-41-wait.log SHA-256 8c5a39f59ec862888316cd663340fba3d8e895c794013183b544a7328abba64b
logs/309-r4-break-41-test.log SHA-256 91d9857bd38f0065141a7a5708ac5f1feedcdfd0738a14d292d0df55b5def605
logs/310-r4-break-41-restore.log SHA-256 c5068ed746f73bb3b52b7813762c91cf886bb98520cd0fcfefbe8e15c219c3ec
logs/311-r4-break-42-diff.log SHA-256 1d4e01ddb0549115d83f988a4a0bd42a4b3b56f8acefc1f9c83a0b284c7df895
logs/312-r4-break-42-runtime.log SHA-256 9cd3f59f38d7fbd533ecce7856e04bfa31839e99632b51287701397795c8f769
logs/313-r4-break-42-wait.log SHA-256 9f819d1819ab3a8d24f4cdc3658395239660272342e9285419fe103f1224c225
logs/315-r4-break-42-test.log SHA-256 aa19830a46f2d757fc8c2394fb482afc3ce788729e2ce9081faa69baffaeef7e
logs/316-r4-break-42-restore.log SHA-256 88e52cc2c0e3e5d1c3b96d3d874c831cd587db67969d296bfccadfab3569446e
logs/317-r4-break-43-diff.log SHA-256 3019429efdc10cde7d65de5f14dc112149d79fb066789dc3dafcb905d683125e
logs/318-r4-break-43-runtime.log SHA-256 1b5c4735072751a31d0c08273b0c74e431b2c0b47d6119bdd9e57e273ed4f75b
logs/319-r4-break-43-wait.log SHA-256 7dc2a85b8a79e427e80bb7851e3ab491a4f32dd639dfbd4c742efcf39e3f1de7
logs/321-r4-break-43-test.log SHA-256 7ff1bf0ec9eeb530664b8e628ff0168745a1da7e4b165ac72bce625608d3a336
logs/322-r4-break-43-restore.log SHA-256 a9c8a0efefb9036cec72c463f32a894fd5db917a5978b48173988f39e9fe4a42
logs/323-r4-break-44-diff.log SHA-256 497fb5b832a88500107b5fa15e5a41bd871da2f99727adca250080a201097fba
logs/324-r4-break-44-runtime.log SHA-256 92d8f61a3717281262d095eba529151ac80449f63f2e548eb4133400c186c41f
logs/325-r4-break-44-wait.log SHA-256 e552e678e61af3ddc4a2b4db5b17e3e43cc8e32e4db9fc58a7bd9f9231491c28
logs/327-r4-break-44-test.log SHA-256 ab618cbca9d9da91efe4eeceb3b9991c161eba7748ac3129c100af66d865668d
logs/328-r4-break-44-restore.log SHA-256 70063755cdcee52b67f20d27b3613b57ce94a306d8db7eca9d444386332d8f24
logs/329-r5-script.log SHA-256 a35ffbcf3ae67051e099b900bd01e0e7dc809822984df0294a158d195c7649c1
logs/330-r5-runtime.log SHA-256 3eb9186176470b69ca7cd5e40fab684272e8359a16545c126e8dabeb2a1ea91e
logs/331-r5-wait.log SHA-256 2ed8fe2c8ddd5b1a0e6cffa91f74b9f9b3599b985bff755f312c422b48cecdc7
logs/333-r5-evidence-run.log SHA-256 a7fd1ccb172312720512f6d28d8def05a11a57a893e843348152ea514cba12a3
logs/334-r5-transcripts.log SHA-256 349109fc321282fabe838b72541270ac2f7199430490dcb20f244c3b9d83984d
logs/335-r5-packet.log SHA-256 e0e9a5f20e18ecfc79e7dc7f81ebebdd09de5f3a810521a2a251190f6af902c1
logs/336-r5-message.log SHA-256 1d36bb701538d504fc2aa53e7790e2c89eb82e565475e02e0e4baf2d832d2095
logs/337-r5-commit.log SHA-256 bd5cbb8037630f233b15d10203c52f3c47588b5f36dc8fba5859f9c0c35ac9bd
logs/338-r6-interfaces.log SHA-256 9e4d919181aaa5cd15c09499337289c9b60977ac6523ff7d4f4ed24ace67855b
logs/339-r5-verification.log SHA-256 cc424d8d3e2fc23965ac402c8cc130a533894eacc205d00c5c6617a322fc32ba
logs/340-r6-interface-read.log SHA-256 6a6aae702178dd78ea8c02abfd3a6d3c6d312d971cd140466a6842c03850b06d
logs/341-r6-integration.log SHA-256 6faaee521c3a0e31879047c3ac76737d8489c3c73598476b4666766afc9516d3
logs/342-r6-tests-read.log SHA-256 26fbacea67bc52a18ea347df6e711934b0ce60147ce6ca92c943576fbcab4723
logs/343-r6-fixtures.log SHA-256 ab535072200bc3cf6ea5dc05b9cfbcf19dc6517b4bc301fb4053e8d213940618
logs/344-r6-contract.log SHA-256 19fd160ee22f43e003ccb2488d546ef10b230d49744ca9949d33101c0ecc96be
logs/345-r6-record-renderer.log SHA-256 c5bdad47e4df829c3eb4b5d8edbaa4029e36c17654b4b645d020898074f1424b
logs/346-r6-task-detail.log SHA-256 22e6623ff0a4630c4e855845144e83f5551b58b2cae571f17de8386b7fd4c87c
logs/347-r6-presenter-api.log SHA-256 112fafc760a55a7cdeeb7524e8869954d3da839249a553322cc9757f87154753
logs/348-r6-production-edit.log SHA-256 0e9b8f5a8e8121a2f15c79412d6c2a377bff5463cfe1d3afde5332c14639d5db
logs/349-r6-offline-tests.log SHA-256 f20ee4a4a3afd3f96cce592cac9f7950a1d7cb372c4726dd5bb8fda4e52f2917
logs/350-r6-import-audit.log SHA-256 ea2b1c48d8a23b50cdac8046cc7801b9536190887af6541c6b0e28e0db766c5f
logs/351-r6-gate-test-updates.log SHA-256 d9307d7c9637a951f67460fa5abb97eae0de5f4673d4bee70d170ffcb55ad840
logs/352-r6-run-pattern.log SHA-256 3cd9f0f2136437188583539e85f4a0e97321bc6b8bebad04e53547ed1b430612
logs/353-r6-runtime.log SHA-256 752cf4672f0b5a9543dd3975f3d7599ba0dab3a5073711437326a29bc9547236
logs/357-r6-wrapper-correction.log SHA-256 71c37f7f302193bd9deafd458efce6e23e1398a8220c16e5c34cefe9dd89eb5a
logs/358-r6-targeted-wait.log SHA-256 a882359b11ff472a2a5a9a838bc0d43c5cfc1cff6cd8a5746fe4f7079f5f84d8
logs/360-r6-targeted.log SHA-256 27f656cf5853adf3407012900553bd69477aac9f0dcfe83fa72f3213c1027cbb
logs/361-r6-citations.log SHA-256 f6bfd0edd8cf4f7dba251ddb1bbff374a935300e2afc93c6472fb60f36d03e10
logs/362-r6-test-corrections.log SHA-256 2e4d1c0da5ed8859367f636c5fa6510ec42d9e4ad5979bcf1e6d2dcf7960bdad
logs/363-r6-typecheck.log SHA-256 3c65ddb90b0b16ed4c1d13e9083bbdfcc1c8c8eefbfbbda6576c7dd1b62de294
logs/364-r6-type-correction-scope.log SHA-256 5b933e1f43bb95fae21cb1e115409283c66adeaf3c837532b4fa7e5447a95a18
logs/365-type-corrections.log SHA-256 4af1fd04a7c7cdf537916783e6eb6c9cff6121aa5bd344f02019b48f08314160
logs/366-r4-correction-message.log SHA-256 4ff4ed0908886657ea4a06f7ff0801ab71c94429194f0fcebc5b5c76863e16c7
logs/367-r4-correction-commit.log SHA-256 4e486bb9c8992a41816a36686f04a07ef403722d1a18d439a6ada53c47f704c6
logs/368-r6-retest-wait.log SHA-256 011478b28be808e5f8149167490b68ceb397f8124a2b079a620c651f4173a85a
logs/370-r6-targeted-retest.log SHA-256 55ec06266cc2608997a0443b7c399871a2dd6285bc0f2b71417431fa43fa0473
logs/371-candidate-citations.log SHA-256 6f0b63d4a2f10cfe43988b7d52a735490979567034c96d518a72ef5452e1d160
logs/372-candidate-evidence-paths.log SHA-256 634c90dca9426239b076b5947e19284f3102a4ba0b5e3072570d740de11644c8
logs/373-candidate-report-hashes.log SHA-256 d8ebc098d92f0fc5e98e154ba9be6fdd6761108b21f2175a8bf78f92c4871e37
logs/374-r6-typecheck-corrected.log SHA-256 8b56032e6f183b56055772bc2911bbb09aee102099c9ee64b95f5ef5bd5ba401
logs/375-r6-candidate-message.log SHA-256 b12f1b9dd6bd6cab78b7f5e2d8e973da2be5abe7102e0169dfacc65c10d4422b
logs/376-r6-candidate-message-verified.log SHA-256 f47abd5389b1a64e56313e0b92fa85a8b869ccc642ef9768762a32d15e49a75c
logs/377-r6-candidate-commit.log SHA-256 7ff7e88f25e5f09114a1ba602df549f648d72484caf965d16f6bf5e358ca59f9
logs/378-break-5a-diff.log SHA-256 bd846e84c6e98b963ec835ffd2b6c980a5ff9ff1db4f939437ffdc29cf3726f7
logs/379-break-5a-runtime.log SHA-256 274a9e46f81c2b544ae4f9ad7f079df6a3fe0ea9cac323074c75c0e469970812
logs/380-break-5a-architecture-wait.log SHA-256 a4188d2a4214c79c9f5f3db274680606a408f69976ac59e24d6afd361a47652b
logs/382-break-5a-architecture.log SHA-256 184a46b4ee31cca0c367886d5d97c4493a4b30b12b7747329500f42b3f615867
logs/383-break-5a-m4-wait.log SHA-256 1d8c7ab16e07bea2be0f6b97f3e8b32fe96a391bef9bbe116fc78f26447069bc
logs/385-break-5a-m4.log SHA-256 3d87a38dd9e5d338f65ca533eb04bbd670fdf661bfd74962214b24825dd92dc1
logs/386-break-5a-restore.log SHA-256 27101ef6831c782356c0aef49fc42474f91edc6ee15ee32c3cd80992f626fea5
logs/387-break-5b-diff.log SHA-256 5a3e32d9a49d94b4786458d55779635916c1ab7b9b3b87b40101084a3a54b163
logs/388-break-5b-runtime.log SHA-256 dd7d7ffb2012304a82c13521aaa362457dc731e1219eae06eab2b41d2a860981
logs/389-break-5b-wait.log SHA-256 0a27c912f372fce4bedf61d74f7a1c27ad52fd93eed3f3679d350cfb55164df1
logs/391-break-5b-test.log SHA-256 fc085a2b67ba07d1e7f528b68bcbe5e3d5b16c163b5498c3a7617902c8a21187
logs/392-break-5b-restore.log SHA-256 54bdd6a1d6ca7807836015bff15f3a8de0af77267a6e290d9dec20843a692923
logs/393-break-5c-diff.log SHA-256 0bcbef10e18c044e5395d993c52e3a16befb83faee377159f3f11a97c8bbcb9a
logs/394-break-5c-runtime.log SHA-256 823dc637dbf8ad6a7ac90c40657ae91767e2e199ba0aedab491bfcc52bbd40e6
logs/395-break-5c-wait.log SHA-256 04d0a1d225eb954dd85aa05af9d4051789c7aa0d816ec9c780a1f41c0b026c82
logs/396-break-5c-wait-2.log SHA-256 12169e2f8c356923c2cfcd2361ace565394155d0b2ac8481b1098f437ca861b5
logs/397-break-5c-test.log SHA-256 7f05421b34c0172d6b880dc73a0987ecd42aefe0bdc7436cf26d2b8e8e707f53
logs/398-break-5c-restore.log SHA-256 d6bc26e429ebf2cb7a0567ebcae112b8abbb079d404598795eba38a9751dc6e8
logs/399-break-5d-diff.log SHA-256 5ed1fd082011dda01f76af2e36616f8ffe9a6fee6e396381e96daf524330542a
logs/400-break-5d-runtime.log SHA-256 7f066b571ab98ddfbd13081e5df97ca31801e07875b58655a0350e22752cfe6d
logs/401-break-5d-wait.log SHA-256 fbf9c03f9a0af7bf3f1f0cac9422ef3bc7567c0aed5c405a7df27fefe1f88cc3
logs/403-break-5d-test.log SHA-256 c9ca01c22c1a68b801c475e858f170b883c889bd27e3e2fe6f03d8cc2055a6a4
logs/404-break-5d-restore.log SHA-256 c55db6a7da8b290da0e8786a2bd2cf2c2ebad8aac7afe070dd21b60f880e5a83
logs/405-break-5e-diff.log SHA-256 80bcebd571e3a0f359ee03c52eb2de587bce032033960f78eefdc3f9d8cd6feb
logs/406-break-5e-runtime.log SHA-256 79d9e1fef1762e3d70e2d42bd50d8810ccc068ba53c1a1cfff0a0fadada74a98
logs/407-break-5e-wait.log SHA-256 63a86a4f9ea843657fc5e9098f26436203df277f92a25b06c475e0860008ebe7
logs/409-break-5e-test.log SHA-256 bb6e4cf606720da8fe9a7249b4b8fdb7b6ddc923ed5fe9f2962544feae4dd079
logs/410-break-5e-restore.log SHA-256 43ae5bad647db4e0892a566415ac4f8df0759649245cd862c68c5281e97cb81f
logs/411-break-5f-diff.log SHA-256 5bc2ca07a22e0dafce8945b3921ceec1cf6e13f2f00ca99d8bb1416fb6442efb
logs/412-break-5f-runtime.log SHA-256 e75e361c1f45aa6fb608eebc410fc6ffe3b35c52ebc6d9fedac68f960b0f4268
logs/413-break-5f-wait.log SHA-256 63a86a4f9ea843657fc5e9098f26436203df277f92a25b06c475e0860008ebe7
logs/415-break-5f-test.log SHA-256 00017a01f5ffa4c41a79e4a720cc0a86a18d37ec3e90ecc737e1e7841e48655d
logs/416-break-5f-restore.log SHA-256 5cb3d45563576c1b1bdee20a1c712c6c096e918452094beee90ba44733070d95
logs/417-break-5g-diff.log SHA-256 319012851c9c61bf1ed5230518770e7693247f2aca7fd6fdbddca13a5cfb8b9c
logs/418-break-5g-runtime.log SHA-256 ac7bdb4e4a96214baf2f983d3a504782445f2b9a4b9d9d171bc5e94e44080d1e
logs/419-break-5g-wait.log SHA-256 a08afd1ee13124ec1fbcb73e14b99b8ee3466f36681c74c42b10a2f37dac4b48
logs/421-break-5g-test.log SHA-256 669da6c50cde67efd6434007fc087d50727f8e3ee529c37db62c9ffc85df40dd
logs/422-break-5g-restore.log SHA-256 0d70dd0918d8ec5f5f3e10b758f9b85be29ae27fe2ac17c8a7fd1ac150f16d24
logs/423-break-5h-diff.log SHA-256 59c737521d14a2ba5e069f0879e0e24f10c55286abc5d03b935abaa32d82898f
logs/424-break-5h-runtime.log SHA-256 828b030b699d1b1a6204179c77d615ca92e31474ec19c424fddd1ff5bedfedbf
logs/425-break-5h-wait.log SHA-256 6d1f1f501094087f4beba943817bfa72eb1cf207f9816d95dbb2b76c1239ef1c
logs/427-break-5h-test.log SHA-256 bdca99f1f8291f5eafa558da7414139177fee31ca51b91e1936e55f6d0fb00a6
logs/428-break-5h-restore.log SHA-256 676e02e659a4234bf382e85d9bca2b300e180d4d332e07fe68ec55eb6a9e5e5c
logs/429-candidate-runtime.log SHA-256 bdfe8730cfaffe70a9b43d34b601e3f37330008456d83c4e2a46adfb4e12916d
logs/430-candidate-frozen-install.log SHA-256 ab5892f91645348bc2fe554e31cf593cf6d6e672e9c5d3f31fa2651890e3e6e7
logs/431-candidate-frozen-lock.log SHA-256 635fe20e25804a19cc13b721a6d7d29e8fc6049adc86d440f7cb6c5c52dc77e4
logs/432-candidate-typecheck.log SHA-256 a5bce227cddf899458070c34ca9240ccad8ba5ba09d096579de936effe7dce2e
logs/433-candidate-suite-runtime.log SHA-256 6c509f7113bc2dcdeccb1cbe6b9496e9da75de9297caca7edbd497c446f9bf45
logs/434-candidate-suite-wait.log SHA-256 0268aecf347fbb8a8e393202174e5ad85705cabcecaebe5a5e28b484e8528988
logs/436-candidate-full-suite.log SHA-256 c68da5ff6e6080ccaf866326353d38e22458f81150a906f60c43053c2c0b5b9d
logs/437-candidate-suite-failure-scope.log SHA-256 5bcd2b55d56aac4a6849c13e677ad1c132c422dc23710f426268c5e5dc6892ac
logs/438-fourth-halt-cause.log SHA-256 e37fc9532b16748f4163b4d9760d263d422d277b1b3969e86b634b0070794950
logs/439-fourth-halt-state.log SHA-256 1046fd6d8b517c29cf89c2ae6a44e1b3e5eda4a69b6169abf7211cec589cb05b
logs/440-fourth-halt-report.log SHA-256 f237d50b3c313ce12184acd142420bfeed0f7f4af40d68fc591b49ae7d9d7bf1
logs/441-resume-prompt-manifest.log SHA-256 7b52f01652ddf889f0457c1f4ea932af3ffc1e21d9b976413efaebeca823822b
logs/442-resume-host-facts-digest.log SHA-256 d95fea265b2ef6b191b00cfbe034b6c9a40188faebd8a4fba6a98d56a6fdf020
logs/443-resume-prompt-entries.log SHA-256 d23fe8435c03adce41a0f7fafa7b92b897d182e3acb5352b3db77acbd53c8318
logs/444-resume-governed-version.log SHA-256 85fe3d3bc45333d8d75521fb2019050c57ec074eab9e42dffd16f81a08a4b0c9
logs/445-resume-branch.log SHA-256 2e7a9b975e09860d7c4df9698797e51b5a177dcfe654e28635dc3be9fc53d432
logs/446-resume-head.log SHA-256 dd8b26be69888babaf66fe5a2b88eb94c650526096d3011973a2f536ab50b490
logs/447-resume-main.log SHA-256 431faf47ead2407e86a9f5163425bcd9f431d37e1fa5cbe7b68f744befa1f0b7
logs/448-resume-status.log SHA-256 b9c78f53a1f80b99c76977c9cb9d9f3a5fd8955dd75246a6930607329c7d3c7f
logs/449-resume-stash.log SHA-256 0bc1e5f65671972e856ec149bf0d019932bb6608d6b731ed5cc7aa2592cc9466
logs/450-resume-pr-state.log SHA-256 df609f765fe0401f16aff992c62662a0afd9229a80ab42f2088edae791afe6e7
logs/451-resume-log-state.log SHA-256 1e66d30f633cf5fca8d5e43d11491e89f4f10f75ee177197430df285d2d516f9
logs/452-resume-evidence-state.log SHA-256 d4c94cef86910b0d02687097c3a3eef3ab984d78d8d52baa684bc331d05f8e7a
logs/453-resume-pinned-runtime.log SHA-256 2aab753a5ff783caeb186646fe4ed3fc1433ce9539d8d40086bb748c7d5f6021
logs/454-preserve-fourth-halt.log SHA-256 481902a3233b692d54b352ecc3aa783571b849398dcbd2cdf06d780939dcaf33
logs/455-addendum-4-guard-diff.log SHA-256 85e3e3dbc316b1ab400b727c5b0e27492f2a7de8659fdd9218159b6d0fe08d24
logs/456-guard-wait.log SHA-256 76f686988fa9f1df11cdd9d4d515d625a0f7885af1be1f359c1e555a383fa68c
logs/458-addendum-4-guard-test.log SHA-256 92f8b442e638c03666268d970893bdb9afa84ef8d4c8b8f2739c185ecab653f5
logs/459-addendum-4-guard-message.log SHA-256 3defa93b2fcbb54dce1cb7243a5072864b03e9dd4df608f80a73799b67cc225d
logs/460-addendum-4-guard-commit.log SHA-256 2fd17696032cae641d3bfbb6698ec82f4e9bf054354c60ad8c912925667ae081
logs/461-rollback-runtime.log SHA-256 1156590e53fc3d46d8e74f8e691245d58ae2fbbab253cd42bcc9338c83d15ffb
logs/462-rollback-measure-wait.log SHA-256 a7273116c144c725f5a2554487b106add328eeb103a1a0906917eb7a00ca8c1e
logs/464-rollback-measurement.log SHA-256 0600a01d7a6f1bcb78235a96e14dab7a0de9a53823f14e05fd6b1176fe4790e1
logs/465-amended-full-runtime.log SHA-256 ed60bd54a7e8915489fd3355b3f2639d271c4c08985870d3a089685589508036
logs/466-amended-frozen-install.log SHA-256 4632dc36122570f4de96c2084ab57c6e5e9a813b4f1f5de7c321b49b1c7ae649
logs/467-amended-frozen-lock.log SHA-256 6abd92ecea36f0a4ea6f8afa24a025971f29083eb8742da873936d0ee3e88b30
logs/468-amended-typecheck.log SHA-256 a75ab1841c3e4d1221113b6867cd6d1c39cb1b5f7056cdbc26c9dd5a13b4d90d
logs/469-amended-suite-runtime.log SHA-256 72e994efc419622c584a7aa3e601bac7d4cd6d0f26268ee88ff61ffe7e4a274d
logs/470-amended-suite-wait.log SHA-256 0d9a6538ae23d6f52c73fb9bde3b207e08ebee2e80f3c68dce8efd7b93f1418f
logs/472-amended-full-suite.log SHA-256 8f0deb17d4135835877a16ebb4e47031b9c877364683e9f1494a1421eef7fdaa
logs/473-resume-quotes-one-two.log SHA-256 46283c1abd2fad944f3aaa3f586ba4fee7b58b8e597f968ee25d55760b90998e
logs/474-resume-quotes-three-four.log SHA-256 409dcca2c6c69f221cd07db087d0d73589c81611598455b1207550d4648861f8
logs/475-closing-source-index.log SHA-256 a2c5ce4e08b1764739c241db2ca1335f7f9354433ed97d2a458fdcc8dd0b3ffe
logs/476-closure-mappings.log SHA-256 da3c17dda6a1939be5079c42f6e7225ba961336c964446a2b55ae16dfbb605a3
logs/477-prepare-test-inventory.log SHA-256 b40a046609b38d1aff1c05df8530dae2f8aff77812a6bb3c9980221529923c79
logs/478-prepare-scope-checks.log SHA-256 c6fe2f558257ce2831eec14cc7ab2e143f138001cc5988b4ad4eb23049edd78c
logs/479-amended-test-list.log SHA-256 fa06068f66853407663322cce84cc37b6e4f67dc9b8b06ad7df550aee9ee7302
logs/480-amended-test-comparison.log SHA-256 fa4f677a27ba416890993b6f77b74ba1b83f65ad12471e7384b6f02e4d2e631b
logs/481-amended-diff-check.log SHA-256 9472095ff6412b3c25f7d829c14b8387e6d17194200cdff5ca1c11dd8994fc0d
logs/482-amended-name-status.log SHA-256 cf07cc38f02bfe64a1683d44a32105da3bbd3df967389b8842988b199c9b01a4
logs/483-amended-no-extra-modifications.log SHA-256 e0360079c8d092cf9c19003864650344f35a4c822e9a5621e8d0f75c0a7e8c36
logs/484-amended-pinned-paths.log SHA-256 9382f357115ad4a23b21d49318fde7ae5d85ca452f55381a2c484a080844f04f
logs/485-amended-app-additions.log SHA-256 d498069abb78cd6954ba06ea9c4c61d6d787c4d0201b767032cd947e87d55a00
logs/486-amended-package-additions.log SHA-256 adab1b132718396f6fe7483fb2c9cda404c853245fd8745f4d0baeba0b3a0985
logs/487-amended-modified-tests.log SHA-256 187330d6ef293cd842e360d31604ebfc93b7de1a6e973762fdff6a310e4c55ae
logs/488-amended-existing-file-diffs.log SHA-256 7baaf4ef857e8b15744884d0e7037749a7eda063aa5a0bf73f3669d4b8d6aec4
logs/489-amended-commit-order.log SHA-256 dd64a73e279616749b326ec5cdca3d7b86a638bca03a0a0f0dce8a94380d4f96
logs/490-amended-composition-imports-and-calls.log SHA-256 9d0abb6c485fad1f1832591bed9c3f0cdf84d917300534f0cda57612ea999c14
logs/491-amended-module-stand-in.log SHA-256 848b0af6f1263a4b741aee5a4914aff162489f419c321e33c443e332490aa942
logs/492-amended-tui-timer-scan.log SHA-256 b9a1b9d079341f8a89656c1b6c20046a3b3c56203395625da7cb988c91ad49ae
logs/493-amended-supervisor-build-imports.log SHA-256 3010104d0995f4f5630c5ca32701ac45a4f584b4cf3c48cf26654112abcf9948
logs/494-amended-app-harness-reference-comparison.log SHA-256 d7c4529ccf4dac53d4febd9c8e08fca5e27c424ee111c7cf4dbf300fb8bdc0a3
logs/495-amended-branch-status.log SHA-256 c504792797e98a2b098019efda53ea83785ba2adc86a766d3c2658b3e97bff5e
logs/496-amended-untracked-files.log SHA-256 d118e66ecbc5117ee321bc1f9c5d9dfe34c40db970ee7679c937482c4959ef81
logs/497-amended-diff-stat-and-full-diff.log SHA-256 e41cf6aa497b1afce4b61175150721933c4173d8ac576ebbd8ec3c7aada27e49
logs/498-closure-reference-check.log SHA-256 a6112cbea382ea2ab9c46e8ffd31c3ab768fb5d445ac8faced4a1a86778fbacf
logs/499-bounded-files-and-pin-diffs.log SHA-256 5ec99356039a4b924f066d1b7a498e9138a55e59f6868fd8f1acbda25be8a533
logs/500-closure-timing-and-results.log SHA-256 4f335d8d11ef36eb8d7f110cc36618ab486f714fedbd86472ff1a71c4254fef0
logs/501-append-build-log.log SHA-256 fa26efa550f1d26fced3ea35661de389cf686cc04f8a6d80b00a5e94140aa328
logs/502-validate-closing-appendix.log SHA-256 327272332a71e9abb29348bb25ea51594f06ce4179f32d69bec80606741b1350
logs/503-closing-message-check.log SHA-256 555b494fd57ca56c409a5c741c43db8e89417697361dee78c81dbeb167bb30d1
logs/504-closing-commit.log SHA-256 dcfc8aaad37c77e486cb84418e04ef8237bd1f048298ccf3ede4a7057bd965c0
logs/505-final-runtime.log SHA-256 c899c6712873ba3bfde8f45f93a9f0b4cb7b174d911c71e9fce129ff8a63afac
logs/506-final-frozen-install.log SHA-256 181fbd1084635dae187cabde0cb9a2f92e3f3ff8300af256c6db052e17ec9d8c
logs/507-final-frozen-lock.log SHA-256 9223bda828b4b39ea63046830ffa6a046ed167cf44e59e8701824ae572434580
logs/508-final-typecheck.log SHA-256 852bda35809978fd28f7bed9a0ef60eb31454d5a5016d01d89f0caa88b6a8667
logs/509-final-suite-runtime.log SHA-256 5271fa112b4de933ff047ceb74ab0df5225c8ed258dd539cb2c90c6edb9ae487
logs/510-final-suite-wait.log SHA-256 55d405aa1336f013c5c4dbbc0e8dd37d0376454c91c95f5c69426bed2d2c5042
logs/512-final-suite.log SHA-256 fcf43369e41c4af4d4a195a51f24814e330e019975db8e6ef13dc19097b821cd
logs/513-prepare-delivery-renderer.log SHA-256 c3fab1ee4666edc0cf378d084210576b788248965bf3a3d9a91ce7a81adabdf0
logs/514-final-test-inventory.log SHA-256 441e2590805a74e7bd7b9ba88e2cdd18a02e8147aae1a13f83c658145d855216
logs/515-final-test-comparison.log SHA-256 07663d713c3368abc3881401da0856fdfb7db3fee728933c3257b601efa9d3df
logs/516-final-commit-order.log SHA-256 957737da6092631a6873692a350eeda9abec21a1745c8babfbfc79093747aee5
logs/517-final-stat-and-full-diff.log SHA-256 d861e4ea8c83030c71ee25703983ea22e5412a95c30a22d351fc0ca611d7b4f5
logs/518-final-branch-and-evidence.log SHA-256 3770e90b42d7bca0b206f2424c77e2fa0acfed1f0e148a82dc287523b82ca953
logs/519-draft-pr-artifacts.log SHA-256 59211b23b0b70301bd1d8b68ef1e8e117e6aca99bc5780911d084301bbb353fd
logs/520-draft-prbody-attribution.log SHA-256 4d44bd0bdeba31ea3dd5bb205d178422c4a728e764fe8fdc891788100287e1f4
logs/521-draft-branch-attribution.log SHA-256 fbc3382556cb6ec21a9b901fe7b125cfb7ded72b59289a0826756e5f5b656a13

13. Single next decision

Founder delivery under B17 at 71576fb428c0d50fb0ca4b024adcc42c7f91331f. Check the governed session record and its code-from-string count for the starting folder /Users/michaeldaley/builds/m6-r1, then verify the exact branch, commits, paths and artifacts. All requested breaks are recorded as restored. Publish the draft as decivantiq, run B31 on both certification hosts, and copy the record to the transfer branch. B32 calls for exact-head Tier-2 review. The PR stays a draft in M6. M7 live work and merge require the Founder's subsequent acts.
