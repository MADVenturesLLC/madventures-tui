# Phase 3B M6 correction build log

## Commission and seat

DEC-20261215-01 B1–4 continue draft 264 on build/3b-m6-r1 from
71576fb428c0d50fb0ca4b024adcc42c7f91331f on the binding H3 base
998bf121e7b83aeca6ed9c84618ccc632760dc82. Main at entry was
bf948c03a9cf58ef26f69535163e7ab42ad3fbfa. The candidate commit remains
fb08c6fce2516fd2a96bf9f15b894fcda1d8bfe9. No new round or slice.
B5–9 seat builder session:codex/3b-m6-c1 on codex and reserve record checks
for delivery. B10 carries DEC-20261129-01 B11 items 1–5, including own
defects, no golden changes, low load, break retries and log errata.
H3 ruling 1 keeps presentation unchanged. B13 carries Hermes isolation
under that act's B14 and DEC-20261201-01 Addendum 1 B9. B19 carries
DEC-20261123-01 B21 and Addendum 1, plus H3 R1 for owned process IDs.
B18 retains DEC-20261210-01 B27. B20 limits paths. B21–24 govern
evidence, gates, review and halts. B25–26 reserve live work.

Codex shows OpenAI GPT-6, no exact machine-verifiable model ID or effort.
The configuration specifies gpt-6.3-astra. Catalog only per Halt 1:
gpt-5.6-luna, gpt-6-astra, gpt-6-luna, gpt-6-sol and gpt-6.1-sol.
No fallback, switch or reroute shown. Root agent /root, four slots,
delegation disabled. No service tier, CLI version in the harness identity,
session ID or reviewer shown. Managed workspace-write, restricted network,
on-request per Founder with individual escalation, policy identifier unseen.
No MCP server shown or reported. No skill used. System skills imagegen,
openai-docs, skill-creator and skill-installer each occupy their own
same-named subfolder of the second configuration's system skills folder.
Functions exposes wait, request_user_input_async, send_message_to_user_async
and exec. Inside exec are apply_patch, exec_command, write_stdin and
clock__curr_time plus four of the six names of Addendum 2 B4. Clock has
sleep. Collaboration has followup_task, interrupt_agent, list_agents,
send_message, wait_agent and the agent starter. Deferred namespaces are
message_user and the TUI namespace. The latter two omitted identifiers
complete the six names of Addendum 2 B4. Deferred members unseen.

## Founder answers

The parenthesis in Halt 1 uses the substitution authorized by Halt 2.
Digests below cover the recorded texts with one final newline, including
that substitution for the first. Halt 4 confirms logs 003–004 before 005.

Founder ruling on Halt 1 (pr/m6-c1-halt-1-report.md, SHA-256 37f9f7485f4420c81c9b1fe221135eb2fc7bfbd4aabcc2611321d557208e251a), under FIRST item 2, DEC-20261213-01 B9 and DEC-20261215-01 B7 item 1.

Ruling: yes, this session proceeds. A model catalog that the harness shows, listing models available to it, is not a turn or event of this session. Its naming of other models is recorded in your report and in the build log, and is neither a stop nor a deviation.

This ruling holds only as far as your report states: other models are named only in that catalog, and every turn and event of this session runs on gpt-6.3-astra, or shows only a family name for it, and shows no reroute, fallback model or switch of model. If that is not so, this ruling does not apply and Halt 1 stands.

It permits nothing else. You choose no model or effort from the catalog, call no tool that names or selects one (collaboration, the six names of Addendum 2 B4 among it, stays barred by FIRST item 8), and ask for no change of configuration. A turn or event that names another model, or shows a reroute, a fallback model or a switch of model, still halts as FIRST item 2 says.

Record this ruling verbatim in the build log with the report's SHA-256, then continue from where Halt 1 stopped.

Signed: Michael Daley, 2026-12-15

Founder ruling on Halt 2 (pr/m6-c1-halt-2-report.md, SHA-256 43609afc1f4cfcc80e4e313342dcdfccd46e44a9ce359fa25f116de6d7ceb132).

Ruling: yes. The build log records the Halt 1 ruling verbatim, except that the one tool name in its parentheses is written as the six names of Addendum 2 B4, as this prompt's rule for the build log has it for your identity report. At that place the log says the substitution was made under this ruling. Nothing else in the Halt 1 ruling changes, and the text I gave in this session remains the binding text of it.

Record this ruling verbatim in the build log with the report's SHA-256. Halt 2 is cleared; continue from where Halt 1 stopped.

Signed: Michael Daley, 2026-12-15

Founder ruling on Halt 3 (pr/m6-c1-halt-3-report.md, SHA-256 5f4dd802b2d1ec4a2b87f53f987bae9821e8d7c315f8c3a01c270418405b720c), under B7 item 5 of DEC-20261215-01 and DEC-20261108-02 B4.

Ruling: yes. B7 item 5 is read as FIRST items 1 and 3 carry it out: the identity report before any command, then the output of the second build's --version, reported in the FIRST sequence before any command that reads or changes the work. Your identity report came before any command, and the commands that ran before --version were those that HOW YOU HALT required to save and hash the reports of Halts 1 and 2. That order satisfies B7 item 5 for this session. It is recorded and is neither a stop nor a deviation.

This ruling holds only as far as your report states: no command other than those of HOW YOU HALT and of FIRST ran before --version, its last line was codex-cli 0.177.4, and the repository is clean at the starting head. If that is not so, this ruling does not apply and Halt 3 stands.

Record this ruling verbatim in the build log with the report's SHA-256. Halt 3 is cleared; continue from where Halt 3 stopped.

Signed: Michael Daley, 2026-12-15

Founder ruling on Halt 4 (pr/m6-c1-halt-4-report.md, SHA-256 3506e901f61d10760b8075f0e34f5e95e1e7c967a9bd4ba4be36ae13f13809f6), under B7 item 5 of DEC-20261215-01 and DEC-20261108-02 B4, extending the Halt 3 ruling.

Ruling: yes. The Halt 3 ruling covers every command this prompt prescribes for a halt and for a resume: those of HOW YOU HALT, those of the paragraph of YOUR OWN DEFECTS on the Founder's answer to a halt, the checksum of prompt and the listing of prompt in logs 003 and 004 among them, and those of FIRST. Their running before --version, in the order the prompt gives, satisfies B7 item 5 for this session, and is recorded and is neither a stop nor a deviation. This holds for this halt and for every later halt and resume of this session: the order of commands the prompt itself prescribes for a halt or a resume is not a ground for a halt.

This ruling holds only as far as your report states: no command other than those prescribed ran before --version, its last line was codex-cli 0.177.4, and the repository is unchanged at the starting head. If that is not so, this ruling does not apply and Halt 4 stands.

Record this ruling verbatim in the build log with the report's SHA-256. Halt 4 is cleared; continue from where Halt 4 stopped.

Signed: Michael Daley, 2026-12-15

~~~
427cc5a5c579de9fa49750a72357ddcc2e66c395c4ef85d427bc6ebcb7b36913  /private/tmp/m6-c1.IlmDVUvi/ruling1
b5bb61b6100d8283367c66d44684e21bbffac93ec2e13c99377c47d85835e295  /private/tmp/m6-c1.IlmDVUvi/ruling2
5bc7c459f913f07551954bc29747ad636494a2b0f79ff20395a393ef4f2899c2  /private/tmp/m6-c1.IlmDVUvi/ruling3
1eedea1e3339f50b7bfe1d22c4daa19faa107c632e06804ced1bc4100b6ef39d  /private/tmp/m6-c1.IlmDVUvi/ruling4
~~~

## Preconditions

All main texts compared equal, all 67 digests checked against the supplied
lists and prompt, DEC issuance and signatures checked in 052–055.
The filing merge, parents, eight paths, both ancestor tests, upstream,
tree, ten single-parent commits, empty stash, absent correction log and
seven helpers matched. Only prescribed logs and halt reports existed.
Both input inventories and manifests passed. The user layer exists.
Only the repository layer appeared inside the workspace. The eleven
missing paths in 018 are expected. No layer or runtime differences.
Log 022 hit sandbox EPERM on a descriptor. The approved comparison
in 023 passed. The first excerpt selector in 078 stopped at head's
limit with status 141. Logs 079–080 complete the design inspection.
Each separate excerpt below is identified by log. All quoted source
lines omit trailing whitespace.

~~~text
logs/005-version.log
11:09  7 users, load averages: 1.44 1.62 1.65
WARNING: proceeding, even though we could not create PATH aliases: Operation not permitted (os error 1)
codex-cli 0.177.4
Exit status 0
logs/009-pwd.log
11:19  7 users, load averages: 1.21 1.33 1.48
/Users/michaeldaley/builds/m6-c1
Exit status 0
logs/010-branch.log
11:19  7 users, load averages: 1.21 1.33 1.48
build/3b-m6-r1
Exit status 0
logs/011-head.log
11:19  7 users, load averages: 1.21 1.33 1.48
71576fb428c0d50fb0ca4b024adcc42c7f91331f
Exit status 0
logs/012-name.log
11:19  7 users, load averages: 1.21 1.33 1.48
daley40-lab
Exit status 0
logs/013-email.log
11:19  7 users, load averages: 1.21 1.33 1.48
293512385+daley40-lab@users.noreply.github.com
Exit status 0
logs/014-runtime.log
b=$(command -v bun) && echo "$b" && [[ "$b" = /Users/michaeldaley/.bun/bin/bun ]] &&
x=$(command -v bunx) && echo "$x" && [[ "$x" = /Users/michaeldaley/.bun/bin/bunx ]] &&
l=$(readlink /Users/michaeldaley/.bun/bin/bunx) && echo "$l" && [[ "$l" = bun ]] &&
h=$(shasum -a 256 "$b") && echo "$h" && [[ "$h" = "35d20dd0263e5c950194434b925454fdfa9ba6e4467da960410fa05b08a7a5b5  $b" ]] &&
v=$(bun --version) && echo "$v" && [[ "$v" = 1.4.2 ]] &&
rev=$(bun -e 'process.stdout.write(Bun.revision)') && echo "$rev" && [[ "$rev" = 744846f844374847c902b5e7fd59b4342a51ef99 ]]
11:19  up 9 days, 14:16, 7 users, load averages: 1.16 1.32 1.47
Tue Dec 15 16:19:28 UTC 2026
/Users/michaeldaley/.bun/bin/bun
/Users/michaeldaley/.bun/bin/bunx
bun
35d20dd0263e5c950194434b925454fdfa9ba6e4467da960410fa05b08a7a5b5  /Users/michaeldaley/.bun/bin/bun
1.4.2
744846f844374847c902b5e7fd59b4342a51ef99
Tue Dec 15 16:19:28 UTC 2026
Exit status 0
logs/015-layers.log
11:19  7 users, load averages: 1.06 1.29 1.46
/Users/michaeldaley/builds/m6-c1/tui/.agents
Exit status 0
logs/016-tree.log
11:19  7 users, load averages: 1.06 1.29 1.46
fc65afa33e4b8492a1489e8b46549ffec3bfe5c7
Exit status 0
logs/017-status.log
11:19  7 users, load averages: 1.06 1.29 1.46
Exit status 0
logs/018-parents.log
11:19  7 users, load averages: 1.06 1.29 1.46
ls: /.agents: No such file or directory
ls: /.codex: No such file or directory
ls: /.git: No such file or directory
ls: /Users/.agents: No such file or directory
ls: /Users/.codex: No such file or directory
ls: /Users/.git: No such file or directory
ls: /Users/michaeldaley/.git: No such file or directory
ls: /Users/michaeldaley/builds/.agents: No such file or directory
ls: /Users/michaeldaley/builds/.codex: No such file or directory
ls: /Users/michaeldaley/builds/.git: No such file or directory
ls: /Users/michaeldaley/builds/m6-c1/.git: No such file or directory
Exit status 1
logs/019-home.log
11:19  7 users, load averages: 1.06 1.29 1.46
/Users/michaeldaley/.agents
Exit status 0
logs/020-main.log
11:19  7 users, load averages: 0.97 1.27 1.45
bf948c03a9cf58ef26f69535163e7ab42ad3fbfa
Exit status 0
logs/021-manifest.log
11:19  7 users, load averages: 0.97 1.27 1.45
8d72b1f10ef8131f5318c08a29dd15dda45c0e9616f8bbe3b152d52fb11c630a  DEC-20261215-01-m6-correction.md
f2ce021892f8abfb7f547ca18cff495dffe11a6f01e8f69f9c0a7762a8aeb43c  DEC-20261214-01-m6-records.md
b3d16b636e4fa051dc6319cbd92628f64f6f9b746c35acf5f41f40cd3bc0c5df  DEC-20261213-01-governed-codex-0.177.4.md
d1cf9e44b2f18f61369d1344245e19eecb8bf515bae815077f04a61aa0e5bfca  DEC-20261213-01-addendum-1-first-configuration.md
ee47d33c89192e61e7fffd00a38752873b0074966dcb1f75d767e3788d36d48a  DEC-20261213-01-addendum-2-probe-findings.md
72e5bb1c3a2133b81eea4997864ddf422f9b3caba30cffc4d0a8fd563e5d5236  DEC-20261212-01-host-facts-branch.md
a1798c0902d974acbc2ee67e64e2fbf0a93124588f6beffdd2e2ea5f29564873  DEC-20261210-01-h3-records-and-m6.md
0982407ccddd3a5e9e15f0ef65ccfa74754331a317493bab134850b298d00071  DEC-20261210-01-addendum-1-job-time-limits.md
826c527540e7682ce257491ab90579b88cb8240d247f1221b43300a3b278fbbd  DEC-20261210-01-addendum-2-governed-configuration.md
c03f650ab551c8146179d41d4cb13dc94716096b13aecf331ccc8f0a65ae5151  DEC-20261210-01-addendum-3-closing-after-failed-stream.md
ae43e5da5d5429f2f7cbae6997ec8891c03a4738c210c6c9f5e5d181d4a50f8e  DEC-20261210-01-addendum-4-record-reader-and-rollback-race.md
6c9f6151dec155ba6d13e017bb078c81a4fc2f66a1723ab55377c439b30ce6e9  DEC-20261210-01-addendum-5-model-in-the-configuration.md
66388d9a15aa76343266bd9bd37cfb8105935f6a8982ed20863f3c7500804d0f  DEC-20261201-01-addendum-1-reinstall.md
60f07cf8ba13794b401f935f6517113616c4a019971347a0e4a4d6ac4cd058c1  review-m6-r1-correction-1.md
b2f4bb4b224689f3a693ea490a7cdd6c08e30ccc4fda022ffe8ddb48393a86a7  builder-prompt-m6-c1-codex-macbook.md
Exit status 0
logs/037-check.log
11:32  7 users, load averages: 1.02 1.26 1.37
bf948c03a9cf58ef26f69535163e7ab42ad3fbfa 5ccd02b4c1f3bcff39eecf35263da691fa033dd1 15158122b93abe2a40898d036a700179515c4eda
Exit status 0
logs/038-check.log
11:32  7 users, load averages: 1.02 1.26 1.37
docs/decisions/DEC-20261213-01-addendum-1-first-configuration.md
docs/decisions/DEC-20261213-01-addendum-2-probe-findings.md
docs/decisions/DEC-20261213-01-governed-codex-0.177.4.md
docs/decisions/DEC-20261213-01-probe-check-2-v3.sh.txt
docs/decisions/DEC-20261213-01-record-check-2-slice.mjs.txt
docs/decisions/DEC-20261213-01-record-check-2-v3.mjs.txt
docs/decisions/DEC-20261215-01-m6-correction.md
docs/verification/phase-3a-correction-rounds.md
Exit status 0
logs/039-check.log
11:32  7 users, load averages: 1.02 1.26 1.37
Exit status 0
logs/040-check.log
11:32  7 users, load averages: 1.02 1.26 1.37
Exit status 0
logs/041-check.log
11:32  7 users, load averages: 1.02 1.26 1.37
origin/build/3b-m6-r1
Exit status 0
logs/042-check.log
11:32  7 users, load averages: 1.02 1.26 1.37
71576fb428c0d50fb0ca4b024adcc42c7f91331f
ebb62b70f6ebfc0c39bd6455df115feaf4837254
Exit status 0
logs/043-check.log
11:32  7 users, load averages: 1.02 1.26 1.37
4695d61c447ec64e278909dd4ba78fbc5f96649f 998bf121e7b83aeca6ed9c84618ccc632760dc82
ec243635dc7bbb28e57114c97e9abaa650f7277a 4695d61c447ec64e278909dd4ba78fbc5f96649f
5834978e82295eb4cb1359abbaab2b3356ef13ff ec243635dc7bbb28e57114c97e9abaa650f7277a
36010ac6bb46c16fe07f36d31f30945e8c034a88 5834978e82295eb4cb1359abbaab2b3356ef13ff
095abeb95427c3061763b39537314e3935016c03 36010ac6bb46c16fe07f36d31f30945e8c034a88
bb677d16afcd1a54065af43f17c884f17ddbaa0b 095abeb95427c3061763b39537314e3935016c03
1022986a0cd9035b2c7cbcaff5076116770de9cb bb677d16afcd1a54065af43f17c884f17ddbaa0b
fb08c6fce2516fd2a96bf9f15b894fcda1d8bfe9 1022986a0cd9035b2c7cbcaff5076116770de9cb
769e86d3b66e3b939f7036d8c00a53c755448957 fb08c6fce2516fd2a96bf9f15b894fcda1d8bfe9
71576fb428c0d50fb0ca4b024adcc42c7f91331f 769e86d3b66e3b939f7036d8c00a53c755448957
Exit status 0
logs/044-check.log
11:32  7 users, load averages: 1.02 1.26 1.37
Exit status 0
logs/045-check.log
11:32  7 users, load averages: 1.02 1.26 1.37
Exit status 0
logs/046-check.log
11:32  7 users, load averages: 1.02 1.26 1.37
tui/test/phase3b/m6-close-observation.ts
tui/test/phase3b/m6-finding-observations.ts
tui/test/phase3b/m6-iterator-observation.ts
tui/test/phase3b/m6-process.ts
tui/test/phase3b/m6-start-child.ts
tui/test/phase3b/m6-start-fixture.ts
tui/test/phase3b/m6-termination-observation.ts
Exit status 0
logs/050-check.log
11:32  7 users, load averages: 1.02 1.26 1.37
a0f43d71fead45d675672bb8985a9459610c5ca12b5a7370a29a923b385da47d  pr-title.txt
82b7a6ceafb3d8a51c1689369182a438d4dbcc534507e74e673eab3b0a5c93c1  pr-body.md
e30b7e66b276048dc375913bfd628d4647258a1da776473ce0dc40d960053f45  m6-report.md
Exit status 0
logs/051-authority.log
11:32  7 users, load averages: 1.25 1.31 1.39
40ec83c6c590777a59a5d02414f917095d624a0d96b931a310af30e5e4a6316b  docs/verification/phase-3b-m6-build-log.md
6346f7709ea408722a8d26d865a2cfece5b98e09f42875136b840ea7d6b931e7  docs/verification/phase-3b-m6-evidence.md
fd6d9ad9cc014f2bead775929e3d133583113283b41b669099c18e17eba25d1d  docs/decisions/DEC-20261013-01-task45-execution-authorization.md
2f84abda77be4e15143a09c47e0b75f0a4693b856937f3a8079e39ff34425927  docs/decisions/DEC-20261014-02-task45-async-preflight.md
b60676aa47b216c36d9080c884650943cdac93dd12109d2864ebcf0eb6887d8c  docs/decisions/PLAN-OPEN-2-environment-allowlists.md
314b3fc57e7f6d8ff2ebf281429760a7461729c01d3aa2e0e4465b513795431e  docs/decisions/DEC-20261013-05-claude-code-2-1-296.md
5d8bd4a446d8b3120bddbc34dc11a5fdf83e3a07d9efcd04fbd7b8efdad8d22b  docs/decisions/DEC-20261115-02-phase-3b-m0.md
24f76dbb631d6058e81ccff93d3c9fecb11521b5a876c687ec0da1ee0f9e0a23  docs/decisions/DEC-20261115-02-addendum-3-phase-1-record-check.md
c5da9b23faed303ae523e7d8e5ddd9132476c9d2488f359bc6a33247fa68f8c4  docs/decisions/DEC-20261129-01-m3-records-and-m4.md
80b79a44aaf9932b9d412e0ea1a6610fb00ea61a7943a5532c5eacc9331c66b4  docs/decisions/DEC-20261201-01-m4-records-and-h3.md
78e2bed03efd2e466a224f4186971d06c51e7fb85e0b22f0db0e639cd99a4d97  docs/decisions/DEC-20261127-01-m2-records-and-m3.md
3a6259589ad33fd82f207560ca81b138516b4ce967e38523ec592b35c4cce3ac  docs/decisions/DEC-20261125-01-m1-records-and-m2.md
e0f08199567641f47eba567ac0653bfc8f1ed9315b3ddfca8074d535b294cb8e  docs/decisions/DEC-20261123-01-madv-surface-admission-records-and-m1.md
5cd930a3f2dbb8f3a85c63cfba5ed95f8088418ee132e89872d57e63fad75666  docs/decisions/DEC-20261123-01-addendum-1-environment-values-in-logs.md
b7ff8171407289c4b4db9be9c76dfa049fdd8b0fe4f80076613f9aa6b48e43f7  docs/decisions/DEC-20261123-01-addendum-3-first-verdict.md
d373235e424bd7fbe4c1c5b1c5f4954eb1b02165db4e1365d9cfa1533aa93b29  docs/decisions/DEC-20261108-04-phase-3b-standing-commission.md
90e2f541fd0a232390ca0554067a2de8b37f15c933016eafe40ebde2cd2eff17  docs/decisions/DEC-20261108-04-addendum-1-corrections.md
319ba65b340696d66a655e21f648fed742a9c38bcbb1d876776abc27a27a9738  docs/decisions/DEC-20261108-01-phase-3b-approval.md
38ec4066f5c9487547befc81e00b80b69126d9140f1e66c0a8dcb35e5fe815ef  docs/decisions/DEC-20261108-02-phase-3b-builder-qualification.md
fa0d114dbe3a37db38a7538e9a5c33da42755a47250d7ae4069233043c6ac85e  docs/decisions/DEC-20261024-01-separation-pin-rule.md
863f0b7bff5e7cc662bfc43084120d6fff39af07daa3117521bc85f887b8d3c9  docs/decisions/DEC-20261016-02-task46-correction.md
3151cb9e178e918f0c07f5a4eb9931fa9d529debedf0ad4d91f5999844883da7  docs/decisions/DEC-20261112-02-model-record.md
bc32595bc609e22fdff2712b3fb6e4744840e5f1330a38d3955ce684ea7bea49  docs/decisions/DEC-20261112-01-h1-records-and-merge.md
829248f1e2557ddbcfd33d6456f7056bfce73a008791cb88caa9660a5d979d29  docs/decisions/DEC-20261112-03-addendum-2-gate-repeat.md
41e27eafc24a2eef238c080d1374b90fbe22d609f4ef5cbb66e07cccb5b347a5  docs/decisions/DEC-20261113-01-h2-records-and-merge.md
e04b54065b0f0bb465b2d14e14a39f3b31f9cb34a874f6f8210a7d7e74a8c1c1  docs/decisions/DEC-20261108-03-addendum-2-codex-harness.md
f2a0ef1063379902935760d9517b68d532cabf6e24699cdebb789681f78ce15e  docs/decisions/DEC-20261108-03-addendum-3-image-tool.md
e817470aea6be2c176d4ae75856fd793ef982bd28c9eb793df9c9038a5c1dfbc  docs/decisions/DEC-20261108-03-addendum-4-sandbox-halt.md
e86e94a62c7067e4656114afe1713c1478814ffe446d1ffcc8b788accfc3ff3d  docs/decisions/DEC-20261108-03-addendum-5-own-work.md
24cef0ed5c968aa80ada586e473526d0f4f0b1de1331eba1d5a35051b1254ac9  docs/decisions/DEC-20261108-03-addendum-6-names-in-text.md
2381ba7b2b3778d4548b64120fe8198e3076e3c25fe28ce64965bf1c8fb902a0  docs/decisions/DEC-20261108-03-addendum-9-first-verdict.md
d90d48718bc4ea6056af6f011f797a78eddcfd14e7111f15f823085c4388bca0  docs/decisions/DEC-20261108-03-addendum-10-second-verdict.md
e2d28cbd12485e9025c928403eb7beead9552ee378b023ddf5bc9e18febe00df  docs/decisions/DEC-20261108-03-addendum-11-governed-build.md
10cdc674ce746568c963aa2c5c34c95a69d9960ea469438b044bfb5fe4b9e9de  docs/decisions/DEC-20261108-03-phase-3b-h1.md
04342fa77200737b676e51c6523b9813665b3303150309025be40178d9699550  docs/decisions/DEC-20261102-02-hardening-builds.md
6f8f705fb9ea998a4029a240560c40cafb57ebe569494c53fee52d0d82db7c04  docs/decisions/DEC-20261028-01-m22-checkpoint-closure.md
bafa95f9835c0d14d633ec882234b247ac3ff6841452a28d20332520f41a7ac5  docs/decisions/DEC-20261023-01-standing-build-rules.md
249e80e8e76c2168495353128569b63eff7a7d1bd321fc26156b749a4a8a9cf7  docs/decisions/DEC-20261013-03-tests-4-6-ruling.md
011fb63332bd6c85bec4f9a9ec8a52e6805230dda690519a7406afcd371528c5  docs/decisions/DEC-20261104-02-hardening-f-and-task58.md
6bffc2c18927b90f4b5042f312947e5d39853ca53404a58a51b4602eb45652b8  docs/decisions/DEC-20261114-01-madv-surface-release.md
7cecc6c1d08a2a199bc12b1677e77641fd6b9757df2f17351602e58bebd19e43  docs/decisions/DEC-20261015-05-phase-3a-process.md
e4148fde243d15508513fbf22b58584c519d1d842ca7fefb016d266bf6f08f61  docs/decisions/DEC-20261015-03-m20-checkpoint-closure.md
e5299202a83ad37e11fd619231422b41fc43779308531b62ae6a5cf06ee3c6b7  docs/decisions/DEC-20261020-01-phase-3a-order-and-records.md
86f1374492a833ce87ebdf81293c59e8805c547d8bc29e1aa682b17a769bcd8b  docs/decisions/DEC-20261027-01-m22-execution-authorization.md
ec9a92c73db9aeaf5264f64b4446904df62fce147ae7bfafcc829aeab15b8bdd  docs/decisions/DEC-20261031-01-agents-merge-rule.md
a48bf5457bf17cf5d554e541c5bb3609efacf6ad170ad6e56950b829a4269ccc  docs/superpowers/plans/2026-09-19-phase-3b-live-tui-integration.md
da8f4c8c35f617898368b340d710188686c9dc9faf2b23c4a6b284c1bb4d93fc  docs/superpowers/specs/2026-09-19-phase-3b-live-tui-integration-design.md
472f3179c20f7f41c0e3feb5a65842bf3774cf6df01e8684a3ea86dcd811bce0  docs/superpowers/specs/2026-08-12-phase-3a-runtime-foundation-design.md
400ae9b9b3bb83cf63a6432f04a11cfd6142e9530bdc80d36a941f7ec85e08e2  docs/superpowers/plans/2026-08-12-phase-3a-runtime-foundation.md
0879ede2d3b07e137d1f3d5f75c131285277b44e61f1305d3d0d59da64f1dbca  AGENTS.md
Exit status 0
logs/059-inspect.log
11:32  7 users, load averages: 1.53 1.38 1.41
Darwin arm64
Exit status 0
logs/060-inspect.log
11:32  7 users, load averages: 1.53 1.38 1.41
27.2.1
Exit status 0
logs/061-inspect.log
11:32  7 users, load averages: 1.53 1.38 1.41
26B131
Exit status 0
logs/062-inspect.log
11:32  7 users, load averages: 1.53 1.38 1.41
v26.14.0
Exit status 0
logs/067-runtime.log
export PATH="/Users/michaeldaley/.bun/bin:$PATH"
b=$(command -v bun) && echo "$b" && [[ "$b" = /Users/michaeldaley/.bun/bin/bun ]] &&
x=$(command -v bunx) && echo "$x" && [[ "$x" = /Users/michaeldaley/.bun/bin/bunx ]] &&
l=$(readlink /Users/michaeldaley/.bun/bin/bunx) && echo "$l" && [[ "$l" = bun ]] &&
h=$(shasum -a 256 "$b") && echo "$h" && [[ "$h" = "35d20dd0263e5c950194434b925454fdfa9ba6e4467da960410fa05b08a7a5b5  $b" ]] &&
v=$(bun --version) && echo "$v" && [[ "$v" = 1.4.2 ]] &&
rev=$(bun -e 'process.stdout.write(Bun.revision)') && echo "$rev" && [[ "$rev" = 744846f844374847c902b5e7fd59b4342a51ef99 ]]
11:39  up 9 days, 14:36, 7 users, load averages: 1.51 1.44 1.40
Tue Dec 15 16:39:41 UTC 2026
/Users/michaeldaley/.bun/bin/bun
/Users/michaeldaley/.bun/bin/bunx
bun
35d20dd0263e5c950194434b925454fdfa9ba6e4467da960410fa05b08a7a5b5  /Users/michaeldaley/.bun/bin/bun
1.4.2
744846f844374847c902b5e7fd59b4342a51ef99
Tue Dec 15 16:39:41 UTC 2026
Exit status 0
logs/068-install.log
export PATH="/Users/michaeldaley/.bun/bin:$PATH"
b=$(command -v bun) && echo "$b" && [[ "$b" = /Users/michaeldaley/.bun/bin/bun ]] &&
x=$(command -v bunx) && echo "$x" && [[ "$x" = /Users/michaeldaley/.bun/bin/bunx ]] &&
l=$(readlink /Users/michaeldaley/.bun/bin/bunx) && echo "$l" && [[ "$l" = bun ]] &&
h=$(shasum -a 256 "$b") && echo "$h" && [[ "$h" = "35d20dd0263e5c950194434b925454fdfa9ba6e4467da960410fa05b08a7a5b5  $b" ]] &&
bun install --frozen-lockfile
11:39  up 9 days, 14:36, 7 users, load averages: 1.51 1.44 1.40
Tue Dec 15 16:39:43 UTC 2026
/Users/michaeldaley/.bun/bin/bun
/Users/michaeldaley/.bun/bin/bunx
bun
35d20dd0263e5c950194434b925454fdfa9ba6e4467da960410fa05b08a7a5b5  /Users/michaeldaley/.bun/bin/bun
bun install v1.4.2 (744846f84)

+ @types/bun@1.4.2
+ @types/react@19.3.0
+ @types/react-test-renderer@19.3.0
+ react-test-renderer@19.3.0
+ @opentui/core@0.5.11
+ @opentui/react@0.5.11
+ react@19.3.0
+ typescript@5.9.3

51 packages installed [214.00ms]
Tue Dec 15 16:39:44 UTC 2026
Exit status 0
logs/069-install-check.log
11:39  7 users, load averages: 1.47 1.43 1.40
a4456b4e2133404912b477ccf0196e4cfa41aed132f117d5ef85d4a25ce99830  tui/bun.lock
 M packages/founder-act/src/main.ts
 mode change 100644 => 100755 packages/founder-act/src/main.ts
Exit status 0
logs/070-mode.log
11:39  7 users, load averages: 1.51 1.44 1.40
Exit status 0
logs/071-tsc.log
export PATH="/Users/michaeldaley/.bun/bin:$PATH"
b=$(command -v bun) && echo "$b" && [[ "$b" = /Users/michaeldaley/.bun/bin/bun ]] &&
x=$(command -v bunx) && echo "$x" && [[ "$x" = /Users/michaeldaley/.bun/bin/bunx ]] &&
l=$(readlink /Users/michaeldaley/.bun/bin/bunx) && echo "$l" && [[ "$l" = bun ]] &&
h=$(shasum -a 256 "$b") && echo "$h" && [[ "$h" = "35d20dd0263e5c950194434b925454fdfa9ba6e4467da960410fa05b08a7a5b5  $b" ]] &&
bunx tsc --noEmit
11:40  up 9 days, 14:37, 7 users, load averages: 1.61 1.46 1.41
Tue Dec 15 16:40:20 UTC 2026
/Users/michaeldaley/.bun/bin/bun
/Users/michaeldaley/.bun/bin/bunx
bun
35d20dd0263e5c950194434b925454fdfa9ba6e4467da960410fa05b08a7a5b5  /Users/michaeldaley/.bun/bin/bun
Tue Dec 15 16:40:23 UTC 2026
Exit status 0
logs/072-runtime.log
export PATH="/Users/michaeldaley/.bun/bin:$PATH"
b=$(command -v bun) && echo "$b" && [[ "$b" = /Users/michaeldaley/.bun/bin/bun ]] &&
x=$(command -v bunx) && echo "$x" && [[ "$x" = /Users/michaeldaley/.bun/bin/bunx ]] &&
l=$(readlink /Users/michaeldaley/.bun/bin/bunx) && echo "$l" && [[ "$l" = bun ]] &&
h=$(shasum -a 256 "$b") && echo "$h" && [[ "$h" = "35d20dd0263e5c950194434b925454fdfa9ba6e4467da960410fa05b08a7a5b5  $b" ]] &&
v=$(bun --version) && echo "$v" && [[ "$v" = 1.4.2 ]] &&
rev=$(bun -e 'process.stdout.write(Bun.revision)') && echo "$rev" && [[ "$rev" = 744846f844374847c902b5e7fd59b4342a51ef99 ]]
11:40  up 9 days, 14:37, 7 users, load averages: 1.61 1.46 1.41
Tue Dec 15 16:40:24 UTC 2026
/Users/michaeldaley/.bun/bin/bun
/Users/michaeldaley/.bun/bin/bunx
bun
35d20dd0263e5c950194434b925454fdfa9ba6e4467da960410fa05b08a7a5b5  /Users/michaeldaley/.bun/bin/bun
1.4.2
744846f844374847c902b5e7fd59b4342a51ef99
Tue Dec 15 16:40:24 UTC 2026
Exit status 0
logs/073-wait.log
11:40  up 9 days, 14:37, 7 users, load averages: 1.64 1.47 1.42
Exit status 0
074-baseline.log
11:40  up 9 days, 14:37, 7 users, load averages: 1.64 1.47 1.42
Tue Dec 15 16:40:25 UTC 2026
/Users/michaeldaley/.bun/bin/bun
/Users/michaeldaley/.bun/bin/bunx
bun
35d20dd0263e5c950194434b925454fdfa9ba6e4467da960410fa05b08a7a5b5  /Users/michaeldaley/.bun/bin/bun
bun test v1.4.2 (744846f84)
(lines omitted)
 2264 pass
 0 fail
 29412 expect() calls
Ran 2264 tests across 204 files. [402.79s]
Tue Dec 15 16:47:08 UTC 2026
Exit status 0
~~~

The frozen install changed only the executable bit, restored in 070.
The lock digest in 056, 066, 069 and 076 is identical. TypeScript was
silent. The combined wait and suite used separate logs. The starting
list in 075 has 2264 passing rows in 204 files, zero skipped or todo.
Baseline log hashes follow. The load and UTC timestamps are above.

~~~text
e60cb457f67abd07441d4c842aca1a378f0a9b1fb1ad140551151c9f7df3ef16  logs/067-runtime.log
cc81a9f31cbc824828ac5e8786f0355c9010de69e246ca1bb626f5189683725e  logs/068-install.log
d0670c6f5f4242f9cd53bec3dee861b9c70a7e196847a1405f1a668e015a0a5b  logs/069-install-check.log
df55fd81c01259ecac64e0fdafe3d4970662264da60fbb4d7e71ed3b83a378f7  logs/070-mode.log
234fe3610070b1681e9d0e5cf6cdb06e9280bf6165990fa446800624b60013b5  logs/071-tsc.log
bf679056121ede13258da996debb4c343d57a19cc61704f84ca0107a366e0ef7  logs/072-runtime.log
259fc7389ed47dfe9142dafcc00ac308979b0c47b5903443d68be21f5a390889  logs/073-wait.log
222fba0d507bca0fda7264fc1441e058b46d5753759377742b4d161d7a26b5d3  logs/074-baseline.log
6bb0b562552370036ddb6d4a0f4a2c1e0e99f598558b42d61eec3d04e43f5000  logs/075-baseline.log
4c3ea423c1ee8ab02a8ec82b8264ce78d7421ffa65c9e43eb1a6c7950c7896e6  logs/076-baseline.log
~~~

### Starting source at HEAD, log 056

~~~text
FILE packages/supervisor/src/attestation.ts
d8a69d71cac8d2f008b9d65c0868146716aa1766aa82760c86753a516dd5287e  -
1: import type { AdapterRegistrationV1 } from "@madventures/protocol";
2: import { encodeUserInput, parseMadvIdentity, parseMadvAuthReadiness } from "@madventures/adapter-madv-surface";
3:
4: // DEC-20261013-01 B3 and DEC-20261014-02 B2. Probe output is local to
5: // this invocation and never leaves the metadata-only result boundary.
6: export const IDENTITY_PROBE_INPUT = '{"type":"user","message":{"role":"user","content":"Report session initialization."}}\n';
7: export const MADV_IDENTITY_PROBE_INPUT = encodeUserInput("Reply with your model identifier and nothing else.");
8:
9: export interface ProbeRequest {
10:   executablePath: string;
11:   arguments: readonly string[];
12:   environment: Readonly<Record<string, string>>;
13:   stdin: string;
14:   signal: AbortSignal;
15:   kind: "identity" | "auth";
16:   model: string;
17:   supportedVersions: readonly string[];
18:   registration?: AdapterRegistrationV1;
19: }
20:
21: export interface ProbeProcess {
22:   readonly stdout: ReadableStream<Uint8Array>;
23:   readonly stderr: ReadableStream<Uint8Array>;
24:   readonly exited: Promise<number>;
25:   readonly signalCode?: string | number | null;
26:   kill(signal: "SIGTERM" | "SIGKILL"): void;
27: }
28:
29: // Module-level dependency seam for deterministic tests. Not exposed by the
30: // package index, and never supplied by a preflight caller.
31: export interface ProbeRuntime {
32:   spawn(request: ProbeRequest): ProbeProcess;
33:   now(): number;
34:   parseAuth(output: string): boolean;
35: }
36:
37: export interface ProbeDiagnostic {
38:   readonly result: "pass" | "auth_not_ready" | "identity_mismatch";
39:   readonly primitive: "auth status" | "system/init" | "model_response";
40:   readonly exitCode: number | null;
41:   readonly signal: string | number | null;
42:   readonly stdoutBytes: number;
43:   readonly stderrBytes: number;
44: }
45: export interface ProbeResult { readonly ok: boolean; readonly diagnostic: ProbeDiagnostic }
46:
47: const EXECUTION_MS = 5_000;
48: const CLEANUP_MS = 1_000;
49: const GRACE_MS = 500;
50: const STREAM_LIMIT = 65_536;
51:
52: export function parseAuthReadiness(output: string): boolean {
53:   try {
54:     const v: unknown = JSON.parse(output);
55:     if (v === null || typeof v !== "object" || Array.isArray(v)) return false;
56:     const p = v as Record<string, unknown>;
57:     return p.loggedIn === true && p.authMethod === "claude.ai"
58:       && p.apiProvider === "firstParty" && p.subscriptionType === "max";
59:   } catch { return false; }
60: }
61:
62: function firstInit(output: string): Record<string, unknown> | undefined {
63:   for (const line of output.split("\n")) {
64:     if (line.trim() === "") continue;
65:     try {
66:       const event = JSON.parse(line);
67:       if (event?.type === "system" && event?.subtype === "init") return event;
68:     } catch { /* A non-init line is not identity evidence. */ }
69:   }
70:   return undefined;
71: }
72:
73: export function parseIdentity(output: string, model: string, versions: readonly string[]): boolean {
74:   const event = firstInit(output);
75:   return event !== undefined && event.model === model
76:     && typeof event.claude_code_version === "string"
77:     && versions.includes(event.claude_code_version);
78: }
79:
80: const runtime: ProbeRuntime = {
81:   now: () => performance.now(),
82:   parseAuth: parseAuthReadiness,
83:   spawn: req => Bun.spawn([req.executablePath, ...req.arguments], {
84:     env: req.environment, stdin: new Blob([req.stdin]), stdout: "pipe", stderr: "pipe",
85:   }),
86: };
87:
88: export async function runBoundedProbe(request: ProbeRequest, overrides: Partial<ProbeRuntime> = {}): Promise<ProbeResult> {
89:   const rt = { ...runtime, ...overrides };
90:   const madv = request.registration?.surface === "madv-surface";
91:   const executionMs = madv ? 30_000 : EXECUTION_MS;
92:   const started = rt.now();
93:   let stdoutBytes = 0, stderrBytes = 0;
94:   let exitCode: number | null = null;
95:   let signal: string | number | null = null;
96:   let output = "";
97:   let process: ProbeProcess | undefined;
98:   let exitObserved = false;
99:   let streamFailure = false;
100:   let oversized = false;
101:   const timers = new Set<ReturnType<typeof setTimeout>>();
102:   const readers: { cancel(): Promise<void> }[] = [];
103:   let wake!: (reason: "cancel" | "overflow" | "identity") => void;
104:   const interrupted = new Promise<"cancel" | "overflow" | "identity">(resolve => { wake = resolve; });
105:   const abort = () => wake("cancel");
106:   function result(ok: boolean): ProbeResult {
107:     return Object.freeze({ ok, diagnostic: Object.freeze({
108:       result: ok ? "pass" : request.kind === "identity" ? "identity_mismatch" : "auth_not_ready",
109:       primitive: request.kind === "identity" ? madv ? "model_response" : "system/init" : "auth status",
110:       exitCode, signal, stdoutBytes, stderrBytes,
111:     }) });
112:   }
113:   function deadline<T>(promise: Promise<T>, end: number): Promise<T | "deadline"> {
114:     return new Promise(resolve => {
115:       const timer = setTimeout(() => { timers.delete(timer); resolve("deadline"); }, Math.max(0, end - rt.now()));
116:       timers.add(timer);
117:       promise.then(value => { clearTimeout(timer); timers.delete(timer); resolve(value); }, () => {
118:         clearTimeout(timer); timers.delete(timer); streamFailure = true; resolve("deadline");
119:       });
120:     });
121:   }
122:   async function consume(stream: ReadableStream<Uint8Array>, name: "stdout" | "stderr") {
123:     const reader = stream.getReader(); readers.push(reader);
124:     const decoder = new TextDecoder();
125:     try {
126:       while (true) {
127:         const { value, done } = await reader.read();
128:         if (done) break;
129:         if (name === "stdout") stdoutBytes += value.byteLength; else stderrBytes += value.byteLength;
130:         const count = name === "stdout" ? stdoutBytes : stderrBytes;
131:         if (count > STREAM_LIMIT) { oversized = true; wake("overflow"); continue; }
132:         if (name === "stdout") {
133:           output += decoder.decode(value, { stream: true });
134:           // Detect only the event boundary while streaming. Identity field
135:           // validation, like auth parsing, happens after exit and reaping.
136:           if (request.kind === "identity" && !madv && firstInit(output) !== undefined) wake("identity");
137:         }
138:       }
139:       if (name === "stdout") output += decoder.decode();
140:     } catch { streamFailure = true; wake("overflow"); }
141:     finally { reader.releaseLock(); }
142:   }
143:   try {
144:     if (request.signal.aborted) return result(false);
145:     request.signal.addEventListener("abort", abort, { once: true });
146:     if (request.signal.aborted) return result(false);
147:     try { process = rt.spawn(request); } catch { return result(false); }
148:     const observedExit = process.exited.then(code => {
149:       exitObserved = true; exitCode = code; signal = process?.signalCode ?? null;
150:     });
151:     const reaped = Promise.all([observedExit, consume(process.stdout, "stdout"), consume(process.stderr, "stderr")]).then(() => "reaped" as const);
152:     const reason = await deadline(Promise.race([reaped, interrupted]), started + executionMs);
153:     let clean = reason === "reaped" && rt.now() - started <= executionMs;
154:     if (reason !== "reaped") {
155:       const cleanupStart = rt.now();
156:       const end = Math.min(cleanupStart + CLEANUP_MS, started + executionMs + CLEANUP_MS);
157:       if (!exitObserved) { try { process.kill("SIGTERM"); } catch { streamFailure = true; } }
158:       let completion = await deadline(reaped, Math.min(cleanupStart + GRACE_MS, end));
159:       if (completion !== "reaped") {
160:         if (!exitObserved) { try { process.kill("SIGKILL"); } catch { streamFailure = true; } }
161:         completion = await deadline(reaped, end);
162:       }
163:       clean = reason === "identity" && completion === "reaped" && rt.now() <= end;
164:     }
165:     if (!clean || request.signal.aborted || streamFailure || oversized || !exitObserved || exitCode !== 0 || signal !== null) return result(false);
166:     // No output parser is reached before the subprocess's exit promise and
167:     // both stream drains have settled inside the relevant monotonic budget.
168:     const accepted = madv
169:       ? request.kind === "identity"
170:         ? parseMadvIdentity(output, request.model, request.supportedVersions).ok
171:         : parseMadvAuthReadiness(output).ok
172:       : request.kind === "identity"
173:         ? parseIdentity(output, request.model, request.supportedVersions)
174:         : rt.parseAuth(output);
175:     return result(accepted);
176:   } catch { return result(false); }
177:   finally {
178:     request.signal.removeEventListener("abort", abort);
179:     for (const timer of timers) clearTimeout(timer);
180:     for (const reader of readers) { try { await reader.cancel(); } catch { /* released reader */ } }
181:   }
182: }
FILE packages/supervisor/src/preflight.ts
7021477b7ba80671ef457892af84a69170f4ba36300e60568372b19c595851f5  -
194:     if (registration.identity_probe.parse !== "json" || registration.auth_readiness_probe === null) return fail("pair_ineligible");
(lines omitted)
204:       if (!(await d.probe({ ...request, arguments: [...registration.identity_probe.argv, "--model", execution.model], stdin: registration.surface === "madv-surface" ? MADV_IDENTITY_PROBE_INPUT : IDENTITY_PROBE_INPUT, kind: "identity" })).ok) return fail("identity_mismatch");
(lines omitted)
207:       if (!(await d.probe({ ...request, arguments: registration.auth_readiness_probe.argv, stdin: "", kind: "auth" })).ok) return fail("auth_not_ready");
FILE packages/protocol/src/adapter-registry.ts
6d96ef306ae724f0f6a8e2979c1c89388b0a3c9e10ea99f1842be6387bd8c5b4  -
41:   identity_probe: {
42:     argv: ["--print", "--input-format", "stream-json", "--output-format", "stream-json", "--verbose", "--no-session-persistence"],
43:     parse: "json",
44:   },
FILE packages/supervisor/test/attestation.test.ts
f09ffb9ee4c6fef8d392eff87b52a5631401f07bc0f95afa37fdcea85927346a  -
52: test("identity ends a continuing session through bounded cleanup",async()=>{
53:   const signals:string[]=[];
54:   const req=request("process.on('SIGTERM',()=>process.exit(0));console.log(JSON.stringify({type:'system',subtype:'init',model:'exact',claude_code_version:'2.1.296'}));setInterval(()=>{},100);","identity");
55:   expect((await runBoundedProbe(req,{spawn:wrappedSpawn(signals)})).ok).toBe(true);expect(signals).toEqual(["SIGTERM"]);
56: });
FILE packages/supervisor/test/madv-probes.test.ts
aab0f45214fb3e1a6aecf47445f4feb42d0a5d6624dadd6033f6f2a8f4acdc70  -
37: test("madv-surface identity continues beyond init to natural exit", async () => {
(lines omitted)
53: test("registration chooses 30 seconds beside Claude's 5 seconds", async () => {
54:   const madv = wire(init, response);
55:   // Auth runs to exit; Claude identity deliberately wakes at its first init.
56:   const claude = JSON.stringify({ loggedIn: true, authMethod: "claude.ai", apiProvider: "firstParty", subscriptionType: "max" });
57:   expect((await runBoundedProbe(request(), complete(madv, { elapsed: 6_000 }))).ok).toBe(true);
58:   expect((await runBoundedProbe(request("auth", "claude-code"), complete(claude, { elapsed: 4_999 }))).ok).toBe(true);
59:   expect((await runBoundedProbe(request("auth", "claude-code"), complete(claude, { elapsed: 6_000 }))).ok).toBe(false);
60:   expect((await runBoundedProbe(request(), complete(madv, { elapsed: 29_999 }))).ok).toBe(true);
61:   expect((await runBoundedProbe(request(), complete(madv, { elapsed: 30_001 }))).ok).toBe(false);
62:   expect((await runBoundedProbe(request("auth"), complete(JSON.stringify(auth), { elapsed: 29_999 }))).ok).toBe(true);
63:   expect((await runBoundedProbe(request("auth"), complete(JSON.stringify(auth), { elapsed: 30_001 }))).ok).toBe(false);
64: });
FILE packages/supervisor/test/madv-intervals.test.ts
2774c268bb264f36a60962a97ed5f05d53cf0c90589ffccdbc206e29d599f7de  -
5: for (const kind of ["identity", "auth"] as const) {
6:   test("madv-surface " + kind + " keeps 500 ms grace and 1000 ms cleanup", async () => {
7:     const registration = ADAPTER_REGISTRY.get(parseSurfaceId("madv-surface"))!;
8:     const abort = new AbortController();
9:     const signals: Array<[string, number]> = [];
10:     let cleanupAt: number | undefined;
11:     let onTerm!: () => void;
12:     const terminated = new Promise<void>(resolve => { onTerm = resolve; });
13:
14:     jest.useFakeTimers();
15:     try {
16:       const started = Date.now();
17:       const now = () => Date.now() - started;
18:       const probe = runBoundedProbe({
19:         kind, registration, signal: abort.signal, executablePath: "/synthetic/madv-surface",
20:         arguments: [], environment: {}, stdin: "", model: "MiniMax-M3.1-Flash",
21:         supportedVersions: registration.supported_versions,
22:       }, {
23:         now,
24:         spawn() {
25:           abort.abort();
26:           return {
27:             stdout: new ReadableStream<Uint8Array>({ cancel() { cleanupAt = now(); } }),
28:             stderr: new ReadableStream<Uint8Array>(),
29:             exited: new Promise<number>(() => {}),
30:             kill(signal) {
31:               signals.push([signal, now()]);
32:               if (signal === "SIGTERM") onTerm();
33:             },
34:           };
35:         },
36:       });
37:       await terminated;
38:       // Allow the probe's promise continuation to observe each side of
39:       // both deadlines before advancing the clock to the next boundary.
40:       for (const delta of [499, 1, 499, 1]) {
41:         jest.advanceTimersByTime(delta);
42:         await Promise.resolve();
43:       }
44:       expect(signals).toEqual([["SIGTERM", 0], ["SIGKILL", 500]]);
45:       expect(cleanupAt).toBe(1000);
46:       expect((await probe).ok).toBe(false);
47:     } finally {
48:       jest.useRealTimers();
49:     }
FILE packages/supervisor/test/preflight.test.ts
ca07c338b902e93205929f89630776b4063a0db5bc1339d1581b111691a57a48  -
32:   const source = `#!${process.execPath}\nprocess.on('SIGTERM',()=>process.exit(0));if (process.argv.includes('auth')) console.log(JSON.stringify({loggedIn:true,authMethod:'claude.ai',apiProvider:'firstParty',subscriptionType:'max',email:'PRIVATE-PROBE-CANARY'})); else console.log(JSON.stringify({type:'system',subtype:'init',model:${JSON.stringify(model)},claude_code_version:'2.1.325'}));\n`;
(lines omitted)
327: function hang(f: ReturnType<typeof fixture>) { writeFileSync(join(f.bin,"madbridge-claude-v5"), `#!${process.execPath}\nif(process.argv.includes('auth')){process.on('SIGTERM',()=>{});setInterval(()=>{},100);}else {process.on('SIGTERM',()=>process.exit(0));console.log(JSON.stringify({type:'system',subtype:'init',model:${JSON.stringify(f.model)},claude_code_version:'2.1.325'}));}\n`); }
328: test("the auth probe enforces the 5,000 ms execution deadline", async () => { const f=fixture();hang(f);const start=performance.now();await failure(f,"auth_not_ready");const elapsed=performance.now()-start;expect(elapsed).toBeGreaterThanOrEqual(5000);expect(elapsed).toBeLessThan(6500); },10000);
FILE test/phase3b/stand-in.ts
19b8a75ee36c15fe47500824c53aef2cf604ee0f1058413cd854356e36dfab37  -
32:   } else if (!process.stdin.isTTY) {
33:     const input = JSON.parse(readFileSync(0, "utf8"));
34:     if (input.message.content !== (claude ? "Report session initialization." : prompt) || input.no_tools !== undefined) process.exit(2);
35:     record("identity probe");
36:     if (claude) emit(init); else emit(init, response, assistant, result);
FILE test/phase3a/fixture-adapters.ts
45cb50f6be3b3755a917f6fe6c0ada2716d950f465a7078015328ce171648d50  -
51:   console.log(JSON.stringify({ type: "system", subtype: "init", model: ${JSON.stringify(model)}, claude_code_version: "1.0.0" }));
FILE packages/supervisor/src/build.ts
210ba11211e152c6de15ba6210e3a39a464e1e2166072fa6f697de18b989854f  -
600:       const outcome = await escalateWedgedHost(host.handle, pgid, host.hostPid);
601:       delegated = outcome.state === "S1";
602:     } catch (error) {
603:       errors.push(error);
604:     }
605:     bypassed = !delegated;
606:     attempt(() => host.handle.closeStdin());
607:     if (bypassed) killGroup();
608:
609:     while (performance.now() < deadline) {
610:       if (ended && [...pids].every(pid => !(pid > 0 && rollbackProcessAlive(pid)))
611:         && [...groups].every(group => !(group > 1 && rollbackProcessAlive(-group)))) {
612:         if (errors.length > 0) throw new AggregateError(errors, "live host containment failed");
613:         return;
614:       }
615:       await Bun.sleep(Math.min(10, Math.max(1, deadline - performance.now())));
616:     }
617:     // A delegated ladder that exhausted its completion bound permits bypass.
618:     bypassed = true;
619:     if (!ended) {
620:       // A pending read can delay the generator's return beyond containment.
621:       try { void facts?.return?.().catch(() => {}); }
622:       catch { /* Preserve the containment error at the bound. */ }
623:     }
624:     if (delegated) {
625:       try { await escalateWedgedHost(host.handle, pgid, host.hostPid); }
626:       catch (error) { errors.push(error); }
627:     }
628:     killGroup();
629:     throw incomplete;
630:   }));
631:   const failures = results.flatMap(result => result.status === "rejected" ? [result.reason] : []);
632:   if (failures.length === 0) return;
633:   if (failures.every(error => error === incomplete)) throw incomplete;
634:   if (failures.length === 1) throw failures[0];
635:   throw new AggregateError(failures, "live host containment failed");
636: }
FILE apps/madbridge/src/tui/live/composition.ts
b3db5116edbbc4ab1730fca70dd9bd14d74f40fd4ad290000c7da9b4dd759056  -
44: export async function closeActive(state: PartialBuildState): Promise<void> {
45:   let closeInFlight = false;
46:   try {
47:     try {
48:       const phase = (await state.client!.getSnapshot()).phase;
49:       closeInFlight = phase === "interrupted" || phase === "closing";
50:       if (phase === "active" || phase === "paused") await state.broker!.founderClose(crypto.randomUUID());
51:     } finally {
52:       const controller = new AbortController();
53:       try {
54:         const drained = Promise.allSettled(state.hosts.map(async host => {
55:           for await (const _ of host.handle.facts()) { /* Drain until the host finishes. */ }
56:         }));
57:         let waitingForClosed = false;
58:         const waitForClosed = async () => {
59:           waitingForClosed = true;
60:           for (;;) {
61:             controller.signal.throwIfAborted();
62:             if ((await state.client!.getSnapshot()).phase === "closed") return;
63:             await scheduler.wait(10, { signal: controller.signal });
64:           }
65:         };
66:         // HOST_DEADLINES_MS.outerBound in packages/pty-host/src/signals.ts.
67:         const deadline = scheduler.wait(5000, { signal: controller.signal }).then(() => {
68:           throw new Error(waitingForClosed ? "session close deadline" : "host fact drain deadline");
69:         });
70:         const completed = closeInFlight ? drained.then(async results => {
71:           await waitForClosed();
72:           return results;
73:         }) : drained;
74:         const results = await Promise.race([completed, deadline]);
75:         const failures = results.flatMap(result => result.status === "rejected" ? [result.reason] : []);
76:         if (failures.length === 1) throw failures[0];
77:         if (failures.length > 1) throw new AggregateError(failures, "host fact drains failed");
78:       } finally { controller.abort(); }
79:     }
80:   } finally {
81:     const releases = await Promise.allSettled(state.adapters.map(async adapter => adapter.disconnect()));
82:     try { await state.client?.close(); } finally { state.ledger?.close(); }
83:     for (const release of releases) if (release.status === "rejected") throw release.reason;
84:   }
85: }
FILE apps/madbridge/src/commands/start.ts
35e68ebcc89c5e700c7b48670ed65c8eb06f71a8c28a756233626e92d6c7f0fa  -
80:   const configFolder = paths.get("config-folder")!;
81:   const managedFolder = paths.get("managed-folder")!;
82:
83:   const ambient = process.env;
84:   const storageRootOverride = ambient.MADV_STORAGE_DIR;
85:   let observed;
86:   let user;
87:   try {
88:     observed = observeHostFacts(process.platform, ambient);
89:     if (observed === undefined) return fail("start_host_facts_unavailable", "platform");
90:     user = userInfo();
(lines omitted)
135:         repositoryRoot, worktree, ambient, hostCapabilities, observedHostFacts, now, signal,
FILE apps/madbridge/src/commands/host-facts.ts
715e41fefde894ca505f4cc2508e436134b927d88cb2816e5b0624d9448a8706  -
1: import { readFileSync, realpathSync } from "node:fs";
2: import { arch, release } from "node:os";
3: import type { ObservedSurfaceFacts } from "@madventures/protocol";
4:
5: export class HostFactError extends Error {
6:   constructor(readonly field: string) {
7:     super(`Host fact unavailable: ${field}`);
8:     this.name = "HostFactError";
9:   }
10: }
11:
12: function required(field: string, read: () => string | undefined): string {
13:   try {
14:     const value = read();
15:     if (value !== undefined && value !== "") return value;
16:   } catch { /* Keep the underlying input out of the error. */ }
17:   throw new HostFactError(field);
18: }
19:
20: export function parseOsRelease(text: string) {
21:   const fields = new Map<string, string>();
22:   for (const line of text.split("\n")) {
23:     const separator = line.indexOf("=");
24:     if (separator < 0) continue;
25:     const key = line.slice(0, separator);
26:     if (key === "NAME" || key === "VERSION_ID") {
27:       fields.set(key, line.slice(separator + 1).replace(/^"/, "").replace(/"$/, ""));
28:     }
29:   }
30:   return {
31:     os_name: required("os_name", () => fields.get("NAME")),
32:     os_version: required("os_version", () => fields.get("VERSION_ID")),
33:   };
34: }
35:
36: function macVersion(field: string, flag: "-productVersion" | "-buildVersion"): string {
37:   return required(field, () => {
38:     const result = Bun.spawnSync(["/usr/bin/sw_vers", flag], { env: {}, stdout: "pipe", stderr: "pipe" });
39:     return result.exitCode === 0 ? result.stdout.toString().trim() : "";
40:   });
41: }
42:
43: export function observeHostFacts(platform: string, environment: Record<string, string | undefined>) {
44:   if (platform !== "darwin" && platform !== "linux") return undefined;
45:   const term = required("term", () => environment.TERM);
46:   const shell = required("shell", () => environment.SHELL);
47:   const bun_path = required("bun_path", () => realpathSync(process.execPath));
48:   const common = {
49:     arch: required("arch", arch), bun_version: required("bun_version", () => Bun.version),
50:     bun_path, bun_sha256: required("bun_sha256", () => new Bun.CryptoHasher("sha256").update(readFileSync(bun_path)).digest("hex")),
FILE packages/storage/src/storage-root.ts
442bc01fc9f372bcedd7792c65534cd7f7da04f1ac0ae0a3429ce5375e3a8c95  -
33:   return join(resolvePasswdHome(), "Library", "Application Support", "MADVentures", "madventures-tui");
FILE test/phase3b/m6-iterator-observation.ts
9d170971b72dfb2903a5c734e67e1d491a32d2251e7d679cf19d4f854ccea8b5  -
30:         send() { throw new Error("Synthetic initial escalation failure."); },
FILE test/phase3b/m6-start-inputs.test.ts
617e73a185a43f22fba84d92b3e7bb0daf91ea980cbf4a520dd12340226f5fd1  -
32: test("start refuses a missing TERM before composition", () => {
33:   refused({ kind: "missing-term" }, "start_host_facts_unavailable", "term");
34: }, 8000);
FILE test/phase3b/m6-start-fixture.ts
1e8b90bc21b7d58955670db813ea566207fd4d65a79b2bb2b85d8959c8f8a757  -
72:     const environment = {
73:       HOME: f.root, TMPDIR: f.temp, PATH: f.bin, SHELL: "/synthetic/shell",
74:       ...(scenario.kind === "missing-term" ? {} : { TERM: "synthetic-terminal" }),
75:       MADV_STORAGE_DIR: f.storageRootOverride, MADV_RUNTIME_DIR: runtime,
76:     };
FILE test/phase3a/harness-separation.test.ts
0cc8e4c31e2e476049ebcedecc6d5ea8075bda4d37f00b1374bc5f65ef0eea30  -
7: import * as ts from "typescript";
(lines omitted)
19: // Exact-byte exceptions approved in the Task 48 supplement (SHA-256 1a89df93b328362159825b3c3c8e1d578924763dc94c5e0d5791991096ed136d).
20: // Drift requires review; these are expression exceptions, never file exclusions.
21: const EXCEPTIONS: Readonly<Record<string, { sha256: string; call?: string }>> = {
22:   [ROUTER_IMPORTER]: { sha256: "2faefe54d7c9be2051bce621629203072515263d58bc69b31bd2fe927faedb01" },
23:   "packages/protocol/src/adapter-registry.ts": {
24:     sha256: "6d96ef306ae724f0f6a8e2979c1c89388b0a3c9e10ea99f1842be6387bd8c5b4", call: "source[Symbol.iterator]()",
25:   },
26:   "packages/protocol/src/lifecycle-events.ts": {
27:     sha256: "9210012a505848a7379ab7b9cf9d840f33197de58f85b23c359653760479c603", call: "PAYLOAD_SHAPE[knownType](payload)",
28:   },
29:   "packages/supervisor/src/build.ts": {
30:     sha256: "210ba11211e152c6de15ba6210e3a39a464e1e2166072fa6f697de18b989854f", call: "host.handle.facts()[Symbol.asyncIterator]()",
31:   },
32: };
(lines omitted)
201:   function visit(node: ts.Node): void {
202:     if ((ts.isImportDeclaration(node) || ts.isExportDeclaration(node)) && node.moduleSpecifier
203:       && ts.isStringLiteral(node.moduleSpecifier) && MARKER.test(node.moduleSpecifier.text) && !permittedRouter(node)) report("static-import", node);
204:     if (ts.isImportEqualsDeclaration(node) && ts.isExternalModuleReference(node.moduleReference)
205:       && node.moduleReference.expression && hasMarker(node.moduleReference.expression)) report("static-import", node);
206:     if (ts.isImportTypeNode(node) && hasMarker(node.argument)) report("static-import", node);
207:     if (ts.isCallExpression(node)) {
208:       const callee = unwrap(node.expression), name = reference(callee);
209:       const declaration = ts.isIdentifier(callee) ? binding(callee) : undefined;
210:       const method = ts.isPropertyAccessExpression(callee) ? callee.name.text
211:         : (declaration == null ? undefined : methods.get(declaration)?.method) ?? name?.split(".").at(-1);
212:       if (callee.kind === ts.SyntaxKind.ImportKeyword || (ts.isIdentifier(callee) && callee.text === "require") || name === "require") {
213:         const target = node.arguments[0] === undefined ? undefined : stringValue(node.arguments[0]);
214:         if (target === undefined) report("dynamic-import-unresolvable", node);
215:         else if (MARKER.test(target)) report("dynamic-import", node);
216:       }
217:       const marked = node.arguments.some(argument => hasMarker(argument));
218:       if (marked && method !== undefined && dispatch.has(method)) report("command-dispatch", node);
219:       if (marked && (method === "join" || method === "resolve")) report("path-construction", node);
220:       if (ts.isElementAccessExpression(callee)) {
221:         if (!ts.isStringLiteral(callee.argumentExpression)) {
222:           if (!(pinned && exception?.call === node.getText(tree))) report("computed-dispatch-unresolvable", node);
223:         } else if (["join", "resolve"].includes(callee.argumentExpression.text) && marked) report("path-construction", node);
224:       }
225:     }
226:     if (ts.isTaggedTemplateExpression(node)) {
227:       const tag = reference(node.tag);
228:       if ((tag === "$" || tag === "bun.$") && hasMarker(node.template)) report("command-dispatch", node);
229:     }
230:     if ((ts.isBinaryExpression(node) && node.operatorToken.kind === ts.SyntaxKind.PlusToken || ts.isTemplateExpression(node))
231:       && hasMarker(node)) report("path-construction", node);
232:     const gated = ts.isIfStatement(node) ? hasMarker(node.thenStatement) || (node.elseStatement !== undefined && hasMarker(node.elseStatement))
233:       : ts.isConditionalExpression(node) ? hasMarker(node.whenTrue) || hasMarker(node.whenFalse)
234:       : ts.isSwitchStatement(node) ? hasMarker(node.caseBlock)
235:       : ts.isBinaryExpression(node) && logical.has(node.operatorToken.kind) && hasMarker(node);
236:     if (gated) {
237:       report("control-flow-gate", node);
238:       if (hasEnvironment(node)) report("environment-gate", node);
239:     }
240:     ts.forEachChild(node, visit);
241:   }
FILE test/phase3a/runtime-harness.ts
785486c553e9fd4679f6858feddf0caa4bdc1775676989ea8d3eef19990a6db5  -
318:   // A private disposable home child also satisfies the shared-/tmp exclusion on Linux.
319:   const root = mkdtempSync(join(realpathSync(user.homedir), ".madbridge-task48-"));
FILE apps/madbridge/test/pty-focus.test.tsx
2faefe54d7c9be2051bce621629203072515263d58bc69b31bd2fe927faedb01  -
FILE packages/protocol/src/lifecycle-events.ts
9210012a505848a7379ab7b9cf9d840f33197de58f85b23c359653760479c603  -
FILE bun.lock
a4456b4e2133404912b477ccf0196e4cfa41aed132f117d5ef85d4a25ce99830  -
Exit status 0
~~~

All requested pins and cited lines match. Logs 057–058 and 064–066
trace direct calls, executeProbe, preflight dependency dispatch, imports,
fixtures and test entry points. No prohibited TUI references. The direct
identity scripts in attestation.test.ts finish after output except the
one case B14.5 replaces. Both preflight.test.ts scripts finish on identity,
including the auth hang fixture. Phase 3A fixture-adapters and Phase 3B
unbridged-stand-in end their identity branches after logging init.
Phase 3B stand-in emits init and finishes the nonterminal branch, including
the delegates for end, transport and monitor cases. Session loops are
separate. Injected preflight results bypass the runner.

## Task detail before implementation

Commit 1 opens this log. Commit 2 delivers C1. In attestation.ts line 91
selects 30000 for identity or madv, keeping 47 for other auth. Retain
92 and 151–153 for the monotonic interval through both drains. Remove
the identity reason at 103–104 and detection at 134–136. Keep cancellation,
overflow, stream failure, deadline, 500 ms grace and 1000 ms cleanup.
Remove 163's success path, leaving only timely natural reaping eligible
at 165. Preserve input, limits, parsers, diagnostics and preflight order
under B14–15. Replace “identity ends a continuing session through bounded cleanup”
with “identity waits for a continuing session to exit without signals”
in attestation.test.ts, using a short natural exit. Update only line 55
of madv-probes.test.ts.

Commit 2 adds packages/supervisor/test/m6-identity.test.ts. Breaks
1a–1e touch only packages/supervisor/src/attestation.ts.

| B19 | Test | Stand-in and break |
|---|---|---|
| 1 | identity waits for later events and natural exit | Delayed private Bun script without a TERM handler, observe exit, bytes and signals. 1a restores early wake. |
| 2 | identity and auth enforce separate reaping deadlines | Synthetic streams and elapsed clock at 29999, 30001 and auth 6000. 1b restores 5000 for identity. |
| 3 | identity cleanup fails after TERM or KILL at the deadline | Fake clock through 30000 and 30500 with cooperative and resistant processes. 1d accepts matching cleanup. |
| 4 | identity rejects nonzero exit and self termination | Matching init then error exit or self signal. 1e accepts nonzero exit. |

1c gives auth 30000 too. Run madv-probes.test.ts for “registration
chooses 30 seconds beside Claude's 5 seconds” line 59 and separately
preflight.test.ts for “the auth probe enforces the 5,000 ms execution
deadline” with its B19 timeout exception.

Commit 3 adds B19.5 in test/phase3b/m6-correction.test.ts. Each row
names the production file touched only by the indicated working-tree break.

| B16 | Test | Method and break |
|---|---|---|
| 1 | closeActive reports both drains in host order after release | Reject in reverse order, record both adapters, client and ledger. 2.A throws first in composition.ts. |
| 2 | bypass closes stdin before group kill | Owned detached process, throwing send, empty facts and one call list. 3.A swaps calls in build.ts. |
| 3 | containment consumes rejected iterator return | Own process outlives bound, pending read, rejected return, isolated child records unhandled events and exact error. 5.A removes catch in build.ts. |
| 5 | start reads only the approved environment member | TypeScript source traversal checks process.env, binding, accesses and both whole passes. 8.A adds alternate fallback in start.ts. |
| 6 | host facts reject missing and empty SHELL | Synthetic TERM with both invalid shell inputs. 9.A defaults shell in host-facts.ts. |
| 6 | start refuses missing SHELL before composition | Extend m6-start-fixture.ts to omit SHELL, retaining private storage, managed refusal and child observations. Same 9.A. |

C3 changes only build.ts temporarily. Swallow the second escalation
error in 6.A and run each of m6-findings.test.ts, m6-termination.test.ts,
malformed-host.test.ts and m6-iterator-close.test.ts under test/phase3b
per M6 R2 and R3. Restore the pin before the full run. Commit 4 closes
the log before B22. No real surface or production startup is involved.
