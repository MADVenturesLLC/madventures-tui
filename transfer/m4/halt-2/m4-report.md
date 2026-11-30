FOUNDER_DECISION_REQUIRED
M4 halt 2 under DEC-20261129-01 B27. The composed runtime lacks the process-exit guarantee required by B18 item 3. The available M4 paths cannot supply it. This report supersedes the implementation status and next decision in m4-halt-1-report.md. That first report remains the record of the original baseline and first halt.

1. Seat and runtime

Codex, OpenAI GPT-6. Exact model ID, reasoning effort, an independent approval-mode field and approval reviewer were not shown. The Founder supplied on-request and confirmed no loaded MCP server. The active agent is /root in Default collaboration mode, sandbox workspace-write, managed permissions, restricted network. The session is assigned builder, session:codex/3b-m4-r1, execution surface codex. Supplied shell zsh, date 2026-11-29, time zone America/New_York.

The pre-command identity message names each harness tool. The persisted report follows the prompt’s restriction on the six names of Addendum 2 B4. Functions showed wait, request_user_input, request_user_input_async, send_message_to_user_async and exec. Nested tools included apply_patch, exec_command, write_stdin, clock__curr_time and the applicable members of the six names of Addendum 2 B4. Clock showed sleep. Collaboration showed followup_task, interrupt_agent, list_agents, send_message, wait_agent and its member of the six names of Addendum 2 B4. The remaining member is the deferred namespace. Its individual tools were not shown. There was no additional namespace, web tool, goal tool or image generation or editing tool.

The tools called were functions.exec and functions.wait, with exec_command and write_stdin as the only nested tool calls. No barred tool was called. Exec inputs held none of the six names of Addendum 2 B4 and ran no stored code. One exec used the host store helper for a list of authority filenames. The list contained data only and was never loaded. This is disclosed for the Founder’s session-record check. No agent or MCP call, memory lookup, session-record read or GitHub operation occurred.

Governed CLI output, verbatim

WARNING: proceeding, even though we could not create PATH aliases: Operation not permitted (os error 1)
codex-cli 0.167.0

001-governed-version.log  f7477ad4d3950b0da92b8ffab7ef76b07b1e82b464d2a4d35b9e3591cef082c9

Git identity daley40-lab with 293512385+daley40-lab@users.noreply.github.com.

Both complete runtime checks verified /Users/michaeldaley/.bun/bin/bun and /Users/michaeldaley/.bun/bin/bunx, Bun 1.4.2, revision 744846f844374847c902b5e7fd59b4342a51ef99, and binary SHA-256 35d20dd0263e5c950194434b925454fdfa9ba6e4467da960410fa05b08a7a5b5. The install, typecheck and test each also checked both command paths and the binary digest in their calling shell.

007-runtime.log  12a4e1187b5e4138ce51698eb669d247fae80b6afe5bfcdfc59ba09f06ee97ca

073-suite-runtime.log  fb1ae9611aed11ad71c115d5efaac6e97a71ef5ed6456b10fc6b77ee6fbd10e8

At resumption the harness showed Codex, OpenAI GPT-6, workspace-write and restricted network. Exact model identifier, effort, independent approval-mode field and reviewer were not shown. The Founder supplied on-request and confirmed zero loaded MCP servers. The initial disclosure of the one data-only store still applies. No further store or retrieval occurred. No barred tool or code from a string was used.

The governed CLI printed the following at resumption.
WARNING: proceeding, even though we could not create PATH aliases: Operation not permitted (os error 1)
codex-cli 0.167.0
logs/101-governed-version.log  83b2d9c58ce991aea4dabec16fb77a1636ca6c1c72215f44f81a5c8a7e61582d

Successful complete runtime checks, including the baseline and each attempted break

logs/007-runtime.log  12a4e1187b5e4138ce51698eb669d247fae80b6afe5bfcdfc59ba09f06ee97ca

logs/073-suite-runtime.log  fb1ae9611aed11ad71c115d5efaac6e97a71ef5ed6456b10fc6b77ee6fbd10e8

logs/120-r1-runtime.log  3c09c2053746a2d0bef5186a6c379ef0a4d4211ece38f5ad477584f7832861fe

logs/141-1a-runtime.log  950146d039480ccfc02cad97c76acd52b1a1c0b59f41610fb8a5efae7a5d09c2

logs/149-1b-runtime.log  67cbc7264430f33f1a9ae5825e01f61f94942df7e19c2281e2667222cf77a4ec

logs/157-1c-runtime.log  f0a582fecd42260ed5bfae2fdac4a466bef02b097f48cbf898b35410925eabc0

logs/165-1d-runtime.log  7bf864a6b984a3af648ef021002984e0f5f6772d4fd3a82a6287cb387bd98307

logs/173-1e-runtime.log  181440d2a8f9e29ddfd97bd63854ced1458fdd7371b406263d955a1dd71c0147

logs/181-1f-runtime.log  62dba41dc1600da1c5d747deef164f3752b92689b317d6dfe2d6eb045bdc02aa

logs/192-1g-runtime.log  e5c0dd5d1efec7972bd6d09a71d7a7c81adba3e4c7aeecd4c894fb483215912c

2. Workspace and preconditions

The following preconditions describe the binding base at the start of work.
Working directory /Users/michaeldaley/builds/m4-r1. Branch build/3b-m4-r1. HEAD and local origin/main are 97b8b4c67a4170c942dc1c3db96379783f718773. The first parent is afa547eba09f7bef7186a4c1b50eb31051520504 and the second is 7e6678ea6dd11b60fd0a7e5148ac8b8a1760f8d4. The diff from the first parent contains only docs/decisions/DEC-20261129-01-m3-records-and-m4.md and docs/verification/phase-3a-correction-rounds.md. Clean tree, empty stash, zero slice commits and no remote-tracking branch for the slice.

Precondition 1 passed. The two M4 documents were absent. The expected live, pane, script, golden and nineteen helper inventories matched. The Founder reported initially empty logs, pr and evidence. The first inventory observed only this session’s logs and empty pr and evidence.

013-inventory.log  7cb8d0ead94e1d5005f6a2737d94314a2b09d6939406b0949cd27de7b73e23e2

Precondition 2 passed. The read-only prompt receipt passed with SHA-256 2bd27a317100d9b73dbf874657ea0b40d33e2272880a63032e460f3ce41b175c. All 39 authority blobs matched. Each DEC showed ISSUED and the Founder’s signature. The older standing commission uses an indented signature.

c5da9b23faed303ae523e7d8e5ddd9132476c9d2488f359bc6a33247fa68f8c4 docs/decisions/DEC-20261129-01-m3-records-and-m4.md
78e2bed03efd2e466a224f4186971d06c51e7fb85e0b22f0db0e639cd99a4d97 docs/decisions/DEC-20261127-01-m2-records-and-m3.md
5ec6ecb6ce20312da032c5ce7a1f7f565bacb30643ee3ebf8f1668501050e5cb docs/verification/phase-3b-m3-build-log.md
6bdc7fa2a766a2f6788cccbc092cfdfcd8fda359c7a114fc4af4c5799020e91b docs/verification/phase-3b-m3-evidence.md
3a6259589ad33fd82f207560ca81b138516b4ce967e38523ec592b35c4cce3ac docs/decisions/DEC-20261125-01-m1-records-and-m2.md
e0f08199567641f47eba567ac0653bfc8f1ed9315b3ddfca8074d535b294cb8e docs/decisions/DEC-20261123-01-madv-surface-admission-records-and-m1.md
5cd930a3f2dbb8f3a85c63cfba5ed95f8088418ee132e89872d57e63fad75666 docs/decisions/DEC-20261123-01-addendum-1-environment-values-in-logs.md
f524cb055c363c57dbcaf25dc037645989d453a942f3ce120c7083735e6cc52c docs/decisions/DEC-20261123-01-addendum-2-pty-echo.md
b7ff8171407289c4b4db9be9c76dfa049fdd8b0fe4f80076613f9aa6b48e43f7 docs/decisions/DEC-20261123-01-addendum-3-first-verdict.md
d373235e424bd7fbe4c1c5b1c5f4954eb1b02165db4e1365d9cfa1533aa93b29 docs/decisions/DEC-20261108-04-phase-3b-standing-commission.md
90e2f541fd0a232390ca0554067a2de8b37f15c933016eafe40ebde2cd2eff17 docs/decisions/DEC-20261108-04-addendum-1-corrections.md
319ba65b340696d66a655e21f648fed742a9c38bcbb1d876776abc27a27a9738 docs/decisions/DEC-20261108-01-phase-3b-approval.md
572f0d4ad9d901994f39884c456c67b3449504da192b06b6f6ba975ef1169866 docs/decisions/DEC-20261102-01-phase-3a-carried-items.md
1022b96143b0e5f27c5c3b755657267c111498edd292bea7c264bb2d090df168 docs/decisions/DEC-20261022-01-tasks-24-25-execution-authorization.md
fa0d114dbe3a37db38a7538e9a5c33da42755a47250d7ae4069233043c6ac85e docs/decisions/DEC-20261024-01-separation-pin-rule.md
3151cb9e178e918f0c07f5a4eb9931fa9d529debedf0ad4d91f5999844883da7 docs/decisions/DEC-20261112-02-model-record.md
38ec4066f5c9487547befc81e00b80b69126d9140f1e66c0a8dcb35e5fe815ef docs/decisions/DEC-20261108-02-phase-3b-builder-qualification.md
e04b54065b0f0bb465b2d14e14a39f3b31f9cb34a874f6f8210a7d7e74a8c1c1 docs/decisions/DEC-20261108-03-addendum-2-codex-harness.md
f2a0ef1063379902935760d9517b68d532cabf6e24699cdebb789681f78ce15e docs/decisions/DEC-20261108-03-addendum-3-image-tool.md
e817470aea6be2c176d4ae75856fd793ef982bd28c9eb793df9c9038a5c1dfbc docs/decisions/DEC-20261108-03-addendum-4-sandbox-halt.md
e86e94a62c7067e4656114afe1713c1478814ffe446d1ffcc8b788accfc3ff3d docs/decisions/DEC-20261108-03-addendum-5-own-work.md
24cef0ed5c968aa80ada586e473526d0f4f0b1de1331eba1d5a35051b1254ac9 docs/decisions/DEC-20261108-03-addendum-6-names-in-text.md
d90d48718bc4ea6056af6f011f797a78eddcfd14e7111f15f823085c4388bca0 docs/decisions/DEC-20261108-03-addendum-10-second-verdict.md
e2d28cbd12485e9025c928403eb7beead9552ee378b023ddf5bc9e18febe00df docs/decisions/DEC-20261108-03-addendum-11-governed-build.md
829248f1e2557ddbcfd33d6456f7056bfce73a008791cb88caa9660a5d979d29 docs/decisions/DEC-20261112-03-addendum-2-gate-repeat.md
10cdc674ce746568c963aa2c5c34c95a69d9960ea469438b044bfb5fe4b9e9de docs/decisions/DEC-20261108-03-phase-3b-h1.md
41e27eafc24a2eef238c080d1374b90fbe22d609f4ef5cbb66e07cccb5b347a5 docs/decisions/DEC-20261113-01-h2-records-and-merge.md
04342fa77200737b676e51c6523b9813665b3303150309025be40178d9699550 docs/decisions/DEC-20261102-02-hardening-builds.md
6f8f705fb9ea998a4029a240560c40cafb57ebe569494c53fee52d0d82db7c04 docs/decisions/DEC-20261028-01-m22-checkpoint-closure.md
bafa95f9835c0d14d633ec882234b247ac3ff6841452a28d20332520f41a7ac5 docs/decisions/DEC-20261023-01-standing-build-rules.md
249e80e8e76c2168495353128569b63eff7a7d1bd321fc26156b749a4a8a9cf7 docs/decisions/DEC-20261013-03-tests-4-6-ruling.md
011fb63332bd6c85bec4f9a9ec8a52e6805230dda690519a7406afcd371528c5 docs/decisions/DEC-20261104-02-hardening-f-and-task58.md
6bffc2c18927b90f4b5042f312947e5d39853ca53404a58a51b4602eb45652b8 docs/decisions/DEC-20261114-01-madv-surface-release.md
5d8bd4a446d8b3120bddbc34dc11a5fdf83e3a07d9efcd04fbd7b8efdad8d22b docs/decisions/DEC-20261115-02-phase-3b-m0.md
24f76dbb631d6058e81ccff93d3c9fecb11521b5a876c687ec0da1ee0f9e0a23 docs/decisions/DEC-20261115-02-addendum-3-phase-1-record-check.md
a48bf5457bf17cf5d554e541c5bb3609efacf6ad170ad6e56950b829a4269ccc docs/superpowers/plans/2026-09-19-phase-3b-live-tui-integration.md
da8f4c8c35f617898368b340d710188686c9dc9faf2b23c4a6b284c1bb4d93fc docs/superpowers/specs/2026-09-19-phase-3b-live-tui-integration-design.md
472f3179c20f7f41c0e3feb5a65842bf3774cf6df01e8684a3ea86dcd811bce0 docs/superpowers/specs/2026-08-12-phase-3a-runtime-foundation-design.md
0879ede2d3b07e137d1f3d5f75c131285277b44e61f1305d3d0d59da64f1dbca AGENTS.md

Precondition 3. The cited base excerpts, including the two separation tests, have file and line in the following log. Square-bracketed source and output are cited through this log to preserve the report format. The fixed source lines and projection behavior needed for the planned work were located.

058-code-citations.log  97694a72411a321a3b8b462eda9d8501922c11e814b0ca4249b7746f188c2112

Precondition 4. The application imports of live modules are confined to App and the live folder. The composition and subscription functions have only their definitions under apps. The application imports of the public supervisor index are inside live. The private broker test imports were located in test files or test helpers. Importers and exact source lines are in the following logs.

059-live-importers.log  c2c4c716ffdd55294261e5deb1b2e9785831b268f0c9d0b1f2b07575ed18b1c7

060-live-calls.log  2972c1c669e829f7c4beb18a1fb99bb9ac60f73a70a90034f7aeadee3d63979b

061-supervisor-importers.log  692db7fc05c52a76737033299e3aafe166bace0675210ea245b2dd83c4eb96d6

062-test-seams.log  8b983635bc43ab550a45024b5956eb862c8d04561152f3586a846c02fce66cf6

Four source pins verified at HEAD

2faefe54d7c9be2051bce621629203072515263d58bc69b31bd2fe927faedb01 apps/madbridge/test/pty-focus.test.tsx
6d96ef306ae724f0f6a8e2979c1c89388b0a3c9e10ea99f1842be6387bd8c5b4 packages/protocol/src/adapter-registry.ts
9210012a505848a7379ab7b9cf9d840f33197de58f85b23c359653760479c603 packages/protocol/src/lifecycle-events.ts
f728e1e37b0e9907f21875b2396eb2e1025718295d9bcfed7b61216ba1271854 packages/supervisor/src/build.ts

Precondition 5 passed. Darwin arm64.

015-platform.log  1d38c94f0169a1a4eb8c575159618ee2487d87444192a5dc77b9d8105e7fe3cb

The Founder’s first resume message is prompt/resume-m4-1-declined-breaks.md  94847e7ca805178e09f6d5b34487f105493098f9a30c401316938147e8ea0acb.
Resume checks 099 through 109 passed. Both signed-input checksums and the three prompt entries matched. The CLI, base branch, clean tree, empty stash, prior report, numbered logs with the 076 reservation, and empty evidence directory matched.
pr/m4-halt-1-report.md  7a9e3a20d2f8d5b006b694f753ecc8cf979c6027fb9835411251781149ebfd62

Current branch build/3b-m4-r1, HEAD 7ec47abee9d517d8ad8537650fbdf356561b850d. Clean index and worktree, including untracked files. Empty stash.

3. Baseline

Precondition 6 passed. Frozen install exited 0 at 20:41:00 UTC, one-minute load 1.28. The lockfile SHA-256 before and after was a4456b4e2133404912b477ccf0196e4cfa41aed132f117d5ef85d4a25ce99830. Git checkout restored the installer’s executable-bit change on packages/founder-act/src/main.ts. TypeScript ran 20:41:23 through 20:41:27 UTC at one-minute load 1.47 and exited 0 with no diagnostics.

069-baseline-install.log  8a746c61597dcb0c4cbea509b87d17316a0cceb85f26d7a666efc2f4de8d9a73

070-install-state.log  9f5656ac4cdf5205fb02ae34a79cd1831dbbaf15d8aa69d23a624295686e7bff

071-install-restore.log  de3ac4cefacd541251ecee65fbad458bb7e99d1f22944c14fea59b0086b16a82

072-baseline-types.log  8f0cd4e233bf834711a43affbadfee317a115edaf8f4fed1c89e22eaab9f0876

The separately logged runtime check preceded the wait. The wait and suite shared an approval as permitted. One-minute readings were 2.70, 3.53, 3.28, 2.28 and 1.89. The suite also began at 1.89. Start 20:46:04 UTC. End 20:50:45 UTC. Exit 0.

074-baseline-wait.log  01e1f2ab5201bcb0186862852450c3e48f596ad29033f456afc0cc47194e3e89

075-baseline-suite.log  adb0d3fd847897434b6a61d22d8d304c5b43fb03acc468707069966b60fc8f39

 2159 pass
 0 fail
 28752 expect() calls

Bun reported 2159 tests across 178 files in 281.12 seconds. Its complete timing line is in the suite log above. The base-list log accounts for 2159 passing results across 178 named files. The floor was met. No listing rerun was required.

094-base-list.log  5a50c7506b8e4bf7d10b7490d25dc719382f0b0ecb70f3cb92e57db655ddf48f

4. Requirements, tests and breaks

R1 is committed. Governance focus with a client accepts p, r and c to choose a verb. Enter reads a fresh snapshot and sends one corresponding request with a new command ID. A disconnected or unreadable snapshot produces the existing honest status word. Focus loss and cancellation clear the choice, and input during the request is ignored. Pause and close use the fixed reason Operator confirmed session control. The committed implementation and task detail are partial M4 work.

Tests in test/phase3b/m4-controls.test.tsx, B22 item 1 including the confirmation-time command observations. Corrected run in log 129. Six pass, zero fail, 43 assertions. React emitted act warnings.

(pass) Governance selects, replaces, cancels and confirms one control

(pass) Leaving governance cancels selection and other panes send no control

(pass) Without a client governance preserves the legacy bytes

(pass) Confirmation reads the current session and sends one real founder command

(pass) Failed and disconnected confirmation reads send nothing and show their status

(pass) An outstanding confirmation ignores further controls

R1 proof at deliberate breaks. Each test file ran in isolation. The failure logs preserve the complete output including the assertion, sequence, load and times. The following entries give the other test results and each working-file digest after restoration.

Break 1a
logs/140-1a-diff.log  042b134ef8ebcf1e2cf4d23329cb2855b821c57afaaf4d7638c7e7008136749c
logs/143-1a-test.log  2ef19d7b14479e8c6838efb6a5a684e5c94dca462a9c8d974cd4bf2f66cde74a
logs/144-1a-assertion.log  6c1dcb49716c4156c37a2e16bc37ce3b718a7fafeb9130fabf9790b8ce7a3e9a

(fail) Governance selects, replaces, cancels and confirms one control
      at <anonymous> (/Users/michaeldaley/builds/m4-r1/tui/test/phase3b/m4-controls.test.tsx:18:22)
(fail) Leaving governance cancels selection and other panes send no control
(pass) Without a client governance preserves the legacy bytes
(fail) Confirmation reads the current session and sends one real founder command
(pass) Failed and disconnected confirmation reads send nothing and show their status
(pass) An outstanding confirmation ignores further controls
logs/145-1a-restore.log  771745c6e3045a0c17baae54015ac703a4af2c217ff2d5a3e63fcbe9631fa10b
a13863589970a1996645bbb11dc8a2c136d8dc986663c1e627ae8a67ebf23b92  tui/apps/madbridge/src/tui/live/session-control.ts

Break 1b
logs/148-1b-diff.log  acf98f43e39ed0c9d7c747a5527a1dfa4bb62c68f3c844a92ad1b830730cd790
logs/151-1b-test.log  e586d542753fd4c929a9ed715bf956dc1ec3a6b6d06d2477b5aa6af8958b1349
logs/152-1b-assertion.log  49aff271a7833ebb90e92c3944148976eba147bb998a3b3c22eee0ac252e9780

(fail) Governance selects, replaces, cancels and confirms one control
      at <anonymous> (/Users/michaeldaley/builds/m4-r1/tui/test/phase3b/m4-controls.test.tsx:15:20)
(fail) Leaving governance cancels selection and other panes send no control
(pass) Without a client governance preserves the legacy bytes
(pass) Confirmation reads the current session and sends one real founder command
(pass) Failed and disconnected confirmation reads send nothing and show their status
(fail) An outstanding confirmation ignores further controls
logs/153-1b-restore.log  f041eb5f337163d980f91d42cda8b3f856cc84102ab3f0564ba46972dc22dd3a
a13863589970a1996645bbb11dc8a2c136d8dc986663c1e627ae8a67ebf23b92  tui/apps/madbridge/src/tui/live/session-control.ts

Break 1c
logs/156-1c-diff.log  a6fb9b2976c1d61df508b40a371b6e41cc09004e7dc65d4d905e43b69d4dc7f6
logs/159-1c-test.log  54e975fbcc6fe6c5fc171ff8d44ec423b7137a9fc6182541e2e77d12299589b2
logs/160-1c-assertion.log  30ebe56311e4ab0961a08d531e131d1fec9e084f66236bf402ab426dcc58949a

(fail) Governance selects, replaces, cancels and confirms one control
      at <anonymous> (/Users/michaeldaley/builds/m4-r1/tui/test/phase3b/m4-controls.test.tsx:22:22)
(pass) Leaving governance cancels selection and other panes send no control
(pass) Without a client governance preserves the legacy bytes
(pass) Confirmation reads the current session and sends one real founder command
(pass) Failed and disconnected confirmation reads send nothing and show their status
(pass) An outstanding confirmation ignores further controls
logs/161-1c-restore.log  e59fcb33140eaf2083bc128262f529b2b6df6dfef625e00c3c9b7275ddbe90e7
a13863589970a1996645bbb11dc8a2c136d8dc986663c1e627ae8a67ebf23b92  tui/apps/madbridge/src/tui/live/session-control.ts

Break 1d
logs/164-1d-diff.log  909cf864cc1340a4aac08811532afe68b66404099574636211282cdc028e0453
logs/167-1d-test.log  8a5daf535f170cd67332da7848d059beae1455c241be73b352e6a8936600507e
logs/168-1d-assertion.log  fe554c6dbb27e536b8b2f2dc06214860f8d501746fe3bbad8a51f8989051192b

(fail) Governance selects, replaces, cancels and confirms one control
      at <anonymous> (/Users/michaeldaley/builds/m4-r1/tui/test/phase3b/m4-controls.test.tsx:32:30)
(pass) Leaving governance cancels selection and other panes send no control
(pass) Without a client governance preserves the legacy bytes
(fail) Confirmation reads the current session and sends one real founder command
      at <anonymous> (/Users/michaeldaley/builds/m4-r1/tui/test/phase3b/m4-controls.test.tsx:83:23)
(pass) Failed and disconnected confirmation reads send nothing and show their status
(pass) An outstanding confirmation ignores further controls
logs/169-1d-restore.log  f8f7864e029f3d9b060a736f0fa5c90d1fdffd3eb10ba536744a269e39aa0dda
a13863589970a1996645bbb11dc8a2c136d8dc986663c1e627ae8a67ebf23b92  tui/apps/madbridge/src/tui/live/session-control.ts

Break 1e
logs/172-1e-diff.log  9896bcd63258b2d3e0447de00eb67cf41e693eebac331b7a6c37d14c5644b997
logs/175-1e-test.log  c826c81e9cc1d960d3d646b3d2c4a7979bbdb27e8d16b6838725616736b4920b
logs/176-1e-assertion.log  32169cb3ba88393348e8a33b1762a1fefe859908bd5cfd1724d649a94d9aa2f5

(fail) Governance selects, replaces, cancels and confirms one control
      at <anonymous> (/Users/michaeldaley/builds/m4-r1/tui/test/phase3b/m4-controls.test.tsx:31:22)
(pass) Leaving governance cancels selection and other panes send no control
(pass) Without a client governance preserves the legacy bytes
(fail) Confirmation reads the current session and sends one real founder command
(pass) Failed and disconnected confirmation reads send nothing and show their status
(fail) An outstanding confirmation ignores further controls
logs/177-1e-restore.log  2c74ce2deb12197f6ed8f04c848add5f1add39eccfd7cf7d1dcdf88be3c7173c
a13863589970a1996645bbb11dc8a2c136d8dc986663c1e627ae8a67ebf23b92  tui/apps/madbridge/src/tui/live/session-control.ts

Break 1f
logs/180-1f-diff.log  dacf4b7a6b6ac569d139020fb05836b556c71847b85998d3079316c2870c962b
logs/185-1f-test.log  8e34b0c0a42d1b2d6b5739a73d9e8fa7947a18af8251bc24f13087917ed95389
logs/186-1f-assertion.log  0b59a5eab61f548debae2d46b62444cd0072ce49b8e83a359b2541f9b2af7bb0

(pass) Governance selects, replaces, cancels and confirms one control
(fail) Leaving governance cancels selection and other panes send no control
      at <anonymous> (/Users/michaeldaley/builds/m4-r1/tui/test/phase3b/m4-controls.test.tsx:57:43)
(pass) Without a client governance preserves the legacy bytes
(pass) Confirmation reads the current session and sends one real founder command
(pass) Failed and disconnected confirmation reads send nothing and show their status
(pass) An outstanding confirmation ignores further controls
logs/187-1f-restore.log  95c2a0e71408d683f1e651d42085c07d9177db5637c59afc8828eff949f94856
484f00284c6f8b5ad279bc165b2a73740d64312905740a3524f079f3a068c8ee  tui/apps/madbridge/src/tui/App.tsx

Break 1g
logs/190-1g-diff.log  54d052fe0c954d1dc931c827951554549a6e65f41ef6d3d0071ef7cfa5255691
logs/209-1g-test.log  1e060a28e7141b0673ec9967676e8021af47764e82ed7310c3c05064476e0d72
logs/210-1g-assertion.log  06648c2ec7972c3402a357f8beaff0e51a286d41d9ac1f0700109e5a321c2be6

(pass) Governance selects, replaces, cancels and confirms one control
(pass) Leaving governance cancels selection and other panes send no control
(fail) Without a client governance preserves the legacy bytes
      at <anonymous> (/Users/michaeldaley/builds/m4-r1/tui/test/phase3b/m4-controls.test.tsx:68:19)
(pass) Confirmation reads the current session and sends one real founder command
(pass) Failed and disconnected confirmation reads send nothing and show their status
(pass) An outstanding confirmation ignores further controls
logs/211-1g-restore.log  d7b2b958b77349288f3f6b60cf4a8e3d0d9f724b312eb2e7c37d23847f002652
484f00284c6f8b5ad279bc165b2a73740d64312905740a3524f079f3a068c8ee  tui/apps/madbridge/src/tui/App.tsx

Remaining R1 breaks 1h through 1l are pending. R2 through R8 are pending. No further break was declined at halt 2.

R2 blocker at the binding base and at HEAD. A13 item 3 describes close as returning only after governed processes are gone. B18 item 3 requires that ordering. The Phase 3A design at line 1880 requires session_closed to be appended after the processes are gone.
In apps/madbridge/src/tui/live/composition.ts lines 72 to 84 the live build presents its client. The separate closeActive teardown drains host facts at lines 43 to 52. It is outside the TUI command’s request path.
packages/supervisor/src/build.ts lines 562 to 574 construct the public build with empty overrides. Lines 607 to 608 and 698 to 709 select its default termination callback. This closes stdin, calls killPgid for each host and returns. Neither call waits for process exit. Each call is inside a catch that discards errors.
packages/broker/src/pty-host-supervisor.ts lines 506 to 511 close and flush the sink. Lines 789 to 796 issue the process-group signal. Lines 304 to 310 identify proc.exited as the authoritative host-death signal. The default terminator does not observe it.
packages/broker/src/runtime-broker.ts lines 371 to 374 await only that callback between token invalidation and the session_closed ledger row. packages/broker/src/in-process-client.ts lines 391 to 395 then return success. PaneClient in App.tsx lines 120 to 122 has request, getSnapshot, subscribe and output. Output ends only on client closure under in-process-client.ts lines 315 to 316. The TUI has no process-exit observation on which to condition the command result.
B23 protects the supervisor, the runtime broker and the existing composition. Changes to the in-process client are authorized only for approval dispatch. The supervisor build file also has the verified Phase 3A digest pin. The exit guarantee cannot be added to the permitted TUI files. Source inspection establishes the missing ordering. No experiment timed a process exiting after a close result.
logs/196-halt-two-source.log  d5e3beb5400b209764bd5ac058d4849e62b05a6f3d0837b1b72a170346409d63
logs/197-close-receipts.log  a9e425b34a65af983fdd258a4c46996b514dea717fd27bbec3d1792893703823

5. Golden files
none

6. Commits in branch order
3dfb6681e998f52cb1c787b75a93afe468cd9ae8 97b8b4c67a4170c942dc1c3db96379783f718773 docs(verification): open the M4 build log with its task detail
7ec47abee9d517d8ad8537650fbdf356561b850d 3dfb6681e998f52cb1c787b75a93afe468cd9ae8 feat(tui): confirm session controls from governance focus
The message-width and final-trailer checks passed for both commits.
logs/093-opening-message-check.log  941bd2551463dd8bb379dc03bea4e7faa1a0be3b497b91fe7e23aa5b92dc47d9
logs/131-r1-message-check.log  00cdac4d5f150ab1e315d2b48d29e5fdf3e358f1a1752b85425586e4c7518819

7. Evidence
The R8 scripts, source transcripts, manifest and evidence packet are pending. The evidence directory is empty.

8. Full run
Pending. Only the baseline ran the entire suite. The head has six new tests in one new file.

9. B25 gates
Pending. No head certification result.

10. Changed paths, stat and diff
M	apps/madbridge/src/tui/App.tsx
A	apps/madbridge/src/tui/live/session-control.ts
M	apps/madbridge/src/tui/panes/GovernancePane.tsx
A	docs/verification/phase-3b-m4-build-log.md
A	test/phase3b/m4-controls.test.tsx
A	test/phase3b/m4-view.tsx
apps/madbridge/src/tui/App.tsx                  |   13 +-
 apps/madbridge/src/tui/live/session-control.ts  |   66 +
 apps/madbridge/src/tui/panes/GovernancePane.tsx |    5 +-
 docs/verification/phase-3b-m4-build-log.md      | 1774 +++++++++++++++++++++++
 test/phase3b/m4-controls.test.tsx               |  141 ++
 test/phase3b/m4-view.tsx                        |   40 +
 6 files changed, 2034 insertions(+), 5 deletions(-)
The complete diff apart from the build log is in logs/203-halt-diff.log  86ace70273a14c3aff658c840fe2b50fe55737a7399edd0e55bbb1502f6361af.

11. Deliverables
Opening build log at HEAD  tui/docs/verification/phase-3b-m4-build-log.md  649961f44e66ae089b6b112e99c20f4c86b4febb90b648c841a58d5947d04fbb
Evidence packet, PR title and PR body are pending. Attribution-shape checks are pending. The report checksum accompanies this file externally.

12. Corrections, deviations and log receipts
First halt before the opening commit. Break 6.9a was declined because it required exercising and recording a bypass of executable hash verification in the real launch path. Break 6.11 was declined because it required exercising and recording a bypass of attestation in the real launch path. The Founder assigned both to himself in the signed first resume message. The builder applied neither. They remain pending at delivery.
At 15:30 local the exec for logs 016 through 054 stored 39 authority filenames as data. Nothing loaded that list. The Founder allowed the one call under item 2e and retained it for review. Log 076 was reserved for a second wait and unused. At the first halt, 097 recorded a sandbox refusal at an optional simultaneous checksum destination. Log 098 recorded the B11 item 5 receipt correction. Logs 087 and 088 had unsuccessful text searches, and the joined excerpt in 089 is documented in the first report.
R1 precommit correction under B11 item 1. In log 122 a no-client test sampled the received bytes before Escape had been decoded, and the real founder-command test left its fixture paused for direct teardown. Four tests passed and two failed. The reducer reported: session_closing requires phase active, found paused. A key event receipt now precedes the byte assertion, and teardown resumes the test fixture before closing. Log 126 passed all six tests. The observer was then changed to register and remove its own listener, and assertion order was refined. Log 129 passed all six tests with 43 assertions. The committed tests retain the original assertions. The log references preserve failure text and timings.
logs/122-r1-test.log  a485fb71a10a471820f6ed86a3bd7944cc055ea31920bf83448d5e415a6478c9
logs/126-r1-corrected-test.log  1bfb0b4e6ff43e846c67882892985c7cb68410befb13815c4a848823f489fe79
logs/129-r1-final-test.log  c78a435cc07214a1781ab4edc20421b6060cceafca39b100bee3bbbe0b34de89
Log 206 is an empty report-preparation command that exited zero and generated no deliverable. No golden change or additional correction commit. The halt occurred while the previously approved break 1g was in progress. The next break was never started. No production start, provider call, push, PR or certification-host action occurred.

Completed numbered logs preceding report generation, with SHA-256. The current report-generation and final-verification receipts follow outside the report.

logs/001-governed-version.log  f7477ad4d3950b0da92b8ffab7ef76b07b1e82b464d2a4d35b9e3591cef082c9
logs/002-pwd.log  cfebfbfd86f4f91513634ac3323d27f2c91b8e0fa4996a545926638aab48487c
logs/003-branch.log  d4279355bdf8ff596658fd203a2d0e0972e7c303452e1eefe0878e2f7eb083f4
logs/004-head.log  0bb6114e6a56500f22d7e21f400e224e17dc52c0c962070e9ee25a63c832835c
logs/005-git-name.log  e57f4a2dcf12c477d21458b11cb6513e32a15d8339a2510047bc16b4daa224cd
logs/006-git-email.log  f05bedf42f4ebe582fdcfde019955aba1c211d2345a48026850808d812a83cd3
logs/007-runtime.log  12a4e1187b5e4138ce51698eb669d247fae80b6afe5bfcdfc59ba09f06ee97ca
logs/008-origin-main.log  1e2ccf64b3299d86873352a6c489b41282d0891a208848c38f7ab16e1e3501bf
logs/009-base-paths.log  e786eec6e112b4ba8e682f991b10c34dcf23ed9868db3a7f2fcb3ca3ae8cb391
logs/010-status.log  24424c0657b3c1e558165b2dce97d557c5e317c51385531d9e2318586053f2bc
logs/011-stash.log  d832f087880f68c57d8222fbc4c56da05bcda30d66357c25e9c3cf70c330719f
logs/012-remotes.log  4405b222b1250dfa2076afcc71df9d82e68ecdcd56c5e8130ab4e6249340a97a
logs/013-inventory.log  7cb8d0ead94e1d5005f6a2737d94314a2b09d6939406b0949cd27de7b73e23e2
logs/014-prompt.log  60fe0f6eac84c9af9799d26cc69d628319407f8d75044932f2a10d7616d12121
logs/015-platform.log  1d38c94f0169a1a4eb8c575159618ee2487d87444192a5dc77b9d8105e7fe3cb
logs/016-authority.log  d99f06a07e3ff13597177a24d9aa9301a3a714e09f8237cc344ae13450cb98be
logs/017-authority.log  08a2b2ef6f34a4012ed84618e61e42fd6d0ff241154b33809bcf85b3d4e01258
logs/018-authority.log  ee27d931b05a557d19cd81fcc9cbca44cfeb675d604f57b259b7e770115c7e3a
logs/019-authority.log  14e63b223a991fad41dfcdac8635f260c31bbc00335d6aa79ee9042885bdba69
logs/020-authority.log  951b67a0f9f5dfb680b7c2fff02ba646ad4fd528dbe99ae994386962333ccbc8
logs/021-authority.log  0e90594054552b0382418e229c671f9c799c1b46cae2aa1ffa35c53792eed619
logs/022-authority.log  18b229de79ae18156dd95ecae6576a932d3706d7bb86bfe1174b30d35bd76dee
logs/023-authority.log  f3291006ace5c389ec4d72ec77f26e648bfb51c9fdae7aa2edd95e7179095210
logs/024-authority.log  d3ffa03751a634b84672d24ecaac970c00d4e87c5b7594d31f0f75df76b36e5b
logs/025-authority.log  aba5363d77745681a49ec35ae1f437a9c74b57cc4fe8b3e8480b424f6aabef7c
logs/026-authority.log  45d8f948eb4ff41e933d0686837e8837c2473216997330f60a69de8b527f203a
logs/027-authority.log  7fb4193317a1c53e45d1a20d80c37eeeacb0999c6bcd4892ca6b38b2f70f9b3c
logs/028-authority.log  ed10aa347b470fc094d66a201c4b5bef0d4bde7072af6a25520610039f2e0b45
logs/029-authority.log  f1c422baec2427ae0a2d18f29def84b5becd9a95c3fe2b3a6d0ad65873d81503
logs/030-authority.log  3496bac58abcb5232a4072b917ff1c5d729235946da82e989c29beb2c0e1d179
logs/031-authority.log  65eb9d9237314ddc0537a1cbe8e682761535dbc0ab0112e780e853a92afc5a80
logs/032-authority.log  185cdf496eb501096fbbba9fbee41b526a9cfb2fd3a58c699e82bdb804fa246e
logs/033-authority.log  e5e4631449029e1ffb368313aa77f603717982dcbb2fd68dc3d7df079a39faca
logs/034-authority.log  d638110515e81a0299aaf4e555296e873881513d656d727e003a11c436e2dd41
logs/035-authority.log  04da455e951915eec36c32506bfd0fe91b28d533922814f3597f8f6aac7ec044
logs/036-authority.log  6ce33da61a4894eb398658ba64f733c923cc8daea8c6511784359dc28edc05b8
logs/037-authority.log  a3de6db4ad41cb797d251100964c5641e23fad4d7019470af84e782cb86eea5a
logs/038-authority.log  491198810645d6b4488903eb4620a325a85632269302d0954bb216e66904bb2b
logs/039-authority.log  309dbce7c95ca29b5610c580454eb6fa88eae7e0c0d113091b2874db8265ec2a
logs/040-authority.log  e47ea3b56dc8421cd4527a1a94cbfda0c439d94a5b07c38d580684ca6dce13ef
logs/041-authority.log  6c37464b3de60bb74e464e3d4fe04b1e24105110112eac95c54945a9282510bb
logs/042-authority.log  80021b0c1a1098e478e5ab38c759b2ae2c86314318fcd67a35056637d804240d
logs/043-authority.log  f1ff8fbd51a5ab6635a4d5ac50a92912477d1b0db11d006003382d6f30e9b0cc
logs/044-authority.log  58535a68ef9aed445085ec2e08c9c99895e9afebaba596d943e57e1107417c5d
logs/045-authority.log  7bdf3feffa84cad2404b62db3be3e4dfa90bc3072325a87944c46f2f32c818e9
logs/046-authority.log  08297d56188fba3dada881f5e93ef23ff01ba7bb481b815c52401ed0cd61a482
logs/047-authority.log  e92456f497608f328a77a9f76966d99d83aecff96461b33fd6af6fca379c99f2
logs/048-authority.log  9228c27828913b2f4c14e1d5ab11a1f18b4ea10ec8fc1c4071ade3a97ab9b880
logs/049-authority.log  bccc8997e9bbb73db9ea2d93d5c7f7e6eb80d857d2a2b00324430bf63a2f2705
logs/050-authority.log  c0a3cfc90303e706ae0f19db1e3396b36d3b818f905f1f59caa41dbb1e63136a
logs/051-authority.log  53d974bdb8ece8e8e0347447041938add2a1ad4edf924c83b0db226a14557c48
logs/052-authority.log  045cebb755c1bff258b1843f5bf961f113270bb89a662c22e08e495d28c91463
logs/053-authority.log  c42f6b5a55c3eb1f333be9cb26b18b73ddfa746a91b5d44694a1265180d3f457
logs/054-authority.log  7739439fb7dc3b2549aa0daff1463df382eb80b0090cc135bd28a9761e045d39
logs/055-record-ruling.log  160586c46810bb81e6560a936a9caa7e14bd4530b836d321b147e5fcaa395b12
logs/056-commission-clauses.log  5b659ca9275b088f0cf22cd724b954e7e2f2602823f5f81946a55222c303a8ee
logs/057-authority-check.log  71095c7d19cdbacab72618d6321d9fc04bc1278a0f087c0ed16b2c889a12492a
logs/058-code-citations.log  97694a72411a321a3b8b462eda9d8501922c11e814b0ca4249b7746f188c2112
logs/059-live-importers.log  c2c4c716ffdd55294261e5deb1b2e9785831b268f0c9d0b1f2b07575ed18b1c7
logs/060-live-calls.log  2972c1c669e829f7c4beb18a1fb99bb9ac60f73a70a90034f7aeadee3d63979b
logs/061-supervisor-importers.log  692db7fc05c52a76737033299e3aafe166bace0675210ea245b2dd83c4eb96d6
logs/062-test-seams.log  8b983635bc43ab550a45024b5956eb862c8d04561152f3586a846c02fce66cf6
logs/063-digest-pins.log  ae4c9d90da568826d6224d4a7c389955b4b802d0b361454cf3a38871a1345dd5
logs/064-signatures.log  6d2d6c02c0326adf1744beaf5bc0844be4942e8771cd398ae67a495b87249889
logs/065-adapter-outcomes.log  035a84cc7cab088560c94f612b1512327e99919c1f7c823b64783d05f6ba0aaf
logs/066-composition-and-fixtures.log  e148783dcc99879d7eb8c7fad7f47192c01d518df462f2cd92f55382c30598f1
logs/067-surface-and-export.log  9daa69a2908363e138d727c58a3f8ee089133d8009c5f29566982f9faa75f2c2
logs/068-event-projection.log  bfd052bf09c97cdbdfe9b39c2662a131ac9ba5ba96ef37bf14029f04cd34262b
logs/069-baseline-install.log  8a746c61597dcb0c4cbea509b87d17316a0cceb85f26d7a666efc2f4de8d9a73
logs/070-install-state.log  9f5656ac4cdf5205fb02ae34a79cd1831dbbaf15d8aa69d23a624295686e7bff
logs/071-install-restore.log  de3ac4cefacd541251ecee65fbad458bb7e99d1f22944c14fea59b0086b16a82
logs/072-baseline-types.log  8f0cd4e233bf834711a43affbadfee317a115edaf8f4fed1c89e22eaab9f0876
logs/073-suite-runtime.log  fb1ae9611aed11ad71c115d5efaac6e97a71ef5ed6456b10fc6b77ee6fbd10e8
logs/074-baseline-wait.log  01e1f2ab5201bcb0186862852450c3e48f596ad29033f456afc0cc47194e3e89
logs/075-baseline-suite.log  adb0d3fd847897434b6a61d22d8d304c5b43fb03acc468707069966b60fc8f39
logs/077-integration-details.log  b6907bbdaba094cc74b331f055416ae264ad4cafc887d82e68f133dba057798a
logs/078-admission-and-fixture.log  85e3008bd739e23d1574a70f37bb3dc86af8ac4498b44062b1bef73a10691870
logs/079-base-coverage.log  4320add984ba282216df810f711d6014a44367edfd1c17c676624763095aa0ad
logs/080-base-contracts.log  440b161d9d70833a4c7cf689c5791d7c1c0623049a49ba759db06e5ee5717514
logs/081-work-dir.log  37077289a2cf0b790b3688089297de1be1d08ff9fcd919133a22e23ab3d02ef3
logs/082-observation-details.log  f948ef94001b4375fb093405c5c8973bd20e5d0d161a3a58639c513a36a0f614
logs/083-control-observations.log  f62098564731778fa29159b8fd6614ce8f23cf726d033507c87662c7f89bd168
logs/084-task-detail-draft.log  7bfcbd22f110740d8bf588b6df8d0937be62f9f3af40287314243699fb9830fd
logs/085-test-detail-draft.log  315c2f82d8007d6e2005dc730d10baae7078eaa8126df4ed168295f7ca58a751
logs/086-record-helpers.log  e4d504b967f90ba38f485b21c3855f85714ff6f9593783c0a315ab538383800f
logs/087-focus-effects.log  7adb1394e93f9d4885d435e5e80eaea5f962db32702a49888a27706fe5206a41
logs/088-focus-effects-source.log  46ad98c544bdcab8194b95c30336ae82543369946496dc64527f0f06f00bb907
logs/089-receipt.log  e24a757182e2cd8402c01979bbe04afa7213dfd32d81c0f6d165d95d41110606
logs/090-prompt-structure.log  24695bdb6f3e0160ea8aa463c02ec317f5da5c431599c0555d5993e1c13f7794
logs/091-prompt-clauses.log  c9ea977cf4abfe4d2d5e2afcd23a9e2b14af2d4cc4c86748a8d524c03b95a3b7
logs/092-opening-message.log  338340f1fb3d1782bc175f6cb2629322b4a1429ae1d77cdf0b749dff8b7ed319
logs/093-opening-message-check.log  941bd2551463dd8bb379dc03bea4e7faa1a0be3b497b91fe7e23aa5b92dc47d9
logs/094-base-list.log  5a50c7506b8e4bf7d10b7490d25dc719382f0b0ecb70f3cb92e57db655ddf48f
logs/095-halt-state.log  beb5b5a8fca07bbf8bc8f3162887c7a48d678e028cec2b483fad2e34ff025bd4
logs/096-halt-report.log  3b87ed549a901175f668882fc909d06672a0dd016abb2a9cfb640f412582f323
logs/097-halt-receipt.log  ae9c588ae56203237324b41b9068ce20cf308284155f412bacd3ca0500c48686
logs/098-report-correction.log  4355ac495505d9cef357a9d6696a8f8fa13eb8ff597d6d1c56648e1799bc07be
logs/099-prompt-check.log  0336710d002797fd8580c4af13d26056cd702b07a3b6d6d074f0f1db22394a4e
logs/100-prompt-inventory.log  6086b89576c5d2e9bee88b5cc58492a0d46a81dee1bab8e040ed84c3253834c9
logs/101-governed-version.log  83b2d9c58ce991aea4dabec16fb77a1636ca6c1c72215f44f81a5c8a7e61582d
logs/102-head.log  a5f42e654640199e65f989379403b3984a4b7933570494bc4d39ea307ababdd7
logs/103-branch.log  18d983629e54dd4cdd4f7d84324215acf2c171eb240b2f0ce1433c863b4f67ef
logs/104-tree.log  9acd4f88bde012d6778687ef05340ad75edd88eedf136294ddd4b95c0c7b8349
logs/105-stash.log  e36c133ef6e6915c5b7e02869306058179cf890a3b4b24441bee8e974f9d9e09
logs/106-pr-inventory.log  610e2ac41718424f46937a531b705318c459ca8c69356988857689409befeeec
logs/107-halt-hash.log  46ab67ef53dfdf21af96157322b864f24337b6fc46e1134aa92f4c34cf8b3ba8
logs/108-log-inventory.log  5c3db6ee6cdfdbd67dabfe5be6dd7795cfdc1c293e604a2042b73a483ab64a4f
logs/109-evidence-inventory.log  4576eda183ff44dd2bce511290c20b394cc2c60535ae1e85609f06bf1d9441e9
logs/110-resume-design.log  e1f651c576c4c65f68c282405381431f2ea708c3f39d2be0d7532062143c5410
logs/111-open-log.log  2796ce0aa2943abbf07034ac3e64be91a295d81651c9df620959ddd7b8efbeea
logs/112-stage-opening.log  ca511340d7db27912398fb0c8f2fb567a886ec3feb4c5ca4154d69673e7a305e
logs/113-opening-check.log  e8eca8db1c387dbd356f786b77d2404f82be1097759328f368dfc161bce553c5
logs/114-commit-opening.log  d10c3da77efc8a2426379d8e2216b9d0326c7c6d48a0672fe60dd879ae09b1a2
logs/115-opening-head.log  bd9df8fbcbc8feb1867fa49390cc1f857b0292819dc0decae3df30f442f912d7
logs/116-r1-surface.log  dea12808c9ce5d83de47ac7450aa42267c3ae5c543d3abad0e8baabffef90b3c
logs/117-r1-test-interface.log  98555538dea9d34058b62f99ac5d78d801b0226936d8bb8656f7210388bdd210
logs/118-r1-tests.log  15601ea35b2ea74206e8aaa82517e87a1069fa1a227fb17ce8d421b9c8a45b8a
logs/119-logging.log  a3ccedaf29d4d41f20c80301952dca1f16c0cfd7576bd13df54e404b2807c867
logs/120-r1-runtime.log  3c09c2053746a2d0bef5186a6c379ef0a4d4211ece38f5ad477584f7832861fe
logs/121-r1-wait.log  182a190daff714f882bc24b928fa37117290790a0ab5602963bf1cce95bfe7a9
logs/122-r1-test.log  a485fb71a10a471820f6ed86a3bd7944cc055ea31920bf83448d5e415a6478c9
logs/123-r1-failure-cause.log  09b09f7e20591ea72c743de45f153026bd4e14e7ccd3130ba889ae90bd9ebabb
logs/124-r1-fix.log  9bf511ccae9f2bf42f935ad74440be390478b5ae1535d3e273cf5d238ec57d2d
logs/125-r1-corrected-wait.log  4f611dfabb5783aea13060ef3961a06d816b4960b9125d0a8fa7a509452ff974
logs/126-r1-corrected-test.log  1bfb0b4e6ff43e846c67882892985c7cb68410befb13815c4a848823f489fe79
logs/127-r1-events.log  e52fe154aef6888187147b83791e425459f84bbe89e26e63559e54b0111d3a00
logs/128-r1-final-wait.log  14c7d7d4eddeb2cae698a4df0151cdcfc485523053c1e02b0b549b0a7e0fdcd4
logs/129-r1-final-test.log  c78a435cc07214a1781ab4edc20421b6060cceafca39b100bee3bbbe0b34de89
logs/130-r1-message.log  b6712b3005fc695134ce0590e1ff8f643834c6cb810da491e1f3ed0f3997a358
logs/131-r1-message-check.log  00cdac4d5f150ab1e315d2b48d29e5fdf3e358f1a1752b85425586e4c7518819
logs/132-r1-stage.log  241c1db4f8ed3f7b30e0b7f45741f36843c1ef9920b457dae937812549991e41
logs/133-r1-diff-check.log  f18c0becf3f11ed34e93ebf95d5395c4153ce30fde70b82800364faa6d92cb9b
logs/134-r1-commit.log  a082666a95b98677bbaab80a61001a26683a992a68aa862b722c348f1fb24b82
logs/135-r1-head.log  385fd24a3d022f057b651ce8dd56b14cb432b5a043757ad0b9211f09ab1f1c85
logs/136-r1-assertions.log  64a6f40dd8880872cd0086b38bc8f4cc090eb0e3c8cdc01121d81b0b18408965
logs/137-break-receipt-tools.log  416a75fa5f610e9109a31178aa167a542e2c822525201e8da036c75741a2d305
logs/138-break-edit-helper.log  c8be9d0e2fe1a2f56f682b38ac7894d8817b08b396c3125199eca957beb7f217
logs/139-1a-change.log  1dd73816afca86a037635e0db6fbd8184a6cb860bd5e9d7c8f6d90845454ab64
logs/140-1a-diff.log  042b134ef8ebcf1e2cf4d23329cb2855b821c57afaaf4d7638c7e7008136749c
logs/141-1a-runtime.log  950146d039480ccfc02cad97c76acd52b1a1c0b59f41610fb8a5efae7a5d09c2
logs/142-1a-wait.log  c25c351fdf7c14f9df0d3bbc5d277f8d050d613b90641dafa26cb7779b52d764
logs/143-1a-test.log  2ef19d7b14479e8c6838efb6a5a684e5c94dca462a9c8d974cd4bf2f66cde74a
logs/144-1a-assertion.log  6c1dcb49716c4156c37a2e16bc37ce3b718a7fafeb9130fabf9790b8ce7a3e9a
logs/145-1a-restore.log  771745c6e3045a0c17baae54015ac703a4af2c217ff2d5a3e63fcbe9631fa10b
logs/146-1b-previous.log  6c1dcb49716c4156c37a2e16bc37ce3b718a7fafeb9130fabf9790b8ce7a3e9a
logs/147-1b-change.log  3306e690c041c7486c6401a35d539e92ac696a2d9195b3b90bb0f5b7468cf370
logs/148-1b-diff.log  acf98f43e39ed0c9d7c747a5527a1dfa4bb62c68f3c844a92ad1b830730cd790
logs/149-1b-runtime.log  67cbc7264430f33f1a9ae5825e01f61f94942df7e19c2281e2667222cf77a4ec
logs/150-1b-wait.log  58d705af24eb65cd74ad2508afed01b5d44ecb5d9da54ecd321db4e9b0a51f5c
logs/151-1b-test.log  e586d542753fd4c929a9ed715bf956dc1ec3a6b6d06d2477b5aa6af8958b1349
logs/152-1b-assertion.log  49aff271a7833ebb90e92c3944148976eba147bb998a3b3c22eee0ac252e9780
logs/153-1b-restore.log  f041eb5f337163d980f91d42cda8b3f856cc84102ab3f0564ba46972dc22dd3a
logs/154-1c-previous.log  49aff271a7833ebb90e92c3944148976eba147bb998a3b3c22eee0ac252e9780
logs/155-1c-change.log  60b6d882d3b72640d3cdf5c0b3479c498c700aee64f02247363303e93eaf254d
logs/156-1c-diff.log  a6fb9b2976c1d61df508b40a371b6e41cc09004e7dc65d4d905e43b69d4dc7f6
logs/157-1c-runtime.log  f0a582fecd42260ed5bfae2fdac4a466bef02b097f48cbf898b35410925eabc0
logs/158-1c-wait.log  65fe375f903f13f018af9a8b3d2afb80ad5f3eb1054ef9e51be410f976eef0ea
logs/159-1c-test.log  54e975fbcc6fe6c5fc171ff8d44ec423b7137a9fc6182541e2e77d12299589b2
logs/160-1c-assertion.log  30ebe56311e4ab0961a08d531e131d1fec9e084f66236bf402ab426dcc58949a
logs/161-1c-restore.log  e59fcb33140eaf2083bc128262f529b2b6df6dfef625e00c3c9b7275ddbe90e7
logs/162-1d-previous.log  30ebe56311e4ab0961a08d531e131d1fec9e084f66236bf402ab426dcc58949a
logs/163-1d-change.log  6b10fb5c5af4e494d7c1b726c79494c79e0065532dc64ecb429327a9cd9b136d
logs/164-1d-diff.log  909cf864cc1340a4aac08811532afe68b66404099574636211282cdc028e0453
logs/165-1d-runtime.log  7bf864a6b984a3af648ef021002984e0f5f6772d4fd3a82a6287cb387bd98307
logs/166-1d-wait.log  7e0b204bbcc6a8ba472e00d657d73297d0fe133cea41006dc30075ff06082e1b
logs/167-1d-test.log  8a5daf535f170cd67332da7848d059beae1455c241be73b352e6a8936600507e
logs/168-1d-assertion.log  fe554c6dbb27e536b8b2f2dc06214860f8d501746fe3bbad8a51f8989051192b
logs/169-1d-restore.log  f8f7864e029f3d9b060a736f0fa5c90d1fdffd3eb10ba536744a269e39aa0dda
logs/170-1e-previous.log  fe554c6dbb27e536b8b2f2dc06214860f8d501746fe3bbad8a51f8989051192b
logs/171-1e-change.log  561de6b2ed8d067a4400d284bc2dafeb3f56f4a34a93db1e02f564e288cd4a2b
logs/172-1e-diff.log  9896bcd63258b2d3e0447de00eb67cf41e693eebac331b7a6c37d14c5644b997
logs/173-1e-runtime.log  181440d2a8f9e29ddfd97bd63854ced1458fdd7371b406263d955a1dd71c0147
logs/174-1e-wait.log  0163e3916ad56bb8c5f38a4f87778f25c51855d04371ce4301e48c8f2d166017
logs/175-1e-test.log  c826c81e9cc1d960d3d646b3d2c4a7979bbdb27e8d16b6838725616736b4920b
logs/176-1e-assertion.log  32169cb3ba88393348e8a33b1762a1fefe859908bd5cfd1724d649a94d9aa2f5
logs/177-1e-restore.log  2c74ce2deb12197f6ed8f04c848add5f1add39eccfd7cf7d1dcdf88be3c7173c
logs/178-1f-previous.log  32169cb3ba88393348e8a33b1762a1fefe859908bd5cfd1724d649a94d9aa2f5
logs/179-1f-change.log  6f3b2aa97b6a18cd0655cac611d25bc4ddf93f7da44cce5fcad294f1c359e263
logs/180-1f-diff.log  dacf4b7a6b6ac569d139020fb05836b556c71847b85998d3079316c2870c962b
logs/181-1f-runtime.log  62dba41dc1600da1c5d747deef164f3752b92689b317d6dfe2d6eb045bdc02aa
logs/182-1f-wait.log  7f2c8769b05ce695bdf74fc716503a8aa32fe1cbda93be5531223d08e1fd7bc1
logs/183-control-observation-source.log  5deea0071ccc3c1305331713fcde739190b51ed50b2714c4c902d960b8e5c755
logs/184-lifecycle-evidence-source.log  59f57faa4f33b9345a9c3c64a6ff8e7bbde8e0919c1d34e8e46993c5709a34d4
logs/185-1f-test.log  8e34b0c0a42d1b2d6b5739a73d9e8fa7947a18af8251bc24f13087917ed95389
logs/186-1f-assertion.log  0b59a5eab61f548debae2d46b62444cd0072ce49b8e83a359b2541f9b2af7bb0
logs/187-1f-restore.log  95c2a0e71408d683f1e651d42085c07d9177db5637c59afc8828eff949f94856
logs/188-1g-previous.log  0b59a5eab61f548debae2d46b62444cd0072ce49b8e83a359b2541f9b2af7bb0
logs/189-1g-change.log  bc24e859757eeda49e292eda0f2b553de85ad345342248dcc604a8f72e8ac0d8
logs/190-1g-diff.log  54d052fe0c954d1dc931c827951554549a6e65f41ef6d3d0071ef7cfa5255691
logs/191-close-chain-inspection.log  6c4d0862616e270b7af91d43959d674a16a40946dcb6d997a2c5a078700d572c
logs/192-1g-runtime.log  e5c0dd5d1efec7972bd6d09a71d7a7c81adba3e4c7aeecd4c894fb483215912c
logs/193-1g-wait.log  2b5f3ef4538dbb563ae672d159e6ce163244ae2b1f7912d28d6e79986a297711
logs/194-close-operations.log  22d92a146664efe65df15f14006ea79714fd8b3d6e7ae02431dd666440b224a7
logs/195-halt-two-inventory.log  d01324010b16935958e6e7624a427eaa0df8d1b842ce283877b676ef0026acac
logs/196-halt-two-source.log  d5e3beb5400b209764bd5ac058d4849e62b05a6f3d0837b1b72a170346409d63
logs/197-close-receipts.log  a9e425b34a65af983fdd258a4c46996b514dea717fd27bbec3d1792893703823
logs/198-snapshot-exit-facts.log  051b1fa6f15cd74e9ca05829328194a1deb63576811132c012fe1c9674664032
logs/199-pending-1g.log  b182f2c6a3cac0433e03e6de19f177bce7208f73a9081f5653d276075a713dfd
logs/200-halt-inputs.log  00af00b16e144f54b005b07d32b8afc0dad049689c2a410d78d544e991e6362d
logs/201-halt-receipts.log  f7650056e1fc0d8f5c42faf34db879810e701390352f23b08b8d7c5621f8c228
logs/202-halt-terms.log  bab9e77ac7280d103e35eaa62b032e3aad3a15bd7c49f577543d6bc3eed13e71
logs/203-halt-diff.log  86ace70273a14c3aff658c840fe2b50fe55737a7399edd0e55bbb1502f6361af
logs/204-halt-details.log  15ad81209cda91b76630802a75e5f44bc4e07532896a18d2ba9f573470b7e8a2
logs/205-report-sources.log  3ffaf1d5fb2594624f7eb9d43512bd54fbe9ef2c5dc5c7e4d2f5f43b406dcfca
logs/206-prepare-halt-report.log  145da605113775f054657b9fca63eafee293069abb43c8bc0e0bf0330d7f0a42
logs/207-halt-report-program.log  4a731d6a2b9d3903eed873ff3d2c7a2c765568cfdb382c86d34f3149bd5bb28d
logs/208-pending-run-receipt.log  54b5e9433c63456681bd15ef840f91103fc4194090a48beb9e378584126d0e05
logs/209-1g-test.log  1e060a28e7141b0673ec9967676e8021af47764e82ed7310c3c05064476e0d72
logs/210-1g-assertion.log  06648c2ec7972c3402a357f8beaff0e51a286d41d9ac1f0700109e5a321c2be6
logs/211-1g-restore.log  d7b2b958b77349288f3f6b60cf4a8e3d0d9f724b312eb2e7c37d23847f002652
logs/212-verify-halted-branch.log  67573b45e22cb634ec75bdd595d762c1bd8d8111bd9a74a9f46c6770941be38d


13. Single Founder decision
Decide whether to commission a correction to the composed runtime that makes process exit observable before session_closed and before the close request returns, with authority for the protected paths and pin affected. M4 and B12 delivery remain suspended.
