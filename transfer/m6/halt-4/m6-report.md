FOUNDER_DECISION_REQUIRED
Phase 3B M6 fourth halt under DEC-20261210-01 B33

1. Session and runtime
Codex, OpenAI GPT-6. Exact model variant and reasoning effort were not shown. Workspace-write sandbox, on-request approval, restricted network, and zero loaded MCP servers. The resumed session used the same declared tool namespaces and names as the original identity report, with the six names of Addendum 2 B4 represented by that phrase in this file. Git identity daley40-lab, 293512385+daley40-lab@users.noreply.github.com. Governed build codex-cli 0.167.0. Bun 1.4.2, revision 744846f844374847c902b5e7fd59b4342a51ef99, SHA-256 35d20dd0263e5c950194434b925454fdfa9ba6e4467da960410fa05b08a7a5b5. The approved paths end in bun and bunx under /Users/michaeldaley/.bun/bin. The bunx link points to bun. Current resumption and subsequent runtime checks passed. The earlier unexplained log 215 failure remains in the second halt record. No barred tools were called. The exec inputs contain none of the six names of Addendum 2 B4. No code from a string ran inside exec. The prescribed Bun revision command ran as directed.

2. Working directory and binding state
/Users/michaeldaley/builds/m6-r1. Checkout tui, branch build/3b-m6-r1. Binding base 998bf121e7b83aeca6ed9c84618ccc632760dc82. origin/main b8e39d52dcf85839332acfc612ebe8e6dcc109e5. Current candidate and HEAD fb08c6fce2516fd2a96bf9f15b894fcda1d8bfe9. The checkout is clean, with no stash. No fourth-halt commit was made. Darwin arm64. The opening build log records the initial instrument and authority checks. Logs 242 through 257 record the third resumption verification and preservation of its halt report. DEC-20261212-01 SHA-256 72e5bb1c3a2133b81eea4997864ddf422f9b3caba30cffc4d0a8fd563e5d5236. DEC-20261210-01 Addendum 3 SHA-256 c03f650ab551c8146179d41d4cb13dc94716096b13aecf331ccc8f0a65ae5151. The binding base and candidate have identical blobs for both failing test files, offline.ts and pty-host-supervisor.ts. Log 438 records the blob pairs and rollback excerpt.

3. Baseline and pre-candidate suites
Baseline bare Bun test passed 2,226 tests with zero failures across 198 files. Log 028 contains the verbatim output, start time, load and result. Log 056 contains the base test list. The bare suite required by Addendum 3 B3 passed 2,229 tests with zero failures across 200 files before R2 committed. Its first load reading was 1.81. Both tests that failed at the candidate passed in the baseline and Addendum 3 runs. The three process-timing tests of DEC-20261201-01 B26 passed in the candidate run.

4. Work and breaks
R1 settles all host facts before cleanup or the existing bound. R2 records drain errors, leaving a failed-stream close at durable session_closing. Addendum 3 changes the malformed-host test and its helper, preserving the host drain and disposal checks and adding assertions about the durable rows. R3 requests the drain iterator return before rejecting at the bound. R4 covers the four carried findings. The original B24 item 1 check was interrupted in logs 075 through 085 and 139. The complete repeated check in logs 158 through 211 found that a new late-launch test was required. R5 records stand-in observations. R6 reads explicit operands and host facts, binds recorded version metadata to resolved executable hashes, and reaches the presenter through the composition health barrier. It includes isolated negative tests and the amended architecture walk. The corrected target run passed 133 tests across seven files. TypeScript passed before the candidate commit.
Breaks 1a through 4.4 passed their intended assertions and were restored. Break 2a failed both new R2 tests and the authorized malformed-host test at the phase assertion, as required. R6 breaks 5a through 5h failed their intended assertions. Break 5g reached managed_settings_unvalidated_source before preflight after removing the digest comparison. All R6 mutated files were restored and checked at their committed hashes, 35e68ebcc89c5e700c7b48670ed65c8eb06f71a8c28a756233626e92d6c7f0fa for start.ts and 715e41fefde894ca505f4cc2508e436134b927d88cb2816e5b0624d9448a8706 for host-facts.ts. The report index below gives the test and restore logs. There were no declined breaks in the completed work.

5. Existing tests and pin
The R2 and R3 commits update the build.ts digest pin from 6008fbf34221558b40698831460c34dd516c1580ce7d9cacc49d298b3c7f7287 to c66967631900251b96cce3aa398de294679ef71f7984f6c86d849701e1976799 and then to 210ba11211e152c6de15ba6210e3a39a464e1e2166072fa6f697de18b989854f. The two authorized Addendum 3 files changed only in R2. The candidate changes the four existing R6 gate test files named in B29 and leaves evidence-pipeline.test.ts and exit-causes.test.ts byte-identical to the base. The full comparison and the closing build log are pending the ruling.

6. Commits
The branch has eight commits. Log 439 gives the full SHAs, parents and subjects. The only code-bearing correction after its requirement commit is 1022986a0cd9035b2c7cbcaff5076116770de9cb, preserving the literal active and paused types in the R4 expectation. It leaves the runtime assertions the same. Candidate message width and trailer checks passed in log 376.

7. Evidence packet and transcripts
TUI containment packet docs/verification/phase-3b-m6-evidence.md, SHA-256 6346f7709ea408722a8d26d865a2cfece5b98e09f42875136b840ea7d6b931e7. Evidence manifest evidence/SHA256.txt, SHA-256 2348cf8ee09409c81f1ef93c48b694a5369cf755785c3846d0477aee5766119f. The verified source transcripts are evidence/close-active-drains.json, SHA-256 113cf9de9d7bf747e4dc6c1598ffb014e8776f12e8fbefa0e79ea6bb8672572c, evidence/terminator-iterator-close.json, SHA-256 ea628f5aa84cf0d346c349dd0b73e3f4f17937e8dbde5394ee97830dbdc194e1, and evidence/terminator-stream-rejection.json, SHA-256 2bdccce1a853c9ee29bbd50c233f94161645c8cd51722bdf4878c2d86b5cfd5e. Evidence execution remained offline.

8. Candidate full run and failed requirements
Runtime check, frozen install and typecheck passed. The installer set the executable bit on packages/founder-act/src/main.ts. Log 431 records its restoration and the clean checkout. bun.lock stayed at SHA-256 a4456b4e2133404912b477ccf0196e4cfa41aed132f117d5ef85d4a25ce99830. The suite runtime check passed. The logged wait and the suite started at one-minute load 1.73. Bun started at 23:03:55 UTC and ended at 23:11:05 UTC on 2026-12-13 with exit status 1. Bun printed 2262 pass, 2 fail and 29332 expect calls. It ran 2264 tests across 204 files. The numerical size floor was met. The required zero-failure result was not met, so the full-run test-list comparison and remaining gates are pending.

Failure one. test/phase3a/evidence-pipeline.test.ts, no capability record is treated as a live authorization, line 935. The exact callers assertion found apps/madbridge/src/commands/start.ts in addition to packages/storage/src/capability-store.ts and packages/supervisor/src/preflight.ts. DEC-20261212-01 B3 requires the additional production read so start can supply the selected record's CLI version after checking the executable hash. The other assertions in that test enforce probe ordering and stale-record refusal. B29 does not permit an edit to this existing test, and B26 and B33 protect start.ts after the candidate commit. The source evidence is log 436 lines 66 to 85 and log 438. The startup code and the guard both remain in place.

Failure two. packages/adapter-madv-surface/test/exit-causes.test.ts, madv code 42 gives provider_error before activation, line 70 in cleanup. The exact error was ENOTCONN: socket is not connected, write. The stack begins at stdinSink.flush in packages/broker/src/pty-host-supervisor.ts line 487 and reaches unwindBuild through packages/supervisor/src/build.ts line 334 and closeOfflineBuild in test/phase3b/offline.ts line 73. The test exercises rollback after a pre-activation attestation failure. The test, its fixture cleanup, the broker implementation and the rollback function are unchanged from the binding base. The R2 and R3 edits in build.ts are confined to terminateLiveGovernedProcesses. The reported failure is on the existing rollback path. The evidence does not establish why the socket was disconnected in this run. The source evidence is log 436 lines 7204 to 7227 and log 438. No unchanged test rerun was made.

9. Head gates
The candidate full run halted under B33 before the final build-log commit and final-head gates. The B31 gate results at that last commit are pending. No delivery command was run.

10. Change inventory
Log 439 gives the diff stat against the binding base and a passing git diff --check. It records 29 files changed, 3678 insertions and 114 deletions. The committed checkout is clean. The full diff and per-commit acceptance checks for delivery remain pending.

11. Durable artifacts
The opening build log is at docs/verification/phase-3b-m6-build-log.md, SHA-256 849c2d5fba66fd45ccd14a18a154461564aa18c7cdf130207ec6c13ab85d4615. The packet, evidence manifest and transcript hashes appear in section 7. The three previously preserved halt reports remain in pr. This halt report is pr/m6-report.md. PR title, body and their attribution checks remain pending. The command that saves this report records its SHA-256 separately.

12. Rulings, deviations and log numbers
The prior halts stand under their signed rulings. The first added the host reader under DEC-20261212-01 and repeated the B24 item 1 check. The second recorded the unexplained runtime check failure at log 215 and required each later Bun prerequisite's output and status. The third added the precise malformed-host test and helper changes, the shared 2a break and the required pre-R2 suite. R1 keeps the existing composition deadline and adds no timer. R2 and R3 retain the pinned computed call. No module stand-in was added. Test correction before the candidate addressed the scope of the architecture seam walk, the timing of startup filesystem observation, and the fixture record's 30-day horizon. TypeScript observations and correction are in logs 363 to 367 and 374. Log 357 records the stopped wrapper before Bun started. Log 376 replaced the incomplete log 375 message check. The unconsumed load wait numbers and other unused reservations are listed in log 439. All execution remained offline. M6 did not exercise the live composition by start. No push, external PR or Ubuntu host run was made.

13. Single next decision
A Founder ruling is required on the two failures in log 436 before continuation. It must settle the permitted treatment of the capability-reader guard and the required disposition of the existing rollback failure. Any continuation must state the permitted commit scope after the bound candidate and the verification required before delivery. The branch remains at fb08c6fce2516fd2a96bf9f15b894fcda1d8bfe9.

Log references
logs/028-baseline-suite.log  SHA-256 fd71848bb9306f81c0a7db264f30ca40419ab8882e5e5a94a8c4f0410dcce0e8
logs/056-base-list.log  SHA-256 e4c1696d3c98d65dbe549a93d89b135f707f0fe65acbee4abad0326d1c2204de
logs/157-host-facts-act.log  SHA-256 4e5b6727c2ad119b1900f4922139eab6bef76161dde2ddaf1d65504f74612f9a
logs/211-repeat-break-41-restore.log  SHA-256 2c2b3f56abef24db6413ced7a3e28d0e54a419878744d980b4080db40293d6a7
logs/215-r2-runtime.log  SHA-256 42c6c303f6e266962bd6f658229fdd6d385f2fa90856d034de0580b076a427e2
logs/235-resume-runtime-diagnostic.log  SHA-256 1cc0fafce2a0789aa41cdfec46a044884654655263d42694f5d8601322f0f292
logs/238-r2-and-malformed-host-test.log  SHA-256 83924cc92fb2082f6006da7e8fa1dfec184293d407eb3f09e4da55278af47129
logs/241-third-halt-report.log  SHA-256 620adb6bb4f588c3aba14c446c82c26a6c200621ff9b731210d8b219280bf950
logs/257-preserve-third-halt-report.log  SHA-256 2af41bdbba8acf84f36249d462ca10afe7b83cc0cb85955770019aa59c2f00ca
logs/261-addendum-3-task-detail.log  SHA-256 86c6a9e3856556bb5b1a5bf3e68baa33138e111c167c53f66b224d6c30acc04a
logs/269-r2-changed-tests.log  SHA-256 f65896f224e28a14ba5b8b1fb76125a8e29be3604a14cf9326d8a61309f292d0
logs/273-addendum-3-suite.log  SHA-256 a30822d2144eaffcef6402c5df419d8a362f5a7683b9075ff94e5903510b1d3f
logs/282-break-2a-test.log  SHA-256 26fb5d9659280908b9a312c967d0b7028d107f638f9f024d0ac2222a3f8debee
logs/283-break-2a-restore.log  SHA-256 7d9cf4a694c38c4cbe91acca4a0c4196468d1318cbdabe145aa901c63293d12a
logs/288-r3-test.log  SHA-256 ccc4cbc16d163c4245c020716b7b2003b826328d1149e931f8a46803c831af15
logs/295-break-3a-test.log  SHA-256 1cb8bed9fe2e94d8e9d00b4bb64fc5962229a8178cd5c9d3e33c7657ebb16959
logs/296-break-3a-restore.log  SHA-256 31b1ae90339fe47e2e855c74a62fc8a7eec4677324ee5a4333196e1fcac21cbf
logs/302-r4-tests.log  SHA-256 c3bbefe5ab84e73c530d2983b51a99a55ffeabf77da99aef2e0d197e37b55094
logs/310-r4-break-41-restore.log  SHA-256 c5068ed746f73bb3b52b7813762c91cf886bb98520cd0fcfefbe8e15c219c3ec
logs/316-r4-break-42-restore.log  SHA-256 88e52cc2c0e3e5d1c3b96d3d874c831cd587db67969d296bfccadfab3569446e
logs/322-r4-break-43-restore.log  SHA-256 a9c8a0efefb9036cec72c463f32a894fd5db917a5978b48173988f39e9fe4a42
logs/328-r4-break-44-restore.log  SHA-256 70063755cdcee52b67f20d27b3613b57ce94a306d8db7eca9d444386332d8f24
logs/333-r5-evidence-run.log  SHA-256 a7fd1ccb172312720512f6d28d8def05a11a57a893e843348152ea514cba12a3
logs/334-r5-transcripts.log  SHA-256 349109fc321282fabe838b72541270ac2f7199430490dcb20f244c3b9d83984d
logs/346-r6-task-detail.log  SHA-256 22e6623ff0a4630c4e855845144e83f5551b58b2cae571f17de8386b7fd4c87c
logs/353-r6-runtime.log  SHA-256 752cf4672f0b5a9543dd3975f3d7599ba0dab3a5073711437326a29bc9547236
logs/357-r6-wrapper-correction.log  SHA-256 71c37f7f302193bd9deafd458efce6e23e1398a8220c16e5c34cefe9dd89eb5a
logs/360-r6-targeted.log  SHA-256 27f656cf5853adf3407012900553bd69477aac9f0dcfe83fa72f3213c1027cbb
logs/363-r6-typecheck.log  SHA-256 3c65ddb90b0b16ed4c1d13e9083bbdfcc1c8c8eefbfbbda6576c7dd1b62de294
logs/365-type-corrections.log  SHA-256 4af1fd04a7c7cdf537916783e6eb6c9cff6121aa5bd344f02019b48f08314160
logs/366-r4-correction-message.log  SHA-256 4ff4ed0908886657ea4a06f7ff0801ab71c94429194f0fcebc5b5c76863e16c7
logs/367-r4-correction-commit.log  SHA-256 4e486bb9c8992a41816a36686f04a07ef403722d1a18d439a6ada53c47f704c6
logs/370-r6-targeted-retest.log  SHA-256 55ec06266cc2608997a0443b7c399871a2dd6285bc0f2b71417431fa43fa0473
logs/374-r6-typecheck-corrected.log  SHA-256 8b56032e6f183b56055772bc2911bbb09aee102099c9ee64b95f5ef5bd5ba401
logs/376-r6-candidate-message-verified.log  SHA-256 f47abd5389b1a64e56313e0b92fa85a8b869ccc642ef9768762a32d15e49a75c
logs/377-r6-candidate-commit.log  SHA-256 7ff7e88f25e5f09114a1ba602df549f648d72484caf965d16f6bf5e358ca59f9
logs/382-break-5a-architecture.log  SHA-256 184a46b4ee31cca0c367886d5d97c4493a4b30b12b7747329500f42b3f615867
logs/385-break-5a-m4.log  SHA-256 3d87a38dd9e5d338f65ca533eb04bbd670fdf661bfd74962214b24825dd92dc1
logs/386-break-5a-restore.log  SHA-256 27101ef6831c782356c0aef49fc42474f91edc6ee15ee32c3cd80992f626fea5
logs/391-break-5b-test.log  SHA-256 fc085a2b67ba07d1e7f528b68bcbe5e3d5b16c163b5498c3a7617902c8a21187
logs/392-break-5b-restore.log  SHA-256 54bdd6a1d6ca7807836015bff15f3a8de0af77267a6e290d9dec20843a692923
logs/397-break-5c-test.log  SHA-256 7f05421b34c0172d6b880dc73a0987ecd42aefe0bdc7436cf26d2b8e8e707f53
logs/398-break-5c-restore.log  SHA-256 d6bc26e429ebf2cb7a0567ebcae112b8abbb079d404598795eba38a9751dc6e8
logs/403-break-5d-test.log  SHA-256 c9ca01c22c1a68b801c475e858f170b883c889bd27e3e2fe6f03d8cc2055a6a4
logs/404-break-5d-restore.log  SHA-256 c55db6a7da8b290da0e8786a2bd2cf2c2ebad8aac7afe070dd21b60f880e5a83
logs/409-break-5e-test.log  SHA-256 bb6e4cf606720da8fe9a7249b4b8fdb7b6ddc923ed5fe9f2962544feae4dd079
logs/410-break-5e-restore.log  SHA-256 43ae5bad647db4e0892a566415ac4f8df0759649245cd862c68c5281e97cb81f
logs/415-break-5f-test.log  SHA-256 00017a01f5ffa4c41a79e4a720cc0a86a18d37ec3e90ecc737e1e7841e48655d
logs/416-break-5f-restore.log  SHA-256 5cb3d45563576c1b1bdee20a1c712c6c096e918452094beee90ba44733070d95
logs/421-break-5g-test.log  SHA-256 669da6c50cde67efd6434007fc087d50727f8e3ee529c37db62c9ffc85df40dd
logs/422-break-5g-restore.log  SHA-256 0d70dd0918d8ec5f5f3e10b758f9b85be29ae27fe2ac17c8a7fd1ac150f16d24
logs/427-break-5h-test.log  SHA-256 bdca99f1f8291f5eafa558da7414139177fee31ca51b91e1936e55f6d0fb00a6
logs/428-break-5h-restore.log  SHA-256 676e02e659a4234bf382e85d9bca2b300e180d4d332e07fe68ec55eb6a9e5e5c
logs/429-candidate-runtime.log  SHA-256 bdfe8730cfaffe70a9b43d34b601e3f37330008456d83c4e2a46adfb4e12916d
logs/430-candidate-frozen-install.log  SHA-256 ab5892f91645348bc2fe554e31cf593cf6d6e672e9c5d3f31fa2651890e3e6e7
logs/431-candidate-frozen-lock.log  SHA-256 635fe20e25804a19cc13b721a6d7d29e8fc6049adc86d440f7cb6c5c52dc77e4
logs/432-candidate-typecheck.log  SHA-256 a5bce227cddf899458070c34ca9240ccad8ba5ba09d096579de936effe7dce2e
logs/433-candidate-suite-runtime.log  SHA-256 6c509f7113bc2dcdeccb1cbe6b9496e9da75de9297caca7edbd497c446f9bf45
logs/434-candidate-suite-wait.log  SHA-256 0268aecf347fbb8a8e393202174e5ad85705cabcecaebe5a5e28b484e8528988
logs/436-candidate-full-suite.log  SHA-256 c68da5ff6e6080ccaf866326353d38e22458f81150a906f60c43053c2c0b5b9d
logs/437-candidate-suite-failure-scope.log  SHA-256 5bcd2b55d56aac4a6849c13e677ad1c132c422dc23710f426268c5e5dc6892ac
logs/438-fourth-halt-cause.log  SHA-256 e37fc9532b16748f4163b4d9760d263d422d277b1b3969e86b634b0070794950
logs/439-fourth-halt-state.log  SHA-256 1046fd6d8b517c29cf89c2ae6a44e1b3e5eda4a69b6169abf7211cec589cb05b
