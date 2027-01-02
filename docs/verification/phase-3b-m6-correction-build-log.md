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

## Closing record before B22

B17 commit sequence and paths are in 188 and 183 below. The C1 change to
runBoundedProbe leaves EXECUTION_MS as the auth value and uses a constant
clean predicate. Cleanup still awaits final reaping and cannot admit a
result. B14.5 changed only the continuing-session test and the one auth
comment. The two names are in the opening and the comparison. C2 adds
the tests in the opening table and m6-return-child.ts for the rejected
return. observeStartInput and StartCase gained missing-shell. No other
existing helper changed. All diff quotations remove trailing whitespace.
The following file and name map also records the ten observed passes.

~~~text
f0d7a19d9797b31e76a56599b0606ad59d91b103d44b0548735476387725b88a  logs/188-full.log
427dc509b48679d90eb2062d1aaaedf2e6336359 71576fb428c0d50fb0ca4b024adcc42c7f91331f docs(verification): open the M6 correction build log

 .../phase-3b-m6-correction-build-log.md            | 1043 ++++++++++++++++++++
 1 file changed, 1043 insertions(+)
d57b543058e29d98a19bec1715e9f0746c29bf34 427dc509b48679d90eb2062d1aaaedf2e6336359 fix(supervisor): await natural Claude identity probe exit

 packages/supervisor/src/attestation.ts       |  16 ++-
 packages/supervisor/test/attestation.test.ts |   6 +-
 packages/supervisor/test/m6-identity.test.ts | 145 +++++++++++++++++++++++++++
 packages/supervisor/test/madv-probes.test.ts |   2 +-
 4 files changed, 155 insertions(+), 14 deletions(-)
94ff1145f930a4935bda58277c167b487ca45670 d57b543058e29d98a19bec1715e9f0746c29bf34 test(m6): cover drain failures, containment and startup inputs

 test/phase3b/m6-correction.test.ts | 141 +++++++++++++++++++++++++++++++++++++
 test/phase3b/m6-return-child.ts    |  45 ++++++++++++
 test/phase3b/m6-start-fixture.ts   |   5 +-
 3 files changed, 189 insertions(+), 2 deletions(-)
Tue Dec 15 18:29:11 UTC 2026
Exit status 0
~~~

~~~text
b052afcc9c8d811560ac94481d0c0702d8c7447bb47cf546a66a4673a8fc24d5  logs/183-full.log
A	docs/verification/phase-3b-m6-correction-build-log.md
M	packages/supervisor/src/attestation.ts
M	packages/supervisor/test/attestation.test.ts
A	packages/supervisor/test/m6-identity.test.ts
M	packages/supervisor/test/madv-probes.test.ts
A	test/phase3b/m6-correction.test.ts
A	test/phase3b/m6-return-child.ts
M	test/phase3b/m6-start-fixture.ts
Tue Dec 15 18:29:11 UTC 2026
Exit status 0
~~~

~~~text
f81187185870f17f049b9d219c7a65513e780ccaf8b897c100511e11e2ddfa49  logs/187-full.log
diff --git a/packages/supervisor/src/attestation.ts b/packages/supervisor/src/attestation.ts
index 8397014..ee8c68f 100644
--- a/packages/supervisor/src/attestation.ts
+++ b/packages/supervisor/src/attestation.ts
@@ -88,7 +88,7 @@ const runtime: ProbeRuntime = {
 export async function runBoundedProbe(request: ProbeRequest, overrides: Partial<ProbeRuntime> = {}): Promise<ProbeResult> {
   const rt = { ...runtime, ...overrides };
   const madv = request.registration?.surface === "madv-surface";
-  const executionMs = madv ? 30_000 : EXECUTION_MS;
+  const executionMs = madv || request.kind === "identity" ? 30_000 : EXECUTION_MS;
   const started = rt.now();
   let stdoutBytes = 0, stderrBytes = 0;
   let exitCode: number | null = null;
@@ -100,8 +100,8 @@ export async function runBoundedProbe(request: ProbeRequest, overrides: Partial<
   let oversized = false;
   const timers = new Set<ReturnType<typeof setTimeout>>();
   const readers: { cancel(): Promise<void> }[] = [];
-  let wake!: (reason: "cancel" | "overflow" | "identity") => void;
-  const interrupted = new Promise<"cancel" | "overflow" | "identity">(resolve => { wake = resolve; });
+  let wake!: (reason: "cancel" | "overflow") => void;
+  const interrupted = new Promise<"cancel" | "overflow">(resolve => { wake = resolve; });
   const abort = () => wake("cancel");
   function result(ok: boolean): ProbeResult {
     return Object.freeze({ ok, diagnostic: Object.freeze({
@@ -131,9 +131,6 @@ export async function runBoundedProbe(request: ProbeRequest, overrides: Partial<
         if (count > STREAM_LIMIT) { oversized = true; wake("overflow"); continue; }
         if (name === "stdout") {
           output += decoder.decode(value, { stream: true });
-          // Detect only the event boundary while streaming. Identity field
-          // validation, like auth parsing, happens after exit and reaping.
-          if (request.kind === "identity" && !madv && firstInit(output) !== undefined) wake("identity");
         }
       }
       if (name === "stdout") output += decoder.decode();
@@ -150,17 +147,16 @@ export async function runBoundedProbe(request: ProbeRequest, overrides: Partial<
     });
     const reaped = Promise.all([observedExit, consume(process.stdout, "stdout"), consume(process.stderr, "stderr")]).then(() => "reaped" as const);
     const reason = await deadline(Promise.race([reaped, interrupted]), started + executionMs);
-    let clean = reason === "reaped" && rt.now() - started <= executionMs;
+    const clean = reason === "reaped" && rt.now() - started <= executionMs;
     if (reason !== "reaped") {
       const cleanupStart = rt.now();
       const end = Math.min(cleanupStart + CLEANUP_MS, started + executionMs + CLEANUP_MS);
       if (!exitObserved) { try { process.kill("SIGTERM"); } catch { streamFailure = true; } }
-      let completion = await deadline(reaped, Math.min(cleanupStart + GRACE_MS, end));
+      const completion = await deadline(reaped, Math.min(cleanupStart + GRACE_MS, end));
       if (completion !== "reaped") {
         if (!exitObserved) { try { process.kill("SIGKILL"); } catch { streamFailure = true; } }
-        completion = await deadline(reaped, end);
+        await deadline(reaped, end);
       }
-      clean = reason === "identity" && completion === "reaped" && rt.now() <= end;
     }
     if (!clean || request.signal.aborted || streamFailure || oversized || !exitObserved || exitCode !== 0 || signal !== null) return result(false);
     // No output parser is reached before the subprocess's exit promise and
diff --git a/packages/supervisor/test/attestation.test.ts b/packages/supervisor/test/attestation.test.ts
index df3c081..dfa0fc8 100644
--- a/packages/supervisor/test/attestation.test.ts
+++ b/packages/supervisor/test/attestation.test.ts
@@ -49,10 +49,10 @@ test("identity uses only the first system/init event and fixed stdin",async()=>{
   expect(parseIdentity('{"type":"system","subtype":"init","model":"wrong","claude_code_version":"2.1.296"}\n{"type":"system","subtype":"init","model":"exact","claude_code_version":"2.1.296"}',"exact",["2.1.296"])).toBe(false);
   const req=request(`const input=await Bun.stdin.text();if(input!==${JSON.stringify(IDENTITY_PROBE_INPUT)})process.exit(1);console.log(JSON.stringify({type:'system',subtype:'init',model:'exact',claude_code_version:'2.1.296'}));`,"identity");expect((await runBoundedProbe(req)).ok).toBe(true);
 });
-test("identity ends a continuing session through bounded cleanup",async()=>{
+test("identity waits for a continuing session to exit without signals",async()=>{
   const signals:string[]=[];
-  const req=request("process.on('SIGTERM',()=>process.exit(0));console.log(JSON.stringify({type:'system',subtype:'init',model:'exact',claude_code_version:'2.1.296'}));setInterval(()=>{},100);","identity");
-  expect((await runBoundedProbe(req,{spawn:wrappedSpawn(signals)})).ok).toBe(true);expect(signals).toEqual(["SIGTERM"]);
+  const req=request("process.on('SIGTERM',()=>process.exit(0));console.log(JSON.stringify({type:'system',subtype:'init',model:'exact',claude_code_version:'2.1.296'}));setTimeout(()=>process.exit(0),100);","identity");
+  expect((await runBoundedProbe(req,{spawn:wrappedSpawn(signals)})).ok).toBe(true);expect(signals).toEqual([]);
 });
 test("successful bounded execution",async()=>{expect((await runBoundedProbe(request(passSource))).ok).toBe(true);});
 test("spawn failure is bounded and fail closed",async()=>{const req=request(passSource);rmSync(req.executablePath);expect((await runBoundedProbe(req)).ok).toBe(false);});
diff --git a/packages/supervisor/test/madv-probes.test.ts b/packages/supervisor/test/madv-probes.test.ts
index c878073..7097edf 100644
--- a/packages/supervisor/test/madv-probes.test.ts
+++ b/packages/supervisor/test/madv-probes.test.ts
@@ -52,7 +52,7 @@ test("madv-surface identity continues beyond init to natural exit", async () =>
 });
 test("registration chooses 30 seconds beside Claude's 5 seconds", async () => {
   const madv = wire(init, response);
-  // Auth runs to exit; Claude identity deliberately wakes at its first init.
+  // Claude identity and both madv probes get 30 seconds. Claude auth keeps 5.
   const claude = JSON.stringify({ loggedIn: true, authMethod: "claude.ai", apiProvider: "firstParty", subscriptionType: "max" });
   expect((await runBoundedProbe(request(), complete(madv, { elapsed: 6_000 }))).ok).toBe(true);
   expect((await runBoundedProbe(request("auth", "claude-code"), complete(claude, { elapsed: 4_999 }))).ok).toBe(true);
diff --git a/test/phase3b/m6-start-fixture.ts b/test/phase3b/m6-start-fixture.ts
index afa9e9e..d9d30f5 100644
--- a/test/phase3b/m6-start-fixture.ts
+++ b/test/phase3b/m6-start-fixture.ts
@@ -8,7 +8,7 @@ import { offlineStart } from "./offline";
 export const startFlags = ["envelope", "repository-root", "worktree", "working-directory", "config-folder", "managed-folder", "approved-path"] as const;
 type Flag = typeof startFlags[number];
 export type StartCase = { kind: "missing" | "malformed" | "not-folder"; flag: Flag }
-  | { kind: "invalid-envelope" | "missing-envelope" | "missing-term" | "no-executable" | "no-record" | "mismatched-record" };
+  | { kind: "invalid-envelope" | "missing-envelope" | "missing-term" | "missing-shell" | "no-executable" | "no-record" | "mismatched-record" };

 type StartObservation = {
   result: { exitCode: number; stdout: string; stderr: string };
@@ -70,7 +70,8 @@ export function observeStartInput(scenario: StartCase) {
     writeFileSync(join(f.managed, "managed-mcp.json"), "{}");
     const runtime = join(f.root, ".madv-runtime");
     const environment = {
-      HOME: f.root, TMPDIR: f.temp, PATH: f.bin, SHELL: "/synthetic/shell",
+      HOME: f.root, TMPDIR: f.temp, PATH: f.bin,
+      ...(scenario.kind === "missing-shell" ? {} : { SHELL: "/synthetic/shell" }),
       ...(scenario.kind === "missing-term" ? {} : { TERM: "synthetic-terminal" }),
       MADV_STORAGE_DIR: f.storageRootOverride, MADV_RUNTIME_DIR: runtime,
     };
Tue Dec 15 18:29:11 UTC 2026
Exit status 0
~~~

~~~text
5de8334966931d5a2871109cf9ae2304d1577da6475324b9788bd9de4d5c81bc  logs/181-full.log
Rename packages/supervisor/test/attestation.test.ts	(pass) identity waits for a continuing session to exit without signals
Added test/phase3b/m6-correction.test.ts	(pass) closeActive reports both drains in host order after release
Added test/phase3b/m6-correction.test.ts	(pass) bypass closes stdin before group kill
Added test/phase3b/m6-correction.test.ts	(pass) containment consumes rejected iterator return
Added test/phase3b/m6-correction.test.ts	(pass) start reads only the approved environment member
Added test/phase3b/m6-correction.test.ts	(pass) host facts reject missing and empty SHELL
Added test/phase3b/m6-correction.test.ts	(pass) start refuses missing SHELL before composition
Added packages/supervisor/test/m6-identity.test.ts	(pass) identity waits for later events and natural exit
Added packages/supervisor/test/m6-identity.test.ts	(pass) identity and auth enforce separate reaping deadlines
Added packages/supervisor/test/m6-identity.test.ts	(pass) identity cleanup fails after TERM or KILL at the deadline
Added packages/supervisor/test/m6-identity.test.ts	(pass) identity rejects nonzero exit and self termination
2264 10 1 0
Tue Dec 15 18:29:11 UTC 2026
Exit status 0
~~~

| B19 | File | Added test |
|---|---|---|
| 5 | test/phase3b/m6-correction.test.ts | closeActive reports both drains in host order after release |
| 5 | test/phase3b/m6-correction.test.ts | bypass closes stdin before group kill |
| 5 | test/phase3b/m6-correction.test.ts | containment consumes rejected iterator return |
| 5 | test/phase3b/m6-correction.test.ts | start reads only the approved environment member |
| 5 | test/phase3b/m6-correction.test.ts | host facts reject missing and empty SHELL |
| 5 | test/phase3b/m6-correction.test.ts | start refuses missing SHELL before composition |
| 1 | packages/supervisor/test/m6-identity.test.ts | identity waits for later events and natural exit |
| 2 | packages/supervisor/test/m6-identity.test.ts | identity and auth enforce separate reaping deadlines |
| 3 | packages/supervisor/test/m6-identity.test.ts | identity cleanup fails after TERM or KILL at the deadline |
| 4 | packages/supervisor/test/m6-identity.test.ts | identity rejects nonzero exit and self termination |

### B10 placement and the clock correction

Log 090 failed before the C1 commit. The test assumed its zero tick and
subsequent fake advancement would stop before the deadline. The TERM
callback had already observed 30000 at the pre-deadline assertion.
The production clock did not set the test clock. All 20 isolated trials
in 093 reproduced the same failure (094). Under DEC-20261129-01 B11.1
I replaced that advancement in 095 with an explicit monotonic queue
shared by now and the fake timer callbacks. The assertions and deadlines
stand. Globals are restored in finally. All 50 trials in 098 passed
(200 test passes). This is the only implementation correction, included
in d57b543058e29d98a19bec1715e9f0746c29bf34. No break preceded it.
The queue implementation is the only change of testing method.

~~~text
0f9f0a7816cac9a2bbd0172460ff8ff5e3e544d69402a092f8c471389d79bfb0  logs/090-c1.log
bun test v1.4.2 (744846f84)

packages/supervisor/test/madv-probes.test.ts:
(pass) dispatch keeps Claude probes and input unchanged [1.12ms]
(pass) madv-surface identity continues beyond init to natural exit [11.68ms]
(pass) registration chooses 30 seconds beside Claude's 5 seconds [0.46ms]
(pass) madv-surface identity failures map to identity_mismatch [1.04ms]
(pass) madv-surface auth failures map to auth_not_ready [0.72ms]
(pass) madv-surface keeps both raw stream limits and metadata-only diagnostics [0.47ms]
(pass) madv-surface pre-spawn cancellation and spawn failure fail closed [0.19ms]
(pass) madv-surface cancellation retains bounded cleanup and reaping [500.82ms]

packages/supervisor/test/m6-identity.test.ts:
(pass) identity waits for later events and natural exit [263.01ms]
(pass) identity and auth enforce separate reaping deadlines [0.87ms]
 98 |         jest.advanceTimersByTime(delta);
 99 |         for (let turn = 0; turn < 16; turn++) await Promise.resolve();
100 |       }
101 |       await advance(0);
102 |       await advance(29_999);
103 |       expect(signals).toEqual([]);
                            ^
error: expect(received).toEqual(expected)

- []
+ [
+   [
+     "SIGTERM",
+     30000,
+   ],
+ ]

- Expected  - 1
+ Received  + 6

      at <anonymous> (/Users/michaeldaley/builds/m6-c1/tui/packages/supervisor/test/m6-identity.test.ts:103:23)
(fail) identity cleanup fails after TERM or KILL at the deadline [1.43ms]
(pass) identity rejects nonzero exit and self termination [429.50ms]

packages/supervisor/test/attestation.test.ts:
(pass) identity accepts an exact model and supported CLI version [88.42ms]
(pass) identity rejects a model mismatch [150.24ms]
(pass) identity rejects a missing system/init event [75.45ms]
(pass) identity rejects an unsupported CLI version [71.00ms]
(pass) identity uses only the first system/init event and fixed stdin [71.03ms]
(pass) identity waits for a continuing session to exit without signals [175.14ms]
(pass) successful bounded execution [137.46ms]
(pass) spawn failure is bounded and fail closed [1.81ms]
(pass) pre-spawn cancellation starts no child [0.74ms]
(pass) post-spawn cancellation reaps within the cleanup budget [584.06ms]
(pass) signal termination fails closed [94.50ms]
(pass) stdout overflow fails closed [100.86ms]
(pass) stderr overflow fails closed [79.28ms]
(pass) exactly 65,536 bytes on either stream is permitted [77.72ms]
(pass) execution deadline includes normal reaping [124.07ms]
(pass) timeout uses a monotonic clock and forced SIGKILL [5505.10ms]
(pass) forced cleanup accounts for grace escalation and reaping [559.60ms]
(pass) cleanup budget exhaustion fails closed [1056.77ms]
(pass) auth parsing occurs only after clean exit and reaping [230.62ms]
(pass) malformed JSON and every incorrect auth predicate fail closed [1314.80ms]
(pass) diagnostics contain only metadata on success and every failure [2101.15ms]

1 tests failed:
(fail) identity cleanup fails after TERM or KILL at the deadline [1.43ms]

 32 pass
 1 fail
 366 expect() calls
Ran 33 tests across 3 files. [13.83s]
Tue Dec 15 16:52:15 UTC 2026
Exit status 1
~~~

### Findings and attempts from the corrected review

The source is prompt/review-m6-r1-correction-1.md, sections 3 and 5, SHA-256 60f07cf8ba13794b401f935f6517113616c4a019971347a0e4a4d6ac4cd058c1. Review log names in the quotation belong to that review.

~~~text
87f1a4e11a247920e70dc7186695c1c1298432a71e5b3c14aa694df6c234dce0  logs/054-read.log
1. **Finding 1 (ADVISORY, Item 2):** `apps/madbridge/src/tui/live/composition.ts` line 77 (`if (failures.length > 1) throw new AggregateError(failures, "host fact drains failed");`). Dropping `AggregateError` in favor of `throw failures[0]` when multiple hosts reject (Attempt 2.A) still passes all 8 tests in `test/phase3b/m6-close-active.test.ts` and `test/phase3b/h3-close-active.test.ts` because no test exercises simultaneous rejection of two host fact streams. No breach of `DEC-20261210-01` B21 (which requires a rejection whose form the build log names).
2. **Finding 2 (ADVISORY, Item 3):** `packages/supervisor/src/build.ts` lines 606–607. Swapping `attempt(() => host.handle.closeStdin());` after `if (bypassed) killGroup();` (Attempt 3.A) passes all 12 tests across `m6-termination.test.ts`, `malformed-host.test.ts`, `h3-termination.test.ts`, and `h3-founder-close.test.ts`. No breach of `DEC-20261210-01` B22.
3. **Finding 3 (ADVISORY, Item 5):** `packages/supervisor/src/build.ts` line 621. Removing `.catch(() => {})` on `facts?.return?.()` (Attempt 5.A) passes `m6-iterator-close.test.ts` and `harness-separation.test.ts` because no test rejects the promise returned by `return()` at the bound. No breach of `DEC-20261210-01` B23.
4. **Finding 4 (ADVISORY, Item 6):** `packages/supervisor/src/build.ts` lines 625–626. Swallowing the error in `catch { /* swallowed */ }` around the second `escalateWedgedHost` call without `errors.push(error)` (Attempt 6.A) passes `m6-findings.test.ts` because `throw incomplete` immediately follows `killGroup()`. No breach of `DEC-20261210-01` B24 item 3.
5. **Finding 5 (ADVISORY, Item 8):** `apps/madbridge/src/commands/start.ts` line 84. Adding a fallback `?? ambient.MADV_ALT_STORAGE` to `storageRootOverride` (Attempt 8.A) passes all 70 tests across `m6-start-inputs.test.ts`, `m4-findings.test.tsx`, `cli-gate.test.ts`, and `cli.test.ts` because `MADV_ALT_STORAGE` is unset in those tests. No breach of `DEC-20261210-01` B25 item 1.
6. **Finding 6 (ADVISORY, Item 9):** `apps/madbridge/src/commands/host-facts.ts` line 46. Defaulting a missing `SHELL` (`environment.SHELL ?? "/bin/zsh"`) instead of throwing `HostFactError("shell")` (Attempt 9.A) passes all 29 tests in `m6-host-facts.test.ts` and `m6-start-inputs.test.ts` because `m6-start-inputs.test.ts` tests missing `TERM` only and `m6-host-facts.test.ts` always supplies both `TERM` and `SHELL`. No breach of `DEC-20261212-01` B2 item 6 or B5.


(lines omitted)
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
(lines omitted)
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
(lines omitted)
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
(lines omitted)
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
(lines omitted)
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
(lines omitted)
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
~~~

### Breaks under B19 and B10

Each group quotes the working diff, every result and the clean restore
with paired HEAD and disk hashes. DEC-20261129-01 B11.4 applied at
each restore. No attempt was inconclusive or declined. Each result
below follows its own logged load wait under B11.3. B11.2 keeps
goldens unchanged. The TUI scan in 189 found no matches.

#### 1a sent TERM before natural exit, caught at line 50.

~~~text
9b69d667ee6e3e3b5ecfe3ca65e26aeb5da9c8117996f8da6e3397d94143285f  logs/101-1a.log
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
Tue Dec 15 17:07:57 UTC 2026
Exit status 0
~~~

~~~text
cf0109fe725ccaaf9006585c8f7363659284de7e421d457eb8dc5aa3b9074b62  logs/104-1a-test.log
bun test v1.4.2 (744846f84)

packages/supervisor/test/m6-identity.test.ts:
45 |   } finally { fixture.dispose(); }
46 | }
47 |
48 | test("identity waits for later events and natural exit", async () => {
49 |   const { result, exited, signals } = await observe("await Bun.sleep(30);");
50 |   expect(signals).toEqual([]);
                       ^
error: expect(received).toEqual(expected)

- []
+ [
+   "SIGTERM",
+ ]

- Expected  - 1
+ Received  + 3

      at <anonymous> (/Users/michaeldaley/builds/m6-c1/tui/packages/supervisor/test/m6-identity.test.ts:50:19)
(fail) identity waits for later events and natural exit [193.29ms]
68 |         kill() { throw new Error("unexpected cleanup"); },
69 |       }),
70 |     });
71 |     return result.diagnostic.result;
72 |   }
73 |   expect(await complete("identity", 29_999)).toBe("pass");
                                                  ^
error: expect(received).toBe(expected)

Expected: "pass"
Received: "identity_mismatch"

      at <anonymous> (/Users/michaeldaley/builds/m6-c1/tui/packages/supervisor/test/m6-identity.test.ts:73:46)
(fail) identity and auth enforce separate reaping deadlines [0.34ms]
112 |         clock = end;
113 |         for (let turn = 0; turn < 16; turn++) await Promise.resolve();
114 |       }
115 |       await advance(0);
116 |       await advance(29_999);
117 |       expect(signals).toEqual([]);
                            ^
error: expect(received).toEqual(expected)

- []
+ [
+   [
+     "SIGTERM",
+     0,
+   ],
+ ]

- Expected  - 1
+ Received  + 6

      at <anonymous> (/Users/michaeldaley/builds/m6-c1/tui/packages/supervisor/test/m6-identity.test.ts:117:23)
(fail) identity cleanup fails after TERM or KILL at the deadline [0.75ms]
133 | });
134 |
135 | test("identity rejects nonzero exit and self termination", async () => {
136 |   for (const ending of ["process.exit(7);", "process.kill(process.pid, 'SIGTERM');"]) {
137 |     const { result, signals } = await observe(ending);
138 |     expect(signals).toEqual([]);
                          ^
error: expect(received).toEqual(expected)

- []
+ [
+   "SIGTERM",
+ ]

- Expected  - 1
+ Received  + 3

      at <anonymous> (/Users/michaeldaley/builds/m6-c1/tui/packages/supervisor/test/m6-identity.test.ts:138:21)
(fail) identity rejects nonzero exit and self termination [69.36ms]

 0 pass
 4 fail
 4 expect() calls
Ran 4 tests across 1 file. [272.00ms]
Tue Dec 15 17:15:04 UTC 2026
Exit status 1
~~~

~~~text
f54b3a0c3d2f830a63bf4a7383e260f007cfbcae38d61a37524f49367108526e  logs/105-1a-restore.log
git -C tui restore -- packages/supervisor/src/attestation.ts && git -C tui status --porcelain -- packages/supervisor/src/attestation.ts && git -C tui show HEAD:packages/supervisor/src/attestation.ts | shasum -a 256 && shasum -a 256 tui/packages/supervisor/src/attestation.ts && git -C tui diff --exit-code HEAD -- packages/supervisor/src/attestation.ts && grep -F "(fail) identity waits for later events and natural exit" logs/104-1a-test.log && grep -E 'at .*m6-identity.test.ts:[0-9]+:' logs/104-1a-test.log
12:15  7 users, load averages: 1.63 1.60 1.52
Tue Dec 15 17:15:04 UTC 2026
0ab3acc0dbe779e66e9de890fbd0dc8614650f43538a6362118f29244aacb952  -
0ab3acc0dbe779e66e9de890fbd0dc8614650f43538a6362118f29244aacb952  tui/packages/supervisor/src/attestation.ts
(fail) identity waits for later events and natural exit [193.29ms]
      at <anonymous> (/Users/michaeldaley/builds/m6-c1/tui/packages/supervisor/test/m6-identity.test.ts:50:19)
      at <anonymous> (/Users/michaeldaley/builds/m6-c1/tui/packages/supervisor/test/m6-identity.test.ts:73:46)
      at <anonymous> (/Users/michaeldaley/builds/m6-c1/tui/packages/supervisor/test/m6-identity.test.ts:117:23)
      at <anonymous> (/Users/michaeldaley/builds/m6-c1/tui/packages/supervisor/test/m6-identity.test.ts:138:21)
Tue Dec 15 17:15:04 UTC 2026
Exit status 0
~~~

#### 1b rejected timely identity at 29999, caught at 73.

~~~text
7b98761f690fbfe703d035da9dc34ebf25e25878ec82000cbe12a03ec0ef3d44  logs/106-1b.log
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
Tue Dec 15 17:15:04 UTC 2026
Exit status 0
~~~

~~~text
7635131eeb65678397066999584f28a4b28d35340decfeada0f542cc8c7b1166  logs/109-1b-test.log
bun test v1.4.2 (744846f84)

packages/supervisor/test/m6-identity.test.ts:
(pass) identity waits for later events and natural exit [179.43ms]
68 |         kill() { throw new Error("unexpected cleanup"); },
69 |       }),
70 |     });
71 |     return result.diagnostic.result;
72 |   }
73 |   expect(await complete("identity", 29_999)).toBe("pass");
                                                  ^
error: expect(received).toBe(expected)

Expected: "pass"
Received: "identity_mismatch"

      at <anonymous> (/Users/michaeldaley/builds/m6-c1/tui/packages/supervisor/test/m6-identity.test.ts:73:46)
(fail) identity and auth enforce separate reaping deadlines [0.67ms]
112 |         clock = end;
113 |         for (let turn = 0; turn < 16; turn++) await Promise.resolve();
114 |       }
115 |       await advance(0);
116 |       await advance(29_999);
117 |       expect(signals).toEqual([]);
                            ^
error: expect(received).toEqual(expected)

- []
+ [
+   [
+     "SIGTERM",
+     29999,
+   ],
+ ]

- Expected  - 1
+ Received  + 6

      at <anonymous> (/Users/michaeldaley/builds/m6-c1/tui/packages/supervisor/test/m6-identity.test.ts:117:23)
(fail) identity cleanup fails after TERM or KILL at the deadline [0.92ms]
(pass) identity rejects nonzero exit and self termination [352.30ms]

 2 pass
 2 fail
 16 expect() calls
Ran 4 tests across 1 file. [541.00ms]
Tue Dec 15 17:15:09 UTC 2026
Exit status 1
~~~

~~~text
3222d0c57a8c017d398c58960d36a2e91a19240a55751a5bb0da7a1c712dc6be  logs/110-1b-restore.log
git -C tui restore -- packages/supervisor/src/attestation.ts && git -C tui status --porcelain -- packages/supervisor/src/attestation.ts && git -C tui show HEAD:packages/supervisor/src/attestation.ts | shasum -a 256 && shasum -a 256 tui/packages/supervisor/src/attestation.ts && git -C tui diff --exit-code HEAD -- packages/supervisor/src/attestation.ts && grep -F "(fail) identity and auth enforce separate reaping deadlines" logs/109-1b-test.log && grep -E 'at .*m6-identity.test.ts:[0-9]+:' logs/109-1b-test.log
12:15  7 users, load averages: 1.66 1.60 1.53
Tue Dec 15 17:15:09 UTC 2026
0ab3acc0dbe779e66e9de890fbd0dc8614650f43538a6362118f29244aacb952  -
0ab3acc0dbe779e66e9de890fbd0dc8614650f43538a6362118f29244aacb952  tui/packages/supervisor/src/attestation.ts
(fail) identity and auth enforce separate reaping deadlines [0.67ms]
      at <anonymous> (/Users/michaeldaley/builds/m6-c1/tui/packages/supervisor/test/m6-identity.test.ts:73:46)
      at <anonymous> (/Users/michaeldaley/builds/m6-c1/tui/packages/supervisor/test/m6-identity.test.ts:117:23)
Tue Dec 15 17:15:09 UTC 2026
Exit status 0
~~~

#### 1c admitted auth at 6000, caught at madv-probes.test.ts line 59. All three hanging auth tests in 116 timed out at 10000, including preflight.test.ts line 328. Only the line 59 assertion establishes this break.

~~~text
847ab1541a63867559476e22b4b14aaa723dfaae0ba2bbcdafd8eb752a66d0a4  logs/111-1c.log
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
Tue Dec 15 17:15:09 UTC 2026
Exit status 0
~~~

~~~text
575270e2d31e48a0e1366e2bb4a509af22f26e73f2e71efbb0f85c4410807101  logs/114-1c-test.log
bun test v1.4.2 (744846f84)

packages/supervisor/test/madv-probes.test.ts:
(pass) dispatch keeps Claude probes and input unchanged [1.23ms]
(pass) madv-surface identity continues beyond init to natural exit [11.77ms]
54 |   const madv = wire(init, response);
55 |   // Claude identity and both madv probes get 30 seconds. Claude auth keeps 5.
56 |   const claude = JSON.stringify({ loggedIn: true, authMethod: "claude.ai", apiProvider: "firstParty", subscriptionType: "max" });
57 |   expect((await runBoundedProbe(request(), complete(madv, { elapsed: 6_000 }))).ok).toBe(true);
58 |   expect((await runBoundedProbe(request("auth", "claude-code"), complete(claude, { elapsed: 4_999 }))).ok).toBe(true);
59 |   expect((await runBoundedProbe(request("auth", "claude-code"), complete(claude, { elapsed: 6_000 }))).ok).toBe(false);
                                                                                                                ^
error: expect(received).toBe(expected)

Expected: false
Received: true

      at <anonymous> (/Users/michaeldaley/builds/m6-c1/tui/packages/supervisor/test/madv-probes.test.ts:59:108)
(fail) registration chooses 30 seconds beside Claude's 5 seconds [0.41ms]
(pass) madv-surface identity failures map to identity_mismatch [1.08ms]
(pass) madv-surface auth failures map to auth_not_ready [0.43ms]
(pass) madv-surface keeps both raw stream limits and metadata-only diagnostics [0.53ms]
(pass) madv-surface pre-spawn cancellation and spawn failure fail closed [0.17ms]
(pass) madv-surface cancellation retains bounded cleanup and reaping [500.06ms]

 7 pass
 1 fail
 120 expect() calls
Ran 8 tests across 1 file. [524.00ms]
Tue Dec 15 17:15:13 UTC 2026
Exit status 1
~~~

~~~text
c5faea77bf2378687d85c69110a613924492eaac404024417c4a65925e7e8f11  logs/116-1c-preflight.log
bun test v1.4.2 (744846f84)

packages/supervisor/test/preflight.test.ts:
(pass) preflight fails with envelope_invalid [56.24ms]
(pass) preflight fails with cardinality [50.48ms]
(pass) preflight fails with repository_fingerprint [66.97ms]
(pass) preflight canonicalizes a symlink-named worktree and preserves the same-repository check [341.40ms]
(pass) preflight fails with repository_fingerprint when the envelope names another checkout or commit [788.66ms]
(pass) preflight fails with repository_fingerprint when the repository root and the worktree belong to different repositories [340.50ms]
(pass) preflight fails with executable_unresolved [109.92ms]
(pass) preflight fails with identity_mismatch [147.57ms]
(pass) preflight fails with identity_mismatch when the independence domain differs from the registration [453.82ms]
(pass) preflight fails with auth_not_ready [478.25ms]
(pass) preflight fails with pair_ineligible [124.86ms]
(pass) preflight threads its fixture registration resolver through pair eligibility [259.91ms]
(pass) public preflight rejects fixture dependencies before and after a test-seam call [295.94ms]
(pass) fixture preflight keeps pair policy and registration overrides local to each call [173.90ms]
(pass) preflight fails with storage_root_invalid [186.27ms]
(pass) preflight fails with host_capability_missing [174.97ms]
(pass) preflight fails with capability_record_stale [211.15ms]
(pass) preflight fails with home_mismatch [113.65ms]
(pass) temporary path recording sees files a child creates and removes before returning [263.77ms]
(pass) the returned plan's repository fingerprint is frozen [219.82ms]
(pass) preflight creates nothing [468.84ms]
(pass) probe environment equals launch environment [193.39ms]
(pass) a cached attestation is not reused across sessions [330.60ms]
(pass) a surface without an actual-session identity primitive is ineligible [171.83ms]
(pass) missing TERM fails preflight as auth_not_ready [81.21ms]
(pass) missing TMPDIR fails preflight as auth_not_ready [80.23ms]
(pass) a caught MissingRequiredVariableError maps to auth_not_ready [79.81ms]
killed 1 dangling process

# Unhandled error between tests
-------------------------------
323 | test("missing TERM fails preflight as auth_not_ready", async () => {const f=fixture();delete f.input.ambient.TERM;await failure(f,"auth_not_ready");});
324 | test("missing TMPDIR fails preflight as auth_not_ready", async () => {const f=fixture();delete f.input.ambient.TMPDIR;await failure(f,"auth_not_ready");});
325 | test("a caught MissingRequiredVariableError maps to auth_not_ready", async () => {const f=fixture();await failure(f,"auth_not_ready",{buildEnvironment:()=>{throw new MissingRequiredVariableError("TERM","claude-code-v1");}});});
326 |
327 | function hang(f: ReturnType<typeof fixture>) { writeFileSync(join(f.bin,"madbridge-claude-v5"), `#!${process.execPath}\nif(process.argv.includes('auth')){process.on('SIGTERM',()=>{});setInterval(()=>{},100);}else {process.on('SIGTERM',()=>process.exit(0));console.log(JSON.stringify({type:'system',subtype:'init',model:${JSON.stringify(f.model)},claude_code_version:'2.1.325'}));}\n`); }
328 | test("the auth probe enforces the 5,000 ms execution deadline", async () => { const f=fixture();hang(f);const start=performance.now();await failure(f,"auth_not_ready");const elapsed=performance.now()-start;expect(elapsed).toBeGreaterThanOrEqual(5000);expect(elapsed).toBeLessThan(6500); },10000);
                                                                                                                                                                                                                                                                                 ^
error: expect(received).toBeLessThan(expected)

Expected: < 6500
Received: 9965.647041

      at <anonymous> (/Users/michaeldaley/builds/m6-c1/tui/packages/supervisor/test/preflight.test.ts:328:268)
-------------------------------

(fail) the auth probe enforces the 5,000 ms execution deadline [10013.55ms]
  ^ this test timed out after 10000ms.
killed 1 dangling process

# Unhandled error between tests
-------------------------------
324 | test("missing TMPDIR fails preflight as auth_not_ready", async () => {const f=fixture();delete f.input.ambient.TMPDIR;await failure(f,"auth_not_ready");});
325 | test("a caught MissingRequiredVariableError maps to auth_not_ready", async () => {const f=fixture();await failure(f,"auth_not_ready",{buildEnvironment:()=>{throw new MissingRequiredVariableError("TERM","claude-code-v1");}});});
326 |
327 | function hang(f: ReturnType<typeof fixture>) { writeFileSync(join(f.bin,"madbridge-claude-v5"), `#!${process.execPath}\nif(process.argv.includes('auth')){process.on('SIGTERM',()=>{});setInterval(()=>{},100);}else {process.on('SIGTERM',()=>process.exit(0));console.log(JSON.stringify({type:'system',subtype:'init',model:${JSON.stringify(f.model)},claude_code_version:'2.1.325'}));}\n`); }
328 | test("the auth probe enforces the 5,000 ms execution deadline", async () => { const f=fixture();hang(f);const start=performance.now();await failure(f,"auth_not_ready");const elapsed=performance.now()-start;expect(elapsed).toBeGreaterThanOrEqual(5000);expect(elapsed).toBeLessThan(6500); },10000);
329 | test("the auth probe escalates SIGTERM to SIGKILL within the forced-cleanup budget", async () => {const f=fixture();hang(f);const signals:string[]=[];await failure(f,"auth_not_ready",{probe:req=>runBoundedProbe(req,{spawn:request=>{const p=Bun.spawn([request.executablePath,...request.arguments],{env:request.environment,stdin:new Blob([request.stdin]),stdout:"pipe",stderr:"pipe"});children.push(p as any);return {...p,stdout:p.stdout,stderr:p.stderr,exited:p.exited,kill:s=>{if(request.kind==="auth")signals.push(s);p.kill(s as any);}};}})});expect(signals).toEqual(["SIGTERM","SIGKILL"]);},10000);
                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                                      ^
error: expect(received).toEqual(expected)

- [
-   "SIGTERM",
-   "SIGKILL",
- ]
+ []

- Expected  - 4
+ Received  + 1

      at <anonymous> (/Users/michaeldaley/builds/m6-c1/tui/packages/supervisor/test/preflight.test.ts:329:561)
-------------------------------

(fail) the auth probe escalates SIGTERM to SIGKILL within the forced-cleanup budget [10013.38ms]
  ^ this test timed out after 10000ms.
(pass) the auth probe reaps the child successfully [210.14ms]
killed 1 dangling process
(fail) cleanup-budget exhaustion fails closed as auth_not_ready [10015.27ms]
  ^ this test timed out after 10000ms.
(pass) preflight accepts the governed settings and each allowed setting value [446.13ms]
(pass) preflight rejects every unlisted settings control and invalid value shape [1126.80ms]
(pass) preflight refuses skillOverrides strings other than off as auth_not_ready [142.81ms]

3 tests failed:
(fail) the auth probe enforces the 5,000 ms execution deadline [10013.55ms]
  ^ this test timed out after 10000ms.
(fail) the auth probe escalates SIGTERM to SIGKILL within the forced-cleanup budget [10013.38ms]
  ^ this test timed out after 10000ms.
(fail) cleanup-budget exhaustion fails closed as auth_not_ready [10015.27ms]
  ^ this test timed out after 10000ms.

 31 pass
 3 fail
 2 errors
 419 expect() calls
Ran 34 tests across 1 file. [38.24s]
Tue Dec 15 17:15:53 UTC 2026
Exit status 1
~~~

~~~text
ce56dc2d54b7cb1cedb28c77ffc0b163e372032d9f70cbcb7b477fe7b0e8a6c0  logs/117-1c-restore.log
git -C tui restore -- packages/supervisor/src/attestation.ts && git -C tui status --porcelain -- packages/supervisor/src/attestation.ts && git -C tui show HEAD:packages/supervisor/src/attestation.ts | shasum -a 256 && shasum -a 256 tui/packages/supervisor/src/attestation.ts && git -C tui diff --exit-code HEAD -- packages/supervisor/src/attestation.ts && grep -F "(fail) registration chooses 30 seconds beside Claude's 5 seconds" logs/114-1c-test.log && grep -E 'at .*madv-probes.test.ts:59:' logs/114-1c-test.log
12:15  7 users, load averages: 1.28 1.50 1.49
Tue Dec 15 17:15:53 UTC 2026
0ab3acc0dbe779e66e9de890fbd0dc8614650f43538a6362118f29244aacb952  -
0ab3acc0dbe779e66e9de890fbd0dc8614650f43538a6362118f29244aacb952  tui/packages/supervisor/src/attestation.ts
(fail) registration chooses 30 seconds beside Claude's 5 seconds [0.41ms]
      at <anonymous> (/Users/michaeldaley/builds/m6-c1/tui/packages/supervisor/test/madv-probes.test.ts:59:108)
Tue Dec 15 17:15:53 UTC 2026
Exit status 0
~~~

#### 1d accepted cleanup as pass, caught at 126.

~~~text
92d2e4136fd62a769a5ebb3c6f06ee650a791ddd444a0b4fcd9523f931f3160b  logs/118-1d.log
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
Tue Dec 15 17:15:53 UTC 2026
Exit status 0
~~~

~~~text
92d2cd54d2238fe696d3b0ad7525b0f92c988fb3792b7b72b4ab4be6d3644d47  logs/121-1d-test.log
bun test v1.4.2 (744846f84)

packages/supervisor/test/m6-identity.test.ts:
(pass) identity waits for later events and natural exit [254.56ms]
(pass) identity and auth enforce separate reaping deadlines [0.41ms]
121 |       expect(signals).toHaveLength(1);
122 |       await advance(1);
123 |       expect(signals).toEqual(cooperative ? [["SIGTERM", 30_000]] : [["SIGTERM", 30_000], ["SIGKILL", 30_500]]);
124 |       const result = await probe;
125 |       expect(result.diagnostic.exitCode).toBe(0);
126 |       expect(result.diagnostic.result).toBe("identity_mismatch");
                                             ^
error: expect(received).toBe(expected)

Expected: "identity_mismatch"
Received: "pass"

      at <anonymous> (/Users/michaeldaley/builds/m6-c1/tui/packages/supervisor/test/m6-identity.test.ts:126:40)
(fail) identity cleanup fails after TERM or KILL at the deadline [0.80ms]
(pass) identity rejects nonzero exit and self termination [377.45ms]

 3 pass
 1 fail
 23 expect() calls
Ran 4 tests across 1 file. [642.00ms]
Tue Dec 15 17:17:38 UTC 2026
Exit status 1
~~~

~~~text
09025c41165014fcd6ebcdf7ffbd87d7d3b8609a87ade097bc809b7daa0deb14  logs/122-1d-restore.log
git -C tui restore -- packages/supervisor/src/attestation.ts && git -C tui status --porcelain -- packages/supervisor/src/attestation.ts && git -C tui show HEAD:packages/supervisor/src/attestation.ts | shasum -a 256 && shasum -a 256 tui/packages/supervisor/src/attestation.ts && git -C tui diff --exit-code HEAD -- packages/supervisor/src/attestation.ts && grep -F "(fail) identity cleanup fails after TERM or KILL at the deadline" logs/121-1d-test.log && grep -E 'at .*m6-identity.test.ts:[0-9]+:' logs/121-1d-test.log
12:17  7 users, load averages: 1.41 1.52 1.50
Tue Dec 15 17:17:38 UTC 2026
0ab3acc0dbe779e66e9de890fbd0dc8614650f43538a6362118f29244aacb952  -
0ab3acc0dbe779e66e9de890fbd0dc8614650f43538a6362118f29244aacb952  tui/packages/supervisor/src/attestation.ts
(fail) identity cleanup fails after TERM or KILL at the deadline [0.80ms]
      at <anonymous> (/Users/michaeldaley/builds/m6-c1/tui/packages/supervisor/test/m6-identity.test.ts:126:40)
Tue Dec 15 17:17:38 UTC 2026
Exit status 0
~~~

#### 1e accepted exit 7, caught at 142.

~~~text
26c98b009f434eff40d7c8684413412a52506f60b691351a2566ac03a2984d11  logs/123-1e.log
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
Tue Dec 15 17:17:38 UTC 2026
Exit status 0
~~~

~~~text
e39df55198ff49ee316826deb83ebe30c587862746112379e7fbe47fd7757629  logs/126-1e-test.log
bun test v1.4.2 (744846f84)

packages/supervisor/test/m6-identity.test.ts:
(pass) identity waits for later events and natural exit [170.07ms]
(pass) identity and auth enforce separate reaping deadlines [0.28ms]
(pass) identity cleanup fails after TERM or KILL at the deadline [0.40ms]
137 |     const { result, signals } = await observe(ending);
138 |     expect(signals).toEqual([]);
139 |     expect(result.diagnostic.stdoutBytes).toBeGreaterThan(init.length);
140 |     if (ending.startsWith("process.exit")) expect(result.diagnostic.exitCode).toBe(7);
141 |     else expect(result.diagnostic.signal).toBe("SIGTERM");
142 |     expect(result.diagnostic.result).toBe("identity_mismatch");
                                           ^
error: expect(received).toBe(expected)

Expected: "identity_mismatch"
Received: "pass"

      at <anonymous> (/Users/michaeldaley/builds/m6-c1/tui/packages/supervisor/test/m6-identity.test.ts:142:38)
(fail) identity rejects nonzero exit and self termination [141.13ms]

 3 pass
 1 fail
 25 expect() calls
Ran 4 tests across 1 file. [319.00ms]
Tue Dec 15 17:17:41 UTC 2026
Exit status 1
~~~

~~~text
4df126332757b6e1d1dac4866a1e7e4b47f2d72e48096c5981db92c4aa97aa43  logs/127-1e-restore.log
git -C tui restore -- packages/supervisor/src/attestation.ts && git -C tui status --porcelain -- packages/supervisor/src/attestation.ts && git -C tui show HEAD:packages/supervisor/src/attestation.ts | shasum -a 256 && shasum -a 256 tui/packages/supervisor/src/attestation.ts && git -C tui diff --exit-code HEAD -- packages/supervisor/src/attestation.ts && grep -F "(fail) identity rejects nonzero exit and self termination" logs/126-1e-test.log && grep -E 'at .*m6-identity.test.ts:[0-9]+:' logs/126-1e-test.log
12:17  7 users, load averages: 1.38 1.51 1.49
Tue Dec 15 17:17:41 UTC 2026
0ab3acc0dbe779e66e9de890fbd0dc8614650f43538a6362118f29244aacb952  -
0ab3acc0dbe779e66e9de890fbd0dc8614650f43538a6362118f29244aacb952  tui/packages/supervisor/src/attestation.ts
(fail) identity rejects nonzero exit and self termination [141.13ms]
      at <anonymous> (/Users/michaeldaley/builds/m6-c1/tui/packages/supervisor/test/m6-identity.test.ts:142:38)
Tue Dec 15 17:17:41 UTC 2026
Exit status 0
~~~

#### 2.A returned the first error instead of the aggregate, caught at 38.

~~~text
4dc707a7f88cce58789b1c79bf278f227bef9aded4ce7bd15e8480d3f73cd048  logs/136-2.A.log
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
Tue Dec 15 17:22:10 UTC 2026
Exit status 0
~~~

~~~text
9c220bed4d3a9d03b57232aef718ae5e5c6ad27ceac734c1cd026243747e83c9  logs/139-2.A-m6-correction.log
bun test v1.4.2 (744846f84)

test/phase3b/m6-correction.test.ts:
33 |     ledger: { close() { order.push("ledger"); } },
34 |   };
35 |   const failure: unknown = await closeActive(state as unknown as Parameters<typeof closeActive>[0])
36 |     .catch(error => { order.push("rejected"); return error; });
37 |   expect(order).toEqual(["reviewer drain", "builder drain", "builder", "reviewer", "client", "ledger", "rejected"]);
38 |   expect(failure).toBeInstanceOf(AggregateError);
                       ^
error: expect(received).toBeInstanceOf(expected)

Expected constructor: [class AggregateError extends Error]
Received value:  9 | import { privateFixture } from "./h3-fixture";
10 | import { startPrivateProcess } from "./m6-termination-observation";
11 | import { observeStartInput } from "./m6-start-fixture";
12 |
13 | test("closeActive reports both drains in host order after release", async () => {
14 |   const first = new Error("builder drain"), second = new Error("reviewer drain");
                         ^
error: builder drain
      at <anonymous> (/Users/michaeldaley/builds/m6-c1/tui/test/phase3b/m6-correction.test.ts:14:21)


      at <anonymous> (/Users/michaeldaley/builds/m6-c1/tui/test/phase3b/m6-correction.test.ts:38:19)
(fail) closeActive reports both drains in host order after release [1.87ms]
(pass) bypass closes stdin before group kill [27.14ms]
(pass) containment consumes rejected iterator return [5044.19ms]
(pass) start reads only the approved environment member [21.88ms]
(pass) host facts reject missing and empty SHELL [0.19ms]
(pass) start refuses missing SHELL before composition [95.69ms]

 5 pass
 1 fail
 17 expect() calls
Ran 6 tests across 1 file. [5.29s]
Tue Dec 15 17:23:20 UTC 2026
Exit status 1
~~~

~~~text
c90055e4371d3dba55cd3ef2efd0c6b704a83a5f2848d3c6ac53784db761b59f  logs/140-2.A-restore.log
git -C tui restore -- apps/madbridge/src/tui/live/composition.ts && git -C tui status --porcelain -- apps/madbridge/src/tui/live/composition.ts && git -C tui show HEAD:apps/madbridge/src/tui/live/composition.ts | shasum -a 256 && shasum -a 256 tui/apps/madbridge/src/tui/live/composition.ts && git -C tui diff --exit-code HEAD -- apps/madbridge/src/tui/live/composition.ts && grep -F "(fail) closeActive reports both drains in host order after release" logs/139-2.A-m6-correction.log && grep -E 'at .*m6-correction.test.ts:[0-9]+:' logs/139-2.A-m6-correction.log
12:23  7 users, load averages: 1.46 1.38 1.42
Tue Dec 15 17:23:20 UTC 2026
b3db5116edbbc4ab1730fca70dd9bd14d74f40fd4ad290000c7da9b4dd759056  -
b3db5116edbbc4ab1730fca70dd9bd14d74f40fd4ad290000c7da9b4dd759056  tui/apps/madbridge/src/tui/live/composition.ts
(fail) closeActive reports both drains in host order after release [1.87ms]
      at <anonymous> (/Users/michaeldaley/builds/m6-c1/tui/test/phase3b/m6-correction.test.ts:14:21)
      at <anonymous> (/Users/michaeldaley/builds/m6-c1/tui/test/phase3b/m6-correction.test.ts:38:19)
Tue Dec 15 17:23:20 UTC 2026
Exit status 0
~~~

#### 3.A reversed the recorded close and kill, caught at 65.

~~~text
24f2dc1f1370d8e8833713c591988c760d1106e3f0b1d895a3f1f2fdcc9a9de3  logs/141-3.A.log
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
Tue Dec 15 17:23:20 UTC 2026
Exit status 0
~~~

~~~text
ed744b17af3f1cb37d9cdc1da869fdd81622db4445e9817c56fe55d1c1df26f8  logs/144-3.A-m6-correction.log
bun test v1.4.2 (744846f84)

test/phase3b/m6-correction.test.ts:
(pass) closeActive reports both drains in host order after release [1.75ms]
60 |         [{ executionId: "builder", hostPid: owner.pid, handle }], [],
61 |       ).catch((error: unknown) => error);
62 |       owner.closeInput();
63 |       await owner.exited;
64 |       expect(await result).toBeInstanceOf(AggregateError);
65 |       expect(order).toEqual(["send", "closeStdin", "killPgid"]);
                         ^
error: expect(received).toEqual(expected)

  [
    "send",
-   "closeStdin",
    "killPgid",
+   "closeStdin",
  ]

- Expected  - 1
+ Received  + 1

      at <anonymous> (/Users/michaeldaley/builds/m6-c1/tui/test/phase3b/m6-correction.test.ts:65:21)
(fail) bypass closes stdin before group kill [26.84ms]
(pass) containment consumes rejected iterator return [5043.68ms]
(pass) start reads only the approved environment member [22.93ms]
(pass) host facts reject missing and empty SHELL [0.18ms]
(pass) start refuses missing SHELL before composition [89.35ms]

 5 pass
 1 fail
 21 expect() calls
Ran 6 tests across 1 file. [5.28s]
Tue Dec 15 17:26:39 UTC 2026
Exit status 1
~~~

~~~text
a794d3263e1ddb802b937d81ecc04a9f3ddf367338c1a78460e061e3cd942283  logs/145-3.A-restore.log
git -C tui restore -- packages/supervisor/src/build.ts && git -C tui status --porcelain -- packages/supervisor/src/build.ts && git -C tui show HEAD:packages/supervisor/src/build.ts | shasum -a 256 && shasum -a 256 tui/packages/supervisor/src/build.ts && git -C tui diff --exit-code HEAD -- packages/supervisor/src/build.ts && grep -F "(fail) bypass closes stdin before group kill" logs/144-3.A-m6-correction.log && grep -E 'at .*m6-correction.test.ts:[0-9]+:' logs/144-3.A-m6-correction.log
12:26  7 users, load averages: 1.30 1.32 1.38
Tue Dec 15 17:26:39 UTC 2026
210ba11211e152c6de15ba6210e3a39a464e1e2166072fa6f697de18b989854f  -
210ba11211e152c6de15ba6210e3a39a464e1e2166072fa6f697de18b989854f  tui/packages/supervisor/src/build.ts
(fail) bypass closes stdin before group kill [26.84ms]
      at <anonymous> (/Users/michaeldaley/builds/m6-c1/tui/test/phase3b/m6-correction.test.ts:65:21)
Tue Dec 15 17:26:39 UTC 2026
Exit status 0
~~~

#### 5.A delivered an unhandled rejection, caught at 82.

~~~text
e36d9128b6fcc4f7e855356b575a7077e3b424d85888d47c80b375857186b84d  logs/146-5.A.log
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
Tue Dec 15 17:26:39 UTC 2026
Exit status 0
~~~

~~~text
2ba17106f54b34e3ba2a2caee9c1eaddc309d1fe1a949a49c67b0c94cbdfc5d9  logs/149-5.A-m6-correction.log
bun test v1.4.2 (744846f84)

test/phase3b/m6-correction.test.ts:
(pass) closeActive reports both drains in host order after release [1.90ms]
(pass) bypass closes stdin before group kill [26.76ms]
77 |     const result = JSON.parse(child.stdout.toString());
78 |     expect(result.message).toBe("live host containment incomplete");
79 |     expect(result.alive).toBe(true);
80 |     expect(result.reads).toBe(1);
81 |     expect(result.returns).toBe(1);
82 |     expect(result.unhandled).toBe(0);
                                  ^
error: expect(received).toBe(expected)

Expected: 0
Received: 1

      at <anonymous> (/Users/michaeldaley/builds/m6-c1/tui/test/phase3b/m6-correction.test.ts:82:30)
(fail) containment consumes rejected iterator return [5050.02ms]
(pass) start reads only the approved environment member [24.35ms]
(pass) host facts reject missing and empty SHELL [0.20ms]
(pass) start refuses missing SHELL before composition [91.41ms]

 5 pass
 1 fail
 20 expect() calls
Ran 6 tests across 1 file. [5.29s]
Tue Dec 15 17:30:24 UTC 2026
Exit status 1
~~~

~~~text
6ba4f1c65c15a8e00a1eb66da7b81216822355a4170e562b63f1df8f88905c52  logs/150-5.A-restore.log
git -C tui restore -- packages/supervisor/src/build.ts && git -C tui status --porcelain -- packages/supervisor/src/build.ts && git -C tui show HEAD:packages/supervisor/src/build.ts | shasum -a 256 && shasum -a 256 tui/packages/supervisor/src/build.ts && git -C tui diff --exit-code HEAD -- packages/supervisor/src/build.ts && grep -F "(fail) containment consumes rejected iterator return" logs/149-5.A-m6-correction.log && grep -E 'at .*m6-correction.test.ts:[0-9]+:' logs/149-5.A-m6-correction.log
12:30  7 users, load averages: 1.44 1.39 1.40
Tue Dec 15 17:30:24 UTC 2026
210ba11211e152c6de15ba6210e3a39a464e1e2166072fa6f697de18b989854f  -
210ba11211e152c6de15ba6210e3a39a464e1e2166072fa6f697de18b989854f  tui/packages/supervisor/src/build.ts
(fail) containment consumes rejected iterator return [5050.02ms]
      at <anonymous> (/Users/michaeldaley/builds/m6-c1/tui/test/phase3b/m6-correction.test.ts:82:30)
Tue Dec 15 17:30:24 UTC 2026
Exit status 0
~~~

#### 8.A added a named read, caught at 120 without executing the source.

~~~text
0df974f48b3a0f0d9171139993e33df42c6879a083698704d36200f16605ff5a  logs/151-8.A.log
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
Tue Dec 15 17:30:24 UTC 2026
Exit status 0
~~~

~~~text
e026cdf901ee5570672a9c6cdb8b2013eb66ddc0d6d455a275847d951c1687cb  logs/154-8.A-m6-correction.log
bun test v1.4.2 (744846f84)

test/phase3b/m6-correction.test.ts:
(pass) closeActive reports both drains in host order after release [1.60ms]
(pass) bypass closes stdin before group kill [27.10ms]
(pass) containment consumes rejected iterator return [5050.18ms]
115 |       } else throw new Error("computed or indirect environment use");
116 |     }
117 |     ts.forEachChild(node, visit);
118 |   }
119 |   visit(tree);
120 |   expect(uses).toEqual(["binding", "environment", "MADV_STORAGE_DIR", "host", "composition"]);
                     ^
error: expect(received).toEqual(expected)

  [
    "binding",
    "environment",
    "MADV_STORAGE_DIR",
+   "MADV_ALT_STORAGE",
    "host",
    "composition",
  ]

- Expected  - 0
+ Received  + 1

      at <anonymous> (/Users/michaeldaley/builds/m6-c1/tui/test/phase3b/m6-correction.test.ts:120:16)
(fail) start reads only the approved environment member [19.44ms]
(pass) host facts reject missing and empty SHELL [0.18ms]
(pass) start refuses missing SHELL before composition [92.17ms]

 5 pass
 1 fail
 21 expect() calls
Ran 6 tests across 1 file. [5.28s]
Tue Dec 15 17:39:53 UTC 2026
Exit status 1
~~~

~~~text
eb4cb2833c019e8f8d26c769e988877a2afa601546a3311b14544103c408cea2  logs/155-8.A-restore.log
git -C tui restore -- apps/madbridge/src/commands/start.ts && git -C tui status --porcelain -- apps/madbridge/src/commands/start.ts && git -C tui show HEAD:apps/madbridge/src/commands/start.ts | shasum -a 256 && shasum -a 256 tui/apps/madbridge/src/commands/start.ts && git -C tui diff --exit-code HEAD -- apps/madbridge/src/commands/start.ts && grep -F "(fail) start reads only the approved environment member" logs/154-8.A-m6-correction.log && grep -E 'at .*m6-correction.test.ts:[0-9]+:' logs/154-8.A-m6-correction.log
12:39  7 users, load averages: 1.13 1.39 1.39
Tue Dec 15 17:39:53 UTC 2026
35e68ebcc89c5e700c7b48670ed65c8eb06f71a8c28a756233626e92d6c7f0fa  -
35e68ebcc89c5e700c7b48670ed65c8eb06f71a8c28a756233626e92d6c7f0fa  tui/apps/madbridge/src/commands/start.ts
(fail) start reads only the approved environment member [19.44ms]
      at <anonymous> (/Users/michaeldaley/builds/m6-c1/tui/test/phase3b/m6-correction.test.ts:120:16)
Tue Dec 15 17:39:53 UTC 2026
Exit status 0
~~~

#### 9.A lost the shell error at 127 and startup stopped at capability lookup, caught at 134. No composition or preflight.

~~~text
2d765880a4328c946b25221da709081cd726ea9c1e3d0863ae48f7ca1fb3289e  logs/156-9.A.log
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
Tue Dec 15 17:39:53 UTC 2026
Exit status 0
~~~

~~~text
85b9f446b2924c7c540e29e54661d22cd22dc87b6d68eaf0bbf072646ae9fa29  logs/159-9.A-m6-correction.log
bun test v1.4.2 (744846f84)

test/phase3b/m6-correction.test.ts:
(pass) closeActive reports both drains in host order after release [1.70ms]
(pass) bypass closes stdin before group kill [26.83ms]
(pass) containment consumes rejected iterator return [5047.70ms]
(pass) start reads only the approved environment member [23.41ms]
122 |
123 | test("host facts reject missing and empty SHELL", () => {
124 |   for (const environment of [{ TERM: "synthetic" }, { TERM: "synthetic", SHELL: "" }]) {
125 |     let failure: unknown;
126 |     try { observeHostFacts(process.platform, environment); } catch (error) { failure = error; }
127 |     expect(failure).toBeInstanceOf(HostFactError);
                          ^
error: expect(received).toBeInstanceOf(expected)

Expected constructor: [class HostFactError extends Error]
Received value: undefined

      at <anonymous> (/Users/michaeldaley/builds/m6-c1/tui/test/phase3b/m6-correction.test.ts:127:21)
(fail) host facts reject missing and empty SHELL [57.26ms]
129 |   }
130 | });
131 |
132 | test("start refuses missing SHELL before composition", () => {
133 |   const outcome = observeStartInput({ kind: "missing-shell" });
134 |   expect(outcome).toEqual({
                        ^
error: expect(received).toEqual(expected)

  {
    "pathsChanged": false,
    "result": {
      "exitCode": 78,
      "stderr": "",
-     "stdout": "{"ok":false,"error":"start_host_facts_unavailable","component":"shell"}",
+     "stdout": "{"ok":false,"error":"start_capability_record_unavailable","component":"claude-code.capability-record"}",
    },
    "runtimeCreated": false,
    "socketCreated": false,
    "unexpectedSpawns": 0,
  }

- Expected  - 1
+ Received  + 1

      at <anonymous> (/Users/michaeldaley/builds/m6-c1/tui/test/phase3b/m6-correction.test.ts:134:19)
(fail) start refuses missing SHELL before composition [127.45ms]

 4 pass
 2 fail
 18 expect() calls
Ran 6 tests across 1 file. [5.38s]
Tue Dec 15 17:40:00 UTC 2026
Exit status 1
~~~

~~~text
cbb66ad6bef1dee5ca8e348e39d6caa991749814a9c4927fe86339e6f08becc1  logs/160-9.A-restore.log
git -C tui restore -- apps/madbridge/src/commands/host-facts.ts && git -C tui status --porcelain -- apps/madbridge/src/commands/host-facts.ts && git -C tui show HEAD:apps/madbridge/src/commands/host-facts.ts | shasum -a 256 && shasum -a 256 tui/apps/madbridge/src/commands/host-facts.ts && git -C tui diff --exit-code HEAD -- apps/madbridge/src/commands/host-facts.ts && grep -F "(fail) host facts reject missing and empty SHELL" logs/159-9.A-m6-correction.log && grep -F "(fail) start refuses missing SHELL before composition" logs/159-9.A-m6-correction.log && grep -E 'at .*m6-correction.test.ts:[0-9]+:' logs/159-9.A-m6-correction.log
12:40  7 users, load averages: 1.51 1.46 1.42
Tue Dec 15 17:40:00 UTC 2026
715e41fefde894ca505f4cc2508e436134b927d88cb2816e5b0624d9448a8706  -
715e41fefde894ca505f4cc2508e436134b927d88cb2816e5b0624d9448a8706  tui/apps/madbridge/src/commands/host-facts.ts
(fail) host facts reject missing and empty SHELL [57.26ms]
(fail) start refuses missing SHELL before composition [127.45ms]
      at <anonymous> (/Users/michaeldaley/builds/m6-c1/tui/test/phase3b/m6-correction.test.ts:127:21)
      at <anonymous> (/Users/michaeldaley/builds/m6-c1/tui/test/phase3b/m6-correction.test.ts:134:19)
Tue Dec 15 17:40:00 UTC 2026
Exit status 0
~~~

#### 6.A is the B16.4 equivalent mutation.

~~~text
e418310fabd8ca6b5197682c09907d300cf3525c2c9db01c22ee80b94659d1dc  logs/161-6.A.log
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
Tue Dec 15 17:40:00 UTC 2026
Exit status 0
~~~

~~~text
e2460599d3807e8d2d1801f4f9223906bfe5c741ffa7dd3d74bf27875d22c859  logs/164-6.A-m6-findings.log
bun test v1.4.2 (744846f84)

test/phase3b/m6-findings.test.ts:
(pass) late launched facts after escalation bypass kill the reported process group [26.66ms]
(pass) closeActive rethrows adapter disconnect failure after client and ledger release [7.95ms]
(pass) a throwing second escalation still attempts the group kill and rejects at the outer bound [5085.31ms]
(pass) the in-process founder client refuses legal PTY termination in active and paused [11.23ms]
(pass) the live founder client refuses legal PTY termination in active and paused [4.91ms]

 5 pass
 0 fail
 10 expect() calls
Ran 5 tests across 1 file. [5.15s]
Tue Dec 15 17:40:07 UTC 2026
Exit status 0
~~~

~~~text
0fe585c405aebb9d9f3b3788252fbf8e7279858d5d89cd731f763c27c792cae7  logs/166-6.A-m6-termination.log
bun test v1.4.2 (744846f84)

test/phase3b/m6-termination.test.ts:
(pass) the live terminator rejects a failed fact stream after its processes exit [269.90ms]
(pass) a failed fact stream leaves founder close at durable session_closing [284.43ms]

 2 pass
 0 fail
 6 expect() calls
Ran 2 tests across 1 file. [569.00ms]
Tue Dec 15 17:43:58 UTC 2026
Exit status 0
~~~

~~~text
a76897aa2c0d2f1c17b1c87e9ee8ef80482819d4361f11fb7e9896233cf31c4b  logs/168-6.A-malformed-host.log
bun test v1.4.2 (744846f84)

test/phase3b/malformed-host.test.ts:
(pass) malformed payloads and unknown tags interrupt each live monitor without client bytes [1273.84ms]

 1 pass
 0 fail
 34 expect() calls
Ran 1 test across 1 file. [1288.00ms]
Tue Dec 15 17:44:02 UTC 2026
Exit status 0
~~~

~~~text
75a2522e8ce1e4076decc9c854b83319e1a84701d2cba21ba72947f6fc21ed09  logs/170-6.A-m6-iterator-close.log
bun test v1.4.2 (744846f84)

test/phase3b/m6-iterator-close.test.ts:
(pass) the live terminator requests its pending drain close once at the bound without awaiting it [5019.23ms]

 1 pass
 0 fail
 7 expect() calls
Ran 1 test across 1 file. [5.03s]
Tue Dec 15 17:44:09 UTC 2026
Exit status 0
~~~

~~~text
f644ae85f985e59ab0c599d02fb4c528bd0bebc04bb79e2ed0f5644b31b30dd4  logs/171-6.A-restore.log
git -C tui restore -- packages/supervisor/src/build.ts && git -C tui status --porcelain -- packages/supervisor/src/build.ts && git -C tui show HEAD:packages/supervisor/src/build.ts | shasum -a 256 && shasum -a 256 tui/packages/supervisor/src/build.ts && git -C tui diff --exit-code HEAD -- packages/supervisor/src/build.ts
12:44  7 users, load averages: 1.53 1.48 1.43
Tue Dec 15 17:44:09 UTC 2026
210ba11211e152c6de15ba6210e3a39a464e1e2166072fa6f697de18b989854f  -
210ba11211e152c6de15ba6210e3a39a464e1e2166072fa6f697de18b989854f  tui/packages/supervisor/src/build.ts
Tue Dec 15 17:44:09 UTC 2026
Exit status 0
~~~

### C3 conclusion

Attempt 6.A is an equivalent mutation of the code at the head. Line 612
reads errors only inside the loop. After it ends, recording a second
escalation failure at 626 cannot affect 628–629. The group kill is
attempted and incomplete is thrown either way. Line 633 preserves that
error when all failures are incomplete. All nine cases passed separately
by file. No test or production change was committed for Finding 4.

~~~text
fd0f4df145491e45bfc458270fd50d54670316982d90611e47375e6b941d2d55  logs/172-full.log
	git -C tui show HEAD:packages/supervisor/src/build.ts | awk 'NR>=609&&NR<=635{print NR ": " $0}'
	git -C tui status --porcelain
	shasum -a 256 tui/bun.lock
12:44  7 users, load averages: 1.65 1.50 1.44
Tue Dec 15 17:44:18 UTC 2026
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
a4456b4e2133404912b477ccf0196e4cfa41aed132f117d5ef85d4a25ce99830  tui/bun.lock
Tue Dec 15 17:44:18 UTC 2026
Exit status 0
~~~

### Full run

173–179 show the pinned runtime, frozen install, unchanged lock and mode
restore, silent typecheck, repeated runtime check, wait and bare suite.
2264 + 10 = 2274 tests. 204 + 2 = 206 files. The multiset comparison
in 181 matched every original result with exactly one B14.5 rename.
No skip, todo or failure. The following passing inventory includes the
entire preflight, direct identity and Phase 3A and 3B fixture suites as
a conservative superset of Claude probe callers. Logs 057, 064–066
locate the dispatch and identity scripts. This inventory is derived
from 180 without timing fields.

~~~text
1fbcc65e5bae6eab71b6fa65525a5a0d5073df0952c12a4ea1422a9e924f99a7  logs/179-full.log
 2274 pass
 0 fail
 29464 expect() calls
Ran 2274 tests across 206 files. [411.13s]
Tue Dec 15 18:28:48 UTC 2026
Exit status 0
~~~

~~~text
370cbdeb74330f98cd551f52c4383d1e518a44dd67297777cc906213c851c5ef  logs/180-full.log
test/phase3a/evidence-pipeline.test.ts	(pass) an Antigravity capability record exists and states an explicit overall verdict
test/phase3a/evidence-pipeline.test.ts	(pass) a failing investigation still persists a record and a report
test/phase3a/evidence-pipeline.test.ts	(pass) no configured model string is accepted as identity evidence
test/phase3a/evidence-pipeline.test.ts	(pass) production verify-ledger validates a fixture-produced ledger
test/phase3a/evidence-pipeline.test.ts	(pass) production export-evidence consumes a fixture-produced session
test/phase3a/evidence-pipeline.test.ts	(pass) exported evidence contains no allowlisted secret value
test/phase3a/evidence-pipeline.test.ts	(pass) exported evidence redacts a allowlisted secret in nested property keys
test/phase3a/evidence-pipeline.test.ts	(pass) exported evidence redacts a known token pattern in nested property keys
test/phase3a/evidence-pipeline.test.ts	(pass) the manifest records which redaction rules ran
test/phase3a/evidence-pipeline.test.ts	(pass) verify-ledger no longer defaults to .madv-runtime
test/phase3a/evidence-pipeline.test.ts	(pass) token-prefixed allowlisted secrets leave no suffix in exported keys or values
test/phase3a/evidence-pipeline.test.ts	(pass) colliding redacted keys retain every value deterministically
test/phase3a/evidence-pipeline.test.ts	(pass) verify-ledger rejects an invalid storage root without exporting
test/phase3a/evidence-pipeline.test.ts	(pass) verify-ledger rejects an inconsistent HOME without exporting
test/phase3a/evidence-pipeline.test.ts	(pass) export-evidence rejects an invalid storage root without exporting
test/phase3a/evidence-pipeline.test.ts	(pass) export-evidence rejects an inconsistent HOME without exporting
test/phase3a/evidence-pipeline.test.ts	(pass) export-evidence publishes a fresh package that holds no file it did not write
test/phase3a/evidence-pipeline.test.ts	(pass) export-evidence refuses an explicit output directory that holds a file it did not write
test/phase3a/evidence-pipeline.test.ts	(pass) export-evidence refuses an explicit output directory whose README.txt is a directory
test/phase3a/evidence-pipeline.test.ts	(pass) export-evidence refuses an explicit output directory whose manifest.json is a symbolic link
test/phase3a/evidence-pipeline.test.ts	(pass) export-evidence replaces an explicit output directory that holds only an earlier package
test/phase3a/evidence-pipeline.test.ts	(pass) verify-ledger --session rejects a group-accessible ledger subdirectory
test/phase3a/evidence-pipeline.test.ts	(pass) verify-ledger --session rejects a symbolic link ledger subdirectory
test/phase3a/evidence-pipeline.test.ts	(pass) export-evidence --session rejects a group-accessible ledger subdirectory
test/phase3a/evidence-pipeline.test.ts	(pass) export-evidence --session rejects a symbolic link ledger subdirectory
test/phase3a/evidence-pipeline.test.ts	(pass) export-evidence --session rejects a group-accessible output subdirectory
test/phase3a/evidence-pipeline.test.ts	(pass) export-evidence --session rejects a symbolic link output subdirectory
test/phase3a/evidence-pipeline.test.ts	(pass) every investigated surface has both a capability record and a committed report
test/phase3a/evidence-pipeline.test.ts	(pass) no capability record is treated as a live authorization
test/phase3a/evidence-pipeline.test.ts	(pass) no alternative is marked preselected or default
test/phase3a/evidence-pipeline.test.ts	(pass) both host certification reports name the same candidate SHA
test/phase3a/evidence-pipeline.test.ts	(pass) both reports record architecture, operating-system version and build, Bun path, version and hash, TERM, and shell
test/phase3a/evidence-pipeline.test.ts	(pass) both reports record complete suite counts, not filtered counts
test/phase3a/evidence-pipeline.test.ts	(pass) both reports record observed timings for every deadline
test/phase3a/evidence-pipeline.test.ts	(pass) both reports record worktree cleanliness and exact changed files
test/phase3a/evidence-pipeline.test.ts	(pass) both reports carry a checksum
test/phase3a/harness-lifecycle.test.ts	(pass) a fixture session reaches active with a valid token and two ready executions
test/phase3a/harness-lifecycle.test.ts	(pass) exact bytes written through pty_input are echoed on the output stream
test/phase3a/harness-lifecycle.test.ts	(pass) pty_resize propagates the exact cols and rows to the child
test/phase3a/harness-lifecycle.test.ts	(pass) session_pause then session_resume returns to active without changing the token
test/phase3a/harness-lifecycle.test.ts	(pass) Founder session_close produces closing, invalidation, then closed
test/phase3a/harness-lifecycle.test.ts	(pass) a typed interruption ends the session and closes client streams
test/phase3a/harness-lifecycle.test.ts	(pass) the returned session holds only its client, storage, close and interrupt
test/phase3a/harness-lifecycle.test.ts	(pass) a refused pty_input or pty_resize never reaches the child
test/phase3a/harness-lifecycle.test.ts	(pass) the fixture child exits cleanly on SIGINT
test/phase3a/environment-equality.test.ts	(pass) the identity probe, auth probe, PTY host, and governed child receive byte-identical environments
test/phase3a/environment-equality.test.ts	(pass) no ambient variable outside the allowlist reaches any of the four
test/phase3a/environment-equality.test.ts	(pass) a secret-marked value never appears in any diagnostic, error, or evidence artifact produced by the session
test/phase3a/architecture-phase3a.test.ts	(pass) Phase 3A baseline floor > no required test file uses test.skip or describe.skip without a disposition marker
test/phase3a/architecture-phase3a.test.ts	(pass) Phase 3A baseline floor > no source file marks a test .only
test/phase3a/architecture-phase3a.test.ts	(pass) Phase 3A baseline floor > detects spaced skip and only calls for test, describe, and it
test/phase3a/architecture-phase3a.test.ts	(pass) Phase 3A baseline floor > detects multiline skip and only calls and maps them to their starting line
test/phase3a/architecture-phase3a.test.ts	(pass) Phase 3A baseline floor > ignores call-like text in comments and string literals
test/phase3a/architecture-phase3a.test.ts	(pass) Phase 3A baseline floor > an indented disposition comment immediately above a skip allows it
test/phase3a/architecture-phase3a.test.ts	(pass) Phase 3A baseline floor > marker text inside a string or later in a non-comment line does not authorize a skip
test/phase3a/architecture-phase3a.test.ts	(pass) Phase 3A baseline floor > a blank line between the valid marker and the skip fails
test/phase3a/architecture-phase3a.test.ts	(pass) Phase 3A baseline floor > .only with a valid disposition marker still fails
test/phase3a/architecture-phase3a.test.ts	(pass) Phase 3A baseline floor > repository root is derived from the module location, not the working directory
test/phase3a/architecture-phase3a.test.ts	(pass) Phase 3A baseline floor > scan still detects a planted violation when run from a non-root working directory
test/phase3a/architecture-phase3a.test.ts	(pass) Phase 3A baseline floor > scan fails closed when the required top-level test root is missing
test/phase3a/architecture-phase3a.test.ts	(pass) Phase 3A baseline floor > governed enumeration covers nested packages and apps test roots and tsx sources
test/phase3a/architecture-phase3a.test.ts	(pass) Phase 3A admission authority > adapter-registry.ts is the only production admission source
test/phase3a/architecture-phase3a.test.ts	(pass) Phase 3A admission authority > admission-source scanner detects a planted surface-admission list and scopes its exclusions exactly
test/phase3a/architecture-phase3a.test.ts	(pass) Phase 3A admission authority > path exclusions normalize Windows-style backslash separators identically to POSIX
test/phase3a/architecture-phase3a.test.ts	(pass) Phase 3A admission authority > admission-source scanner detects registered SurfaceIds written into mutable collections
test/phase3a/architecture-phase3a.test.ts	(pass) Phase 3A admission authority > admission-source scanner treats Map keys and .set() argument 0 as admission authorities
test/phase3a/architecture-phase3a.test.ts	(pass) Phase 3A admission authority > admission-source scanner unwraps transparent AST wrappers around Map structure
test/phase3a/architecture-phase3a.test.ts	(pass) Phase 3A pty-host isolation > the pty-host package imports no application authority module
test/phase3a/architecture-phase3a.test.ts	(pass) Phase 3A pty-host isolation > the isolation scan detects a planted forbidden import
test/phase3a/architecture-phase3a.test.ts	(pass) Phase 3A surface cardinality > no production module encodes surface cardinality outside MAX_ACTIVE_SURFACES_V1
test/phase3a/architecture-phase3a.test.ts	(pass) Phase 3A surface cardinality > the cardinality pattern detects every literal comparison against two
test/phase3a/architecture-phase3a.test.ts	(pass) Phase 3A lifecycle transition authority > only one production module defines a lifecycle transition table
test/phase3a/architecture-phase3a.test.ts	(pass) Phase 3A lifecycle transition authority > the authority scan counts a planted second reducer and a planted resumeSession
test/phase3a/architecture-phase3a.test.ts	(pass) Task 33 — socket, MCP, and PtyManager quarantine from production reach > the broker package index exports no socket, MCP, or PtyManager symbol
test/phase3a/architecture-phase3a.test.ts	(pass) Task 33 — socket, MCP, and PtyManager quarantine from production reach > no production or harness file imports socket.ts
test/phase3a/architecture-phase3a.test.ts	(pass) Task 33 — socket, MCP, and PtyManager quarantine from production reach > no production file constructs a unix:// URL
test/phase3a/architecture-phase3a.test.ts	(pass) Task 33 — socket, MCP, and PtyManager quarantine from production reach > quarantined modules admit only their sanctioned importers: mcp-server one edge, pty-manager none, both mcp-config none
test/phase3a/architecture-phase3a.test.ts	(pass) Task 33 — socket, MCP, and PtyManager quarantine from production reach > the quarantine guard detects a planted pty-manager import
test/phase3a/architecture-phase3a.test.ts	(pass) Task 33 — socket, MCP, and PtyManager quarantine from production reach > the quarantine guard detects a planted import of the claude-code mcp-config
test/phase3a/architecture-phase3a.test.ts	(pass) Task 33 — socket, MCP, and PtyManager quarantine from production reach > the quarantine guard detects a planted import of the antigravity mcp-config
test/phase3a/architecture-phase3a.test.ts	(pass) Task 33 — socket, MCP, and PtyManager quarantine from production reach > the export-identifier scan follows a bare wildcard re-export to its target's exports
test/phase3a/architecture-phase3a.test.ts	(pass) Task 33 — socket, MCP, and PtyManager quarantine from production reach > the export-identifier scan does not follow a namespace wildcard re-export
test/phase3a/architecture-phase3a.test.ts	(pass) Task 33 — socket, MCP, and PtyManager quarantine from production reach > the quarantine guard detects a second mcp-server importer beside the sanctioned edge
test/phase3a/architecture-phase3a.test.ts	(pass) Task 34: no broker.sock path is reachable > launching every production entry point in bounded isolated processes creates no broker.sock
test/phase3a/architecture-phase3a.test.ts	(pass) Task 34: no broker.sock path is reachable > no production workspace manifest or bun.lock workspace block declares node-pty or node-addon-api, and tui-chaos is the only exempt workspace
test/phase3a/architecture-phase3a.test.ts	(pass) Task 34: no broker.sock path is reachable > root package.json exposes no quarantined script key
test/phase3a/architecture-phase3a.test.ts	(pass) Task 34: no broker.sock path is reachable > the negative control detects a seeded broker.sock and exits 1
test/phase3a/architecture-phase3a.test.ts	(pass) Task 34: no broker.sock path is reachable > the negative control respects its depth bound
test/phase3a/architecture-phase3a.test.ts	(pass) Task 34: no broker.sock path is reachable > the negative control never reads MADV_RUNTIME_DIR
test/phase3a/architecture-phase3a.test.ts	(pass) Task 34 correction C2: the Step 1 runner, entry-path checks and negative-control sweep > the bounded child runner keeps the Step 1 production limits: 5,000 ms deadline, 500 ms grace, 65,536-byte cap
test/phase3a/architecture-phase3a.test.ts	(pass) Task 34 correction C2: the Step 1 runner, entry-path checks and negative-control sweep > V1: the runner caps stdout and stderr by bytes, each separately, including output written after readiness and the test's SIGTERM
test/phase3a/architecture-phase3a.test.ts	(pass) Task 34 correction C2: the Step 1 runner, entry-path checks and negative-control sweep > V1: the runner decodes the collected bytes once, so a two-byte character split across two chunks is returned intact
test/phase3a/architecture-phase3a.test.ts	(pass) Task 34 correction C2: the Step 1 runner, entry-path checks and negative-control sweep > V2: the TUI-path acceptance rejects exit code 0 without readiness, a token that arrives only after the child exited 0, and a SIGTERM-ignoring child whose readiness token arrives only after the 5,000 ms deadline
test/phase3a/architecture-phase3a.test.ts	(pass) Task 34 correction C2: the Step 1 runner, entry-path checks and negative-control sweep > V3: the runner resolves only after stdout and stderr close, so output a descendant writes after the child exits is still captured
test/phase3a/architecture-phase3a.test.ts	(pass) Task 34 correction C2: the Step 1 runner, entry-path checks and negative-control sweep > V3: a TUI-path child that creates broker.sock before readiness and removes it on SIGTERM fails at the readiness checkpoint, and its runtime directory is removed afterward
test/phase3a/architecture-phase3a.test.ts	(pass) Task 34 correction C2: the Step 1 runner, entry-path checks and negative-control sweep > V3: when a child leaves broker.sock and fails its outcome, the socket-absence assertion runs before the outcome assertion and the runtime directory is removed only after it
test/phase3a/architecture-phase3a.test.ts	(pass) Task 34 correction C2: the Step 1 runner, entry-path checks and negative-control sweep > V4: the sweep records a non-ENOENT lstat failure in its errors list, still reports every broker.sock match, and ignores a vanished path
test/phase3a/architecture-phase3a.test.ts	(pass) Phase 3A merge gate > merge gate item 12: production start reaches composition and refuses missing input
test/phase3a/architecture-phase3a.test.ts	(pass) Phase 3A merge gate > merge gate item 13: production start reaches only production runtime modules
test/phase3a/architecture-phase3a.test.ts	(pass) Phase 3A merge gate > merge gate item 14: external-control placeholders return their stable typed errors and inspect no runtime state
test/phase3a/architecture-phase3a.test.ts	(pass) Phase 3A merge gate > merge gate item 15: no production or harness path creates broker.sock
test/phase3a/architecture-phase3a.test.ts	(pass) Phase 3A merge gate > merge gate item 16: no residual child, descendant, PTY host, descriptor, open session record, or valid token remains after tests
test/phase3a/architecture-phase3a.test.ts	(pass) Phase 3A merge gate > merge gate item 1: the suite has not regressed below the Phase 2 floor
test/phase3a/harness-separation.test.ts	(pass) no file under apps/ or packages/*/src statically imports, command-dispatches to, or argument-gates runtime-harness
test/phase3a/harness-separation.test.ts	(pass) no production file uses a dynamic import or environment-gated route to the test tree
test/phase3a/harness-separation.test.ts	(pass) no production file constructs a filesystem path into the test tree
test/phase3a/harness-separation.test.ts	(pass) the harness rejects a real registered surface
test/phase3a/harness-separation.test.ts	(pass) the harness exposes no gate-removal function
test/phase3a/harness-separation.test.ts	(pass) fixture surface ids are absent from the production registry
test/phase3a/harness-separation.test.ts	(pass) running the fixture harness in an isolated process creates no broker.sock
test/phase3a/descendant-record-wait.test.ts	(pass) the descendant-record wait returns the pid when the record first appears empty and is written 50 ms later
test/phase3a/harness-rollback.test.ts	(pass) injected failure at every build step leaves no residual process (storage)
test/phase3a/harness-rollback.test.ts	(pass) injected failure at every build step leaves no residual process (ledger_open)
test/phase3a/harness-rollback.test.ts	(pass) injected failure at every build step leaves no residual process (session_open)
test/phase3a/harness-rollback.test.ts	(pass) injected failure at every build step leaves no residual process (broker)
test/phase3a/harness-rollback.test.ts	(pass) injected failure at every build step leaves no residual process (client)
test/phase3a/harness-rollback.test.ts	(pass) injected failure at every build step leaves no residual process (lifelines)
test/phase3a/harness-rollback.test.ts	(pass) injected failure at every build step leaves no residual process (hosts)
test/phase3a/harness-rollback.test.ts	(pass) injected failure at every build step leaves no residual process (children)
test/phase3a/harness-rollback.test.ts	(pass) injected failure at every build step leaves no residual process (reattest)
test/phase3a/harness-rollback.test.ts	(pass) injected failure at every build step leaves no residual process (adapters)
test/phase3a/harness-rollback.test.ts	(pass) injected failure at every build step leaves no residual process (issue_token)
test/phase3a/harness-rollback.test.ts	(pass) injected failure at every build step leaves no residual process (activate)
test/phase3b/h3-close-active.test.ts	(pass) A returning close bounds the fact drain and releases every resource
test/phase3b/h3-close-active.test.ts	(pass) A rejected close bounds the fact drain and releases every resource
test/phase3b/h3-close-active.test.ts	(pass) An interrupted closing session bounds the fact drain and releases every resource
test/phase3b/h3-close-active.test.ts	(pass) A settled fact stream immediately cancels the close deadline in a child runtime
test/phase3b/h3-close-active.test.ts	(pass) An in-flight interruption appends session_closed before closeActive releases the ledger
test/phase3b/h3-close-active.test.ts	(pass) A stalled interruption rejects within the close bound and releases every resource
test/phase3b/h3-close-active.test.ts	(pass) An interruption that reaches closed immediately cancels the deadline in a child runtime
test/phase3b/dispatch.test.ts	(pass) both host commands reach the child and wait for the matching ack
test/phase3b/dispatch.test.ts	(pass) a missed acknowledgement contains the stopped host and interrupts the session
test/phase3b/dispatch.test.ts	(pass) execution clients and the original build have no host bridge
test/phase3b/dispatch.test.ts	(pass) the madv byte sender begins a checked request and refuses a closed monitor
test/phase3b/m6-termination.test.ts	(pass) the live terminator rejects a failed fact stream after its processes exit
test/phase3b/m6-termination.test.ts	(pass) a failed fact stream leaves founder close at durable session_closing
test/phase3b/m4-findings.test.tsx	(pass) A connected client isolates every focus from the legacy byte callback
test/phase3b/m4-findings.test.tsx	(pass) Only the candidate live TUI modules are reachable from the command entry point
test/phase3b/m4-findings.test.tsx	(pass) Both monitors parse the output fact before forwarding its bytes
test/phase3b/m4-findings.test.tsx	(pass) A lone carriage return separates retained lines across frames
test/phase3b/m4-findings.test.tsx	(pass) Disconnected edits and resizes ignore a retained token and show liveness
test/phase3b/m4-findings.test.tsx	(pass) Concurrent commands for one host serialize at its acknowledgement
test/phase3b/m4-findings.test.tsx	(pass) Ended non-owned projections show no current owner, writer or token
test/phase3b/m4-approval.test.ts	(pass) A legal missing approval writes no ledger row and earlier refusals keep their code
test/phase3b/subscribe.test.ts	(pass) subscription gives the first, changed and closed projections exactly once
test/phase3b/subscribe.test.ts	(pass) mapping and read failures end delivery from the last projection
test/phase3b/subscribe.test.ts	(pass) a first failure gives no projection
test/phase3b/subscribe.test.ts	(pass) unsubscribe cancels pacing and suppresses in-flight delivery
test/phase3b/m4-guard.test.tsx	(pass) Approvals outside governance are inert and a bound approval uses only the callback
test/phase3b/m4-guard.test.tsx	(pass) An incident disarms the pending decision and takes precedence
test/phase3b/m4-guard.test.tsx	(pass) Empty approvals leave both keys inert with the test and founder clients
test/phase3b/m4-guard.test.tsx	(pass) Catalog and seat actions stay local with the test and founder clients
test/phase3b/m3-separation.test.ts	(pass) production imports no private broker test seam
test/phase3b/m4-export.test.ts	(pass) Evidence from the composed runtime redacts the synthetic canary in every file
test/phase3b/m4-fixture.test.ts	(pass) Both streamed fixture actors belong to the snapshot executions
test/phase3b/m4-controls.test.tsx	(pass) Governance selects, replaces, cancels and confirms one control
test/phase3b/m4-controls.test.tsx	(pass) Leaving governance cancels selection and other panes send no control
test/phase3b/m4-controls.test.tsx	(pass) Without a client governance preserves the legacy bytes
test/phase3b/m4-controls.test.tsx	(pass) Confirmation reads the current session and sends one real founder command
test/phase3b/m4-controls.test.tsx	(pass) Failed and disconnected confirmation reads send nothing and show their status
test/phase3b/m4-controls.test.tsx	(pass) An outstanding confirmation ignores further controls
test/phase3b/h3-pty-terminate.test.ts	(pass) Three broker clients refuse legal PTY termination without a frame or a state change
test/phase3b/h3-pty-terminate.test.ts	(pass) PTY termination keeps earlier legality refusals including a closed session
test/phase3b/composition.test.ts	(pass) both stand-ins pass probes and attestation before present
test/phase3b/composition.test.ts	(pass) a failed health barrier exits nonzero naming the component
test/phase3b/composition.test.ts	(pass) a second attester invocation refuses the fourth call before the child receives it
test/phase3b/composition.test.ts	(pass) composition refuses disallowed user, managed, project and local settings before launch
test/phase3b/composition.test.ts	(pass) startup cancellation closes the subscription and ends the stand-in group
test/phase3b/composition.test.ts	(pass) monitor failures after activation durably interrupt with the registered reason
test/phase3b/composition.test.ts	(pass) composition cancels startup on SIGINT and restores both signal listener counts
test/phase3b/composition.test.ts	(pass) composition cancels startup on SIGTERM and restores both signal listener counts
test/phase3b/m4-barrier.test.ts	(pass) A failed build barrier names its component and presents no TUI
test/phase3b/madv-pane.test.tsx	(pass) Alt+4 focuses the madv-surface execution
test/phase3b/recorded-frames.test.tsx	(pass) the healthy offline client's recorded stream renders activation through Founder close
test/phase3b/m4-results.test.tsx	(pass) Confirmed controls change broker phase and appear in the Event Log
test/phase3b/m4-results.test.tsx	(pass) Pending, refused and rejected controls show their outcomes without retry
test/phase3b/m6-correction.test.ts	(pass) closeActive reports both drains in host order after release
test/phase3b/m6-correction.test.ts	(pass) bypass closes stdin before group kill
test/phase3b/m6-correction.test.ts	(pass) containment consumes rejected iterator return
test/phase3b/m6-correction.test.ts	(pass) start reads only the approved environment member
test/phase3b/m6-correction.test.ts	(pass) host facts reject missing and empty SHELL
test/phase3b/m6-correction.test.ts	(pass) start refuses missing SHELL before composition
test/phase3b/usable-input.test.tsx	(pass) each submitted stream-json line produces a checked stand-in response in its pane
test/phase3b/usable-input.test.tsx	(pass) a nonwriter submission is unauthorized in its pane and never reaches the child
test/phase3b/settings-sources.test.ts	(pass) managed settings selects the platform folder and refuses an unsupported platform
test/phase3b/settings-sources.test.ts	(pass) managed settings refuses unvalidated files and the governed remote copy
test/phase3b/settings-sources.test.ts	(pass) settings sources include the supplied user, managed, project and local directories
test/phase3b/m6-iterator-close.test.ts	(pass) the live terminator requests its pending drain close once at the bound without awaiting it
test/phase3b/m6-start-inputs.test.ts	(pass) start refuses missing --envelope before preflight
test/phase3b/m6-start-inputs.test.ts	(pass) start refuses malformed --envelope before preflight
test/phase3b/m6-start-inputs.test.ts	(pass) start refuses missing --repository-root before preflight
test/phase3b/m6-start-inputs.test.ts	(pass) start refuses malformed --repository-root before preflight
test/phase3b/m6-start-inputs.test.ts	(pass) start refuses a file as --repository-root before preflight
test/phase3b/m6-start-inputs.test.ts	(pass) start refuses missing --worktree before preflight
test/phase3b/m6-start-inputs.test.ts	(pass) start refuses malformed --worktree before preflight
test/phase3b/m6-start-inputs.test.ts	(pass) start refuses a file as --worktree before preflight
test/phase3b/m6-start-inputs.test.ts	(pass) start refuses missing --working-directory before preflight
test/phase3b/m6-start-inputs.test.ts	(pass) start refuses malformed --working-directory before preflight
test/phase3b/m6-start-inputs.test.ts	(pass) start refuses a file as --working-directory before preflight
test/phase3b/m6-start-inputs.test.ts	(pass) start refuses missing --config-folder before preflight
test/phase3b/m6-start-inputs.test.ts	(pass) start refuses malformed --config-folder before preflight
test/phase3b/m6-start-inputs.test.ts	(pass) start refuses a file as --config-folder before preflight
test/phase3b/m6-start-inputs.test.ts	(pass) start refuses missing --managed-folder before preflight
test/phase3b/m6-start-inputs.test.ts	(pass) start refuses malformed --managed-folder before preflight
test/phase3b/m6-start-inputs.test.ts	(pass) start refuses a file as --managed-folder before preflight
test/phase3b/m6-start-inputs.test.ts	(pass) start refuses missing --approved-path before preflight
test/phase3b/m6-start-inputs.test.ts	(pass) start refuses malformed --approved-path before preflight
test/phase3b/m6-start-inputs.test.ts	(pass) start refuses a file as --approved-path before preflight
test/phase3b/m6-start-inputs.test.ts	(pass) start refuses a missing envelope file before preflight
test/phase3b/m6-start-inputs.test.ts	(pass) start refuses a malformed envelope before preflight
test/phase3b/m6-start-inputs.test.ts	(pass) start refuses a missing TERM before composition
test/phase3b/m6-start-inputs.test.ts	(pass) start refuses an unresolved surface executable before composition
test/phase3b/m6-start-inputs.test.ts	(pass) start refuses an empty capability store before composition
test/phase3b/m6-start-inputs.test.ts	(pass) start refuses a capability record for a different binary before composition
test/phase3b/retention.test.tsx	(pass) interleaved output reaches each pane and dock in host order
test/phase3b/retention.test.tsx	(pass) the line cap drops oldest content and counts received and retained frames and bytes
test/phase3b/retention.test.tsx	(pass) the byte cap retains the newest bytes including a partial frame
test/phase3b/m4-writer.test.tsx	(pass) Paused writer input is refused in the focused pane
test/phase3b/absence.test.tsx	(pass) governance distinguishes unknown transfers and permissions from empty collections
test/phase3b/absence.test.tsx	(pass) a null connection is unknown in bars, panes and docks
test/phase3b/absence.test.tsx	(pass) absent execution and ownership facts stay absent and queue depth stays hidden
test/phase3b/absence.test.tsx	(pass) a null token stays absent in writer, incident and session_open frames
test/phase3b/pty-input-echo.test.ts	(pass) the PTY host does not echo a line written before the child reads it
test/phase3b/m4-admission.test.ts	(pass) A changed madv-surface hash fails capability admission
test/phase3b/m4-admission.test.ts	(pass) A changed madv-surface version fails capability admission
test/phase3b/m4-admission.test.ts	(pass) A pair with shared provider fails envelope eligibility
test/phase3b/m4-admission.test.ts	(pass) A pair with shared domain fails envelope eligibility
test/phase3b/m4-admission.test.ts	(pass) A pair with one surface twice fails envelope eligibility
test/phase3b/m4-admission.test.ts	(pass) Antigravity second is ineligible after the Claude probes
test/phase3b/ended-stream.test.tsx	(pass) failed and closed streams replace current authority in every reader
test/phase3b/ended-stream.test.tsx	(pass) transfer-requested and sender-released show a null token as absence
test/phase3b/pacing-settlement.test.ts	(pass) unsubscribe settles the pending pacing wait before its deadline
test/phase3b/m6-host-facts.test.ts	(pass) Running-platform host facts use the Bun binary and the correct OS sources
test/phase3b/m6-host-facts.test.ts	(pass) Unsupported host platform returns no facts and reads nothing
test/phase3b/m6-host-facts.test.ts	(pass) The os-release parser preserves the last exact assignments and rejects missing fields
test/phase3b/detectors.test.ts	(pass) registration detectors identify auth expiry and attestation failures by surface
test/phase3b/projection.test.ts	(pass) the pinned table maps every broker member and declared phase and ownership kind
test/phase3b/projection.test.ts	(pass) the mapper rejects unknown shapes without disclosing supplied values
test/phase3b/m4-identity.test.ts	(pass) madv-surface interrupts before tools for missing model
test/phase3b/m4-identity.test.ts	(pass) madv-surface interrupts before tools for Anthropic model
test/phase3b/m4-identity.test.ts	(pass) madv-surface interrupts before tools for unknown family
test/phase3b/m4-identity.test.ts	(pass) madv-surface interrupts before tools for different model
test/phase3b/m4-identity.test.ts	(pass) madv-surface interrupts before tools for different domain
test/phase3b/m4-identity.test.ts	(pass) Claude interrupts on a mismatched response after matching initialization
test/phase3b/m4-deadline.test.ts	(pass) Silence from claude-code fails attestation before activation
test/phase3b/m4-deadline.test.ts	(pass) Silence from madv-surface fails attestation before activation
test/phase3b/producer.test.ts	(pass) the live producer delivers contiguous monitor facts for each execution and excludes attestation
test/phase3b/producer.test.ts	(pass) a refused output sequence interrupts the live session
test/phase3b/h3-founder-close.test.ts	(pass) Founder close records session_closed after both hosts and their children and groups are gone
test/phase3b/line-input.test.tsx	(pass) only Enter submits one encoded focused line and other focus sends nothing
test/phase3b/line-input.test.tsx	(pass) only the active focused writer resizes at a changed pane size
test/phase3b/line-input.test.tsx	(pass) each refusal is shown once without retry and no token sends nothing
test/phase3b/m6-close-active.test.ts	(pass) closeActive releases every resource after the last host stream settles despite a rejected peer
test/phase3b/child-end.test.ts	(pass) claude-code before activation reports child_exited
test/phase3b/child-end.test.ts	(pass) claude-code before activation reports host_exited
test/phase3b/child-end.test.ts	(pass) claude-code drained alone leaves the monitor active
test/phase3b/child-end.test.ts	(pass) madv-surface before activation reports child_exited
test/phase3b/child-end.test.ts	(pass) madv-surface before activation reports host_exited
test/phase3b/child-end.test.ts	(pass) madv-surface drained alone leaves the monitor active
test/phase3b/child-end.test.ts	(pass) claude-code clean exit records child_failure
test/phase3b/child-end.test.ts	(pass) claude-code host end records pty_host_failure
test/phase3b/child-end.test.ts	(pass) claude-code nonzero exit records child_failure
test/phase3b/child-end.test.ts	(pass) claude-code signalled exit records child_failure
test/phase3b/child-end.test.ts	(pass) claude-code malformed partial line records identity_mismatch
test/phase3b/child-end.test.ts	(pass) madv-surface clean exit records child_failure
test/phase3b/child-end.test.ts	(pass) madv-surface host end records pty_host_failure
test/phase3b/child-end.test.ts	(pass) madv-surface nonzero exit records adapter_failure
test/phase3b/child-end.test.ts	(pass) madv-surface malformed partial line records identity_mismatch
test/phase3b/child-end.test.ts	(pass) madv-surface pending request records identity_mismatch
test/phase3b/child-end.test.ts	(pass) madv-surface open tool records identity_mismatch
test/phase3b/child-end.test.ts	(pass) Founder close on the active composition records no interruption
test/phase3b/m6-findings.test.ts	(pass) late launched facts after escalation bypass kill the reported process group
test/phase3b/m6-findings.test.ts	(pass) closeActive rethrows adapter disconnect failure after client and ledger release
test/phase3b/m6-findings.test.ts	(pass) a throwing second escalation still attempts the group kill and rejects at the outer bound
test/phase3b/m6-findings.test.ts	(pass) the in-process founder client refuses legal PTY termination in active and paused
test/phase3b/m6-findings.test.ts	(pass) the live founder client refuses legal PTY termination in active and paused
test/phase3b/separation.test.ts	(pass) application code imports neither internal supervisor seam
test/phase3b/separation.test.ts	(pass) the original public build still fails closed without an attester
test/phase3b/h3-composition-failures.test.ts	(pass) Activate and present report their own failures after a rejected close releases resources
test/phase3b/malformed-host.test.ts	(pass) malformed payloads and unknown tags interrupt each live monitor without client bytes
apps/madbridge/test/h3-governance.test.tsx	(pass) A disconnected governance pane displays its control word
apps/madbridge/test/h3-governance.test.tsx	(pass) An unknown connection displays its governance control word
apps/madbridge/test/h3-governance.test.tsx	(pass) A confirmed close sends the fixed operator reason
apps/madbridge/test/tui-truth-safety.test.tsx	(pass) buildStatusLine preserves all six governance facts at 60+ columns > at 120 columns, all six facts present (full format)
apps/madbridge/test/tui-truth-safety.test.tsx	(pass) buildStatusLine preserves all six governance facts at 60+ columns > at 80 columns, all six facts present (compact format)
apps/madbridge/test/tui-truth-safety.test.tsx	(pass) buildStatusLine preserves all six governance facts at 60+ columns > at 60 columns, all six facts present (narrow pipe format)
apps/madbridge/test/tui-truth-safety.test.tsx	(pass) buildStatusLine preserves all six governance facts at 60+ columns > NOT CONNECTED renders as NOCONN in compact format
apps/madbridge/test/tui-truth-safety.test.tsx	(pass) buildStatusLine preserves all six governance facts at 60+ columns > NOT CONNECTED renders full at 120 columns
apps/madbridge/test/tui-truth-safety.test.tsx	(pass) buildStatusLine preserves all six governance facts at 60+ columns > line length always equals width exactly (one physical row)
apps/madbridge/test/tui-truth-safety.test.tsx	(pass) Finding 2: computeLedgerSeq uses max seq value, not array length > entries with sequence numbers 39, 40, 41 render ledger #41
apps/madbridge/test/tui-truth-safety.test.tsx	(pass) Finding 2: computeLedgerSeq uses max seq value, not array length > a bounded list containing only sequence 41 renders ledger #41
apps/madbridge/test/tui-truth-safety.test.tsx	(pass) Finding 2: computeLedgerSeq uses max seq value, not array length > an empty projection renders the approved honest default (ledger #0)
apps/madbridge/test/tui-truth-safety.test.tsx	(pass) Finding 2: computeLedgerSeq uses max seq value, not array length > compact L:#N also uses the real sequence at 80 columns
apps/madbridge/test/tui-truth-safety.test.tsx	(pass) Finding 2: computeLedgerSeq uses max seq value, not array length > compact L:#N uses the real sequence at 60 columns
apps/madbridge/test/tui-truth-safety.test.tsx	(pass) Finding 2: computeLedgerSeq uses max seq value, not array length > one-row guarantee remains green at 120, 80, 60 with real sequence
apps/madbridge/test/tui-truth-safety.test.tsx	(pass) Finding 2: computeLedgerSeq uses max seq value, not array length > computeLedgerSeq does not assume sequences start at 1
apps/madbridge/test/tui-truth-safety.test.tsx	(pass) StatusBar render: one row, all six facts at 120/80/60 > 120 columns: one row, all six facts
apps/madbridge/test/tui-truth-safety.test.tsx	(pass) StatusBar render: one row, all six facts at 120/80/60 > 80 columns: one row, all six facts (compact)
apps/madbridge/test/tui-truth-safety.test.tsx	(pass) StatusBar render: one row, all six facts at 120/80/60 > 60 columns: one row, all six facts (narrow)
apps/madbridge/test/tui-truth-safety.test.tsx	(pass) StatusBar render: one row, all six facts at 120/80/60 > 60 columns disconnected: one row, NOCONN + all facts
apps/madbridge/test/tui-truth-safety.test.tsx	(pass) FixtureBanner is a separate one-row truth band > renders exact text: FIXTURE DATA — NOT A LIVE SESSION
apps/madbridge/test/tui-truth-safety.test.tsx	(pass) FixtureBanner is a separate one-row truth band > one row at 60 columns
apps/madbridge/test/tui-truth-safety.test.tsx	(pass) FixtureBanner is a separate one-row truth band > buildFixtureBanner always exactly width chars
apps/madbridge/test/tui-truth-safety.test.tsx	(pass) FixtureBanner is a separate one-row truth band > FIXTURE_BANNER_TEXT is the exact approved string
apps/madbridge/test/tui-truth-safety.test.tsx	(pass) Finding 3: resolvePtySequence uses input sequence, not canonical name > bare digit: sequence forwarded, not name
apps/madbridge/test/tui-truth-safety.test.tsx	(pass) Finding 3: resolvePtySequence uses input sequence, not canonical name > lowercase character: sequence forwarded
apps/madbridge/test/tui-truth-safety.test.tsx	(pass) Finding 3: resolvePtySequence uses input sequence, not canonical name > uppercase/shifted character: sequence forwarded
apps/madbridge/test/tui-truth-safety.test.tsx	(pass) Finding 3: resolvePtySequence uses input sequence, not canonical name > space: sequence forwarded, not name 'space'
apps/madbridge/test/tui-truth-safety.test.tsx	(pass) Finding 3: resolvePtySequence uses input sequence, not canonical name > Return: sequence (\r) forwarded, not name 'return'
apps/madbridge/test/tui-truth-safety.test.tsx	(pass) Finding 3: resolvePtySequence uses input sequence, not canonical name > Backspace: sequence (\b or \x7f) forwarded, not name 'backspace'
apps/madbridge/test/tui-truth-safety.test.tsx	(pass) Finding 3: resolvePtySequence uses input sequence, not canonical name > arrow-key escape sequence: \x1b[A forwarded, not name 'up'
apps/madbridge/test/tui-truth-safety.test.tsx	(pass) Finding 3: resolvePtySequence uses input sequence, not canonical name > unbound Alt combination: sequence forwarded
apps/madbridge/test/tui-truth-safety.test.tsx	(pass) Finding 3: resolvePtySequence uses input sequence, not canonical name > empty sequence with no printable fallback returns null (safe drop)
apps/madbridge/test/tui-truth-safety.test.tsx	(pass) Finding 3: routeKeyEvent forwards sequence to PTY, consumes global actions > bare digit reaches PTY with correct byte
apps/madbridge/test/tui-truth-safety.test.tsx	(pass) Finding 3: routeKeyEvent forwards sequence to PTY, consumes global actions > space reaches PTY with correct byte (\x20), not 'space'
apps/madbridge/test/tui-truth-safety.test.tsx	(pass) Finding 3: routeKeyEvent forwards sequence to PTY, consumes global actions > Return reaches PTY with \r, not 'return'
apps/madbridge/test/tui-truth-safety.test.tsx	(pass) Finding 3: routeKeyEvent forwards sequence to PTY, consumes global actions > Backspace reaches PTY with \b, not 'backspace'
apps/madbridge/test/tui-truth-safety.test.tsx	(pass) Finding 3: routeKeyEvent forwards sequence to PTY, consumes global actions > arrow up reaches PTY with escape sequence, not 'up'
apps/madbridge/test/tui-truth-safety.test.tsx	(pass) Finding 3: routeKeyEvent forwards sequence to PTY, consumes global actions > configured Alt shortcut is consumed, not forwarded to PTY
apps/madbridge/test/tui-truth-safety.test.tsx	(pass) Finding 3: routeKeyEvent forwards sequence to PTY, consumes global actions > unbound Alt combination forwards its sequence to PTY
apps/madbridge/test/tui-truth-safety.test.tsx	(pass) Finding 3: routeKeyEvent forwards sequence to PTY, consumes global actions > lowercase letter reaches PTY unchanged
apps/madbridge/test/tui-truth-safety.test.tsx	(pass) Finding 3: routeKeyEvent forwards sequence to PTY, consumes global actions > uppercase/shifted character reaches PTY unchanged
apps/madbridge/test/tui-truth-safety.test.tsx	(pass) Defect 1: approval keys are inert without governance focus + visible dialog > Alt+Y from Claude focus emits nothing (no dialog)
apps/madbridge/test/tui-truth-safety.test.tsx	(pass) Defect 1: approval keys are inert without governance focus + visible dialog > Alt+Y from Antigravity focus emits nothing (no dialog)
apps/madbridge/test/tui-truth-safety.test.tsx	(pass) Defect 1: approval keys are inert without governance focus + visible dialog > Alt+Y from Governance without a visible dialog emits nothing
apps/madbridge/test/tui-truth-safety.test.tsx	(pass) Defect 1: approval keys are inert without governance focus + visible dialog > Alt+Y from Events emits nothing (even if dialog is somehow visible)
apps/madbridge/test/tui-truth-safety.test.tsx	(pass) Defect 1: approval keys are inert without governance focus + visible dialog > Alt+N from Events emits nothing
apps/madbridge/test/tui-truth-safety.test.tsx	(pass) Defect 1: approval keys are inert without governance focus + visible dialog > visible dialog + Claude focus emits nothing
apps/madbridge/test/tui-truth-safety.test.tsx	(pass) Defect 1: approval keys are inert without governance focus + visible dialog > visible dialog + Antigravity focus emits nothing
apps/madbridge/test/tui-truth-safety.test.tsx	(pass) Defect 1: approval keys are inert without governance focus + visible dialog > visible dialog + Events focus emits nothing
apps/madbridge/test/tui-truth-safety.test.tsx	(pass) Defect 1: approval keys are inert without governance focus + visible dialog > same stored ID with colorState.kind === 'expired' emits nothing and closes
apps/madbridge/test/tui-truth-safety.test.tsx	(pass) Defect 1: opening the decision dialog binds approval A's ID > openDecisionDialog stores the approval ID
apps/madbridge/test/tui-truth-safety.test.tsx	(pass) Defect 1: opening the decision dialog binds approval A's ID > accept resolves only the displayed approval (A), not a later pending approval (B)
apps/madbridge/test/tui-truth-safety.test.tsx	(pass) Defect 1: opening the decision dialog binds approval A's ID > reject resolves only the displayed approval (A), not a later pending approval (B)
apps/madbridge/test/tui-truth-safety.test.tsx	(pass) Defect 1: opening the decision dialog binds approval A's ID > queue reordering cannot change the displayed approval
apps/madbridge/test/tui-truth-safety.test.tsx	(pass) Defect 1: opening the decision dialog binds approval A's ID > a removed displayed approval fails closed
apps/madbridge/test/tui-truth-safety.test.tsx	(pass) Defect 1: opening the decision dialog binds approval A's ID > closeDecisionDialog clears the stored ID
apps/madbridge/test/tui-truth-safety.test.tsx	(pass) Defect 2: validateApprovalResolution is the single guard for all paths > validateApprovalResolution returns null for Claude focus (even with visible dialog)
apps/madbridge/test/tui-truth-safety.test.tsx	(pass) Defect 2: validateApprovalResolution is the single guard for all paths > validateApprovalResolution returns null for Antigravity focus
apps/madbridge/test/tui-truth-safety.test.tsx	(pass) Defect 2: validateApprovalResolution is the single guard for all paths > validateApprovalResolution returns null for Events focus
apps/madbridge/test/tui-truth-safety.test.tsx	(pass) Defect 2: validateApprovalResolution is the single guard for all paths > validateApprovalResolution returns the approval for governance focus + visible dialog + pending
apps/madbridge/test/tui-truth-safety.test.tsx	(pass) Defect 2: validateApprovalResolution is the single guard for all paths > validateApprovalResolution returns null for expired colorState
apps/madbridge/test/tui-truth-safety.test.tsx	(pass) Defect 2: validateApprovalResolution is the single guard for all paths > validateApprovalResolution returns null for already-resolved ID
apps/madbridge/test/tui-truth-safety.test.tsx	(pass) Defect 3: one resolution followed by unchanged snapshot cannot reopen or resolve same ID > after one accept, the same approval ID cannot be resolved again
apps/madbridge/test/tui-truth-safety.test.tsx	(pass) Defect 3: one resolution followed by unchanged snapshot cannot reopen or resolve same ID > openDecisionDialog refuses to reopen an already-resolved approval
apps/madbridge/test/tui-truth-safety.test.tsx	(pass) Defect 3: one resolution followed by unchanged snapshot cannot reopen or resolve same ID > openDecisionDialog refuses to open an expired approval
apps/madbridge/test/tui-truth-safety.test.tsx	(pass) Defect 3: one resolution followed by unchanged snapshot cannot reopen or resolve same ID > pruneResolvedIds removes IDs no longer in the snapshot
apps/madbridge/test/tui-truth-safety.test.tsx	(pass) Defect 3: one resolution followed by unchanged snapshot cannot reopen or resolve same ID > pruneResolvedIds with null snapshot clears all
apps/madbridge/test/tui-truth-safety.test.tsx	(pass) KeyEvent-to-action translation > Alt+digit translates to seat / focus action
apps/madbridge/test/tui-truth-safety.test.tsx	(pass) KeyEvent-to-action translation > Alt+y translates to accept-approval
apps/madbridge/test/tui-truth-safety.test.tsx	(pass) KeyEvent-to-action translation > bare digit translates to pass-through (null action)
apps/madbridge/test/tui-truth-safety.test.tsx	(pass) KeyEvent-to-action translation > unbound key translates to pass-through (null action)
apps/madbridge/test/tui-truth-safety.test.tsx	(pass) No color-only meaning in status bar > status bar uses explicit words, not just colors
apps/madbridge/test/tui-truth-safety.test.tsx	(pass) ApprovalDialog renders actual configured key instructions > default bindings display Alt+Y and Alt+N
apps/madbridge/test/tui-truth-safety.test.tsx	(pass) ApprovalDialog renders actual configured key instructions > custom override displays the configured keys
apps/madbridge/test/tui-truth-safety.test.tsx	(pass) ApprovalDialog renders actual configured key instructions > Ctrl+Y and Ctrl+N are absent under default bindings
apps/madbridge/test/tui-truth-safety.test.tsx	(pass) Six-fact guarantee with long execution IDs at 60 and 80 columns > at 80 columns: all six facts + fencing token on one row
apps/madbridge/test/tui-truth-safety.test.tsx	(pass) Six-fact guarantee with long execution IDs at 60 and 80 columns > at 60 columns: all six facts + fencing token on one row
apps/madbridge/test/tui-truth-safety.test.tsx	(pass) Six-fact guarantee with long execution IDs at 60 and 80 columns > abbreviateWriter preserves fencing token
apps/madbridge/test/tui-truth-safety.test.tsx	(pass) Six-fact guarantee with long execution IDs at 60 and 80 columns > abbreviateWriter does not modify short values
apps/madbridge/test/tui-truth-safety.test.tsx	(pass) Six-fact guarantee with long execution IDs at 60 and 80 columns > abbreviateWriter truncates ID deterministically
apps/madbridge/test/tui-truth-safety.test.tsx	(pass) Six-fact guarantee with long execution IDs at 60 and 80 columns > render at 60 columns with long ID: one row, all six facts
apps/madbridge/test/tui-truth-safety.test.tsx	(pass) Matrix: all six facts at 60 and 80 for every valid session+focus combination > w=60 sess=starting focus=CLAUDE
apps/madbridge/test/tui-truth-safety.test.tsx	(pass) Matrix: all six facts at 60 and 80 for every valid session+focus combination > w=60 sess=starting focus=ANTIGRAVITY
apps/madbridge/test/tui-truth-safety.test.tsx	(pass) Matrix: all six facts at 60 and 80 for every valid session+focus combination > w=60 sess=starting focus=GOVERNANCE
apps/madbridge/test/tui-truth-safety.test.tsx	(pass) Matrix: all six facts at 60 and 80 for every valid session+focus combination > w=60 sess=starting focus=EVENTS
apps/madbridge/test/tui-truth-safety.test.tsx	(pass) Matrix: all six facts at 60 and 80 for every valid session+focus combination > w=60 sess=active focus=CLAUDE
apps/madbridge/test/tui-truth-safety.test.tsx	(pass) Matrix: all six facts at 60 and 80 for every valid session+focus combination > w=60 sess=active focus=ANTIGRAVITY
apps/madbridge/test/tui-truth-safety.test.tsx	(pass) Matrix: all six facts at 60 and 80 for every valid session+focus combination > w=60 sess=active focus=GOVERNANCE
apps/madbridge/test/tui-truth-safety.test.tsx	(pass) Matrix: all six facts at 60 and 80 for every valid session+focus combination > w=60 sess=active focus=EVENTS
apps/madbridge/test/tui-truth-safety.test.tsx	(pass) Matrix: all six facts at 60 and 80 for every valid session+focus combination > w=60 sess=paused focus=CLAUDE
apps/madbridge/test/tui-truth-safety.test.tsx	(pass) Matrix: all six facts at 60 and 80 for every valid session+focus combination > w=60 sess=paused focus=ANTIGRAVITY
apps/madbridge/test/tui-truth-safety.test.tsx	(pass) Matrix: all six facts at 60 and 80 for every valid session+focus combination > w=60 sess=paused focus=GOVERNANCE
apps/madbridge/test/tui-truth-safety.test.tsx	(pass) Matrix: all six facts at 60 and 80 for every valid session+focus combination > w=60 sess=paused focus=EVENTS
apps/madbridge/test/tui-truth-safety.test.tsx	(pass) Matrix: all six facts at 60 and 80 for every valid session+focus combination > w=60 sess=interrupted focus=CLAUDE
apps/madbridge/test/tui-truth-safety.test.tsx	(pass) Matrix: all six facts at 60 and 80 for every valid session+focus combination > w=60 sess=interrupted focus=ANTIGRAVITY
apps/madbridge/test/tui-truth-safety.test.tsx	(pass) Matrix: all six facts at 60 and 80 for every valid session+focus combination > w=60 sess=interrupted focus=GOVERNANCE
apps/madbridge/test/tui-truth-safety.test.tsx	(pass) Matrix: all six facts at 60 and 80 for every valid session+focus combination > w=60 sess=interrupted focus=EVENTS
apps/madbridge/test/tui-truth-safety.test.tsx	(pass) Matrix: all six facts at 60 and 80 for every valid session+focus combination > w=60 sess=reconciling focus=CLAUDE
apps/madbridge/test/tui-truth-safety.test.tsx	(pass) Matrix: all six facts at 60 and 80 for every valid session+focus combination > w=60 sess=reconciling focus=ANTIGRAVITY
apps/madbridge/test/tui-truth-safety.test.tsx	(pass) Matrix: all six facts at 60 and 80 for every valid session+focus combination > w=60 sess=reconciling focus=GOVERNANCE
apps/madbridge/test/tui-truth-safety.test.tsx	(pass) Matrix: all six facts at 60 and 80 for every valid session+focus combination > w=60 sess=reconciling focus=EVENTS
apps/madbridge/test/tui-truth-safety.test.tsx	(pass) Matrix: all six facts at 60 and 80 for every valid session+focus combination > w=60 sess=closing focus=CLAUDE
apps/madbridge/test/tui-truth-safety.test.tsx	(pass) Matrix: all six facts at 60 and 80 for every valid session+focus combination > w=60 sess=closing focus=ANTIGRAVITY
apps/madbridge/test/tui-truth-safety.test.tsx	(pass) Matrix: all six facts at 60 and 80 for every valid session+focus combination > w=60 sess=closing focus=GOVERNANCE
apps/madbridge/test/tui-truth-safety.test.tsx	(pass) Matrix: all six facts at 60 and 80 for every valid session+focus combination > w=60 sess=closing focus=EVENTS
apps/madbridge/test/tui-truth-safety.test.tsx	(pass) Matrix: all six facts at 60 and 80 for every valid session+focus combination > w=60 sess=closed focus=CLAUDE
apps/madbridge/test/tui-truth-safety.test.tsx	(pass) Matrix: all six facts at 60 and 80 for every valid session+focus combination > w=60 sess=closed focus=ANTIGRAVITY
apps/madbridge/test/tui-truth-safety.test.tsx	(pass) Matrix: all six facts at 60 and 80 for every valid session+focus combination > w=60 sess=closed focus=GOVERNANCE
apps/madbridge/test/tui-truth-safety.test.tsx	(pass) Matrix: all six facts at 60 and 80 for every valid session+focus combination > w=60 sess=closed focus=EVENTS
apps/madbridge/test/tui-truth-safety.test.tsx	(pass) Matrix: all six facts at 60 and 80 for every valid session+focus combination > w=80 sess=starting focus=CLAUDE
apps/madbridge/test/tui-truth-safety.test.tsx	(pass) Matrix: all six facts at 60 and 80 for every valid session+focus combination > w=80 sess=starting focus=ANTIGRAVITY
apps/madbridge/test/tui-truth-safety.test.tsx	(pass) Matrix: all six facts at 60 and 80 for every valid session+focus combination > w=80 sess=starting focus=GOVERNANCE
apps/madbridge/test/tui-truth-safety.test.tsx	(pass) Matrix: all six facts at 60 and 80 for every valid session+focus combination > w=80 sess=starting focus=EVENTS
apps/madbridge/test/tui-truth-safety.test.tsx	(pass) Matrix: all six facts at 60 and 80 for every valid session+focus combination > w=80 sess=active focus=CLAUDE
apps/madbridge/test/tui-truth-safety.test.tsx	(pass) Matrix: all six facts at 60 and 80 for every valid session+focus combination > w=80 sess=active focus=ANTIGRAVITY
apps/madbridge/test/tui-truth-safety.test.tsx	(pass) Matrix: all six facts at 60 and 80 for every valid session+focus combination > w=80 sess=active focus=GOVERNANCE
apps/madbridge/test/tui-truth-safety.test.tsx	(pass) Matrix: all six facts at 60 and 80 for every valid session+focus combination > w=80 sess=active focus=EVENTS
apps/madbridge/test/tui-truth-safety.test.tsx	(pass) Matrix: all six facts at 60 and 80 for every valid session+focus combination > w=80 sess=paused focus=CLAUDE
apps/madbridge/test/tui-truth-safety.test.tsx	(pass) Matrix: all six facts at 60 and 80 for every valid session+focus combination > w=80 sess=paused focus=ANTIGRAVITY
apps/madbridge/test/tui-truth-safety.test.tsx	(pass) Matrix: all six facts at 60 and 80 for every valid session+focus combination > w=80 sess=paused focus=GOVERNANCE
apps/madbridge/test/tui-truth-safety.test.tsx	(pass) Matrix: all six facts at 60 and 80 for every valid session+focus combination > w=80 sess=paused focus=EVENTS
apps/madbridge/test/tui-truth-safety.test.tsx	(pass) Matrix: all six facts at 60 and 80 for every valid session+focus combination > w=80 sess=interrupted focus=CLAUDE
apps/madbridge/test/tui-truth-safety.test.tsx	(pass) Matrix: all six facts at 60 and 80 for every valid session+focus combination > w=80 sess=interrupted focus=ANTIGRAVITY
apps/madbridge/test/tui-truth-safety.test.tsx	(pass) Matrix: all six facts at 60 and 80 for every valid session+focus combination > w=80 sess=interrupted focus=GOVERNANCE
apps/madbridge/test/tui-truth-safety.test.tsx	(pass) Matrix: all six facts at 60 and 80 for every valid session+focus combination > w=80 sess=interrupted focus=EVENTS
apps/madbridge/test/tui-truth-safety.test.tsx	(pass) Matrix: all six facts at 60 and 80 for every valid session+focus combination > w=80 sess=reconciling focus=CLAUDE
apps/madbridge/test/tui-truth-safety.test.tsx	(pass) Matrix: all six facts at 60 and 80 for every valid session+focus combination > w=80 sess=reconciling focus=ANTIGRAVITY
apps/madbridge/test/tui-truth-safety.test.tsx	(pass) Matrix: all six facts at 60 and 80 for every valid session+focus combination > w=80 sess=reconciling focus=GOVERNANCE
apps/madbridge/test/tui-truth-safety.test.tsx	(pass) Matrix: all six facts at 60 and 80 for every valid session+focus combination > w=80 sess=reconciling focus=EVENTS
apps/madbridge/test/tui-truth-safety.test.tsx	(pass) Matrix: all six facts at 60 and 80 for every valid session+focus combination > w=80 sess=closing focus=CLAUDE
apps/madbridge/test/tui-truth-safety.test.tsx	(pass) Matrix: all six facts at 60 and 80 for every valid session+focus combination > w=80 sess=closing focus=ANTIGRAVITY
apps/madbridge/test/tui-truth-safety.test.tsx	(pass) Matrix: all six facts at 60 and 80 for every valid session+focus combination > w=80 sess=closing focus=GOVERNANCE
apps/madbridge/test/tui-truth-safety.test.tsx	(pass) Matrix: all six facts at 60 and 80 for every valid session+focus combination > w=80 sess=closing focus=EVENTS
apps/madbridge/test/tui-truth-safety.test.tsx	(pass) Matrix: all six facts at 60 and 80 for every valid session+focus combination > w=80 sess=closed focus=CLAUDE
apps/madbridge/test/tui-truth-safety.test.tsx	(pass) Matrix: all six facts at 60 and 80 for every valid session+focus combination > w=80 sess=closed focus=ANTIGRAVITY
apps/madbridge/test/tui-truth-safety.test.tsx	(pass) Matrix: all six facts at 60 and 80 for every valid session+focus combination > w=80 sess=closed focus=GOVERNANCE
apps/madbridge/test/tui-truth-safety.test.tsx	(pass) Matrix: all six facts at 60 and 80 for every valid session+focus combination > w=80 sess=closed focus=EVENTS
apps/madbridge/test/tui-truth-safety.test.tsx	(pass) App lifecycle: approval dialog auto-open and resolution > Governance focus auto-opens the pending decision dialog
apps/madbridge/test/tui-truth-safety.test.tsx	(pass) App lifecycle: approval dialog auto-open and resolution > visible dialog + Claude focus cannot resolve
apps/madbridge/test/tui-truth-safety.test.tsx	(pass) App lifecycle: approval dialog auto-open and resolution > visible dialog + Antigravity focus cannot resolve
apps/madbridge/test/tui-truth-safety.test.tsx	(pass) App lifecycle: approval dialog auto-open and resolution > visible dialog + Events focus cannot resolve
apps/madbridge/test/tui-truth-safety.test.tsx	(pass) App lifecycle: approval dialog auto-open and resolution > Governance + visible pending dialog resolves exactly once
apps/madbridge/test/tui-truth-safety.test.tsx	(pass) App lifecycle: approval dialog auto-open and resolution > reject passes through the shared guard and resolves exactly once
apps/madbridge/test/tui-truth-safety.test.tsx	(pass) App lifecycle: approval dialog auto-open and resolution > unchanged snapshot cannot reopen or re-resolve the same approval
apps/madbridge/test/tui-truth-safety.test.tsx	(pass) App lifecycle: approval dialog auto-open and resolution > approval changing to expired closes the dialog and emits nothing
apps/madbridge/test/tui-truth-safety.test.tsx	(pass) Fencing-token truthfulness: token <= 0 never renders as issued > 120 columns, token 0: no #0 in the status line
apps/madbridge/test/tui-truth-safety.test.tsx	(pass) Fencing-token truthfulness: token <= 0 never renders as issued > 80 columns, token 0: no #0 in the status line
apps/madbridge/test/tui-truth-safety.test.tsx	(pass) Fencing-token truthfulness: token <= 0 never renders as issued > 60 columns, token 0: no #0 in the status line
apps/madbridge/test/tui-truth-safety.test.tsx	(pass) Fencing-token truthfulness: token <= 0 never renders as issued > token 7 at 120 columns: existing #7 evidence retained
apps/madbridge/test/tui-truth-safety.test.tsx	(pass) Fencing-token truthfulness: token <= 0 never renders as issued > token 7 at 80 columns: existing #7 evidence retained
apps/madbridge/test/tui-truth-safety.test.tsx	(pass) Fencing-token truthfulness: token <= 0 never renders as issued > token 7 at 60 columns: existing #7 evidence retained
apps/madbridge/test/tui-truth-safety.test.tsx	(pass) Fencing-token truthfulness: token <= 0 never renders as issued > one-row guarantee: line length equals width at 120, 80, 60 with token 0
apps/madbridge/test/tui-truth-safety.test.tsx	(pass) Fencing-token truthfulness: token <= 0 never renders as issued > StatusBar render with fencingToken 0: no #0, writer identity preserved
apps/madbridge/test/tui-truth-safety.test.tsx	(pass) Fencing-token truthfulness: token <= 0 never renders as issued > StatusBar render at 80 columns with fencingToken 0 uses T:none
apps/madbridge/test/tui-truth-safety.test.tsx	(pass) Fencing-token truthfulness: token <= 0 never renders as issued > StatusBar render at 60 columns with fencingToken 0 uses T:none
apps/madbridge/test/tui-truth-safety.test.tsx	(pass) Fencing-token truthfulness: token <= 0 never renders as issued > interrupted snapshot with writer identity and token 0: no #0
apps/madbridge/test/tui-truth-safety.test.tsx	(pass) Compact no-token marker keeps the writer a single field > S1. abbreviateWriter emits the space-separated marker, never a pipe or 'tokennone'
apps/madbridge/test/tui-truth-safety.test.tsx	(pass) Compact no-token marker keeps the writer a single field > S2. 80 columns: writer field reads W:<id> T:none
apps/madbridge/test/tui-truth-safety.test.tsx	(pass) Compact no-token marker keeps the writer a single field > S3. 60 columns: writer field reads W:<id> T:none
apps/madbridge/test/tui-truth-safety.test.tsx	(pass) Compact no-token marker keeps the writer a single field > S4. 60 columns: the no-token marker does not create a seventh pipe field
apps/madbridge/test/tui-truth-safety.test.tsx	(pass) Compact no-token marker keeps the writer a single field > S5. 80 columns: the no-token marker does not create a seventh field
apps/madbridge/test/tui-truth-safety.test.tsx	(pass) Compact no-token marker keeps the writer a single field > S6. positive token 7 is unaffected at 120, 80, and 60 columns
apps/madbridge/test/tui-truth-safety.test.tsx	(pass) Compact no-token marker keeps the writer a single field > S7. StatusBar render at 80 and 60 columns shows the space-separated marker
apps/madbridge/test/tui-truth-safety.test.tsx	(pass) Compact no-token marker keeps the writer a single field > S8. writer field carries no #0 even when the ledger renders its approved #0 default
apps/madbridge/test/tui-truth-safety.test.tsx	(pass) Finding 2: zero-token 120-col line splits into exactly six facts > F2a. 120-col zero-token owned line has exactly six ' | ' fields
apps/madbridge/test/tui-truth-safety.test.tsx	(pass) Finding 2: zero-token 120-col line splits into exactly six facts > F2b. all six facts in expected order
apps/madbridge/test/tui-truth-safety.test.tsx	(pass) Finding 2: zero-token 120-col line splits into exactly six facts > F2c. positive token 7 at 120/80/60 remains unchanged
apps/madbridge/test/tui-truth-safety.test.tsx	(pass) Finding 2: zero-token 120-col line splits into exactly six facts > F2d. transfer-requested zero-token follows same rule at 120 cols
apps/madbridge/test/tui-truth-safety.test.tsx	(pass) Finding 2: zero-token 120-col line splits into exactly six facts > F2e. sender-released zero-token follows same rule at 120 cols
apps/madbridge/test/tui-truth-safety.test.tsx	(pass) Finding 2: zero-token 120-col line splits into exactly six facts > F2f. abbreviateWriter compacts '(token none)' to T:none at 80/60 widths
apps/madbridge/test/tui-truth-safety.test.tsx	(pass) Finding 2: zero-token 120-col line splits into exactly six facts > F2g. ledger #0 remains allowed as the separate approved empty-projection value
apps/madbridge/test/tui-truth-safety.test.tsx	(pass) Finding 1: Unicode display-width correctness > F1a. long CJK verification detail at 60 cols truncates by display width
apps/madbridge/test/tui-truth-safety.test.tsx	(pass) Finding 1: Unicode display-width correctness > F1b. StatusBar at 60 cols with Unicode writer identity stays within width
apps/madbridge/test/tui-truth-safety.test.tsx	(pass) Finding 1: Unicode display-width correctness > F1c. StatusBar at 80 cols with Unicode writer identity stays within width
apps/madbridge/test/tui-truth-safety.test.tsx	(pass) Finding 1: Unicode display-width correctness > F1d. T:none marker preserved under Unicode width pressure at 60 cols
apps/madbridge/test/tui-truth-safety.test.tsx	(pass) Finding 1: Unicode display-width correctness > F1e. positive #N marker preserved under Unicode width pressure at 60 cols
apps/madbridge/test/tui-truth-safety.test.tsx	(pass) Finding 1: Unicode display-width correctness > F1f. truncateToWidth budgets by display cells, not UTF-16 length
apps/madbridge/test/tui-truth-safety.test.tsx	(pass) Finding 1: Unicode display-width correctness > F1g. emoji content handled correctly by truncateToWidth
apps/madbridge/test/tui-truth-safety.test.tsx	(pass) Finding 1: Unicode display-width correctness > F1h. combining marks do not inflate display width
apps/madbridge/test/tui-truth-safety.test.tsx	(pass) Finding 1: Unicode display-width correctness > F1i. no row wrapping at 60 cols with mixed CJK and ASCII content
apps/madbridge/test/tui-seats.test.tsx	(pass) Seat contract (types.ts SEATS) > three seats with fixed modes
apps/madbridge/test/tui-seats.test.tsx	(pass) Seat contract (types.ts SEATS) > seat → pane mapping: builder/architect → claude, operator → governance
apps/madbridge/test/tui-seats.test.tsx	(pass) Seat contract (types.ts SEATS) > labels are uppercase display words
apps/madbridge/test/tui-seats.test.tsx	(pass) SeatBar > active seat carries the textual * marker
apps/madbridge/test/tui-seats.test.tsx	(pass) SeatBar > seatCell marks only the matching seat
apps/madbridge/test/tui-seats.test.tsx	(pass) StatusBar seat + mode facts > wide format includes seat + mode when a seat is provided
apps/madbridge/test/tui-seats.test.tsx	(pass) StatusBar seat + mode facts > narrow format carries the combined SEAT token
apps/madbridge/test/tui-seats.test.tsx	(pass) StatusBar seat + mode facts > no seat provided → no SEAT token is fabricated
apps/madbridge/test/tui-seats.test.tsx	(pass) StatusBar seat + mode facts > seat fact drops before focus and connection at narrow widths
apps/madbridge/test/tui-seats.test.tsx	(pass) Seat keyboard routing > seat-builder action selects builder and focuses claude
apps/madbridge/test/tui-seats.test.tsx	(pass) Seat keyboard routing > seat-architect action selects architect and focuses claude
apps/madbridge/test/tui-seats.test.tsx	(pass) Seat keyboard routing > seat-operator action selects operator and focuses governance
apps/madbridge/test/tui-seats.test.tsx	(pass) Seat keyboard routing > seat actions are inert on approvals — no resolution emitted
apps/madbridge/test/tui-seats.test.tsx	(pass) Seat keyboard routing > callbacks are optional — pre-seat callers keep working
apps/madbridge/test/tui-seats.test.tsx	(pass) Seat actions are LOCAL UI state > routing a seat action returns only seat/focus changes
apps/madbridge/test/tui-seats.test.tsx	(pass) OMP catalog parsing (omp models ls --json) > parses a real-shaped catalog into selector/name/provider entries
apps/madbridge/test/tui-seats.test.tsx	(pass) OMP catalog parsing (omp models ls --json) > invalid JSON throws — the caller must report it, not guess
apps/madbridge/test/tui-seats.test.tsx	(pass) OMP catalog parsing (omp models ls --json) > missing models array throws
apps/madbridge/test/tui-seats.test.tsx	(pass) OMP catalog parsing (omp models ls --json) > entry missing a selector throws
apps/madbridge/test/tui-seats.test.tsx	(pass) OMP catalog parsing (omp models ls --json) > control characters in catalog strings are stripped, never rendered
apps/madbridge/test/tui-seats.test.tsx	(pass) OMP catalog parsing (omp models ls --json) > a selector that is all control characters throws — never an empty row identity
apps/madbridge/test/tui-seats.test.tsx	(pass) OMP catalog parsing (omp models ls --json) > loadOmpCatalog reports an honest reason for a missing binary
apps/madbridge/test/tui-seats.test.tsx	(pass) OMP catalog parsing (omp models ls --json) > failure reasons collapse to ONE line (execFile stderr has newlines)
apps/madbridge/test/tui-seats.test.tsx	(pass) OMP catalog parsing (omp models ls --json) > long reasons cap at 160 with an ellipsis
apps/madbridge/test/tui-seats.test.tsx	(pass) OMP catalog parsing (omp models ls --json) > resolveOmpBin honors the MAD_OMP_BIN override
apps/madbridge/test/tui-seats.test.tsx	(pass) OMP catalog parsing (omp models ls --json) > MAD_TUI_CATALOG=off disables the probe with an explicit reason
apps/madbridge/test/tui-seats.test.tsx	(pass) ModelBar line > unpinned seat shows the explicit unpinned word
apps/madbridge/test/tui-seats.test.tsx	(pass) ModelBar line > pinned profile is rendered as the pinned selector
apps/madbridge/test/tui-seats.test.tsx	(pass) ModelBar line > unavailable catalog carries the explicit reason
apps/madbridge/test/tui-seats.test.tsx	(pass) ModelBar line > loading catalog states loading; ok states nothing
apps/madbridge/test/tui-seats.test.tsx	(pass) ModelBar line > long catalog reasons truncate with a marker, never wrap
apps/madbridge/test/tui-seats.test.tsx	(pass) Seat model profiles (LOCAL state) > every seat starts unpinned
apps/madbridge/test/tui-seats.test.tsx	(pass) Seat model profiles (LOCAL state) > picker index clamps to the catalog bounds
apps/madbridge/test/tui-seats.test.tsx	(pass) ModelPicker rows > loading renders the explicit loading word
apps/madbridge/test/tui-seats.test.tsx	(pass) ModelPicker rows > unavailable renders the explicit reason
apps/madbridge/test/tui-seats.test.tsx	(pass) ModelPicker rows > empty ok catalog states no models reported
apps/madbridge/test/tui-seats.test.tsx	(pass) ModelPicker rows > ok catalog marks the cursor row with ▸ (never color alone)
apps/madbridge/test/tui-seats.test.tsx	(pass) ModelPicker windowing (catalogs taller than the terminal) > short catalogs render in full with no window
apps/madbridge/test/tui-seats.test.tsx	(pass) ModelPicker windowing (catalogs taller than the terminal) > the window slides to keep the cursor inside
apps/madbridge/test/tui-seats.test.tsx	(pass) ModelPicker windowing (catalogs taller than the terminal) > empty and degenerate catalogs window to nothing
apps/madbridge/test/tui-seats.test.tsx	(pass) ModelPicker windowing (catalogs taller than the terminal) > position suffix: full list vs windowed
apps/madbridge/test/tui-seats.test.tsx	(pass) Model picker routing (Ctrl+P modal) > open-model-picker opens the picker
apps/madbridge/test/tui-seats.test.tsx	(pass) Model picker routing (Ctrl+P modal) > while open: up/down navigate and NEVER reach the PTY
apps/madbridge/test/tui-seats.test.tsx	(pass) Model picker routing (Ctrl+P modal) > return confirms and closes; nothing reaches the PTY
apps/madbridge/test/tui-seats.test.tsx	(pass) Model picker routing (Ctrl+P modal) > escape closes without confirming
apps/madbridge/test/tui-seats.test.tsx	(pass) Model picker routing (Ctrl+P modal) > unbound keys are swallowed while the modal is open (no PTY leak)
apps/madbridge/test/tui-seats.test.tsx	(pass) Ctrl+P end-to-end (render level) > open → navigate: picker opens over the stage and cursor moves
apps/madbridge/test/tui-seats.test.tsx	(pass) Ctrl+P end-to-end (render level) > picker overlays the stage and the ModelBar still reads unpinned while open
apps/madbridge/test/init-storage.test.ts	(pass) init writes nothing inside the repository
apps/madbridge/test/init-storage.test.ts	(pass) init previews exactly the root, sessions, and capability directories
apps/madbridge/test/init-storage.test.ts	(pass) init creates the three directories with mode 0700
apps/madbridge/test/init-storage.test.ts	(pass) init does not create runtime/
apps/madbridge/test/init-storage.test.ts	(pass) init does not delete or migrate an existing .madv-runtime
apps/madbridge/test/init-storage.test.ts	(pass) declined init creates nothing
apps/madbridge/test/room-create-ack.test.ts	(pass) validateCreateRoomAck > a complete, consistent acknowledgement has no defects
apps/madbridge/test/room-create-ack.test.ts	(pass) validateCreateRoomAck > missing, empty, and non-string room_id are each a defect (never coerced)
apps/madbridge/test/room-create-ack.test.ts	(pass) validateCreateRoomAck > snapshot naming a different room is a defect
apps/madbridge/test/room-create-ack.test.ts	(pass) validateCreateRoomAck > missing or incorrect fixture label is a defect
apps/madbridge/test/room-create-ack.test.ts	(pass) validateCreateRoomAck > missing or incorrect created_via is a defect
apps/madbridge/test/room-create-ack.test.ts	(pass) validateCreateRoomAck > an unrelated successful acknowledgement is a defect, not a success
apps/madbridge/test/room-create-ack.test.ts	(pass) validateCreateRoomAck > ok !== true is a defect even when every other field is present
apps/madbridge/test/room-create-ack.test.ts	(pass) validateCreateRoomAck > an invalid snapshot is reported through the existing consumer validation
apps/madbridge/test/room-create-ack.test.ts	(pass) validateCreateRoomAck > defects accumulate: a fully malformed success lists every problem
apps/madbridge/test/room-create-ack.test.ts	(pass) isCreateRoomRefusal > a CreateRoom refusal or a Nack is a refusal; a success or an unrelated answer is not
apps/madbridge/test/pty-focus.test.tsx	(pass) PTY focus and keyboard routing > byte routing delivers to a registered receiver
apps/madbridge/test/pty-focus.test.tsx	(pass) PTY focus and keyboard routing > bare digits pass through unchanged — not treated as global actions
apps/madbridge/test/pty-focus.test.tsx	(pass) PTY focus and keyboard routing > global actions require configured modifier/prefix
apps/madbridge/test/pty-focus.test.tsx	(pass) PTY focus and keyboard routing > custom keybindings from env override defaults
apps/madbridge/test/pty-focus.test.tsx	(pass) PTY focus and keyboard routing > default keybindings all require alt+ or ctrl+ prefix
apps/madbridge/test/pty-focus.test.tsx	(pass) KeyEvent-to-action translation > translateKeyEvent produces alt+digit for meta+digit
apps/madbridge/test/pty-focus.test.tsx	(pass) KeyEvent-to-action translation > translateKeyEvent produces ctrl+ for ctrl keys
apps/madbridge/test/pty-focus.test.tsx	(pass) KeyEvent-to-action translation > translateKeyEvent returns bare name for no modifier
apps/madbridge/test/pty-focus.test.tsx	(pass) KeyEvent-to-action translation > translateKeyEvent round-trips through resolveKey for alt+ bindings
apps/madbridge/test/pty-focus.test.tsx	(pass) PTY manager trust boundary > terminal output containing 'Founder approved' changes no broker state
apps/madbridge/test/pty-focus.test.tsx	(pass) PTY manager trust boundary > write with no registered receiver is a safe no-op
apps/madbridge/test/room-projection.test.tsx	(pass) F — derived banners are functions of canonical facts (Table 9) > LIVE only when occupied ∧ attached ∧ at live seq ∧ not reconstruction ∧ holds input
apps/madbridge/test/room-projection.test.tsx	(pass) F — derived banners are functions of canonical facts (Table 9) > READ_ONLY when the viewer holds no input lease
apps/madbridge/test/room-projection.test.tsx	(pass) F — derived banners are functions of canonical facts (Table 9) > LIVE_UNATTENDED when occupancy is running and input is UNOWNED
apps/madbridge/test/room-projection.test.tsx	(pass) F — derived banners are functions of canonical facts (Table 9) > LIVE_WITH_HISTORY_GAP when a Gap or history_truncated is held — never painted complete
apps/madbridge/test/room-projection.test.tsx	(pass) F — derived banners are functions of canonical facts (Table 9) > DETACHED means THIS viewer is detached while occupancy stays OCCUPIED (occupancy is not down)
apps/madbridge/test/room-projection.test.tsx	(pass) F — derived banners are functions of canonical facts (Table 9) > RECONSTRUCTED for RecoveryKind=RECONSTRUCTION even when everything else looks live — never LIVE for a dead PTY
apps/madbridge/test/room-projection.test.tsx	(pass) F — derived banners are functions of canonical facts (Table 9) > a dead PTY (EXITED/FAILED_CLOSED slot) can never derive LIVE
apps/madbridge/test/room-projection.test.tsx	(pass) F — derived banners are functions of canonical facts (Table 9) > hard gates take precedence: WAITING_FOUNDER / BLOCKED / INTERRUPTED / CLOSED / ABSENT
apps/madbridge/test/room-projection.test.tsx	(pass) F — derived banners are functions of canonical facts (Table 9) > REPLAYING while the viewer is catching up (not at live seq)
apps/madbridge/test/room-projection.test.tsx	(pass) F — derived banners are functions of canonical facts (Table 9) > the projection restates canonical axes unchanged and carries the fixture qualifier
apps/madbridge/test/room-projection.test.tsx	(pass) K — RoomStatusBand rendering and the standing FixtureBanner > the banner line names the derived label, the canonical axes, and FIXTURE OCCUPANCY ONLY
apps/madbridge/test/room-projection.test.tsx	(pass) K — RoomStatusBand rendering and the standing FixtureBanner > execution rows render slot-local truth; owner-ring truncation is labeled as owner-ring
apps/madbridge/test/room-projection.test.tsx	(pass) K — RoomStatusBand rendering and the standing FixtureBanner > the existing FixtureBanner truth text is unchanged
apps/madbridge/test/room-projection.test.tsx	(pass) L — receipts consume @mad/claim-boundary read-only and fail closed > the boundary is FORCED by the rung from the library, never hand-written
apps/madbridge/test/room-projection.test.tsx	(pass) L — receipts consume @mad/claim-boundary read-only and fail closed > an executed fixture receipt still declares it is not evidence of verification/review/ci/merge
apps/madbridge/test/room-projection.test.tsx	(pass) L — receipts consume @mad/claim-boundary read-only and fail closed > a rung above the fixture ceiling is refused — no evidence promotion
apps/madbridge/test/room-projection.test.tsx	(pass) L — receipts consume @mad/claim-boundary read-only and fail closed > an unknown rung is refused; the TUI invents no boundary
apps/madbridge/test/room-projection.test.tsx	(pass) L — receipts consume @mad/claim-boundary read-only and fail closed > legacy/stored receipts without a boundary fail closed; a valid stored receipt passes
apps/madbridge/test/cli-gate.test.ts	(pass) production start gate > start exits 78 with the exact human line
apps/madbridge/test/cli-gate.test.ts	(pass) production start gate > start --json emits the exact object and key order
apps/madbridge/test/cli-gate.test.ts	(pass) production start gate > start flags and positionals cannot bypass missing arguments
apps/madbridge/test/cli-gate.test.ts	(pass) production start gate > start refuses missing arguments before inspecting any named file
apps/madbridge/test/cli-gate.test.ts	(pass) production start gate > start.ts reaches composition and defers presentation
apps/madbridge/test/cli-gate.test.ts	(pass) help truth surface > help states what start launches and lists the required arguments
apps/madbridge/test/cli-gate.test.ts	(pass) help truth surface > help names the four reserved external-control commands
apps/madbridge/test/cli-gate.test.ts	(pass) help truth surface > help mentions no socket, broker daemon, or runtime directory
apps/madbridge/test/tui-projection.test.tsx	(pass) Governance pane projection > snapshot contains task, repository, and fingerprint
apps/madbridge/test/tui-projection.test.tsx	(pass) Governance pane projection > snapshot contains both execution identities
apps/madbridge/test/tui-projection.test.tsx	(pass) Governance pane projection > snapshot contains active writer and fencing token
apps/madbridge/test/tui-projection.test.tsx	(pass) Governance pane projection > snapshot contains permission summaries
apps/madbridge/test/tui-projection.test.tsx	(pass) Governance pane projection > snapshot contains pending actions
apps/madbridge/test/tui-projection.test.tsx	(pass) Governance pane projection > snapshot contains transfer phase
apps/madbridge/test/tui-projection.test.tsx	(pass) Governance pane projection > snapshot contains verification status
apps/madbridge/test/tui-projection.test.tsx	(pass) Governance pane projection > snapshot contains review status
apps/madbridge/test/tui-projection.test.tsx	(pass) Governance pane projection > snapshot contains incident record when present
apps/madbridge/test/tui-projection.test.tsx	(pass) Governance pane projection > pending approval has Founder-decision label
apps/madbridge/test/tui-projection.test.tsx	(pass) Approval dialog — no toggle, explicit text for every color state > pending state has explicit text
apps/madbridge/test/tui-projection.test.tsx	(pass) Approval dialog — no toggle, explicit text for every color state > approved state has explicit text
apps/madbridge/test/tui-projection.test.tsx	(pass) Approval dialog — no toggle, explicit text for every color state > rejected state has explicit text
apps/madbridge/test/tui-projection.test.tsx	(pass) Approval dialog — no toggle, explicit text for every color state > expired state has explicit text
apps/madbridge/test/tui-projection.test.tsx	(pass) Approval dialog — no toggle, explicit text for every color state > every color state kind has non-empty text
apps/madbridge/test/tui-projection.test.tsx	(pass) Approval event typing — bound to task, actor, scope, fingerprint, time > accept event contains all required fields
apps/madbridge/test/tui-projection.test.tsx	(pass) Approval event typing — bound to task, actor, scope, fingerprint, time > reject event contains all required fields
apps/madbridge/test/tui-projection.test.tsx	(pass) Narrow layouts retain persistent status labels > status bar always renders broker, session, owner, queue, focus labels
apps/madbridge/test/tui-projection.test.tsx	(pass) Narrow layouts retain persistent status labels > status bar labels are always present in snapshot data
apps/madbridge/test/tui-projection.test.tsx	(pass) useBrokerState subscribes to immutable snapshots > snapshot is immutable — frozen shape
apps/madbridge/test/tui-projection.test.tsx	(pass) useBrokerState subscribes to immutable snapshots > broker snapshot contains all governance fields
apps/madbridge/test/tui-governance-surfaces.test.tsx	(pass) Decision visibility and binding > 1. No pending approvals → no FOUNDER DECISION
apps/madbridge/test/tui-governance-surfaces.test.tsx	(pass) Decision visibility and binding > 2. Pending approval → full-width DecisionStrip appears
apps/madbridge/test/tui-governance-surfaces.test.tsx	(pass) Decision visibility and binding > 3. Approved/rejected/expired-only records → strip absent
apps/madbridge/test/tui-governance-surfaces.test.tsx	(pass) Decision visibility and binding > 4. Multiple pending approvals → correct (1 of N) text
apps/madbridge/test/tui-governance-surfaces.test.tsx	(pass) Decision visibility and binding > 5. Displayed Event ID is visible
apps/madbridge/test/tui-governance-surfaces.test.tsx	(pass) Decision visibility and binding > 6. Queue reordering does not change the bound displayed approval
apps/madbridge/test/tui-governance-surfaces.test.tsx	(pass) Decision visibility and binding > 7. Resolution event carries task, actor, scope, fingerprint, and resolution
apps/madbridge/test/tui-governance-surfaces.test.tsx	(pass) Decision visibility and binding > 8. A removed displayed approval emits nothing
apps/madbridge/test/tui-governance-surfaces.test.tsx	(pass) Decision visibility and binding > 9. Unchanged snapshot cannot reopen or resolve the same ID twice
apps/madbridge/test/tui-governance-surfaces.test.tsx	(pass) Decision visibility and binding > 10. Custom keybindings displayed by the strip match the configured map
apps/madbridge/test/tui-governance-surfaces.test.tsx	(pass) Focus and authority > 11. Visible strip + Claude focus → accept/reject inert
apps/madbridge/test/tui-governance-surfaces.test.tsx	(pass) Focus and authority > 12. Visible strip + Antigravity focus → inert
apps/madbridge/test/tui-governance-surfaces.test.tsx	(pass) Focus and authority > 13. Visible strip + Events focus → inert
apps/madbridge/test/tui-governance-surfaces.test.tsx	(pass) Focus and authority > 14. Governance focus + safely armed pending strip → exactly one event
apps/madbridge/test/tui-governance-surfaces.test.tsx	(pass) Focus and authority > 15. Bare terminal bytes still reach the PTY byte-identically
apps/madbridge/test/tui-governance-surfaces.test.tsx	(pass) Focus and authority > 16. Seat keys are the default Alt+1/2/3; pane focus moved to Alt+4/5
apps/madbridge/test/tui-governance-surfaces.test.tsx	(pass) Incident precedence > 17. Incident record → IncidentBand visible
apps/madbridge/test/tui-governance-surfaces.test.tsx	(pass) Incident precedence > 18. sessionState interrupted with no incident record → IncidentBand visible with — fallbacks
apps/madbridge/test/tui-governance-surfaces.test.tsx	(pass) Incident precedence > 19. Incident + pending approval → IncidentBand visible and DecisionStrip absent
apps/madbridge/test/tui-governance-surfaces.test.tsx	(pass) Incident precedence > 20. A decision armed before an incident arrives becomes inert
apps/madbridge/test/tui-governance-surfaces.test.tsx	(pass) Incident precedence > 21. Alt+Y/Alt+N during an incident emits nothing
apps/madbridge/test/tui-governance-surfaces.test.tsx	(pass) Incident precedence > 22. Incident text includes SESSION INTERRUPTED, reason, and fail-closed writing/token statement
apps/madbridge/test/tui-governance-surfaces.test.tsx	(pass) Incident precedence > 23a. Incident uses heavy border; decision uses double border (isolated)
apps/madbridge/test/tui-governance-surfaces.test.tsx	(pass) Incident precedence > 23b. validateApprovalResolution fails closed when sessionState is interrupted
apps/madbridge/test/tui-governance-surfaces.test.tsx	(pass) Incident precedence > 23c. validateApprovalResolution fails closed when incident !== null
apps/madbridge/test/tui-governance-surfaces.test.tsx	(pass) Governance projection > 24. Connected Governance frame has a readable GOVERNANCE title
apps/madbridge/test/tui-governance-surfaces.test.tsx	(pass) Governance projection > 25. Permissions: Active is absent
apps/madbridge/test/tui-governance-surfaces.test.tsx	(pass) Governance projection > 26. Read paths are rendered
apps/madbridge/test/tui-governance-surfaces.test.tsx	(pass) Governance projection > 27. Write paths are rendered
apps/madbridge/test/tui-governance-surfaces.test.tsx	(pass) Governance projection > 28. Command categories are rendered
apps/madbridge/test/tui-governance-surfaces.test.tsx	(pass) Governance projection > 29. Egress destinations rendered, including none for empty list
apps/madbridge/test/tui-governance-surfaces.test.tsx	(pass) Governance projection > 30. Data class is rendered
apps/madbridge/test/tui-governance-surfaces.test.tsx	(pass) Governance projection > 31. Verification result, detail, verifiedBy, and timestamp are all rendered
apps/madbridge/test/tui-governance-surfaces.test.tsx	(pass) Governance projection > 32. Review decision, comments, reviewedBy, and timestamp are all rendered
apps/madbridge/test/tui-governance-surfaces.test.tsx	(pass) Governance projection > 33. Transfer phase and pending transfer details are rendered
apps/madbridge/test/tui-governance-surfaces.test.tsx	(pass) Governance projection > 34. Null verification/review/transfer fields use explicit — or none
apps/madbridge/test/tui-governance-surfaces.test.tsx	(pass) Governance projection > 35. Disconnected Governance shows NOT CONNECTED and does not claim current permissions/verification/review
apps/madbridge/test/tui-governance-surfaces.test.tsx	(pass) Layout regression > 36. Wide stage/dock behavior remains intact
apps/madbridge/test/tui-governance-surfaces.test.tsx	(pass) Layout regression > 37. Narrow tabs still mark the exact selected target
apps/madbridge/test/tui-governance-surfaces.test.tsx	(pass) Layout regression > 38. Dock remains exactly one physical row at 80 columns
apps/madbridge/test/tui-governance-surfaces.test.tsx	(pass) Layout regression > 39. StatusBar remains exactly one row at 120, 80, and 60
apps/madbridge/test/tui-governance-surfaces.test.tsx	(pass) Layout regression > 40. All six StatusBar facts remain present at 60 columns
apps/madbridge/test/tui-governance-surfaces.test.tsx	(pass) Layout regression > 41. Fixture banner remains a separate truth row
apps/madbridge/test/tui-governance-surfaces.test.tsx	(pass) Layout regression > 42. Two unchanged renders produce byte-identical frames
apps/madbridge/test/tui-governance-surfaces.test.tsx	(pass) Layout regression > 43. No timer, animation, spinner, or timeline mechanism is introduced
apps/madbridge/test/tui-governance-surfaces.test.tsx	(pass) Correction 1: interrupted/incident suppresses WRITER badge > 1a. connected + interrupted + retained Claude writer → no WRITER on stage
apps/madbridge/test/tui-governance-surfaces.test.tsx	(pass) Correction 1: interrupted/incident suppresses WRITER badge > 1b. connected + interrupted + retained Claude writer → no WRITER on dock
apps/madbridge/test/tui-governance-surfaces.test.tsx	(pass) Correction 1: interrupted/incident suppresses WRITER badge > 1c. connected + incident + active session + retained writer → no WRITER
apps/madbridge/test/tui-governance-surfaces.test.tsx	(pass) Correction 1: interrupted/incident suppresses WRITER badge > 1d. changing focus cannot restore the writer badge during the incident
apps/madbridge/test/tui-governance-surfaces.test.tsx	(pass) Correction 1: interrupted/incident suppresses WRITER badge > 1e. clearing the incident and returning to active restores the truthful writer badge
apps/madbridge/test/tui-governance-surfaces.test.tsx	(pass) Correction 1: interrupted/incident suppresses WRITER badge > 1f. incident evidence still displays the retained token
apps/madbridge/test/tui-governance-surfaces.test.tsx	(pass) Correction 2: no interleaving at 60 columns with long values > 2a. long verification detail at 60 cols — no interleaving, labels intact
apps/madbridge/test/tui-governance-surfaces.test.tsx	(pass) Correction 2: no interleaving at 60 columns with long values > 2b. long reviewer comments at 60 cols — no interleaving, labels intact
apps/madbridge/test/tui-governance-surfaces.test.tsx	(pass) Correction 2: no interleaving at 60 columns with long values > 2c. long execution IDs at 60 cols — no interleaving
apps/madbridge/test/tui-governance-surfaces.test.tsx	(pass) Correction 2: no interleaving at 60 columns with long values > 2d. long repository fingerprint at 60 cols — no interleaving
apps/madbridge/test/tui-governance-surfaces.test.tsx	(pass) Correction 2: no interleaving at 60 columns with long values > 2e. long incident reason at 60 cols — no interleaving, IncidentBand readable
apps/madbridge/test/tui-governance-surfaces.test.tsx	(pass) Correction 2: no interleaving at 60 columns with long values > 2f. long task ID at 60 cols — no interleaving
apps/madbridge/test/tui-governance-surfaces.test.tsx	(pass) Correction 2: no interleaving at 60 columns with long values > 2g. long approval scope at 60 cols — DecisionStrip readable, no interleaving
apps/madbridge/test/tui-governance-surfaces.test.tsx	(pass) Correction 2: no interleaving at 60 columns with long values > 2h. FixtureBanner and six-fact StatusBar remain intact at 60 cols with long values
apps/madbridge/test/tui-governance-surfaces.test.tsx	(pass) Correction 3: DecisionStrip shows all required facts at 60 columns > 3a. 60 cols Governance focused: Actor, Scope, Event ID, and armed keys all visible
apps/madbridge/test/tui-governance-surfaces.test.tsx	(pass) Correction 3: DecisionStrip shows all required facts at 60 columns > 3b. 60 cols with long values: all three facts still present via compact labels
apps/madbridge/test/tui-governance-surfaces.test.tsx	(pass) Correction 3: DecisionStrip shows all required facts at 60 columns > 3c. no DecisionStrip row exceeds inner width at 60 cols
apps/madbridge/test/tui-governance-surfaces.test.tsx	(pass) Finding 1: governance provenance timestamps > F1a. 120 cols: transfer provenance renders from, to, fencing token, reason, and the exact timestamp
apps/madbridge/test/tui-governance-surfaces.test.tsx	(pass) Finding 1: governance provenance timestamps > F1b. 120 cols: verification provenance renders result, detail, verifiedBy, and the exact timestamp
apps/madbridge/test/tui-governance-surfaces.test.tsx	(pass) Finding 1: governance provenance timestamps > F1c. 120 cols: review provenance renders decision, comments, reviewedBy, and the exact timestamp
apps/madbridge/test/tui-governance-surfaces.test.tsx	(pass) Finding 1: governance provenance timestamps > F1d. 120 cols: all three provenance timestamps render together
apps/madbridge/test/tui-governance-surfaces.test.tsx	(pass) Finding 1: governance provenance timestamps > F1e. 60 cols: provenance labels remain readable, no interleaving, no row exceeds inner width
apps/madbridge/test/tui-governance-surfaces.test.tsx	(pass) Finding 2: IncidentBand honest fencing-token evidence > F2a. interrupted session with fencingToken 0 → no fabricated #0 token
apps/madbridge/test/tui-governance-surfaces.test.tsx	(pass) Finding 2: IncidentBand honest fencing-token evidence > F2b. incident record with fencingToken 0 → no fabricated #0 token
apps/madbridge/test/tui-governance-surfaces.test.tsx	(pass) Finding 2: IncidentBand honest fencing-token evidence > F2c. positive fencingToken 7 still renders token #7 invalidated
apps/madbridge/test/tui-governance-surfaces.test.tsx	(pass) Finding 2: IncidentBand honest fencing-token evidence > F2d. zero-token frames never contain #0 invalidated (isolated IncidentBand)
apps/madbridge/test/tui-governance-surfaces.test.tsx	(pass) Finding 3: DecisionStrip documentation accuracy > F3a. DecisionStrip header comment names the governed routing path and no dead paths
apps/madbridge/test/cli-placeholders.test.ts	(pass) external-control placeholders > status exits 69 with the exact human line
apps/madbridge/test/cli-placeholders.test.ts	(pass) external-control placeholders > pause exits 69 with the exact human line
apps/madbridge/test/cli-placeholders.test.ts	(pass) external-control placeholders > resume exits 69 with the exact human line
apps/madbridge/test/cli-placeholders.test.ts	(pass) external-control placeholders > close exits 69 with the exact human line
apps/madbridge/test/cli-placeholders.test.ts	(pass) external-control placeholders > status --json emits the exact object
apps/madbridge/test/cli-placeholders.test.ts	(pass) external-control placeholders > pause --json emits the exact object
apps/madbridge/test/cli-placeholders.test.ts	(pass) external-control placeholders > resume --json emits the exact object
apps/madbridge/test/cli-placeholders.test.ts	(pass) external-control placeholders > close --json emits the exact object
apps/madbridge/test/cli-placeholders.test.ts	(pass) external-control placeholders > close carries the supervisor-termination sentence and the other three do not
apps/madbridge/test/cli-placeholders.test.ts	(pass) external-control placeholders > no placeholder command imports @madventures/broker
apps/madbridge/test/cli-placeholders.test.ts	(pass) external-control placeholders > no placeholder command touches the filesystem
apps/madbridge/test/room-verbs.test.ts	(pass) J — frozen verb surface > exactly the four frozen verbs are dispatchable; no alias exists
apps/madbridge/test/room-verbs.test.ts	(pass) J — frozen verb surface > join requires --room; without it the verb refuses with exit 2
apps/madbridge/test/room-verbs.test.ts	(pass) A/I — versioned attach; no Gateway → honest refusal, no fabricated room > every verb fails closed (exit 3) when no Gateway is listening, and fabricates nothing
apps/madbridge/test/room-verbs.test.ts	(pass) A/I — versioned attach; no Gateway → honest refusal, no fabricated room > the first frame on the wire is Hello{ipc_version:2}; JoinRoom carries an idempotency_key and read caps by default
apps/madbridge/test/room-verbs.test.ts	(pass) J — join / rooms / follow / leave semantics > join stores ONLY the Gateway-minted identity and prints canonical axes with the honesty qualifier
apps/madbridge/test/room-verbs.test.ts	(pass) J — join / rooms / follow / leave semantics > rejoin presents the stored capability → the Gateway returns the SAME viewer_id (Surviving join)
apps/madbridge/test/room-verbs.test.ts	(pass) J — join / rooms / follow / leave semantics > join --input requests the lease; the Gateway's grant is reported, never assumed
apps/madbridge/test/room-verbs.test.ts	(pass) J — join / rooms / follow / leave semantics > rooms --json prints Gateway-provided facts with the fixture qualifier
apps/madbridge/test/room-verbs.test.ts	(pass) J — join / rooms / follow / leave semantics > follow --json streams pushed facts (delta, VT patch, Gap, receipt) read-only and ends on a stated bound
apps/madbridge/test/room-verbs.test.ts	(pass) J — join / rooms / follow / leave semantics > leave sends the stored capability, clears the local session, and reports occupancy untouched
apps/madbridge/test/room-verbs.test.ts	(pass) J — join / rooms / follow / leave semantics > leave with no local session is an honest no-op
apps/madbridge/test/room-verbs.test.ts	(pass) NEGATIVE CONTROLS — the TUI mints nothing and reads no retired endpoint > no verb ever sends a viewer_id of its own choosing, an EvidencePromote, or a lease issue
apps/madbridge/test/room-verbs.test.ts	(pass) NEGATIVE CONTROLS — the TUI mints nothing and reads no retired endpoint > MADV_SOCKET_PATH is never consulted
apps/madbridge/test/doctor.test.ts	(pass) doctor: read-only invariant > no files created in cwd
apps/madbridge/test/doctor.test.ts	(pass) doctor: read-only invariant > no files created in home .madv-runtime
apps/madbridge/test/doctor.test.ts	(pass) doctor: check coverage > doctor includes platform/architecture check
apps/madbridge/test/doctor.test.ts	(pass) doctor: check coverage > doctor includes bun check
apps/madbridge/test/doctor.test.ts	(pass) doctor: check coverage > doctor includes claude-code check
apps/madbridge/test/doctor.test.ts	(pass) doctor: check coverage > doctor includes agy check
apps/madbridge/test/doctor.test.ts	(pass) doctor: check coverage > doctor includes opentui check
apps/madbridge/test/doctor.test.ts	(pass) doctor: check coverage > doctor includes directory-permissions check
apps/madbridge/test/doctor.test.ts	(pass) doctor: check coverage > doctor includes adapter-protocol check
apps/madbridge/test/doctor.test.ts	(pass) doctor: check coverage > doctor includes exact-model-visibility check
apps/madbridge/test/doctor.test.ts	(pass) doctor: output format > each check has name, status, and detail
apps/madbridge/test/doctor.test.ts	(pass) doctor: output format > ok field reflects aggregate check status
apps/madbridge/test/tui-writers-stage.test.tsx	(pass) 1. Wide mode (120×34) Claude focus: one stage + one dock, not three columns > Claude focused produces a full-width Claude stage and an Antigravity dock
apps/madbridge/test/tui-writers-stage.test.tsx	(pass) 2. Wide mode (120×34) Antigravity focus: reversed stage and dock > Antigravity focused produces a full-width Antigravity stage and a Claude dock
apps/madbridge/test/tui-writers-stage.test.tsx	(pass) 3. Focus and writer remain distinct > Antigravity focused while Claude remains WRITER tok#3
apps/madbridge/test/tui-writers-stage.test.tsx	(pass) 3. Focus and writer remain distinct > writer badge moves only when activeWriter changes
apps/madbridge/test/tui-writers-stage.test.tsx	(pass) 4. Headers display the exact role and model from the matching execution identity > Claude header shows builder role and claude-sonnet-4 model
apps/madbridge/test/tui-writers-stage.test.tsx	(pass) 4. Headers display the exact role and model from the matching execution identity > Antigravity header shows reviewer role and gemini-2.5-pro model
apps/madbridge/test/tui-writers-stage.test.tsx	(pass) 5. Missing identity/model/role renders an explicit unavailable word > empty executions: headers show an honest unavailable marker
apps/madbridge/test/tui-writers-stage.test.tsx	(pass) 5. Missing identity/model/role renders an explicit unavailable word > null state: renders honest fallback, never invents identity
apps/madbridge/test/tui-writers-stage.test.tsx	(pass) 6. Dock buffered-line count derived from real PTY output > countBufferedLines: empty string → 0
apps/madbridge/test/tui-writers-stage.test.tsx	(pass) 6. Dock buffered-line count derived from real PTY output > countBufferedLines: \n separated lines
apps/madbridge/test/tui-writers-stage.test.tsx	(pass) 6. Dock buffered-line count derived from real PTY output > countBufferedLines: \r\n separated lines
apps/madbridge/test/tui-writers-stage.test.tsx	(pass) 6. Dock buffered-line count derived from real PTY output > countBufferedLines: \r separated lines
apps/madbridge/test/tui-writers-stage.test.tsx	(pass) 6. Dock buffered-line count derived from real PTY output > countBufferedLines: mixed line endings
apps/madbridge/test/tui-writers-stage.test.tsx	(pass) 6. Dock buffered-line count derived from real PTY output > countBufferedLines: unterminated non-empty tail → 1 (it is a real buffered line)
apps/madbridge/test/tui-writers-stage.test.tsx	(pass) 6. Dock buffered-line count derived from real PTY output > countBufferedLines: required spec examples
apps/madbridge/test/tui-writers-stage.test.tsx	(pass) 6. Dock buffered-line count derived from real PTY output > countBufferedLines: repeated terminators and blank lines are NOT collapsed
apps/madbridge/test/tui-writers-stage.test.tsx	(pass) 6. Dock buffered-line count derived from real PTY output > countBufferedLines: mixed line endings do not double-count CRLF
apps/madbridge/test/tui-writers-stage.test.tsx	(pass) 6. Dock buffered-line count derived from real PTY output > DockStrip renders the buffered-line count
apps/madbridge/test/tui-writers-stage.test.tsx	(pass) 6. Dock buffered-line count derived from real PTY output > DockStrip with empty PTY shows 0 buffered lines
apps/madbridge/test/tui-writers-stage.test.tsx	(pass) 6. Dock buffered-line count derived from real PTY output > DockStrip shows agent identity, docked, role, and model
apps/madbridge/test/tui-writers-stage.test.tsx	(pass) 6. Dock buffered-line count derived from real PTY output > DockStrip shows WRITER tok#N when the docked agent is the active writer
apps/madbridge/test/tui-writers-stage.test.tsx	(pass) 6. Dock buffered-line count derived from real PTY output > DockStrip does NOT show WRITER when the docked agent is not the writer
apps/madbridge/test/tui-writers-stage.test.tsx	(pass) Finding 1: connected===false with retained data stays truthful > DockStrip: docked agent with retained writer data does NOT show WRITER while disconnected
apps/madbridge/test/tui-writers-stage.test.tsx	(pass) Finding 1: connected===false with retained data stays truthful > DockStrip: docked agent shows an explicit disconnected/stream-ended word
apps/madbridge/test/tui-writers-stage.test.tsx	(pass) Finding 1: connected===false with retained data stays truthful > DockStrip: docked agent that WAS the retained writer does NOT claim WRITER while disconnected
apps/madbridge/test/tui-writers-stage.test.tsx	(pass) Finding 1: connected===false with retained data stays truthful > Stage pane: connected===false with retained writer data does NOT show WRITER
apps/madbridge/test/tui-writers-stage.test.tsx	(pass) Finding 1: connected===false with retained data stays truthful > Disconnected stage shows an explicit ended word and preserves role/model
apps/madbridge/test/tui-writers-stage.test.tsx	(pass) Finding 2: DockStrip is one physical row at widths >= 80 > 80 cols: Antigravity focused while Claude remains writer → Claude dock shows WRITER on one row
apps/madbridge/test/tui-writers-stage.test.tsx	(pass) Finding 2: DockStrip is one physical row at widths >= 80 > 80 cols: Claude docked while Antigravity is writer fits one row
apps/madbridge/test/tui-writers-stage.test.tsx	(pass) Finding 2: DockStrip is one physical row at widths >= 80 > 80 cols: Antigravity docked while Antigravity is writer fits one row
apps/madbridge/test/tui-writers-stage.test.tsx	(pass) Finding 2: DockStrip is one physical row at widths >= 80 > buildDockLine never exceeds the provided width (display columns, not UTF-16 units)
apps/madbridge/test/tui-writers-stage.test.tsx	(pass) Finding 2: DockStrip is one physical row at widths >= 80 > buildDockLine fits one 80-column row when the model is CJK (width-2 per char)
apps/madbridge/test/tui-writers-stage.test.tsx	(pass) Finding 2: DockStrip is one physical row at widths >= 80 > buildDockLine fits one 80-column row when the model carries emoji (width-2 per glyph)
apps/madbridge/test/tui-writers-stage.test.tsx	(pass) Finding 2: DockStrip is one physical row at widths >= 80 > buildDockLine preserves identity and never fabricates a model when truncating
apps/madbridge/test/tui-writers-stage.test.tsx	(pass) 7. Narrow mode (60×24) tab row contains all four surfaces with textual marker > Claude focused: tab row has CLAUDE with * marker
apps/madbridge/test/tui-writers-stage.test.tsx	(pass) 7. Narrow mode (60×24) tab row contains all four surfaces with textual marker > Antigravity focused: AGY carries the * marker
apps/madbridge/test/tui-writers-stage.test.tsx	(pass) 7. Narrow mode (60×24) tab row contains all four surfaces with textual marker > PaneTabs renders the textual marker on the selected tab
apps/madbridge/test/tui-writers-stage.test.tsx	(pass) 8. Narrow mode (60×24): only the selected surface renders > Claude focused: Claude visible, Governance content absent
apps/madbridge/test/tui-writers-stage.test.tsx	(pass) 8. Narrow mode (60×24): only the selected surface renders > Antigravity focused: Antigravity visible, Claude stage absent
apps/madbridge/test/tui-writers-stage.test.tsx	(pass) 8. Narrow mode (60×24): only the selected surface renders > Governance focused: Governance visible, Claude content absent
apps/madbridge/test/tui-writers-stage.test.tsx	(pass) 9. Fixture banner and StatusBar remain present in narrow mode > 60×24: FIXTURE DATA banner present
apps/madbridge/test/tui-writers-stage.test.tsx	(pass) 9. Fixture banner and StatusBar remain present in narrow mode > 60×24: StatusBar six-fact tokens present
apps/madbridge/test/tui-writers-stage.test.tsx	(pass) 10. Governance and Events remain reachable and render full-width when focused > 120×34 Governance focused: full-width, governance content visible
apps/madbridge/test/tui-writers-stage.test.tsx	(pass) 10. Governance and Events remain reachable and render full-width when focused > 120×34 Events focused: EventLog visible full-width
apps/madbridge/test/tui-writers-stage.test.tsx	(pass) 11. Two identical renders from an unchanged snapshot produce identical character frames > wide Claude focused: identical frames
apps/madbridge/test/tui-writers-stage.test.tsx	(pass) 11. Two identical renders from an unchanged snapshot produce identical character frames > narrow Antigravity focused: identical frames
apps/madbridge/test/tui-writers-stage.test.tsx	(pass) 12. No new timer, animation, or timeline imports exist under src/tui/ > no setTimeout/setInterval/requestAnimationFrame/spinner imports
apps/madbridge/test/tui-writers-stage.test.tsx	(pass) Finding 4a: stage border spans the terminal width at 120 and 80 > 120 cols: top border row is exactly 120 chars wide
apps/madbridge/test/tui-writers-stage.test.tsx	(pass) Finding 4a: stage border spans the terminal width at 120 and 80 > 80 cols: top border row is exactly 80 chars wide
apps/madbridge/test/tui-writers-stage.test.tsx	(pass) Finding 4b: at 80 columns, the dock identity/status appears on exactly one physical row > Antigravity focused, Claude docked (writer): dock on one row
apps/madbridge/test/tui-writers-stage.test.tsx	(pass) Finding 4b: at 80 columns, the dock identity/status appears on exactly one physical row > Claude focused, Antigravity docked (writer): dock on one row
apps/madbridge/test/tui-writers-stage.test.tsx	(pass) Finding 4c: attribute focus and writership by line > Antigravity focused while Claude is writer: AGY line has FOCUSED, Claude line has WRITER tok#3
apps/madbridge/test/tui-writers-stage.test.tsx	(pass) Finding 4c: attribute focus and writership by line > reversed: after activeWriter changes, Claude line has FOCUSED (no WRITER), Antigravity dock has WRITER tok#9
apps/madbridge/test/tui-writers-stage.test.tsx	(pass) Finding 4d: exact selected tab text for every focus target > Claude focused → CLAUDE* (exact)
apps/madbridge/test/tui-writers-stage.test.tsx	(pass) Finding 4d: exact selected tab text for every focus target > Antigravity focused → AGY* (exact)
apps/madbridge/test/tui-writers-stage.test.tsx	(pass) Finding 4d: exact selected tab text for every focus target > Governance focused → GOV* (exact)
apps/madbridge/test/tui-writers-stage.test.tsx	(pass) Finding 4d: exact selected tab text for every focus target > Events focused → LOG* (exact)
apps/madbridge/test/tui-writers-stage.test.tsx	(pass) Finding 4e: at 60 columns, all six StatusBar facts remain on its single row > 60 cols: connection, session, writer/token, pending, focus, ledger all present
apps/madbridge/test/tui-writers-stage.test.tsx	(pass) Finding 4f: connected===false with retained identity/writer/output data > disconnected stage preserves real buffered PTY output
apps/madbridge/test/tui-writers-stage.test.tsx	(pass) Finding 4f: connected===false with retained identity/writer/output data > disconnected stage does NOT claim WRITER while disconnected
apps/madbridge/test/tui-writers-stage.test.tsx	(pass) Finding 4f: connected===false with retained identity/writer/output data > disconnected dock preserves buffered count and shows ended word
apps/madbridge/test/cli.test.ts	(pass) CLI command surface > all nine approved commands are accepted and produce exit 0 in happy path
apps/madbridge/test/cli.test.ts	(pass) CLI command surface > approved command names are exactly the nine
apps/madbridge/test/cli.test.ts	(pass) CLI command surface > unknown command is rejected with nonzero exit
apps/madbridge/test/cli.test.ts	(pass) CLI command surface > unknown command with --json produces JSON error
apps/madbridge/test/cli.test.ts	(pass) CLI command surface > no arguments shows usage with nonzero exit
apps/madbridge/test/cli.test.ts	(pass) doctor command — read-only > doctor exits 0 and produces output
apps/madbridge/test/cli.test.ts	(pass) doctor command — read-only > doctor makes no filesystem changes
apps/madbridge/test/cli.test.ts	(pass) doctor command — read-only > doctor --json produces valid JSON output
apps/madbridge/test/cli.test.ts	(pass) doctor command — read-only > doctor --json includes platform/architecture check
apps/madbridge/test/cli.test.ts	(pass) start command — Phase 3A gate > start exits 78 whether or not an envelope is supplied
apps/madbridge/test/cli.test.ts	(pass) start command — Phase 3A gate > start with --json reports missing arguments
apps/madbridge/test/cli.test.ts	(pass) start command — Phase 3A gate > start creates no runtime directory
apps/madbridge/test/cli.test.ts	(pass) session commands — exit codes > status exits 69 — external control unavailable
apps/madbridge/test/cli.test.ts	(pass) session commands — exit codes > pause exits 69 — external control unavailable
apps/madbridge/test/cli.test.ts	(pass) session commands — exit codes > resume exits 69 — external control unavailable
apps/madbridge/test/cli.test.ts	(pass) session commands — exit codes > close exits 69 — external control unavailable
apps/madbridge/test/cli.test.ts	(pass) session commands — exit codes > verify-ledger without ledger exits nonzero
apps/madbridge/test/cli.test.ts	(pass) session commands — exit codes > export-evidence without ledger exits nonzero
apps/madbridge/test/cli.test.ts	(pass) JSON output mode > doctor --json stdout is pure JSON
apps/madbridge/test/cli.test.ts	(pass) JSON output mode > status --json with no broker produces JSON error on stdout
apps/madbridge/test/cli.test.ts	(pass) init command > init --json previews changes without applying when declined
apps/madbridge/test/cli.test.ts	(pass) init command > init with --yes creates the host storage root, not a repository directory
apps/madbridge/test/cli.test.ts	(pass) init command > init --yes --json reports applied=true
apps/madbridge/test/cli.test.ts	(pass) shipped entrypoint — process output > start (text) emits exactly one trailing newline on stderr
apps/madbridge/test/cli.test.ts	(pass) shipped entrypoint — process output > start --json emits exactly one trailing newline on stdout
apps/madbridge/test/cli.test.ts	(pass) shipped entrypoint — process output > status (text) emits exactly one trailing newline on stderr
apps/madbridge/test/cli.test.ts	(pass) shipped entrypoint — process output > status --json emits exactly one trailing newline on stdout
apps/madbridge/test/cli.test.ts	(pass) shipped entrypoint — process output > close (text) emits exactly one trailing newline on stderr
apps/madbridge/test/cli.test.ts	(pass) shipped entrypoint — process output > close --json emits exactly one trailing newline on stdout
packages/supervisor/test/madv-allowlist.test.ts	(pass) madv-surface-v1 selects exactly the B6 variable set
packages/supervisor/test/madv-allowlist.test.ts	(pass) madv allowlist pins the required and secret attribute of every variable
packages/supervisor/test/madv-probes.test.ts	(pass) dispatch keeps Claude probes and input unchanged
packages/supervisor/test/madv-probes.test.ts	(pass) madv-surface identity continues beyond init to natural exit
packages/supervisor/test/madv-probes.test.ts	(pass) registration chooses 30 seconds beside Claude's 5 seconds
packages/supervisor/test/madv-probes.test.ts	(pass) madv-surface identity failures map to identity_mismatch
packages/supervisor/test/madv-probes.test.ts	(pass) madv-surface auth failures map to auth_not_ready
packages/supervisor/test/madv-probes.test.ts	(pass) madv-surface keeps both raw stream limits and metadata-only diagnostics
packages/supervisor/test/madv-probes.test.ts	(pass) madv-surface pre-spawn cancellation and spawn failure fail closed
packages/supervisor/test/madv-probes.test.ts	(pass) madv-surface cancellation retains bounded cleanup and reaping
packages/supervisor/test/live-port.test.ts	(pass) the live port passes the session and signal and rejects untrusted failure detail
packages/supervisor/test/live-port.test.ts	(pass) a continuous failure before activation fails reattestation for its surface
packages/supervisor/test/h3-termination.test.ts	(pass) The live terminator rejects a host without a completed fact stream at the outer bound
packages/supervisor/test/h3-termination.test.ts	(pass) Founder close leaves durable closing and shows NO RESULT on incomplete containment
packages/supervisor/test/h3-termination.test.ts	(pass) Interruption leaves durable closing on incomplete containment
packages/supervisor/test/h3-termination.test.ts	(pass) A published incident leaves durable closing on incomplete containment
packages/supervisor/test/h3-termination.test.ts	(pass) A throwing escalation still closes and kills both hosts before the terminator rejects
packages/supervisor/test/h3-termination.test.ts	(pass) The terminator resolves without probing launched child process group 0
packages/supervisor/test/h3-termination.test.ts	(pass) The terminator resolves without probing launched child process group 1
packages/supervisor/test/h3-termination.test.ts	(pass) The terminator resolves without probing launched child PID 0
packages/supervisor/test/snapshot-timer.test.ts	(pass) the snapshot wait paces reads and settles promptly on cancellation
packages/supervisor/test/m6-identity.test.ts	(pass) identity waits for later events and natural exit
packages/supervisor/test/m6-identity.test.ts	(pass) identity and auth enforce separate reaping deadlines
packages/supervisor/test/m6-identity.test.ts	(pass) identity cleanup fails after TERM or KILL at the deadline
packages/supervisor/test/m6-identity.test.ts	(pass) identity rejects nonzero exit and self termination
packages/supervisor/test/madv-preflight.test.ts	(pass) missing MINIMAX_API_KEY maps to auth_not_ready before probes
packages/supervisor/test/madv-preflight.test.ts	(pass) madv-surface reuses one allowlisted environment for four consumers
packages/supervisor/test/madv-preflight.test.ts	(pass) madv-surface probes run exactly once with pinned arguments and input
packages/supervisor/test/madv-preflight.test.ts	(pass) unsupported madv-surface roles fail before any probe
packages/supervisor/test/madv-preflight.test.ts	(pass) madv-surface hash and version changes refuse the capability record
packages/supervisor/test/madv-preflight.test.ts	(pass) real registry admits Claude with madv-surface and refuses shared review control
packages/supervisor/test/madv-preflight.test.ts	(pass) real-registry Antigravity is refused before its probes
packages/supervisor/test/build.test.ts	(pass) Task49 prerequisite build projects actual launch facts and dispatches pause and resume through its broker delegate
packages/supervisor/test/build.test.ts	(pass) Task49 prerequisite durable activation fallback retains execution launch facts
packages/supervisor/test/build.test.ts	(pass) an adapter client from the build publishes an accepted event through its broker delegate
packages/supervisor/test/build.test.ts	(pass) an adapter client from the build publishes a legal incident through its broker delegate
packages/supervisor/test/environment.test.ts	(pass) no ambient variable outside the allowlist survives
packages/supervisor/test/environment.test.ts	(pass) a missing required allowlisted variable is a typed failure
packages/supervisor/test/environment.test.ts	(pass) secret-marked values are redacted from diagnostics while their names are retained
packages/supervisor/test/environment.test.ts	(pass) redaction reports which rules ran
packages/supervisor/test/environment.test.ts	(pass) the same registration produces byte-identical environments on repeated calls
packages/supervisor/test/madv-intervals.test.ts	(pass) madv-surface identity keeps 500 ms grace and 1000 ms cleanup
packages/supervisor/test/madv-intervals.test.ts	(pass) madv-surface auth keeps 500 ms grace and 1000 ms cleanup
packages/supervisor/test/preflight.test.ts	(pass) preflight fails with envelope_invalid
packages/supervisor/test/preflight.test.ts	(pass) preflight fails with cardinality
packages/supervisor/test/preflight.test.ts	(pass) preflight fails with repository_fingerprint
packages/supervisor/test/preflight.test.ts	(pass) preflight canonicalizes a symlink-named worktree and preserves the same-repository check
packages/supervisor/test/preflight.test.ts	(pass) preflight fails with repository_fingerprint when the envelope names another checkout or commit
packages/supervisor/test/preflight.test.ts	(pass) preflight fails with repository_fingerprint when the repository root and the worktree belong to different repositories
packages/supervisor/test/preflight.test.ts	(pass) preflight fails with executable_unresolved
packages/supervisor/test/preflight.test.ts	(pass) preflight fails with identity_mismatch
packages/supervisor/test/preflight.test.ts	(pass) preflight fails with identity_mismatch when the independence domain differs from the registration
packages/supervisor/test/preflight.test.ts	(pass) preflight fails with auth_not_ready
packages/supervisor/test/preflight.test.ts	(pass) preflight fails with pair_ineligible
packages/supervisor/test/preflight.test.ts	(pass) preflight threads its fixture registration resolver through pair eligibility
packages/supervisor/test/preflight.test.ts	(pass) public preflight rejects fixture dependencies before and after a test-seam call
packages/supervisor/test/preflight.test.ts	(pass) fixture preflight keeps pair policy and registration overrides local to each call
packages/supervisor/test/preflight.test.ts	(pass) preflight fails with storage_root_invalid
packages/supervisor/test/preflight.test.ts	(pass) preflight fails with host_capability_missing
packages/supervisor/test/preflight.test.ts	(pass) preflight fails with capability_record_stale
packages/supervisor/test/preflight.test.ts	(pass) preflight fails with home_mismatch
packages/supervisor/test/preflight.test.ts	(pass) temporary path recording sees files a child creates and removes before returning
packages/supervisor/test/preflight.test.ts	(pass) the returned plan's repository fingerprint is frozen
packages/supervisor/test/preflight.test.ts	(pass) preflight creates nothing
packages/supervisor/test/preflight.test.ts	(pass) probe environment equals launch environment
packages/supervisor/test/preflight.test.ts	(pass) a cached attestation is not reused across sessions
packages/supervisor/test/preflight.test.ts	(pass) a surface without an actual-session identity primitive is ineligible
packages/supervisor/test/preflight.test.ts	(pass) missing TERM fails preflight as auth_not_ready
packages/supervisor/test/preflight.test.ts	(pass) missing TMPDIR fails preflight as auth_not_ready
packages/supervisor/test/preflight.test.ts	(pass) a caught MissingRequiredVariableError maps to auth_not_ready
packages/supervisor/test/preflight.test.ts	(pass) the auth probe enforces the 5,000 ms execution deadline
packages/supervisor/test/preflight.test.ts	(pass) the auth probe escalates SIGTERM to SIGKILL within the forced-cleanup budget
packages/supervisor/test/preflight.test.ts	(pass) the auth probe reaps the child successfully
packages/supervisor/test/preflight.test.ts	(pass) cleanup-budget exhaustion fails closed as auth_not_ready
packages/supervisor/test/preflight.test.ts	(pass) preflight accepts the governed settings and each allowed setting value
packages/supervisor/test/preflight.test.ts	(pass) preflight rejects every unlisted settings control and invalid value shape
packages/supervisor/test/preflight.test.ts	(pass) preflight refuses skillOverrides strings other than off as auth_not_ready
packages/supervisor/test/attestation.test.ts	(pass) identity accepts an exact model and supported CLI version
packages/supervisor/test/attestation.test.ts	(pass) identity rejects a model mismatch
packages/supervisor/test/attestation.test.ts	(pass) identity rejects a missing system/init event
packages/supervisor/test/attestation.test.ts	(pass) identity rejects an unsupported CLI version
packages/supervisor/test/attestation.test.ts	(pass) identity uses only the first system/init event and fixed stdin
packages/supervisor/test/attestation.test.ts	(pass) identity waits for a continuing session to exit without signals
packages/supervisor/test/attestation.test.ts	(pass) successful bounded execution
packages/supervisor/test/attestation.test.ts	(pass) spawn failure is bounded and fail closed
packages/supervisor/test/attestation.test.ts	(pass) pre-spawn cancellation starts no child
packages/supervisor/test/attestation.test.ts	(pass) post-spawn cancellation reaps within the cleanup budget
packages/supervisor/test/attestation.test.ts	(pass) signal termination fails closed
packages/supervisor/test/attestation.test.ts	(pass) stdout overflow fails closed
packages/supervisor/test/attestation.test.ts	(pass) stderr overflow fails closed
packages/supervisor/test/attestation.test.ts	(pass) exactly 65,536 bytes on either stream is permitted
packages/supervisor/test/attestation.test.ts	(pass) execution deadline includes normal reaping
packages/supervisor/test/attestation.test.ts	(pass) timeout uses a monotonic clock and forced SIGKILL
packages/supervisor/test/attestation.test.ts	(pass) forced cleanup accounts for grace escalation and reaping
packages/supervisor/test/attestation.test.ts	(pass) cleanup budget exhaustion fails closed
packages/supervisor/test/attestation.test.ts	(pass) auth parsing occurs only after clean exit and reaping
packages/supervisor/test/attestation.test.ts	(pass) malformed JSON and every incorrect auth predicate fail closed
packages/supervisor/test/attestation.test.ts	(pass) diagnostics contain only metadata on success and every failure
packages/supervisor/test/madv-environment.test.ts	(pass) madv-surface-v1 has exactly the approved variables
packages/supervisor/test/madv-environment.test.ts	(pass) madv-surface-v1 requires exactly the six required variables
packages/supervisor/test/madv-environment.test.ts	(pass) madv-surface-v1 drops state, overrides and unlisted variables
packages/supervisor/test/madv-environment.test.ts	(pass) madv-surface redacts its synthetic canary
packages/supervisor/test/build-rollback.test.ts	(pass) the build executes the twelve steps in the specified order
packages/supervisor/test/build-rollback.test.ts	(pass) no active snapshot is exposed before both startup records are durable
packages/supervisor/test/build-rollback.test.ts	(pass) the build exposes no TUI step in Phase 3A
packages/supervisor/test/build-rollback.test.ts	(pass) re-attestation failure before activation prevents any active snapshot
packages/supervisor/test/build-rollback.test.ts	(pass) rollback after step storage leaves no partial session
packages/supervisor/test/build-rollback.test.ts	(pass) rollback after step ledger_open leaves no partial session
packages/supervisor/test/build-rollback.test.ts	(pass) rollback after step session_open leaves no partial session
packages/supervisor/test/build-rollback.test.ts	(pass) rollback after step broker leaves no partial session
packages/supervisor/test/build-rollback.test.ts	(pass) rollback after step client leaves no partial session
packages/supervisor/test/build-rollback.test.ts	(pass) rollback after step lifelines leaves no partial session
packages/supervisor/test/build-rollback.test.ts	(pass) rollback after step hosts leaves no partial session
packages/supervisor/test/build-rollback.test.ts	(pass) rollback after step children leaves no partial session
packages/supervisor/test/build-rollback.test.ts	(pass) rollback after step reattest leaves no partial session
packages/supervisor/test/build-rollback.test.ts	(pass) rollback after step adapters leaves no partial session
packages/supervisor/test/build-rollback.test.ts	(pass) rollback after step issue_token leaves no partial session
packages/supervisor/test/build-rollback.test.ts	(pass) rollback after step activate leaves no partial session
packages/supervisor/test/build-rollback.test.ts	(pass) rollback before session_open removes the session directory
packages/supervisor/test/build-rollback.test.ts	(pass) rollback never deletes a capability record
packages/supervisor/test/build-rollback.test.ts	(pass) rollback uses the same containment path as live interruption
test/phase3a/adversarial/process-group.test.ts	(pass) a grandchild in the governed process group is terminated
test/phase3a/adversarial/process-group.test.ts	(pass) a child that ignores SIGTERM is SIGKILLed within the outer bound
test/phase3a/adversarial/process-group.test.ts	(pass) deliberate lifeline EOF terminates that child's process group only
test/phase3a/adversarial/process-group.test.ts	(pass) PTY-host exit interrupts the whole session with pty_host_failure
test/phase3a/adversarial/process-group.test.ts	(pass) a descendant that calls setsid is documented as escaping, not silently claimed contained
test/phase3a/adversarial/supervisor-death.test.ts	(pass) supervisor clean exit terminates every governed child
test/phase3a/adversarial/supervisor-death.test.ts	(pass) supervisor SIGTERM terminates every governed child
test/phase3a/adversarial/supervisor-death.test.ts	(pass) supervisor crash terminates every governed child
test/phase3a/adversarial/supervisor-death.test.ts	(pass) supervisor SIGKILL terminates every governed child and leaves no typed terminal prefix
test/phase3a/adversarial/supervisor-death.test.ts	(pass) next-start reconciliation appends session_unclean_closure after SIGKILL
test/phase3a/adversarial/supervisor-death.test.ts	(pass) no governed process survives any supervisor-death scenario
test/phase3a/adversarial/cleanup-residuals.test.ts	(pass) the residual census retains durable closure and token evidence after storage deletion
test/phase3a/adversarial/cleanup-residuals.test.ts	(pass) the first surface is torn down when the second surface fails to launch
test/phase3a/adversarial/cleanup-residuals.test.ts	(pass) no child, descendant, host, descriptor, open ledger session, or live fencing token remains after the adversarial suite
test/phase3a/adversarial/descriptor-hygiene.test.ts	(pass) with two PTY hosts and an adapter, no process holds a sibling's lifeline write end
test/phase3a/adversarial/descriptor-hygiene.test.ts	(pass) closing host A's stdin does not affect host B
test/phase3a/adversarial/attestation-drift.test.ts	(pass) live attestation mismatch interrupts the session with identity_mismatch
test/phase3a/adversarial/attestation-drift.test.ts	(pass) replacing the executable between preflight and exec is caught by the adjacent re-hash
test/phase3a/adversarial/wedged-host.test.ts	(pass) a SIGSTOPped host is cleared through the direct PGID path
test/phase3a/adversarial/wedged-host.test.ts	(pass) the wedged-host descendant survives host death without a direct PGID kill
test/phase3a/adversarial/wedged-host.test.ts	(pass) a host that never acknowledges a command is treated as host failure at 250 ms
test/phase3a/adversarial/wedged-host.test.ts	(pass) a wedged host receives no responsive-host grace
test/phase3a/adversarial/wedged-host.test.ts	(pass) a running host that drops its acknowledgement of a command is treated as host failure at 250 ms
test/phase3a/adversarial/wedged-host.test.ts	(pass) malformed host frames fail closed and interrupt the session
test/phase3a/adversarial/wedged-host.test.ts	(pass) unknown host frame tags fail closed
test/phase3a/adversarial/auth-expiry.test.ts	(pass) mid-session authentication expiry interrupts with authentication_expired
test/phase3a/adversarial/auth-expiry.test.ts	(pass) recovery requires a new envelope and a new session, not a resume
test/phase3a/adversarial/sequence-invariants.test.ts	(pass) a duplicate output sequence interrupts the session
test/phase3a/adversarial/sequence-invariants.test.ts	(pass) an output sequence regression interrupts the session
test/phase3a/adversarial/sequence-invariants.test.ts	(pass) an output sequence gap interrupts the session
test/phase3a/adversarial/sequence-invariants.test.ts	(pass) a snapshot sequence gap interrupts the session
test/phase3a/adversarial/sequence-invariants.test.ts	(pass) every timing assertion reports observed values, not just pass
test/phase3a/adversarial/ledger-failure.test.ts	(pass) a mid-session append failure interrupts with ledger_write_failed
test/phase3a/adversarial/ledger-failure.test.ts	(pass) an unrecordable interruption is completed by next-start reconciliation
test/phase3a/spike/bun-terminal-spike.test.ts	(pass) the spike covers exactly the thirteen specification demonstrations
test/phase3a/spike/bun-terminal-spike.test.ts	(pass) every compound criterion reports each sub-assertion individually
test/phase3a/spike/bun-terminal-spike.test.ts	(pass) host acknowledgement is within 250 ms
test/phase3a/spike/bun-terminal-spike.test.ts	(pass) all governed processes are gone within 5000 ms
test/phase3a/spike/bun-terminal-spike.test.ts	(pass) a SIGSTOP-wedged host earns no child grace
test/phase3a/spike/bun-terminal-spike.test.ts	(pass) two PTYs plus an adapter leak no write end
test/phase3a/spike/bun-terminal-spike.test.ts	(pass) step-8 synthetic: short flush count with exact eventual delivery passes
test/phase3a/spike/bun-terminal-spike.test.ts	(pass) step-8 synthetic: eventual length mismatch fails
test/phase3a/spike/bun-terminal-spike.test.ts	(pass) step-8 synthetic: equal length with byte mismatch fails
test/phase3a/spike/bun-terminal-spike.test.ts	(pass) step-8 synthetic: write failure/exception fails regardless of later observations
test/phase3a/spike/bun-terminal-spike-reports.test.ts	(pass) both dual-host spike reports exist, name the same SHA, and carry a checksum
apps/madbridge/src/commands/room.test.ts	(pass) madv-tui room create (2026-09-20 Founder amendment) > prints the Gateway-minted room_id with the validated fixture=false and zero executions
apps/madbridge/src/commands/room.test.ts	(pass) madv-tui room create (2026-09-20 Founder amendment) > human-readable output names the room and every not_evidence_of meaning
apps/madbridge/src/commands/room.test.ts	(pass) madv-tui room create (2026-09-20 Founder amendment) > no Gateway listening fails closed as gateway_not_running (exit 3)
apps/madbridge/src/commands/room.test.ts	(pass) finding 1 — malformed success acknowledgements fail closed as protocol_defect > missing room_id
apps/madbridge/src/commands/room.test.ts	(pass) finding 1 — malformed success acknowledgements fail closed as protocol_defect > empty room_id
apps/madbridge/src/commands/room.test.ts	(pass) finding 1 — malformed success acknowledgements fail closed as protocol_defect > non-string room_id
apps/madbridge/src/commands/room.test.ts	(pass) finding 1 — malformed success acknowledgements fail closed as protocol_defect > snapshot room mismatch
apps/madbridge/src/commands/room.test.ts	(pass) finding 1 — malformed success acknowledgements fail closed as protocol_defect > missing fixture
apps/madbridge/src/commands/room.test.ts	(pass) finding 1 — malformed success acknowledgements fail closed as protocol_defect > fixture true
apps/madbridge/src/commands/room.test.ts	(pass) finding 1 — malformed success acknowledgements fail closed as protocol_defect > missing created_via
apps/madbridge/src/commands/room.test.ts	(pass) finding 1 — malformed success acknowledgements fail closed as protocol_defect > wrong created_via
apps/madbridge/src/commands/room.test.ts	(pass) finding 1 — malformed success acknowledgements fail closed as protocol_defect > wrong acknowledgement op (successful JoinRoom)
apps/madbridge/src/commands/room.test.ts	(pass) finding 1 — malformed success acknowledgements fail closed as protocol_defect > unrelated non-success answer
apps/madbridge/src/commands/room.test.ts	(pass) finding 1 — malformed success acknowledgements fail closed as protocol_defect > invalid snapshot
apps/madbridge/src/commands/room.test.ts	(pass) finding 1 — valid Gateway refusals keep their reason > a CreateRoom refusal surfaces the Gateway's reason code (exit 1)
apps/madbridge/src/commands/room.test.ts	(pass) finding 1 — valid Gateway refusals keep their reason > a Nack surfaces its reason code (exit 1)
apps/madbridge/src/commands/room.test.ts	(pass) finding 2 — usage errors are decided before any connection > roomUsageError accepts exactly one positional, create
apps/madbridge/src/commands/room.test.ts	(pass) finding 2 — usage errors are decided before any connection > missing, unknown, and extra positionals through runCli exit 2 with no connection and no CreateRoom
apps/madbridge/src/commands/room.test.ts	(pass) finding 2 — usage errors are decided before any connection > human-readable usage errors go to stderr with exit 2 and no connection
apps/madbridge/src/commands/room.test.ts	(pass) finding 2 — usage errors are decided before any connection > valid usage through runCli connects exactly once and sends exactly one CreateRoom
~~~

### Limitations, declarations and deviations

No real Claude Code ran through the changed probe. M0 captures in A3
are the basis. M7 first measures how Claude Code 2.1.325 ends, the
duration and the output size. Waiting for the reply to the fixed input
is a live call already counted by DEC-20261123-01 B20.1. B16.4 answers
Finding 4. No new evidence packet was made.

No live call, production start, real surface launch or probe, real key,
Founder configuration read, process listing or approval source. Every
startup exercise stopped under B18 before runPurePreflight. No capability
record was written outside disposable test storage. No request left the
host other than permitted frozen-install downloads. I sent no signals.
New test code signals only its own children. The self-termination child
sends itself TERM. The runner sent TERM in 1a. The fake runtime recorded
TERM and KILL at 30000 and 30500 for the resistant case and TERM alone
for the cooperative case. Stand-in containment methods only record calls.
The private process owner disposes of its child if still alive.

Halts 1–4 and answers are above. No model change or barred tool call.
B10 uses are the precommit clock correction, unchanged presentation and
goldens, combined waits, break handling, and B11.5 record notes here.
The frozen installs in 068 and 174 required mode restoration. Log 022
and log 078 remain unchanged. 081 has a descriptive command heading.
The baseline excerpt in the opening comes from 074. The first checked
runtime in 006 preceded 014 on resume. The scope of the version ruling
is given by Halt 4. No other deviations.

The Founder retains B11 version 3, B8–9 record checks, any assigned
breaks (none), fast-forward push, draft 264 title and body update,
both certification hosts and transfer copies. Tier-2 review under B23
is outstanding. No merge under DEC-20261108-04 C7. M7 and live runs
require further authority.

### Command register

Logs 001–195 use each number once except 092 and 097, reserved for
second waits that were unnecessary. Times for commands predating UTC
wrapping are local uptime readings. UTC bounds apply to Bun. Each
test uses the immediately preceding wait except 093 and 098 whose waits
are 091 and 096. Each log begins with its command or recorded description.
Long commands are identified by log and opening line. The final report
continues the register for preparation of this close and the gates.

~~~text
847c261d1800805f4aeddc2eb9dfda5134cb659c4f744694b80ed3d936e1a9c8  logs/001-halt-1.log
Write pr/m6-c1-halt-1-report.md and run shasum -a 256 pr/m6-c1-halt-1-report.md
10:28  7 users, load averages: 2.48 1.92 1.72
Exit status 0
e044e8ab7dac8327894da5f296e6c71b3334995c1154beab1ca3907e1c7f2d26  logs/002-halt-2.log
Write pr/m6-c1-halt-2-report.md and run shasum -a 256 pr/m6-c1-halt-2-report.md
11:00  7 users, load averages: 1.84 1.84 1.73
Exit status 0
df5411f0438c7a5221de3ea862344f9f69b2f7c4ad30e2f4538aadc946f0d6c8  logs/003-prompt.log
(cd prompt && shasum -a 256 -c SHA256.txt)
11:09  7 users, load averages: 1.39 1.62 1.65
Exit status 0
3876aa426ba8db7eef4b97680d4fb6176eebfda0c5e602c8bb6af73d0eca81fc  logs/004-list.log
ls -A prompt
11:09  7 users, load averages: 1.44 1.62 1.65
Exit status 0
be4ca59cd1968a699ac556f992bfae712216c9de6b8b47990b371cc81182236e  logs/005-version.log
/Users/michaeldaley/builds/codex-governed-0.177.4/node_modules/.bin/codex --version
11:09  7 users, load averages: 1.44 1.62 1.65
Exit status 0
cf6d82d73f13d96e9be32d56c5eb4689861c89eaf8cf09e4a567415a9d7c1da5  logs/006-runtime.log
export PATH="/Users/michaeldaley/.bun/bin:$PATH"
11:19  up 9 days, 14:15, 7 users, load averages: 1.25 1.35 1.49
Tue Dec 15 16:19:00 UTC 2026
Tue Dec 15 16:19:00 UTC 2026
Exit status 0
f2539310a74b26b9f53f7a48fbb6cc1be6f0408f1e343bd468d712192329b9ab  logs/007-head.log
git -C tui rev-parse HEAD
11:19  7 users, load averages: 1.21 1.33 1.48
Exit status 0
76ca9da97c7dce8abe389674d533c853f9d7f710ab5c54a92a6f65babc84de32  logs/008-status.log
git -C tui status --porcelain --untracked-files=all
11:19  7 users, load averages: 1.21 1.33 1.48
Exit status 0
d7710b0c0e0da010ea4a66e6b0464463563d1bda8d886d1e8eb14a385a597a40  logs/009-pwd.log
pwd
11:19  7 users, load averages: 1.21 1.33 1.48
Exit status 0
ca3fca61d2d02a00fa0145a842229b3720681efbcc2665c2cf4081edccc28135  logs/010-branch.log
git -C tui branch --show-current
11:19  7 users, load averages: 1.21 1.33 1.48
Exit status 0
f2539310a74b26b9f53f7a48fbb6cc1be6f0408f1e343bd468d712192329b9ab  logs/011-head.log
git -C tui rev-parse HEAD
11:19  7 users, load averages: 1.21 1.33 1.48
Exit status 0
66d655c5ca9ffd916867439e81be752b011d596992f1fe0a99df7641d6f03534  logs/012-name.log
git -C tui config user.name
11:19  7 users, load averages: 1.21 1.33 1.48
Exit status 0
bb401a1e6458eb38ad9ba4aa429d7d46d75aefbf3370cb8bfc2bca1aed472a00  logs/013-email.log
git -C tui config user.email
11:19  7 users, load averages: 1.21 1.33 1.48
Exit status 0
b2a3c9e6a38e83d0e9418b27ed239273fae8b6bf576e4a5c08b3078273b51cad  logs/014-runtime.log
export PATH="/Users/michaeldaley/.bun/bin:$PATH"
11:19  up 9 days, 14:16, 7 users, load averages: 1.16 1.32 1.47
Tue Dec 15 16:19:28 UTC 2026
Tue Dec 15 16:19:28 UTC 2026
Exit status 0
f9a5b5086ef082f3d5999d8d509d577330b076b334c7ea3304cc2e1ad96e4483  logs/015-layers.log
find /Users/michaeldaley/builds/m6-c1 -path /Users/michaeldaley/builds/m6-c1/tui/.git -prune -o \( -name .codex -o -name .agents \) -print
11:19  7 users, load averages: 1.06 1.29 1.46
Exit status 0
9c9acea72cd7bf2de7dd8bd1faac4e1cac82c328d236cad811604cef2ffb6bb6  logs/016-tree.log
git -C tui rev-parse HEAD:.agents
11:19  7 users, load averages: 1.06 1.29 1.46
Exit status 0
c55ba2403c54785babdf59ad9dad12a7bd104a789ff9af9963a6f68fbb9d61d1  logs/017-status.log
git -C tui status --porcelain --ignored -- .agents
11:19  7 users, load averages: 1.06 1.29 1.46
Exit status 0
3e36c06c02d9e73471857c5e4140c7048425f0d6a8f085bef8de2719379d4515  logs/018-parents.log
ls -d /Users/michaeldaley/builds/m6-c1/.git /Users/michaeldaley/builds/.git /Users/michaeldaley/builds/.codex /Users/michaeldaley/builds/.agents /Users/michaeld
11:19  7 users, load averages: 1.06 1.29 1.46
Exit status 1
6a2160b8e0268a23fc486d9adf9bd18f2296cbb131725c214573e316f1d44964  logs/019-home.log
ls -d /Users/michaeldaley/.agents
11:19  7 users, load averages: 1.06 1.29 1.46
Exit status 0
44ae356f473dada13f27ef372b93d316214ba89f393916b608296e9afe395cfc  logs/020-main.log
git -C tui rev-parse origin/main
11:19  7 users, load averages: 0.97 1.27 1.45
Exit status 0
655e08a6d91816bd5e817b8a19b2cfd4b9fddec8850e92f6cb20677ed2d6ed9e  logs/021-manifest.log
cat prompt/SHA256.txt
11:19  7 users, load averages: 0.97 1.27 1.45
Exit status 0
d54c41cae0c00922fa1ad5c2091b6565ff0a7f3a2f17a3b29f628b42b57dfad0  logs/022-act.log
git -C tui show origin/main:docs/decisions/DEC-20261215-01-m6-correction.md | tee >(shasum -a 256 >&2) | cmp - prompt/DEC-20261215-01-m6-correction.md && git -C
11:19  7 users, load averages: 0.97 1.27 1.45
Exit status 1
fcd42f64dcd353b6d2bf64ca848e5ecffd3675d27642e644328c752a1283f2c5  logs/023-act.log
git -C tui show origin/main:docs/decisions/DEC-20261215-01-m6-correction.md | tee >(shasum -a 256 >&2) | cmp - prompt/DEC-20261215-01-m6-correction.md && git -C
11:26  up 9 days, 14:22, 7 users, load averages: 1.38 1.41 1.46
Exit status 0
5be2a0cecedcedb0c04392634b1c69d5ffb5021578486e24b43d0c613d4ee225  logs/024-middle.log
sed -n '/^B4\./,/^B17\./p' logs/023-act.log
11:26  7 users, load averages: 1.56 1.44 1.47
Exit status 0
3507c16fb996b44f86383bf1b3299a8a624c3d17d33db55c5c82dab25a4691f8  logs/025-governed.log
git -C tui show origin/main:docs/decisions/DEC-20261213-01-governed-codex-0.177.4.md | shasum -a 256 && git -C tui show origin/main:docs/decisions/DEC-20261213-
11:26  7 users, load averages: 1.51 1.43 1.47
Exit status 0
0c3f73625a0b7f3eb4f63adfa91ee267a95665ca6a3b2593b6c55521eda6db27  logs/026-probe.log
git -C tui show origin/main:docs/decisions/DEC-20261213-01-addendum-2-probe-findings.md | shasum -a 256 && git -C tui show origin/main:docs/decisions/DEC-202612
11:26  7 users, load averages: 1.51 1.43 1.47
Exit status 0
2dd976970b491255630d2102ac1d43e4541a568c1f2ea60b61849c31ca14a11f  logs/027-qualification.log
git -C tui show HEAD:docs/decisions/DEC-20261108-02-phase-3b-builder-qualification.md | shasum -a 256 && git -C tui show HEAD:docs/decisions/DEC-20261108-02-pha
11:26  7 users, load averages: 1.47 1.43 1.46
Exit status 0
fba054f629304a9c35664d8c418bb94133123730710600547c959cea91fe00cf  logs/028-model.log
git -C tui show HEAD:docs/decisions/DEC-20261112-02-model-record.md | shasum -a 256 && git -C tui show HEAD:docs/decisions/DEC-20261112-02-model-record.md
11:26  7 users, load averages: 1.47 1.43 1.46
Exit status 0
9130a5f35598ad00f406515fdbb1b0b99b4c6a8513c54815a9dee6536c1e6a0b  logs/029-halt-3.log
Write pr/m6-c1-halt-3-report.md and run shasum -a 256 pr/m6-c1-halt-3-report.md
11:26  7 users, load averages: 1.48 1.43 1.46
Exit status 0
422ef96656acea02e7d8a33c760c1c7ea511b71160d0f90e318f9c9f92cb3094  logs/030-halt-4.log
Write pr/m6-c1-halt-4-report.md and run shasum -a 256 pr/m6-c1-halt-4-report.md
11:29  7 users, load averages: 1.62 1.45 1.45
Exit status 0
eaf3ba754b6549807795fe0a9ba805e290b86449c533cba573fec49f7fd69b00  logs/031-prompt.log
(cd prompt && shasum -a 256 -c SHA256.txt)
11:30  7 users, load averages: 1.08 1.32 1.40
Exit status 0
db2b95140ed31b7caa97cfb95882e7cb9167eece9b0507acb7cb7e2b6e439e26  logs/032-list.log
ls -A prompt
11:30  7 users, load averages: 1.08 1.32 1.40
Exit status 0
87faa4b3927f37dfcf4a5c1439daf433c9556cc272d64111153c2001757640e7  logs/033-version.log
/Users/michaeldaley/builds/codex-governed-0.177.4/node_modules/.bin/codex --version
11:30  7 users, load averages: 1.08 1.32 1.40
Exit status 0
855501d1c41e98dd38bdcb96f635387ab955d80e031aae791cc291da89346a60  logs/034-runtime.log
export PATH="/Users/michaeldaley/.bun/bin:$PATH"
11:31  up 9 days, 14:28, 7 users, load averages: 1.03 1.28 1.38
Tue Dec 15 16:31:53 UTC 2026
Tue Dec 15 16:31:53 UTC 2026
Exit status 0
bfc42fcf7b767a9c2d2856399886754a5e0770b2ac8219159bd3ed1092879025  logs/035-check.log
git -C tui rev-parse HEAD
11:32  7 users, load averages: 1.02 1.26 1.37
Exit status 0
e53f43e86187e76c222c76c7aecf49ed28518250a2ff9bc65cc111ce3ceeb6e4  logs/036-check.log
git -C tui status --porcelain --untracked-files=all
11:32  7 users, load averages: 1.02 1.26 1.37
Exit status 0
8b098c301e02fc363ad3247100a6e341aa681853757365eb15327637d4a19fd0  logs/037-check.log
git -C tui rev-list --parents -1 origin/main
11:32  7 users, load averages: 1.02 1.26 1.37
Exit status 0
cdec363f8e514e6da2c5e73e55026c5ebd55006fa1ee2f81406e25ed45f412eb  logs/038-check.log
git -C tui diff --name-only origin/main^1 origin/main
11:32  7 users, load averages: 1.02 1.26 1.37
Exit status 0
28b9210b57d4fcb10abd25bf3040f166eaeb042ae2c923141a1699ab41bcf8d5  logs/039-check.log
git -C tui merge-base --is-ancestor 998bf121e7b83aeca6ed9c84618ccc632760dc82 origin/main
11:32  7 users, load averages: 1.02 1.26 1.37
Exit status 0
7fe4ba63fb17402e37092b6c83fa15fff444aecbc3e35b01fa1e09ec6d259d6b  logs/040-check.log
git -C tui merge-base --is-ancestor b8e39d52dcf85839332acfc612ebe8e6dcc109e5 origin/main
11:32  7 users, load averages: 1.02 1.26 1.37
Exit status 0
98da6e9b6540d511a14150cced33b0ccd88a0f541007ed5ce63b9da8aa5a5af7  logs/041-check.log
git -C tui rev-parse --abbrev-ref '@{u}'
11:32  7 users, load averages: 1.02 1.26 1.37
Exit status 0
8c3506d91f40714fd949a2a817bb307a9b438fd434d1f5baf2eb91b1bb5d74e1  logs/042-check.log
git -C tui rev-parse '@{u}' 'HEAD^{tree}'
11:32  7 users, load averages: 1.02 1.26 1.37
Exit status 0
8c9359f7dfa060a6b1259fdba1131c30b4041f3735b6f845d959e54e514992d3  logs/043-check.log
git -C tui rev-list --parents --reverse 998bf121e7b83aeca6ed9c84618ccc632760dc82..HEAD
11:32  7 users, load averages: 1.02 1.26 1.37
Exit status 0
fab71452747b1ecb0a62d3ba922e380b11e388ee48e4f8d1281e708677e03cab  logs/044-check.log
git -C tui stash list
11:32  7 users, load averages: 1.02 1.26 1.37
Exit status 0
88252a844c6d347d22e72786c09e92de2308d07f7a3a70f4f75d9485d4ce0482  logs/045-check.log
test ! -e tui/docs/verification/phase-3b-m6-correction-build-log.md
11:32  7 users, load averages: 1.02 1.26 1.37
Exit status 0
3c2d707f59cabd444a6e526ee9212a7b7220572f8466116a3f6cc17b1986b608  logs/046-check.log
find tui/test/phase3b -name 'm6-*' ! -name '*.test.ts' -print | sort
11:32  7 users, load averages: 1.02 1.26 1.37
Exit status 0
0a5aff24eb28f815cf72a2e3c5f00c9040e44bf6c4ac03844fc5c41acef173b1  logs/047-check.log
ls -A logs pr
11:32  7 users, load averages: 1.02 1.26 1.37
Exit status 0
c03f2d2b59230b3223a098c99f0fbf6b77294a4dc299101f94a132d120491e7c  logs/048-check.log
(cd m6 && shasum -a 256 -c SHA256.txt)
11:32  7 users, load averages: 1.02 1.26 1.37
Exit status 0
297ae228cb2366a2bdb561c75e1accbbf2a8b640b5a5bb286196f249e91d715a  logs/049-check.log
ls -A m6
11:32  7 users, load averages: 1.02 1.26 1.37
Exit status 0
a54f4eeb67cd33a5b6b9208f3b47f7c54d9f208cc8caa61e617495d362817811  logs/050-check.log
cat m6/SHA256.txt
11:32  7 users, load averages: 1.02 1.26 1.37
Exit status 0
150d8506a184a839a1616dcd4f8a979d874ffb34189844cc884aead9a8188387  logs/051-authority.log
perl -0777 -ne 's/.*?\nAUTHORITY\n//s; s/\nThe acts decide.*//s; while (m{((?:docs/[\w./-]+|DEC-[\w.-]+|AGENTS)\.md), (?:SHA-256 )?([a-f0-9]{64})}g) { my ($p,$h
11:32  7 users, load averages: 1.25 1.31 1.39
Exit status 0
a1029e459242e3258bb1e5f2f999e72a645788f760ea0d506554b6b49a565ef5  logs/052-read.log
head -13 prompt/SHA256.txt | while read -r pin p; do
11:32  7 users, load averages: 1.45 1.34 1.40
Exit status 0
8b38f944708d33ade3cd3f7a6e3e219c5604d83a3e1f54acf41e8530aeb4037c  logs/053-read.log
grep -E '^[a-f0-9]{64}  ' logs/051-authority.log | while read -r pin p; do
11:32  7 users, load averages: 1.45 1.34 1.40
Exit status 0
87f1a4e11a247920e70dc7186695c1c1298432a71e5b3c14aa694df6c234dce0  logs/054-read.log
sed -n '14p' prompt/SHA256.txt | while read -r pin p; do
11:32  7 users, load averages: 1.45 1.34 1.40
Exit status 0
748e9fa1552148a01a81df15d9253f664be8779b7c74ef679e7089460dee11f6  logs/055-read.log
cat m6/SHA256.txt | while read -r pin p; do
11:32  7 users, load averages: 1.45 1.34 1.40
Mon Dec 14 01:17:27 UTC 2026
Mon Dec 14 01:24:12 UTC 2026
Sat Dec 12 16:53:23 UTC 2026
Sat Dec 12 17:00:11 UTC 2026
Sun Dec 13 23:58:10 UTC 2026
Mon Dec 14 00:04:51 UTC 2026
Mon Dec 14 01:17:27 UTC 2026
Mon Dec 14 01:24:12 UTC 2026
Exit status 0
ff701695343b87cb027c946dc4d758026d5102f3e9b5d21b3d26973f23a5fb2c  logs/056-lines.log
while read -r p ranges; do
11:32  7 users, load averages: 1.54 1.37 1.41
Exit status 0
d26bbc223538747dc34c49d456330de784a102af1f3c4c62a6edf92e32378a55  logs/057-inspect.log
git -C tui grep -nE 'runBoundedProbe|/attestation|claude_code_version|runAsyncPreflight|runPreflight\(' HEAD -- '*.ts' '*.tsx'
11:32  7 users, load averages: 1.53 1.38 1.41
Exit status 0
95ce2daab8deccba884555aff0d546adc99dfc6959e5272611fade3cc06a25c1  logs/058-inspect.log
git -C tui grep -nEi 'setTimeout|setInterval|requestAnimationFrame|clearTimeout|clearInterval|(import|from|require).*(spinner|animate|marquee)' HEAD -- 'apps/ma
11:32  7 users, load averages: 1.53 1.38 1.41
Exit status 1
9f1d3a7215d31b93037b7de3c67ad697fb0b9541f310943d8e5e4ba7567db334  logs/059-inspect.log
uname -sm
11:32  7 users, load averages: 1.53 1.38 1.41
Exit status 0
b33af4e3a2299fef2ab5178528fe1498a0cbf0e884602fcba64e629efa2fa8d2  logs/060-inspect.log
sw_vers -productVersion
11:32  7 users, load averages: 1.53 1.38 1.41
Exit status 0
e880f75c2eee909d9e18603c73ef8dec3f833d1da8a099c82914a1ea64a9f135  logs/061-inspect.log
sw_vers -buildVersion
11:32  7 users, load averages: 1.53 1.38 1.41
Exit status 0
d2849a9d5bff1a6324e68df69e6fd4aa286efc680cf5bbb603a255f7d1447d56  logs/062-inspect.log
node --version
11:32  7 users, load averages: 1.53 1.38 1.41
Exit status 0
c20723c34ec00defe6b5e7cce9059cd8db16029061426b215f2e7b58238a1278  logs/063-inspect.log
git -C tui show HEAD:AGENTS.md
11:32  7 users, load averages: 1.53 1.38 1.41
Exit status 0
41d6db81aa676ce2ccbe668c369d5e08f214daf907c34b5bcf3e096a2301698d  logs/064-trace.log
git -C tui grep -nE 'runPurePreflight|executeProbe|\.probe\(|^test\(|^ *it\(|process.exit|isTTY|setInterval|identity probe' HEAD -- 'test/phase3b/*.ts' 'test/ph
11:32  7 users, load averages: 1.41 1.35 1.40
Exit status 0
af213d3d5cc87e906f248e5ea4798edc420d9c0dd4af6e96bb0afa87d8186eb3  logs/065-trace.log
git -C tui grep -nE 'runPurePreflight|probe:|stand-in|runtime-harness|/scenarios|/child-end|/transport|/m4-runtime|finish\(|executeProbe|unbridged' HEAD -- '*.t
11:33  7 users, load averages: 1.19 1.31 1.38
Exit status 0
912130095ffb375e98fa51d882e767dc356dea0e7bbe84b43bb1a0b3a0c0150d  logs/066-before.log
git -C tui show HEAD:test/phase3b/unbridged-stand-in.ts && git -C tui show HEAD:test/phase3a/fixture-adapters.ts | sed -n '25,58p' && git -C tui show HEAD:test/
11:33  7 users, load averages: 1.10 1.29 1.37
Exit status 0
e60cb457f67abd07441d4c842aca1a378f0a9b1fb1ad140551151c9f7df3ef16  logs/067-runtime.log
cd tui || exit 1
11:39  up 9 days, 14:36, 7 users, load averages: 1.51 1.44 1.40
Tue Dec 15 16:39:41 UTC 2026
Tue Dec 15 16:39:41 UTC 2026
Exit status 0
cc81a9f31cbc824828ac5e8786f0355c9010de69e246ca1bb626f5189683725e  logs/068-install.log
cd tui || exit 1
11:39  up 9 days, 14:36, 7 users, load averages: 1.51 1.44 1.40
Tue Dec 15 16:39:43 UTC 2026
Tue Dec 15 16:39:44 UTC 2026
Exit status 0
d0670c6f5f4242f9cd53bec3dee861b9c70a7e196847a1405f1a668e015a0a5b  logs/069-install-check.log
shasum -a 256 tui/bun.lock && git -C tui status --porcelain && git -C tui diff --summary
11:39  7 users, load averages: 1.47 1.43 1.40
Exit status 0
df55fd81c01259ecac64e0fdafe3d4970662264da60fbb4d7e71ed3b83a378f7  logs/070-mode.log
git -C tui checkout -- packages/founder-act/src/main.ts && git -C tui status --porcelain
11:39  7 users, load averages: 1.51 1.44 1.40
Exit status 0
234fe3610070b1681e9d0e5cf6cdb06e9280bf6165990fa446800624b60013b5  logs/071-tsc.log
cd tui || exit 1
11:40  up 9 days, 14:37, 7 users, load averages: 1.61 1.46 1.41
Tue Dec 15 16:40:20 UTC 2026
Tue Dec 15 16:40:23 UTC 2026
Exit status 0
bf679056121ede13258da996debb4c343d57a19cc61704f84ca0107a366e0ef7  logs/072-runtime.log
cd tui || exit 1
11:40  up 9 days, 14:37, 7 users, load averages: 1.61 1.46 1.41
Tue Dec 15 16:40:24 UTC 2026
Tue Dec 15 16:40:24 UTC 2026
Exit status 0
259fc7389ed47dfe9142dafcc00ac308979b0c47b5903443d68be21f5a390889  logs/073-wait.log
uptime every 30 seconds until load below 2 for up to 20 minutes
11:40  up 9 days, 14:37, 7 users, load averages: 1.64 1.47 1.42
Exit status 0
222fba0d507bca0fda7264fc1441e058b46d5753759377742b4d161d7a26b5d3  logs/074-baseline.log
cd tui || exit 1
11:40  up 9 days, 14:37, 7 users, load averages: 1.64 1.47 1.42
Tue Dec 15 16:40:25 UTC 2026
Tue Dec 15 16:47:08 UTC 2026
Exit status 0
6bb0b562552370036ddb6d4a0f4a2c1e0e99f598558b42d61eec3d04e43f5000  logs/075-baseline.log
awk '/\.test\.tsx?:$/{file=$0;sub(/:$/,"",file);files[file]=1} /^\((pass|fail|skip|todo)\) /{sub(/ \[[0-9.]+(ms|s)\]$/,""); print file "\t" $0; count++; if($1!=
11:47  7 users, load averages: 1.67 1.49 1.44
Exit status 0
4c3ea423c1ee8ab02a8ec82b8264ce78d7421ffa65c9e43eb1a6c7950c7896e6  logs/076-baseline.log
git -C tui status --porcelain && shasum -a 256 tui/bun.lock && mktemp -d /private/tmp/m6-c1.XXXXXXXX
11:47  7 users, load averages: 1.67 1.49 1.44
Exit status 0
03b91f97c2901eafc76a2ee56a7c03f939837dda5217e6a831087c5110c8ad77  logs/077-baseline.log
git -C tui show HEAD:test/phase3b/m6-iterator-observation.ts && git -C tui show HEAD:test/phase3b/m6-process.ts && git -C tui show HEAD:test/phase3b/m6-start-in
11:47  7 users, load averages: 1.67 1.49 1.44
Exit status 0
de735529204e5844daa607b0ea317f8a964152964311966600dc571f79646830  logs/078-baseline.log
grep -E 'B22|B23' logs/053-read.log | head -12
11:47  7 users, load averages: 1.67 1.49 1.44
Exit status 141
bf77092d8c7ec9457d88171095883ea101c43f89f2f8813d66dee3f43c21daab  logs/079-design.log
grep -A14 -E '^### R[23], B2' logs/053-read.log && git -C tui show HEAD:test/phase3b/m6-termination-observation.ts | sed -n '1,65p' && git -C tui show HEAD:pack
11:47  7 users, load averages: 1.49 1.46 1.43
Exit status 0
e3d08a7ef4ebf7bb9b7cdbf462bb9c6a4326206f3f825c50bd2c181168de75a6  logs/080-helpers.log
git -C tui show HEAD:packages/supervisor/src/build.ts | sed -n '564,584p' && git -C tui show HEAD:test/phase3b/h3-fixture.ts | sed -n '1,65p' && git -C tui show
11:47  7 users, load averages: 1.45 1.45 1.43
Exit status 0
562745b96e2df21eecde36a6c901f360c6bcf936bd6251dcfe55e0d8d92c6c80  logs/081-rulings.log
Record four resume messages with the Halt 2 substitution and split at signatures
11:48  7 users, load averages: 1.72 1.54 1.46
Exit status 0
0c7d0ddf994925f6859287bcef849ac265866c46662048253196d9f4f1364005  logs/082-index.log
D=/private/tmp/m6-c1.IlmDVUvi
  awk 'NR==1{print substr($0,1,160)} /load averages:/ && !seen++{print} / UTC 2026$/{print} /^Exit status /{s=$0} END{print s}' "$f"
Exit status 0
8164dbd0690956796ca50acffa435c49b7a8a7e257a071eb3d1a0244b1fe3246  logs/083-opening.log
	{
11:49  7 users, load averages: 1.89 1.62 1.50
Tue Dec 15 16:49:08 UTC 2026
Tue Dec 15 16:49:09 UTC 2026
Exit status 0
210b67a9b9019ff5c7bd5c8f5e1f9983d1f5ff1fe4d3319231d0cf059df01d84  logs/084-message.log
	cat > "$D/check" <<'CHECK'
11:49  7 users, load averages: 1.63 1.57 1.48
Tue Dec 15 16:49:23 UTC 2026
Tue Dec 15 16:49:23 UTC 2026
Exit status 0
b5e428f8ad9e7ca2a4b9ef822d28500f95a08d0bb14671804f79d8bec26742f1  logs/085-commit.log
msg=/private/tmp/m6-c1.IlmDVUvi/open 	git -C tui commit -F "$msg" && git -C tui show -s --format='%H %P %an %ae %cn %ce%n%B' HEAD && git -C tui status --porcela
11:49  7 users, load averages: 1.58 1.56 1.48
Tue Dec 15 16:49:27 UTC 2026
Tue Dec 15 16:49:27 UTC 2026
Exit status 0
3e53896b08e79ddd920101edd1b00b380b6f2e805a4bbae6faedb904df6769bf  logs/086-probe.log
	cd tui
11:50  7 users, load averages: 2.14 1.72 1.54
Tue Dec 15 16:50:03 UTC 2026
Tue Dec 15 16:50:03 UTC 2026
Exit status 0
0b642410680f5e6dcfdf5bbf90616c4f876fbcf40c72874afe8308bd9904d67a  logs/087-runtime.log
cd tui || exit 1
11:51  up 9 days, 14:48, 7 users, load averages: 1.44 1.63 1.53
Tue Dec 15 16:51:55 UTC 2026
Tue Dec 15 16:51:55 UTC 2026
Exit status 0
288eaee746a3cf83575b859aaaa852022dbaf047e67cd23f614e45e312954bbb  logs/088-tsc.log
cd tui || exit 1
11:51  up 9 days, 14:48, 7 users, load averages: 1.44 1.63 1.53
Tue Dec 15 16:51:56 UTC 2026
Tue Dec 15 16:51:59 UTC 2026
Exit status 0
cdf22d9b6ae7a40058ede91fac9cc1f5b6cbec6902a5e7cac630a7db516b8632  logs/089-wait.log
uptime every 30 seconds until below 2
11:52  up 9 days, 14:48, 7 users, load averages: 1.64 1.67 1.54
Exit status 0
0f9f0a7816cac9a2bbd0172460ff8ff5e3e544d69402a092f8c471389d79bfb0  logs/090-c1.log
cd tui || exit 1
11:52  up 9 days, 14:48, 7 users, load averages: 1.64 1.67 1.54
Tue Dec 15 16:52:00 UTC 2026
Tue Dec 15 16:52:15 UTC 2026
Exit status 1
b00896166b3f83c1925054a940dc1d106757f39c089f485eef83467ce3280773  logs/091-wait.log
uptime every 30 seconds until below 2
11:56  up 9 days, 14:53, 7 users, load averages: 1.48 1.58 1.53
Exit status 0
75f2d0516328b7bb6ef265206fa1bb61972eabf510e416484e914b50b80e4e34  logs/093-repeat.log
cd tui || exit 1
11:56  up 9 days, 14:53, 7 users, load averages: 1.48 1.58 1.53
Tue Dec 15 16:56:24 UTC 2026
Tue Dec 15 16:56:25 UTC 2026
Tue Dec 15 16:56:25 UTC 2026
Tue Dec 15 16:56:25 UTC 2026
Tue Dec 15 16:56:26 UTC 2026
Tue Dec 15 16:56:26 UTC 2026
Tue Dec 15 16:56:26 UTC 2026
Tue Dec 15 16:56:26 UTC 2026
Tue Dec 15 16:56:27 UTC 2026
Tue Dec 15 16:56:27 UTC 2026
Tue Dec 15 16:56:27 UTC 2026
Tue Dec 15 16:56:27 UTC 2026
Tue Dec 15 16:56:28 UTC 2026
Tue Dec 15 16:56:28 UTC 2026
Tue Dec 15 16:56:28 UTC 2026
Tue Dec 15 16:56:28 UTC 2026
Tue Dec 15 16:56:29 UTC 2026
Tue Dec 15 16:56:29 UTC 2026
Tue Dec 15 16:56:29 UTC 2026
Tue Dec 15 16:56:29 UTC 2026
Tue Dec 15 16:56:30 UTC 2026
Tue Dec 15 16:56:30 UTC 2026
Tue Dec 15 16:56:30 UTC 2026
Tue Dec 15 16:56:30 UTC 2026
Tue Dec 15 16:56:31 UTC 2026
Tue Dec 15 16:56:31 UTC 2026
Tue Dec 15 16:56:31 UTC 2026
Tue Dec 15 16:56:31 UTC 2026
Tue Dec 15 16:56:32 UTC 2026
Tue Dec 15 16:56:32 UTC 2026
Tue Dec 15 16:56:32 UTC 2026
Tue Dec 15 16:56:32 UTC 2026
Tue Dec 15 16:56:33 UTC 2026
Tue Dec 15 16:56:33 UTC 2026
Tue Dec 15 16:56:34 UTC 2026
Tue Dec 15 16:56:34 UTC 2026
Tue Dec 15 16:56:34 UTC 2026
Tue Dec 15 16:56:34 UTC 2026
Tue Dec 15 16:56:35 UTC 2026
Tue Dec 15 16:56:35 UTC 2026
Tue Dec 15 16:56:35 UTC 2026
Tue Dec 15 16:56:35 UTC 2026
Exit status 0
6c91f41d89eb56f36e4203dc56d814c948e44382354efb5cceb5d75bd2cb0eac  logs/094-diagnose.log
	grep -E '^\(fail\)|^\+ +[0-9]+,|^ +at .*test.ts:' logs/093-repeat.log | sort | uniq -c
11:56  7 users, load averages: 1.81 1.65 1.56
Tue Dec 15 16:56:40 UTC 2026
Tue Dec 15 16:56:40 UTC 2026
Exit status 0
7a728e1a4dd4aa356d573562d86358f105b21e15d643c993b45eef97208a08af  logs/095-clock.log
	p=tui/packages/supervisor/test/m6-identity.test.ts
11:56  7 users, load averages: 1.84 1.66 1.56
Tue Dec 15 16:56:50 UTC 2026
Tue Dec 15 16:56:50 UTC 2026
Exit status 0
ebf28a62762a09305fdbe5527521df45452dd68798caa5b88bdbe92d236d221f  logs/096-wait.log
uptime every 30 seconds until below 2
12:06  up 9 days, 15:03, 7 users, load averages: 1.16 1.35 1.44
Exit status 0
3a5349885e2691881d27eb7e6ea0cc20148371643bd0965370e06e07303e96c3  logs/098-repeat.log
cd tui || exit 1
12:06  up 9 days, 15:03, 7 users, load averages: 1.16 1.35 1.44
Tue Dec 15 17:06:48 UTC 2026
Tue Dec 15 17:06:48 UTC 2026
Tue Dec 15 17:06:49 UTC 2026
Tue Dec 15 17:06:49 UTC 2026
Tue Dec 15 17:06:49 UTC 2026
Tue Dec 15 17:06:49 UTC 2026
Tue Dec 15 17:06:50 UTC 2026
Tue Dec 15 17:06:50 UTC 2026
Tue Dec 15 17:06:51 UTC 2026
Tue Dec 15 17:06:51 UTC 2026
Tue Dec 15 17:06:51 UTC 2026
Tue Dec 15 17:06:51 UTC 2026
Tue Dec 15 17:06:52 UTC 2026
Tue Dec 15 17:06:52 UTC 2026
Tue Dec 15 17:06:52 UTC 2026
Tue Dec 15 17:06:52 UTC 2026
Tue Dec 15 17:06:53 UTC 2026
Tue Dec 15 17:06:53 UTC 2026
Tue Dec 15 17:06:53 UTC 2026
Tue Dec 15 17:06:53 UTC 2026
Tue Dec 15 17:06:54 UTC 2026
Tue Dec 15 17:06:54 UTC 2026
Tue Dec 15 17:06:54 UTC 2026
Tue Dec 15 17:06:54 UTC 2026
Tue Dec 15 17:06:55 UTC 2026
Tue Dec 15 17:06:55 UTC 2026
Tue Dec 15 17:06:55 UTC 2026
Tue Dec 15 17:06:55 UTC 2026
Tue Dec 15 17:06:56 UTC 2026
Tue Dec 15 17:06:56 UTC 2026
Tue Dec 15 17:06:57 UTC 2026
Tue Dec 15 17:06:57 UTC 2026
Tue Dec 15 17:06:57 UTC 2026
Tue Dec 15 17:06:57 UTC 2026
Tue Dec 15 17:06:58 UTC 2026
Tue Dec 15 17:06:58 UTC 2026
Tue Dec 15 17:06:58 UTC 2026
Tue Dec 15 17:06:58 UTC 2026
Tue Dec 15 17:06:59 UTC 2026
Tue Dec 15 17:06:59 UTC 2026
Tue Dec 15 17:06:59 UTC 2026
Tue Dec 15 17:06:59 UTC 2026
Tue Dec 15 17:07:00 UTC 2026
Tue Dec 15 17:07:00 UTC 2026
Tue Dec 15 17:07:00 UTC 2026
Tue Dec 15 17:07:00 UTC 2026
Tue Dec 15 17:07:01 UTC 2026
Tue Dec 15 17:07:01 UTC 2026
Tue Dec 15 17:07:01 UTC 2026
Tue Dec 15 17:07:01 UTC 2026
Tue Dec 15 17:07:02 UTC 2026
Tue Dec 15 17:07:02 UTC 2026
Tue Dec 15 17:07:02 UTC 2026
Tue Dec 15 17:07:02 UTC 2026
Tue Dec 15 17:07:03 UTC 2026
Tue Dec 15 17:07:03 UTC 2026
Tue Dec 15 17:07:03 UTC 2026
Tue Dec 15 17:07:03 UTC 2026
Tue Dec 15 17:07:04 UTC 2026
Tue Dec 15 17:07:04 UTC 2026
Tue Dec 15 17:07:04 UTC 2026
Tue Dec 15 17:07:04 UTC 2026
Tue Dec 15 17:07:05 UTC 2026
Tue Dec 15 17:07:05 UTC 2026
Tue Dec 15 17:07:05 UTC 2026
Tue Dec 15 17:07:05 UTC 2026
Tue Dec 15 17:07:06 UTC 2026
Tue Dec 15 17:07:06 UTC 2026
Tue Dec 15 17:07:06 UTC 2026
Tue Dec 15 17:07:06 UTC 2026
Tue Dec 15 17:07:07 UTC 2026
Tue Dec 15 17:07:07 UTC 2026
Tue Dec 15 17:07:08 UTC 2026
Tue Dec 15 17:07:08 UTC 2026
Tue Dec 15 17:07:08 UTC 2026
Tue Dec 15 17:07:08 UTC 2026
Tue Dec 15 17:07:09 UTC 2026
Tue Dec 15 17:07:09 UTC 2026
Tue Dec 15 17:07:09 UTC 2026
Tue Dec 15 17:07:09 UTC 2026
Tue Dec 15 17:07:10 UTC 2026
Tue Dec 15 17:07:10 UTC 2026
Tue Dec 15 17:07:10 UTC 2026
Tue Dec 15 17:07:10 UTC 2026
Tue Dec 15 17:07:11 UTC 2026
Tue Dec 15 17:07:11 UTC 2026
Tue Dec 15 17:07:11 UTC 2026
Tue Dec 15 17:07:11 UTC 2026
Tue Dec 15 17:07:12 UTC 2026
Tue Dec 15 17:07:12 UTC 2026
Tue Dec 15 17:07:12 UTC 2026
Tue Dec 15 17:07:12 UTC 2026
Tue Dec 15 17:07:13 UTC 2026
Tue Dec 15 17:07:13 UTC 2026
Tue Dec 15 17:07:13 UTC 2026
Tue Dec 15 17:07:13 UTC 2026
Tue Dec 15 17:07:14 UTC 2026
Tue Dec 15 17:07:14 UTC 2026
Tue Dec 15 17:07:14 UTC 2026
Tue Dec 15 17:07:14 UTC 2026
Tue Dec 15 17:07:15 UTC 2026
Tue Dec 15 17:07:15 UTC 2026
Exit status 0
69ad8d9a5c0098d25f92a61c528bd48743c515479a18073d15977a5a54cfcfe5  logs/099-message.log
	git -C tui add packages/supervisor/src/attestation.ts packages/supervisor/test/{attestation,madv-probes,m6-identity}.test.ts
12:07  7 users, load averages: 1.45 1.41 1.45
Tue Dec 15 17:07:21 UTC 2026
Tue Dec 15 17:07:21 UTC 2026
Exit status 0
50bc19a0c94ac3c66dff1560dcf6abfe8779014e0631baf55bf3062ffbe4e2eb  logs/100-commit.log
msg=/private/tmp/m6-c1.IlmDVUvi/c1 	git -C tui commit -F "$msg" && git -C tui show -s --format='%H %P %an %ae %cn %ce%n%B' HEAD && git -C tui status --porcelain
12:07  7 users, load averages: 1.49 1.42 1.46
Tue Dec 15 17:07:25 UTC 2026
Tue Dec 15 17:07:25 UTC 2026
Exit status 0
9b69d667ee6e3e3b5ecfe3ca65e26aeb5da9c8117996f8da6e3397d94143285f  logs/101-1a.log
git -C tui diff --quiet HEAD -- packages/supervisor/src/attestation.ts && sed -i '' -e '103,104s/"overflow"/"overflow" | "identity"/' -e '133a\
12:07  7 users, load averages: 1.59 1.45 1.47
Tue Dec 15 17:07:57 UTC 2026
Tue Dec 15 17:07:57 UTC 2026
Exit status 0
12bbb9f15c2f54ac4dac7e4dcf9ded5245e5370f73526db03c63493128a89e1a  logs/102-1a-runtime.log
cd tui || exit 1
12:15  up 9 days, 15:11, 7 users, load averages: 1.69 1.61 1.53
Tue Dec 15 17:15:01 UTC 2026
Tue Dec 15 17:15:01 UTC 2026
Exit status 0
cdab76745993b010d4f1f88e30d3dad31a1e219d8829f5269c729012c42d9157  logs/103-wait.log
uptime every 30 seconds until below 2
12:15  up 9 days, 15:11, 7 users, load averages: 1.63 1.60 1.52
Exit status 0
cf0109fe725ccaaf9006585c8f7363659284de7e421d457eb8dc5aa3b9074b62  logs/104-1a-test.log
cd tui || exit 1
12:15  up 9 days, 15:11, 7 users, load averages: 1.63 1.60 1.52
Tue Dec 15 17:15:03 UTC 2026
Tue Dec 15 17:15:04 UTC 2026
Exit status 1
f54b3a0c3d2f830a63bf4a7383e260f007cfbcae38d61a37524f49367108526e  logs/105-1a-restore.log
git -C tui restore -- packages/supervisor/src/attestation.ts && git -C tui status --porcelain -- packages/supervisor/src/attestation.ts && git -C tui show HEAD:
12:15  7 users, load averages: 1.63 1.60 1.52
Tue Dec 15 17:15:04 UTC 2026
Tue Dec 15 17:15:04 UTC 2026
Exit status 0
7b98761f690fbfe703d035da9dc34ebf25e25878ec82000cbe12a03ec0ef3d44  logs/106-1b.log
git -C tui diff --quiet HEAD -- packages/supervisor/src/attestation.ts && sed -i '' '91s/madv || request.kind === "identity"/madv/' tui/packages/supervisor/src/
12:15  7 users, load averages: 1.63 1.60 1.52
Tue Dec 15 17:15:04 UTC 2026
Tue Dec 15 17:15:04 UTC 2026
Exit status 0
212f43e60e1c4c959a4131fadb91c9f84d2801d57d5c697ca0a07853c7a7298e  logs/107-1b-runtime.log
cd tui || exit 1
12:15  up 9 days, 15:11, 7 users, load averages: 1.63 1.60 1.52
Tue Dec 15 17:15:06 UTC 2026
Tue Dec 15 17:15:06 UTC 2026
Exit status 0
b2beb56ffa7a6ab41bc25c934479ad042c156053dc08916476e93c10cb0d1f69  logs/108-wait.log
uptime every 30 seconds until below 2
12:15  up 9 days, 15:11, 7 users, load averages: 1.66 1.60 1.53
Exit status 0
7635131eeb65678397066999584f28a4b28d35340decfeada0f542cc8c7b1166  logs/109-1b-test.log
cd tui || exit 1
12:15  up 9 days, 15:11, 7 users, load averages: 1.66 1.60 1.53
Tue Dec 15 17:15:08 UTC 2026
Tue Dec 15 17:15:09 UTC 2026
Exit status 1
3222d0c57a8c017d398c58960d36a2e91a19240a55751a5bb0da7a1c712dc6be  logs/110-1b-restore.log
git -C tui restore -- packages/supervisor/src/attestation.ts && git -C tui status --porcelain -- packages/supervisor/src/attestation.ts && git -C tui show HEAD:
12:15  7 users, load averages: 1.66 1.60 1.53
Tue Dec 15 17:15:09 UTC 2026
Tue Dec 15 17:15:09 UTC 2026
Exit status 0
847ab1541a63867559476e22b4b14aaa723dfaae0ba2bbcdafd8eb752a66d0a4  logs/111-1c.log
git -C tui diff --quiet HEAD -- packages/supervisor/src/attestation.ts && sed -i '' '91s/=.*/= 30_000;/' tui/packages/supervisor/src/attestation.ts && git -C tu
12:15  7 users, load averages: 1.66 1.60 1.53
Tue Dec 15 17:15:09 UTC 2026
Tue Dec 15 17:15:09 UTC 2026
Exit status 0
6889a4a56cfb67a5e24f932d35ac3b0b26f50f177078f84d69c19fc5921aa80b  logs/112-1c-runtime.log
cd tui || exit 1
12:15  up 9 days, 15:11, 7 users, load averages: 1.66 1.60 1.53
Tue Dec 15 17:15:10 UTC 2026
Tue Dec 15 17:15:10 UTC 2026
Exit status 0
3069ae0cbba0a307186f084c2566ae8999f54e89c765899ef999b50e5dbc6793  logs/113-wait.log
uptime every 30 seconds until below 2
12:15  up 9 days, 15:11, 7 users, load averages: 1.53 1.58 1.52
Exit status 0
575270e2d31e48a0e1366e2bb4a509af22f26e73f2e71efbb0f85c4410807101  logs/114-1c-test.log
cd tui || exit 1
12:15  up 9 days, 15:11, 7 users, load averages: 1.53 1.58 1.52
Tue Dec 15 17:15:12 UTC 2026
Tue Dec 15 17:15:13 UTC 2026
Exit status 1
3069ae0cbba0a307186f084c2566ae8999f54e89c765899ef999b50e5dbc6793  logs/115-wait.log
uptime every 30 seconds until below 2
12:15  up 9 days, 15:11, 7 users, load averages: 1.53 1.58 1.52
Exit status 0
c5faea77bf2378687d85c69110a613924492eaac404024417c4a65925e7e8f11  logs/116-1c-preflight.log
cd tui || exit 1
12:15  up 9 days, 15:11, 7 users, load averages: 1.53 1.58 1.52
Tue Dec 15 17:15:14 UTC 2026
Tue Dec 15 17:15:53 UTC 2026
Exit status 1
ce56dc2d54b7cb1cedb28c77ffc0b163e372032d9f70cbcb7b477fe7b0e8a6c0  logs/117-1c-restore.log
git -C tui restore -- packages/supervisor/src/attestation.ts && git -C tui status --porcelain -- packages/supervisor/src/attestation.ts && git -C tui show HEAD:
12:15  7 users, load averages: 1.28 1.50 1.49
Tue Dec 15 17:15:53 UTC 2026
Tue Dec 15 17:15:53 UTC 2026
Exit status 0
92d2e4136fd62a769a5ebb3c6f06ee650a791ddd444a0b4fcd9523f931f3160b  logs/118-1d.log
git -C tui diff --quiet HEAD -- packages/supervisor/src/attestation.ts && sed -i '' -e 's/const clean =/let clean =/' -e '/await deadline(reaped, end);/,+1{ /}/
12:15  7 users, load averages: 1.28 1.50 1.49
Tue Dec 15 17:15:53 UTC 2026
Tue Dec 15 17:15:53 UTC 2026
Exit status 0
a4995fd132c779c4575fe41754927285e9f8cf822a92f9167bb6241675e43b60  logs/119-1d-runtime.log
cd tui || exit 1
12:17  up 9 days, 15:14, 7 users, load averages: 1.41 1.52 1.50
Tue Dec 15 17:17:35 UTC 2026
Tue Dec 15 17:17:35 UTC 2026
Exit status 0
d663412225ccda74f0e967fdb9e1d728f17f70bd73ede7897bc936c1ffe22616  logs/120-wait.log
uptime every 30 seconds until below 2
12:17  up 9 days, 15:14, 7 users, load averages: 1.41 1.52 1.50
Exit status 0
92d2cd54d2238fe696d3b0ad7525b0f92c988fb3792b7b72b4ab4be6d3644d47  logs/121-1d-test.log
cd tui || exit 1
12:17  up 9 days, 15:14, 7 users, load averages: 1.41 1.52 1.50
Tue Dec 15 17:17:37 UTC 2026
Tue Dec 15 17:17:38 UTC 2026
Exit status 1
09025c41165014fcd6ebcdf7ffbd87d7d3b8609a87ade097bc809b7daa0deb14  logs/122-1d-restore.log
git -C tui restore -- packages/supervisor/src/attestation.ts && git -C tui status --porcelain -- packages/supervisor/src/attestation.ts && git -C tui show HEAD:
12:17  7 users, load averages: 1.41 1.52 1.50
Tue Dec 15 17:17:38 UTC 2026
Tue Dec 15 17:17:38 UTC 2026
Exit status 0
26c98b009f434eff40d7c8684413412a52506f60b691351a2566ac03a2984d11  logs/123-1e.log
git -C tui diff --quiet HEAD -- packages/supervisor/src/attestation.ts && sed -i '' 's/exitCode !== 0 || signal/(exitCode !== 0 \&\& (madv || request.kind !== "
12:17  7 users, load averages: 1.41 1.52 1.50
Tue Dec 15 17:17:38 UTC 2026
Tue Dec 15 17:17:38 UTC 2026
Exit status 0
bd87611613e4f67982088065b2c6c3ccd1934c6e6aba59db985d24d5680d4500  logs/124-1e-runtime.log
cd tui || exit 1
12:17  up 9 days, 15:14, 7 users, load averages: 1.38 1.51 1.49
Tue Dec 15 17:17:39 UTC 2026
Tue Dec 15 17:17:39 UTC 2026
Exit status 0
954c0234188a3e55eaceaad4f74ad23540b6b924e828f8a90f542b01bfa2079c  logs/125-wait.log
uptime every 30 seconds until below 2
12:17  up 9 days, 15:14, 7 users, load averages: 1.38 1.51 1.49
Exit status 0
e39df55198ff49ee316826deb83ebe30c587862746112379e7fbe47fd7757629  logs/126-1e-test.log
cd tui || exit 1
12:17  up 9 days, 15:14, 7 users, load averages: 1.38 1.51 1.49
Tue Dec 15 17:17:41 UTC 2026
Tue Dec 15 17:17:41 UTC 2026
Exit status 1
4df126332757b6e1d1dac4866a1e7e4b47f2d72e48096c5981db92c4aa97aa43  logs/127-1e-restore.log
git -C tui restore -- packages/supervisor/src/attestation.ts && git -C tui status --porcelain -- packages/supervisor/src/attestation.ts && git -C tui show HEAD:
12:17  7 users, load averages: 1.38 1.51 1.49
Tue Dec 15 17:17:41 UTC 2026
Tue Dec 15 17:17:41 UTC 2026
Exit status 0
f805bbdfaecdb3e285d4c3550b98372c6823acb1f30dc5366257bca2abb253e8  logs/128-start.log
	git -C tui grep -nE 'process|ambient|observeHostFacts|composeLiveSession' HEAD -- apps/madbridge/src/commands/start.ts
12:17  7 users, load averages: 1.27 1.48 1.48
Tue Dec 15 17:17:47 UTC 2026
Tue Dec 15 17:17:47 UTC 2026
Exit status 0
6ebfaea4d1a095215e8b63266b193954d3b6ba70f3bebb6ee456be39b78f8877  logs/129-findings.log
	cd tui/test/phase3b
12:18  7 users, load averages: 1.12 1.42 1.46
Tue Dec 15 17:18:35 UTC 2026
Tue Dec 15 17:18:35 UTC 2026
Exit status 0
fff7f367c1ef7f98f10e290aa971a13138d4a911f324a36be081fdbd5518b0ac  logs/130-tsc.log
cd tui || exit 1
12:20  up 9 days, 15:17, 7 users, load averages: 1.37 1.42 1.45
Tue Dec 15 17:20:26 UTC 2026
Tue Dec 15 17:20:28 UTC 2026
Exit status 0
e417026439162aa97b2421b2ebb44175724466e0947b72c808d83a736a579f8d  logs/131-runtime.log
cd tui || exit 1
12:20  up 9 days, 15:17, 7 users, load averages: 1.34 1.42 1.45
Tue Dec 15 17:20:31 UTC 2026
Tue Dec 15 17:20:31 UTC 2026
Exit status 0
ac17c2aed1710621456edbbb87bd7bf91443189bb8a8a93479ddb619f0134fd5  logs/132-wait.log
uptime every 30 seconds until below 2
12:21  up 9 days, 15:18, 7 users, load averages: 1.37 1.41 1.45
Exit status 0
fe4e8b2c565056f9c4f97f2c8acaff37a6f7190efdd4e072d1ad05f60687f753  logs/133-c2.log
cd tui || exit 1
12:21  up 9 days, 15:18, 7 users, load averages: 1.37 1.41 1.45
Tue Dec 15 17:21:22 UTC 2026
Tue Dec 15 17:21:27 UTC 2026
Exit status 0
48c4a988cef98c0e29cae21d909725dc52618970946b1e3952f00205b0781c7b  logs/134-message.log
	git -C tui add test/phase3b/{m6-correction.test,m6-return-child,m6-start-fixture}.ts
12:21  7 users, load averages: 1.37 1.41 1.44
Tue Dec 15 17:21:39 UTC 2026
Tue Dec 15 17:21:39 UTC 2026
Exit status 0
2225c1f93005d996e4897acd0b5667d8f20fc64d5ca83a59b84bafbbdb8361b3  logs/135-commit.log
msg=/private/tmp/m6-c1.IlmDVUvi/c2 	git -C tui commit -F "$msg" && git -C tui show -s --format='%H %P %an %ae %cn %ce%n%B' HEAD && git -C tui status --porcelain
12:21  7 users, load averages: 1.37 1.41 1.44
Tue Dec 15 17:21:39 UTC 2026
Tue Dec 15 17:21:39 UTC 2026
Exit status 0
4dc707a7f88cce58789b1c79bf278f227bef9aded4ce7bd15e8480d3f73cd048  logs/136-2.A.log
git -C tui diff --quiet HEAD -- apps/madbridge/src/tui/live/composition.ts && sed -i '' '77s/throw new AggregateError.*/throw failures[0];/' tui/apps/madbridge/
12:22  7 users, load averages: 1.27 1.38 1.43
Tue Dec 15 17:22:10 UTC 2026
Tue Dec 15 17:22:10 UTC 2026
Exit status 0
091b69787ab356ea80e93c56d4657e5e43b929a525e0be608490852cfa87109b  logs/137-2.A-runtime.log
cd tui || exit 1
12:23  up 9 days, 15:19, 7 users, load averages: 1.33 1.35 1.42
Tue Dec 15 17:23:12 UTC 2026
Tue Dec 15 17:23:12 UTC 2026
Exit status 0
238f67fe0b7bfc0607a78d87f66ba3d7c1314a70a9d4efd2747450db7deee7ec  logs/138-wait.log
uptime every 30 seconds until below 2
12:23  up 9 days, 15:19, 7 users, load averages: 1.33 1.35 1.42
Exit status 0
9c220bed4d3a9d03b57232aef718ae5e5c6ad27ceac734c1cd026243747e83c9  logs/139-2.A-m6-correction.log
cd tui || exit 1
12:23  up 9 days, 15:19, 7 users, load averages: 1.33 1.35 1.42
Tue Dec 15 17:23:14 UTC 2026
Tue Dec 15 17:23:20 UTC 2026
Exit status 1
c90055e4371d3dba55cd3ef2efd0c6b704a83a5f2848d3c6ac53784db761b59f  logs/140-2.A-restore.log
git -C tui restore -- apps/madbridge/src/tui/live/composition.ts && git -C tui status --porcelain -- apps/madbridge/src/tui/live/composition.ts && git -C tui sh
12:23  7 users, load averages: 1.46 1.38 1.42
Tue Dec 15 17:23:20 UTC 2026
Tue Dec 15 17:23:20 UTC 2026
Exit status 0
24f2dc1f1370d8e8833713c591988c760d1106e3f0b1d895a3f1f2fdcc9a9de3  logs/141-3.A.log
git -C tui diff --quiet HEAD -- packages/supervisor/src/build.ts && sed -i '' '606,607c\
12:23  7 users, load averages: 1.46 1.38 1.42
Tue Dec 15 17:23:20 UTC 2026
Tue Dec 15 17:23:20 UTC 2026
Exit status 0
d31d9ec2e445673229022c54a6142e851c63e43404a612c56f8f0f6012748a46  logs/142-3.A-runtime.log
cd tui || exit 1
12:26  up 9 days, 15:23, 7 users, load averages: 1.33 1.32 1.39
Tue Dec 15 17:26:32 UTC 2026
Tue Dec 15 17:26:32 UTC 2026
Exit status 0
0af4a433717a96f3d368c252aee1a6bd1a6a3e22e1283fcf3eb8c9d187680d82  logs/143-wait.log
uptime every 30 seconds until below 2
12:26  up 9 days, 15:23, 7 users, load averages: 1.33 1.32 1.39
Exit status 0
ed744b17af3f1cb37d9cdc1da869fdd81622db4445e9817c56fe55d1c1df26f8  logs/144-3.A-m6-correction.log
cd tui || exit 1
12:26  up 9 days, 15:23, 7 users, load averages: 1.33 1.32 1.39
Tue Dec 15 17:26:33 UTC 2026
Tue Dec 15 17:26:39 UTC 2026
Exit status 1
a794d3263e1ddb802b937d81ecc04a9f3ddf367338c1a78460e061e3cd942283  logs/145-3.A-restore.log
git -C tui restore -- packages/supervisor/src/build.ts && git -C tui status --porcelain -- packages/supervisor/src/build.ts && git -C tui show HEAD:packages/sup
12:26  7 users, load averages: 1.30 1.32 1.38
Tue Dec 15 17:26:39 UTC 2026
Tue Dec 15 17:26:39 UTC 2026
Exit status 0
e36d9128b6fcc4f7e855356b575a7077e3b424d85888d47c80b375857186b84d  logs/146-5.A.log
git -C tui diff --quiet HEAD -- packages/supervisor/src/build.ts && sed -i '' '621s/\.catch(() => {})//' tui/packages/supervisor/src/build.ts && git -C tui diff
12:26  7 users, load averages: 1.30 1.32 1.38
Tue Dec 15 17:26:39 UTC 2026
Tue Dec 15 17:26:39 UTC 2026
Exit status 0
5258daecf63a5b9a337ca3a3ed0f1f3242bb97303d7a735e9025c2b705946e40  logs/147-5.A-runtime.log
cd tui || exit 1
12:30  up 9 days, 15:27, 7 users, load averages: 1.34 1.36 1.39
Tue Dec 15 17:30:17 UTC 2026
Tue Dec 15 17:30:17 UTC 2026
Exit status 0
fbafb4d25ee35f37a353d786587fad6e2afadaa5e3f8f7c80be6dc97fe164537  logs/148-wait.log
uptime every 30 seconds until below 2
12:30  up 9 days, 15:27, 7 users, load averages: 1.31 1.36 1.39
Exit status 0
2ba17106f54b34e3ba2a2caee9c1eaddc309d1fe1a949a49c67b0c94cbdfc5d9  logs/149-5.A-m6-correction.log
cd tui || exit 1
12:30  up 9 days, 15:27, 7 users, load averages: 1.31 1.36 1.39
Tue Dec 15 17:30:18 UTC 2026
Tue Dec 15 17:30:24 UTC 2026
Exit status 1
6ba4f1c65c15a8e00a1eb66da7b81216822355a4170e562b63f1df8f88905c52  logs/150-5.A-restore.log
git -C tui restore -- packages/supervisor/src/build.ts && git -C tui status --porcelain -- packages/supervisor/src/build.ts && git -C tui show HEAD:packages/sup
12:30  7 users, load averages: 1.44 1.39 1.40
Tue Dec 15 17:30:24 UTC 2026
Tue Dec 15 17:30:24 UTC 2026
Exit status 0
0df974f48b3a0f0d9171139993e33df42c6879a083698704d36200f16605ff5a  logs/151-8.A.log
git -C tui diff --quiet HEAD -- apps/madbridge/src/commands/start.ts && sed -i '' '84s/ambient.MADV_STORAGE_DIR;/ambient.MADV_STORAGE_DIR ?? ambient.MADV_ALT_ST
12:30  7 users, load averages: 1.44 1.39 1.40
Tue Dec 15 17:30:24 UTC 2026
Tue Dec 15 17:30:24 UTC 2026
Exit status 0
d9e13e226c22fdf9a08c81221d2d070585db88e572b4384039279383f2de81ec  logs/152-8.A-runtime.log
cd tui || exit 1
12:39  up 9 days, 15:36, 7 users, load averages: 1.14 1.39 1.39
Tue Dec 15 17:39:46 UTC 2026
Tue Dec 15 17:39:47 UTC 2026
Exit status 0
d40a1c3417e869dd123c2d0a3967613474d7430282ed7bee800f2935b3938bb1  logs/153-wait.log
uptime every 30 seconds until below 2
12:39  up 9 days, 15:36, 7 users, load averages: 1.14 1.39 1.39
Exit status 0
e026cdf901ee5570672a9c6cdb8b2013eb66ddc0d6d455a275847d951c1687cb  logs/154-8.A-m6-correction.log
cd tui || exit 1
12:39  up 9 days, 15:36, 7 users, load averages: 1.14 1.39 1.39
Tue Dec 15 17:39:47 UTC 2026
Tue Dec 15 17:39:53 UTC 2026
Exit status 1
eb4cb2833c019e8f8d26c769e988877a2afa601546a3311b14544103c408cea2  logs/155-8.A-restore.log
git -C tui restore -- apps/madbridge/src/commands/start.ts && git -C tui status --porcelain -- apps/madbridge/src/commands/start.ts && git -C tui show HEAD:apps
12:39  7 users, load averages: 1.13 1.39 1.39
Tue Dec 15 17:39:53 UTC 2026
Tue Dec 15 17:39:53 UTC 2026
Exit status 0
2d765880a4328c946b25221da709081cd726ea9c1e3d0863ae48f7ca1fb3289e  logs/156-9.A.log
git -C tui diff --quiet HEAD -- apps/madbridge/src/commands/host-facts.ts && sed -i '' '46c\
12:39  7 users, load averages: 1.13 1.39 1.39
Tue Dec 15 17:39:53 UTC 2026
Tue Dec 15 17:39:53 UTC 2026
Exit status 0
2ca461db549cf84e771c5020adc540c4f37676e2300da18415cb1dd6cebd777f  logs/157-9.A-runtime.log
cd tui || exit 1
12:39  up 9 days, 15:36, 7 users, load averages: 1.13 1.39 1.39
Tue Dec 15 17:39:54 UTC 2026
Tue Dec 15 17:39:54 UTC 2026
Exit status 0
a36bb3107b93ee4e836dc1337e41ac65ec6508906a6b1170531cdf99b1b285c7  logs/158-wait.log
uptime every 30 seconds until below 2
12:39  up 9 days, 15:36, 7 users, load averages: 1.13 1.39 1.39
Exit status 0
85b9f446b2924c7c540e29e54661d22cd22dc87b6d68eaf0bbf072646ae9fa29  logs/159-9.A-m6-correction.log
cd tui || exit 1
12:39  up 9 days, 15:36, 7 users, load averages: 1.13 1.39 1.39
Tue Dec 15 17:39:54 UTC 2026
Tue Dec 15 17:40:00 UTC 2026
Exit status 1
cbb66ad6bef1dee5ca8e348e39d6caa991749814a9c4927fe86339e6f08becc1  logs/160-9.A-restore.log
git -C tui restore -- apps/madbridge/src/commands/host-facts.ts && git -C tui status --porcelain -- apps/madbridge/src/commands/host-facts.ts && git -C tui show
12:40  7 users, load averages: 1.51 1.46 1.42
Tue Dec 15 17:40:00 UTC 2026
Tue Dec 15 17:40:00 UTC 2026
Exit status 0
e418310fabd8ca6b5197682c09907d300cf3525c2c9db01c22ee80b94659d1dc  logs/161-6.A.log
git -C tui diff --quiet HEAD -- packages/supervisor/src/build.ts && sed -i '' '626c\
12:40  7 users, load averages: 1.51 1.46 1.42
Tue Dec 15 17:40:00 UTC 2026
Tue Dec 15 17:40:00 UTC 2026
Exit status 0
1f34cb30054079ca1bed1beaefbcbc66f4687417703b3b4b6a98c7d36b27a654  logs/162-6.A-runtime.log
cd tui || exit 1
12:40  up 9 days, 15:36, 7 users, load averages: 1.51 1.46 1.42
Tue Dec 15 17:40:01 UTC 2026
Tue Dec 15 17:40:01 UTC 2026
Exit status 0
5689b929ca8a91c5596dd2629b24d4f2a52a9b0f95ed8b1ed6e69608ecc237a2  logs/163-wait.log
uptime every 30 seconds until below 2
12:40  up 9 days, 15:36, 7 users, load averages: 1.51 1.46 1.42
Exit status 0
e2460599d3807e8d2d1801f4f9223906bfe5c741ffa7dd3d74bf27875d22c859  logs/164-6.A-m6-findings.log
cd tui || exit 1
12:40  up 9 days, 15:36, 7 users, load averages: 1.51 1.46 1.42
Tue Dec 15 17:40:02 UTC 2026
Tue Dec 15 17:40:07 UTC 2026
Exit status 0
5fd0ed6d3995c296ad765b0adcb475f79aead572d3a965027d859178e7d4f1fa  logs/165-wait.log
uptime every 30 seconds until below 2
12:43  up 9 days, 15:40, 7 users, load averages: 1.37 1.45 1.42
Exit status 0
0fe585c405aebb9d9f3b3788252fbf8e7279858d5d89cd731f763c27c792cae7  logs/166-6.A-m6-termination.log
cd tui || exit 1
12:43  up 9 days, 15:40, 7 users, load averages: 1.37 1.45 1.42
Tue Dec 15 17:43:58 UTC 2026
Tue Dec 15 17:43:58 UTC 2026
Exit status 0
74a0ec3394c3bf2cbae3da2e1fc7bb94831545b240fb5c0c1665740ea4137990  logs/167-wait.log
uptime every 30 seconds until below 2
12:44  up 9 days, 15:40, 7 users, load averages: 1.34 1.44 1.42
Exit status 0
a76897aa2c0d2f1c17b1c87e9ee8ef80482819d4361f11fb7e9896233cf31c4b  logs/168-6.A-malformed-host.log
cd tui || exit 1
12:44  up 9 days, 15:40, 7 users, load averages: 1.34 1.44 1.42
Tue Dec 15 17:44:00 UTC 2026
Tue Dec 15 17:44:02 UTC 2026
Exit status 0
74a0ec3394c3bf2cbae3da2e1fc7bb94831545b240fb5c0c1665740ea4137990  logs/169-wait.log
uptime every 30 seconds until below 2
12:44  up 9 days, 15:40, 7 users, load averages: 1.34 1.44 1.42
Exit status 0
75a2522e8ce1e4076decc9c854b83319e1a84701d2cba21ba72947f6fc21ed09  logs/170-6.A-m6-iterator-close.log
cd tui || exit 1
12:44  up 9 days, 15:40, 7 users, load averages: 1.34 1.44 1.42
Tue Dec 15 17:44:04 UTC 2026
Tue Dec 15 17:44:09 UTC 2026
Exit status 0
f644ae85f985e59ab0c599d02fb4c528bd0bebc04bb79e2ed0f5644b31b30dd4  logs/171-6.A-restore.log
git -C tui restore -- packages/supervisor/src/build.ts && git -C tui status --porcelain -- packages/supervisor/src/build.ts && git -C tui show HEAD:packages/sup
12:44  7 users, load averages: 1.53 1.48 1.43
Tue Dec 15 17:44:09 UTC 2026
Tue Dec 15 17:44:09 UTC 2026
Exit status 0
fd0f4df145491e45bfc458270fd50d54670316982d90611e47375e6b941d2d55  logs/172-full.log
	git -C tui show HEAD:packages/supervisor/src/build.ts | awk 'NR>=609&&NR<=635{print NR ": " $0}'
12:44  7 users, load averages: 1.65 1.50 1.44
Tue Dec 15 17:44:18 UTC 2026
Tue Dec 15 17:44:18 UTC 2026
Exit status 0
e1e171f45082ff911d883a58635432dd1b63ed1274a858ae604a52707a069213  logs/173-runtime.log
cd tui || exit 1
12:56  up 9 days, 15:53, 7 users, load averages: 1.33 1.55 1.49
Tue Dec 15 17:56:26 UTC 2026
Tue Dec 15 17:56:26 UTC 2026
Exit status 0
7cb562453bb08c0dcba99743c9fdea74fbb4c9b0f2395ed0ba2deffaf203cd9d  logs/174-install.log
cd tui || exit 1
13:09  up 9 days, 16:05, 7 users, load averages: 1.63 1.64 1.57
Tue Dec 15 18:09:11 UTC 2026
Tue Dec 15 18:09:12 UTC 2026
Exit status 0
54dc4a7e51f023620ea30d8b3f19ce2138d0182d67e68b7210a3ae454bc98213  logs/175-mode.log
shasum -a 256 tui/bun.lock && [[ $(shasum -a 256 tui/bun.lock) = "a4456b4e2133404912b477ccf0196e4cfa41aed132f117d5ef85d4a25ce99830  tui/bun.lock" ]] || exit 1
13:09  7 users, load averages: 1.63 1.64 1.57
Tue Dec 15 18:09:12 UTC 2026
Tue Dec 15 18:09:12 UTC 2026
Exit status 0
679edfe43b209f656b2ae284ba49cd8d98dd60d4f777079a2cdc291d4b95aeec  logs/176-tsc.log
cd tui || exit 1
13:09  up 9 days, 16:05, 7 users, load averages: 1.58 1.63 1.56
Tue Dec 15 18:09:13 UTC 2026
Tue Dec 15 18:09:15 UTC 2026
Exit status 0
e693aa38f68e7a58f81207d7c3d923711fb323e3b61c968b5fe07ab480d7d621  logs/177-runtime.log
cd tui || exit 1
13:18  up 9 days, 16:15, 7 users, load averages: 1.43 1.43 1.48
Tue Dec 15 18:18:27 UTC 2026
Tue Dec 15 18:18:27 UTC 2026
Exit status 0
ce9fe8af28829589374f7ac1417568e5baa3628b5c8a393b5b01bd1af584060b  logs/178-wait.log
uptime every 30 seconds until below 2
13:21  up 9 days, 16:18, 7 users, load averages: 1.43 1.40 1.44
Exit status 0
1fbcc65e5bae6eab71b6fa65525a5a0d5073df0952c12a4ea1422a9e924f99a7  logs/179-full.log
cd tui || exit 1
13:21  up 9 days, 16:18, 7 users, load averages: 1.43 1.40 1.44
Tue Dec 15 18:21:57 UTC 2026
Tue Dec 15 18:28:48 UTC 2026
Exit status 0
370cbdeb74330f98cd551f52c4383d1e518a44dd67297777cc906213c851c5ef  logs/180-full.log
export GIT_CONFIG_GLOBAL=/dev/null GIT_CONFIG_NOSYSTEM=1
13:29  7 users, load averages: 2.48 1.78 1.60
Tue Dec 15 18:29:11 UTC 2026
Tue Dec 15 18:29:11 UTC 2026
Exit status 0
5de8334966931d5a2871109cf9ae2304d1577da6475324b9788bd9de4d5c81bc  logs/181-full.log
export GIT_CONFIG_GLOBAL=/dev/null GIT_CONFIG_NOSYSTEM=1
13:29  7 users, load averages: 2.48 1.78 1.60
Tue Dec 15 18:29:11 UTC 2026
Tue Dec 15 18:29:11 UTC 2026
Exit status 0
813b1395d5a8bfdf5da588fd638b48a8065b49f2f9a286afed9fd74fa1d6645e  logs/182-full.log
export GIT_CONFIG_GLOBAL=/dev/null GIT_CONFIG_NOSYSTEM=1
13:29  7 users, load averages: 2.48 1.78 1.60
Tue Dec 15 18:29:11 UTC 2026
Tue Dec 15 18:29:11 UTC 2026
Exit status 0
b052afcc9c8d811560ac94481d0c0702d8c7447bb47cf546a66a4673a8fc24d5  logs/183-full.log
export GIT_CONFIG_GLOBAL=/dev/null GIT_CONFIG_NOSYSTEM=1
13:29  7 users, load averages: 2.48 1.78 1.60
Tue Dec 15 18:29:11 UTC 2026
Tue Dec 15 18:29:11 UTC 2026
Exit status 0
c7a75b6089c37726de609a9dba2777d96dd34c4a5d9e51feab6d93cd995cd8ef  logs/184-full.log
export GIT_CONFIG_GLOBAL=/dev/null GIT_CONFIG_NOSYSTEM=1
13:29  7 users, load averages: 2.48 1.78 1.60
Tue Dec 15 18:29:11 UTC 2026
Tue Dec 15 18:29:11 UTC 2026
Exit status 0
67a3efc83b352cb337b36c34c1332af2e54625ea3255c577885ad6e0c9a93246  logs/185-full.log
export GIT_CONFIG_GLOBAL=/dev/null GIT_CONFIG_NOSYSTEM=1
13:29  7 users, load averages: 2.48 1.78 1.60
Tue Dec 15 18:29:11 UTC 2026
Tue Dec 15 18:29:11 UTC 2026
Exit status 0
996fdde1315719cd8ca07a5ad5f84234f35970c3913588d100d565acec4645a4  logs/186-full.log
export GIT_CONFIG_GLOBAL=/dev/null GIT_CONFIG_NOSYSTEM=1
13:29  7 users, load averages: 2.48 1.78 1.60
Tue Dec 15 18:29:11 UTC 2026
Tue Dec 15 18:29:11 UTC 2026
Exit status 0
f81187185870f17f049b9d219c7a65513e780ccaf8b897c100511e11e2ddfa49  logs/187-full.log
export GIT_CONFIG_GLOBAL=/dev/null GIT_CONFIG_NOSYSTEM=1
13:29  7 users, load averages: 2.48 1.78 1.60
Tue Dec 15 18:29:11 UTC 2026
Tue Dec 15 18:29:11 UTC 2026
Exit status 0
f0d7a19d9797b31e76a56599b0606ad59d91b103d44b0548735476387725b88a  logs/188-full.log
export GIT_CONFIG_GLOBAL=/dev/null GIT_CONFIG_NOSYSTEM=1
13:29  7 users, load averages: 2.48 1.78 1.60
Tue Dec 15 18:29:11 UTC 2026
Tue Dec 15 18:29:11 UTC 2026
Exit status 0
f2a2c4087154327a39d97e2fe8093e26b870490c7a8fbac18cfd7c1fe4005aac  logs/189-full.log
export GIT_CONFIG_GLOBAL=/dev/null GIT_CONFIG_NOSYSTEM=1
13:29  7 users, load averages: 2.48 1.78 1.60
Tue Dec 15 18:29:11 UTC 2026
Tue Dec 15 18:29:11 UTC 2026
Exit status 1
331f26eb4b8eefd8f09935614912bdd55eeb8064f574c25fbe79a35498178b5e  logs/190-full.log
export GIT_CONFIG_GLOBAL=/dev/null GIT_CONFIG_NOSYSTEM=1
13:29  7 users, load averages: 2.48 1.78 1.60
Tue Dec 15 18:29:11 UTC 2026
Tue Dec 15 18:29:11 UTC 2026
Exit status 0
38ed45e331b259a570d54b41d7e456c7073cb1d00e4403b410ee4a506bd17b6a  logs/191-full.log
export GIT_CONFIG_GLOBAL=/dev/null GIT_CONFIG_NOSYSTEM=1
13:29  7 users, load averages: 2.48 1.78 1.60
Tue Dec 15 18:29:11 UTC 2026
Tue Dec 15 18:29:11 UTC 2026
Exit status 0
3646dc5bf870411110eff10990407d68b989d96fd61dfb6b52a4c0d52161ccf1  logs/192-full.log
export GIT_CONFIG_GLOBAL=/dev/null GIT_CONFIG_NOSYSTEM=1
13:29  7 users, load averages: 2.48 1.78 1.60
Tue Dec 15 18:29:11 UTC 2026
Tue Dec 15 18:29:11 UTC 2026
Exit status 0
aeae54e0b4aeee3aeccdab1cd03d18c69f360a0e537ce2669bfa8d6939440fe4  logs/193-full.log
export GIT_CONFIG_GLOBAL=/dev/null GIT_CONFIG_NOSYSTEM=1
13:29  7 users, load averages: 2.48 1.78 1.60
Tue Dec 15 18:29:11 UTC 2026
Tue Dec 15 18:29:11 UTC 2026
Exit status 0
419d378834769fb117d46d0a389d66ceff5c21df9acbe3a01476a6f98cd3a5b4  logs/194-full.log
export GIT_CONFIG_GLOBAL=/dev/null GIT_CONFIG_NOSYSTEM=1
13:29  7 users, load averages: 2.48 1.78 1.60
Tue Dec 15 18:29:11 UTC 2026
Mon Dec 14 01:17:27 UTC 2026
Mon Dec 14 01:24:12 UTC 2026
Tue Dec 15 18:29:11 UTC 2026
Exit status 0
cff3c36a44bad6924983d2be11d4178ba3509796e631655bcf07af382115349b  logs/195-review.log
	grep -nE '^## |2264|71576fb428c0d50fb0ca4b024adcc42c7f91331f' m6/pr-body.md | cut -c1-170
13:29  7 users, load averages: 2.44 1.79 1.60
Tue Dec 15 18:29:18 UTC 2026
Tue Dec 15 18:29:18 UTC 2026
Exit status 0
f28e5de38b96e6a615ae8140fd5de10fda3cd5d385106546d187a4b88ac1645c  logs/196-evidence.log
	cat > "$D/close.pl" <<'PERL'
13:30  7 users, load averages: 2.08 1.77 1.60
Tue Dec 15 18:30:12 UTC 2026
Mon Dec 14 01:17:27 UTC 2026
Mon Dec 14 01:24:12 UTC 2026
Tue Dec 15 18:30:13 UTC 2026
Exit status 0
2bb79d82cb7abcf811f92b3d32de44c9c10f4d771c348567f2ce188e88b97d20  logs/197-audit.log
	wc -l "$D/closing"
13:30  7 users, load averages: 2.00 1.75 1.59
Tue Dec 15 18:30:18 UTC 2026
Tue Dec 15 18:30:18 UTC 2026
Exit status 0
~~~

Register supplement. Logs 196 and 197 cover evidence preparation and audit.
The following register identifies the original signed answers with one final LF.
The first digest uses the original agent starter from the signed harness list
only in the digest stream. Its printed quotation follows Halt 2.

~~~text
85703f2cb4bf84f89e0361e39bf6e4f6e339d36aac07c6a1f27ec73091951886  -
b5bb61b6100d8283367c66d44684e21bbffac93ec2e13c99377c47d85835e295  /private/tmp/m6-c1.IlmDVUvi/ruling2
5bc7c459f913f07551954bc29747ad636494a2b0f79ff20395a393ef4f2899c2  /private/tmp/m6-c1.IlmDVUvi/ruling3
1eedea1e3339f50b7bfe1d22c4daa19faa107c632e06804ced1bc4100b6ef39d  /private/tmp/m6-c1.IlmDVUvi/ruling4
~~~
