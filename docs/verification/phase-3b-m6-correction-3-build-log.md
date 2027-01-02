# Phase 3B M6 third correction build log

## Opening

DEC-20261231-01 B1–B4 commission work of M6 on build/3b-m6-r1 at b22909b96b5a6066769430e40e2486da18884498. Binding base 998bf121e7b83aeca6ed9c84618ccc632760dc82. Candidate commit fb08c6fce2516fd2a96bf9f15b894fcda1d8bfe9 stays. Main at entry was 0d0801b0f899445edd17f4531ca6c5d8ec5e1b28. No new round. B4 applies DEC-20261228-01 B4–B9, B12, B13 and B16–B19 with the replacement table and B5–B9 and B13–B18 here. Its B8 carries DEC-20261215-01 B10, B12 and B13 including the standing rulings of DEC-20261129-01 B11 and B14. B5 fixes the builder, B6 limits execution, B7 and B8 reserve delivery and review, B9 orders commits and B13 assigns the final head. B11 amends Phase 3A design sections 2.1, 3.1, 3.3, 3.6 and 9.7, DEC-20261123-01 Addendum 2 B1–B3 and DEC-20261103-01 B6 item 3. B15 limits paths. B16 governs evidence and B18 halts.

### Identity and configuration

Codex, OpenAI GPT-6. Exact active identifier and effort not shown. Governed selection gpt-6.3-astra. Catalog only gpt-5.6-luna, gpt-6-astra, gpt-6-luna, gpt-6-sol and gpt-6.1-sol. No switch, fallback or reroute shown. Agent /root, builder, session:codex/3b-m6-c3, codex. Managed workspace-write, restricted filesystem and network, one-command approvals, on-request per Founder and no separate approval label shown. No MCP server shown or reported loaded. Shell zsh, America/New_York, 2027-01-02.
Functions namespace functions has wait, request_user_input_async, send_message_to_user_async and exec. Inside exec are apply_patch, exec_command, write_stdin and clock__curr_time plus four of the six names of Addendum 2 B4. Namespace clock has sleep. Namespace collaboration has followup_task, interrupt_agent, list_agents, send_message, wait_agent and one of the six names of Addendum 2 B4. Deferred namespaces are message_user and the remaining one of the six names of Addendum 2 B4. No individual deferred names shown. Skills imagegen, openai-docs, skill-creator and skill-installer each have their own same-named folder in the system skills folder of the second configuration. None used.

FIRST passed. The alias warning is allowed. The eleven absent ancestor paths are expected and the home agents directory exists. The runtime and Git identity matched. All quotes below remove trailing whitespace.

logs/001-version.log 8e636a475b5ecab7273c5001ef07792cacde0ce69b49964043718da4a56249bd

~~~~~~~
/Users/michaeldaley/builds/codex-governed-0.177.4/node_modules/.bin/codex --version
 1:32  3 users, load averages: 1.39 1.83 2.22
WARNING: proceeding, even though we could not create PATH aliases: Operation not permitted (os error 1)
codex-cli 0.177.4
exit status 0
~~~~~~~


logs/002-pwd.log ff5a3b8aa971179f7296f5b3809e36fd33ce729bea48c05744002983c500713d

~~~~~~~
pwd
 1:32  3 users, load averages: 1.65 1.86 2.23
/Users/michaeldaley/builds/m6-c3
exit status 0
~~~~~~~


logs/003-branch.log 72e184835db3d9f782a38dff4e4a1c83e93c6852b5fdbe7d39632cfb7ec5fb1d

~~~~~~~
git -C tui branch --show-current
 1:32  3 users, load averages: 1.65 1.86 2.23
build/3b-m6-r1
exit status 0
~~~~~~~


logs/004-head.log 41dc1f7d2f45647b9ff25eea872ada5f0ffea56f88d8f73a53649a1a96811767

~~~~~~~
git -C tui rev-parse HEAD
 1:32  3 users, load averages: 1.65 1.86 2.23
b22909b96b5a6066769430e40e2486da18884498
exit status 0
~~~~~~~


logs/005-name.log 70a507a2876e9adea2954ba3ee52e88188108549becb52e825e29e5cf281dfd8

~~~~~~~
git -C tui config user.name
 1:32  3 users, load averages: 1.65 1.86 2.23
daley40-lab
exit status 0
~~~~~~~


logs/006-email.log a17a35706e3b5e50f0473ba2f3f92460c508a443e9f7983f3664a5f74d04893b

~~~~~~~
git -C tui config user.email
 1:32  3 users, load averages: 1.65 1.86 2.23
293512385+daley40-lab@users.noreply.github.com
exit status 0
~~~~~~~


logs/007-runtime.log 45d3e6f66996f9c4b5ab3ce0ef5fba1a767456d62a00c5968cb56c34743b4525

~~~~~~~
export PATH="/Users/michaeldaley/.bun/bin:$PATH"
b=$(command -v bun) && print -r -- "$b" && [[ "$b" = /Users/michaeldaley/.bun/bin/bun ]] || exit 1
x=$(command -v bunx) && print -r -- "$x" && [[ "$x" = /Users/michaeldaley/.bun/bin/bunx ]] || exit 1
l=$(readlink /Users/michaeldaley/.bun/bin/bunx) && print -r -- "$l" && [[ "$l" = bun ]] || exit 1
h=$(shasum -a 256 "$b") && print -r -- "$h" && [[ "$h" = "35d20dd0263e5c950194434b925454fdfa9ba6e4467da960410fa05b08a7a5b5  $b" ]] || exit 1
v=$(bun --version) && print -r -- "$v" && [[ "$v" = 1.4.2 ]] || exit 1
r=$(bun -e 'process.stdout.write(Bun.revision)') && print -r -- "$r" && [[ "$r" = 744846f844374847c902b5e7fd59b4342a51ef99 ]]
 1:32  up  5:37, 3 users, load averages: 1.55 1.83 2.22
Sat Jan  2 06:32:33 UTC 2027
/Users/michaeldaley/.bun/bin/bun
/Users/michaeldaley/.bun/bin/bunx
bun
35d20dd0263e5c950194434b925454fdfa9ba6e4467da960410fa05b08a7a5b5  /Users/michaeldaley/.bun/bin/bun
1.4.2
744846f844374847c902b5e7fd59b4342a51ef99
Sat Jan  2 06:32:34 UTC 2027
exit status 0
~~~~~~~


logs/008-layers.log ec24c4d3c33664e6918a0bda492c7ae6e096f6a50bc6e0392615320d146add44

~~~~~~~
find /Users/michaeldaley/builds/m6-c3 -path /Users/michaeldaley/builds/m6-c3/tui/.git -prune -o \( -name .codex -o -name .agents \) -print
 1:32  3 users, load averages: 1.63 1.84 2.21
/Users/michaeldaley/builds/m6-c3/tui/.agents
exit status 0
~~~~~~~


logs/009-tree.log 793ed45ef16b3b53cd31223fb968915d4dbf0c6a1b7b08ff26d20b7de2447970

~~~~~~~
git -C tui rev-parse HEAD:.agents
 1:32  3 users, load averages: 1.63 1.84 2.21
fc65afa33e4b8492a1489e8b46549ffec3bfe5c7
exit status 0
~~~~~~~


logs/010-status.log 29d032aaff0afb19c3c173eb1092a1e6b81b53be76a9e89ec4023ac430465f02

~~~~~~~
git -C tui status --porcelain --ignored -- .agents
 1:32  3 users, load averages: 1.63 1.84 2.21
exit status 0
~~~~~~~


logs/011-ancestors.log 1e8f277129ce711f5a0715d82f197f8da1a4f240f080e7e14df13a0be2e40c9c

~~~~~~~
ls -d /Users/michaeldaley/builds/m6-c3/.git /Users/michaeldaley/builds/.git /Users/michaeldaley/builds/.codex /Users/michaeldaley/builds/.agents /Users/michaeldaley/.git /Users/.git /Users/.codex /Users/.agents /.git /.codex /.agents
 1:32  3 users, load averages: 1.63 1.84 2.21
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
ls: /Users/michaeldaley/builds/m6-c3/.git: No such file or directory
exit status 1
~~~~~~~


logs/012-home-agents.log b41bd39f1eb3cf3c0c2af83545282c7be022962e5c2d30b87e965f4533fb5f24

~~~~~~~
ls -d /Users/michaeldaley/.agents
 1:32  3 users, load averages: 1.74 1.86 2.22
/Users/michaeldaley/.agents
exit status 0
~~~~~~~

### Preconditions 1 and 2

Filing, both ancestry checks, upstream, root tree, seventeen single-parent commits, clean status, empty stash, absent new paths, directories and both manifests passed. All pinned texts matched. All eighteen main copies compared equal with cmp. The decisions showed ISSUED and the Founder signature. The act and prompt hashes agree with the manifest and A8 for the prompt.

logs/013-main.log 4587c905a338ba04b589183662eec94d040792ae396345862444481615c3758a

~~~~~~~
git -C tui rev-parse origin/main
 1:33  3 users, load averages: 1.68 1.84 2.20
0d0801b0f899445edd17f4531ca6c5d8ec5e1b28
exit status 0
~~~~~~~


logs/014-parents.log e665d983429ebb40b87cd8692232e22ef866d192fae622eeb5ea69c472caba97

~~~~~~~
git -C tui rev-list -1 --parents origin/main
 1:33  3 users, load averages: 1.68 1.84 2.20
0d0801b0f899445edd17f4531ca6c5d8ec5e1b28 3e7fa811c28f87aa9ae2b7b3f55ee76b36f8580b 0a65d369c60efa73d9604c6997731c8425052da7
exit status 0
~~~~~~~


logs/015-filing.log 2210c45e53088af1d0593bea2ff1ae4a1a47360aa691399d51855a9fd930a17d

~~~~~~~
git -C tui diff --name-only origin/main^1 origin/main
 1:33  3 users, load averages: 1.68 1.84 2.20
docs/decisions/DEC-20261231-01-m6-correction-3.md
docs/verification/phase-3a-correction-rounds.md
exit status 0
~~~~~~~


logs/016-base.log 5e775993df12f19148e6645e20e998fa33bdd13ff2f5f27732f2fd65a40410a0

~~~~~~~
git -C tui merge-base --is-ancestor 998bf121e7b83aeca6ed9c84618ccc632760dc82 origin/main
 1:33  3 users, load averages: 1.68 1.84 2.20
exit status 0
~~~~~~~


logs/017-prior.log f20d2c5d54dd44519cc3c8a1332ae3d6586ea41862cf2f63b70f639f12c53a24

~~~~~~~
git -C tui merge-base --is-ancestor 3e7fa811c28f87aa9ae2b7b3f55ee76b36f8580b origin/main
 1:33  3 users, load averages: 1.68 1.84 2.20
exit status 0
~~~~~~~


logs/018-upstream.log 6c57a57a2dd180ef7f5e04a2ad9f0e1de0ba558d03c11e50eb743c828212da84

~~~~~~~
git -C tui rev-parse --abbrev-ref @{upstream}
 1:33  3 users, load averages: 1.68 1.84 2.20
origin/build/3b-m6-r1
exit status 0
~~~~~~~


logs/019-refs.log 41c19055b166f14287d62643797c45cc9b5ba2863076143db88f7b8ef34a31fe

~~~~~~~
git -C tui rev-parse @{upstream} HEAD^{tree}
 1:33  3 users, load averages: 1.68 1.84 2.20
b22909b96b5a6066769430e40e2486da18884498
23724728609678f8fdf8d149cf908c6fa84fca0b
exit status 0
~~~~~~~


logs/020-history.log 40b6e4ca7d4e4fd9735227d6543d718672f7a466c94d810bcbc3603f80c6fd60

~~~~~~~
git -C tui rev-list --reverse --parents 998bf121e7b83aeca6ed9c84618ccc632760dc82..HEAD
 1:33  3 users, load averages: 1.68 1.84 2.20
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
427dc509b48679d90eb2062d1aaaedf2e6336359 71576fb428c0d50fb0ca4b024adcc42c7f91331f
d57b543058e29d98a19bec1715e9f0746c29bf34 427dc509b48679d90eb2062d1aaaedf2e6336359
94ff1145f930a4935bda58277c167b487ca45670 d57b543058e29d98a19bec1715e9f0746c29bf34
cefbef52bdc17b7b10d2292dbf88ae91d7a8922d 94ff1145f930a4935bda58277c167b487ca45670
461fe63de0db63c2a6fdd3a64475d9afbbea95a8 cefbef52bdc17b7b10d2292dbf88ae91d7a8922d
1da14cd842320e2e1b51ad2c62e41e97720431f5 461fe63de0db63c2a6fdd3a64475d9afbbea95a8
b22909b96b5a6066769430e40e2486da18884498 1da14cd842320e2e1b51ad2c62e41e97720431f5
exit status 0
~~~~~~~


logs/021-clean.log 129da6a457150c0e3d7148ba144623eb5e5a676d008e70419b4d5047cd2ca45d

~~~~~~~
git -C tui status --porcelain --untracked-files=all
 1:33  3 users, load averages: 1.68 1.84 2.20
exit status 0
~~~~~~~


logs/022-stash.log 25073723c3f63d2aac6e73d0e58ec170f5056720e50f5f8a5103310cc3010eea

~~~~~~~
git -C tui stash list
 1:33  3 users, load averages: 1.68 1.84 2.20
exit status 0
~~~~~~~


logs/023-absent.log a6a342f76273834ef03280f3ed30dca38dcf654035b37d323352b48702caa513

~~~~~~~
test ! -e tui/docs/verification/phase-3b-m6-correction-3-build-log.md && test ! -e tui/packages/pty-host/test/child-streams.test.ts && test ! -e tui/test/phase3b/m6-correction-3.test.ts
 1:33  3 users, load averages: 1.68 1.84 2.20
exit status 0
~~~~~~~


logs/024-folders.log dd20eab93ce4eda231faecd7fa36f1468ae9dea36dca9444d8f160ab143f363d

~~~~~~~
ls -A logs pr
 1:33  3 users, load averages: 1.68 1.84 2.20
logs:
001-version.log
002-pwd.log
003-branch.log
004-head.log
005-name.log
006-email.log
007-runtime.log
008-layers.log
009-tree.log
010-status.log
011-ancestors.log
012-home-agents.log
013-main.log
014-parents.log
015-filing.log
016-base.log
017-prior.log
018-upstream.log
019-refs.log
020-history.log
021-clean.log
022-stash.log
023-absent.log
024-folders.log

pr:
exit status 0
~~~~~~~


logs/025-prompt.log 6c4a9b743e0f9c60f52bd3d938e48d6e21878d8fd858cf760a92ae869d60b2f1

~~~~~~~
(cd prompt && shasum -a 256 -c SHA256.txt)
 1:33  3 users, load averages: 1.68 1.84 2.20
DEC-20261231-01-m6-correction-3.md: OK
DEC-20261229-02-m7-certification-2.md: OK
DEC-20261229-01-m6-correction-2-verdict.md: OK
DEC-20261228-01-m6-correction-2.md: OK
DEC-20261228-01-addendum-1-configuration.md: OK
DEC-20261228-01-addendum-2-review.md: OK
DEC-20261227-01-m7-certification.md: OK
DEC-20261216-01-m6-correction-verdict.md: OK
DEC-20261215-01-m6-correction.md: OK
DEC-20261215-01-addendum-1-model-refused.md: OK
DEC-20261214-01-m6-records.md: OK
DEC-20261213-01-governed-codex-0.177.4.md: OK
DEC-20261213-01-addendum-1-first-configuration.md: OK
DEC-20261213-01-addendum-2-probe-findings.md: OK
DEC-20261210-01-h3-records-and-m6.md: OK
DEC-20261210-01-addendum-2-governed-configuration.md: OK
DEC-20261210-01-addendum-5-model-in-the-configuration.md: OK
DEC-20261201-01-addendum-1-reinstall.md: OK
builder-prompt-m6-c3-codex-macbook.md: OK
exit status 0
~~~~~~~


logs/026-files.log 818f5373d7b64ce705758b2c8d2bdfa605a73ccacedcc7c327d7c0c6c4864935

~~~~~~~
ls -A prompt
 1:33  3 users, load averages: 1.68 1.84 2.20
DEC-20261201-01-addendum-1-reinstall.md
DEC-20261210-01-addendum-2-governed-configuration.md
DEC-20261210-01-addendum-5-model-in-the-configuration.md
DEC-20261210-01-h3-records-and-m6.md
DEC-20261213-01-addendum-1-first-configuration.md
DEC-20261213-01-addendum-2-probe-findings.md
DEC-20261213-01-governed-codex-0.177.4.md
DEC-20261214-01-m6-records.md
DEC-20261215-01-addendum-1-model-refused.md
DEC-20261215-01-m6-correction.md
DEC-20261216-01-m6-correction-verdict.md
DEC-20261227-01-m7-certification.md
DEC-20261228-01-addendum-1-configuration.md
DEC-20261228-01-addendum-2-review.md
DEC-20261228-01-m6-correction-2.md
DEC-20261229-01-m6-correction-2-verdict.md
DEC-20261229-02-m7-certification-2.md
DEC-20261231-01-m6-correction-3.md
SHA256.txt
builder-prompt-m6-c3-codex-macbook.md
exit status 0
~~~~~~~


logs/027-m6.log 721e32691b90f492f552e308250f0204cf83fe16583448827ff0b8e92143fdf0

~~~~~~~
(cd m6 && shasum -a 256 -c SHA256.txt)
 1:33  3 users, load averages: 1.68 1.84 2.20
pr-title.txt: OK
pr-body.md: OK
exit status 0
~~~~~~~


logs/028-m6-files.log 9c4c6bbbecf915a17f4154e08972307053208e6b8e3611805a0779098f9f6289

~~~~~~~
ls -A m6
 1:33  3 users, load averages: 1.68 1.84 2.20
SHA256.txt
pr-body.md
pr-title.txt
exit status 0
~~~~~~~


logs/029-manifest.log 9ada1a90739560ca509880bea25460c1822f91605e4d190877b0f9cae0a4b9de

~~~~~~~
cat prompt/SHA256.txt
 1:33  3 users, load averages: 1.68 1.84 2.20
a307e173cbbff41ad15f01dacccc5670b99c9f0184cc78824afbf720a8f8b51f  DEC-20261231-01-m6-correction-3.md
27112913da18b061b907f18e8707f58acacd8baec76209b15b2cc5ca94f41ba8  DEC-20261229-02-m7-certification-2.md
92fa00b05d50c9d3b36848f377d05188ba0115d15fb4676084c225058d0564c7  DEC-20261229-01-m6-correction-2-verdict.md
49384bcadf0f216a30cbd54d5f6a407b34a17c12414735bff7c3f892300945b4  DEC-20261228-01-m6-correction-2.md
af03e7af9351ec212b01d683e2e7015fabe33fdcc0ed033a54e164b05f2e6ea5  DEC-20261228-01-addendum-1-configuration.md
4c631968e0df1ef8a93695af7ddeaf0936c0ccad8c84b046ed4bac4fe1348d13  DEC-20261228-01-addendum-2-review.md
5b373ea43365b1e868f10834c3bc9b7525f8424c36e785fbca27e4d9d6e9f24d  DEC-20261227-01-m7-certification.md
f82b39b2351619f6256e422ec41c2f2508c3f2fcd2dcc2d78637c330264d7e4d  DEC-20261216-01-m6-correction-verdict.md
8d72b1f10ef8131f5318c08a29dd15dda45c0e9616f8bbe3b152d52fb11c630a  DEC-20261215-01-m6-correction.md
2039ca7f11259d0f983809848ed2eb969bcbab815033d0c8f005a33a484387a7  DEC-20261215-01-addendum-1-model-refused.md
f2ce021892f8abfb7f547ca18cff495dffe11a6f01e8f69f9c0a7762a8aeb43c  DEC-20261214-01-m6-records.md
b3d16b636e4fa051dc6319cbd92628f64f6f9b746c35acf5f41f40cd3bc0c5df  DEC-20261213-01-governed-codex-0.177.4.md
d1cf9e44b2f18f61369d1344245e19eecb8bf515bae815077f04a61aa0e5bfca  DEC-20261213-01-addendum-1-first-configuration.md
ee47d33c89192e61e7fffd00a38752873b0074966dcb1f75d767e3788d36d48a  DEC-20261213-01-addendum-2-probe-findings.md
a1798c0902d974acbc2ee67e64e2fbf0a93124588f6beffdd2e2ea5f29564873  DEC-20261210-01-h3-records-and-m6.md
826c527540e7682ce257491ab90579b88cb8240d247f1221b43300a3b278fbbd  DEC-20261210-01-addendum-2-governed-configuration.md
6c9f6151dec155ba6d13e017bb078c81a4fc2f66a1723ab55377c439b30ce6e9  DEC-20261210-01-addendum-5-model-in-the-configuration.md
66388d9a15aa76343266bd9bd37cfb8105935f6a8982ed20863f3c7500804d0f  DEC-20261201-01-addendum-1-reinstall.md
403adcb552dee90ebf591e33e4b16c6b3e9ae76e23d5a861ba474699e45a161b  builder-prompt-m6-c3-codex-macbook.md
exit status 0
~~~~~~~


logs/031-main-hashes.log d7141c4b2324f090d9a3e9e0142e9b123ad762c9046fc88dcc2a29e9fdc14dc7

~~~~~~~
for f in prompt/DEC-*.md; do p=origin/main:docs/decisions/${f:t}; git -C tui show "$p" | cmp - "$f" || exit 1; print -r -- "$p"; git -C tui show "$p" | shasum -a 256 || exit 1; done
shasum -a 256 m6/pr-title.txt m6/pr-body.md
 1:33  3 users, load averages: 1.50 1.79 2.18
origin/main:docs/decisions/DEC-20261201-01-addendum-1-reinstall.md
66388d9a15aa76343266bd9bd37cfb8105935f6a8982ed20863f3c7500804d0f  -
origin/main:docs/decisions/DEC-20261210-01-addendum-2-governed-configuration.md
826c527540e7682ce257491ab90579b88cb8240d247f1221b43300a3b278fbbd  -
origin/main:docs/decisions/DEC-20261210-01-addendum-5-model-in-the-configuration.md
6c9f6151dec155ba6d13e017bb078c81a4fc2f66a1723ab55377c439b30ce6e9  -
origin/main:docs/decisions/DEC-20261210-01-h3-records-and-m6.md
a1798c0902d974acbc2ee67e64e2fbf0a93124588f6beffdd2e2ea5f29564873  -
origin/main:docs/decisions/DEC-20261213-01-addendum-1-first-configuration.md
d1cf9e44b2f18f61369d1344245e19eecb8bf515bae815077f04a61aa0e5bfca  -
origin/main:docs/decisions/DEC-20261213-01-addendum-2-probe-findings.md
ee47d33c89192e61e7fffd00a38752873b0074966dcb1f75d767e3788d36d48a  -
origin/main:docs/decisions/DEC-20261213-01-governed-codex-0.177.4.md
b3d16b636e4fa051dc6319cbd92628f64f6f9b746c35acf5f41f40cd3bc0c5df  -
origin/main:docs/decisions/DEC-20261214-01-m6-records.md
f2ce021892f8abfb7f547ca18cff495dffe11a6f01e8f69f9c0a7762a8aeb43c  -
origin/main:docs/decisions/DEC-20261215-01-addendum-1-model-refused.md
2039ca7f11259d0f983809848ed2eb969bcbab815033d0c8f005a33a484387a7  -
origin/main:docs/decisions/DEC-20261215-01-m6-correction.md
8d72b1f10ef8131f5318c08a29dd15dda45c0e9616f8bbe3b152d52fb11c630a  -
origin/main:docs/decisions/DEC-20261216-01-m6-correction-verdict.md
f82b39b2351619f6256e422ec41c2f2508c3f2fcd2dcc2d78637c330264d7e4d  -
origin/main:docs/decisions/DEC-20261227-01-m7-certification.md
5b373ea43365b1e868f10834c3bc9b7525f8424c36e785fbca27e4d9d6e9f24d  -
origin/main:docs/decisions/DEC-20261228-01-addendum-1-configuration.md
af03e7af9351ec212b01d683e2e7015fabe33fdcc0ed033a54e164b05f2e6ea5  -
origin/main:docs/decisions/DEC-20261228-01-addendum-2-review.md
4c631968e0df1ef8a93695af7ddeaf0936c0ccad8c84b046ed4bac4fe1348d13  -
origin/main:docs/decisions/DEC-20261228-01-m6-correction-2.md
49384bcadf0f216a30cbd54d5f6a407b34a17c12414735bff7c3f892300945b4  -
origin/main:docs/decisions/DEC-20261229-01-m6-correction-2-verdict.md
92fa00b05d50c9d3b36848f377d05188ba0115d15fb4676084c225058d0564c7  -
origin/main:docs/decisions/DEC-20261229-02-m7-certification-2.md
27112913da18b061b907f18e8707f58acacd8baec76209b15b2cc5ca94f41ba8  -
origin/main:docs/decisions/DEC-20261231-01-m6-correction-3.md
a307e173cbbff41ad15f01dacccc5670b99c9f0184cc78824afbf720a8f8b51f  -
708cbf6ae63768cf1d3434b81d04dee2238357d108271e5f6317372b8284eb3e  m6/pr-title.txt
a9d11bd7ef0fda0339770830eb0726ff1a87da7179360219058ff9df01be272a  m6/pr-body.md
exit status 0
~~~~~~~


logs/032-authority-hashes.log 13695da8cfd4a3172df251ab3b12e5a971ed73952c68994086e2cf016bb9b2c7

~~~~~~~
sed -n '/^3\. The build logs of the two earlier corrections/,/^13\. AGENTS.md/p' prompt/builder-prompt-m6-c3-codex-macbook.md | perl -ne 'while (m{([a-zA-Z0-9./-]+\.md), (?:SHA-256 )?([a-f0-9]{64})}g) {print "$1 $2\n"}' | while read -r f digest; do
[[ "$f" = DEC-* ]] && f="docs/decisions/$f"
actual=$(git -C tui show "HEAD:$f" | shasum -a 256) || exit 1
print -r -- "$f $actual"
[[ "$actual" = "$digest  -" ]] || exit 1
done
 1:33  3 users, load averages: 1.35 1.75 2.16
docs/verification/phase-3b-m6-correction-2-build-log.md 8ea6e8f04213e873cf575f3c96c6549b6ca86c712de8d173d7c5d476b7da25a2  -
docs/verification/phase-3b-m6-correction-build-log.md d95b96cb5d3952f9de058908a2dd13f88037206a4ae2014c0ef0bc70768ea3dc  -
docs/decisions/DEC-20261115-02-phase-3b-m0.md 5d8bd4a446d8b3120bddbc34dc11a5fdf83e3a07d9efcd04fbd7b8efdad8d22b  -
docs/decisions/DEC-20261115-02-addendum-3-phase-1-record-check.md 24f76dbb631d6058e81ccff93d3c9fecb11521b5a876c687ec0da1ee0f9e0a23  -
docs/decisions/DEC-20261129-01-m3-records-and-m4.md c5da9b23faed303ae523e7d8e5ddd9132476c9d2488f359bc6a33247fa68f8c4  -
docs/decisions/DEC-20261201-01-m4-records-and-h3.md 80b79a44aaf9932b9d412e0ea1a6610fb00ea61a7943a5532c5eacc9331c66b4  -
docs/decisions/DEC-20261127-01-m2-records-and-m3.md 78e2bed03efd2e466a224f4186971d06c51e7fb85e0b22f0db0e639cd99a4d97  -
docs/decisions/DEC-20261125-01-m1-records-and-m2.md 3a6259589ad33fd82f207560ca81b138516b4ce967e38523ec592b35c4cce3ac  -
docs/decisions/DEC-20261123-01-madv-surface-admission-records-and-m1.md e0f08199567641f47eba567ac0653bfc8f1ed9315b3ddfca8074d535b294cb8e  -
docs/decisions/DEC-20261123-01-addendum-1-environment-values-in-logs.md 5cd930a3f2dbb8f3a85c63cfba5ed95f8088418ee132e89872d57e63fad75666  -
docs/decisions/DEC-20261123-01-addendum-2-pty-echo.md f524cb055c363c57dbcaf25dc037645989d453a942f3ce120c7083735e6cc52c  -
docs/decisions/DEC-20261123-01-addendum-3-first-verdict.md b7ff8171407289c4b4db9be9c76dfa049fdd8b0fe4f80076613f9aa6b48e43f7  -
docs/decisions/DEC-20261108-04-phase-3b-standing-commission.md d373235e424bd7fbe4c1c5b1c5f4954eb1b02165db4e1365d9cfa1533aa93b29  -
docs/decisions/DEC-20261108-04-addendum-1-corrections.md 90e2f541fd0a232390ca0554067a2de8b37f15c933016eafe40ebde2cd2eff17  -
docs/decisions/DEC-20261108-01-phase-3b-approval.md 319ba65b340696d66a655e21f648fed742a9c38bcbb1d876776abc27a27a9738  -
docs/decisions/DEC-20261108-02-phase-3b-builder-qualification.md 38ec4066f5c9487547befc81e00b80b69126d9140f1e66c0a8dcb35e5fe815ef  -
docs/decisions/DEC-20261024-01-separation-pin-rule.md fa0d114dbe3a37db38a7538e9a5c33da42755a47250d7ae4069233043c6ac85e  -
docs/decisions/DEC-20261016-02-task46-correction.md 863f0b7bff5e7cc662bfc43084120d6fff39af07daa3117521bc85f887b8d3c9  -
docs/decisions/DEC-20261112-02-model-record.md 3151cb9e178e918f0c07f5a4eb9931fa9d529debedf0ad4d91f5999844883da7  -
docs/decisions/DEC-20261112-01-h1-records-and-merge.md bc32595bc609e22fdff2712b3fb6e4744840e5f1330a38d3955ce684ea7bea49  -
docs/decisions/DEC-20261112-03-addendum-2-gate-repeat.md 829248f1e2557ddbcfd33d6456f7056bfce73a008791cb88caa9660a5d979d29  -
docs/decisions/DEC-20261113-01-h2-records-and-merge.md 41e27eafc24a2eef238c080d1374b90fbe22d609f4ef5cbb66e07cccb5b347a5  -
docs/decisions/DEC-20261108-03-addendum-2-codex-harness.md e04b54065b0f0bb465b2d14e14a39f3b31f9cb34a874f6f8210a7d7e74a8c1c1  -
docs/decisions/DEC-20261108-03-addendum-3-image-tool.md f2a0ef1063379902935760d9517b68d532cabf6e24699cdebb789681f78ce15e  -
docs/decisions/DEC-20261108-03-addendum-4-sandbox-halt.md e817470aea6be2c176d4ae75856fd793ef982bd28c9eb793df9c9038a5c1dfbc  -
docs/decisions/DEC-20261108-03-addendum-5-own-work.md e86e94a62c7067e4656114afe1713c1478814ffe446d1ffcc8b788accfc3ff3d  -
docs/decisions/DEC-20261108-03-addendum-6-names-in-text.md 24cef0ed5c968aa80ada586e473526d0f4f0b1de1331eba1d5a35051b1254ac9  -
docs/decisions/DEC-20261108-03-addendum-9-first-verdict.md 2381ba7b2b3778d4548b64120fe8198e3076e3c25fe28ce64965bf1c8fb902a0  -
docs/decisions/DEC-20261108-03-addendum-10-second-verdict.md d90d48718bc4ea6056af6f011f797a78eddcfd14e7111f15f823085c4388bca0  -
docs/decisions/DEC-20261108-03-addendum-11-governed-build.md e2d28cbd12485e9025c928403eb7beead9552ee378b023ddf5bc9e18febe00df  -
docs/decisions/DEC-20261108-03-phase-3b-h1.md 10cdc674ce746568c963aa2c5c34c95a69d9960ea469438b044bfb5fe4b9e9de  -
docs/decisions/DEC-20261103-01-hardening-c-records-and-hardening-d.md 43dc423e060b0e7ae04a0e7a0c302a5e38497cc212d704a5a37421d78aa1dd3a  -
docs/decisions/DEC-20261102-02-hardening-builds.md 04342fa77200737b676e51c6523b9813665b3303150309025be40178d9699550  -
docs/decisions/DEC-20261028-01-m22-checkpoint-closure.md 6f8f705fb9ea998a4029a240560c40cafb57ebe569494c53fee52d0d82db7c04  -
docs/decisions/DEC-20261023-01-standing-build-rules.md bafa95f9835c0d14d633ec882234b247ac3ff6841452a28d20332520f41a7ac5  -
docs/decisions/DEC-20261013-03-tests-4-6-ruling.md 249e80e8e76c2168495353128569b63eff7a7d1bd321fc26156b749a4a8a9cf7  -
docs/decisions/DEC-20261104-02-hardening-f-and-task58.md 011fb63332bd6c85bec4f9a9ec8a52e6805230dda690519a7406afcd371528c5  -
docs/decisions/DEC-20261114-01-madv-surface-release.md 6bffc2c18927b90f4b5042f312947e5d39853ca53404a58a51b4602eb45652b8  -
docs/decisions/DEC-20261015-05-phase-3a-process.md 7cecc6c1d08a2a199bc12b1677e77641fd6b9757df2f17351602e58bebd19e43  -
docs/decisions/DEC-20261015-03-m20-checkpoint-closure.md e4148fde243d15508513fbf22b58584c519d1d842ca7fefb016d266bf6f08f61  -
docs/decisions/DEC-20261020-01-phase-3a-order-and-records.md e5299202a83ad37e11fd619231422b41fc43779308531b62ae6a5cf06ee3c6b7  -
docs/decisions/DEC-20261027-01-m22-execution-authorization.md 86f1374492a833ce87ebdf81293c59e8805c547d8bc29e1aa682b17a769bcd8b  -
docs/decisions/DEC-20261031-01-agents-merge-rule.md ec9a92c73db9aeaf5264f64b4446904df62fce147ae7bfafcc829aeab15b8bdd  -
docs/superpowers/plans/2026-09-19-phase-3b-live-tui-integration.md a48bf5457bf17cf5d554e541c5bb3609efacf6ad170ad6e56950b829a4269ccc  -
docs/superpowers/specs/2026-09-19-phase-3b-live-tui-integration-design.md da8f4c8c35f617898368b340d710188686c9dc9faf2b23c4a6b284c1bb4d93fc  -
docs/superpowers/specs/2026-08-12-phase-3a-runtime-foundation-design.md 472f3179c20f7f41c0e3feb5a65842bf3774cf6df01e8684a3ea86dcd811bce0  -
docs/superpowers/plans/2026-08-12-phase-3a-runtime-foundation.md 400ae9b9b3bb83cf63a6432f04a11cfd6142e9530bdc80d36a941f7ec85e08e2  -
AGENTS.md 0879ede2d3b07e137d1f3d5f75c131285277b44e61f1305d3d0d59da64f1dbca  -
exit status 0
~~~~~~~


logs/038-signatures.log ed17a4367d9990d2b27186d3a499537f4cdfc146f208f7431384ea62a9fc94b1

~~~~~~~
awk '/^SOURCE / {if(n && (!s || NR-m>35))print p,s,NR-m; n++;p=$2;s=m=0} /Status.*ISSUED/{s++} /Michael Daley/{m=NR} END {print n,p,s,NR-m}' logs/033-decisions.log
 1:33  3 users, load averages: 1.48 1.75 2.15
59 HEAD:docs/decisions/DEC-20261031-01-agents-merge-rule.md 1 8
exit status 0
~~~~~~~

### Preconditions 3 to 5

All source pins matched. No cited line or text difference. The search found no further helper or test requiring a terminal on a governed child. The standalone spike uses its own terminal. The retention buffer assertion concerns stored text. Host and runtime versions follow.

logs/040-pins.log 8ab6cb1d3d681617418d09aee7658a39fb0a6a00e1bb9e33a879fda5fa7e070b

~~~~~~~
sed -n '/^3\. At HEAD, quote/p' prompt/builder-prompt-m6-c3-codex-macbook.md | perl -ne 'while (m{([a-zA-Z0-9./-]+), ([a-f0-9]{64})}g) {print "$1 $2\n"}' | while read -r f digest; do
actual=$(git -C tui show "HEAD:$f" | shasum -a 256) || exit 1
print -r -- "$f $actual"
[[ "$actual" = "$digest  -" ]] || exit 1
done
 1:34  3 users, load averages: 1.77 1.81 2.16
packages/pty-host/src/terminal.ts 18d4acdd270d9c36b6d7a30748609eb6ccffef59b2adb359543e46575f76784f  -
packages/pty-host/src/main.ts 8c619cd5a1257af946e9964b47d6bc02caba42431a302e7fff78bee97b1faedd  -
packages/pty-host/src/launch.ts 125d689bc9ccfe43fd6cc3a4d5cd087f850cfa68a0280a352aac680608fcc46f  -
packages/pty-host/src/frames.ts 6e537b76016e48ebef50f13f5b62a0a432977b50c994b78e55cd248728641839  -
packages/pty-host/src/signals.ts c5d2814420dc7d431a28cb7ef03229304daf5896bd50e9630268ba3d637fa90e  -
packages/pty-host/src/index.ts 9ed7de294cad4e7091227d10d41c4ecd2a0fe55867033445a1499783ebe197f7  -
apps/madbridge/src/tui/live/composition.ts b3db5116edbbc4ab1730fca70dd9bd14d74f40fd4ad290000c7da9b4dd759056  -
apps/madbridge/src/commands/start.ts 35e68ebcc89c5e700c7b48670ed65c8eb06f71a8c28a756233626e92d6c7f0fa  -
test/phase3a/fixture-adapters.ts 45cb50f6be3b3755a917f6fe6c0ada2716d950f465a7078015328ce171648d50  -
test/phase3b/stand-in.ts 19b8a75ee36c15fe47500824c53aef2cf604ee0f1058413cd854356e36dfab37  -
test/phase3b/end-stand-in.ts 418ef7a4facaf8e555a7ca2e5dd5fd07c84cdb2f29ff21c9239d710aa13b4872  -
test/phase3b/m4-stand-in.ts 3941ca5700b60f072adeb43b7ad939d36ade8354914d6b766cbe8c1724c938c3  -
test/phase3b/transport-stand-in.ts 3fdd25da7e2d5ec3cd55292edf4926f28078e68e07f7f9059cbd58b8c39d5a04  -
test/phase3b/unbridged-stand-in.ts 0412eaf321a010a1cafec06dceb144581cfb5189ba4265402da5e68be1991408  -
test/phase3b/scenarios.ts 84faf16aa55e49cac0214d5376c85488f64971b98707d1cafa0729e0f207dc2c  -
test/phase3b/m2-offline.ts b71fb430d5f15da779c50eb4896c5123564726feadb19369825766906c9ddab5  -
test/phase3b/transport.ts 5886c3e953ce4081cbaefb01f9ed9d597e567350acd72843c3075a12139b5b2b  -
packages/pty-host/test/main-guard.test.ts 913a09ae2483e0cffae9deb7b0b1082deb804fe0ab883afb7b98d589c0ddbc53  -
test/phase3b/pty-input-echo.test.ts 61dec41d16c77db81837c4b85c66d27e2c514eeaa03e387cc630e874a4bbf564  -
test/phase3a/environment-equality.test.ts 4e886900466757bc9222255f7be11b573cf4ad4a92c70b23128d27a5c069c1c0  -
test/phase3b/dispatch.test.ts a45e60a913db4851a6b2468997d57a35807f567c9122e60141aa68971fb2d492  -
test/phase3a/harness-lifecycle.test.ts 0f5ce9907a5e3162776c2e70db42f5b5775f921ba81b410c81205bd386f1ecff  -
test/phase3a/runtime-harness.ts 785486c553e9fd4679f6858feddf0caa4bdc1775676989ea8d3eef19990a6db5  -
test/phase3a/harness-separation.test.ts 0cc8e4c31e2e476049ebcedecc6d5ea8075bda4d37f00b1374bc5f65ef0eea30  -
packages/supervisor/src/build.ts 210ba11211e152c6de15ba6210e3a39a464e1e2166072fa6f697de18b989854f  -
apps/madbridge/test/pty-focus.test.tsx 2faefe54d7c9be2051bce621629203072515263d58bc69b31bd2fe927faedb01  -
packages/protocol/src/adapter-registry.ts 6d96ef306ae724f0f6a8e2979c1c89388b0a3c9e10ea99f1842be6387bd8c5b4  -
packages/protocol/src/lifecycle-events.ts 9210012a505848a7379ab7b9cf9d840f33197de58f85b23c359653760479c603  -
bun.lock a4456b4e2133404912b477ccf0196e4cfa41aed132f117d5ef85d4a25ce99830  -
exit status 0
~~~~~~~


logs/041-lines.log 2c163bb6d376b2bf172ae23c8aeef67ddb409c91759b0a55e8a97db883a2f8fb

~~~~~~~
while read -r f ranges; do git -C tui show "HEAD:$f" | awk -v f="$f" -v ranges="$ranges" 'BEGIN{n=split(ranges,a,",")} {for(i=1;i<=n;i++){split(a[i],b,"-"); if(NR>=b[1] && NR<=b[2]) print f ":" NR ":" $0}}' || exit 1; done <<'FILES'
packages/pty-host/src/terminal.ts 1-9999
packages/pty-host/src/main.ts 133-169,319-345,403-493,549-572,700-756
packages/pty-host/src/launch.ts 55-87
apps/madbridge/src/tui/live/composition.ts 18-22,101-119
apps/madbridge/src/commands/start.ts 49-53,130-152
packages/supervisor/src/build.ts 72-85,152-160,535-549,792-808
packages/supervisor/src/preflight.ts 15-18
packages/pty-host/test/main-guard.test.ts 309-309,335-335
test/phase3b/pty-input-echo.test.ts 41-41,47-47
test/phase3a/environment-equality.test.ts 18-18
test/phase3b/dispatch.test.ts 14-14
test/phase3a/harness-lifecycle.test.ts 25-26,83-96,183-190
FILES
 1:34  3 users, load averages: 1.79 1.81 2.16
packages/pty-host/src/terminal.ts:1:// packages/pty-host/src/terminal.ts
packages/pty-host/src/terminal.ts:2:// Minimal Bun.Terminal wrapper: one PTY, one governed child. No workspace
packages/pty-host/src/terminal.ts:3:// imports — private infrastructure, closed operation set only.
packages/pty-host/src/terminal.ts:4:
packages/pty-host/src/terminal.ts:5:/**
packages/pty-host/src/terminal.ts:6: * `Bun.Terminal`'s `exit` callback reports PTY lifecycle status, not the
packages/pty-host/src/terminal.ts:7: * subprocess exit code: `exitCode === 0` is a clean EOF, `exitCode === 1` is
packages/pty-host/src/terminal.ts:8: * a PTY read error. A read error is not a successful closure and must not
packages/pty-host/src/terminal.ts:9: * be treated as one.
packages/pty-host/src/terminal.ts:10: *
packages/pty-host/src/terminal.ts:11: * Authoritative contract (bun-types 1.3.14, bun.d.ts:7789): "Callback invoked
packages/pty-host/src/terminal.ts:12: * when the PTY stream closes (EOF or read error). Note: exitCode is a PTY
packages/pty-host/src/terminal.ts:13: * lifecycle status (0=clean EOF, 1=error), NOT the subprocess exit code. Use
packages/pty-host/src/terminal.ts:14: * Subprocess.exited or onExit callback for actual process exit information."
packages/pty-host/src/terminal.ts:15: *
packages/pty-host/src/terminal.ts:16: * Corroborating spike evidence (test/phase3a/spike/bun-terminal-spike.ts,
packages/pty-host/src/terminal.ts:17: * descriptor-hygiene criterion): the same child (`/bin/cat`, which exits 0)
packages/pty-host/src/terminal.ts:18: * reports `code:0` (EOF) on macOS and `code:1` (EIO on the slave read) on
packages/pty-host/src/terminal.ts:19: * Linux — the reported value tracks the PTY's read representation, not the
packages/pty-host/src/terminal.ts:20: * child's exit code. The child's authoritative exit code is read from
packages/pty-host/src/terminal.ts:21: * `Bun.Subprocess.exitCode`/`signalCode` after reaping, never from this
packages/pty-host/src/terminal.ts:22: * callback.
packages/pty-host/src/terminal.ts:23: */
packages/pty-host/src/terminal.ts:24:export class PtyReadError extends Error {
packages/pty-host/src/terminal.ts:25:  constructor(exitCode: number, signal: string | null) {
packages/pty-host/src/terminal.ts:26:    super(`PTY lifecycle reported a read error (exitCode=${exitCode}, signal=${signal ?? "null"})`);
packages/pty-host/src/terminal.ts:27:    this.name = "PtyReadError";
packages/pty-host/src/terminal.ts:28:  }
packages/pty-host/src/terminal.ts:29:}
packages/pty-host/src/terminal.ts:30:
packages/pty-host/src/terminal.ts:31:export interface GovernedSession {
packages/pty-host/src/terminal.ts:32:  readonly terminal: Bun.Terminal;
packages/pty-host/src/terminal.ts:33:  readonly child: Bun.Subprocess;
packages/pty-host/src/terminal.ts:34:  // A `detached: true` spawn makes the child the leader of its own new
packages/pty-host/src/terminal.ts:35:  // process group, so its pgid equals its pid at spawn time.
packages/pty-host/src/terminal.ts:36:  readonly pgid: number;
packages/pty-host/src/terminal.ts:37:  /**
packages/pty-host/src/terminal.ts:38:   * Settles once `Bun.Terminal`'s own `exit` lifecycle callback fires — PTY
packages/pty-host/src/terminal.ts:39:   * EOF/read closure, which is distinct from `Bun.Subprocess.exited` (child
packages/pty-host/src/terminal.ts:40:   * process reaping) and, empirically, fires strictly after every `data`
packages/pty-host/src/terminal.ts:41:   * callback the PTY will ever deliver. This is the only reliable "no
packages/pty-host/src/terminal.ts:42:   * further output callback can occur" signal; a fixed quiet interval since
packages/pty-host/src/terminal.ts:43:   * the last callback is not — it can only prove nothing has arrived *yet*,
packages/pty-host/src/terminal.ts:44:   * never that nothing more will.
packages/pty-host/src/terminal.ts:45:   *
packages/pty-host/src/terminal.ts:46:   * Resolves only on a clean EOF (`exitCode === 0`); rejects with
packages/pty-host/src/terminal.ts:47:   * `PtyReadError` on a PTY read error (`exitCode === 1`) — a non-clean
packages/pty-host/src/terminal.ts:48:   * lifecycle result is not a successful closure.
packages/pty-host/src/terminal.ts:49:   */
packages/pty-host/src/terminal.ts:50:  readonly ptyClosed: Promise<void>;
packages/pty-host/src/terminal.ts:51:}
packages/pty-host/src/terminal.ts:52:
packages/pty-host/src/terminal.ts:53:export function spawnGoverned(
packages/pty-host/src/terminal.ts:54:  path: string,
packages/pty-host/src/terminal.ts:55:  argv: readonly string[],
packages/pty-host/src/terminal.ts:56:  env: Readonly<Record<string, string>>,
packages/pty-host/src/terminal.ts:57:  onOutput: (bytes: Uint8Array) => void,
packages/pty-host/src/terminal.ts:58:): GovernedSession {
packages/pty-host/src/terminal.ts:59:  let resolvePtyClosed: () => void = () => {};
packages/pty-host/src/terminal.ts:60:  let rejectPtyClosed: (err: Error) => void = () => {};
packages/pty-host/src/terminal.ts:61:  const ptyClosed = new Promise<void>((resolve, reject) => {
packages/pty-host/src/terminal.ts:62:    resolvePtyClosed = resolve;
packages/pty-host/src/terminal.ts:63:    rejectPtyClosed = reject;
packages/pty-host/src/terminal.ts:64:  });
packages/pty-host/src/terminal.ts:65:
packages/pty-host/src/terminal.ts:66:  const terminal = new Bun.Terminal({
packages/pty-host/src/terminal.ts:67:    cols: 80,
packages/pty-host/src/terminal.ts:68:    rows: 24,
packages/pty-host/src/terminal.ts:69:    name: "xterm-256color",
packages/pty-host/src/terminal.ts:70:    data: (_terminal, chunk) => onOutput(chunk),
packages/pty-host/src/terminal.ts:71:    exit: (_terminal, exitCode, signal) => {
packages/pty-host/src/terminal.ts:72:      if (exitCode === 0) {
packages/pty-host/src/terminal.ts:73:        resolvePtyClosed();
packages/pty-host/src/terminal.ts:74:      } else {
packages/pty-host/src/terminal.ts:75:        rejectPtyClosed(new PtyReadError(exitCode, signal));
packages/pty-host/src/terminal.ts:76:      }
packages/pty-host/src/terminal.ts:77:    },
packages/pty-host/src/terminal.ts:78:  });
packages/pty-host/src/terminal.ts:79:  terminal.localFlags &= ~8; // ECHO on macOS and Linux.
packages/pty-host/src/terminal.ts:80:  const child = Bun.spawn([path, ...argv], {
packages/pty-host/src/terminal.ts:81:    terminal,
packages/pty-host/src/terminal.ts:82:    detached: true,
packages/pty-host/src/terminal.ts:83:    env: { ...env },
packages/pty-host/src/terminal.ts:84:  });
packages/pty-host/src/terminal.ts:85:  return { terminal, child, pgid: child.pid, ptyClosed };
packages/pty-host/src/terminal.ts:86:}
packages/pty-host/src/main.ts:133:/**
packages/pty-host/src/main.ts:134: * The bound on awaiting PTY closure after `terminal.close()` — a safety net
packages/pty-host/src/main.ts:135: * for `ptyClosed` never resolving, not a completion signal in itself.
packages/pty-host/src/main.ts:136: * Reused, not invented: the same outer child-exit deadline the repo's M17
packages/pty-host/src/main.ts:137: * Bun.Terminal spike already establishes and uses for exactly this class of
packages/pty-host/src/main.ts:138: * bounded post-exit wait — `CHILD_EXIT_WAIT_MS`,
packages/pty-host/src/main.ts:139: * test/phase3a/spike/bun-terminal-spike.ts:108.
packages/pty-host/src/main.ts:140: */
packages/pty-host/src/main.ts:141:const PTY_CLOSE_WAIT_MS = 3000; // test/phase3a/spike/bun-terminal-spike.ts:108 (CHILD_EXIT_WAIT_MS)
packages/pty-host/src/main.ts:142:
packages/pty-host/src/main.ts:143:export class PtyClosureTimeoutError extends Error {}
packages/pty-host/src/main.ts:144:
packages/pty-host/src/main.ts:145:/**
packages/pty-host/src/main.ts:146: * Awaits `ptyClosed`, bounded by `boundMs` — an isolated, directly testable
packages/pty-host/src/main.ts:147: * unit so a test can exercise a never-settling `ptyClosed` deterministically
packages/pty-host/src/main.ts:148: * with a small injected bound instead of the production `PTY_CLOSE_WAIT_MS`.
packages/pty-host/src/main.ts:149: * The timer is always cleared once `ptyClosed` settles either way, so a fast
packages/pty-host/src/main.ts:150: * resolution never leaves a stray handle keeping the process alive for the
packages/pty-host/src/main.ts:151: * full bound.
packages/pty-host/src/main.ts:152: */
packages/pty-host/src/main.ts:153:export function awaitPtyClosure(ptyClosed: Promise<void>, boundMs: number): Promise<void> {
packages/pty-host/src/main.ts:154:  return new Promise<void>((resolve, reject) => {
packages/pty-host/src/main.ts:155:    const timer = setTimeout(() => {
packages/pty-host/src/main.ts:156:      reject(new PtyClosureTimeoutError(`PTY did not close within ${boundMs}ms`));
packages/pty-host/src/main.ts:157:    }, boundMs);
packages/pty-host/src/main.ts:158:    ptyClosed.then(
packages/pty-host/src/main.ts:159:      () => {
packages/pty-host/src/main.ts:160:        clearTimeout(timer);
packages/pty-host/src/main.ts:161:        resolve();
packages/pty-host/src/main.ts:162:      },
packages/pty-host/src/main.ts:163:      (err: unknown) => {
packages/pty-host/src/main.ts:164:        clearTimeout(timer);
packages/pty-host/src/main.ts:165:        reject(err instanceof Error ? err : new Error(String(err)));
packages/pty-host/src/main.ts:166:      },
packages/pty-host/src/main.ts:167:    );
packages/pty-host/src/main.ts:168:  });
packages/pty-host/src/main.ts:169:}
packages/pty-host/src/main.ts:319:export function makeSessionCloser(
packages/pty-host/src/main.ts:320:  session: GovernedSession,
packages/pty-host/src/main.ts:321:  frameReader: FrameReader,
packages/pty-host/src/main.ts:322:  markOutputClosed: () => void,
packages/pty-host/src/main.ts:323:  ptyCloseWaitMs: number = PTY_CLOSE_WAIT_MS,
packages/pty-host/src/main.ts:324:  signalProcessGroup: (pgid: number) => void = sigtermProcessGroup,
packages/pty-host/src/main.ts:325:): (opts: {
packages/pty-host/src/main.ts:326:  readonly announce: boolean;
packages/pty-host/src/main.ts:327:  readonly signal: boolean;
packages/pty-host/src/main.ts:328:  readonly ptyPath?: SessionClosePtyPath;
packages/pty-host/src/main.ts:329:  /**
packages/pty-host/src/main.ts:330:   * Whether to `await session.child.exited` before the join phase. The
packages/pty-host/src/main.ts:331:   * default is `true` (existing behavior). The fail-closed EOF timeout
packages/pty-host/src/main.ts:332:   * path passes `false` because the §9.8 outer bound has already elapsed
packages/pty-host/src/main.ts:333:   * and the reaper may never resolve (exotic zombie / kernel reaper
packages/pty-host/src/main.ts:334:   * stall); the closer still completes the join by other observables
packages/pty-host/src/main.ts:335:   * (PTY settlement + markOutputClosed + frameReader.close + drained
packages/pty-host/src/main.ts:336:   * + exited from already-known `child.exitCode`/`signalCode`).
packages/pty-host/src/main.ts:337:   */
packages/pty-host/src/main.ts:338:  readonly awaitChildExit?: boolean;
packages/pty-host/src/main.ts:339:}) => Promise<void> {
packages/pty-host/src/main.ts:340:  let finished = false;
packages/pty-host/src/main.ts:341:  return async (opts) => {
packages/pty-host/src/main.ts:342:    if (finished) return;
packages/pty-host/src/main.ts:343:    finished = true;
packages/pty-host/src/main.ts:344:    const ptyPath: SessionClosePtyPath = opts.ptyPath ?? "await_pty";
packages/pty-host/src/main.ts:345:    const awaitChildExit = opts.awaitChildExit ?? true;
packages/pty-host/src/main.ts:403:    if (awaitChildExit) {
packages/pty-host/src/main.ts:404:      await session.child.exited;
packages/pty-host/src/main.ts:405:    }
packages/pty-host/src/main.ts:406:
packages/pty-host/src/main.ts:407:    if (ptyPath === "pty_already_settled_failure") {
packages/pty-host/src/main.ts:408:      // ptyClosed already rejected before this call was reached (see
packages/pty-host/src/main.ts:409:      // onPtySettled): the PTY has already stopped delivering data on its
packages/pty-host/src/main.ts:410:      // own, so closing here only releases the host's master handle — it
packages/pty-host/src/main.ts:411:      // cannot race pending output.
packages/pty-host/src/main.ts:412:      try {
packages/pty-host/src/main.ts:413:        session.terminal.close();
packages/pty-host/src/main.ts:414:      } catch {
packages/pty-host/src/main.ts:415:        // Already closed.
packages/pty-host/src/main.ts:416:      }
packages/pty-host/src/main.ts:417:      markOutputClosed();
packages/pty-host/src/main.ts:418:      await frameReader.close();
packages/pty-host/src/main.ts:419:      return;
packages/pty-host/src/main.ts:420:    }
packages/pty-host/src/main.ts:421:
packages/pty-host/src/main.ts:422:    if (ptyPath === "pty_already_settled_success") {
packages/pty-host/src/main.ts:423:      // Same reasoning as above: ptyClosed already resolved before this call.
packages/pty-host/src/main.ts:424:      try {
packages/pty-host/src/main.ts:425:        session.terminal.close();
packages/pty-host/src/main.ts:426:      } catch {
packages/pty-host/src/main.ts:427:        // Already closed.
packages/pty-host/src/main.ts:428:      }
packages/pty-host/src/main.ts:429:      markOutputClosed();
packages/pty-host/src/main.ts:430:      emit({ kind: "drained" });
packages/pty-host/src/main.ts:431:      emit({ kind: "exited", code: session.child.exitCode, signal: session.child.signalCode });
packages/pty-host/src/main.ts:432:      await frameReader.close();
packages/pty-host/src/main.ts:433:      return;
packages/pty-host/src/main.ts:434:    }
packages/pty-host/src/main.ts:435:
packages/pty-host/src/main.ts:436:    // ptyPath === "await_pty": the child exited before the PTY was observed
packages/pty-host/src/main.ts:437:    // to settle. Two distinct callers reach this branch:
packages/pty-host/src/main.ts:438:    //  - the host itself just signaled the child (opts.signal === true —
packages/pty-host/src/main.ts:439:    //    a malformed frame, stdin EOF, a rejected second launch, or a
packages/pty-host/src/main.ts:440:    //    terminate command): this design sends a single SIGTERM with no
packages/pty-host/src/main.ts:441:    //    grace period, and empirically a signal-killed child's PTY slave
packages/pty-host/src/main.ts:442:    //    does not settle on its own without an explicit close() — so close
packages/pty-host/src/main.ts:443:    //    it immediately, exactly as this path always has.
packages/pty-host/src/main.ts:444:    //  - the child exited entirely on its own (opts.signal === false — the
packages/pty-host/src/main.ts:445:    //    only way this branch is reached without the host having sent
packages/pty-host/src/main.ts:446:    //    anything): a voluntary exit may have just written its final output
packages/pty-host/src/main.ts:447:    //    through the PTY, and on Linux child reaping can be observed before
packages/pty-host/src/main.ts:448:    //    that output is delivered through the `data` callback — the
packages/pty-host/src/main.ts:449:    //    confirmed defect. Force-closing here can discard it, so await
packages/pty-host/src/main.ts:450:    //    natural settlement first (empirically fast — verified via a
packages/pty-host/src/main.ts:451:    //    synthetic Bun.Terminal probe) and only close the master afterward.
packages/pty-host/src/main.ts:452:    if (opts.signal) {
packages/pty-host/src/main.ts:453:      try {
packages/pty-host/src/main.ts:454:        session.terminal.close();
packages/pty-host/src/main.ts:455:      } catch {
packages/pty-host/src/main.ts:456:        // Already closed.
packages/pty-host/src/main.ts:457:      }
packages/pty-host/src/main.ts:458:    }
packages/pty-host/src/main.ts:459:    try {
packages/pty-host/src/main.ts:460:      await awaitPtyClosure(session.ptyClosed, ptyCloseWaitMs);
packages/pty-host/src/main.ts:461:    } catch (err) {
packages/pty-host/src/main.ts:462:      // Child is already reaped here. A PTY read-error/EIO is the Linux
packages/pty-host/src/main.ts:463:      // normal-close representation of that same death — complete the join.
packages/pty-host/src/main.ts:464:      // Timeouts and other non-lifecycle failures still fail closed.
packages/pty-host/src/main.ts:465:      if (!isPtyReadLifecycleError(err)) {
packages/pty-host/src/main.ts:466:        markOutputClosed();
packages/pty-host/src/main.ts:467:        try {
packages/pty-host/src/main.ts:468:          session.terminal.close();
packages/pty-host/src/main.ts:469:        } catch {
packages/pty-host/src/main.ts:470:          // Already closed.
packages/pty-host/src/main.ts:471:        }
packages/pty-host/src/main.ts:472:        const detail = err instanceof Error ? err.message : String(err);
packages/pty-host/src/main.ts:473:        process.stderr.write(`pty-host: pty closure failure: ${detail}\n`);
packages/pty-host/src/main.ts:474:        process.exitCode = 1;
packages/pty-host/src/main.ts:475:        await frameReader.close();
packages/pty-host/src/main.ts:476:        return;
packages/pty-host/src/main.ts:477:      }
packages/pty-host/src/main.ts:478:    }
packages/pty-host/src/main.ts:479:    if (!opts.signal) {
packages/pty-host/src/main.ts:480:      // Natural settlement (clean or EIO) is now confirmed alongside child
packages/pty-host/src/main.ts:481:      // exit — only now is closing the master safe.
packages/pty-host/src/main.ts:482:      try {
packages/pty-host/src/main.ts:483:        session.terminal.close();
packages/pty-host/src/main.ts:484:      } catch {
packages/pty-host/src/main.ts:485:        // Already closed by natural settlement.
packages/pty-host/src/main.ts:486:      }
packages/pty-host/src/main.ts:487:    }
packages/pty-host/src/main.ts:488:    markOutputClosed();
packages/pty-host/src/main.ts:489:    emit({ kind: "drained" });
packages/pty-host/src/main.ts:490:    emit({ kind: "exited", code: session.child.exitCode, signal: session.child.signalCode });
packages/pty-host/src/main.ts:491:    await frameReader.close();
packages/pty-host/src/main.ts:492:  };
packages/pty-host/src/main.ts:493:}
packages/pty-host/src/main.ts:549:  async function onPtySettled(kind: "pty_closed" | "pty_read_error", err?: Error): Promise<void> {
packages/pty-host/src/main.ts:550:    if (childExitedObserved) {
packages/pty-host/src/main.ts:551:      // Both facts present (either order). Join succeeds; EIO is fine.
packages/pty-host/src/main.ts:552:      await close({ announce: false, signal: false, ptyPath: "pty_already_settled_success" });
packages/pty-host/src/main.ts:553:      return;
packages/pty-host/src/main.ts:554:    }
packages/pty-host/src/main.ts:555:    if (!isChildRunning(session)) {
packages/pty-host/src/main.ts:556:      // Child is not running (reaped, fully gone, or zombie). Await the
packages/pty-host/src/main.ts:557:      // authoritative exited promise — however many turns that takes — then
packages/pty-host/src/main.ts:558:      // complete the successful join. No containment.
packages/pty-host/src/main.ts:559:      await session.child.exited;
packages/pty-host/src/main.ts:560:      childExitedObserved = true;
packages/pty-host/src/main.ts:561:      await close({ announce: false, signal: false, ptyPath: "pty_already_settled_success" });
packages/pty-host/src/main.ts:562:      return;
packages/pty-host/src/main.ts:563:    }
packages/pty-host/src/main.ts:564:    // PTY gone beneath an authoritatively live child: fail closed once.
packages/pty-host/src/main.ts:565:    const detail =
packages/pty-host/src/main.ts:566:      kind === "pty_read_error" && err
packages/pty-host/src/main.ts:567:        ? `PTY read error while child still running: ${err.message}`
packages/pty-host/src/main.ts:568:        : "PTY closed while child still running";
packages/pty-host/src/main.ts:569:    process.stderr.write(`pty-host: ${detail}; containing the child and failing closed\n`);
packages/pty-host/src/main.ts:570:    process.exitCode = 1;
packages/pty-host/src/main.ts:571:    await close({ announce: false, signal: true, ptyPath: "pty_already_settled_failure" });
packages/pty-host/src/main.ts:572:  }
packages/pty-host/src/main.ts:700:      let ptySettledNow = false;
packages/pty-host/src/main.ts:701:      session.ptyClosed.then(
packages/pty-host/src/main.ts:702:        () => { ptySettledNow = true; },
packages/pty-host/src/main.ts:703:        () => { ptySettledNow = true; },
packages/pty-host/src/main.ts:704:      );
packages/pty-host/src/main.ts:705:      // Give already-queued settlement callbacks one macrotask to run so
packages/pty-host/src/main.ts:706:      // the flag reflects the PTY's current state, not just registration
packages/pty-host/src/main.ts:707:      // order.
packages/pty-host/src/main.ts:708:      await new Promise((res) => setTimeout(res, 0));
packages/pty-host/src/main.ts:709:      // Tier-2 FAIL remediation (round-7): the EOF-path close previously
packages/pty-host/src/main.ts:710:      // passed signal: false, relying on natural PTY settlement via
packages/pty-host/src/main.ts:711:      // session.ptyClosed. After onLifelineEof sends SIGTERM to the
packages/pty-host/src/main.ts:712:      // negative PGID, the dying child's PTY slave is not guaranteed to
packages/pty-host/src/main.ts:713:      // close promptly on macOS (the kernel can hold the slave until the
packages/pty-host/src/main.ts:714:      // last open fd in the group closes, and the master-side Bun.Terminal
packages/pty-host/src/main.ts:715:      // exit callback can be observed strictly after the host reaches the
packages/pty-host/src/main.ts:716:      // `ptySettledNow` flag check — a microtask-ordering race). When the
packages/pty-host/src/main.ts:717:      // race went the other way the host took the `await_pty` branch and
packages/pty-host/src/main.ts:718:      // hit PtyClosureTimeoutError after 3 s, exiting non-zero without
packages/pty-host/src/main.ts:719:      // emitting `drained`/`exited`. Fix: pass signal: true so the
packages/pty-host/src/main.ts:720:      // explicit terminal.close() in the await_pty branch (lines 436-442)
packages/pty-host/src/main.ts:721:      // is reached, forcing master-side settlement deterministically.
packages/pty-host/src/main.ts:722:      // terminateChildGroup with emitStarted: false is a no-op against an
packages/pty-host/src/main.ts:723:      // already-dead group (kill ESRCH swallowed by the seam), so no
packages/pty-host/src/main.ts:724:      // termination_started / ack is emitted and no double-signal occurs.
packages/pty-host/src/main.ts:725:      await close({ announce: false, signal: true, ptyPath: ptySettledNow ? "pty_already_settled_success" : "await_pty" });
packages/pty-host/src/main.ts:726:      return;
packages/pty-host/src/main.ts:727:    }
packages/pty-host/src/main.ts:728:
packages/pty-host/src/main.ts:729:    const frame = r;
packages/pty-host/src/main.ts:730:    if (frame.kind === "launch") {
packages/pty-host/src/main.ts:731:      // A second launch frame is a protocol violation, not a request: it
packages/pty-host/src/main.ts:732:      // is rejected, never ignored, and never spawns another child. Close
packages/pty-host/src/main.ts:733:      // the current session with the same minimal containment used for
packages/pty-host/src/main.ts:734:      // stdin EOF.
packages/pty-host/src/main.ts:735:      process.stderr.write("pty-host: rejected a launch frame after the session was already launched\n");
packages/pty-host/src/main.ts:736:      process.exitCode = 1;
packages/pty-host/src/main.ts:737:      await close({ announce: false, signal: true });
packages/pty-host/src/main.ts:738:      return;
packages/pty-host/src/main.ts:739:    } else if (frame.kind === "input" || frame.kind === "resize") {
packages/pty-host/src/main.ts:740:      // A terminal write/resize failure must not escape the steady-state
packages/pty-host/src/main.ts:741:      // loop: an unguarded throw would propagate out of runSteadyState and
packages/pty-host/src/main.ts:742:      // out of main, skipping close() — no drained, no exited, and no
packages/pty-host/src/main.ts:743:      // containment SIGTERM, so the child process group could survive.
packages/pty-host/src/main.ts:744:      // Fail closed instead: diagnose, mark the exit code, contain the
packages/pty-host/src/main.ts:745:      // child, and complete the session shutdown exactly once.
packages/pty-host/src/main.ts:746:      try {
packages/pty-host/src/main.ts:747:        if (frame.kind === "input") session.terminal.write(frame.bytes);
packages/pty-host/src/main.ts:748:        else session.terminal.resize(frame.cols, frame.rows);
packages/pty-host/src/main.ts:749:      } catch (err) {
packages/pty-host/src/main.ts:750:        const detail = err instanceof Error ? err.message : String(err);
packages/pty-host/src/main.ts:751:        process.stderr.write(`pty-host: terminal ${frame.kind} failed: ${detail}; containing the child\n`);
packages/pty-host/src/main.ts:752:        process.exitCode = 1;
packages/pty-host/src/main.ts:753:        await close({ announce: false, signal: true });
packages/pty-host/src/main.ts:754:        return;
packages/pty-host/src/main.ts:755:      }
packages/pty-host/src/main.ts:756:      emit({ kind: "ack", ofKind: frame.kind });
packages/pty-host/src/launch.ts:55:export function verifyAndLaunch(
packages/pty-host/src/launch.ts:56:  frame: Extract<HostCommandFrame, { kind: "launch" }>,
packages/pty-host/src/launch.ts:57:  deps: Partial<LaunchDeps> = {},
packages/pty-host/src/launch.ts:58:): { readonly hostPid: number; readonly childPid: number; readonly pgid: number; readonly session: GovernedSession } {
packages/pty-host/src/launch.ts:59:  const hashFile = deps.hashFile ?? defaultDeps.hashFile;
packages/pty-host/src/launch.ts:60:  const spawn = deps.spawn ?? defaultDeps.spawn;
packages/pty-host/src/launch.ts:61:  const trace = deps.trace ?? (() => {});
packages/pty-host/src/launch.ts:62:
packages/pty-host/src/launch.ts:63:  // B2 (architecture review): the artifact path must be ABSOLUTE. A bare
packages/pty-host/src/launch.ts:64:  // or relative name would resolve differently in readFileSync (cwd) vs
packages/pty-host/src/launch.ts:65:  // Bun.spawn (PATH) — hashing one file and executing another. Fail
packages/pty-host/src/launch.ts:66:  // closed BEFORE any hash or spawn. The codec mirrors enforce the same
packages/pty-host/src/launch.ts:67:  // guard at decode time; this is defense in depth for direct callers.
packages/pty-host/src/launch.ts:68:  // B2 (architecture review): the artifact path must be ABSOLUTE. A bare
packages/pty-host/src/launch.ts:69:  // or relative name would resolve differently in readFileSync (cwd) vs
packages/pty-host/src/launch.ts:70:  // Bun.spawn (PATH) — hashing one file and executing another. Fail
packages/pty-host/src/launch.ts:71:  // closed BEFORE any hash or spawn. The codec mirrors enforce the same
packages/pty-host/src/launch.ts:72:  // guard at decode time; this is defense in depth for direct callers.
packages/pty-host/src/launch.ts:73:  if (!frame.path.startsWith("/")) {
packages/pty-host/src/launch.ts:74:    throw new MalformedFrameError(`launch path must be absolute: ${frame.path}`);
packages/pty-host/src/launch.ts:75:  }
packages/pty-host/src/launch.ts:76:
packages/pty-host/src/launch.ts:77:  // Adjacent-to-exec re-hash: the artifact is hashed immediately before
packages/pty-host/src/launch.ts:78:  // spawn, with no intervening storage, broker, or lifeline call.
packages/pty-host/src/launch.ts:79:  const actual = hashFile(frame.path);
packages/pty-host/src/launch.ts:80:  trace("hash");
packages/pty-host/src/launch.ts:81:  if (actual !== frame.sha256) {
packages/pty-host/src/launch.ts:82:    throw new ArtifactHashMismatch(frame.path, frame.sha256, actual);
packages/pty-host/src/launch.ts:83:  }
packages/pty-host/src/launch.ts:84:  const session = spawn(frame.path, frame.argv, frame.env);
packages/pty-host/src/launch.ts:85:  trace("exec");
packages/pty-host/src/launch.ts:86:  return { hostPid: process.pid, childPid: session.child.pid, pgid: session.pgid, session };
packages/pty-host/src/launch.ts:87:}
apps/madbridge/src/tui/live/composition.ts:18:type Result = { exitCode: 0; close(): Promise<void> } | { exitCode: 1; component: string; detail: string };
apps/madbridge/src/tui/live/composition.ts:19:
apps/madbridge/src/tui/live/composition.ts:20:function failed(component: string, detail: string = component): Result {
apps/madbridge/src/tui/live/composition.ts:21:  return { exitCode: 1, component, detail };
apps/madbridge/src/tui/live/composition.ts:22:}
apps/madbridge/src/tui/live/composition.ts:101:  try {
apps/madbridge/src/tui/live/composition.ts:102:    const preflight = await runPurePreflight({ ...start.preflight, envelope: { ...envelope },
apps/madbridge/src/tui/live/composition.ts:103:      settingsSources: sources.paths, signal: controller.signal });
apps/madbridge/src/tui/live/composition.ts:104:    if (!preflight.ok) return failed("preflight", preflight.failure);
apps/madbridge/src/tui/live/composition.ts:105:    const built = await runLiveTransactionalBuild({ sessionId: crypto.randomUUID(), envelope, plan: preflight.plan,
apps/madbridge/src/tui/live/composition.ts:106:      signal: controller.signal, attesterFor: createStartAttesters() });
apps/madbridge/src/tui/live/composition.ts:107:    if (!built.ok) {
apps/madbridge/src/tui/live/composition.ts:108:      await rollbackBuild(built.partialState);
apps/madbridge/src/tui/live/composition.ts:109:      return failed(built.failedStep, built.detail);
apps/madbridge/src/tui/live/composition.ts:110:    }
apps/madbridge/src/tui/live/composition.ts:111:    let closing: Promise<void> | undefined;
apps/madbridge/src/tui/live/composition.ts:112:    const close = () => closing ??= closeActive(built.state);
apps/madbridge/src/tui/live/composition.ts:113:    if (!built.state.client || built.snapshot.phase !== "active") {
apps/madbridge/src/tui/live/composition.ts:114:      await close().catch(() => {});
apps/madbridge/src/tui/live/composition.ts:115:      return failed("activate");
apps/madbridge/src/tui/live/composition.ts:116:    }
apps/madbridge/src/tui/live/composition.ts:117:    try { await start.present(built.state.client); }
apps/madbridge/src/tui/live/composition.ts:118:    catch { await close().catch(() => {}); return failed("present"); }
apps/madbridge/src/tui/live/composition.ts:119:    return { exitCode: 0, close };
apps/madbridge/src/commands/start.ts:49:export async function startCommand(flags: CommandFlags, ctx: CommandContext): Promise<CommandResult> {
apps/madbridge/src/commands/start.ts:50:  const fail = (error: StartFailure, component: string, exitCode = 78): CommandResult => ctx.json
apps/madbridge/src/commands/start.ts:51:    ? { exitCode, stdout: JSON.stringify({ ok: false, error, component }), stderr: "" }
apps/madbridge/src/commands/start.ts:52:    : { exitCode, stdout: "", stderr: `Start failed (${error}): ${component}.\n` };
apps/madbridge/src/commands/start.ts:53:  const paths = new Map<string, string>();
apps/madbridge/src/commands/start.ts:130:  try {
apps/madbridge/src/commands/start.ts:131:    let uiDone: Promise<void> | undefined;
apps/madbridge/src/commands/start.ts:132:    const composed = await composeLiveSession({
apps/madbridge/src/commands/start.ts:133:      envelope, workingDirectory, configFolder, managedFolder,
apps/madbridge/src/commands/start.ts:134:      preflight: {
apps/madbridge/src/commands/start.ts:135:        repositoryRoot, worktree, ambient, hostCapabilities, observedHostFacts, now, signal,
apps/madbridge/src/commands/start.ts:136:        ...(storageRootOverride === undefined ? {} : { storageRootOverride }),
apps/madbridge/src/commands/start.ts:137:        installation: { installation_uid: user.uid, passwd_home: user.homedir, approved_path: approvedPath, claude_config_dir: configFolder },
apps/madbridge/src/commands/start.ts:138:        invocationArguments: ["start", ...Object.entries(flags).flatMap(([key, value]) =>
apps/madbridge/src/commands/start.ts:139:          typeof value === "string" ? [`--${key}`, value] : [`--${key}`])],
apps/madbridge/src/commands/start.ts:140:      },
apps/madbridge/src/commands/start.ts:141:      async present(client) {
apps/madbridge/src/commands/start.ts:142:        const { presentLiveSession } = await import("../tui/live/present");
apps/madbridge/src/commands/start.ts:143:        const ui = await presentLiveSession(client, signal);
apps/madbridge/src/commands/start.ts:144:        uiDone = ui.done;
apps/madbridge/src/commands/start.ts:145:      },
apps/madbridge/src/commands/start.ts:146:    }).catch(() => undefined);
apps/madbridge/src/commands/start.ts:147:    if (composed === undefined) return fail("start_component_failed", "composition", 1);
apps/madbridge/src/commands/start.ts:148:    if (composed.exitCode !== 0) return fail("start_component_failed", composed.component, 1);
apps/madbridge/src/commands/start.ts:149:    try { await uiDone; }
apps/madbridge/src/commands/start.ts:150:    finally { await composed.close(); }
apps/madbridge/src/commands/start.ts:151:    return { exitCode: 0, stdout: "", stderr: "" };
apps/madbridge/src/commands/start.ts:152:  } catch { return fail("start_component_failed", "close", 1); }
packages/supervisor/src/build.ts:72:export type BuildFailureCode =
packages/supervisor/src/build.ts:73:  | "injected_failure"
packages/supervisor/src/build.ts:74:  | "storage_failed"
packages/supervisor/src/build.ts:75:  | "ledger_open_failed"
packages/supervisor/src/build.ts:76:  | "session_open_failed"
packages/supervisor/src/build.ts:77:  | "broker_failed"
packages/supervisor/src/build.ts:78:  | "client_failed"
packages/supervisor/src/build.ts:79:  | "lifeline_failed"
packages/supervisor/src/build.ts:80:  | "host_spawn_failed"
packages/supervisor/src/build.ts:81:  | "child_launch_failed"
packages/supervisor/src/build.ts:82:  | "reattestation_failed"
packages/supervisor/src/build.ts:83:  | "adapter_failed"
packages/supervisor/src/build.ts:84:  | "issue_token_failed"
packages/supervisor/src/build.ts:85:  | "activation_failed";
packages/supervisor/src/build.ts:152:function liveFailureCause(surface: SurfaceId, reported: unknown): string {
packages/supervisor/src/build.ts:153:  const shared = ["child_exited", "host_exited", "auth_failed", "identity_mismatch", "attestation_deadline", "attestation_cancelled",
packages/supervisor/src/build.ts:154:    "attestation_tool_call", "attestation_round_trips", "attestation_budget_exhausted"];
packages/supervisor/src/build.ts:155:  const specific = surface === "madv-surface"
packages/supervisor/src/build.ts:156:    ? ["endpoint_refused", "provider_error", "identity_unavailable", "model_refused", "domain_unresolved"]
packages/supervisor/src/build.ts:157:    : ["attestation_missing", "attestation_malformed", "attestation_duplicate"];
packages/supervisor/src/build.ts:158:  return shared.find(item => item === reported) ?? specific.find(item => item === reported)
packages/supervisor/src/build.ts:159:    ?? (surface === "madv-surface" ? "identity_mismatch" : "attestation_malformed");
packages/supervisor/src/build.ts:160:}
packages/supervisor/src/build.ts:535:function formatFailureDetail(
packages/supervisor/src/build.ts:536:  step: BuildStep,
packages/supervisor/src/build.ts:537:  failure: BuildFailureCode,
packages/supervisor/src/build.ts:538:  executionIds: readonly string[] = [],
packages/supervisor/src/build.ts:539:): string {
packages/supervisor/src/build.ts:540:  const validIds = executionIds.filter(
packages/supervisor/src/build.ts:541:    (id): id is string => typeof id === "string" && id.length > 0 && /^[A-Za-z0-9._:-]+$/.test(id),
packages/supervisor/src/build.ts:542:  );
packages/supervisor/src/build.ts:543:  if (validIds.length === 1) {
packages/supervisor/src/build.ts:544:    return `step=${step} execution=${validIds[0]} failure=${failure}`;
packages/supervisor/src/build.ts:545:  }
packages/supervisor/src/build.ts:546:  if (validIds.length > 1) {
packages/supervisor/src/build.ts:547:    return `step=${step} executions=${validIds.join(",")} failure=${failure}`;
packages/supervisor/src/build.ts:548:  }
packages/supervisor/src/build.ts:549:  return `step=${step} failure=${failure}`;
packages/supervisor/src/build.ts:792:  const failAt = (
packages/supervisor/src/build.ts:793:    step: BuildStep,
packages/supervisor/src/build.ts:794:    failure: BuildFailureCode,
packages/supervisor/src/build.ts:795:    executionIds: readonly string[] = [],
packages/supervisor/src/build.ts:796:  ): BuildResult => {
packages/supervisor/src/build.ts:797:    // Freeze the primary failure before cancelling any other observer.
packages/supervisor/src/build.ts:798:    const first = firstFailure;
packages/supervisor/src/build.ts:799:    const detail = first
packages/supervisor/src/build.ts:800:      ? formatFailureDetail("reattest", "reattestation_failed", [first.executionId]) +
packages/supervisor/src/build.ts:801:        " surface=" + first.surface + " cause=" + first.cause
packages/supervisor/src/build.ts:802:      : formatFailureDetail(step, failure, executionIds);
packages/supervisor/src/build.ts:803:    if (live) stopAttesters.abort();
packages/supervisor/src/build.ts:804:    return Object.freeze({
packages/supervisor/src/build.ts:805:      ok: false as const, failedStep: first ? "reattest" : step,
packages/supervisor/src/build.ts:806:      failure: first ? "reattestation_failed" : failure, detail, partialState: unwindState ?? snapshotPartialState(),
packages/supervisor/src/build.ts:807:    });
packages/supervisor/src/build.ts:808:  };
packages/supervisor/src/preflight.ts:15:export type PreflightFailure =
packages/supervisor/src/preflight.ts:16:  | "envelope_invalid" | "cardinality" | "repository_fingerprint" | "executable_unresolved"
packages/supervisor/src/preflight.ts:17:  | "identity_mismatch" | "auth_not_ready" | "pair_ineligible" | "storage_root_invalid"
packages/supervisor/src/preflight.ts:18:  | "host_capability_missing" | "capability_record_stale" | "home_mismatch";
packages/pty-host/test/main-guard.test.ts:309:  await host.waitForOutputContaining("ping\r\n"); // Output of /bin/cat.
packages/pty-host/test/main-guard.test.ts:335:  expect(outputText(facts)).toBe("ping\r\n");
test/phase3b/pty-input-echo.test.ts:41:          if (output.endsWith("received\r\n")) host.send({ kind: "terminate" });
test/phase3b/pty-input-echo.test.ts:47:      expect(output).toBe("received\r\n");
test/phase3a/environment-equality.test.ts:18:        while (!text.includes("FIXTURE_READY\r\n")) {
test/phase3b/dispatch.test.ts:14:    expect(result.child).toEqual({ bytes: result.expected, cols: 73, rows: 19 });
test/phase3a/harness-lifecycle.test.ts:25:  while (!text.includes("FIXTURE_READY\r\n")) text += new TextDecoder().decode((await nextFrame(output)).bytes);
test/phase3a/harness-lifecycle.test.ts:26:  expect(text).toBe("FIXTURE_READY\r\n");
test/phase3a/harness-lifecycle.test.ts:83:test("pty_resize propagates the exact cols and rows to the child", async () => {
test/phase3a/harness-lifecycle.test.ts:84:  const session = await startFixtureSession();
test/phase3a/harness-lifecycle.test.ts:85:  const output = session.client.output("builder")[Symbol.asyncIterator]();
test/phase3a/harness-lifecycle.test.ts:86:  try {
test/phase3a/harness-lifecycle.test.ts:87:    await ready(output);
test/phase3a/harness-lifecycle.test.ts:88:    const snapshot = await session.client.getSnapshot();
test/phase3a/harness-lifecycle.test.ts:89:    const cols = 113, rows = 37;
test/phase3a/harness-lifecycle.test.ts:90:    expect((await session.client.request({ kind: "pty_resize", commandId: crypto.randomUUID(),
test/phase3a/harness-lifecycle.test.ts:91:      sessionId: snapshot.sessionId, executionId: "builder", fencingToken: snapshot.fencingToken!, cols, rows })).ok).toBe(true);
test/phase3a/harness-lifecycle.test.ts:92:    let report = "";
test/phase3a/harness-lifecycle.test.ts:93:    while (!report.endsWith("\n")) report += new TextDecoder().decode((await nextFrame(output)).bytes);
test/phase3a/harness-lifecycle.test.ts:94:    expect(report).toBe(`FIXTURE_RESIZE ${cols} ${rows}\r\n`);
test/phase3a/harness-lifecycle.test.ts:95:  } finally { await output.return?.(); await session.close(); }
test/phase3a/harness-lifecycle.test.ts:96:}, 15_000);
test/phase3a/harness-lifecycle.test.ts:183:    expect((await session.client.request({ kind: "pty_resize", ...target(snapshot.fencingToken!), cols: 91, rows: 29 })).ok).toBe(true);
test/phase3a/harness-lifecycle.test.ts:184:    let text = "";
test/phase3a/harness-lifecycle.test.ts:185:    // The echo and the resize report reach the output in either order, so read until both have arrived.
test/phase3a/harness-lifecycle.test.ts:186:    while (!text.includes("ACCEPTED_INPUT") || !text.includes("FIXTURE_RESIZE 91 29\r\n"))
test/phase3a/harness-lifecycle.test.ts:187:      text += new TextDecoder().decode((await nextFrame(output)).bytes);
test/phase3a/harness-lifecycle.test.ts:188:    expect(text).toContain("ACCEPTED_INPUT");
test/phase3a/harness-lifecycle.test.ts:189:    expect(text).not.toContain("REFUSED_INPUT");
test/phase3a/harness-lifecycle.test.ts:190:    expect(text).not.toContain("FIXTURE_RESIZE 77 23");
exit status 0
~~~~~~~


logs/042-uses.log 473c5c844dd3e90c2c7762304639c216b515d18b0a2b3ec5f9e1ee3faaac2ba1

~~~~~~~
git -C tui grep -nE 'spawnGoverned|ptyClosed|PtyReadError' HEAD -- '*.ts' '*.tsx'
 1:34  3 users, load averages: 1.90 1.83 2.16
HEAD:packages/pty-host/src/launch.ts:10:import { spawnGoverned } from "./terminal";
HEAD:packages/pty-host/src/launch.ts:41:  spawn: (path, argv, env) => spawnGoverned(path, argv, env, () => {}),
HEAD:packages/pty-host/src/main.ts:13:import { PtyReadError, spawnGoverned } from "./terminal";
HEAD:packages/pty-host/src/main.ts:135: * for `ptyClosed` never resolving, not a completion signal in itself.
HEAD:packages/pty-host/src/main.ts:146: * Awaits `ptyClosed`, bounded by `boundMs` — an isolated, directly testable
HEAD:packages/pty-host/src/main.ts:147: * unit so a test can exercise a never-settling `ptyClosed` deterministically
HEAD:packages/pty-host/src/main.ts:149: * The timer is always cleared once `ptyClosed` settles either way, so a fast
HEAD:packages/pty-host/src/main.ts:153:export function awaitPtyClosure(ptyClosed: Promise<void>, boundMs: number): Promise<void> {
HEAD:packages/pty-host/src/main.ts:158:    ptyClosed.then(
HEAD:packages/pty-host/src/main.ts:284:  return err instanceof PtyReadError || (err instanceof Error && err.name === "PtyReadError");
HEAD:packages/pty-host/src/main.ts:408:      // ptyClosed already rejected before this call was reached (see
HEAD:packages/pty-host/src/main.ts:423:      // Same reasoning as above: ptyClosed already resolved before this call.
HEAD:packages/pty-host/src/main.ts:460:      await awaitPtyClosure(session.ptyClosed, ptyCloseWaitMs);
HEAD:packages/pty-host/src/main.ts:536:  const ptySettled: Promise<PtySettlement> = session.ptyClosed.then(
HEAD:packages/pty-host/src/main.ts:694:      // Promise.race([ptyClosed, Promise.resolve()]) settled from the
HEAD:packages/pty-host/src/main.ts:697:      // settlement flag to the LIVE outer ptyClosed promise, marking
HEAD:packages/pty-host/src/main.ts:701:      session.ptyClosed.then(
HEAD:packages/pty-host/src/main.ts:711:      // session.ptyClosed. After onLifelineEof sends SIGTERM to the
HEAD:packages/pty-host/src/main.ts:797:      spawn: (path, argv, env) => spawnGoverned(path, argv, env, outputPipeline.onOutput),
HEAD:packages/pty-host/src/terminal.ts:24:export class PtyReadError extends Error {
HEAD:packages/pty-host/src/terminal.ts:27:    this.name = "PtyReadError";
HEAD:packages/pty-host/src/terminal.ts:47:   * `PtyReadError` on a PTY read error (`exitCode === 1`) — a non-clean
HEAD:packages/pty-host/src/terminal.ts:50:  readonly ptyClosed: Promise<void>;
HEAD:packages/pty-host/src/terminal.ts:53:export function spawnGoverned(
HEAD:packages/pty-host/src/terminal.ts:61:  const ptyClosed = new Promise<void>((resolve, reject) => {
HEAD:packages/pty-host/src/terminal.ts:75:        rejectPtyClosed(new PtyReadError(exitCode, signal));
HEAD:packages/pty-host/src/terminal.ts:85:  return { terminal, child, pgid: child.pid, ptyClosed };
HEAD:packages/pty-host/test/eof-timer-early-fire.test.ts:22:import { spawnGoverned } from "../src/terminal";
HEAD:packages/pty-host/test/eof-timer-early-fire.test.ts:47:  const real = spawnGoverned("/bin/sleep", ["300"], {}, pipeline.onOutput);
HEAD:packages/pty-host/test/eof-timer.test.ts:172:import { spawnGoverned } from "../src/terminal";
HEAD:packages/pty-host/test/eof-timer.test.ts:197:  const real = spawnGoverned(
HEAD:packages/pty-host/test/eof-timer.test.ts:326:    ptyClosed: Promise.resolve(),
HEAD:packages/pty-host/test/launch.test.ts:49:    ptyClosed: Promise.resolve(),
HEAD:packages/pty-host/test/main-guard.test.ts:30:import { PtyReadError } from "../src/terminal";
HEAD:packages/pty-host/test/main-guard.test.ts:488:// Bun/macOS scheduling. `child.exited` and `ptyClosed` are plain promises
HEAD:packages/pty-host/test/main-guard.test.ts:555:  const ptyClosed = new Promise<void>((resolve, reject) => {
HEAD:packages/pty-host/test/main-guard.test.ts:563:    ptyClosed,
HEAD:packages/pty-host/test/main-guard.test.ts:572:  /** True as soon as `terminal.close()` is called while `ptyClosed` has not yet settled. */
HEAD:packages/pty-host/test/main-guard.test.ts:579: * `ptyClosed` settled (resolved or rejected) — the exact ordering the
HEAD:packages/pty-host/test/main-guard.test.ts:595:  const ptyClosed = new Promise<void>((resolve, reject) => {
HEAD:packages/pty-host/test/main-guard.test.ts:608:    ptyClosed,
HEAD:packages/pty-host/test/main-guard.test.ts:626:test("RED (Task 41): await_pty path must not force-close the PTY master before natural ptyClosed settlement — the confirmed Linux data-loss defect", async () => {
HEAD:packages/pty-host/test/main-guard.test.ts:632:  // `ptyClosed` is ever observed to settle — which this observer catches
HEAD:packages/pty-host/test/main-guard.test.ts:657:    // yet, since ptyClosed has not been settled.
HEAD:packages/pty-host/test/main-guard.test.ts:743:    rejectPtyClosed(new PtyReadError(1, null));
HEAD:packages/pty-host/test/main-guard.test.ts:754:test("PTY closure timeout: a never-settling ptyClosed fails closed within an injected bound, no drained, no exited", async () => {
HEAD:packages/pty-host/test/main-guard.test.ts:765:    const { fakeSession, resolveChildExited } = makeFakeSession(); // ptyClosed is deliberately never settled
HEAD:packages/pty-host/test/main-guard.test.ts:1041:        rejectPtyClosed(new PtyReadError(1, null));
HEAD:packages/pty-host/test/main-guard.test.ts:1094:        rejectPtyClosed(new PtyReadError(1, null));
HEAD:packages/pty-host/test/main-guard.test.ts:1345:    ptyClosed: new Promise<void>(() => {}),
exit status 0
~~~~~~~


logs/043-tty.log e93eee1c0140042869d105c397a90b5ae526cee9fff23da9116c3431d1f3f701

~~~~~~~
git -C tui grep -nE 'isTTY|setRawMode|getWindowSize|_refreshSize|process.stdout.columns|[[:space:]]-t[[:space:]]' HEAD -- 'test/*.ts' 'test/*.tsx' 'packages/*.ts' 'packages/*.tsx' 'apps/*.ts' 'apps/*.tsx'
 1:34  3 users, load averages: 1.90 1.83 2.16
HEAD:apps/madbridge/src/cli.ts:219:    if (process.stdin && !process.stdin.isTTY) {
HEAD:packages/pty-host/src/main.ts:768:  if (process.stdin.isTTY) {
HEAD:test/phase3a/fixture-adapters.ts:35:  process.stdin.setRawMode(true);
HEAD:test/phase3a/fixture-adapters.ts:39:  let size = process.stdout.getWindowSize().join(" ");
HEAD:test/phase3a/fixture-adapters.ts:41:    process.stdout._refreshSize();
HEAD:test/phase3a/fixture-adapters.ts:42:    const observed = process.stdout.getWindowSize().join(" ");
HEAD:test/phase3a/spike/bun-terminal-spike.ts:629:    terminal.setRawMode(true);
HEAD:test/phase3b/end-stand-in.ts:30:  if (!process.stdin.isTTY || process.cwd() !== join(root, "work") || !existsSync(join(root, "m2-case.json"))) {
HEAD:test/phase3b/m2-offline.ts:14:      'if [ -t 0 ]; then exec ' + bun + ' --no-env-file "$0.launch.ts" "$@"; fi',
HEAD:test/phase3b/m4-stand-in.ts:13:  if (!process.stdin.isTTY || process.cwd() !== join(root, "work") || !existsSync(join(root, "m4-monitor.json"))) {
HEAD:test/phase3b/scenarios.ts:16:      'if [ -t 0 ]; then printf "%s\\n" "$$" > "$0.pid" || exit 2; fi',
HEAD:test/phase3b/stand-in.ts:32:  } else if (!process.stdin.isTTY) {
HEAD:test/phase3b/transport-stand-in.ts:8:  if (!process.stdin.isTTY || process.cwd() !== join(root, "work") || !existsSync(join(root, "m3-transport"))) {
HEAD:test/phase3b/transport-stand-in.ts:45:          const terminal = process.stdout as typeof process.stdout & { _refreshSize(): void };
HEAD:test/phase3b/transport-stand-in.ts:46:          terminal._refreshSize();
HEAD:test/phase3b/transport-stand-in.ts:47:          const observation = { bytes: [...wire], cols: process.stdout.columns, rows: process.stdout.rows };
HEAD:test/phase3b/unbridged-stand-in.ts:6:    process.stdin.setRawMode(true);
exit status 0
~~~~~~~


logs/044-endings.log 4e1a0db83c4e1b99cf4702f02ff3f20101db8f54ca23fda2a950aeee4028a2d9

~~~~~~~
git -C tui grep -nF '\r\n' HEAD -- '*.ts' '*.tsx'
 1:34  3 users, load averages: 1.90 1.83 2.16
HEAD:apps/madbridge/src/tui/components/DockStrip.tsx:123:    ? truncateToWidth(ptyOutput.replace(/[\r\n]+/g, " ").trimEnd(), space)
HEAD:apps/madbridge/src/tui/components/agent-identity.ts:142: *   - `\n`, `\r\n`, and `\r` are line terminators
HEAD:apps/madbridge/src/tui/components/agent-identity.ts:158: *   "a\r\nb"      → 2
HEAD:apps/madbridge/src/tui/components/agent-identity.ts:163: *   "a\r\n\r\nb"  → 3
HEAD:apps/madbridge/src/tui/components/agent-identity.ts:173:    .replace(/\r\n/g, "\n")
HEAD:apps/madbridge/test/tui-seats.test.tsx:344:        { provider: "p", id: "i", selector: "p/mod\r\nel\x1b[31m", name: "Mo\ndel\tX" },
HEAD:apps/madbridge/test/tui-seats.test.tsx:354:      models: [{ provider: "p", id: "i", selector: "\r\n\x1b", name: "x" }],
HEAD:apps/madbridge/test/tui-writers-stage.test.tsx:365:    expect(countBufferedLines("line1\r\nline2\r\n")).toBe(2);
HEAD:apps/madbridge/test/tui-writers-stage.test.tsx:366:    expect(countBufferedLines("a\r\nb\r\nc\r\n")).toBe(3);
HEAD:apps/madbridge/test/tui-writers-stage.test.tsx:374:    expect(countBufferedLines("a\nb\r\nc\r")).toBe(3);
HEAD:apps/madbridge/test/tui-writers-stage.test.tsx:387:    expect(countBufferedLines("a\r\nb")).toBe(2);
HEAD:apps/madbridge/test/tui-writers-stage.test.tsx:397:    expect(countBufferedLines("a\r\n\r\nb")).toBe(3); // line, blank, line (two CRLFs)
HEAD:apps/madbridge/test/tui-writers-stage.test.tsx:403:    expect(countBufferedLines("a\nb\r\nc\r")).toBe(3);
HEAD:apps/madbridge/test/tui-writers-stage.test.tsx:405:    expect(countBufferedLines("a\r\nb\r\nc\r\n")).toBe(3);
HEAD:apps/madbridge/test/tui-writers-stage.test.tsx:407:    expect(countBufferedLines("a\nb\r\nc")).toBe(3);
HEAD:packages/adapter-claude-code/test/live.test.ts:111:    wire.text(JSON.stringify(result) + "\r\n" + nextAssistant + later.slice(0, 7));
HEAD:packages/adapter-madv-surface/test/live.test.ts:97:  wire.text(JSON.stringify(result) + "\r\n" + later.slice(0, 7));
HEAD:packages/pty-host/test/main-guard.test.ts:309:  await host.waitForOutputContaining("ping\r\n"); // Output of /bin/cat.
HEAD:packages/pty-host/test/main-guard.test.ts:335:  expect(outputText(facts)).toBe("ping\r\n");
HEAD:packages/tui-chaos/test/screen.test.ts:52:    await screen.write("\r\nnarrow");
HEAD:test/phase3a/environment-equality.test.ts:18:        while (!text.includes("FIXTURE_READY\r\n")) {
HEAD:test/phase3a/harness-lifecycle.test.ts:25:  while (!text.includes("FIXTURE_READY\r\n")) text += new TextDecoder().decode((await nextFrame(output)).bytes);
HEAD:test/phase3a/harness-lifecycle.test.ts:26:  expect(text).toBe("FIXTURE_READY\r\n");
HEAD:test/phase3a/harness-lifecycle.test.ts:94:    expect(report).toBe(`FIXTURE_RESIZE ${cols} ${rows}\r\n`);
HEAD:test/phase3a/harness-lifecycle.test.ts:186:    while (!text.includes("ACCEPTED_INPUT") || !text.includes("FIXTURE_RESIZE 91 29\r\n"))
HEAD:test/phase3b/pty-input-echo.test.ts:41:          if (output.endsWith("received\r\n")) host.send({ kind: "terminate" });
HEAD:test/phase3b/pty-input-echo.test.ts:47:      expect(output).toBe("received\r\n");
HEAD:test/phase3b/retention.test.tsx:42:  expect(buffer.text()).toBe("old\r\n" + "x\n".repeat(9_999));
exit status 0
~~~~~~~


logs/045-host.log 730ead0f2e56ff4e285f368799af7e023226a24269a8567d1aa424a3847889f1

~~~~~~~
uname -sm
 1:34  3 users, load averages: 1.99 1.85 2.17
Darwin arm64
exit status 0
~~~~~~~


logs/046-os.log 93a9a73a59c6d77860f45901ff0cd66254164dc9275f2e055087fad664ae4760

~~~~~~~
sw_vers -productVersion
 1:34  3 users, load averages: 1.99 1.85 2.17
27.2.1
exit status 0
~~~~~~~


logs/047-build.log 0ffb9459b3accc5c8a1edd039ddfde712626a8c479ebe4f352433ab0cb6e8a9f

~~~~~~~
sw_vers -buildVersion
 1:34  3 users, load averages: 1.99 1.85 2.17
26B131
exit status 0
~~~~~~~


logs/048-node.log ab00622eb959b9a3f99241f4ac0a0fd3e7402bd7e13df06976e060499d62f687

~~~~~~~
node --version
 1:34  3 users, load averages: 1.99 1.85 2.17
v26.15.1
exit status 0
~~~~~~~


logs/049-lock.log 12b74706106971758d562e4f52caf6608083e0edf581d9db807ecc4dae26678a

~~~~~~~
shasum -a 256 tui/bun.lock
 1:34  3 users, load averages: 1.99 1.85 2.17
a4456b4e2133404912b477ccf0196e4cfa41aed132f117d5ef85d4a25ce99830  tui/bun.lock
exit status 0
~~~~~~~

### Baseline

Frozen install changed only the executable bit shown below. Restored by checkout as instructed. Lock unchanged. Type check silent. The logged wait and suite shared one approval with separate logs. All 2279 passed in 206 files. No skip or todo. The list in log 062 accounts for every result.

logs/050-runtime.log c5cd7524184bbd8f60ceb35b727b2e52fdcc5acf5d97c5d3790942ebd3743bd5

~~~~~~~
cd tui || exit 1
export PATH="/Users/michaeldaley/.bun/bin:$PATH"
b=$(command -v bun) && print -r -- "$b" && [[ "$b" = /Users/michaeldaley/.bun/bin/bun ]] || exit 1
x=$(command -v bunx) && print -r -- "$x" && [[ "$x" = /Users/michaeldaley/.bun/bin/bunx ]] || exit 1
l=$(readlink /Users/michaeldaley/.bun/bin/bunx) && print -r -- "$l" && [[ "$l" = bun ]] || exit 1
h=$(shasum -a 256 "$b") && print -r -- "$h" && [[ "$h" = "35d20dd0263e5c950194434b925454fdfa9ba6e4467da960410fa05b08a7a5b5  $b" ]] || exit 1
v=$(bun --version) && print -r -- "$v" && [[ "$v" = 1.4.2 ]] || exit 1
r=$(bun -e 'process.stdout.write(Bun.revision)') && print -r -- "$r" && [[ "$r" = 744846f844374847c902b5e7fd59b4342a51ef99 ]]
 1:34  up  5:39, 3 users, load averages: 1.84 1.83 2.15
Sat Jan  2 06:34:43 UTC 2027
/Users/michaeldaley/.bun/bin/bun
/Users/michaeldaley/.bun/bin/bunx
bun
35d20dd0263e5c950194434b925454fdfa9ba6e4467da960410fa05b08a7a5b5  /Users/michaeldaley/.bun/bin/bun
1.4.2
744846f844374847c902b5e7fd59b4342a51ef99
Sat Jan  2 06:34:44 UTC 2027
exit status 0
~~~~~~~


logs/051-install.log ccf3223b51da73a6e8469f770f5a5eda14185cddf92cc8560ab84e2f2a13581a

~~~~~~~
cd tui || exit 1
export PATH="/Users/michaeldaley/.bun/bin:$PATH"
b=$(command -v bun) && print -r -- "$b" && [[ "$b" = /Users/michaeldaley/.bun/bin/bun ]] || exit 1
x=$(command -v bunx) && print -r -- "$x" && [[ "$x" = /Users/michaeldaley/.bun/bin/bunx ]] || exit 1
l=$(readlink /Users/michaeldaley/.bun/bin/bunx) && print -r -- "$l" && [[ "$l" = bun ]] || exit 1
h=$(shasum -a 256 "$b") && print -r -- "$h" && [[ "$h" = "35d20dd0263e5c950194434b925454fdfa9ba6e4467da960410fa05b08a7a5b5  $b" ]] || exit 1
bun install --frozen-lockfile
 1:34  up  5:39, 3 users, load averages: 1.77 1.81 2.15
Sat Jan  2 06:34:50 UTC 2027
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

51 packages installed [128.00ms]
Sat Jan  2 06:34:50 UTC 2027
exit status 0
~~~~~~~


logs/052-lock.log 77bfa2eab3176e862823d8712e005feb8f03155151069c47410031a91c7e2dd0

~~~~~~~
shasum -a 256 tui/bun.lock
 1:34  3 users, load averages: 1.72 1.80 2.14
a4456b4e2133404912b477ccf0196e4cfa41aed132f117d5ef85d4a25ce99830  tui/bun.lock
exit status 0
~~~~~~~


logs/053-status.log 71974a2c1b2cd60265f6761a71c32794e1bd62d02d0dd758423d117338fd7d7c

~~~~~~~
git -C tui status --porcelain --untracked-files=all
 1:34  3 users, load averages: 1.72 1.80 2.14
 M packages/founder-act/src/main.ts
exit status 0
~~~~~~~


logs/054-mode.log 0325dd35947869bb0811dd19c77c3d8d51a8920b97ee65ec730db3b148285656

~~~~~~~
git -C tui diff -- packages/founder-act/src/main.ts
 1:34  3 users, load averages: 1.72 1.80 2.14
diff --git a/packages/founder-act/src/main.ts b/packages/founder-act/src/main.ts
old mode 100644
new mode 100755
exit status 0
~~~~~~~


logs/055-restore.log 2bd539633a872611124e1ca74f4556faf772440be17f6d6546bdf7c3990b7bed

~~~~~~~
git -C tui checkout -- packages/founder-act/src/main.ts
 1:35  3 users, load averages: 1.82 1.82 2.14
exit status 0
~~~~~~~


logs/056-clean.log 255275b8771e582d78b57d04db7b37b32100c7ab409ac8fcfb71db53cb088d0a

~~~~~~~
git -C tui status --porcelain --untracked-files=all
 1:35  3 users, load averages: 1.82 1.82 2.14
exit status 0
~~~~~~~


logs/057-tsc.log 731605a9ddac9f09c3f1b87ba12356759f8a06f67a06c1777ae180a154a44e2b

~~~~~~~
cd tui || exit 1
export PATH="/Users/michaeldaley/.bun/bin:$PATH"
b=$(command -v bun) && print -r -- "$b" && [[ "$b" = /Users/michaeldaley/.bun/bin/bun ]] || exit 1
x=$(command -v bunx) && print -r -- "$x" && [[ "$x" = /Users/michaeldaley/.bun/bin/bunx ]] || exit 1
l=$(readlink /Users/michaeldaley/.bun/bin/bunx) && print -r -- "$l" && [[ "$l" = bun ]] || exit 1
h=$(shasum -a 256 "$b") && print -r -- "$h" && [[ "$h" = "35d20dd0263e5c950194434b925454fdfa9ba6e4467da960410fa05b08a7a5b5  $b" ]] || exit 1
bunx tsc --noEmit
 1:48  up  5:53, 4 users, load averages: 1.16 1.61 1.81
Sat Jan  2 06:48:42 UTC 2027
/Users/michaeldaley/.bun/bin/bun
/Users/michaeldaley/.bun/bin/bunx
bun
35d20dd0263e5c950194434b925454fdfa9ba6e4467da960410fa05b08a7a5b5  /Users/michaeldaley/.bun/bin/bun
Sat Jan  2 06:48:44 UTC 2027
exit status 0
~~~~~~~


logs/058-runtime.log 0abd3f16b63047edc3028fb6067fcfc88aad6dc58f3245cbccb6798e58af5dad

~~~~~~~
cd tui || exit 1
export PATH="/Users/michaeldaley/.bun/bin:$PATH"
b=$(command -v bun) && print -r -- "$b" && [[ "$b" = /Users/michaeldaley/.bun/bin/bun ]] || exit 1
x=$(command -v bunx) && print -r -- "$x" && [[ "$x" = /Users/michaeldaley/.bun/bin/bunx ]] || exit 1
l=$(readlink /Users/michaeldaley/.bun/bin/bunx) && print -r -- "$l" && [[ "$l" = bun ]] || exit 1
h=$(shasum -a 256 "$b") && print -r -- "$h" && [[ "$h" = "35d20dd0263e5c950194434b925454fdfa9ba6e4467da960410fa05b08a7a5b5  $b" ]] || exit 1
v=$(bun --version) && print -r -- "$v" && [[ "$v" = 1.4.2 ]] || exit 1
r=$(bun -e 'process.stdout.write(Bun.revision)') && print -r -- "$r" && [[ "$r" = 744846f844374847c902b5e7fd59b4342a51ef99 ]]
 1:48  up  5:53, 4 users, load averages: 1.15 1.60 1.81
Sat Jan  2 06:48:46 UTC 2027
/Users/michaeldaley/.bun/bin/bun
/Users/michaeldaley/.bun/bin/bunx
bun
35d20dd0263e5c950194434b925454fdfa9ba6e4467da960410fa05b08a7a5b5  /Users/michaeldaley/.bun/bin/bun
1.4.2
744846f844374847c902b5e7fd59b4342a51ef99
Sat Jan  2 06:48:46 UTC 2027
exit status 0
~~~~~~~


logs/059-wait.log a38eafa39121331881e7bb2e5dc0446b020b77809b679d17a7436278ae4de85a

~~~~~~~
for i in {0..40}; do
reading=$(uptime) || exit 2
print -r -- "$reading"
print -r -- "$reading" | awk '/load averages:/ && $(NF-2) ~ /^[0-9]+[.][0-9]+$/ && $(NF-2)+0<2 {ok=1} END {exit !ok}' && exit 0
(( i == 40 )) && exit 1
sleep 30
done
 1:49  up  5:54, 4 users, load averages: 1.06 1.55 1.79
exit status 0
~~~~~~~


logs/060-baseline.log 8cb1de07a9d5c6c4ff8d58d97ba211c9edb77803e3e4214b504cfc6d3a02293c

~~~~~~~
cd tui || exit 1
export PATH="/Users/michaeldaley/.bun/bin:$PATH"
b=$(command -v bun) && print -r -- "$b" && [[ "$b" = /Users/michaeldaley/.bun/bin/bun ]] || exit 1
x=$(command -v bunx) && print -r -- "$x" && [[ "$x" = /Users/michaeldaley/.bun/bin/bunx ]] || exit 1
l=$(readlink /Users/michaeldaley/.bun/bin/bunx) && print -r -- "$l" && [[ "$l" = bun ]] || exit 1
h=$(shasum -a 256 "$b") && print -r -- "$h" && [[ "$h" = "35d20dd0263e5c950194434b925454fdfa9ba6e4467da960410fa05b08a7a5b5  $b" ]] || exit 1
bun test
 1:49  up  5:54, 4 users, load averages: 1.06 1.55 1.79
Sat Jan  2 06:49:01 UTC 2027
/Users/michaeldaley/.bun/bin/bun
/Users/michaeldaley/.bun/bin/bunx
bun
35d20dd0263e5c950194434b925454fdfa9ba6e4467da960410fa05b08a7a5b5  /Users/michaeldaley/.bun/bin/bun
bun test v1.4.2 (744846f84)

(lines omitted)
 2279 pass
 0 fail
 29520 expect() calls
Ran 2279 tests across 206 files. [402.78s]
Sat Jan  2 06:55:44 UTC 2027
exit status 0
~~~~~~~


logs/063-clean.log ee3c20dcb7603a86d63033a64e4a73e3c9e16f88b2dfa55e203c19953c014ac7

~~~~~~~
git -C tui status --porcelain --untracked-files=all
 1:55  5 users, load averages: 2.19 2.20 2.04
exit status 0
~~~~~~~

Each entry gives the log, SHA-256, first uptime, UTC times when recorded and exit status. The log begins with the command.

- 001-version.log 8e636a475b5ecab7273c5001ef07792cacde0ce69b49964043718da4a56249bd  1:32  3 users, load averages: 1.39 1.83 2.22 exit status 0
- 002-pwd.log ff5a3b8aa971179f7296f5b3809e36fd33ce729bea48c05744002983c500713d  1:32  3 users, load averages: 1.65 1.86 2.23 exit status 0
- 003-branch.log 72e184835db3d9f782a38dff4e4a1c83e93c6852b5fdbe7d39632cfb7ec5fb1d  1:32  3 users, load averages: 1.65 1.86 2.23 exit status 0
- 004-head.log 41dc1f7d2f45647b9ff25eea872ada5f0ffea56f88d8f73a53649a1a96811767  1:32  3 users, load averages: 1.65 1.86 2.23 exit status 0
- 005-name.log 70a507a2876e9adea2954ba3ee52e88188108549becb52e825e29e5cf281dfd8  1:32  3 users, load averages: 1.65 1.86 2.23 exit status 0
- 006-email.log a17a35706e3b5e50f0473ba2f3f92460c508a443e9f7983f3664a5f74d04893b  1:32  3 users, load averages: 1.65 1.86 2.23 exit status 0
- 007-runtime.log 45d3e6f66996f9c4b5ab3ce0ef5fba1a767456d62a00c5968cb56c34743b4525  1:32  up  5:37, 3 users, load averages: 1.55 1.83 2.22 Sat Jan  2 06:32:33 UTC 2027 Sat Jan  2 06:32:34 UTC 2027 exit status 0
- 008-layers.log ec24c4d3c33664e6918a0bda492c7ae6e096f6a50bc6e0392615320d146add44  1:32  3 users, load averages: 1.63 1.84 2.21 exit status 0
- 009-tree.log 793ed45ef16b3b53cd31223fb968915d4dbf0c6a1b7b08ff26d20b7de2447970  1:32  3 users, load averages: 1.63 1.84 2.21 exit status 0
- 010-status.log 29d032aaff0afb19c3c173eb1092a1e6b81b53be76a9e89ec4023ac430465f02  1:32  3 users, load averages: 1.63 1.84 2.21 exit status 0
- 011-ancestors.log 1e8f277129ce711f5a0715d82f197f8da1a4f240f080e7e14df13a0be2e40c9c  1:32  3 users, load averages: 1.63 1.84 2.21 exit status 1
- 012-home-agents.log b41bd39f1eb3cf3c0c2af83545282c7be022962e5c2d30b87e965f4533fb5f24  1:32  3 users, load averages: 1.74 1.86 2.22 exit status 0
- 013-main.log 4587c905a338ba04b589183662eec94d040792ae396345862444481615c3758a  1:33  3 users, load averages: 1.68 1.84 2.20 exit status 0
- 014-parents.log e665d983429ebb40b87cd8692232e22ef866d192fae622eeb5ea69c472caba97  1:33  3 users, load averages: 1.68 1.84 2.20 exit status 0
- 015-filing.log 2210c45e53088af1d0593bea2ff1ae4a1a47360aa691399d51855a9fd930a17d  1:33  3 users, load averages: 1.68 1.84 2.20 exit status 0
- 016-base.log 5e775993df12f19148e6645e20e998fa33bdd13ff2f5f27732f2fd65a40410a0  1:33  3 users, load averages: 1.68 1.84 2.20 exit status 0
- 017-prior.log f20d2c5d54dd44519cc3c8a1332ae3d6586ea41862cf2f63b70f639f12c53a24  1:33  3 users, load averages: 1.68 1.84 2.20 exit status 0
- 018-upstream.log 6c57a57a2dd180ef7f5e04a2ad9f0e1de0ba558d03c11e50eb743c828212da84  1:33  3 users, load averages: 1.68 1.84 2.20 exit status 0
- 019-refs.log 41c19055b166f14287d62643797c45cc9b5ba2863076143db88f7b8ef34a31fe  1:33  3 users, load averages: 1.68 1.84 2.20 exit status 0
- 020-history.log 40b6e4ca7d4e4fd9735227d6543d718672f7a466c94d810bcbc3603f80c6fd60  1:33  3 users, load averages: 1.68 1.84 2.20 exit status 0
- 021-clean.log 129da6a457150c0e3d7148ba144623eb5e5a676d008e70419b4d5047cd2ca45d  1:33  3 users, load averages: 1.68 1.84 2.20 exit status 0
- 022-stash.log 25073723c3f63d2aac6e73d0e58ec170f5056720e50f5f8a5103310cc3010eea  1:33  3 users, load averages: 1.68 1.84 2.20 exit status 0
- 023-absent.log a6a342f76273834ef03280f3ed30dca38dcf654035b37d323352b48702caa513  1:33  3 users, load averages: 1.68 1.84 2.20 exit status 0
- 024-folders.log dd20eab93ce4eda231faecd7fa36f1468ae9dea36dca9444d8f160ab143f363d  1:33  3 users, load averages: 1.68 1.84 2.20 exit status 0
- 025-prompt.log 6c4a9b743e0f9c60f52bd3d938e48d6e21878d8fd858cf760a92ae869d60b2f1  1:33  3 users, load averages: 1.68 1.84 2.20 exit status 0
- 026-files.log 818f5373d7b64ce705758b2c8d2bdfa605a73ccacedcc7c327d7c0c6c4864935  1:33  3 users, load averages: 1.68 1.84 2.20 exit status 0
- 027-m6.log 721e32691b90f492f552e308250f0204cf83fe16583448827ff0b8e92143fdf0  1:33  3 users, load averages: 1.68 1.84 2.20 exit status 0
- 028-m6-files.log 9c4c6bbbecf915a17f4154e08972307053208e6b8e3611805a0779098f9f6289  1:33  3 users, load averages: 1.68 1.84 2.20 exit status 0
- 029-manifest.log 9ada1a90739560ca509880bea25460c1822f91605e4d190877b0f9cae0a4b9de  1:33  3 users, load averages: 1.68 1.84 2.20 exit status 0
- 030-act.log 0f4ba20ec5b0b025f8fb7b9b4eef0add808b93c60dc32918edabbdb78e82068b  1:33  3 users, load averages: 1.63 1.82 2.19 exit status 0
- 031-main-hashes.log d7141c4b2324f090d9a3e9e0142e9b123ad762c9046fc88dcc2a29e9fdc14dc7  1:33  3 users, load averages: 1.50 1.79 2.18 exit status 0
- 032-authority-hashes.log 13695da8cfd4a3172df251ab3b12e5a971ed73952c68994086e2cf016bb9b2c7  1:33  3 users, load averages: 1.35 1.75 2.16 exit status 0
- 033-decisions.log d1e16760e4fb1edcc51eb528375ed8404434b3631ece123e1545f89f1b8a8fef  1:33  3 users, load averages: 1.52 1.77 2.16 exit status 0
- 034-instructions.log 79ace5f4193e8d859ccebdde6062d3a8a9c890425516ab0a4441f4899c3e5abb  1:33  3 users, load averages: 1.56 1.78 2.16 exit status 0
- 035-earlier.log 12bc195703395c352a81457df21f40a2a76de6379a33d1121b3f0049ab9e2e68  1:33  3 users, load averages: 1.48 1.75 2.15 exit status 0
- 036-records.log 9f745df41bb357c41c3f05285f531fd006e55170d1b26f72f77f98352e6004a8  1:33  3 users, load averages: 1.48 1.75 2.15 Mon Dec 28 22:20:17 UTC 2026 Mon Dec 28 22:20:17 UTC 2026 Mon Dec 28 22:20:17 UTC 2026 to Mon Dec 28 22:20:17 UTC 2026 Mon Dec 28 22:21:36 UTC 2026 to Mon Dec 28 22:21:37 UTC 2026 Mon Dec 28 22:24:55 UTC 2026 to Mon Dec 28 22:24:58 UTC 2026 Mon Dec 28 22:25:09 UTC 2026 to Mon Dec 28 22:25:10 UTC 2026 Mon Dec 28 22:28:37 UTC 2026 to Mon Dec 28 22:35:26 UTC 2026 Mon Dec 28 22:49:23 UTC 2026 Mon Dec 28 22:49:36 UTC 2026 Mon Dec 28 22:50:13 UTC 2026 Mon Dec 28 22:50:24 UTC 2026 Mon Dec 28 23:20:08 UTC 2026 Mon Dec 28 23:20:20 UTC 2026 Mon Dec 28 23:23:55 UTC 2026 Mon Dec 28 23:24:07 UTC 2026 Mon Dec 28 23:31:04 UTC 2026 Mon Dec 28 23:31:04 UTC 2026 Mon Dec 28 23:31:29 UTC 2026 Mon Dec 28 23:31:41 UTC 2026 Mon Dec 28 23:31:51 UTC 2026 Mon Dec 28 23:31:52 UTC 2026 Mon Dec 28 22:36:55 UTC 2026 to Mon Dec 28 22:36:55 UTC 2026 Mon Dec 28 22:36:55 UTC 2026 to Mon Dec 28 22:36:56 UTC 2026 Mon Dec 28 22:36:56 UTC 2026 to Mon Dec 28 22:36:56 UTC 2026 Mon Dec 28 22:36:56 UTC 2026 to Mon Dec 28 22:36:56 UTC 2026 Mon Dec 28 22:36:56 UTC 2026 to Mon Dec 28 22:36:56 UTC 2026 Mon Dec 28 22:37:02 UTC 2026 to Mon Dec 28 22:37:02 UTC 2026 Mon Dec 28 22:37:02 UTC 2026 to Mon Dec 28 22:37:03 UTC 2026 Mon Dec 28 22:37:03 UTC 2026 to Mon Dec 28 22:37:03 UTC 2026 Mon Dec 28 22:37:04 UTC 2026 to Mon Dec 28 22:37:04 UTC 2026 Mon Dec 28 22:37:04 UTC 2026 to Mon Dec 28 22:37:04 UTC 2026 Mon Dec 28 22:37:04 UTC 2026 to Mon Dec 28 22:37:04 UTC 2026 Mon Dec 28 22:37:04 UTC 2026 to Mon Dec 28 22:37:04 UTC 2026 Mon Dec 28 22:37:04 UTC 2026 to Mon Dec 28 22:37:04 UTC 2026 Mon Dec 28 22:37:38 UTC 2026 to Mon Dec 28 22:37:38 UTC 2026 Mon Dec 28 22:37:38 UTC 2026 to Mon Dec 28 22:37:38 UTC 2026 Mon Dec 28 22:37:38 UTC 2026 to Mon Dec 28 22:37:38 UTC 2026 Mon Dec 28 22:37:38 UTC 2026 to Mon Dec 28 22:37:38 UTC 2026 Mon Dec 28 22:41:49 UTC 2026 to Mon Dec 28 22:41:49 UTC 2026 Mon Dec 28 22:42:54 UTC 2026 to Mon Dec 28 22:43:06 UTC 2026 Mon Dec 28 22:43:43 UTC 2026 to Mon Dec 28 22:43:46 UTC 2026 Mon Dec 28 22:43:50 UTC 2026 to Mon Dec 28 22:43:50 UTC 2026 Mon Dec 28 22:43:50 UTC 2026 to Mon Dec 28 22:43:50 UTC 2026 Mon Dec 28 22:43:50 UTC 2026 to Mon Dec 28 22:43:50 UTC 2026 Mon Dec 28 22:43:50 UTC 2026 to Mon Dec 28 22:43:50 UTC 2026 Mon Dec 28 22:43:51 UTC 2026 to Mon Dec 28 22:43:51 UTC 2026 Mon Dec 28 22:43:55 UTC 2026 to Mon Dec 28 22:43:55 UTC 2026 Mon Dec 28 22:43:55 UTC 2026 to Mon Dec 28 22:43:55 UTC 2026 Mon Dec 28 22:43:55 UTC 2026 to Mon Dec 28 22:43:55 UTC 2026 Mon Dec 28 22:43:55 UTC 2026 to Mon Dec 28 22:43:55 UTC 2026 Mon Dec 28 22:44:08 UTC 2026 to Mon Dec 28 22:44:09 UTC 2026 Mon Dec 28 22:45:34 UTC 2026 to Mon Dec 28 22:45:34 UTC 2026 Mon Dec 28 22:49:23 UTC 2026 to Mon Dec 28 22:49:36 UTC 2026 Mon Dec 28 22:49:43 UTC 2026 to Mon Dec 28 22:49:43 UTC 2026 Mon Dec 28 22:49:43 UTC 2026 to Mon Dec 28 22:49:43 UTC 2026 Mon Dec 28 22:49:43 UTC 2026 to Mon Dec 28 22:49:43 UTC 2026 Mon Dec 28 22:50:04 UTC 2026 to Mon Dec 28 22:50:04 UTC 2026 Mon Dec 28 22:50:13 UTC 2026 to Mon Dec 28 22:50:24 UTC 2026 Mon Dec 28 22:50:27 UTC 2026 to Mon Dec 28 22:50:27 UTC 2026 Mon Dec 28 22:50:27 UTC 2026 to Mon Dec 28 22:50:27 UTC 2026 Mon Dec 28 22:50:27 UTC 2026 to Mon Dec 28 22:50:28 UTC 2026 Mon Dec 28 23:20:06 UTC 2026 to Mon Dec 28 23:20:06 UTC 2026 Mon Dec 28 23:20:08 UTC 2026 to Mon Dec 28 23:20:20 UTC 2026 Mon Dec 28 23:20:24 UTC 2026 to Mon Dec 28 23:20:24 UTC 2026 Mon Dec 28 23:20:24 UTC 2026 to Mon Dec 28 23:20:24 UTC 2026 Mon Dec 28 23:20:24 UTC 2026 to Mon Dec 28 23:20:24 UTC 2026 Mon Dec 28 23:23:12 UTC 2026 to Mon Dec 28 23:23:12 UTC 2026 Mon Dec 28 23:23:55 UTC 2026 to Mon Dec 28 23:24:07 UTC 2026 Mon Dec 28 23:24:11 UTC 2026 to Mon Dec 28 23:24:11 UTC 2026 Mon Dec 28 23:24:11 UTC 2026 to Mon Dec 28 23:24:11 UTC 2026 Mon Dec 28 23:24:11 UTC 2026 to Mon Dec 28 23:24:11 UTC 2026 Mon Dec 28 23:30:57 UTC 2026 to Mon Dec 28 23:30:57 UTC 2026 Mon Dec 28 23:31:04 UTC 2026 to Mon Dec 28 23:31:04 UTC 2026 Mon Dec 28 23:31:08 UTC 2026 to Mon Dec 28 23:31:08 UTC 2026 Mon Dec 28 23:31:08 UTC 2026 to Mon Dec 28 23:31:08 UTC 2026 Mon Dec 28 23:31:08 UTC 2026 to Mon Dec 28 23:31:08 UTC 2026 Mon Dec 28 23:31:27 UTC 2026 to Mon Dec 28 23:31:27 UTC 2026 Mon Dec 28 23:31:29 UTC 2026 to Mon Dec 28 23:31:41 UTC 2026 Mon Dec 28 23:31:51 UTC 2026 to Mon Dec 28 23:31:52 UTC 2026 Mon Dec 28 23:31:57 UTC 2026 to Mon Dec 28 23:31:57 UTC 2026 Mon Dec 28 23:31:57 UTC 2026 to Mon Dec 28 23:31:57 UTC 2026 Mon Dec 28 23:31:57 UTC 2026 to Mon Dec 28 23:31:57 UTC 2026 Mon Dec 28 23:31:57 UTC 2026 to Mon Dec 28 23:31:57 UTC 2026 Mon Dec 28 23:31:57 UTC 2026 to Mon Dec 28 23:31:57 UTC 2026 Mon Dec 28 23:32:47 UTC 2026 to Mon Dec 28 23:32:47 UTC 2026 Mon Dec 28 23:32:49 UTC 2026 to Mon Dec 28 23:32:49 UTC 2026 Mon Dec 28 23:32:53 UTC 2026 to Mon Dec 28 23:32:53 UTC 2026 Mon Dec 28 23:32:53 UTC 2026 to Mon Dec 28 23:32:53 UTC 2026 Mon Dec 28 23:32:53 UTC 2026 to Mon Dec 28 23:32:53 UTC 2026 Mon Dec 28 23:32:53 UTC 2026 to Mon Dec 28 23:32:53 UTC 2026 Mon Dec 28 23:32:57 UTC 2026 to Mon Dec 28 23:32:57 UTC 2026 Mon Dec 28 23:32:57 UTC 2026 to Mon Dec 28 23:32:57 UTC 2026 Mon Dec 28 23:35:54 UTC 2026 to Mon Dec 28 23:35:57 UTC 2026 Mon Dec 28 23:38:23 UTC 2026 to Mon Dec 28 23:38:23 UTC 2026 Mon Dec 28 23:40:10 UTC 2026 to Mon Dec 28 23:47:18 UTC 2026 Mon Dec 28 23:47:22 UTC 2026 to Mon Dec 28 23:47:22 UTC 2026 Mon Dec 28 23:47:22 UTC 2026 to Mon Dec 28 23:47:22 UTC 2026 Mon Dec 28 23:47:30 UTC 2026 to Mon Dec 28 23:47:31 UTC 2026 Mon Dec 28 23:47:31 UTC 2026 to Mon Dec 28 23:47:31 UTC 2026 Mon Dec 28 23:47:31 UTC 2026 to Mon Dec 28 23:47:31 UTC 2026 Mon Dec 28 23:47:31 UTC 2026 to Mon Dec 28 23:47:31 UTC 2026 Mon Dec 28 23:47:31 UTC 2026 to Mon Dec 28 23:47:31 UTC 2026 Mon Dec 28 23:47:31 UTC 2026 to Mon Dec 28 23:47:31 UTC 2026 Mon Dec 28 23:47:31 UTC 2026 to Mon Dec 28 23:47:31 UTC 2026 Mon Dec 28 23:47:31 UTC 2026 to Mon Dec 28 23:47:31 UTC 2026 Mon Dec 28 23:47:31 UTC 2026 to Mon Dec 28 23:47:31 UTC 2026 Mon Dec 28 23:47:31 UTC 2026 to Mon Dec 28 23:47:31 UTC 2026 Mon Dec 28 23:47:31 UTC 2026 to Mon Dec 28 23:47:31 UTC 2026 Mon Dec 28 23:47:36 UTC 2026 to Mon Dec 28 23:47:36 UTC 2026 Mon Dec 28 23:47:36 UTC 2026 to Mon Dec 28 23:47:36 UTC 2026 Mon Dec 28 23:47:36 UTC 2026 to Mon Dec 28 23:47:36 UTC 2026 Mon Dec 28 23:47:36 UTC 2026 to Mon Dec 28 23:47:36 UTC 2026 Tue Dec 15 16:19:28 UTC 2026 Tue Dec 15 16:19:28 UTC 2026 Tue Dec 15 16:39:41 UTC 2026 Tue Dec 15 16:39:41 UTC 2026 Tue Dec 15 16:39:43 UTC 2026 Tue Dec 15 16:39:44 UTC 2026 Tue Dec 15 16:40:20 UTC 2026 Tue Dec 15 16:40:23 UTC 2026 Tue Dec 15 16:40:24 UTC 2026 Tue Dec 15 16:40:24 UTC 2026 Tue Dec 15 16:40:25 UTC 2026 Tue Dec 15 16:47:08 UTC 2026 Tue Dec 15 18:29:11 UTC 2026 Tue Dec 15 18:29:11 UTC 2026 Tue Dec 15 18:29:11 UTC 2026 Tue Dec 15 18:29:11 UTC 2026 Tue Dec 15 16:52:15 UTC 2026 Tue Dec 15 17:07:57 UTC 2026 Tue Dec 15 17:15:04 UTC 2026 Tue Dec 15 17:15:04 UTC 2026 Tue Dec 15 17:15:04 UTC 2026 Tue Dec 15 17:15:04 UTC 2026 Tue Dec 15 17:15:09 UTC 2026 Tue Dec 15 17:15:09 UTC 2026 Tue Dec 15 17:15:09 UTC 2026 Tue Dec 15 17:15:09 UTC 2026 Tue Dec 15 17:15:13 UTC 2026 Tue Dec 15 17:15:53 UTC 2026 Tue Dec 15 17:15:53 UTC 2026 Tue Dec 15 17:15:53 UTC 2026 Tue Dec 15 17:15:53 UTC 2026 Tue Dec 15 17:17:38 UTC 2026 Tue Dec 15 17:17:38 UTC 2026 Tue Dec 15 17:17:38 UTC 2026 Tue Dec 15 17:17:38 UTC 2026 Tue Dec 15 17:17:41 UTC 2026 Tue Dec 15 17:17:41 UTC 2026 Tue Dec 15 17:17:41 UTC 2026 Tue Dec 15 17:22:10 UTC 2026 Tue Dec 15 17:23:20 UTC 2026 Tue Dec 15 17:23:20 UTC 2026 Tue Dec 15 17:23:20 UTC 2026 Tue Dec 15 17:23:20 UTC 2026 Tue Dec 15 17:26:39 UTC 2026 Tue Dec 15 17:26:39 UTC 2026 Tue Dec 15 17:26:39 UTC 2026 Tue Dec 15 17:26:39 UTC 2026 Tue Dec 15 17:30:24 UTC 2026 Tue Dec 15 17:30:24 UTC 2026 Tue Dec 15 17:30:24 UTC 2026 Tue Dec 15 17:30:24 UTC 2026 Tue Dec 15 17:39:53 UTC 2026 Tue Dec 15 17:39:53 UTC 2026 Tue Dec 15 17:39:53 UTC 2026 Tue Dec 15 17:39:53 UTC 2026 Tue Dec 15 17:40:00 UTC 2026 Tue Dec 15 17:40:00 UTC 2026 Tue Dec 15 17:40:00 UTC 2026 Tue Dec 15 17:40:00 UTC 2026 Tue Dec 15 17:40:07 UTC 2026 Tue Dec 15 17:43:58 UTC 2026 Tue Dec 15 17:44:02 UTC 2026 Tue Dec 15 17:44:09 UTC 2026 Tue Dec 15 17:44:09 UTC 2026 Tue Dec 15 17:44:09 UTC 2026 Tue Dec 15 17:44:18 UTC 2026 Tue Dec 15 17:44:18 UTC 2026 Tue Dec 15 18:28:48 UTC 2026 Tue Dec 15 16:19:00 UTC 2026 Tue Dec 15 16:19:00 UTC 2026 Tue Dec 15 16:19:28 UTC 2026 Tue Dec 15 16:19:28 UTC 2026 Tue Dec 15 16:31:53 UTC 2026 Tue Dec 15 16:31:53 UTC 2026 Mon Dec 14 01:17:27 UTC 2026 Mon Dec 14 01:24:12 UTC 2026 Sat Dec 12 16:53:23 UTC 2026 Sat Dec 12 17:00:11 UTC 2026 Sun Dec 13 23:58:10 UTC 2026 Mon Dec 14 00:04:51 UTC 2026 Mon Dec 14 01:17:27 UTC 2026 Mon Dec 14 01:24:12 UTC 2026 Tue Dec 15 16:39:41 UTC 2026 Tue Dec 15 16:39:41 UTC 2026 Tue Dec 15 16:39:43 UTC 2026 Tue Dec 15 16:39:44 UTC 2026 Tue Dec 15 16:40:20 UTC 2026 Tue Dec 15 16:40:23 UTC 2026 Tue Dec 15 16:40:24 UTC 2026 Tue Dec 15 16:40:24 UTC 2026 Tue Dec 15 16:40:25 UTC 2026 Tue Dec 15 16:47:08 UTC 2026 Tue Dec 15 16:49:08 UTC 2026 Tue Dec 15 16:49:09 UTC 2026 Tue Dec 15 16:49:23 UTC 2026 Tue Dec 15 16:49:23 UTC 2026 Tue Dec 15 16:49:27 UTC 2026 Tue Dec 15 16:49:27 UTC 2026 Tue Dec 15 16:50:03 UTC 2026 Tue Dec 15 16:50:03 UTC 2026 Tue Dec 15 16:51:55 UTC 2026 Tue Dec 15 16:51:55 UTC 2026 Tue Dec 15 16:51:56 UTC 2026 Tue Dec 15 16:51:59 UTC 2026 Tue Dec 15 16:52:00 UTC 2026 Tue Dec 15 16:52:15 UTC 2026 Tue Dec 15 16:56:24 UTC 2026 Tue Dec 15 16:56:25 UTC 2026 Tue Dec 15 16:56:25 UTC 2026 Tue Dec 15 16:56:25 UTC 2026 Tue Dec 15 16:56:26 UTC 2026 Tue Dec 15 16:56:26 UTC 2026 Tue Dec 15 16:56:26 UTC 2026 Tue Dec 15 16:56:26 UTC 2026 Tue Dec 15 16:56:27 UTC 2026 Tue Dec 15 16:56:27 UTC 2026 Tue Dec 15 16:56:27 UTC 2026 Tue Dec 15 16:56:27 UTC 2026 Tue Dec 15 16:56:28 UTC 2026 Tue Dec 15 16:56:28 UTC 2026 Tue Dec 15 16:56:28 UTC 2026 Tue Dec 15 16:56:28 UTC 2026 Tue Dec 15 16:56:29 UTC 2026 Tue Dec 15 16:56:29 UTC 2026 Tue Dec 15 16:56:29 UTC 2026 Tue Dec 15 16:56:29 UTC 2026 Tue Dec 15 16:56:30 UTC 2026 Tue Dec 15 16:56:30 UTC 2026 Tue Dec 15 16:56:30 UTC 2026 Tue Dec 15 16:56:30 UTC 2026 Tue Dec 15 16:56:31 UTC 2026 Tue Dec 15 16:56:31 UTC 2026 Tue Dec 15 16:56:31 UTC 2026 Tue Dec 15 16:56:31 UTC 2026 Tue Dec 15 16:56:32 UTC 2026 Tue Dec 15 16:56:32 UTC 2026 Tue Dec 15 16:56:32 UTC 2026 Tue Dec 15 16:56:32 UTC 2026 Tue Dec 15 16:56:33 UTC 2026 Tue Dec 15 16:56:33 UTC 2026 Tue Dec 15 16:56:34 UTC 2026 Tue Dec 15 16:56:34 UTC 2026 Tue Dec 15 16:56:34 UTC 2026 Tue Dec 15 16:56:34 UTC 2026 Tue Dec 15 16:56:35 UTC 2026 Tue Dec 15 16:56:35 UTC 2026 Tue Dec 15 16:56:35 UTC 2026 Tue Dec 15 16:56:35 UTC 2026 Tue Dec 15 16:56:40 UTC 2026 Tue Dec 15 16:56:40 UTC 2026 Tue Dec 15 16:56:50 UTC 2026 Tue Dec 15 16:56:50 UTC 2026 Tue Dec 15 17:06:48 UTC 2026 Tue Dec 15 17:06:48 UTC 2026 Tue Dec 15 17:06:49 UTC 2026 Tue Dec 15 17:06:49 UTC 2026 Tue Dec 15 17:06:49 UTC 2026 Tue Dec 15 17:06:49 UTC 2026 Tue Dec 15 17:06:50 UTC 2026 Tue Dec 15 17:06:50 UTC 2026 Tue Dec 15 17:06:51 UTC 2026 Tue Dec 15 17:06:51 UTC 2026 Tue Dec 15 17:06:51 UTC 2026 Tue Dec 15 17:06:51 UTC 2026 Tue Dec 15 17:06:52 UTC 2026 Tue Dec 15 17:06:52 UTC 2026 Tue Dec 15 17:06:52 UTC 2026 Tue Dec 15 17:06:52 UTC 2026 Tue Dec 15 17:06:53 UTC 2026 Tue Dec 15 17:06:53 UTC 2026 Tue Dec 15 17:06:53 UTC 2026 Tue Dec 15 17:06:53 UTC 2026 Tue Dec 15 17:06:54 UTC 2026 Tue Dec 15 17:06:54 UTC 2026 Tue Dec 15 17:06:54 UTC 2026 Tue Dec 15 17:06:54 UTC 2026 Tue Dec 15 17:06:55 UTC 2026 Tue Dec 15 17:06:55 UTC 2026 Tue Dec 15 17:06:55 UTC 2026 Tue Dec 15 17:06:55 UTC 2026 Tue Dec 15 17:06:56 UTC 2026 Tue Dec 15 17:06:56 UTC 2026 Tue Dec 15 17:06:57 UTC 2026 Tue Dec 15 17:06:57 UTC 2026 Tue Dec 15 17:06:57 UTC 2026 Tue Dec 15 17:06:57 UTC 2026 Tue Dec 15 17:06:58 UTC 2026 Tue Dec 15 17:06:58 UTC 2026 Tue Dec 15 17:06:58 UTC 2026 Tue Dec 15 17:06:58 UTC 2026 Tue Dec 15 17:06:59 UTC 2026 Tue Dec 15 17:06:59 UTC 2026 Tue Dec 15 17:06:59 UTC 2026 Tue Dec 15 17:06:59 UTC 2026 Tue Dec 15 17:07:00 UTC 2026 Tue Dec 15 17:07:00 UTC 2026 Tue Dec 15 17:07:00 UTC 2026 Tue Dec 15 17:07:00 UTC 2026 Tue Dec 15 17:07:01 UTC 2026 Tue Dec 15 17:07:01 UTC 2026 Tue Dec 15 17:07:01 UTC 2026 Tue Dec 15 17:07:01 UTC 2026 Tue Dec 15 17:07:02 UTC 2026 Tue Dec 15 17:07:02 UTC 2026 Tue Dec 15 17:07:02 UTC 2026 Tue Dec 15 17:07:02 UTC 2026 Tue Dec 15 17:07:03 UTC 2026 Tue Dec 15 17:07:03 UTC 2026 Tue Dec 15 17:07:03 UTC 2026 Tue Dec 15 17:07:03 UTC 2026 Tue Dec 15 17:07:04 UTC 2026 Tue Dec 15 17:07:04 UTC 2026 Tue Dec 15 17:07:04 UTC 2026 Tue Dec 15 17:07:04 UTC 2026 Tue Dec 15 17:07:05 UTC 2026 Tue Dec 15 17:07:05 UTC 2026 Tue Dec 15 17:07:05 UTC 2026 Tue Dec 15 17:07:05 UTC 2026 Tue Dec 15 17:07:06 UTC 2026 Tue Dec 15 17:07:06 UTC 2026 Tue Dec 15 17:07:06 UTC 2026 Tue Dec 15 17:07:06 UTC 2026 Tue Dec 15 17:07:07 UTC 2026 Tue Dec 15 17:07:07 UTC 2026 Tue Dec 15 17:07:08 UTC 2026 Tue Dec 15 17:07:08 UTC 2026 Tue Dec 15 17:07:08 UTC 2026 Tue Dec 15 17:07:08 UTC 2026 Tue Dec 15 17:07:09 UTC 2026 Tue Dec 15 17:07:09 UTC 2026 Tue Dec 15 17:07:09 UTC 2026 Tue Dec 15 17:07:09 UTC 2026 Tue Dec 15 17:07:10 UTC 2026 Tue Dec 15 17:07:10 UTC 2026 Tue Dec 15 17:07:10 UTC 2026 Tue Dec 15 17:07:10 UTC 2026 Tue Dec 15 17:07:11 UTC 2026 Tue Dec 15 17:07:11 UTC 2026 Tue Dec 15 17:07:11 UTC 2026 Tue Dec 15 17:07:11 UTC 2026 Tue Dec 15 17:07:12 UTC 2026 Tue Dec 15 17:07:12 UTC 2026 Tue Dec 15 17:07:12 UTC 2026 Tue Dec 15 17:07:12 UTC 2026 Tue Dec 15 17:07:13 UTC 2026 Tue Dec 15 17:07:13 UTC 2026 Tue Dec 15 17:07:13 UTC 2026 Tue Dec 15 17:07:13 UTC 2026 Tue Dec 15 17:07:14 UTC 2026 Tue Dec 15 17:07:14 UTC 2026 Tue Dec 15 17:07:14 UTC 2026 Tue Dec 15 17:07:14 UTC 2026 Tue Dec 15 17:07:15 UTC 2026 Tue Dec 15 17:07:15 UTC 2026 Tue Dec 15 17:07:21 UTC 2026 Tue Dec 15 17:07:21 UTC 2026 Tue Dec 15 17:07:25 UTC 2026 Tue Dec 15 17:07:25 UTC 2026 Tue Dec 15 17:07:57 UTC 2026 Tue Dec 15 17:07:57 UTC 2026 Tue Dec 15 17:15:01 UTC 2026 Tue Dec 15 17:15:01 UTC 2026 Tue Dec 15 17:15:03 UTC 2026 Tue Dec 15 17:15:04 UTC 2026 Tue Dec 15 17:15:04 UTC 2026 Tue Dec 15 17:15:04 UTC 2026 Tue Dec 15 17:15:04 UTC 2026 Tue Dec 15 17:15:04 UTC 2026 Tue Dec 15 17:15:06 UTC 2026 Tue Dec 15 17:15:06 UTC 2026 Tue Dec 15 17:15:08 UTC 2026 Tue Dec 15 17:15:09 UTC 2026 Tue Dec 15 17:15:09 UTC 2026 Tue Dec 15 17:15:09 UTC 2026 Tue Dec 15 17:15:09 UTC 2026 Tue Dec 15 17:15:09 UTC 2026 Tue Dec 15 17:15:10 UTC 2026 Tue Dec 15 17:15:10 UTC 2026 Tue Dec 15 17:15:12 UTC 2026 Tue Dec 15 17:15:13 UTC 2026 Tue Dec 15 17:15:14 UTC 2026 Tue Dec 15 17:15:53 UTC 2026 Tue Dec 15 17:15:53 UTC 2026 Tue Dec 15 17:15:53 UTC 2026 Tue Dec 15 17:15:53 UTC 2026 Tue Dec 15 17:15:53 UTC 2026 Tue Dec 15 17:17:35 UTC 2026 Tue Dec 15 17:17:35 UTC 2026 Tue Dec 15 17:17:37 UTC 2026 Tue Dec 15 17:17:38 UTC 2026 Tue Dec 15 17:17:38 UTC 2026 Tue Dec 15 17:17:38 UTC 2026 Tue Dec 15 17:17:38 UTC 2026 Tue Dec 15 17:17:38 UTC 2026 Tue Dec 15 17:17:39 UTC 2026 Tue Dec 15 17:17:39 UTC 2026 Tue Dec 15 17:17:41 UTC 2026 Tue Dec 15 17:17:41 UTC 2026 Tue Dec 15 17:17:41 UTC 2026 Tue Dec 15 17:17:41 UTC 2026 Tue Dec 15 17:17:47 UTC 2026 Tue Dec 15 17:17:47 UTC 2026 Tue Dec 15 17:18:35 UTC 2026 Tue Dec 15 17:18:35 UTC 2026 Tue Dec 15 17:20:26 UTC 2026 Tue Dec 15 17:20:28 UTC 2026 Tue Dec 15 17:20:31 UTC 2026 Tue Dec 15 17:20:31 UTC 2026 Tue Dec 15 17:21:22 UTC 2026 Tue Dec 15 17:21:27 UTC 2026 Tue Dec 15 17:21:39 UTC 2026 Tue Dec 15 17:21:39 UTC 2026 Tue Dec 15 17:21:39 UTC 2026 Tue Dec 15 17:21:39 UTC 2026 Tue Dec 15 17:22:10 UTC 2026 Tue Dec 15 17:22:10 UTC 2026 Tue Dec 15 17:23:12 UTC 2026 Tue Dec 15 17:23:12 UTC 2026 Tue Dec 15 17:23:14 UTC 2026 Tue Dec 15 17:23:20 UTC 2026 Tue Dec 15 17:23:20 UTC 2026 Tue Dec 15 17:23:20 UTC 2026 Tue Dec 15 17:23:20 UTC 2026 Tue Dec 15 17:23:20 UTC 2026 Tue Dec 15 17:26:32 UTC 2026 Tue Dec 15 17:26:32 UTC 2026 Tue Dec 15 17:26:33 UTC 2026 Tue Dec 15 17:26:39 UTC 2026 Tue Dec 15 17:26:39 UTC 2026 Tue Dec 15 17:26:39 UTC 2026 Tue Dec 15 17:26:39 UTC 2026 Tue Dec 15 17:26:39 UTC 2026 Tue Dec 15 17:30:17 UTC 2026 Tue Dec 15 17:30:17 UTC 2026 Tue Dec 15 17:30:18 UTC 2026 Tue Dec 15 17:30:24 UTC 2026 Tue Dec 15 17:30:24 UTC 2026 Tue Dec 15 17:30:24 UTC 2026 Tue Dec 15 17:30:24 UTC 2026 Tue Dec 15 17:30:24 UTC 2026 Tue Dec 15 17:39:46 UTC 2026 Tue Dec 15 17:39:47 UTC 2026 Tue Dec 15 17:39:47 UTC 2026 Tue Dec 15 17:39:53 UTC 2026 Tue Dec 15 17:39:53 UTC 2026 Tue Dec 15 17:39:53 UTC 2026 Tue Dec 15 17:39:53 UTC 2026 Tue Dec 15 17:39:53 UTC 2026 Tue Dec 15 17:39:54 UTC 2026 Tue Dec 15 17:39:54 UTC 2026 Tue Dec 15 17:39:54 UTC 2026 Tue Dec 15 17:40:00 UTC 2026 Tue Dec 15 17:40:00 UTC 2026 Tue Dec 15 17:40:00 UTC 2026 Tue Dec 15 17:40:00 UTC 2026 Tue Dec 15 17:40:00 UTC 2026 Tue Dec 15 17:40:01 UTC 2026 Tue Dec 15 17:40:01 UTC 2026 Tue Dec 15 17:40:02 UTC 2026 Tue Dec 15 17:40:07 UTC 2026 Tue Dec 15 17:43:58 UTC 2026 Tue Dec 15 17:43:58 UTC 2026 Tue Dec 15 17:44:00 UTC 2026 Tue Dec 15 17:44:02 UTC 2026 Tue Dec 15 17:44:04 UTC 2026 Tue Dec 15 17:44:09 UTC 2026 Tue Dec 15 17:44:09 UTC 2026 Tue Dec 15 17:44:09 UTC 2026 Tue Dec 15 17:44:18 UTC 2026 Tue Dec 15 17:44:18 UTC 2026 Tue Dec 15 17:56:26 UTC 2026 Tue Dec 15 17:56:26 UTC 2026 Tue Dec 15 18:09:11 UTC 2026 Tue Dec 15 18:09:12 UTC 2026 Tue Dec 15 18:09:12 UTC 2026 Tue Dec 15 18:09:12 UTC 2026 Tue Dec 15 18:09:13 UTC 2026 Tue Dec 15 18:09:15 UTC 2026 Tue Dec 15 18:18:27 UTC 2026 Tue Dec 15 18:18:27 UTC 2026 Tue Dec 15 18:21:57 UTC 2026 Tue Dec 15 18:28:48 UTC 2026 Tue Dec 15 18:29:11 UTC 2026 Tue Dec 15 18:29:11 UTC 2026 Tue Dec 15 18:29:11 UTC 2026 Tue Dec 15 18:29:11 UTC 2026 Tue Dec 15 18:29:11 UTC 2026 Tue Dec 15 18:29:11 UTC 2026 Tue Dec 15 18:29:11 UTC 2026 Tue Dec 15 18:29:11 UTC 2026 Tue Dec 15 18:29:11 UTC 2026 Tue Dec 15 18:29:11 UTC 2026 Tue Dec 15 18:29:11 UTC 2026 Tue Dec 15 18:29:11 UTC 2026 Tue Dec 15 18:29:11 UTC 2026 Tue Dec 15 18:29:11 UTC 2026 Tue Dec 15 18:29:11 UTC 2026 Tue Dec 15 18:29:11 UTC 2026 Tue Dec 15 18:29:11 UTC 2026 Tue Dec 15 18:29:11 UTC 2026 Tue Dec 15 18:29:11 UTC 2026 Tue Dec 15 18:29:11 UTC 2026 Tue Dec 15 18:29:11 UTC 2026 Tue Dec 15 18:29:11 UTC 2026 Tue Dec 15 18:29:11 UTC 2026 Tue Dec 15 18:29:11 UTC 2026 Tue Dec 15 18:29:11 UTC 2026 Tue Dec 15 18:29:11 UTC 2026 Tue Dec 15 18:29:11 UTC 2026 Tue Dec 15 18:29:11 UTC 2026 Tue Dec 15 18:29:11 UTC 2026 Mon Dec 14 01:17:27 UTC 2026 Mon Dec 14 01:24:12 UTC 2026 Tue Dec 15 18:29:11 UTC 2026 Tue Dec 15 18:29:18 UTC 2026 Tue Dec 15 18:29:18 UTC 2026 Tue Dec 15 18:30:12 UTC 2026 Mon Dec 14 01:17:27 UTC 2026 Mon Dec 14 01:24:12 UTC 2026 Tue Dec 15 18:30:13 UTC 2026 Tue Dec 15 18:30:18 UTC 2026 Tue Dec 15 18:30:18 UTC 2026 exit status 0
- 037-designs.log 6ee62ed094bc43fe2ce4447d79b8c677f4a6f219acac2f49dcdac3d254b42817  1:33  3 users, load averages: 1.48 1.75 2.15 exit status 0
- 038-signatures.log ed17a4367d9990d2b27186d3a499537f4cdfc146f208f7431384ea62a9fc94b1  1:33  3 users, load averages: 1.48 1.75 2.15 exit status 0
- 039-terms.log ae8f8796b6b6c82058b08ce892c25c08ef5025137c1b0f3040878370c6899440  1:33  3 users, load averages: 1.48 1.75 2.15 exit status 0
- 040-pins.log 8ab6cb1d3d681617418d09aee7658a39fb0a6a00e1bb9e33a879fda5fa7e070b  1:34  3 users, load averages: 1.77 1.81 2.16 exit status 0
- 041-lines.log 2c163bb6d376b2bf172ae23c8aeef67ddb409c91759b0a55e8a97db883a2f8fb  1:34  3 users, load averages: 1.79 1.81 2.16 exit status 0
- 042-uses.log 473c5c844dd3e90c2c7762304639c216b515d18b0a2b3ec5f9e1ee3faaac2ba1  1:34  3 users, load averages: 1.90 1.83 2.16 exit status 0
- 043-tty.log e93eee1c0140042869d105c397a90b5ae526cee9fff23da9116c3431d1f3f701  1:34  3 users, load averages: 1.90 1.83 2.16 exit status 0
- 044-endings.log 4e1a0db83c4e1b99cf4702f02ff3f20101db8f54ca23fda2a950aeee4028a2d9  1:34  3 users, load averages: 1.90 1.83 2.16 exit status 0
- 045-host.log 730ead0f2e56ff4e285f368799af7e023226a24269a8567d1aa424a3847889f1  1:34  3 users, load averages: 1.99 1.85 2.17 exit status 0
- 046-os.log 93a9a73a59c6d77860f45901ff0cd66254164dc9275f2e055087fad664ae4760  1:34  3 users, load averages: 1.99 1.85 2.17 exit status 0
- 047-build.log 0ffb9459b3accc5c8a1edd039ddfde712626a8c479ebe4f352433ab0cb6e8a9f  1:34  3 users, load averages: 1.99 1.85 2.17 exit status 0
- 048-node.log ab00622eb959b9a3f99241f4ac0a0fd3e7402bd7e13df06976e060499d62f687  1:34  3 users, load averages: 1.99 1.85 2.17 exit status 0
- 049-lock.log 12b74706106971758d562e4f52caf6608083e0edf581d9db807ecc4dae26678a  1:34  3 users, load averages: 1.99 1.85 2.17 exit status 0
- 050-runtime.log c5cd7524184bbd8f60ceb35b727b2e52fdcc5acf5d97c5d3790942ebd3743bd5  1:34  up  5:39, 3 users, load averages: 1.84 1.83 2.15 Sat Jan  2 06:34:43 UTC 2027 Sat Jan  2 06:34:44 UTC 2027 exit status 0
- 051-install.log ccf3223b51da73a6e8469f770f5a5eda14185cddf92cc8560ab84e2f2a13581a  1:34  up  5:39, 3 users, load averages: 1.77 1.81 2.15 Sat Jan  2 06:34:50 UTC 2027 Sat Jan  2 06:34:50 UTC 2027 exit status 0
- 052-lock.log 77bfa2eab3176e862823d8712e005feb8f03155151069c47410031a91c7e2dd0  1:34  3 users, load averages: 1.72 1.80 2.14 exit status 0
- 053-status.log 71974a2c1b2cd60265f6761a71c32794e1bd62d02d0dd758423d117338fd7d7c  1:34  3 users, load averages: 1.72 1.80 2.14 exit status 0
- 054-mode.log 0325dd35947869bb0811dd19c77c3d8d51a8920b97ee65ec730db3b148285656  1:34  3 users, load averages: 1.72 1.80 2.14 exit status 0
- 055-restore.log 2bd539633a872611124e1ca74f4556faf772440be17f6d6546bdf7c3990b7bed  1:35  3 users, load averages: 1.82 1.82 2.14 exit status 0
- 056-clean.log 255275b8771e582d78b57d04db7b37b32100c7ab409ac8fcfb71db53cb088d0a  1:35  3 users, load averages: 1.82 1.82 2.14 exit status 0
- 057-tsc.log 731605a9ddac9f09c3f1b87ba12356759f8a06f67a06c1777ae180a154a44e2b  1:48  up  5:53, 4 users, load averages: 1.16 1.61 1.81 Sat Jan  2 06:48:42 UTC 2027 Sat Jan  2 06:48:44 UTC 2027 exit status 0
- 058-runtime.log 0abd3f16b63047edc3028fb6067fcfc88aad6dc58f3245cbccb6798e58af5dad  1:48  up  5:53, 4 users, load averages: 1.15 1.60 1.81 Sat Jan  2 06:48:46 UTC 2027 Sat Jan  2 06:48:46 UTC 2027 exit status 0
- 059-wait.log a38eafa39121331881e7bb2e5dc0446b020b77809b679d17a7436278ae4de85a  1:49  up  5:54, 4 users, load averages: 1.06 1.55 1.79 exit status 0
- 060-baseline.log 8cb1de07a9d5c6c4ff8d58d97ba211c9edb77803e3e4214b504cfc6d3a02293c  1:49  up  5:54, 4 users, load averages: 1.06 1.55 1.79 Sat Jan  2 06:49:01 UTC 2027 Sat Jan  2 06:55:44 UTC 2027 exit status 0
- 061-helpers.log d93e93eac9ceb88173ed814665c1cf7f7ee95eda33cc04cec10c637dedcd8267  1:54  5 users, load averages: 1.78 2.14 2.01 exit status 0
- 062-start-list.log 7de6df73929c4c5253ca60edfb034f95fe3c8e13a2f39ebaf7f08eb882a750cc  1:55  5 users, load averages: 2.19 2.20 2.04 exit status 0
- 063-clean.log ee3c20dcb7603a86d63033a64e4a73e3c9e16f88b2dfa55e203c19953c014ac7  1:55  5 users, load averages: 2.19 2.20 2.04 exit status 0
- 064-temp.log 71f2bc3b429d452a7fc236149dd1c9b5e9c6f77f4f552ab3fe651a16bbf71960  1:55  5 users, load averages: 2.33 2.23 2.05 exit status 0
- 065-test-design.log eadf8ce867d3879866b74e8f53f7aff35a6e2e39d35538317ed18aecba5a63a9  1:56  5 users, load averages: 2.14 2.19 2.04 exit status 0
- 066-context.log 07c04ad20ca45d260b5ef2ecca43f38f6d28386454c2037ac2789ce8d377a65c  1:56  5 users, load averages: 2.05 2.17 2.03 exit status 0
- 067-evidence.log 7f118d3c5d2ac2d7d0c37e641a1ded0143ed01f1143455640fbfe1120334d977  1:56  5 users, load averages: 1.81 2.11 2.01 exit status 0
- 068-runtime-terms.log 8f56713faf9fdee0f0babc945371f420cadcdb4dd99f984c1c2a08d45f73c18d  1:56  5 users, load averages: 1.84 2.11 2.01 exit status 0

### Task detail

C1 under B10. Keep launch, arguments, environment and detached group creation. Replace the terminal with three Bun.spawn pipes and a small write, resize and close interface. Concurrent readers forward bytes immediately in per-stream order. Join EOFs before resolving ptyClosed. Reject read failures with an ordinary error so the legacy Linux PtyReadError exception cannot mask them. Cancel both readers and end input on close. Remove the early signalled close and release after the existing bounded wait for either exit path. Keep the 3000 ms diagnostic and failed join, frames and deadlines. Bun 1.4.2 may throw synchronously or reject write, flush or end later. Propagate immediate write failures, handle each returned promise immediately and latch failure for later writes. Resize does nothing and retains the host acknowledgement.

B15 item 4. Gate fixture-adapters raw mode and size on actual terminal support. Use signal zero to the negative own pid for live group leadership in stand-in, end-stand-in, m4-stand-in and transport-stand-in and in the scenarios and m2-offline shell wrappers. Keep unbridged's fixture argument and remove raw mode. Transport uses the wrapper and reports bytes alone. Refuse Claude terminal input with A4. Item 5 updates only the named CRLF, resize and transport assertions. Keep all refusal checks. Use offlineStart disposable roots and process.execPath scripts, synthetic inputs, recorded child ids and host facts.

C2 under B12. Keep detail internal. Carry typed preflight and build failures, extracting only a final surface and cause pair checked against shared and surface-specific literal lists. Emit known fields explicitly in order, preserving component-only bytes and statuses. Never interpolate raw detail. Exercise startCommand with composition replaced, and composition with supervisor functions replaced, restoring spies even on failure. Use a real offline stand-in failure for the execution-id check. No production start.

B14 test names by row and deliberate breaks. Rows 1, 5, 6 and 7 belong to child-streams.test.ts and the rest to m6-correction-3.test.ts. Each break is restored separately.

1. T1 child leads its group without a terminal on any descriptor — K1 restore original terminal.
2. T2 both surfaces attest and reach presentation — K1.
3. T3 a 100000 byte line arrives whole — K1.
4. T4 both streams precede drained and exited — K2 join stdout alone after the child closes stdout before delayed stderr.
5. T5 signalled close waits for settlement — K3 restore early close with controlled settlement.
6. T6 held streams fail closed and release — K4 omit cancellation in both host and voluntary exit cases with an outside holder released by file.
7. T7 unread input leaves the host clean — K5 leave late failure unhandled with 900000 bytes and inspect direct host status and errors.
8. T8 closed input contains the child without acknowledgement — K6 swallow immediate failure.
9. T9 Claude stderr fails reattestation — K7 drop stderr.
10. T10 resize is silent and subsequent input arrives — K8 throw on resize.
11. T11 start reports known failures in both forms — K9 omit cause.
12. T12 start excludes execution ids and invalid pairs — K10 print detail for component and K11 bypass lists.

## Closing record

C1 is 9e3503671acee58936e83da3c54c5bbbc684546f and C2 is 7d60f68f962be4056ee676618141f4aa9dfc025d. The opening commit is 4e25ddffb38f4e9c3361a0f5d98e0bcfd3d6b2af. The full run used C2. The closing commit changes this log alone. All quoted diffs here have trailing whitespace removed. Log references give SHA-256. A gap marker replaces the long line of terminal bells in each K1 offline failure. The underlying logs are complete.

### Changes to task detail, rulings and deviations

DEC-20261129-01 B11 items 1 to 5 apply through DEC-20261215-01 B10 and DEC-20261228-01 B8 as read by DEC-20261231-01 B4. DEC-20261023-01 B4 governs my own fixes. No committed correction needed a later code fix.

Under B11 item 5 the opening generator left a space after each quote heading. Log 070 caught it and 071 confirmed removal before commit. The opening's reference to independent child reaping describes the original plan. Addendum 1 B2 now couples successful settlement to the exit or its new bound. No earlier log was edited.

In C1 a replacement touched the resize frame expectation as well as the child observation. I restored the frame before testing or committing. Only dispatch.test.ts line 14 remains changed. Logs 074 to 076 show the edit and restoration. The Claude stderr scenario writes one diagnostic and exits after 200 ms if still running so K7 reaches an observable failure without waiting out an attestation deadline. Its normal path sends no success event. The standalone Phase 3A child still uses its fixture argument. The transport helper relies on the m2 wrapper and its stand-in.

B11 items 1 and 3. T4 and T7 missed both final facts. I retained the failure, ran the two files separately twenty times each, and observed the same failure 20/20 in each. The temporary T7 diagnostic exposed ENOENT in the macOS lookup when pipes closed before reaping. The host received only the stand-in PATH. The diff in 091 exited 1 because the files differed. The restore in 094 compared equal. No approval source or system directory was added to PATH. The failing run, diagnostic and exact per-run evidence follow. The repeated failures are retained verbatim in logs 088 and 090, with every summary and status.


logs/085-c1.log a68b968300261f984f34c1829518a589924ce4e009ce91775d61fefb923fa775

~~~~~~~
cd tui || exit 1
export PATH="/Users/michaeldaley/.bun/bin:$PATH"
b=$(command -v bun) && [[ "$b" = /Users/michaeldaley/.bun/bin/bun ]] || exit 1
x=$(command -v bunx) && [[ "$x" = /Users/michaeldaley/.bun/bin/bunx ]] || exit 1
l=$(readlink /Users/michaeldaley/.bun/bin/bunx) && [[ "$l" = bun ]] || exit 1
h=$(shasum -a 256 "$b") && [[ "$h" = "35d20dd0263e5c950194434b925454fdfa9ba6e4467da960410fa05b08a7a5b5  $b" ]] || exit 1
bun test packages/pty-host/test/child-streams.test.ts test/phase3b/m6-correction-3.test.ts
 2:03  up  6:08, 5 users, load averages: 1.73 1.77 1.85
Sat Jan  2 07:03:24 UTC 2027
bun test v1.4.2 (744846f84)

test/phase3b/m6-correction-3.test.ts:
(pass) T2 both surfaces attest and reach presentation [438.85ms]
(pass) T3 a 100000 byte line arrives whole [140.01ms]
63 |     closeSync(1);
64 |     await Bun.sleep(100);
65 |     writeSync(2, "err");
66 |   `, () => {});
67 |   expect(result.text).toBe("outerr");
68 |   expect(result.events.slice(-2)).toEqual(["drained", "exited"]);
                                       ^
error: expect(received).toEqual(expected)

  [
-   "drained",
-   "exited",
+   "output",
+   "output",
  ]

- Expected  - 2
+ Received  + 2

      at <anonymous> (/Users/michaeldaley/builds/m6-c3/tui/test/phase3b/m6-correction-3.test.ts:68:35)
(fail) T4 both streams precede drained and exited [286.48ms]
(pass) T8 closed input contains the child without acknowledgement [159.29ms]
(pass) T9 Claude stderr fails reattestation [394.18ms]
(pass) T10 resize is silent and subsequent input arrives [140.96ms]

packages/pty-host/test/child-streams.test.ts:
(pass) T1 child leads its group without a terminal on any descriptor [119.12ms]
(pass) T5 signalled close waits for settlement [139.69ms]
(pass) T6 held streams fail closed and release after host termination [192.70ms]
(pass) T6 held streams fail closed and release after voluntary exit [187.51ms]
162 |           if (fact.kind === "ack" && fact.ofKind === "input") writeFileSync(join(f.work, "end"), "");
163 |         }
164 |       }
165 |       const status = await host.exited;
166 |       expect(kinds).toContain("ack");
167 |       expect(kinds.slice(-2)).toEqual(["drained", "exited"]);
                                    ^
error: expect(received).toEqual(expected)

  [
-   "drained",
-   "exited",
+   "ready",
+   "ack",
  ]

- Expected  - 2
+ Received  + 2

      at <anonymous> (/Users/michaeldaley/builds/m6-c3/tui/packages/pty-host/test/child-streams.test.ts:167:31)
(fail) T7 unread input leaves the host clean [146.83ms]

 9 pass
 2 fail
 35 expect() calls
Ran 11 tests across 2 files. [2.36s]
Sat Jan  2 07:03:27 UTC 2027
exit status 1
~~~~~~~


logs/088-before.log 56357da495bd5741e6b340729202aa13e85d352ebb1b95528953c5098e28464d

~~~~~~~
cd tui || exit 1
export PATH="/Users/michaeldaley/.bun/bin:$PATH"
failures=0
for run in {1..20}; do
b=$(command -v bun) && [[ "$b" = /Users/michaeldaley/.bun/bin/bun ]] || exit 1
x=$(command -v bunx) && [[ "$x" = /Users/michaeldaley/.bun/bin/bunx ]] || exit 1
l=$(readlink /Users/michaeldaley/.bun/bin/bunx) && [[ "$l" = bun ]] || exit 1
h=$(shasum -a 256 "$b") && [[ "$h" = "35d20dd0263e5c950194434b925454fdfa9ba6e4467da960410fa05b08a7a5b5  $b" ]] || exit 1
print "run $run"; date -u
bun test packages/pty-host/test/child-streams.test.ts
rc=$?; date -u; print "run status $rc"
(( failures += rc != 0 ))
done
print "failed runs $failures"
 2:05  up  6:10, 5 users, load averages: 1.32 1.68 1.81
Sat Jan  2 07:05:20 UTC 2027
run 1
Sat Jan  2 07:05:20 UTC 2027
bun test v1.4.2 (744846f84)

packages/pty-host/test/child-streams.test.ts:
(pass) T1 child leads its group without a terminal on any descriptor [151.24ms]
(pass) T5 signalled close waits for settlement [111.94ms]
(pass) T6 held streams fail closed and release after host termination [168.52ms]
(pass) T6 held streams fail closed and release after voluntary exit [155.81ms]
162 |           if (fact.kind === "ack" && fact.ofKind === "input") writeFileSync(join(f.work, "end"), "");
163 |         }
164 |       }
165 |       const status = await host.exited;
166 |       expect(kinds).toContain("ack");
167 |       expect(kinds.slice(-2)).toEqual(["drained", "exited"]);
                                    ^
error: expect(received).toEqual(expected)

  [
-   "drained",
-   "exited",
+   "ready",
+   "ack",
  ]

- Expected  - 2
+ Received  + 2

      at <anonymous> (/Users/michaeldaley/builds/m6-c3/tui/packages/pty-host/test/child-streams.test.ts:167:31)
(fail) T7 unread input leaves the host clean [116.46ms]

 4 pass
 1 fail
 16 expect() calls
Ran 5 tests across 1 file. [718.00ms]
Sat Jan  2 07:05:21 UTC 2027
run status 1
run 2
Sat Jan  2 07:05:21 UTC 2027
bun test v1.4.2 (744846f84)

packages/pty-host/test/child-streams.test.ts:
(pass) T1 child leads its group without a terminal on any descriptor [127.67ms]
(pass) T5 signalled close waits for settlement [111.25ms]
(pass) T6 held streams fail closed and release after host termination [163.24ms]
(pass) T6 held streams fail closed and release after voluntary exit [153.91ms]
162 |           if (fact.kind === "ack" && fact.ofKind === "input") writeFileSync(join(f.work, "end"), "");
163 |         }
164 |       }
165 |       const status = await host.exited;
166 |       expect(kinds).toContain("ack");
167 |       expect(kinds.slice(-2)).toEqual(["drained", "exited"]);
                                    ^
error: expect(received).toEqual(expected)

  [
-   "drained",
-   "exited",
+   "ready",
+   "ack",
  ]

- Expected  - 2
+ Received  + 2

      at <anonymous> (/Users/michaeldaley/builds/m6-c3/tui/packages/pty-host/test/child-streams.test.ts:167:31)
(fail) T7 unread input leaves the host clean [108.88ms]

 4 pass
 1 fail
 16 expect() calls
Ran 5 tests across 1 file. [679.00ms]
Sat Jan  2 07:05:22 UTC 2027
run status 1
run 3
Sat Jan  2 07:05:22 UTC 2027
bun test v1.4.2 (744846f84)

packages/pty-host/test/child-streams.test.ts:
(pass) T1 child leads its group without a terminal on any descriptor [90.97ms]
(pass) T5 signalled close waits for settlement [195.13ms]
(pass) T6 held streams fail closed and release after host termination [158.92ms]
(pass) T6 held streams fail closed and release after voluntary exit [153.28ms]
162 |           if (fact.kind === "ack" && fact.ofKind === "input") writeFileSync(join(f.work, "end"), "");
163 |         }
164 |       }
165 |       const status = await host.exited;
166 |       expect(kinds).toContain("ack");
167 |       expect(kinds.slice(-2)).toEqual(["drained", "exited"]);
                                    ^
error: expect(received).toEqual(expected)

  [
-   "drained",
-   "exited",
+   "ready",
+   "ack",
  ]

- Expected  - 2
+ Received  + 2

      at <anonymous> (/Users/michaeldaley/builds/m6-c3/tui/packages/pty-host/test/child-streams.test.ts:167:31)
(fail) T7 unread input leaves the host clean [194.59ms]

 4 pass
 1 fail
 16 expect() calls
Ran 5 tests across 1 file. [807.00ms]
Sat Jan  2 07:05:23 UTC 2027
run status 1
run 4
Sat Jan  2 07:05:23 UTC 2027
bun test v1.4.2 (744846f84)

packages/pty-host/test/child-streams.test.ts:
(pass) T1 child leads its group without a terminal on any descriptor [95.15ms]
(pass) T5 signalled close waits for settlement [107.50ms]
(pass) T6 held streams fail closed and release after host termination [169.31ms]
(pass) T6 held streams fail closed and release after voluntary exit [153.53ms]
162 |           if (fact.kind === "ack" && fact.ofKind === "input") writeFileSync(join(f.work, "end"), "");
163 |         }
164 |       }
165 |       const status = await host.exited;
166 |       expect(kinds).toContain("ack");
167 |       expect(kinds.slice(-2)).toEqual(["drained", "exited"]);
                                    ^
error: expect(received).toEqual(expected)

  [
-   "drained",
-   "exited",
+   "ready",
+   "ack",
  ]

- Expected  - 2
+ Received  + 2

      at <anonymous> (/Users/michaeldaley/builds/m6-c3/tui/packages/pty-host/test/child-streams.test.ts:167:31)
(fail) T7 unread input leaves the host clean [117.78ms]

 4 pass
 1 fail
 16 expect() calls
Ran 5 tests across 1 file. [657.00ms]
Sat Jan  2 07:05:24 UTC 2027
run status 1
run 5
Sat Jan  2 07:05:24 UTC 2027
bun test v1.4.2 (744846f84)

packages/pty-host/test/child-streams.test.ts:
(pass) T1 child leads its group without a terminal on any descriptor [93.88ms]
(pass) T5 signalled close waits for settlement [113.08ms]
(pass) T6 held streams fail closed and release after host termination [159.45ms]
(pass) T6 held streams fail closed and release after voluntary exit [169.47ms]
162 |           if (fact.kind === "ack" && fact.ofKind === "input") writeFileSync(join(f.work, "end"), "");
163 |         }
164 |       }
165 |       const status = await host.exited;
166 |       expect(kinds).toContain("ack");
167 |       expect(kinds.slice(-2)).toEqual(["drained", "exited"]);
                                    ^
error: expect(received).toEqual(expected)

  [
-   "drained",
-   "exited",
+   "ready",
+   "ack",
  ]

- Expected  - 2
+ Received  + 2

      at <anonymous> (/Users/michaeldaley/builds/m6-c3/tui/packages/pty-host/test/child-streams.test.ts:167:31)
(fail) T7 unread input leaves the host clean [104.75ms]

 4 pass
 1 fail
 16 expect() calls
Ran 5 tests across 1 file. [655.00ms]
Sat Jan  2 07:05:24 UTC 2027
run status 1
run 6
Sat Jan  2 07:05:25 UTC 2027
bun test v1.4.2 (744846f84)

packages/pty-host/test/child-streams.test.ts:
(pass) T1 child leads its group without a terminal on any descriptor [137.35ms]
(pass) T5 signalled close waits for settlement [109.59ms]
(pass) T6 held streams fail closed and release after host termination [154.91ms]
(pass) T6 held streams fail closed and release after voluntary exit [155.66ms]
162 |           if (fact.kind === "ack" && fact.ofKind === "input") writeFileSync(join(f.work, "end"), "");
163 |         }
164 |       }
165 |       const status = await host.exited;
166 |       expect(kinds).toContain("ack");
167 |       expect(kinds.slice(-2)).toEqual(["drained", "exited"]);
                                    ^
error: expect(received).toEqual(expected)

  [
-   "drained",
-   "exited",
+   "ready",
+   "ack",
  ]

- Expected  - 2
+ Received  + 2

      at <anonymous> (/Users/michaeldaley/builds/m6-c3/tui/packages/pty-host/test/child-streams.test.ts:167:31)
(fail) T7 unread input leaves the host clean [119.19ms]

 4 pass
 1 fail
 16 expect() calls
Ran 5 tests across 1 file. [691.00ms]
Sat Jan  2 07:05:25 UTC 2027
run status 1
run 7
Sat Jan  2 07:05:25 UTC 2027
bun test v1.4.2 (744846f84)

packages/pty-host/test/child-streams.test.ts:
(pass) T1 child leads its group without a terminal on any descriptor [92.39ms]
(pass) T5 signalled close waits for settlement [199.44ms]
(pass) T6 held streams fail closed and release after host termination [164.47ms]
(pass) T6 held streams fail closed and release after voluntary exit [155.29ms]
162 |           if (fact.kind === "ack" && fact.ofKind === "input") writeFileSync(join(f.work, "end"), "");
163 |         }
164 |       }
165 |       const status = await host.exited;
166 |       expect(kinds).toContain("ack");
167 |       expect(kinds.slice(-2)).toEqual(["drained", "exited"]);
                                    ^
error: expect(received).toEqual(expected)

  [
-   "drained",
-   "exited",
+   "ready",
+   "ack",
  ]

- Expected  - 2
+ Received  + 2

      at <anonymous> (/Users/michaeldaley/builds/m6-c3/tui/packages/pty-host/test/child-streams.test.ts:167:31)
(fail) T7 unread input leaves the host clean [212.22ms]

 4 pass
 1 fail
 16 expect() calls
Ran 5 tests across 1 file. [837.00ms]
Sat Jan  2 07:05:26 UTC 2027
run status 1
run 8
Sat Jan  2 07:05:27 UTC 2027
bun test v1.4.2 (744846f84)

packages/pty-host/test/child-streams.test.ts:
(pass) T1 child leads its group without a terminal on any descriptor [91.22ms]
(pass) T5 signalled close waits for settlement [189.93ms]
(pass) T6 held streams fail closed and release after host termination [165.10ms]
(pass) T6 held streams fail closed and release after voluntary exit [150.04ms]
162 |           if (fact.kind === "ack" && fact.ofKind === "input") writeFileSync(join(f.work, "end"), "");
163 |         }
164 |       }
165 |       const status = await host.exited;
166 |       expect(kinds).toContain("ack");
167 |       expect(kinds.slice(-2)).toEqual(["drained", "exited"]);
                                    ^
error: expect(received).toEqual(expected)

  [
-   "drained",
-   "exited",
+   "ready",
+   "ack",
  ]

- Expected  - 2
+ Received  + 2

      at <anonymous> (/Users/michaeldaley/builds/m6-c3/tui/packages/pty-host/test/child-streams.test.ts:167:31)
(fail) T7 unread input leaves the host clean [204.21ms]

 4 pass
 1 fail
 16 expect() calls
Ran 5 tests across 1 file. [815.00ms]
Sat Jan  2 07:05:27 UTC 2027
run status 1
run 9
Sat Jan  2 07:05:28 UTC 2027
bun test v1.4.2 (744846f84)

packages/pty-host/test/child-streams.test.ts:
(pass) T1 child leads its group without a terminal on any descriptor [94.22ms]
(pass) T5 signalled close waits for settlement [101.02ms]
(pass) T6 held streams fail closed and release after host termination [151.35ms]
(pass) T6 held streams fail closed and release after voluntary exit [157.44ms]
162 |           if (fact.kind === "ack" && fact.ofKind === "input") writeFileSync(join(f.work, "end"), "");
163 |         }
164 |       }
165 |       const status = await host.exited;
166 |       expect(kinds).toContain("ack");
167 |       expect(kinds.slice(-2)).toEqual(["drained", "exited"]);
                                    ^
error: expect(received).toEqual(expected)

  [
-   "drained",
-   "exited",
+   "ready",
+   "ack",
  ]

- Expected  - 2
+ Received  + 2

      at <anonymous> (/Users/michaeldaley/builds/m6-c3/tui/packages/pty-host/test/child-streams.test.ts:167:31)
(fail) T7 unread input leaves the host clean [105.02ms]

 4 pass
 1 fail
 16 expect() calls
Ran 5 tests across 1 file. [623.00ms]
Sat Jan  2 07:05:28 UTC 2027
run status 1
run 10
Sat Jan  2 07:05:28 UTC 2027
bun test v1.4.2 (744846f84)

packages/pty-host/test/child-streams.test.ts:
(pass) T1 child leads its group without a terminal on any descriptor [101.05ms]
(pass) T5 signalled close waits for settlement [115.51ms]
(pass) T6 held streams fail closed and release after host termination [160.33ms]
(pass) T6 held streams fail closed and release after voluntary exit [183.98ms]
162 |           if (fact.kind === "ack" && fact.ofKind === "input") writeFileSync(join(f.work, "end"), "");
163 |         }
164 |       }
165 |       const status = await host.exited;
166 |       expect(kinds).toContain("ack");
167 |       expect(kinds.slice(-2)).toEqual(["drained", "exited"]);
                                    ^
error: expect(received).toEqual(expected)

  [
-   "drained",
-   "exited",
+   "ready",
+   "ack",
  ]

- Expected  - 2
+ Received  + 2

      at <anonymous> (/Users/michaeldaley/builds/m6-c3/tui/packages/pty-host/test/child-streams.test.ts:167:31)
(fail) T7 unread input leaves the host clean [117.65ms]

 4 pass
 1 fail
 16 expect() calls
Ran 5 tests across 1 file. [692.00ms]
Sat Jan  2 07:05:29 UTC 2027
run status 1
run 11
Sat Jan  2 07:05:29 UTC 2027
bun test v1.4.2 (744846f84)

packages/pty-host/test/child-streams.test.ts:
(pass) T1 child leads its group without a terminal on any descriptor [125.63ms]
(pass) T5 signalled close waits for settlement [110.71ms]
(pass) T6 held streams fail closed and release after host termination [278.64ms]
(pass) T6 held streams fail closed and release after voluntary exit [198.26ms]
162 |           if (fact.kind === "ack" && fact.ofKind === "input") writeFileSync(join(f.work, "end"), "");
163 |         }
164 |       }
165 |       const status = await host.exited;
166 |       expect(kinds).toContain("ack");
167 |       expect(kinds.slice(-2)).toEqual(["drained", "exited"]);
                                    ^
error: expect(received).toEqual(expected)

  [
-   "drained",
-   "exited",
+   "ready",
+   "ack",
  ]

- Expected  - 2
+ Received  + 2

      at <anonymous> (/Users/michaeldaley/builds/m6-c3/tui/packages/pty-host/test/child-streams.test.ts:167:31)
(fail) T7 unread input leaves the host clean [122.19ms]

 4 pass
 1 fail
 16 expect() calls
Ran 5 tests across 1 file. [849.00ms]
Sat Jan  2 07:05:30 UTC 2027
run status 1
run 12
Sat Jan  2 07:05:30 UTC 2027
bun test v1.4.2 (744846f84)

packages/pty-host/test/child-streams.test.ts:
(pass) T1 child leads its group without a terminal on any descriptor [109.48ms]
(pass) T5 signalled close waits for settlement [104.58ms]
(pass) T6 held streams fail closed and release after host termination [152.73ms]
(pass) T6 held streams fail closed and release after voluntary exit [150.36ms]
162 |           if (fact.kind === "ack" && fact.ofKind === "input") writeFileSync(join(f.work, "end"), "");
163 |         }
164 |       }
165 |       const status = await host.exited;
166 |       expect(kinds).toContain("ack");
167 |       expect(kinds.slice(-2)).toEqual(["drained", "exited"]);
                                    ^
error: expect(received).toEqual(expected)

  [
-   "drained",
-   "exited",
+   "ready",
+   "ack",
  ]

- Expected  - 2
+ Received  + 2

      at <anonymous> (/Users/michaeldaley/builds/m6-c3/tui/packages/pty-host/test/child-streams.test.ts:167:31)
(fail) T7 unread input leaves the host clean [113.72ms]

 4 pass
 1 fail
 16 expect() calls
Ran 5 tests across 1 file. [645.00ms]
Sat Jan  2 07:05:31 UTC 2027
run status 1
run 13
Sat Jan  2 07:05:31 UTC 2027
bun test v1.4.2 (744846f84)

packages/pty-host/test/child-streams.test.ts:
(pass) T1 child leads its group without a terminal on any descriptor [96.75ms]
(pass) T5 signalled close waits for settlement [104.85ms]
(pass) T6 held streams fail closed and release after host termination [165.19ms]
(pass) T6 held streams fail closed and release after voluntary exit [152.84ms]
162 |           if (fact.kind === "ack" && fact.ofKind === "input") writeFileSync(join(f.work, "end"), "");
163 |         }
164 |       }
165 |       const status = await host.exited;
166 |       expect(kinds).toContain("ack");
167 |       expect(kinds.slice(-2)).toEqual(["drained", "exited"]);
                                    ^
error: expect(received).toEqual(expected)

  [
-   "drained",
-   "exited",
+   "ready",
+   "ack",
  ]

- Expected  - 2
+ Received  + 2

      at <anonymous> (/Users/michaeldaley/builds/m6-c3/tui/packages/pty-host/test/child-streams.test.ts:167:31)
(fail) T7 unread input leaves the host clean [109.48ms]

 4 pass
 1 fail
 16 expect() calls
Ran 5 tests across 1 file. [643.00ms]
Sat Jan  2 07:05:32 UTC 2027
run status 1
run 14
Sat Jan  2 07:05:32 UTC 2027
bun test v1.4.2 (744846f84)

packages/pty-host/test/child-streams.test.ts:
(pass) T1 child leads its group without a terminal on any descriptor [88.09ms]
(pass) T5 signalled close waits for settlement [103.23ms]
(pass) T6 held streams fail closed and release after host termination [159.34ms]
(pass) T6 held streams fail closed and release after voluntary exit [202.69ms]
162 |           if (fact.kind === "ack" && fact.ofKind === "input") writeFileSync(join(f.work, "end"), "");
163 |         }
164 |       }
165 |       const status = await host.exited;
166 |       expect(kinds).toContain("ack");
167 |       expect(kinds.slice(-2)).toEqual(["drained", "exited"]);
                                    ^
error: expect(received).toEqual(expected)

  [
-   "drained",
-   "exited",
+   "ready",
+   "ack",
  ]

- Expected  - 2
+ Received  + 2

      at <anonymous> (/Users/michaeldaley/builds/m6-c3/tui/packages/pty-host/test/child-streams.test.ts:167:31)
(fail) T7 unread input leaves the host clean [114.78ms]

 4 pass
 1 fail
 16 expect() calls
Ran 5 tests across 1 file. [682.00ms]
Sat Jan  2 07:05:33 UTC 2027
run status 1
run 15
Sat Jan  2 07:05:33 UTC 2027
bun test v1.4.2 (744846f84)

packages/pty-host/test/child-streams.test.ts:
(pass) T1 child leads its group without a terminal on any descriptor [123.59ms]
(pass) T5 signalled close waits for settlement [106.03ms]
(pass) T6 held streams fail closed and release after host termination [155.17ms]
(pass) T6 held streams fail closed and release after voluntary exit [146.73ms]
162 |           if (fact.kind === "ack" && fact.ofKind === "input") writeFileSync(join(f.work, "end"), "");
163 |         }
164 |       }
165 |       const status = await host.exited;
166 |       expect(kinds).toContain("ack");
167 |       expect(kinds.slice(-2)).toEqual(["drained", "exited"]);
                                    ^
error: expect(received).toEqual(expected)

  [
-   "drained",
-   "exited",
+   "ready",
+   "ack",
  ]

- Expected  - 2
+ Received  + 2

      at <anonymous> (/Users/michaeldaley/builds/m6-c3/tui/packages/pty-host/test/child-streams.test.ts:167:31)
(fail) T7 unread input leaves the host clean [115.57ms]

 4 pass
 1 fail
 16 expect() calls
Ran 5 tests across 1 file. [661.00ms]
Sat Jan  2 07:05:34 UTC 2027
run status 1
run 16
Sat Jan  2 07:05:34 UTC 2027
bun test v1.4.2 (744846f84)

packages/pty-host/test/child-streams.test.ts:
(pass) T1 child leads its group without a terminal on any descriptor [92.73ms]
(pass) T5 signalled close waits for settlement [100.32ms]
(pass) T6 held streams fail closed and release after host termination [170.18ms]
(pass) T6 held streams fail closed and release after voluntary exit [143.01ms]
162 |           if (fact.kind === "ack" && fact.ofKind === "input") writeFileSync(join(f.work, "end"), "");
163 |         }
164 |       }
165 |       const status = await host.exited;
166 |       expect(kinds).toContain("ack");
167 |       expect(kinds.slice(-2)).toEqual(["drained", "exited"]);
                                    ^
error: expect(received).toEqual(expected)

  [
-   "drained",
-   "exited",
+   "ready",
+   "ack",
  ]

- Expected  - 2
+ Received  + 2

      at <anonymous> (/Users/michaeldaley/builds/m6-c3/tui/packages/pty-host/test/child-streams.test.ts:167:31)
(fail) T7 unread input leaves the host clean [106.69ms]

 4 pass
 1 fail
 16 expect() calls
Ran 5 tests across 1 file. [626.00ms]
Sat Jan  2 07:05:34 UTC 2027
run status 1
run 17
Sat Jan  2 07:05:35 UTC 2027
bun test v1.4.2 (744846f84)

packages/pty-host/test/child-streams.test.ts:
(pass) T1 child leads its group without a terminal on any descriptor [99.63ms]
(pass) T5 signalled close waits for settlement [109.60ms]
(pass) T6 held streams fail closed and release after host termination [158.57ms]
(pass) T6 held streams fail closed and release after voluntary exit [194.23ms]
162 |           if (fact.kind === "ack" && fact.ofKind === "input") writeFileSync(join(f.work, "end"), "");
163 |         }
164 |       }
165 |       const status = await host.exited;
166 |       expect(kinds).toContain("ack");
167 |       expect(kinds.slice(-2)).toEqual(["drained", "exited"]);
                                    ^
error: expect(received).toEqual(expected)

  [
-   "drained",
-   "exited",
+   "ready",
+   "ack",
  ]

- Expected  - 2
+ Received  + 2

      at <anonymous> (/Users/michaeldaley/builds/m6-c3/tui/packages/pty-host/test/child-streams.test.ts:167:31)
(fail) T7 unread input leaves the host clean [102.45ms]

 4 pass
 1 fail
 16 expect() calls
Ran 5 tests across 1 file. [679.00ms]
Sat Jan  2 07:05:35 UTC 2027
run status 1
run 18
Sat Jan  2 07:05:36 UTC 2027
bun test v1.4.2 (744846f84)

packages/pty-host/test/child-streams.test.ts:
(pass) T1 child leads its group without a terminal on any descriptor [146.10ms]
(pass) T5 signalled close waits for settlement [113.29ms]
(pass) T6 held streams fail closed and release after host termination [165.80ms]
(pass) T6 held streams fail closed and release after voluntary exit [158.01ms]
162 |           if (fact.kind === "ack" && fact.ofKind === "input") writeFileSync(join(f.work, "end"), "");
163 |         }
164 |       }
165 |       const status = await host.exited;
166 |       expect(kinds).toContain("ack");
167 |       expect(kinds.slice(-2)).toEqual(["drained", "exited"]);
                                    ^
error: expect(received).toEqual(expected)

  [
-   "drained",
-   "exited",
+   "ready",
+   "ack",
  ]

- Expected  - 2
+ Received  + 2

      at <anonymous> (/Users/michaeldaley/builds/m6-c3/tui/packages/pty-host/test/child-streams.test.ts:167:31)
(fail) T7 unread input leaves the host clean [114.02ms]

 4 pass
 1 fail
 16 expect() calls
Ran 5 tests across 1 file. [712.00ms]
Sat Jan  2 07:05:36 UTC 2027
run status 1
run 19
Sat Jan  2 07:05:37 UTC 2027
bun test v1.4.2 (744846f84)

packages/pty-host/test/child-streams.test.ts:
(pass) T1 child leads its group without a terminal on any descriptor [92.62ms]
(pass) T5 signalled close waits for settlement [192.18ms]
(pass) T6 held streams fail closed and release after host termination [156.43ms]
(pass) T6 held streams fail closed and release after voluntary exit [152.49ms]
162 |           if (fact.kind === "ack" && fact.ofKind === "input") writeFileSync(join(f.work, "end"), "");
163 |         }
164 |       }
165 |       const status = await host.exited;
166 |       expect(kinds).toContain("ack");
167 |       expect(kinds.slice(-2)).toEqual(["drained", "exited"]);
                                    ^
error: expect(received).toEqual(expected)

  [
-   "drained",
-   "exited",
+   "ready",
+   "ack",
  ]

- Expected  - 2
+ Received  + 2

      at <anonymous> (/Users/michaeldaley/builds/m6-c3/tui/packages/pty-host/test/child-streams.test.ts:167:31)
(fail) T7 unread input leaves the host clean [207.30ms]

 4 pass
 1 fail
 16 expect() calls
Ran 5 tests across 1 file. [814.00ms]
Sat Jan  2 07:05:37 UTC 2027
run status 1
run 20
Sat Jan  2 07:05:38 UTC 2027
bun test v1.4.2 (744846f84)

packages/pty-host/test/child-streams.test.ts:
(pass) T1 child leads its group without a terminal on any descriptor [96.28ms]
(pass) T5 signalled close waits for settlement [194.23ms]
(pass) T6 held streams fail closed and release after host termination [165.33ms]
(pass) T6 held streams fail closed and release after voluntary exit [151.25ms]
162 |           if (fact.kind === "ack" && fact.ofKind === "input") writeFileSync(join(f.work, "end"), "");
163 |         }
164 |       }
165 |       const status = await host.exited;
166 |       expect(kinds).toContain("ack");
167 |       expect(kinds.slice(-2)).toEqual(["drained", "exited"]);
                                    ^
error: expect(received).toEqual(expected)

  [
-   "drained",
-   "exited",
+   "ready",
+   "ack",
  ]

- Expected  - 2
+ Received  + 2

      at <anonymous> (/Users/michaeldaley/builds/m6-c3/tui/packages/pty-host/test/child-streams.test.ts:167:31)
(fail) T7 unread input leaves the host clean [203.42ms]

 4 pass
 1 fail
 16 expect() calls
Ran 5 tests across 1 file. [824.00ms]
Sat Jan  2 07:05:38 UTC 2027
run status 1
failed runs 20
Sat Jan  2 07:05:38 UTC 2027
exit status 0
~~~~~~~


logs/090-before.log dd5a62b3b981311bed8e5004abcc754c2910f24f3698a9d6bd9be2d793032c2d

~~~~~~~
cd tui || exit 1
export PATH="/Users/michaeldaley/.bun/bin:$PATH"
failures=0
for run in {1..20}; do
b=$(command -v bun) && [[ "$b" = /Users/michaeldaley/.bun/bin/bun ]] || exit 1
x=$(command -v bunx) && [[ "$x" = /Users/michaeldaley/.bun/bin/bunx ]] || exit 1
l=$(readlink /Users/michaeldaley/.bun/bin/bunx) && [[ "$l" = bun ]] || exit 1
h=$(shasum -a 256 "$b") && [[ "$h" = "35d20dd0263e5c950194434b925454fdfa9ba6e4467da960410fa05b08a7a5b5  $b" ]] || exit 1
print "run $run"; date -u
bun test test/phase3b/m6-correction-3.test.ts
rc=$?; date -u; print "run status $rc"
(( failures += rc != 0 ))
done
print "failed runs $failures"
 2:08  up  6:13, 5 users, load averages: 1.45 1.63 1.76
Sat Jan  2 07:08:38 UTC 2027
run 1
Sat Jan  2 07:08:38 UTC 2027
bun test v1.4.2 (744846f84)

test/phase3b/m6-correction-3.test.ts:
(pass) T2 both surfaces attest and reach presentation [433.00ms]
(pass) T3 a 100000 byte line arrives whole [145.48ms]
63 |     closeSync(1);
64 |     await Bun.sleep(100);
65 |     writeSync(2, "err");
66 |   `, () => {});
67 |   expect(result.text).toBe("outerr");
68 |   expect(result.events.slice(-2)).toEqual(["drained", "exited"]);
                                       ^
error: expect(received).toEqual(expected)

  [
-   "drained",
-   "exited",
+   "output",
+   "output",
  ]

- Expected  - 2
+ Received  + 2

      at <anonymous> (/Users/michaeldaley/builds/m6-c3/tui/test/phase3b/m6-correction-3.test.ts:68:35)
(fail) T4 both streams precede drained and exited [230.93ms]
(pass) T8 closed input contains the child without acknowledgement [158.36ms]
(pass) T9 Claude stderr fails reattestation [260.98ms]
(pass) T10 resize is silent and subsequent input arrives [200.15ms]

 5 pass
 1 fail
 19 expect() calls
Ran 6 tests across 1 file. [1443.00ms]
Sat Jan  2 07:08:39 UTC 2027
run status 1
run 2
Sat Jan  2 07:08:39 UTC 2027
bun test v1.4.2 (744846f84)

test/phase3b/m6-correction-3.test.ts:
(pass) T2 both surfaces attest and reach presentation [339.01ms]
(pass) T3 a 100000 byte line arrives whole [333.04ms]
63 |     closeSync(1);
64 |     await Bun.sleep(100);
65 |     writeSync(2, "err");
66 |   `, () => {});
67 |   expect(result.text).toBe("outerr");
68 |   expect(result.events.slice(-2)).toEqual(["drained", "exited"]);
                                       ^
error: expect(received).toEqual(expected)

  [
-   "drained",
-   "exited",
+   "output",
+   "output",
  ]

- Expected  - 2
+ Received  + 2

      at <anonymous> (/Users/michaeldaley/builds/m6-c3/tui/test/phase3b/m6-correction-3.test.ts:68:35)
(fail) T4 both streams precede drained and exited [211.61ms]
(pass) T8 closed input contains the child without acknowledgement [129.22ms]
(pass) T9 Claude stderr fails reattestation [263.89ms]
(pass) T10 resize is silent and subsequent input arrives [109.69ms]

 5 pass
 1 fail
 19 expect() calls
Ran 6 tests across 1 file. [1400.00ms]
Sat Jan  2 07:08:41 UTC 2027
run status 1
run 3
Sat Jan  2 07:08:41 UTC 2027
bun test v1.4.2 (744846f84)

test/phase3b/m6-correction-3.test.ts:
(pass) T2 both surfaces attest and reach presentation [341.08ms]
(pass) T3 a 100000 byte line arrives whole [110.32ms]
63 |     closeSync(1);
64 |     await Bun.sleep(100);
65 |     writeSync(2, "err");
66 |   `, () => {});
67 |   expect(result.text).toBe("outerr");
68 |   expect(result.events.slice(-2)).toEqual(["drained", "exited"]);
                                       ^
error: expect(received).toEqual(expected)

  [
-   "drained",
-   "exited",
+   "output",
+   "output",
  ]

- Expected  - 2
+ Received  + 2

      at <anonymous> (/Users/michaeldaley/builds/m6-c3/tui/test/phase3b/m6-correction-3.test.ts:68:35)
(fail) T4 both streams precede drained and exited [204.96ms]
(pass) T8 closed input contains the child without acknowledgement [118.31ms]
(pass) T9 Claude stderr fails reattestation [260.98ms]
(pass) T10 resize is silent and subsequent input arrives [111.47ms]

 5 pass
 1 fail
 19 expect() calls
Ran 6 tests across 1 file. [1161.00ms]
Sat Jan  2 07:08:42 UTC 2027
run status 1
run 4
Sat Jan  2 07:08:42 UTC 2027
bun test v1.4.2 (744846f84)

test/phase3b/m6-correction-3.test.ts:
(pass) T2 both surfaces attest and reach presentation [246.69ms]
(pass) T3 a 100000 byte line arrives whole [172.83ms]
63 |     closeSync(1);
64 |     await Bun.sleep(100);
65 |     writeSync(2, "err");
66 |   `, () => {});
67 |   expect(result.text).toBe("outerr");
68 |   expect(result.events.slice(-2)).toEqual(["drained", "exited"]);
                                       ^
error: expect(received).toEqual(expected)

  [
-   "drained",
-   "exited",
+   "output",
+   "output",
  ]

- Expected  - 2
+ Received  + 2

      at <anonymous> (/Users/michaeldaley/builds/m6-c3/tui/test/phase3b/m6-correction-3.test.ts:68:35)
(fail) T4 both streams precede drained and exited [207.57ms]
(pass) T8 closed input contains the child without acknowledgement [136.02ms]
(pass) T9 Claude stderr fails reattestation [315.43ms]
(pass) T10 resize is silent and subsequent input arrives [110.37ms]

 5 pass
 1 fail
 19 expect() calls
Ran 6 tests across 1 file. [1203.00ms]
Sat Jan  2 07:08:44 UTC 2027
run status 1
run 5
Sat Jan  2 07:08:44 UTC 2027
bun test v1.4.2 (744846f84)

test/phase3b/m6-correction-3.test.ts:
(pass) T2 both surfaces attest and reach presentation [257.16ms]
(pass) T3 a 100000 byte line arrives whole [106.33ms]
63 |     closeSync(1);
64 |     await Bun.sleep(100);
65 |     writeSync(2, "err");
66 |   `, () => {});
67 |   expect(result.text).toBe("outerr");
68 |   expect(result.events.slice(-2)).toEqual(["drained", "exited"]);
                                       ^
error: expect(received).toEqual(expected)

  [
-   "drained",
-   "exited",
+   "output",
+   "output",
  ]

- Expected  - 2
+ Received  + 2

      at <anonymous> (/Users/michaeldaley/builds/m6-c3/tui/test/phase3b/m6-correction-3.test.ts:68:35)
(fail) T4 both streams precede drained and exited [302.91ms]
(pass) T8 closed input contains the child without acknowledgement [137.82ms]
(pass) T9 Claude stderr fails reattestation [251.64ms]
(pass) T10 resize is silent and subsequent input arrives [116.75ms]

 5 pass
 1 fail
 19 expect() calls
Ran 6 tests across 1 file. [1186.00ms]
Sat Jan  2 07:08:45 UTC 2027
run status 1
run 6
Sat Jan  2 07:08:45 UTC 2027
bun test v1.4.2 (744846f84)

test/phase3b/m6-correction-3.test.ts:
(pass) T2 both surfaces attest and reach presentation [360.01ms]
(pass) T3 a 100000 byte line arrives whole [110.81ms]
63 |     closeSync(1);
64 |     await Bun.sleep(100);
65 |     writeSync(2, "err");
66 |   `, () => {});
67 |   expect(result.text).toBe("outerr");
68 |   expect(result.events.slice(-2)).toEqual(["drained", "exited"]);
                                       ^
error: expect(received).toEqual(expected)

  [
-   "drained",
-   "exited",
+   "output",
+   "output",
  ]

- Expected  - 2
+ Received  + 2

      at <anonymous> (/Users/michaeldaley/builds/m6-c3/tui/test/phase3b/m6-correction-3.test.ts:68:35)
(fail) T4 both streams precede drained and exited [210.25ms]
(pass) T8 closed input contains the child without acknowledgement [119.70ms]
(pass) T9 Claude stderr fails reattestation [267.61ms]
(pass) T10 resize is silent and subsequent input arrives [206.60ms]

 5 pass
 1 fail
 19 expect() calls
Ran 6 tests across 1 file. [1289.00ms]
Sat Jan  2 07:08:47 UTC 2027
run status 1
run 7
Sat Jan  2 07:08:47 UTC 2027
bun test v1.4.2 (744846f84)

test/phase3b/m6-correction-3.test.ts:
(pass) T2 both surfaces attest and reach presentation [360.33ms]
(pass) T3 a 100000 byte line arrives whole [115.43ms]
63 |     closeSync(1);
64 |     await Bun.sleep(100);
65 |     writeSync(2, "err");
66 |   `, () => {});
67 |   expect(result.text).toBe("outerr");
68 |   expect(result.events.slice(-2)).toEqual(["drained", "exited"]);
                                       ^
error: expect(received).toEqual(expected)

  [
-   "drained",
-   "exited",
+   "output",
+   "output",
  ]

- Expected  - 2
+ Received  + 2

      at <anonymous> (/Users/michaeldaley/builds/m6-c3/tui/test/phase3b/m6-correction-3.test.ts:68:35)
(fail) T4 both streams precede drained and exited [204.69ms]
(pass) T8 closed input contains the child without acknowledgement [154.29ms]
(pass) T9 Claude stderr fails reattestation [256.13ms]
(pass) T10 resize is silent and subsequent input arrives [105.51ms]

 5 pass
 1 fail
 19 expect() calls
Ran 6 tests across 1 file. [1210.00ms]
Sat Jan  2 07:08:48 UTC 2027
run status 1
run 8
Sat Jan  2 07:08:48 UTC 2027
bun test v1.4.2 (744846f84)

test/phase3b/m6-correction-3.test.ts:
(pass) T2 both surfaces attest and reach presentation [265.07ms]
(pass) T3 a 100000 byte line arrives whole [173.17ms]
63 |     closeSync(1);
64 |     await Bun.sleep(100);
65 |     writeSync(2, "err");
66 |   `, () => {});
67 |   expect(result.text).toBe("outerr");
68 |   expect(result.events.slice(-2)).toEqual(["drained", "exited"]);
                                       ^
error: expect(received).toEqual(expected)

  [
-   "drained",
-   "exited",
+   "output",
+   "output",
  ]

- Expected  - 2
+ Received  + 2

      at <anonymous> (/Users/michaeldaley/builds/m6-c3/tui/test/phase3b/m6-correction-3.test.ts:68:35)
(fail) T4 both streams precede drained and exited [208.76ms]
(pass) T8 closed input contains the child without acknowledgement [123.47ms]
(pass) T9 Claude stderr fails reattestation [332.61ms]
(pass) T10 resize is silent and subsequent input arrives [114.88ms]

 5 pass
 1 fail
 19 expect() calls
Ran 6 tests across 1 file. [1233.00ms]
Sat Jan  2 07:08:49 UTC 2027
run status 1
run 9
Sat Jan  2 07:08:50 UTC 2027
bun test v1.4.2 (744846f84)

test/phase3b/m6-correction-3.test.ts:
(pass) T2 both surfaces attest and reach presentation [264.94ms]
(pass) T3 a 100000 byte line arrives whole [115.61ms]
63 |     closeSync(1);
64 |     await Bun.sleep(100);
65 |     writeSync(2, "err");
66 |   `, () => {});
67 |   expect(result.text).toBe("outerr");
68 |   expect(result.events.slice(-2)).toEqual(["drained", "exited"]);
                                       ^
error: expect(received).toEqual(expected)

  [
-   "drained",
-   "exited",
+   "output",
+   "output",
  ]

- Expected  - 2
+ Received  + 2

      at <anonymous> (/Users/michaeldaley/builds/m6-c3/tui/test/phase3b/m6-correction-3.test.ts:68:35)
(fail) T4 both streams precede drained and exited [282.96ms]
(pass) T8 closed input contains the child without acknowledgement [128.04ms]
(pass) T9 Claude stderr fails reattestation [256.66ms]
(pass) T10 resize is silent and subsequent input arrives [110.11ms]

 5 pass
 1 fail
 19 expect() calls
Ran 6 tests across 1 file. [1173.00ms]
Sat Jan  2 07:08:51 UTC 2027
run status 1
run 10
Sat Jan  2 07:08:51 UTC 2027
bun test v1.4.2 (744846f84)

test/phase3b/m6-correction-3.test.ts:
(pass) T2 both surfaces attest and reach presentation [343.66ms]
(pass) T3 a 100000 byte line arrives whole [108.41ms]
63 |     closeSync(1);
64 |     await Bun.sleep(100);
65 |     writeSync(2, "err");
66 |   `, () => {});
67 |   expect(result.text).toBe("outerr");
68 |   expect(result.events.slice(-2)).toEqual(["drained", "exited"]);
                                       ^
error: expect(received).toEqual(expected)

  [
-   "drained",
-   "exited",
+   "output",
+   "output",
  ]

- Expected  - 2
+ Received  + 2

      at <anonymous> (/Users/michaeldaley/builds/m6-c3/tui/test/phase3b/m6-correction-3.test.ts:68:35)
(fail) T4 both streams precede drained and exited [206.49ms]
(pass) T8 closed input contains the child without acknowledgement [120.66ms]
(pass) T9 Claude stderr fails reattestation [262.26ms]
(pass) T10 resize is silent and subsequent input arrives [113.66ms]

 5 pass
 1 fail
 19 expect() calls
Ran 6 tests across 1 file. [1169.00ms]
Sat Jan  2 07:08:52 UTC 2027
run status 1
run 11
Sat Jan  2 07:08:52 UTC 2027
bun test v1.4.2 (744846f84)

test/phase3b/m6-correction-3.test.ts:
(pass) T2 both surfaces attest and reach presentation [258.12ms]
(pass) T3 a 100000 byte line arrives whole [154.71ms]
63 |     closeSync(1);
64 |     await Bun.sleep(100);
65 |     writeSync(2, "err");
66 |   `, () => {});
67 |   expect(result.text).toBe("outerr");
68 |   expect(result.events.slice(-2)).toEqual(["drained", "exited"]);
                                       ^
error: expect(received).toEqual(expected)

  [
-   "drained",
-   "exited",
+   "output",
+   "output",
  ]

- Expected  - 2
+ Received  + 2

      at <anonymous> (/Users/michaeldaley/builds/m6-c3/tui/test/phase3b/m6-correction-3.test.ts:68:35)
(fail) T4 both streams precede drained and exited [211.15ms]
(pass) T8 closed input contains the child without acknowledgement [135.05ms]
(pass) T9 Claude stderr fails reattestation [308.12ms]
(pass) T10 resize is silent and subsequent input arrives [117.17ms]

 5 pass
 1 fail
 19 expect() calls
Ran 6 tests across 1 file. [1198.00ms]
Sat Jan  2 07:08:54 UTC 2027
run status 1
run 12
Sat Jan  2 07:08:54 UTC 2027
bun test v1.4.2 (744846f84)

test/phase3b/m6-correction-3.test.ts:
(pass) T2 both surfaces attest and reach presentation [268.64ms]
(pass) T3 a 100000 byte line arrives whole [108.02ms]
63 |     closeSync(1);
64 |     await Bun.sleep(100);
65 |     writeSync(2, "err");
66 |   `, () => {});
67 |   expect(result.text).toBe("outerr");
68 |   expect(result.events.slice(-2)).toEqual(["drained", "exited"]);
                                       ^
error: expect(received).toEqual(expected)

  [
-   "drained",
-   "exited",
+   "output",
+   "output",
  ]

- Expected  - 2
+ Received  + 2

      at <anonymous> (/Users/michaeldaley/builds/m6-c3/tui/test/phase3b/m6-correction-3.test.ts:68:35)
(fail) T4 both streams precede drained and exited [297.72ms]
(pass) T8 closed input contains the child without acknowledgement [128.97ms]
(pass) T9 Claude stderr fails reattestation [257.78ms]
(pass) T10 resize is silent and subsequent input arrives [112.14ms]

 5 pass
 1 fail
 19 expect() calls
Ran 6 tests across 1 file. [1188.00ms]
Sat Jan  2 07:08:55 UTC 2027
run status 1
run 13
Sat Jan  2 07:08:55 UTC 2027
bun test v1.4.2 (744846f84)

test/phase3b/m6-correction-3.test.ts:
(pass) T2 both surfaces attest and reach presentation [357.77ms]
(pass) T3 a 100000 byte line arrives whole [114.55ms]
63 |     closeSync(1);
64 |     await Bun.sleep(100);
65 |     writeSync(2, "err");
66 |   `, () => {});
67 |   expect(result.text).toBe("outerr");
68 |   expect(result.events.slice(-2)).toEqual(["drained", "exited"]);
                                       ^
error: expect(received).toEqual(expected)

  [
-   "drained",
-   "exited",
+   "output",
+   "output",
  ]

- Expected  - 2
+ Received  + 2

      at <anonymous> (/Users/michaeldaley/builds/m6-c3/tui/test/phase3b/m6-correction-3.test.ts:68:35)
(fail) T4 both streams precede drained and exited [213.35ms]
(pass) T8 closed input contains the child without acknowledgement [118.88ms]
(pass) T9 Claude stderr fails reattestation [263.87ms]
(pass) T10 resize is silent and subsequent input arrives [203.89ms]

 5 pass
 1 fail
 19 expect() calls
Ran 6 tests across 1 file. [1286.00ms]
Sat Jan  2 07:08:57 UTC 2027
run status 1
run 14
Sat Jan  2 07:08:57 UTC 2027
bun test v1.4.2 (744846f84)

test/phase3b/m6-correction-3.test.ts:
(pass) T2 both surfaces attest and reach presentation [371.34ms]
(pass) T3 a 100000 byte line arrives whole [117.96ms]
63 |     closeSync(1);
64 |     await Bun.sleep(100);
65 |     writeSync(2, "err");
66 |   `, () => {});
67 |   expect(result.text).toBe("outerr");
68 |   expect(result.events.slice(-2)).toEqual(["drained", "exited"]);
                                       ^
error: expect(received).toEqual(expected)

  [
-   "drained",
-   "exited",
+   "output",
+   "output",
  ]

- Expected  - 2
+ Received  + 2

      at <anonymous> (/Users/michaeldaley/builds/m6-c3/tui/test/phase3b/m6-correction-3.test.ts:68:35)
(fail) T4 both streams precede drained and exited [210.36ms]
(pass) T8 closed input contains the child without acknowledgement [126.28ms]
(pass) T9 Claude stderr fails reattestation [255.88ms]
(pass) T10 resize is silent and subsequent input arrives [109.23ms]

 5 pass
 1 fail
 19 expect() calls
Ran 6 tests across 1 file. [1205.00ms]
Sat Jan  2 07:08:58 UTC 2027
run status 1
run 15
Sat Jan  2 07:08:58 UTC 2027
bun test v1.4.2 (744846f84)

test/phase3b/m6-correction-3.test.ts:
(pass) T2 both surfaces attest and reach presentation [247.06ms]
(pass) T3 a 100000 byte line arrives whole [203.77ms]
63 |     closeSync(1);
64 |     await Bun.sleep(100);
65 |     writeSync(2, "err");
66 |   `, () => {});
67 |   expect(result.text).toBe("outerr");
68 |   expect(result.events.slice(-2)).toEqual(["drained", "exited"]);
                                       ^
error: expect(received).toEqual(expected)

  [
-   "drained",
-   "exited",
+   "output",
+   "output",
  ]

- Expected  - 2
+ Received  + 2

      at <anonymous> (/Users/michaeldaley/builds/m6-c3/tui/test/phase3b/m6-correction-3.test.ts:68:35)
(fail) T4 both streams precede drained and exited [204.05ms]
(pass) T8 closed input contains the child without acknowledgement [127.91ms]
(pass) T9 Claude stderr fails reattestation [322.63ms]
(pass) T10 resize is silent and subsequent input arrives [107.50ms]

 5 pass
 1 fail
 19 expect() calls
Ran 6 tests across 1 file. [1227.00ms]
Sat Jan  2 07:08:59 UTC 2027
run status 1
run 16
Sat Jan  2 07:09:00 UTC 2027
bun test v1.4.2 (744846f84)

test/phase3b/m6-correction-3.test.ts:
(pass) T2 both surfaces attest and reach presentation [255.32ms]
(pass) T3 a 100000 byte line arrives whole [114.16ms]
63 |     closeSync(1);
64 |     await Bun.sleep(100);
65 |     writeSync(2, "err");
66 |   `, () => {});
67 |   expect(result.text).toBe("outerr");
68 |   expect(result.events.slice(-2)).toEqual(["drained", "exited"]);
                                       ^
error: expect(received).toEqual(expected)

  [
-   "drained",
-   "exited",
+   "output",
+   "output",
  ]

- Expected  - 2
+ Received  + 2

      at <anonymous> (/Users/michaeldaley/builds/m6-c3/tui/test/phase3b/m6-correction-3.test.ts:68:35)
(fail) T4 both streams precede drained and exited [292.39ms]
(pass) T8 closed input contains the child without acknowledgement [129.12ms]
(pass) T9 Claude stderr fails reattestation [280.43ms]
(pass) T10 resize is silent and subsequent input arrives [108.57ms]

 5 pass
 1 fail
 19 expect() calls
Ran 6 tests across 1 file. [1194.00ms]
Sat Jan  2 07:09:01 UTC 2027
run status 1
run 17
Sat Jan  2 07:09:01 UTC 2027
bun test v1.4.2 (744846f84)

test/phase3b/m6-correction-3.test.ts:
(pass) T2 both surfaces attest and reach presentation [340.93ms]
(pass) T3 a 100000 byte line arrives whole [104.72ms]
63 |     closeSync(1);
64 |     await Bun.sleep(100);
65 |     writeSync(2, "err");
66 |   `, () => {});
67 |   expect(result.text).toBe("outerr");
68 |   expect(result.events.slice(-2)).toEqual(["drained", "exited"]);
                                       ^
error: expect(received).toEqual(expected)

  [
-   "drained",
-   "exited",
+   "output",
+   "output",
  ]

- Expected  - 2
+ Received  + 2

      at <anonymous> (/Users/michaeldaley/builds/m6-c3/tui/test/phase3b/m6-correction-3.test.ts:68:35)
(fail) T4 both streams precede drained and exited [199.84ms]
(pass) T8 closed input contains the child without acknowledgement [114.68ms]
(pass) T9 Claude stderr fails reattestation [248.74ms]
(pass) T10 resize is silent and subsequent input arrives [113.93ms]

 5 pass
 1 fail
 19 expect() calls
Ran 6 tests across 1 file. [1137.00ms]
Sat Jan  2 07:09:02 UTC 2027
run status 1
run 18
Sat Jan  2 07:09:02 UTC 2027
bun test v1.4.2 (744846f84)

test/phase3b/m6-correction-3.test.ts:
(pass) T2 both surfaces attest and reach presentation [251.00ms]
(pass) T3 a 100000 byte line arrives whole [192.23ms]
63 |     closeSync(1);
64 |     await Bun.sleep(100);
65 |     writeSync(2, "err");
66 |   `, () => {});
67 |   expect(result.text).toBe("outerr");
68 |   expect(result.events.slice(-2)).toEqual(["drained", "exited"]);
                                       ^
error: expect(received).toEqual(expected)

  [
-   "drained",
-   "exited",
+   "output",
+   "output",
  ]

- Expected  - 2
+ Received  + 2

      at <anonymous> (/Users/michaeldaley/builds/m6-c3/tui/test/phase3b/m6-correction-3.test.ts:68:35)
(fail) T4 both streams precede drained and exited [208.05ms]
(pass) T8 closed input contains the child without acknowledgement [126.40ms]
(pass) T9 Claude stderr fails reattestation [314.13ms]
(pass) T10 resize is silent and subsequent input arrives [102.09ms]

 5 pass
 1 fail
 19 expect() calls
Ran 6 tests across 1 file. [1208.00ms]
Sat Jan  2 07:09:04 UTC 2027
run status 1
run 19
Sat Jan  2 07:09:04 UTC 2027
bun test v1.4.2 (744846f84)

test/phase3b/m6-correction-3.test.ts:
(pass) T2 both surfaces attest and reach presentation [253.00ms]
(pass) T3 a 100000 byte line arrives whole [104.54ms]
63 |     closeSync(1);
64 |     await Bun.sleep(100);
65 |     writeSync(2, "err");
66 |   `, () => {});
67 |   expect(result.text).toBe("outerr");
68 |   expect(result.events.slice(-2)).toEqual(["drained", "exited"]);
                                       ^
error: expect(received).toEqual(expected)

  [
-   "drained",
-   "exited",
+   "output",
+   "output",
  ]

- Expected  - 2
+ Received  + 2

      at <anonymous> (/Users/michaeldaley/builds/m6-c3/tui/test/phase3b/m6-correction-3.test.ts:68:35)
(fail) T4 both streams precede drained and exited [211.30ms]
(pass) T8 closed input contains the child without acknowledgement [129.81ms]
(pass) T9 Claude stderr fails reattestation [251.04ms]
(pass) T10 resize is silent and subsequent input arrives [166.65ms]

 5 pass
 1 fail
 19 expect() calls
Ran 6 tests across 1 file. [1130.00ms]
Sat Jan  2 07:09:05 UTC 2027
run status 1
run 20
Sat Jan  2 07:09:05 UTC 2027
bun test v1.4.2 (744846f84)

test/phase3b/m6-correction-3.test.ts:
(pass) T2 both surfaces attest and reach presentation [251.40ms]
(pass) T3 a 100000 byte line arrives whole [112.34ms]
63 |     closeSync(1);
64 |     await Bun.sleep(100);
65 |     writeSync(2, "err");
66 |   `, () => {});
67 |   expect(result.text).toBe("outerr");
68 |   expect(result.events.slice(-2)).toEqual(["drained", "exited"]);
                                       ^
error: expect(received).toEqual(expected)

  [
-   "drained",
-   "exited",
+   "output",
+   "output",
  ]

- Expected  - 2
+ Received  + 2

      at <anonymous> (/Users/michaeldaley/builds/m6-c3/tui/test/phase3b/m6-correction-3.test.ts:68:35)
(fail) T4 both streams precede drained and exited [200.98ms]
(pass) T8 closed input contains the child without acknowledgement [122.64ms]
(pass) T9 Claude stderr fails reattestation [246.98ms]
(pass) T10 resize is silent and subsequent input arrives [118.83ms]

 5 pass
 1 fail
 19 expect() calls
Ran 6 tests across 1 file. [1068.00ms]
Sat Jan  2 07:09:06 UTC 2027
run status 1
failed runs 20
Sat Jan  2 07:09:06 UTC 2027
exit status 0
~~~~~~~


logs/091-diagnostic.log 731f5d3f6c10cf16bc89abe157d9d44fe8479284931b0fe97bd6f83e25e112e5

~~~~~~~
cd tui && grep -nE 'env:|PATH|stderr|Bun.spawn' packages/broker/src/pty-host-supervisor.ts && sed -n '260,286p' packages/pty-host/src/main.ts && cp packages/pty-host/test/child-streams.test.ts /private/tmp/m6-c3.WRUooL6p/stream-original && sed -i '' '/const status = await host.exited;/a\
      console.log("host diagnostic", status, await errors);
' packages/pty-host/test/child-streams.test.ts && git diff --no-index /private/tmp/m6-c3.WRUooL6p/stream-original packages/pty-host/test/child-streams.test.ts
 2:09  5 users, load averages: 2.04 1.78 1.81
23://   - The write end is a `FileSink` created by `Bun.spawn` with
63:  readonly env: Readonly<Record<string, string>>;
432:  const proc = Bun.spawn([BUN_EXECUTABLE, "--no-env-file", HOST_ENTRY], {
436:    stderr: "pipe",
438:    env: { ...descriptor.env },
444:  // deliberate EOF. Stdout/stderr remain the fact and diagnostics channels.
467:      env: descriptor.env,
  return false;
}

export function defaultChildRunningProbe(session: GovernedSession): boolean {
  const child = session.child;
  // Bun: killed/exitCode/signalCode reflect a reaped process.
  if (child.killed) return false;
  if (child.exitCode !== null || child.signalCode !== null) return false;
  try {
    process.kill(child.pid, 0);
  } catch (err) {
    // Only ESRCH proves absence. EPERM/EACCES/unknown → still-running
    // (fail closed toward containment).
    return classifyKillZeroError(err) !== "absent";
  }
  // Entry exists: running or zombie. Only "running" is live-child failure.
  if (isZombiePid(child.pid)) return false;
  return true;
}

function isPtyReadLifecycleError(err: unknown): boolean {
  return err instanceof PtyReadError || (err instanceof Error && err.name === "PtyReadError");
}

/**
 * How the session closer correlates the two independent lifecycle facts
 * (child termination and PTY termination). Arrival order is not meaningful
diff --git a/private/tmp/m6-c3.WRUooL6p/stream-original b/packages/pty-host/test/child-streams.test.ts
index cec679d..43a8967 100644
--- a/private/tmp/m6-c3.WRUooL6p/stream-original
+++ b/packages/pty-host/test/child-streams.test.ts
@@ -163,6 +163,7 @@ test("T7 unread input leaves the host clean", async () => {
         }
       }
       const status = await host.exited;
+      console.log("host diagnostic", status, await errors);
       expect(kinds).toContain("ack");
       expect(kinds.slice(-2)).toEqual(["drained", "exited"]);
       expect(status).toBe(0);
exit status 1
~~~~~~~


logs/093-diagnostic.log a3810912f6d263f4e3f4ac24eed1e0eab8e94f2f5e9a307b1c996e86012d7743

~~~~~~~
cd tui || exit 1
export PATH="/Users/michaeldaley/.bun/bin:$PATH"
[[ $(command -v bun) = /Users/michaeldaley/.bun/bin/bun && $(command -v bunx) = /Users/michaeldaley/.bun/bin/bunx && $(readlink /Users/michaeldaley/.bun/bin/bunx) = bun && $(shasum -a 256 /Users/michaeldaley/.bun/bin/bun) = "35d20dd0263e5c950194434b925454fdfa9ba6e4467da960410fa05b08a7a5b5  /Users/michaeldaley/.bun/bin/bun" ]] || exit 1
bun test packages/pty-host/test/child-streams.test.ts
 2:26  up  6:31, 5 users, load averages: 1.64 1.55 1.63
Sat Jan  2 07:26:38 UTC 2027
bun test v1.4.2 (744846f84)

packages/pty-host/test/child-streams.test.ts:
(pass) T1 child leads its group without a terminal on any descriptor [334.03ms]
(pass) T5 signalled close waits for settlement [165.49ms]
(pass) T6 held streams fail closed and release after host termination [308.41ms]
(pass) T6 held streams fail closed and release after voluntary exit [202.75ms]
host diagnostic 1 244 |       // fails closed toward running.
245 |       return false;
246 |     }
247 |   }
248 |   if (process.platform === "darwin") {
249 |     const result = Bun.spawnSync(["ps", "-o", "state=", "-p", String(pid)], {
                             ^
error: Executable not found in $PATH: "ps"
  path: "ps",
 errno: -2,
  code: "ENOENT"

      at isZombiePid (/Users/michaeldaley/builds/m6-c3/tui/packages/pty-host/src/main.ts:249:24)
      at defaultChildRunningProbe (/Users/michaeldaley/builds/m6-c3/tui/packages/pty-host/src/main.ts:276:7)
      at onPtySettled (/Users/michaeldaley/builds/m6-c3/tui/packages/pty-host/src/main.ts:527:10)
      at runSteadyState (/Users/michaeldaley/builds/m6-c3/tui/packages/pty-host/src/main.ts:572:13)
      at async main (/Users/michaeldaley/builds/m6-c3/tui/packages/pty-host/src/main.ts:778:9)

Bun v1.4.2 (macOS arm64)

163 |         }
164 |       }
165 |       const status = await host.exited;
166 |       console.log("host diagnostic", status, await errors);
167 |       expect(kinds).toContain("ack");
168 |       expect(kinds.slice(-2)).toEqual(["drained", "exited"]);
                                    ^
error: expect(received).toEqual(expected)

  [
-   "drained",
-   "exited",
+   "ready",
+   "ack",
  ]

- Expected  - 2
+ Received  + 2

      at <anonymous> (/Users/michaeldaley/builds/m6-c3/tui/packages/pty-host/test/child-streams.test.ts:168:31)
(fail) T7 unread input leaves the host clean [165.13ms]

 4 pass
 1 fail
 16 expect() calls
Ran 5 tests across 1 file. [1210.00ms]
Sat Jan  2 07:26:40 UTC 2027
exit status 1
~~~~~~~


logs/094-restore.log 9156875998656c9e3f6a88aa3a4c99b1b322b07718345198ec8e3812d39ed950

~~~~~~~
cp /private/tmp/m6-c3.WRUooL6p/stream-original tui/packages/pty-host/test/child-streams.test.ts && git diff --no-index /private/tmp/m6-c3.WRUooL6p/stream-original tui/packages/pty-host/test/child-streams.test.ts && awk '/^SOURCE /{use=($0~/DEC-20261123-01-madv/)} use && /^B21\./{show=1} /^B22\./{show=0} use && show {print}' logs/033-decisions.log && git -C tui grep -nE 'PATH:|PATH =' -- test/phase3b/preflight-input.ts packages/pty-host/test/main-guard.test.ts packages/broker/test/pty-host-supervisor.test.ts
 2:26  5 users, load averages: 1.99 1.63 1.66
B21. **Tests and breaks.** Each test is named for what it proves, uses stand-in executables or synthetic streams, and is shown failing on a deliberate break of the code or value it guards, after which the break is restored. No test or evidence script reads my home's governed or personal configuration folders, the managed-settings folders of either operating system, or any real key: each takes disposable folders as the working directory and folders of B16, uses a `TMPDIR` made for it outside `/tmp` and `/var/tmp`, and has an approved `PATH` that holds only folders of stand-ins; the preflight input may carry my real home path as a string that nothing reads. They prove:
1. for each surface, a healthy start: composition, both probes, the attestation and the `present` callback, in the order of Phase 3A design §2.1, with a transcript kept as offline evidence;
2. a barrier failure that exits nonzero naming the component, with a transcript;
3. for each surface, each attestation failure of B17 item 4: a wrong model; for `claude-code` also an unsupported version, a provider other than `firstParty`, and a `result` that is an error or has `is_error` true; a missing, malformed or duplicate event; an echoed input line; the deadline passing; a cancellation, after which the timer is cleared, the subscription closed and the child group ended; a tool call; a round-trip beyond the limit; and a write beyond the budget of B20 item 1, made by invoking, for one start, the attester composition installs a second time; each with its typed failure, and transcripts of an attestation failure and of a fallback;
4. for each surface, the handover of B17 item 1: a read that ends the attestation's `result` and begins a later event, whose rest arrives in the next read, gives the continuous monitor that event whole; a failure the monitor finds before activation fails the build as `reattestation_failed`; for `claude-code`, that a later response naming another model, or the fallback event, ends the session as `identity_mismatch` (plan §2D item 12); and for `madv-surface`, that a later response failing the parser's checks ends the session with the reason B17 item 4 names, and that only the attestation message carries `no_tools`;
5. the exact bytes each encoder writes for a fixed message, both forms of madv-surface's included;
6. each detector of B16 item 4;
7. that composition passes preflight the user, managed, project and local settings sources, and that a refused project or local file in a child's working directory stops the start (B16 item 5);
8. `managedSettingsDirectory` with `darwin`, `linux` and another value, and with `process.platform`, comparing the returned path only and reading nothing there, and each stop of B18 (`DEC-20261119-02` B5);
9. the validator of B19: each key of its items 1 to 6 passes with each value it allows; synthetic files with the keys and values A14 records for each host, built in the test, pass, the Ubuntu one with an envelope whose `claude-code` model is `claude-fable-5-2`; and each other key, and each other value of those keys, fails;
10. for the first ADVISORY finding of A8, that a `model_response` naming a Claude id, and one of an unknown family, each without `response_id`, give `model_refused` and `domain_unresolved`, so that moving the `response_id` check first fails;
11. for the second, the `required` and `secret` attribute of every variable of `madv-surface-v1`, so that turning the requirement of `MINIMAX_API_KEY` off fails; that break is made in `packages/supervisor/src/environment.ts`;
12. by a test under `test/phase3b/`, that no file under `apps/` imports the internal test seam of `build.ts` or of `preflight.ts`, and that `runTransactionalBuild(input)` with no attester still fails as the base's tests require.
If the builder declines a break, it records that in one line and goes on, and I make the break at its last commit before the push.

packages/broker/test/pty-host-supervisor.test.ts:166:    PATH: process.env.PATH ?? "",
packages/broker/test/pty-host-supervisor.test.ts:1067:    env: { PATH: "/bin:/usr/bin" },
packages/broker/test/pty-host-supervisor.test.ts:1326:    PATH: "/bin:/usr/bin",
packages/broker/test/pty-host-supervisor.test.ts:1404:    env: { PATH: "/bin:/usr/bin" },
packages/broker/test/pty-host-supervisor.test.ts:1464:    env: { PATH: "/usr/bin:/bin" },
packages/broker/test/pty-host-supervisor.test.ts:1516:    env: { PATH: "/usr/bin:/bin" },
packages/broker/test/pty-host-supervisor.test.ts:1562:    env: { PATH: "/usr/bin:/bin" },
packages/broker/test/pty-host-supervisor.test.ts:1601:    env: { PATH: "/usr/bin:/bin" },
packages/pty-host/test/main-guard.test.ts:237:      env: { MADV_LAUNCH_PATH: sentinel.scriptPath, MADV_RUNTIME_DIR: "/tmp" },
packages/pty-host/test/main-guard.test.ts:254:      env: { MADV_LAUNCH_PATH: sentinel.scriptPath },
test/phase3b/preflight-input.ts:34:      PATH: f.bin, TMPDIR: f.temp, CLAUDE_CONFIG_DIR: config, MINIMAX_API_KEY: "M1-SYNTHETIC-CANARY" },
exit status 0
~~~~~~~


### Halt 1 and signed resume

Report pr/m6-c3-halt-1-report.md SHA-256 11c5d6a68590e7ec429071227d0c0d5d969687ba0330179068c6d965e662e548. B18 required a ruling because the lookup at starting line 252 was outside B15 item 1. DEC-20261231-01 Addendum 1, resume message 1, SHA-256 0b0962295f1f01082f74a22d21b66f553e6e270d506caf5537a9f48677efae42 as received without a final newline, fb417cc9a4e0b8ff4322c7c66206bdd1e64921d214165a744fb930a4d2ba4a5b with one final LF, transcribed in 105. No round or verdict. Identity unchanged. Logs 099–104 confirmed the prompt manifest and contents, CLI, runtime, head and working tree before resuming.

B1 authorizes main.ts lines 251–259. The existing single-child lookup uses /bin/ps and treats inability to start it as no proof of a zombie. B2 gives terminal.ts EXIT_AFTER_EOF_MS of 1000. After both normal EOFs the first of child exit and the timer completes the join. Cancellation bypasses that wait. A read failure rejects directly. B3 adds T13, T14 and K12, K13 after K8. T14 alone exercises that real bound per run. B4 requires twenty clean runs of each file. B5 adds the limitation below and accepts the two restores. B6 replaces delivery version 7 with 8. B7 reserves filing to the verdict act. The drafting assistant's trials supply no build evidence.


logs/097-scope.log eb5dd73230d7c0b3df30a100653ed3b4b1cf1fca6871698a78f0e290adfd6572

~~~~~~~
git -C tui rev-parse HEAD && git -C tui status --porcelain --untracked-files=all && git -C tui show HEAD:packages/pty-host/src/main.ts | awk 'NR>=235 && NR<=282 || NR>=549 && NR<=572 {print NR,$0}' && git -C tui diff -U0 -- packages/pty-host/src/main.ts | grep '^@@' && shasum -a 256 logs/08[45789]-*.log logs/09[0-6]-*.log
 2:27  5 users, load averages: 3.59 2.14 1.85
4e25ddffb38f4e9c3361a0f5d98e0bcfd3d6b2af
 M packages/pty-host/src/main.ts
 M packages/pty-host/src/terminal.ts
 M packages/pty-host/test/main-guard.test.ts
 M test/phase3a/environment-equality.test.ts
 M test/phase3a/fixture-adapters.ts
 M test/phase3a/harness-lifecycle.test.ts
 M test/phase3b/dispatch.test.ts
 M test/phase3b/end-stand-in.ts
 M test/phase3b/m2-offline.ts
 M test/phase3b/m4-stand-in.ts
 M test/phase3b/pty-input-echo.test.ts
 M test/phase3b/scenarios.ts
 M test/phase3b/stand-in.ts
 M test/phase3b/transport-stand-in.ts
 M test/phase3b/transport.ts
 M test/phase3b/unbridged-stand-in.ts
?? packages/pty-host/test/child-streams.test.ts
?? test/phase3b/m6-correction-3.test.ts
235 export function isMacOsZombiePsState(state: string): boolean {
236   return state.trimStart().startsWith("Z");
237 }
238
239 function isZombiePid(pid: number): boolean {
240   if (process.platform === "linux") {
241     try {
242       const stat = readFileSync(`/proc/${pid}/stat`, "utf8");
243       return parseLinuxProcStatState(stat) === "Z";
244     } catch {
245       // Cannot read stat after kill(0) succeeded: do not claim "zombie"
246       // (which would force not-running). Treat as not-zombie so the probe
247       // fails closed toward running.
248       return false;
249     }
250   }
251   if (process.platform === "darwin") {
252     const result = Bun.spawnSync(["ps", "-o", "state=", "-p", String(pid)], {
253       stdout: "pipe",
254       stderr: "ignore",
255     });
256     if (result.exitCode !== 0) return false;
257     const state = new TextDecoder().decode(result.stdout as Uint8Array).trim();
258     return isMacOsZombiePsState(state);
259   }
260   // Unknown platform: cannot discriminate zombies. Treat as not-zombie so
261   // kill(0) success is interpreted as running (fail closed toward
262   // containment if the PTY is already gone).
263   return false;
264 }
265
266 export function defaultChildRunningProbe(session: GovernedSession): boolean {
267   const child = session.child;
268   // Bun: killed/exitCode/signalCode reflect a reaped process.
269   if (child.killed) return false;
270   if (child.exitCode !== null || child.signalCode !== null) return false;
271   try {
272     process.kill(child.pid, 0);
273   } catch (err) {
274     // Only ESRCH proves absence. EPERM/EACCES/unknown → still-running
275     // (fail closed toward containment).
276     return classifyKillZeroError(err) !== "absent";
277   }
278   // Entry exists: running or zombie. Only "running" is live-child failure.
279   if (isZombiePid(child.pid)) return false;
280   return true;
281 }
282
549   async function onPtySettled(kind: "pty_closed" | "pty_read_error", err?: Error): Promise<void> {
550     if (childExitedObserved) {
551       // Both facts present (either order). Join succeeds; EIO is fine.
552       await close({ announce: false, signal: false, ptyPath: "pty_already_settled_success" });
553       return;
554     }
555     if (!isChildRunning(session)) {
556       // Child is not running (reaped, fully gone, or zombie). Await the
557       // authoritative exited promise — however many turns that takes — then
558       // complete the successful join. No containment.
559       await session.child.exited;
560       childExitedObserved = true;
561       await close({ announce: false, signal: false, ptyPath: "pty_already_settled_success" });
562       return;
563     }
564     // PTY gone beneath an authoritatively live child: fail closed once.
565     const detail =
566       kind === "pty_read_error" && err
567         ? `PTY read error while child still running: ${err.message}`
568         : "PTY closed while child still running";
569     process.stderr.write(`pty-host: ${detail}; containing the child and failing closed\n`);
570     process.exitCode = 1;
571     await close({ announce: false, signal: true, ptyPath: "pty_already_settled_failure" });
572   }
@@ -134,6 +134,3 @@ export function makeOutputPipeline(): {
@@ -436,23 +433,2 @@ export function makeSessionCloser(
@@ -479,8 +455,4 @@ export function makeSessionCloser(
@@ -709,16 +681,2 @@ export async function runSteadyState(
4edf7a8c6da7ae4316cebb8167636907254cf36094e0af565fd34b41201948ce  logs/084-wait.log
a68b968300261f984f34c1829518a589924ce4e009ce91775d61fefb923fa775  logs/085-c1.log
311468490d092af37ec28716dc82c24b6ea0c3bcbf22f095698b533586b7dd32  logs/087-wait.log
56357da495bd5741e6b340729202aa13e85d352ebb1b95528953c5098e28464d  logs/088-before.log
193e9833cb0a302af83591abfa16a0f0ed285b9dddec2421f4ea58cc7de31e17  logs/089-wait.log
dd5a62b3b981311bed8e5004abcc754c2910f24f3698a9d6bd9be2d793032c2d  logs/090-before.log
731f5d3f6c10cf16bc89abe157d9d44fe8479284931b0fe97bd6f83e25e112e5  logs/091-diagnostic.log
a0f728109df0ee2d20a6746431350167e5261623a7907f2f0b02620caaabbc30  logs/092-wait.log
a3810912f6d263f4e3f4ac24eed1e0eab8e94f2f5e9a307b1c996e86012d7743  logs/093-diagnostic.log
9156875998656c9e3f6a88aa3a4c99b1b322b07718345198ec8e3812d39ed950  logs/094-restore.log
7054a7be0f29c9bd47fbcb1bbb5e76b0c0ddb97add4af8feccb42148020c69e0  logs/095-lifecycle.log
85c1158ac9c1f91b46243fee02fed29765f8077cf6647ff42c9ee37e536e9260  logs/096-live-child.log
exit status 0
~~~~~~~


B11 item 1. Log 109 had seven passes including T7, T13 and T14 but command status 1. In T6 I restored an undefined exit code after exercising status 1. I applied the existing test pattern in 110, restoring zero when previously undefined, in 111. No assertion changed. Logs 113 and 115 each contain fifty consecutive isolated passes with status zero, including the twenty required by B4. This also verifies the fixes to T4 and T7. The load wait precedes each loop command, with each iteration timed and logged separately inside it. I used combined wait and test approvals with separate logs where indicated by consecutive wait and run logs. K1 used separate wait commands. No second load interval, request to quiet the host or repeat to obtain a pass was needed.

B11 item 5. The C1 staging range included a blank path and omitted terminal.ts. Git rejected the blank path in 117. I staged terminal.ts and verified the complete list in 118 before committing. The context search in 180 found no matching example and returned 1. Logs 181–184 supplied the types and constraints.

B11 item 1. C2 used fixed supervisor answers to compose failures and a fixed composition answer to exercise startCommand. Its storage root, capabilities and executable paths are disposable. T12 uses detail from an actual offline stand-in failure. Logs 187 and 189 show the first type check and failed tests. Repeated setup in each test attempted to create the same exclusive capability records twice. I moved setup to once per fixture in 190. TypeScript and the file passed in 191 and 193 without assertion changes. The full run followed both commits and all breaks.


logs/109-verify.log 6194a56b60a213b86f4139bdf0a4a4349344fd35a7ce35c3709540b0c73e0fc4

~~~~~~~
for run in {1..50}; do
print "run $run"; uptime; date -u
(
cd tui || exit 1
export PATH="/Users/michaeldaley/.bun/bin:$PATH"
[[ $(command -v bun) = /Users/michaeldaley/.bun/bin/bun && $(command -v bunx) = /Users/michaeldaley/.bun/bin/bunx && $(readlink /Users/michaeldaley/.bun/bin/bunx) = bun && $(shasum -a 256 /Users/michaeldaley/.bun/bin/bun) = "35d20dd0263e5c950194434b925454fdfa9ba6e4467da960410fa05b08a7a5b5  /Users/michaeldaley/.bun/bin/bun" ]] || exit 1
bun test packages/pty-host/test/child-streams.test.ts
)
rc=$?; date -u; print "run status $rc"
(( rc == 0 )) || exit $rc
done
 3:52  up  7:57, 5 users, load averages: 1.71 1.53 1.56
Sat Jan  2 08:52:43 UTC 2027
run 1
 3:52  up  7:57, 5 users, load averages: 1.71 1.53 1.56
Sat Jan  2 08:52:43 UTC 2027
bun test v1.4.2 (744846f84)

packages/pty-host/test/child-streams.test.ts:
(pass) T1 child leads its group without a terminal on any descriptor [282.67ms]
(pass) T5 signalled close waits for settlement [155.32ms]
(pass) T6 held streams fail closed and release after host termination [203.24ms]
(pass) T6 held streams fail closed and release after voluntary exit [238.63ms]
(pass) T7 unread input leaves the host clean [141.98ms]
(pass) T13 streams close before a voluntary exit and the host joins [344.37ms]
(pass) T14 a live child with both streams closed is contained [1175.34ms]

 7 pass
 0 fail
 26 expect() calls
Ran 7 tests across 1 file. [2.56s]
Sat Jan  2 08:52:46 UTC 2027
run status 1
Sat Jan  2 08:52:46 UTC 2027
exit status 1
~~~~~~~


logs/111-cleanup.log 2cf7e783b4654a75bc65cf0d866a8d34ece12ded58ef25e9ac012c5cf4ee6389

~~~~~~~
sed -i '' 's/process.exitCode = previous;/process.exitCode = previous === undefined ? 0 : previous;/' tui/packages/pty-host/test/child-streams.test.ts && grep -n 'process.exitCode' tui/packages/pty-host/test/child-streams.test.ts
 3:52  5 users, load averages: 1.78 1.56 1.56
39:  const out = process.stdout.write, err = process.stderr.write, previous = process.exitCode;
49:    return { facts, errors, status: process.exitCode };
53:    process.exitCode = previous === undefined ? 0 : previous;
exit status 0
~~~~~~~


logs/189-c2.log 360dcd07fe473b52b1fc54618c3e18621da74fb0b72dbf3c00f9fd636671dee1

~~~~~~~
cd tui || exit 1
export PATH="/Users/michaeldaley/.bun/bin:$PATH"
[[ $(command -v bun) = /Users/michaeldaley/.bun/bin/bun && $(command -v bunx) = /Users/michaeldaley/.bun/bin/bunx && $(readlink /Users/michaeldaley/.bun/bin/bunx) = bun && $(shasum -a 256 /Users/michaeldaley/.bun/bin/bun) = "35d20dd0263e5c950194434b925454fdfa9ba6e4467da960410fa05b08a7a5b5  /Users/michaeldaley/.bun/bin/bun" ]] || exit 1
bun test test/phase3b/m6-correction-3.test.ts
 7:50  up 11:55, 5 users, load averages: 1.97 1.64 1.49
Sat Jan  2 12:50:20 UTC 2027
bun test v1.4.2 (744846f84)

test/phase3b/m6-correction-3.test.ts:
(pass) T2 both surfaces attest and reach presentation [376.10ms]
(pass) T3 a 100000 byte line arrives whole [155.70ms]
(pass) T4 both streams precede drained and exited [235.09ms]
(pass) T8 closed input contains the child without acknowledgement [239.93ms]
(pass) T9 Claude stderr fails reattestation [287.97ms]
(pass) T10 resize is silent and subsequent input arrives [141.90ms]
50 |   const entry = capabilityRecordFilename(parsed);
51 |   const file = join(directory, entry);
52 |   try {
53 |     writeFileSync(file, `${JSON.stringify(parsed)}\n`, { flag: "wx", mode: 0o600 });
54 |   } catch (error) {
55 |     throw new CapabilityStoreError((error as NodeJS.ErrnoException).code === "EEXIST" ? "exists" : "invalid_root", entry);
               ^
CapabilityStoreError: capability store rejected: exists (2027-01-02T12:50:22.320Z-a9a2fb967c051c88814ac1a0964885be49c0ff6cfb0dc4e90c2bfdb7fc3e31aa-linux-6487918628cb1d797efdf19553d5fb5d5bcb37257d6611cc3686ba5b67d941bb.json)
  kind: "exists",
 entry: "2027-01-02T12:50:22.320Z-a9a2fb967c051c88814ac1a0964885be49c0ff6cfb0dc4e90c2bfdb7fc3e31aa-linux-6487918628cb1d797efdf19553d5fb5d5bcb37257d6611cc3686ba5b67d941bb.json",

      at writeCapabilityRecord (/Users/michaeldaley/builds/m6-c3/tui/packages/storage/src/capability-store.ts:55:11)
      at offlinePreflight (/Users/michaeldaley/builds/m6-c3/tui/test/phase3b/preflight-input.ts:18:5)
      at composeFailure (/Users/michaeldaley/builds/m6-c3/tui/test/phase3b/m6-correction-3.test.ts:117:17)
      at <anonymous> (/Users/michaeldaley/builds/m6-c3/tui/test/phase3b/m6-correction-3.test.ts:181:28)
(fail) T11 start reports known failures in both forms [61.89ms]
50 |   const entry = capabilityRecordFilename(parsed);
51 |   const file = join(directory, entry);
52 |   try {
53 |     writeFileSync(file, `${JSON.stringify(parsed)}\n`, { flag: "wx", mode: 0o600 });
54 |   } catch (error) {
55 |     throw new CapabilityStoreError((error as NodeJS.ErrnoException).code === "EEXIST" ? "exists" : "invalid_root", entry);
               ^
CapabilityStoreError: capability store rejected: exists (2027-01-02T12:50:22.646Z-a9a2fb967c051c88814ac1a0964885be49c0ff6cfb0dc4e90c2bfdb7fc3e31aa-linux-6487918628cb1d797efdf19553d5fb5d5bcb37257d6611cc3686ba5b67d941bb.json)
  kind: "exists",
 entry: "2027-01-02T12:50:22.646Z-a9a2fb967c051c88814ac1a0964885be49c0ff6cfb0dc4e90c2bfdb7fc3e31aa-linux-6487918628cb1d797efdf19553d5fb5d5bcb37257d6611cc3686ba5b67d941bb.json",

      at writeCapabilityRecord (/Users/michaeldaley/builds/m6-c3/tui/packages/storage/src/capability-store.ts:55:11)
      at offlinePreflight (/Users/michaeldaley/builds/m6-c3/tui/test/phase3b/preflight-input.ts:18:5)
      at composeFailure (/Users/michaeldaley/builds/m6-c3/tui/test/phase3b/m6-correction-3.test.ts:117:17)
      at <anonymous> (/Users/michaeldaley/builds/m6-c3/tui/test/phase3b/m6-correction-3.test.ts:201:28)
(fail) T12 start excludes execution ids and invalid pairs [325.05ms]

 6 pass
 2 fail
 30 expect() calls
Ran 8 tests across 1 file. [1.84s]
Sat Jan  2 12:50:22 UTC 2027
exit status 1
~~~~~~~


logs/190-fixture.log ae64475aa8f82c17bfe92c256a29941d47b841a51f6df48e6f4f69bb989956fc

~~~~~~~
p=tui/test/phase3b/m6-correction-3.test.ts
sed -i '' -e 's/async function composeFailure(f: Offline, detail/async function composeFailure(f: Offline, input: supervisor.PreflightInput, detail/' -e '/^  const input = offlinePreflight(f);$/d' -e '/^    for (const \[surface, cause\]/i\
    const input = offlinePreflight(f);
' -e '/^    const result = await render(f, await composeFailure/i\
    const input = offlinePreflight(f);
' -e 's/composeFailure(f, /composeFailure(f, input, /g' -e 's/composeFailure(f)/composeFailure(f, input)/g' "$p" && grep -nE 'composeFailure|offlinePreflight|expect\(result.human|expect\(await render' "$p"
 7:50  5 users, load averages: 1.90 1.64 1.49
12:import { offlinePreflight } from "./preflight-input";
116:async function composeFailure(f: Offline, input: supervisor.PreflightInput, detail?: string): Promise<Outcome> {
178:    const input = offlinePreflight(f);
181:      const result = await composeFailure(f, input, "step=reattest execution=private failure=reattestation_failed surface=" + surface + " cause=" + cause);
182:      expect(await render(f, result)).toEqual(expected("reattest", "reattestation_failed", surface, cause));
184:    expect(await render(f, await composeFailure(f, input))).toEqual(expected("preflight", "home_mismatch"));
185:    expect(await render(f, { exitCode: 1, component: "present", detail: "private" })).toEqual(expected("present"));
194:    const input = offlinePreflight(f);
195:    const result = await render(f, await composeFailure(f, input, offline.detail));
196:    expect(result.human.stderr).not.toContain("builder");
202:      const answer = await composeFailure(f, input, "step=reattest execution=private failure=reattestation_failed" + suffix);
203:      expect(await render(f, answer)).toEqual(expected("reattest", "reattestation_failed"));
exit status 0
~~~~~~~


logs/193-c2.log e1cc74b63dff216eb0dea00d302da564156b5eda23f9764869adcfdefb90f311

~~~~~~~
cd tui || exit 1
export PATH="/Users/michaeldaley/.bun/bin:$PATH"
[[ $(command -v bun) = /Users/michaeldaley/.bun/bin/bun && $(command -v bunx) = /Users/michaeldaley/.bun/bin/bunx && $(readlink /Users/michaeldaley/.bun/bin/bunx) = bun && $(shasum -a 256 /Users/michaeldaley/.bun/bin/bun) = "35d20dd0263e5c950194434b925454fdfa9ba6e4467da960410fa05b08a7a5b5  /Users/michaeldaley/.bun/bin/bun" ]] || exit 1
bun test test/phase3b/m6-correction-3.test.ts
 7:54  up 12 hrs, 5 users, load averages: 1.27 1.53 1.48
Sat Jan  2 12:54:57 UTC 2027
bun test v1.4.2 (744846f84)

test/phase3b/m6-correction-3.test.ts:
(pass) T2 both surfaces attest and reach presentation [345.71ms]
(pass) T3 a 100000 byte line arrives whole [114.50ms]
(pass) T4 both streams precede drained and exited [212.90ms]
(pass) T8 closed input contains the child without acknowledgement [118.79ms]
(pass) T9 Claude stderr fails reattestation [280.92ms]
(pass) T10 resize is silent and subsequent input arrives [126.85ms]
(pass) T11 start reports known failures in both forms [64.07ms]
(pass) T12 start excludes execution ids and invalid pairs [332.31ms]

 8 pass
 0 fail
 68 expect() calls
Ran 8 tests across 1 file. [1.61s]
Sat Jan  2 12:54:58 UTC 2027
exit status 0
~~~~~~~

### B14 proof table including Addendum 1 B3

| B14 row | Test | Break |
| --- | --- | --- |
| 1 | T1 child leads its group without a terminal on any descriptor | K1 |
| 13 | T13 streams close before a voluntary exit and the host joins | K12 |
| 14 | T14 a live child with both streams closed is contained | K13 |
| 5 | T5 signalled close waits for settlement | K3 |
| 6 | T6 held streams fail closed and release after host termination | K4 |
| 6 | T6 held streams fail closed and release after voluntary exit | K4 |
| 7 | T7 unread input leaves the host clean | K5 |
| 10 | T10 resize is silent and subsequent input arrives | K8 |
| 11 | T11 start reports known failures in both forms | K9 |
| 12 | T12 start excludes execution ids and invalid pairs | K10 and K11 |
| 2 | T2 both surfaces attest and reach presentation | K1 |
| 3 | T3 a 100000 byte line arrives whole | K1 |
| 4 | T4 both streams precede drained and exited | K2 |
| 8 | T8 closed input contains the child without acknowledgement | K6 |
| 9 | T9 Claude stderr fails reattestation | K7 |

### B11 item 4 deliberate breaks

Each diff was local to one production file. The following records give the diff, test results for the entire file including collateral failures, assertion locations, and the empty file status and matching working and committed hashes after restoration. Runtime and wait logs immediately precede the tests in the index. All targets failed at their guarded assertion. None declined.

#### K1

Original terminal. T2 and T3 caught start refusal and a damaged line. T1 timed out waiting for the old terminal callback before its descriptor assertion, so this attempt was inconclusive for T1. T5 and T14 also timed out. Bun reported killing a dangling process.

logs/120-K1-diff.log 3b43a2391db335cb56ddb9325e6527de9b54e3c222efdbe3f9c378c4f3e4e730

~~~~~~~
diff --git a/packages/pty-host/src/terminal.ts b/packages/pty-host/src/terminal.ts
index 25c0a77..9009665 100644
--- a/packages/pty-host/src/terminal.ts
+++ b/packages/pty-host/src/terminal.ts
@@ -1,5 +1,26 @@
-// The frame protocol retains the terminal names for a child on three pipes.
-// Only legacy terminal lifecycle errors represent normal Linux PTY closure.
+// packages/pty-host/src/terminal.ts
+// Minimal Bun.Terminal wrapper: one PTY, one governed child. No workspace
+// imports — private infrastructure, closed operation set only.
+
+/**
+ * `Bun.Terminal`'s `exit` callback reports PTY lifecycle status, not the
+ * subprocess exit code: `exitCode === 0` is a clean EOF, `exitCode === 1` is
+ * a PTY read error. A read error is not a successful closure and must not
+ * be treated as one.
+ *
+ * Authoritative contract (bun-types 1.3.14, bun.d.ts:7789): "Callback invoked
+ * when the PTY stream closes (EOF or read error). Note: exitCode is a PTY
+ * lifecycle status (0=clean EOF, 1=error), NOT the subprocess exit code. Use
+ * Subprocess.exited or onExit callback for actual process exit information."
+ *
+ * Corroborating spike evidence (test/phase3a/spike/bun-terminal-spike.ts,
+ * descriptor-hygiene criterion): the same child (`/bin/cat`, which exits 0)
+ * reports `code:0` (EOF) on macOS and `code:1` (EIO on the slave read) on
+ * Linux — the reported value tracks the PTY's read representation, not the
+ * child's exit code. The child's authoritative exit code is read from
+ * `Bun.Subprocess.exitCode`/`signalCode` after reaping, never from this
+ * callback.
+ */
 export class PtyReadError extends Error {
   constructor(exitCode: number, signal: string | null) {
     super(`PTY lifecycle reported a read error (exitCode=${exitCode}, signal=${signal ?? "null"})`);
@@ -8,75 +29,58 @@ export class PtyReadError extends Error {
 }

 export interface GovernedSession {
-  readonly terminal: {
-    write(bytes: Uint8Array): void;
-    resize(cols: number, rows: number): void;
-    close(): void;
-  };
+  readonly terminal: Bun.Terminal;
   readonly child: Bun.Subprocess;
   // A `detached: true` spawn makes the child the leader of its own new
   // process group, so its pgid equals its pid at spawn time.
   readonly pgid: number;
-  // Independent of child reaping. Both streams must reach EOF for success.
+  /**
+   * Settles once `Bun.Terminal`'s own `exit` lifecycle callback fires — PTY
+   * EOF/read closure, which is distinct from `Bun.Subprocess.exited` (child
+   * process reaping) and, empirically, fires strictly after every `data`
+   * callback the PTY will ever deliver. This is the only reliable "no
+   * further output callback can occur" signal; a fixed quiet interval since
+   * the last callback is not — it can only prove nothing has arrived *yet*,
+   * never that nothing more will.
+   *
+   * Resolves only on a clean EOF (`exitCode === 0`); rejects with
+   * `PtyReadError` on a PTY read error (`exitCode === 1`) — a non-clean
+   * lifecycle result is not a successful closure.
+   */
   readonly ptyClosed: Promise<void>;
 }

-const EXIT_AFTER_EOF_MS = 1000;
-
 export function spawnGoverned(
   path: string,
   argv: readonly string[],
   env: Readonly<Record<string, string>>,
   onOutput: (bytes: Uint8Array) => void,
 ): GovernedSession {
+  let resolvePtyClosed: () => void = () => {};
+  let rejectPtyClosed: (err: Error) => void = () => {};
+  const ptyClosed = new Promise<void>((resolve, reject) => {
+    resolvePtyClosed = resolve;
+    rejectPtyClosed = reject;
+  });
+
+  const terminal = new Bun.Terminal({
+    cols: 80,
+    rows: 24,
+    name: "xterm-256color",
+    data: (_terminal, chunk) => onOutput(chunk),
+    exit: (_terminal, exitCode, signal) => {
+      if (exitCode === 0) {
+        resolvePtyClosed();
+      } else {
+        rejectPtyClosed(new PtyReadError(exitCode, signal));
+      }
+    },
+  });
+  terminal.localFlags &= ~8; // ECHO on macOS and Linux.
   const child = Bun.spawn([path, ...argv], {
-    stdin: "pipe", stdout: "pipe", stderr: "pipe",
+    terminal,
     detached: true,
     env: { ...env },
   });
-  const stdout = child.stdout.getReader();
-  const stderr = child.stderr.getReader();
-  let closed = false;
-  async function forward(reader: typeof stdout): Promise<void> {
-    for (;;) {
-      const { done, value } = await reader.read();
-      if (done || closed) return;
-      onOutput(value);
-    }
-  }
-  // EOF can precede reaping. Give the exit observer a bounded opportunity
-  // to join, then let the host check liveness. Cancellation skips the wait.
-  const ptyClosed = Promise.all([forward(stdout), forward(stderr)]).then(async () => {
-    if (closed) return;
-    let timer: ReturnType<typeof setTimeout> | undefined;
-    try {
-      await Promise.race([
-        child.exited,
-        new Promise<void>(resolve => { timer = setTimeout(resolve, EXIT_AFTER_EOF_MS); }),
-      ]);
-    } finally { clearTimeout(timer); }
-  });
-
-  // FileSink can throw before returning or reject later with bytes pending.
-  // A later failure cannot retract an ack. Refuse all subsequent input.
-  let failed = false;
-  function observe(result: number | Promise<number> | void): void {
-    if (result instanceof Promise) void result.catch(() => { failed = true; });
-  }
-  const terminal = {
-    write(bytes: Uint8Array) {
-      if (closed || failed) throw new Error("child input closed");
-      observe(child.stdin.write(bytes));
-      observe(child.stdin.flush());
-    },
-    resize() { /* A pipe has no window. */ },
-    close() {
-      if (closed) return;
-      closed = true;
-      void stdout.cancel().catch(() => {});
-      void stderr.cancel().catch(() => {});
-      try { observe(child.stdin.end()); } catch { failed = true; }
-    },
-  };
   return { terminal, child, pgid: child.pid, ptyClosed };
 }
Sat Jan  2 08:59:25 UTC 2027
exit status 0
~~~~~~~


logs/123-K1-streams.log 992dd31147e2464c18e57b0fa3d6e0f8ea991eadacca2e4dcea53e9709f82203

~~~~~~~
bun test v1.4.2 (744846f84)

packages/pty-host/test/child-streams.test.ts:
(fail) T1 child leads its group without a terminal on any descriptor [5000.49ms]
  ^ this test timed out after 5000ms.
(fail) T5 signalled close waits for settlement [5001.54ms]
  ^ this test timed out after 5000ms.
(pass) T6 held streams fail closed and release after host termination [215.68ms]
(pass) T6 held streams fail closed and release after voluntary exit [185.75ms]
162 |           if (fact.kind === "ack" && fact.ofKind === "input") writeFileSync(join(f.work, "end"), "");
163 |         }
164 |       }
165 |       const status = await host.exited;
166 |       expect(kinds).toContain("ack");
167 |       expect(kinds.slice(-2)).toEqual(["drained", "exited"]);
                                    ^
error: expect(received).toEqual(expected)

  [
-   "drained",
-   "exited",
+   "ack",
+   "output",
  ]

- Expected  - 2
+ Received  + 2

      at <anonymous> (/Users/michaeldaley/builds/m6-c3/tui/packages/pty-host/test/child-streams.test.ts:167:31)
(fail) T7 unread input leaves the host clean [3213.70ms]
222 |   } finally { f.dispose(); }
223 | }
224 |
225 | test("T13 streams close before a voluntary exit and the host joins", async () => {
226 |   const result = await earlyEof(false);
227 |   expect(result.kinds.slice(-2)).toEqual(["drained", "exited"]);
                                       ^
error: expect(received).toEqual(expected)

  [
-   "drained",
-   "exited",
+   "launched",
+   "ready",
  ]

- Expected  - 2
+ Received  + 2

      at <anonymous> (/Users/michaeldaley/builds/m6-c3/tui/packages/pty-host/test/child-streams.test.ts:227:34)
(fail) T13 streams close before a voluntary exit and the host joins [3362.36ms]
killed 1 dangling process
(fail) T14 a live child with both streams closed is contained [5001.59ms]
  ^ this test timed out after 5000ms.

 2 pass
 5 fail
 14 expect() calls
Ran 7 tests across 1 file. [22.00s]
Sat Jan  2 09:00:43 UTC 2027
exit status 1
~~~~~~~


logs/125-K1-offline.log df3fa74b01e9b33bfef610b852e64e86bc2a104629c6e2733f4623f3f7d136fb

~~~~~~~
bun test v1.4.2 (744846f84)

test/phase3b/m6-correction-3.test.ts:
32 |   } finally { f.dispose(); }
33 | }
34 |
35 | test("T2 both surfaces attest and reach presentation", async () => {
36 |   const result = await runOfflineScenario("healthy");
37 |   expect(result.code).toBe(0);
                           ^
error: expect(received).toBe(expected)

Expected: 0
Received: 1

      at <anonymous> (/Users/michaeldaley/builds/m6-c3/tui/test/phase3b/m6-correction-3.test.ts:37:23)
(fail) T2 both surfaces attest and reach presentation [284.37ms]
52 |     });
53 |     setTimeout(() => process.exit(2), 1500);
54 |   `, (host, event) => {
55 |     if (event === "ready") host.send({ kind: "input", bytes: new TextEncoder().encode("a".repeat(99999) + "\n") });
56 |   });
57 |   expect(result.text).toBe("100000");
                           ^
error: expect(received).toBe(expected)

Expected: "100000"
(lines omitted)

      at <anonymous> (/Users/michaeldaley/builds/m6-c3/tui/test/phase3b/m6-correction-3.test.ts:57:23)
(fail) T3 a 100000 byte line arrives whole [4627.89ms]
63 |     closeSync(1);
64 |     await Bun.sleep(100);
65 |     writeSync(2, "err");
66 |   `, () => {});
67 |   expect(result.text).toBe("outerr");
68 |   expect(result.events.slice(-2)).toEqual(["drained", "exited"]);
                                       ^
error: expect(received).toEqual(expected)

  [
-   "drained",
-   "exited",
+   "output",
+   "output",
  ]

- Expected  - 2
+ Received  + 2

      at <anonymous> (/Users/michaeldaley/builds/m6-c3/tui/test/phase3b/m6-correction-3.test.ts:68:35)
(fail) T4 both streams precede drained and exited [3229.63ms]
75 |     await Bun.sleep(1500);
76 |   `, (host, event, text) => {
77 |     if (event === "output" && text === "closed") host.send({ kind: "input", bytes: Uint8Array.of(65) });
78 |   });
79 |   expect(result.text).toBe("closed");
80 |   expect(result.events).not.toContain("ack input");
                                 ^
error: expect(received).not.toContain(expected)

Expected to not contain: "ack input"
Received: [ "launched", "ready", "output", "ack input" ]

      at <anonymous> (/Users/michaeldaley/builds/m6-c3/tui/test/phase3b/m6-correction-3.test.ts:80:29)
(fail) T8 closed input contains the child without acknowledgement [4639.85ms]
(pass) T9 Claude stderr fails reattestation [271.20ms]
 97 |     if (event === "ready") host.send({ kind: "resize", cols: 91, rows: 21 });
 98 |     if (event === "ack resize") host.send({ kind: "input", bytes: Uint8Array.of(65, 10) });
 99 |   });
100 |   expect(result.events).toContain("ack resize");
101 |   expect(result.events).toContain("ack input");
102 |   expect(result.text).toBe("A\n");
                            ^
error: expect(received).toBe(expected)

  "A
  "

- Expected  - 0
+ Received  + 0

      at <anonymous> (/Users/michaeldaley/builds/m6-c3/tui/test/phase3b/m6-correction-3.test.ts:102:23)
(fail) T10 resize is silent and subsequent input arrives [3139.04ms]

 1 pass
 5 fail
 13 expect() calls
Ran 6 tests across 1 file. [16.22s]
Sat Jan  2 09:01:52 UTC 2027
exit status 1
~~~~~~~


logs/126-K1-restore.log 889921075e2f65bd4fcdf608972b8b5903a48b7d11fc0623b839cd369899f74e

~~~~~~~
git -C tui restore --worktree -- packages/pty-host/src/terminal.ts && git -C tui status --porcelain -- packages/pty-host/src/terminal.ts && shasum -a 256 tui/packages/pty-host/src/terminal.ts && git -C tui show HEAD:packages/pty-host/src/terminal.ts | shasum -a 256 && git -C tui diff --quiet -- packages/pty-host/src/terminal.ts
 4:01  5 users, load averages: 1.11 1.72 1.75
Sat Jan  2 09:01:52 UTC 2027
0d8d5146c3e1ad4be30b4744554d5b0e1c9e44c30b3933c0fb6e0e7e8aa9bc40  tui/packages/pty-host/src/terminal.ts
0d8d5146c3e1ad4be30b4744554d5b0e1c9e44c30b3933c0fb6e0e7e8aa9bc40  -
Sat Jan  2 09:01:52 UTC 2027
exit status 0
~~~~~~~

#### K1 attempt 2

Kept the original terminal and let exit settle the break promise after 25 ms to reach T1 without changing a test. T1 saw terminal descriptors, T2 saw refusal and T3 lost the full line.

logs/128-K1b-diff.log 042c72d49976c8e865422c2dd5ad9ecbe4239f3d86756f5bfba4e125a3cf018b

~~~~~~~
diff --git a/packages/pty-host/src/terminal.ts b/packages/pty-host/src/terminal.ts
index 25c0a77..e6c7fe0 100644
--- a/packages/pty-host/src/terminal.ts
+++ b/packages/pty-host/src/terminal.ts
@@ -1,5 +1,26 @@
-// The frame protocol retains the terminal names for a child on three pipes.
-// Only legacy terminal lifecycle errors represent normal Linux PTY closure.
+// packages/pty-host/src/terminal.ts
+// Minimal Bun.Terminal wrapper: one PTY, one governed child. No workspace
+// imports — private infrastructure, closed operation set only.
+
+/**
+ * `Bun.Terminal`'s `exit` callback reports PTY lifecycle status, not the
+ * subprocess exit code: `exitCode === 0` is a clean EOF, `exitCode === 1` is
+ * a PTY read error. A read error is not a successful closure and must not
+ * be treated as one.
+ *
+ * Authoritative contract (bun-types 1.3.14, bun.d.ts:7789): "Callback invoked
+ * when the PTY stream closes (EOF or read error). Note: exitCode is a PTY
+ * lifecycle status (0=clean EOF, 1=error), NOT the subprocess exit code. Use
+ * Subprocess.exited or onExit callback for actual process exit information."
+ *
+ * Corroborating spike evidence (test/phase3a/spike/bun-terminal-spike.ts,
+ * descriptor-hygiene criterion): the same child (`/bin/cat`, which exits 0)
+ * reports `code:0` (EOF) on macOS and `code:1` (EIO on the slave read) on
+ * Linux — the reported value tracks the PTY's read representation, not the
+ * child's exit code. The child's authoritative exit code is read from
+ * `Bun.Subprocess.exitCode`/`signalCode` after reaping, never from this
+ * callback.
+ */
 export class PtyReadError extends Error {
   constructor(exitCode: number, signal: string | null) {
     super(`PTY lifecycle reported a read error (exitCode=${exitCode}, signal=${signal ?? "null"})`);
@@ -8,75 +29,59 @@ export class PtyReadError extends Error {
 }

 export interface GovernedSession {
-  readonly terminal: {
-    write(bytes: Uint8Array): void;
-    resize(cols: number, rows: number): void;
-    close(): void;
-  };
+  readonly terminal: Bun.Terminal;
   readonly child: Bun.Subprocess;
   // A `detached: true` spawn makes the child the leader of its own new
   // process group, so its pgid equals its pid at spawn time.
   readonly pgid: number;
-  // Independent of child reaping. Both streams must reach EOF for success.
+  /**
+   * Settles once `Bun.Terminal`'s own `exit` lifecycle callback fires — PTY
+   * EOF/read closure, which is distinct from `Bun.Subprocess.exited` (child
+   * process reaping) and, empirically, fires strictly after every `data`
+   * callback the PTY will ever deliver. This is the only reliable "no
+   * further output callback can occur" signal; a fixed quiet interval since
+   * the last callback is not — it can only prove nothing has arrived *yet*,
+   * never that nothing more will.
+   *
+   * Resolves only on a clean EOF (`exitCode === 0`); rejects with
+   * `PtyReadError` on a PTY read error (`exitCode === 1`) — a non-clean
+   * lifecycle result is not a successful closure.
+   */
   readonly ptyClosed: Promise<void>;
 }

-const EXIT_AFTER_EOF_MS = 1000;
-
 export function spawnGoverned(
   path: string,
   argv: readonly string[],
   env: Readonly<Record<string, string>>,
   onOutput: (bytes: Uint8Array) => void,
 ): GovernedSession {
+  let resolvePtyClosed: () => void = () => {};
+  let rejectPtyClosed: (err: Error) => void = () => {};
+  const ptyClosed = new Promise<void>((resolve, reject) => {
+    resolvePtyClosed = resolve;
+    rejectPtyClosed = reject;
+  });
+
+  const terminal = new Bun.Terminal({
+    cols: 80,
+    rows: 24,
+    name: "xterm-256color",
+    data: (_terminal, chunk) => onOutput(chunk),
+    exit: (_terminal, exitCode, signal) => {
+      if (exitCode === 0) {
+        resolvePtyClosed();
+      } else {
+        rejectPtyClosed(new PtyReadError(exitCode, signal));
+      }
+    },
+  });
+  terminal.localFlags &= ~8; // ECHO on macOS and Linux.
   const child = Bun.spawn([path, ...argv], {
-    stdin: "pipe", stdout: "pipe", stderr: "pipe",
+    terminal,
     detached: true,
     env: { ...env },
   });
-  const stdout = child.stdout.getReader();
-  const stderr = child.stderr.getReader();
-  let closed = false;
-  async function forward(reader: typeof stdout): Promise<void> {
-    for (;;) {
-      const { done, value } = await reader.read();
-      if (done || closed) return;
-      onOutput(value);
-    }
-  }
-  // EOF can precede reaping. Give the exit observer a bounded opportunity
-  // to join, then let the host check liveness. Cancellation skips the wait.
-  const ptyClosed = Promise.all([forward(stdout), forward(stderr)]).then(async () => {
-    if (closed) return;
-    let timer: ReturnType<typeof setTimeout> | undefined;
-    try {
-      await Promise.race([
-        child.exited,
-        new Promise<void>(resolve => { timer = setTimeout(resolve, EXIT_AFTER_EOF_MS); }),
-      ]);
-    } finally { clearTimeout(timer); }
-  });
-
-  // FileSink can throw before returning or reject later with bytes pending.
-  // A later failure cannot retract an ack. Refuse all subsequent input.
-  let failed = false;
-  function observe(result: number | Promise<number> | void): void {
-    if (result instanceof Promise) void result.catch(() => { failed = true; });
-  }
-  const terminal = {
-    write(bytes: Uint8Array) {
-      if (closed || failed) throw new Error("child input closed");
-      observe(child.stdin.write(bytes));
-      observe(child.stdin.flush());
-    },
-    resize() { /* A pipe has no window. */ },
-    close() {
-      if (closed) return;
-      closed = true;
-      void stdout.cancel().catch(() => {});
-      void stderr.cancel().catch(() => {});
-      try { observe(child.stdin.end()); } catch { failed = true; }
-    },
-  };
+  void child.exited.then(() => setTimeout(resolvePtyClosed, 25));
   return { terminal, child, pgid: child.pid, ptyClosed };
 }
Sat Jan  2 09:02:23 UTC 2027
exit status 0
~~~~~~~


logs/131-K1b-streams.log 625994dddbdfaa597f41134b5893ef4e080b8be58a043be7621268984da54153

~~~~~~~
bun test v1.4.2 (744846f84)

packages/pty-host/test/child-streams.test.ts:
26 |     let text = "";
27 |     const s = spawnGoverned(spec.path, spec.argv, spec.env, bytes => { text += Buffer.from(bytes).toString(); });
28 |     try {
29 |       expect(await s.child.exited).toBe(0);
30 |       await s.ptyClosed.catch(() => {});
31 |       expect(JSON.parse(text)).toEqual([false, false, false]);
                                    ^
error: expect(received).toEqual(expected)

  [
-   false,
-   false,
-   false,
+   true,
+   true,
+   true,
  ]

- Expected  - 3
+ Received  + 3

      at <anonymous> (/Users/michaeldaley/builds/m6-c3/tui/packages/pty-host/test/child-streams.test.ts:31:32)
(fail) T1 child leads its group without a terminal on any descriptor [187.27ms]
(pass) T5 signalled close waits for settlement [182.11ms]
114 |       try {
115 |         await untilFile(join(f.work, "holding"));
116 |         if (!signal) await s.child.exited;
117 |         const close = makeSessionCloser(s, frames, () => {}, 40);
118 |         const result = await capture(() => close({ announce: false, signal }));
119 |         expect(result.errors).toContain("PTY did not close within 40ms");
                                    ^
error: expect(received).toContain(expected)

Expected to contain: "PTY did not close within 40ms"
Received: ""

      at <anonymous> (/Users/michaeldaley/builds/m6-c3/tui/packages/pty-host/test/child-streams.test.ts:119:31)
(fail) T6 held streams fail closed and release after host termination [155.64ms]
114 |       try {
115 |         await untilFile(join(f.work, "holding"));
116 |         if (!signal) await s.child.exited;
117 |         const close = makeSessionCloser(s, frames, () => {}, 40);
118 |         const result = await capture(() => close({ announce: false, signal }));
119 |         expect(result.errors).toContain("PTY did not close within 40ms");
                                    ^
error: expect(received).toContain(expected)

Expected to contain: "PTY did not close within 40ms"
Received: ""

      at <anonymous> (/Users/michaeldaley/builds/m6-c3/tui/packages/pty-host/test/child-streams.test.ts:119:31)
(fail) T6 held streams fail closed and release after voluntary exit [136.69ms]
(pass) T7 unread input leaves the host clean [211.28ms]
(pass) T13 streams close before a voluntary exit and the host joins [353.66ms]
229 |   expect(result.errors).toBe("");
230 | });
231 |
232 | test("T14 a live child with both streams closed is contained", async () => {
233 |   const result = await earlyEof(true);
234 |   expect(result.kinds).not.toContain("drained");
                                 ^
error: expect(received).not.toContain(expected)

Expected to not contain: "drained"
Received: [ "launched", "ready", "drained", "exited" ]

      at <anonymous> (/Users/michaeldaley/builds/m6-c3/tui/packages/pty-host/test/child-streams.test.ts:234:28)
(fail) T14 a live child with both streams closed is contained [4110.24ms]

 3 pass
 4 fail
 14 expect() calls
Ran 7 tests across 1 file. [5.35s]
Sat Jan  2 09:03:51 UTC 2027
exit status 1
~~~~~~~


logs/133-K1b-offline.log 48e2b2b76e2fc932a407386e9e8bd04b8b2b2e697cb5512da92ca548287c4fc4

~~~~~~~
bun test v1.4.2 (744846f84)

test/phase3b/m6-correction-3.test.ts:
32 |   } finally { f.dispose(); }
33 | }
34 |
35 | test("T2 both surfaces attest and reach presentation", async () => {
36 |   const result = await runOfflineScenario("healthy");
37 |   expect(result.code).toBe(0);
                           ^
error: expect(received).toBe(expected)

Expected: 0
Received: 1

      at <anonymous> (/Users/michaeldaley/builds/m6-c3/tui/test/phase3b/m6-correction-3.test.ts:37:23)
(fail) T2 both surfaces attest and reach presentation [433.44ms]
52 |     });
53 |     setTimeout(() => process.exit(2), 1500);
54 |   `, (host, event) => {
55 |     if (event === "ready") host.send({ kind: "input", bytes: new TextEncoder().encode("a".repeat(99999) + "\n") });
56 |   });
57 |   expect(result.text).toBe("100000");
                           ^
error: expect(received).toBe(expected)

Expected: "100000"
(lines omitted)

      at <anonymous> (/Users/michaeldaley/builds/m6-c3/tui/test/phase3b/m6-correction-3.test.ts:57:23)
(fail) T3 a 100000 byte line arrives whole [1689.23ms]
(pass) T4 both streams precede drained and exited [312.96ms]
75 |     await Bun.sleep(1500);
76 |   `, (host, event, text) => {
77 |     if (event === "output" && text === "closed") host.send({ kind: "input", bytes: Uint8Array.of(65) });
78 |   });
79 |   expect(result.text).toBe("closed");
80 |   expect(result.events).not.toContain("ack input");
                                 ^
error: expect(received).not.toContain(expected)

Expected to not contain: "ack input"
Received: [ "launched", "ready", "output", "ack input", "drained", "exited" ]

      at <anonymous> (/Users/michaeldaley/builds/m6-c3/tui/test/phase3b/m6-correction-3.test.ts:80:29)
(fail) T8 closed input contains the child without acknowledgement [1688.96ms]
(pass) T9 Claude stderr fails reattestation [355.65ms]
 97 |     if (event === "ready") host.send({ kind: "resize", cols: 91, rows: 21 });
 98 |     if (event === "ack resize") host.send({ kind: "input", bytes: Uint8Array.of(65, 10) });
 99 |   });
100 |   expect(result.events).toContain("ack resize");
101 |   expect(result.events).toContain("ack input");
102 |   expect(result.text).toBe("A\n");
                            ^
error: expect(received).toBe(expected)

  "A
  "

- Expected  - 0
+ Received  + 0

      at <anonymous> (/Users/michaeldaley/builds/m6-c3/tui/test/phase3b/m6-correction-3.test.ts:102:23)
(fail) T10 resize is silent and subsequent input arrives [168.41ms]

 2 pass
 4 fail
 13 expect() calls
Ran 6 tests across 1 file. [4.66s]
Sat Jan  2 09:11:42 UTC 2027
exit status 1
~~~~~~~


logs/134-K1b-restore.log 8d5f0fb8585858aca6e6511e7e97ac2d613afaaed0203eb14e872be2e07e3a4d

~~~~~~~
git -C tui restore --worktree -- packages/pty-host/src/terminal.ts && git -C tui status --porcelain -- packages/pty-host/src/terminal.ts && shasum -a 256 tui/packages/pty-host/src/terminal.ts && git -C tui show HEAD:packages/pty-host/src/terminal.ts | shasum -a 256 && git -C tui diff --quiet -- packages/pty-host/src/terminal.ts
 4:11  5 users, load averages: 1.19 1.68 1.75
Sat Jan  2 09:11:42 UTC 2027
0d8d5146c3e1ad4be30b4744554d5b0e1c9e44c30b3933c0fb6e0e7e8aa9bc40  tui/packages/pty-host/src/terminal.ts
0d8d5146c3e1ad4be30b4744554d5b0e1c9e44c30b3933c0fb6e0e7e8aa9bc40  -
Sat Jan  2 09:11:42 UTC 2027
exit status 0
~~~~~~~

#### K2

Ending on stdout alone cancels stderr before its delayed bytes. T4 lost err.

logs/135-K2-diff.log d47c6c06157bfd5dfa559fd27253fa65b5b38ba70732c8afece7368c6a962019

~~~~~~~
diff --git a/packages/pty-host/src/terminal.ts b/packages/pty-host/src/terminal.ts
index 25c0a77..f829a49 100644
--- a/packages/pty-host/src/terminal.ts
+++ b/packages/pty-host/src/terminal.ts
@@ -46,7 +46,7 @@ export function spawnGoverned(
   }
   // EOF can precede reaping. Give the exit observer a bounded opportunity
   // to join, then let the host check liveness. Cancellation skips the wait.
-  const ptyClosed = Promise.all([forward(stdout), forward(stderr)]).then(async () => {
+  const ptyClosed = Promise.all([forward(stdout).then(() => stderr.cancel()), forward(stderr)]).then(async () => {
     if (closed) return;
     let timer: ReturnType<typeof setTimeout> | undefined;
     try {
Sat Jan  2 09:12:17 UTC 2027
exit status 0
~~~~~~~


logs/138-K2-test.log 84bcf8b9dd539f0fed8267f307ca4c74dc606141df51b619beb780882d29b57f

~~~~~~~
bun test v1.4.2 (744846f84)

test/phase3b/m6-correction-3.test.ts:
(pass) T2 both surfaces attest and reach presentation [355.03ms]
(pass) T3 a 100000 byte line arrives whole [111.90ms]
62 |     writeSync(1, "out");
63 |     closeSync(1);
64 |     await Bun.sleep(100);
65 |     writeSync(2, "err");
66 |   `, () => {});
67 |   expect(result.text).toBe("outerr");
                           ^
error: expect(received).toBe(expected)

Expected: "outerr"
Received: "out"

      at <anonymous> (/Users/michaeldaley/builds/m6-c3/tui/test/phase3b/m6-correction-3.test.ts:67:23)
(fail) T4 both streams precede drained and exited [204.17ms]
(pass) T8 closed input contains the child without acknowledgement [129.72ms]
(pass) T9 Claude stderr fails reattestation [273.48ms]
(pass) T10 resize is silent and subsequent input arrives [112.39ms]

 5 pass
 1 fail
 18 expect() calls
Ran 6 tests across 1 file. [1200.00ms]
Sat Jan  2 09:12:25 UTC 2027
exit status 1
~~~~~~~


logs/139-K2-restore.log e1c4cd1956c12316da4ab99dd9f721a1d702e8844b13cbd8232af4a4c0b9f251

~~~~~~~
set -e
git -C tui restore --worktree -- packages/pty-host/src/terminal.ts
git -C tui status --porcelain -- packages/pty-host/src/terminal.ts
shasum -a 256 tui/packages/pty-host/src/terminal.ts
git -C tui show HEAD:packages/pty-host/src/terminal.ts | shasum -a 256
git -C tui diff --quiet -- packages/pty-host/src/terminal.ts
 4:12  5 users, load averages: 1.28 1.64 1.73
Sat Jan  2 09:12:25 UTC 2027
0d8d5146c3e1ad4be30b4744554d5b0e1c9e44c30b3933c0fb6e0e7e8aa9bc40  tui/packages/pty-host/src/terminal.ts
0d8d5146c3e1ad4be30b4744554d5b0e1c9e44c30b3933c0fb6e0e7e8aa9bc40  -
Sat Jan  2 09:12:25 UTC 2027
exit status 0
~~~~~~~

#### K3

T5 saw close before settlement. The signalled T6 case also lost its timeout.

logs/140-K3-diff.log 264b0f3c13876532a396437f42fa89e143979792e88f68ac30356c3be608da09

~~~~~~~
diff --git a/packages/pty-host/src/main.ts b/packages/pty-host/src/main.ts
index 877df9f..a232049 100644
--- a/packages/pty-host/src/main.ts
+++ b/packages/pty-host/src/main.ts
@@ -438,6 +438,7 @@ export function makeSessionCloser(
     // Reaping can precede the final bytes on either pipe, including after
     // SIGTERM. Wait for both before releasing readers on either exit path.
     try {
+      if (opts.signal) session.terminal.close();
       await awaitPtyClosure(session.ptyClosed, ptyCloseWaitMs);
     } catch (err) {
       // Child is already reaped here. A PTY read-error/EIO is the Linux
Sat Jan  2 09:12:25 UTC 2027
exit status 0
~~~~~~~


logs/143-K3-test.log 9d179af483823c189b0ed0c0a6f93cfb6af0e9bc3a75ef8fd13e2af617c06fca

~~~~~~~
bun test v1.4.2 (744846f84)

packages/pty-host/test/child-streams.test.ts:
(pass) T1 child leads its group without a terminal on any descriptor [148.60ms]
73 |       await Bun.sleep(15);
74 |       events.push("settle");
75 |       settle();
76 |       await pending;
77 |     });
78 |     expect(events).toEqual(["signal " + s.pgid, "settle", "close"]);
                        ^
error: expect(received).toEqual(expected)

  [
    "signal 43521",
+   "close",
    "settle",
    "close",
  ]

- Expected  - 0
+ Received  + 1

      at <anonymous> (/Users/michaeldaley/builds/m6-c3/tui/packages/pty-host/test/child-streams.test.ts:78:20)
(fail) T5 signalled close waits for settlement [141.28ms]
114 |       try {
115 |         await untilFile(join(f.work, "holding"));
116 |         if (!signal) await s.child.exited;
117 |         const close = makeSessionCloser(s, frames, () => {}, 40);
118 |         const result = await capture(() => close({ announce: false, signal }));
119 |         expect(result.errors).toContain("PTY did not close within 40ms");
                                    ^
error: expect(received).toContain(expected)

Expected to contain: "PTY did not close within 40ms"
Received: ""

      at <anonymous> (/Users/michaeldaley/builds/m6-c3/tui/packages/pty-host/test/child-streams.test.ts:119:31)
(fail) T6 held streams fail closed and release after host termination [142.93ms]
(pass) T6 held streams fail closed and release after voluntary exit [269.48ms]
(pass) T7 unread input leaves the host clean [163.65ms]
(pass) T13 streams close before a voluntary exit and the host joins [340.94ms]
(pass) T14 a live child with both streams closed is contained [1181.03ms]

 5 pass
 2 fail
 21 expect() calls
Ran 7 tests across 1 file. [2.40s]
Sat Jan  2 09:12:33 UTC 2027
exit status 1
~~~~~~~


logs/144-K3-restore.log a1a6e6b0ee35ae39424e08826bd9e857173bb6ae227bf48633c4411c2517662a

~~~~~~~
set -e
git -C tui restore --worktree -- packages/pty-host/src/main.ts
git -C tui status --porcelain -- packages/pty-host/src/main.ts
shasum -a 256 tui/packages/pty-host/src/main.ts
git -C tui show HEAD:packages/pty-host/src/main.ts | shasum -a 256
git -C tui diff --quiet -- packages/pty-host/src/main.ts
 4:12  5 users, load averages: 1.32 1.63 1.73
Sat Jan  2 09:12:33 UTC 2027
034ccb4a0a3c18ffa219aa01d29bd1ee2326c396d2768d8d793d023568d38365  tui/packages/pty-host/src/main.ts
034ccb4a0a3c18ffa219aa01d29bd1ee2326c396d2768d8d793d023568d38365  -
Sat Jan  2 09:12:33 UTC 2027
exit status 0
~~~~~~~

#### K4

Both T6 cases still had an unsettled promise with the holder alive.

logs/145-K4-diff.log 60b9e58dd071169f34816b970a3e3626514f903e014f9d12acc7fa54b144246d

~~~~~~~
diff --git a/packages/pty-host/src/terminal.ts b/packages/pty-host/src/terminal.ts
index 25c0a77..817851d 100644
--- a/packages/pty-host/src/terminal.ts
+++ b/packages/pty-host/src/terminal.ts
@@ -73,8 +73,6 @@ export function spawnGoverned(
     close() {
       if (closed) return;
       closed = true;
-      void stdout.cancel().catch(() => {});
-      void stderr.cancel().catch(() => {});
       try { observe(child.stdin.end()); } catch { failed = true; }
     },
   };
Sat Jan  2 09:12:33 UTC 2027
exit status 0
~~~~~~~


logs/148-K4-test.log dfe4c35d13b76e25d425e30f3667e7ee22553a873079cd59d67c3abc19bc92b0

~~~~~~~
bun test v1.4.2 (744846f84)

packages/pty-host/test/child-streams.test.ts:
(pass) T1 child leads its group without a terminal on any descriptor [253.43ms]
(pass) T5 signalled close waits for settlement [130.77ms]
117 |         const close = makeSessionCloser(s, frames, () => {}, 40);
118 |         const result = await capture(() => close({ announce: false, signal }));
119 |         expect(result.errors).toContain("PTY did not close within 40ms");
120 |         expect(result.facts).toEqual([]);
121 |         expect(result.status).toBe(1);
122 |         expect(await Promise.race([s.ptyClosed.then(() => true), Bun.sleep(150).then(() => false)])).toBe(true);
                                                                                                           ^
error: expect(received).toBe(expected)

Expected: true
Received: false

      at <anonymous> (/Users/michaeldaley/builds/m6-c3/tui/packages/pty-host/test/child-streams.test.ts:122:102)
(fail) T6 held streams fail closed and release after host termination [324.72ms]
117 |         const close = makeSessionCloser(s, frames, () => {}, 40);
118 |         const result = await capture(() => close({ announce: false, signal }));
119 |         expect(result.errors).toContain("PTY did not close within 40ms");
120 |         expect(result.facts).toEqual([]);
121 |         expect(result.status).toBe(1);
122 |         expect(await Promise.race([s.ptyClosed.then(() => true), Bun.sleep(150).then(() => false)])).toBe(true);
                                                                                                           ^
error: expect(received).toBe(expected)

Expected: true
Received: false

      at <anonymous> (/Users/michaeldaley/builds/m6-c3/tui/packages/pty-host/test/child-streams.test.ts:122:102)
(fail) T6 held streams fail closed and release after voluntary exit [321.69ms]
(pass) T7 unread input leaves the host clean [212.35ms]
(pass) T13 streams close before a voluntary exit and the host joins [366.03ms]
(pass) T14 a live child with both streams closed is contained [1180.64ms]

 5 pass
 2 fail
 24 expect() calls
Ran 7 tests across 1 file. [2.80s]
Sat Jan  2 09:17:33 UTC 2027
exit status 1
~~~~~~~


logs/149-K4-restore.log 7eaaebb117c6af95845fff238648e7f9cde75654929184d9d48152fb4a9a5663

~~~~~~~
set -e
git -C tui restore --worktree -- packages/pty-host/src/terminal.ts
git -C tui status --porcelain -- packages/pty-host/src/terminal.ts
shasum -a 256 tui/packages/pty-host/src/terminal.ts
git -C tui show HEAD:packages/pty-host/src/terminal.ts | shasum -a 256
git -C tui diff --quiet -- packages/pty-host/src/terminal.ts
 4:17  5 users, load averages: 0.86 1.25 1.52
Sat Jan  2 09:17:33 UTC 2027
0d8d5146c3e1ad4be30b4744554d5b0e1c9e44c30b3933c0fb6e0e7e8aa9bc40  tui/packages/pty-host/src/terminal.ts
0d8d5146c3e1ad4be30b4744554d5b0e1c9e44c30b3933c0fb6e0e7e8aa9bc40  -
Sat Jan  2 09:17:33 UTC 2027
exit status 0
~~~~~~~

#### K5

T7 received the facts but the host exited nonzero on the unhandled late failure.

logs/150-K5-diff.log 22398d614335e1dce65ee06da8ec130342a650ab290cbba6492ccb8a33921359

~~~~~~~
diff --git a/packages/pty-host/src/terminal.ts b/packages/pty-host/src/terminal.ts
index 25c0a77..106bf36 100644
--- a/packages/pty-host/src/terminal.ts
+++ b/packages/pty-host/src/terminal.ts
@@ -61,7 +61,7 @@ export function spawnGoverned(
   // A later failure cannot retract an ack. Refuse all subsequent input.
   let failed = false;
   function observe(result: number | Promise<number> | void): void {
-    if (result instanceof Promise) void result.catch(() => { failed = true; });
+    void result;
   }
   const terminal = {
     write(bytes: Uint8Array) {
Sat Jan  2 09:17:33 UTC 2027
exit status 0
~~~~~~~


logs/153-K5-test.log 26d7797e781f15666184e65398fb92a968ea877f521f2ef08b118f21c05d6fcc

~~~~~~~
bun test v1.4.2 (744846f84)

packages/pty-host/test/child-streams.test.ts:
(pass) T1 child leads its group without a terminal on any descriptor [124.60ms]
(pass) T5 signalled close waits for settlement [141.97ms]
(pass) T6 held streams fail closed and release after host termination [248.59ms]
(pass) T6 held streams fail closed and release after voluntary exit [184.67ms]
163 |         }
164 |       }
165 |       const status = await host.exited;
166 |       expect(kinds).toContain("ack");
167 |       expect(kinds.slice(-2)).toEqual(["drained", "exited"]);
168 |       expect(status).toBe(0);
                           ^
error: expect(received).toBe(expected)

Expected: 0
Received: 1

      at <anonymous> (/Users/michaeldaley/builds/m6-c3/tui/packages/pty-host/test/child-streams.test.ts:168:22)
(fail) T7 unread input leaves the host clean [112.02ms]
(pass) T13 streams close before a voluntary exit and the host joins [383.43ms]
(pass) T14 a live child with both streams closed is contained [1139.85ms]

 6 pass
 1 fail
 25 expect() calls
Ran 7 tests across 1 file. [2.35s]
Sat Jan  2 09:17:39 UTC 2027
exit status 1
~~~~~~~


logs/154-K5-restore.log 3f04c68d06ccc0a378c028d57e89a0184449102d676d4de9ef4d45a308a7d36e

~~~~~~~
set -e
git -C tui restore --worktree -- packages/pty-host/src/terminal.ts
git -C tui status --porcelain -- packages/pty-host/src/terminal.ts
shasum -a 256 tui/packages/pty-host/src/terminal.ts
git -C tui show HEAD:packages/pty-host/src/terminal.ts | shasum -a 256
git -C tui diff --quiet -- packages/pty-host/src/terminal.ts
 4:17  5 users, load averages: 0.87 1.24 1.52
Sat Jan  2 09:17:39 UTC 2027
0d8d5146c3e1ad4be30b4744554d5b0e1c9e44c30b3933c0fb6e0e7e8aa9bc40  tui/packages/pty-host/src/terminal.ts
0d8d5146c3e1ad4be30b4744554d5b0e1c9e44c30b3933c0fb6e0e7e8aa9bc40  -
Sat Jan  2 09:17:39 UTC 2027
exit status 0
~~~~~~~

#### K6

T8 received an input acknowledgement after the immediate error was swallowed.

logs/155-K6-diff.log f6f1da115f98b35de6ffca69dcded40ee4e0b7b0d5ac7056efb740963b9a1dd0

~~~~~~~
diff --git a/packages/pty-host/src/terminal.ts b/packages/pty-host/src/terminal.ts
index 25c0a77..583a721 100644
--- a/packages/pty-host/src/terminal.ts
+++ b/packages/pty-host/src/terminal.ts
@@ -66,8 +66,8 @@ export function spawnGoverned(
   const terminal = {
     write(bytes: Uint8Array) {
       if (closed || failed) throw new Error("child input closed");
-      observe(child.stdin.write(bytes));
-      observe(child.stdin.flush());
+      try { observe(child.stdin.write(bytes));
+      observe(child.stdin.flush()); } catch { return; }
     },
     resize() { /* A pipe has no window. */ },
     close() {
Sat Jan  2 09:17:39 UTC 2027
exit status 0
~~~~~~~


logs/158-K6-test.log 203180b90e510c58f0f20b7ea1c3d76aa74a0274c80eade6870b4f5d6b85f31d

~~~~~~~
bun test v1.4.2 (744846f84)

test/phase3b/m6-correction-3.test.ts:
(pass) T2 both surfaces attest and reach presentation [460.30ms]
(pass) T3 a 100000 byte line arrives whole [144.27ms]
(pass) T4 both streams precede drained and exited [314.64ms]
75 |     await Bun.sleep(1500);
76 |   `, (host, event, text) => {
77 |     if (event === "output" && text === "closed") host.send({ kind: "input", bytes: Uint8Array.of(65) });
78 |   });
79 |   expect(result.text).toBe("closed");
80 |   expect(result.events).not.toContain("ack input");
                                 ^
error: expect(received).not.toContain(expected)

Expected to not contain: "ack input"
Received: [ "launched", "ready", "output", "ack input", "drained", "exited" ]

      at <anonymous> (/Users/michaeldaley/builds/m6-c3/tui/test/phase3b/m6-correction-3.test.ts:80:29)
(fail) T8 closed input contains the child without acknowledgement [1649.05ms]
(pass) T9 Claude stderr fails reattestation [287.72ms]
(pass) T10 resize is silent and subsequent input arrives [139.88ms]

 5 pass
 1 fail
 17 expect() calls
Ran 6 tests across 1 file. [3.02s]
Sat Jan  2 10:15:00 UTC 2027
exit status 1
~~~~~~~


logs/159-K6-restore.log cae592d77a75e07e2471477e53bb2122588ec3cbf34e21c11bcbefbbea36b8dd

~~~~~~~
set -e
git -C tui restore --worktree -- packages/pty-host/src/terminal.ts
git -C tui status --porcelain -- packages/pty-host/src/terminal.ts
shasum -a 256 tui/packages/pty-host/src/terminal.ts
git -C tui show HEAD:packages/pty-host/src/terminal.ts | shasum -a 256
git -C tui diff --quiet -- packages/pty-host/src/terminal.ts
 5:15  5 users, load averages: 1.60 1.31 1.26
Sat Jan  2 10:15:00 UTC 2027
0d8d5146c3e1ad4be30b4744554d5b0e1c9e44c30b3933c0fb6e0e7e8aa9bc40  tui/packages/pty-host/src/terminal.ts
0d8d5146c3e1ad4be30b4744554d5b0e1c9e44c30b3933c0fb6e0e7e8aa9bc40  -
Sat Jan  2 10:15:00 UTC 2027
exit status 0
~~~~~~~

#### K7

T9 lost the malformed attestation cause and T4 lost stderr.

logs/160-K7-diff.log f39b42bba36c16e01762b0eff459f9c2a595eba429793f3aa6dbd90830841afe

~~~~~~~
diff --git a/packages/pty-host/src/terminal.ts b/packages/pty-host/src/terminal.ts
index 25c0a77..bb9474e 100644
--- a/packages/pty-host/src/terminal.ts
+++ b/packages/pty-host/src/terminal.ts
@@ -41,7 +41,7 @@ export function spawnGoverned(
     for (;;) {
       const { done, value } = await reader.read();
       if (done || closed) return;
-      onOutput(value);
+      if (reader === stdout) onOutput(value);
     }
   }
   // EOF can precede reaping. Give the exit observer a bounded opportunity
Sat Jan  2 10:15:00 UTC 2027
exit status 0
~~~~~~~


logs/163-K7-test.log 437f190ac664971de8948be72c5d2bd3b6658a2c611a68a5518f9f797d912fae

~~~~~~~
bun test v1.4.2 (744846f84)

test/phase3b/m6-correction-3.test.ts:
(pass) T2 both surfaces attest and reach presentation [347.29ms]
(pass) T3 a 100000 byte line arrives whole [109.89ms]
62 |     writeSync(1, "out");
63 |     closeSync(1);
64 |     await Bun.sleep(100);
65 |     writeSync(2, "err");
66 |   `, () => {});
67 |   expect(result.text).toBe("outerr");
                           ^
error: expect(received).toBe(expected)

Expected: "outerr"
Received: "out"

      at <anonymous> (/Users/michaeldaley/builds/m6-c3/tui/test/phase3b/m6-correction-3.test.ts:67:23)
(fail) T4 both streams precede drained and exited [210.16ms]
(pass) T8 closed input contains the child without acknowledgement [125.96ms]
84 |
85 | test("T9 Claude stderr fails reattestation", async () => {
86 |   const result = await runOfflineScenario("stderr");
87 |   expect(result.code).toBe(1);
88 |   expect(result.component).toBe("reattest");
89 |   expect(result.detail).toEndWith(" surface=claude-code cause=attestation_malformed");
                             ^
error: expect(received).toEndWith(expected)

Expected to end with: " surface=claude-code cause=attestation_malformed"
Received: "step=reattest execution=builder failure=reattestation_failed surface=claude-code cause=attestation_missing"

      at <anonymous> (/Users/michaeldaley/builds/m6-c3/tui/test/phase3b/m6-correction-3.test.ts:89:25)
(fail) T9 Claude stderr fails reattestation [468.13ms]
(pass) T10 resize is silent and subsequent input arrives [131.93ms]

 4 pass
 2 fail
 17 expect() calls
Ran 6 tests across 1 file. [1408.00ms]
Sat Jan  2 10:15:06 UTC 2027
exit status 1
~~~~~~~


logs/164-K7-restore.log 79887269fe78f151a0a6eaa94e208b58223fc615795d9416ef2f543e84353680

~~~~~~~
set -e
git -C tui restore --worktree -- packages/pty-host/src/terminal.ts
git -C tui status --porcelain -- packages/pty-host/src/terminal.ts
shasum -a 256 tui/packages/pty-host/src/terminal.ts
git -C tui show HEAD:packages/pty-host/src/terminal.ts | shasum -a 256
git -C tui diff --quiet -- packages/pty-host/src/terminal.ts
 5:15  5 users, load averages: 1.63 1.33 1.27
Sat Jan  2 10:15:06 UTC 2027
0d8d5146c3e1ad4be30b4744554d5b0e1c9e44c30b3933c0fb6e0e7e8aa9bc40  tui/packages/pty-host/src/terminal.ts
0d8d5146c3e1ad4be30b4744554d5b0e1c9e44c30b3933c0fb6e0e7e8aa9bc40  -
Sat Jan  2 10:15:06 UTC 2027
exit status 0
~~~~~~~

#### K8

T10 lost the resize acknowledgement.

logs/165-K8-diff.log 4a0a3fac2b2b288e03ca09c979ae235a59b98a27453ca91147fc293620191ef9

~~~~~~~
diff --git a/packages/pty-host/src/terminal.ts b/packages/pty-host/src/terminal.ts
index 25c0a77..9805ff5 100644
--- a/packages/pty-host/src/terminal.ts
+++ b/packages/pty-host/src/terminal.ts
@@ -69,7 +69,7 @@ export function spawnGoverned(
       observe(child.stdin.write(bytes));
       observe(child.stdin.flush());
     },
-    resize() { /* A pipe has no window. */ },
+    resize() { throw new Error("resize"); },
     close() {
       if (closed) return;
       closed = true;
Sat Jan  2 10:15:06 UTC 2027
exit status 0
~~~~~~~


logs/168-K8-test.log b61959395f0d3095731369f3c1043aca54c20a40bab2dc4237c09ae8dbd872dc

~~~~~~~
bun test v1.4.2 (744846f84)

test/phase3b/m6-correction-3.test.ts:
(pass) T2 both surfaces attest and reach presentation [264.92ms]
(pass) T3 a 100000 byte line arrives whole [200.36ms]
(pass) T4 both streams precede drained and exited [208.32ms]
(pass) T8 closed input contains the child without acknowledgement [127.43ms]
(pass) T9 Claude stderr fails reattestation [522.86ms]
 95 |     process.stdin.once("data", bytes => { writeSync(1, bytes); process.exit(0); });
 96 |   `, (host, event) => {
 97 |     if (event === "ready") host.send({ kind: "resize", cols: 91, rows: 21 });
 98 |     if (event === "ack resize") host.send({ kind: "input", bytes: Uint8Array.of(65, 10) });
 99 |   });
100 |   expect(result.events).toContain("ack resize");
                              ^
error: expect(received).toContain(expected)

Expected to contain: "ack resize"
Received: [ "launched", "ready", "drained", "exited" ]

      at <anonymous> (/Users/michaeldaley/builds/m6-c3/tui/test/phase3b/m6-correction-3.test.ts:100:25)
(fail) T10 resize is silent and subsequent input arrives [89.42ms]

 5 pass
 1 fail
 17 expect() calls
Ran 6 tests across 1 file. [1428.00ms]
Sat Jan  2 10:15:41 UTC 2027
exit status 1
~~~~~~~


logs/169-K8-restore.log d4a8fa29ca19e44c4d4d1e9eb305c25585841cbd20ccf56cae8f1199cae6c994

~~~~~~~
set -e
git -C tui restore --worktree -- packages/pty-host/src/terminal.ts
git -C tui status --porcelain -- packages/pty-host/src/terminal.ts
shasum -a 256 tui/packages/pty-host/src/terminal.ts
git -C tui show HEAD:packages/pty-host/src/terminal.ts | shasum -a 256
git -C tui diff --quiet -- packages/pty-host/src/terminal.ts
 5:15  5 users, load averages: 1.96 1.47 1.32
Sat Jan  2 10:15:41 UTC 2027
0d8d5146c3e1ad4be30b4744554d5b0e1c9e44c30b3933c0fb6e0e7e8aa9bc40  tui/packages/pty-host/src/terminal.ts
0d8d5146c3e1ad4be30b4744554d5b0e1c9e44c30b3933c0fb6e0e7e8aa9bc40  -
Sat Jan  2 10:15:41 UTC 2027
exit status 0
~~~~~~~

#### K12

T13 lost the join when the host checked liveness before voluntary exit.

logs/170-K12-diff.log 604f0ecf649f75e998bd57116c0537bc25a4d6da1cbe42541c53302ac272a082

~~~~~~~
diff --git a/packages/pty-host/src/terminal.ts b/packages/pty-host/src/terminal.ts
index 25c0a77..7fbe8e9 100644
--- a/packages/pty-host/src/terminal.ts
+++ b/packages/pty-host/src/terminal.ts
@@ -47,7 +47,7 @@ export function spawnGoverned(
   // EOF can precede reaping. Give the exit observer a bounded opportunity
   // to join, then let the host check liveness. Cancellation skips the wait.
   const ptyClosed = Promise.all([forward(stdout), forward(stderr)]).then(async () => {
-    if (closed) return;
+    return;
     let timer: ReturnType<typeof setTimeout> | undefined;
     try {
       await Promise.race([
Sat Jan  2 10:15:41 UTC 2027
exit status 0
~~~~~~~


logs/173-K12-test.log bafbdb37a665be71e45ceb581586162a8e403563f8f2403378c2cbf27230cfde

~~~~~~~
bun test v1.4.2 (744846f84)

packages/pty-host/test/child-streams.test.ts:
(pass) T1 child leads its group without a terminal on any descriptor [220.90ms]
(pass) T5 signalled close waits for settlement [151.37ms]
(pass) T6 held streams fail closed and release after host termination [205.31ms]
(pass) T6 held streams fail closed and release after voluntary exit [187.93ms]
(pass) T7 unread input leaves the host clean [146.64ms]
222 |   } finally { f.dispose(); }
223 | }
224 |
225 | test("T13 streams close before a voluntary exit and the host joins", async () => {
226 |   const result = await earlyEof(false);
227 |   expect(result.kinds.slice(-2)).toEqual(["drained", "exited"]);
                                       ^
error: expect(received).toEqual(expected)

  [
-   "drained",
-   "exited",
+   "launched",
+   "ready",
  ]

- Expected  - 2
+ Received  + 2

      at <anonymous> (/Users/michaeldaley/builds/m6-c3/tui/packages/pty-host/test/child-streams.test.ts:227:34)
(fail) T13 streams close before a voluntary exit and the host joins [141.78ms]
(pass) T14 a live child with both streams closed is contained [154.86ms]

 6 pass
 1 fail
 24 expect() calls
Ran 7 tests across 1 file. [1223.00ms]
Sat Jan  2 10:19:26 UTC 2027
exit status 1
~~~~~~~


logs/174-K12-restore.log 026691fafc29051b20fcde429baab16d918ce38f61e96b93d48f67d81b296940

~~~~~~~
set -e
git -C tui restore --worktree -- packages/pty-host/src/terminal.ts
git -C tui status --porcelain -- packages/pty-host/src/terminal.ts
shasum -a 256 tui/packages/pty-host/src/terminal.ts
git -C tui show HEAD:packages/pty-host/src/terminal.ts | shasum -a 256
git -C tui diff --quiet -- packages/pty-host/src/terminal.ts
 5:19  5 users, load averages: 1.97 2.37 1.83
Sat Jan  2 10:19:26 UTC 2027
0d8d5146c3e1ad4be30b4744554d5b0e1c9e44c30b3933c0fb6e0e7e8aa9bc40  tui/packages/pty-host/src/terminal.ts
0d8d5146c3e1ad4be30b4744554d5b0e1c9e44c30b3933c0fb6e0e7e8aa9bc40  -
Sat Jan  2 10:19:26 UTC 2027
exit status 0
~~~~~~~

#### K13

T14 observed a live child with signal zero after the host failed on the bare lookup. Its release marker permits the child to exit.

logs/175-K13-diff.log f12b5997291664b0d13dc07bb5287f5e9ab5fa34664d33e57899f5af08624008

~~~~~~~
diff --git a/packages/pty-host/src/main.ts b/packages/pty-host/src/main.ts
index 877df9f..7a22280 100644
--- a/packages/pty-host/src/main.ts
+++ b/packages/pty-host/src/main.ts
@@ -246,18 +246,13 @@ function isZombiePid(pid: number): boolean {
     }
   }
   if (process.platform === "darwin") {
-    try {
-      const result = Bun.spawnSync(["/bin/ps", "-o", "state=", "-p", String(pid)], {
-        stdout: "pipe",
-        stderr: "ignore",
-      });
-      if (result.exitCode !== 0) return false;
-      const state = new TextDecoder().decode(result.stdout as Uint8Array).trim();
-      return isMacOsZombiePsState(state);
-    } catch {
-      // Without positive evidence of a zombie, contain the child.
-      return false;
-    }
+    const result = Bun.spawnSync(["ps", "-o", "state=", "-p", String(pid)], {
+      stdout: "pipe",
+      stderr: "ignore",
+    });
+    if (result.exitCode !== 0) return false;
+    const state = new TextDecoder().decode(result.stdout as Uint8Array).trim();
+    return isMacOsZombiePsState(state);
   }
   // Unknown platform: cannot discriminate zombies. Treat as not-zombie so
   // kill(0) success is interpreted as running (fail closed toward
Sat Jan  2 10:19:26 UTC 2027
exit status 0
~~~~~~~


logs/178-K13-test.log e27c173745f500de65834aa9227196802ccb0a7ac7eaf53bf9cc81cc2585c71c

~~~~~~~
bun test v1.4.2 (744846f84)

packages/pty-host/test/child-streams.test.ts:
(pass) T1 child leads its group without a terminal on any descriptor [2340.05ms]
(pass) T5 signalled close waits for settlement [216.49ms]
(pass) T6 held streams fail closed and release after host termination [202.39ms]
(pass) T6 held streams fail closed and release after voluntary exit [193.49ms]
(pass) T7 unread input leaves the host clean [166.48ms]
(pass) T13 streams close before a voluntary exit and the host joins [346.97ms]
232 | test("T14 a live child with both streams closed is contained", async () => {
233 |   const result = await earlyEof(true);
234 |   expect(result.kinds).not.toContain("drained");
235 |   expect(result.kinds).not.toContain("exited");
236 |   expect(result.status).not.toBe(0);
237 |   expect(result.running).toBe(false);
                               ^
error: expect(received).toBe(expected)

Expected: false
Received: true

      at <anonymous> (/Users/michaeldaley/builds/m6-c3/tui/packages/pty-host/test/child-streams.test.ts:237:26)
(fail) T14 a live child with both streams closed is contained [1178.52ms]

 6 pass
 1 fail
 25 expect() calls
Ran 7 tests across 1 file. [4.67s]
Sat Jan  2 12:33:44 UTC 2027
exit status 1
~~~~~~~


logs/179-K13-restore.log 885a2fcb785375954d7a6028d17e430fe3872ba757317adbc9c4a544ac04e3b7

~~~~~~~
set -e
git -C tui restore --worktree -- packages/pty-host/src/main.ts
git -C tui status --porcelain -- packages/pty-host/src/main.ts
shasum -a 256 tui/packages/pty-host/src/main.ts
git -C tui show HEAD:packages/pty-host/src/main.ts | shasum -a 256
git -C tui diff --quiet -- packages/pty-host/src/main.ts
 7:33  5 users, load averages: 1.06 1.06 1.22
Sat Jan  2 12:33:44 UTC 2027
034ccb4a0a3c18ffa219aa01d29bd1ee2326c396d2768d8d793d023568d38365  tui/packages/pty-host/src/main.ts
034ccb4a0a3c18ffa219aa01d29bd1ee2326c396d2768d8d793d023568d38365  -
Sat Jan  2 12:33:45 UTC 2027
exit status 0
~~~~~~~

#### K9

T11 and T12 caught the missing cause.

logs/196-K9-diff.log 7a8d96012bd7ca1dfe929b54b4b8285e05e68a11fdac2f3c26ecd7849f0be5fb

~~~~~~~
diff --git a/apps/madbridge/src/commands/start.ts b/apps/madbridge/src/commands/start.ts
index db0a407..4a71f99 100644
--- a/apps/madbridge/src/commands/start.ts
+++ b/apps/madbridge/src/commands/start.ts
@@ -146,7 +146,7 @@ export async function startCommand(flags: CommandFlags, ctx: CommandContext): Pr
     }).catch(() => undefined);
     if (composed === undefined) return fail("start_component_failed", "composition", 1);
     if (composed.exitCode !== 0) {
-      const { component, failure, surface, cause } = composed;
+      const { component, failure, surface } = composed; const cause = undefined;
       const error = "start_component_failed";
       if (failure === undefined) return fail(error, component, 1);
       if (ctx.json) {
Sat Jan  2 12:55:37 UTC 2027
exit status 0
~~~~~~~


logs/199-K9-test.log 099716dd22ba9e6b6fb51026468f735a3b3fb5fb95a2af1c8f485e912d864852

~~~~~~~
bun test v1.4.2 (744846f84)

test/phase3b/m6-correction-3.test.ts:
(pass) T2 both surfaces attest and reach presentation [386.45ms]
(pass) T3 a 100000 byte line arrives whole [149.82ms]
(pass) T4 both streams precede drained and exited [240.93ms]
(pass) T8 closed input contains the child without acknowledgement [209.01ms]
(pass) T9 Claude stderr fails reattestation [281.31ms]
(pass) T10 resize is silent and subsequent input arrives [147.17ms]
177 |   try {
178 |     const input = offlinePreflight(f);
179 |     for (const [surface, cause] of [["claude-code", "attestation_malformed"], ["madv-surface", "provider_error"],
180 |       ["madv-surface", "identity_mismatch"]] as const) {
181 |       const result = await composeFailure(f, input, "step=reattest execution=private failure=reattestation_failed surface=" + surface + " cause=" + cause);
182 |       expect(await render(f, result)).toEqual(expected("reattest", "reattestation_failed", surface, cause));
                                            ^
error: expect(received).toEqual(expected)

  {
    "human": {
      "exitCode": 1,
      "stderr":
- "Start failed (start_component_failed): reattest, reattestation_failed, claude-code, attestation_malformed.
+ "Start failed (start_component_failed): reattest, reattestation_failed, claude-code.
  "
  ,
      "stdout": "",
    },
    "json": {
      "exitCode": 1,
      "stderr": "",
-     "stdout": "{"ok":false,"error":"start_component_failed","component":"reattest","failure":"reattestation_failed","surface":"claude-code","cause":"attestation_malformed"}",
+     "stdout": "{"ok":false,"error":"start_component_failed","component":"reattest","failure":"reattestation_failed","surface":"claude-code"}",
    },
  }

- Expected  - 2
+ Received  + 2

      at <anonymous> (/Users/michaeldaley/builds/m6-c3/tui/test/phase3b/m6-correction-3.test.ts:182:39)
(fail) T11 start reports known failures in both forms [66.92ms]
193 |   try {
194 |     const input = offlinePreflight(f);
195 |     const result = await render(f, await composeFailure(f, input, offline.detail));
196 |     expect(result.human.stderr).not.toContain("builder");
197 |     expect(result.json.stdout).not.toContain("builder");
198 |     expect(result).toEqual(expected("reattest", "reattestation_failed", "claude-code", "attestation_malformed"));
                         ^
error: expect(received).toEqual(expected)

  {
    "human": {
      "exitCode": 1,
      "stderr":
- "Start failed (start_component_failed): reattest, reattestation_failed, claude-code, attestation_malformed.
+ "Start failed (start_component_failed): reattest, reattestation_failed, claude-code.
  "
  ,
      "stdout": "",
    },
    "json": {
      "exitCode": 1,
      "stderr": "",
-     "stdout": "{"ok":false,"error":"start_component_failed","component":"reattest","failure":"reattestation_failed","surface":"claude-code","cause":"attestation_malformed"}",
+     "stdout": "{"ok":false,"error":"start_component_failed","component":"reattest","failure":"reattestation_failed","surface":"claude-code"}",
    },
  }

- Expected  - 2
+ Received  + 2

      at <anonymous> (/Users/michaeldaley/builds/m6-c3/tui/test/phase3b/m6-correction-3.test.ts:198:20)
(fail) T12 start excludes execution ids and invalid pairs [318.72ms]

 6 pass
 2 fail
 30 expect() calls
Ran 8 tests across 1 file. [1.82s]
Sat Jan  2 13:12:56 UTC 2027
exit status 1
~~~~~~~


logs/200-K9-restore.log 5884109d8c49be3d67491b9d86fb41a0f6c08145acac6166838bbe7c978455f2

~~~~~~~
set -e
git -C tui restore --worktree -- apps/madbridge/src/commands/start.ts
git -C tui status --porcelain -- apps/madbridge/src/commands/start.ts
shasum -a 256 tui/apps/madbridge/src/commands/start.ts
git -C tui show HEAD:apps/madbridge/src/commands/start.ts | shasum -a 256
git -C tui diff --quiet -- apps/madbridge/src/commands/start.ts
 8:12  5 users, load averages: 1.85 1.86 1.68
Sat Jan  2 13:12:56 UTC 2027
fc7823abbb59a2cb9a0b889caa62d25a1ec6b9663391e896db72216411b47cc4  tui/apps/madbridge/src/commands/start.ts
fc7823abbb59a2cb9a0b889caa62d25a1ec6b9663391e896db72216411b47cc4  -
Sat Jan  2 13:12:56 UTC 2027
exit status 0
~~~~~~~

#### K10

T12 caught the execution id builder on the human line. T11 caught the raw diagnostic as well.

logs/201-K10-diff.log 4bb1e706fcfd13cca7ba213aac3bedd5e871bc692adbe76d8fb451494a0a2890

~~~~~~~
diff --git a/apps/madbridge/src/commands/start.ts b/apps/madbridge/src/commands/start.ts
index db0a407..9e926b4 100644
--- a/apps/madbridge/src/commands/start.ts
+++ b/apps/madbridge/src/commands/start.ts
@@ -146,7 +146,7 @@ export async function startCommand(flags: CommandFlags, ctx: CommandContext): Pr
     }).catch(() => undefined);
     if (composed === undefined) return fail("start_component_failed", "composition", 1);
     if (composed.exitCode !== 0) {
-      const { component, failure, surface, cause } = composed;
+      const { detail: component, failure, surface, cause } = composed;
       const error = "start_component_failed";
       if (failure === undefined) return fail(error, component, 1);
       if (ctx.json) {
Sat Jan  2 13:12:56 UTC 2027
exit status 0
~~~~~~~


logs/204-K10-test.log bb6b021fd9241add0ff7496260eb9bdeaf7af060c3eaefbf58de24bea2211c97

~~~~~~~
bun test v1.4.2 (744846f84)

test/phase3b/m6-correction-3.test.ts:
(pass) T2 both surfaces attest and reach presentation [247.94ms]
(pass) T3 a 100000 byte line arrives whole [119.63ms]
(pass) T4 both streams precede drained and exited [204.82ms]
(pass) T8 closed input contains the child without acknowledgement [121.70ms]
(pass) T9 Claude stderr fails reattestation [293.74ms]
(pass) T10 resize is silent and subsequent input arrives [183.44ms]
177 |   try {
178 |     const input = offlinePreflight(f);
179 |     for (const [surface, cause] of [["claude-code", "attestation_malformed"], ["madv-surface", "provider_error"],
180 |       ["madv-surface", "identity_mismatch"]] as const) {
181 |       const result = await composeFailure(f, input, "step=reattest execution=private failure=reattestation_failed surface=" + surface + " cause=" + cause);
182 |       expect(await render(f, result)).toEqual(expected("reattest", "reattestation_failed", surface, cause));
                                            ^
error: expect(received).toEqual(expected)

  {
    "human": {
      "exitCode": 1,
      "stderr":
- "Start failed (start_component_failed): reattest, reattestation_failed, claude-code, attestation_malformed.
+ "Start failed (start_component_failed): step=reattest execution=private failure=reattestation_failed surface=claude-code cause=attestation_malformed, reattestation_failed, claude-code, attestation_malformed.
  "
  ,
      "stdout": "",
    },
    "json": {
      "exitCode": 1,
      "stderr": "",
-     "stdout": "{"ok":false,"error":"start_component_failed","component":"reattest","failure":"reattestation_failed","surface":"claude-code","cause":"attestation_malformed"}",
+     "stdout": "{"ok":false,"error":"start_component_failed","component":"step=reattest execution=private failure=reattestation_failed surface=claude-code cause=attestation_malformed","failure":"reattestation_failed","surface":"claude-code","cause":"attestation_malformed"}",
    },
  }

- Expected  - 2
+ Received  + 2

      at <anonymous> (/Users/michaeldaley/builds/m6-c3/tui/test/phase3b/m6-correction-3.test.ts:182:39)
(fail) T11 start reports known failures in both forms [62.27ms]
191 |   expect(offline.detail).toContain(" execution=builder ");
192 |   const f = offlineStart();
193 |   try {
194 |     const input = offlinePreflight(f);
195 |     const result = await render(f, await composeFailure(f, input, offline.detail));
196 |     expect(result.human.stderr).not.toContain("builder");
                                          ^
error: expect(received).not.toContain(expected)

Expected to not contain: "builder"
Received: "Start failed (start_component_failed): step=reattest execution=builder failure=reattestation_failed surface=claude-code cause=attestation_malformed, reattestation_failed, claude-code, attestation_malformed.\n"

      at <anonymous> (/Users/michaeldaley/builds/m6-c3/tui/test/phase3b/m6-correction-3.test.ts:196:37)
(fail) T12 start excludes execution ids and invalid pairs [316.63ms]

 6 pass
 2 fail
 28 expect() calls
Ran 8 tests across 1 file. [1.56s]
Sat Jan  2 13:13:02 UTC 2027
exit status 1
~~~~~~~


logs/205-K10-restore.log 5ee96af99461c4b227bd3234681a944887083d6c9af23744ae8ff1f39f70fc73

~~~~~~~
set -e
git -C tui restore --worktree -- apps/madbridge/src/commands/start.ts
git -C tui status --porcelain -- apps/madbridge/src/commands/start.ts
shasum -a 256 tui/apps/madbridge/src/commands/start.ts
git -C tui show HEAD:apps/madbridge/src/commands/start.ts | shasum -a 256
git -C tui diff --quiet -- apps/madbridge/src/commands/start.ts
 8:13  5 users, load averages: 1.70 1.83 1.67
Sat Jan  2 13:13:02 UTC 2027
fc7823abbb59a2cb9a0b889caa62d25a1ec6b9663391e896db72216411b47cc4  tui/apps/madbridge/src/commands/start.ts
fc7823abbb59a2cb9a0b889caa62d25a1ec6b9663391e896db72216411b47cc4  -
Sat Jan  2 13:13:02 UTC 2027
exit status 0
~~~~~~~

#### K11

T12 caught the unlisted cause passed through without validation.

logs/206-K11-diff.log f35aa46ca156fab0527034540a8c66379e06676b7ab05673ed3402ea9885b1dd

~~~~~~~
diff --git a/apps/madbridge/src/tui/live/composition.ts b/apps/madbridge/src/tui/live/composition.ts
index fe127e3..1d38b2d 100644
--- a/apps/madbridge/src/tui/live/composition.ts
+++ b/apps/madbridge/src/tui/live/composition.ts
@@ -43,9 +43,7 @@ function livePair(detail: string) {
   const match = / surface=([^ ]+) cause=([^ ]+)$/.exec(detail);
   if (!match) return {};
   const [, surface, cause] = match;
-  if (surface !== "claude-code" && surface !== "madv-surface") return {};
-  const known = causes[surface].find(value => value === cause);
-  return known === undefined ? {} : { surface, cause: known } as const;
+  return { surface, cause };
 }

 // The registered identity and auth probes have both passed when the build
Sat Jan  2 13:13:02 UTC 2027
exit status 0
~~~~~~~


logs/209-K11-test.log 9ad383f32a5deea569a76049dfd6b234b1a7672b514c6e68c86821a0409ca5ae

~~~~~~~
bun test v1.4.2 (744846f84)

test/phase3b/m6-correction-3.test.ts:
(pass) T2 both surfaces attest and reach presentation [272.36ms]
(pass) T3 a 100000 byte line arrives whole [149.08ms]
(pass) T4 both streams precede drained and exited [209.47ms]
(pass) T8 closed input contains the child without acknowledgement [130.26ms]
(pass) T9 Claude stderr fails reattestation [334.94ms]
(pass) T10 resize is silent and subsequent input arrives [112.91ms]
(pass) T11 start reports known failures in both forms [63.74ms]
198 |     expect(result).toEqual(expected("reattest", "reattestation_failed", "claude-code", "attestation_malformed"));
199 |     for (const suffix of [" surface=claude-code cause=private", " surface=claude-code cause=provider_error",
200 |       " surface=madv-surface cause=attestation_malformed", " surface=unknown cause=child_exited", "",
201 |       " surface=claude-code cause=child_exited extra"]) {
202 |       const answer = await composeFailure(f, input, "step=reattest execution=private failure=reattestation_failed" + suffix);
203 |       expect(await render(f, answer)).toEqual(expected("reattest", "reattestation_failed"));
                                            ^
error: expect(received).toEqual(expected)

  {
    "human": {
      "exitCode": 1,
      "stderr":
- "Start failed (start_component_failed): reattest, reattestation_failed.
+ "Start failed (start_component_failed): reattest, reattestation_failed, claude-code, private.
  "
  ,
      "stdout": "",
    },
    "json": {
      "exitCode": 1,
      "stderr": "",
-     "stdout": "{"ok":false,"error":"start_component_failed","component":"reattest","failure":"reattestation_failed"}",
+     "stdout": "{"ok":false,"error":"start_component_failed","component":"reattest","failure":"reattestation_failed","surface":"claude-code","cause":"private"}",
    },
  }

- Expected  - 2
+ Received  + 2

      at <anonymous> (/Users/michaeldaley/builds/m6-c3/tui/test/phase3b/m6-correction-3.test.ts:203:39)
(fail) T12 start excludes execution ids and invalid pairs [410.12ms]

 7 pass
 1 fail
 48 expect() calls
Ran 8 tests across 1 file. [1.70s]
Sat Jan  2 13:13:06 UTC 2027
exit status 1
~~~~~~~


logs/210-K11-restore.log 3e7ff93f6b53f621cbb2217d0a28c19ce7535eb18bcd8ebe4edd8c3ab7de1eff

~~~~~~~
set -e
git -C tui restore --worktree -- apps/madbridge/src/tui/live/composition.ts
git -C tui status --porcelain -- apps/madbridge/src/tui/live/composition.ts
shasum -a 256 tui/apps/madbridge/src/tui/live/composition.ts
git -C tui show HEAD:apps/madbridge/src/tui/live/composition.ts | shasum -a 256
git -C tui diff --quiet -- apps/madbridge/src/tui/live/composition.ts
 8:13  5 users, load averages: 1.72 1.84 1.67
Sat Jan  2 13:13:06 UTC 2027
7f18c13f9b4478691f8ba8296fa9ee5be869a967ba9b0e127fa8cde369422d4c  tui/apps/madbridge/src/tui/live/composition.ts
7f18c13f9b4478691f8ba8296fa9ee5be869a967ba9b0e127fa8cde369422d4c  -
Sat Jan  2 13:13:06 UTC 2027
exit status 0
~~~~~~~


### Full run and authorized changes

B15 item 1 covers terminal.ts and main.ts including Addendum 1 B1. Both streams deliver bytes independently. Writes and flushes propagate immediate failure and latch rejection. Close cancels both reads and handles end errors. The existing timeout and signal paths remain. Item 2 covers composition.ts and start.ts. The typed supervisor failure passes separately from diagnostic text. The two exact lists and their shared causes constrain the final pair. Item 3 adds the two test files and this log. Item 4 covers fixture-adapters.ts, stand-in.ts, end-stand-in.ts, m4-stand-in.ts, transport-stand-in.ts, unbridged-stand-in.ts, scenarios.ts, m2-offline.ts and transport.ts. Item 5 covers main-guard.test.ts 309 and 335, pty-input-echo.test.ts 41 and 47, environment-equality.test.ts 18, dispatch.test.ts 14 and harness-lifecycle.test.ts 25–26, 83–96 and 183–190. The zero-context hunks and full diffs below identify the precise changes by line.

The lock hash stayed fixed. Checkout restored only the executable bit. TypeScript was silent. The only renamed test was the allowed resize case. The baseline list is log 062, the full list is 222. Log 223 compares them with multiplicities. No other baseline test changed name or disappeared. No skips or todos. All nine unchanged pins matched.


logs/211-runtime.log d7fe0e903df81f724868e9a0d1424cf352334d752943cf5ce7db627c466a80f4

~~~~~~~
cd tui || exit 1
export PATH="/Users/michaeldaley/.bun/bin:$PATH"
b=$(command -v bun) && print -r -- "$b" && [[ "$b" = /Users/michaeldaley/.bun/bin/bun ]] || exit 1
x=$(command -v bunx) && print -r -- "$x" && [[ "$x" = /Users/michaeldaley/.bun/bin/bunx ]] || exit 1
l=$(readlink /Users/michaeldaley/.bun/bin/bunx) && print -r -- "$l" && [[ "$l" = bun ]] || exit 1
h=$(shasum -a 256 "$b") && print -r -- "$h" && [[ "$h" = "35d20dd0263e5c950194434b925454fdfa9ba6e4467da960410fa05b08a7a5b5  $b" ]] || exit 1
v=$(bun --version) && print -r -- "$v" && [[ "$v" = 1.4.2 ]] || exit 1
r=$(bun -e 'process.stdout.write(Bun.revision)') && print -r -- "$r" && [[ "$r" = 744846f844374847c902b5e7fd59b4342a51ef99 ]]
 8:19  up 12:24, 5 users, load averages: 1.00 1.31 1.46
Sat Jan  2 13:19:17 UTC 2027
/Users/michaeldaley/.bun/bin/bun
/Users/michaeldaley/.bun/bin/bunx
bun
35d20dd0263e5c950194434b925454fdfa9ba6e4467da960410fa05b08a7a5b5  /Users/michaeldaley/.bun/bin/bun
1.4.2
744846f844374847c902b5e7fd59b4342a51ef99
Sat Jan  2 13:19:17 UTC 2027
exit status 0
~~~~~~~


logs/212-lock.log 5e45d0381fd4fe3ab25397452f055f6654a8a5a911367e38a3f40a650f2adccb

~~~~~~~
set -e
shasum -a 256 tui/bun.lock
[[ $(shasum -a 256 tui/bun.lock) = "a4456b4e2133404912b477ccf0196e4cfa41aed132f117d5ef85d4a25ce99830  tui/bun.lock" ]]
 8:19  5 users, load averages: 1.00 1.31 1.46
Sat Jan  2 13:19:17 UTC 2027
a4456b4e2133404912b477ccf0196e4cfa41aed132f117d5ef85d4a25ce99830  tui/bun.lock
Sat Jan  2 13:19:17 UTC 2027
exit status 0
~~~~~~~


logs/213-install.log 4788a258567dfc4e590b9fa334ba12eb4821fb113f35a6df2f21e063724567e7

~~~~~~~
cd tui || exit 1
export PATH="/Users/michaeldaley/.bun/bin:$PATH"
b=$(command -v bun) && print -r -- "$b" && [[ "$b" = /Users/michaeldaley/.bun/bin/bun ]] || exit 1
x=$(command -v bunx) && print -r -- "$x" && [[ "$x" = /Users/michaeldaley/.bun/bin/bunx ]] || exit 1
l=$(readlink /Users/michaeldaley/.bun/bin/bunx) && print -r -- "$l" && [[ "$l" = bun ]] || exit 1
h=$(shasum -a 256 "$b") && print -r -- "$h" && [[ "$h" = "35d20dd0263e5c950194434b925454fdfa9ba6e4467da960410fa05b08a7a5b5  $b" ]] || exit 1
bun install --frozen-lockfile
 8:19  up 12:24, 5 users, load averages: 1.00 1.31 1.46
Sat Jan  2 13:19:20 UTC 2027
/Users/michaeldaley/.bun/bin/bun
/Users/michaeldaley/.bun/bin/bunx
bun
35d20dd0263e5c950194434b925454fdfa9ba6e4467da960410fa05b08a7a5b5  /Users/michaeldaley/.bun/bin/bun
bun install v1.4.2 (744846f84)

Checked 87 installs across 131 packages (no changes) [13.00ms]
Sat Jan  2 13:19:20 UTC 2027
exit status 0
~~~~~~~


logs/214-check.log 581c6a1816068876ef29c27636759a3a84779b9806244fc419e968973b606bb9

~~~~~~~
set -e
shasum -a 256 tui/bun.lock
[[ $(shasum -a 256 tui/bun.lock) = "a4456b4e2133404912b477ccf0196e4cfa41aed132f117d5ef85d4a25ce99830  tui/bun.lock" ]]
git -C tui diff -- packages/founder-act/src/main.ts
if [[ -x tui/packages/founder-act/src/main.ts ]]; then
git -C tui show HEAD:packages/founder-act/src/main.ts | cmp - tui/packages/founder-act/src/main.ts
git -C tui checkout -- packages/founder-act/src/main.ts
print 'Restored mode by checkout'
fi
git -C tui status --porcelain --untracked-files=all
[[ -z $(git -C tui status --porcelain --untracked-files=all) ]]
 8:19  5 users, load averages: 1.00 1.31 1.46
Sat Jan  2 13:19:20 UTC 2027
a4456b4e2133404912b477ccf0196e4cfa41aed132f117d5ef85d4a25ce99830  tui/bun.lock
diff --git a/packages/founder-act/src/main.ts b/packages/founder-act/src/main.ts
old mode 100644
new mode 100755
Restored mode by checkout
Sat Jan  2 13:19:20 UTC 2027
exit status 0
~~~~~~~


logs/215-tsc.log cc024e37ba725b7c10694559233617b9d06c56e73fc7c8763b3565f4111d1a53

~~~~~~~
cd tui || exit 1
export PATH="/Users/michaeldaley/.bun/bin:$PATH"
b=$(command -v bun) && print -r -- "$b" && [[ "$b" = /Users/michaeldaley/.bun/bin/bun ]] || exit 1
x=$(command -v bunx) && print -r -- "$x" && [[ "$x" = /Users/michaeldaley/.bun/bin/bunx ]] || exit 1
l=$(readlink /Users/michaeldaley/.bun/bin/bunx) && print -r -- "$l" && [[ "$l" = bun ]] || exit 1
h=$(shasum -a 256 "$b") && print -r -- "$h" && [[ "$h" = "35d20dd0263e5c950194434b925454fdfa9ba6e4467da960410fa05b08a7a5b5  $b" ]] || exit 1
bunx tsc --noEmit
 8:19  up 12:24, 5 users, load averages: 1.08 1.32 1.46
Sat Jan  2 13:19:22 UTC 2027
/Users/michaeldaley/.bun/bin/bun
/Users/michaeldaley/.bun/bin/bunx
bun
35d20dd0263e5c950194434b925454fdfa9ba6e4467da960410fa05b08a7a5b5  /Users/michaeldaley/.bun/bin/bun
Sat Jan  2 13:19:25 UTC 2027
exit status 0
~~~~~~~


logs/216-runtime.log c1929b2c194919357d411947da4012e14fb9cefd41c4a3ac62375f793400c7e9

~~~~~~~
cd tui || exit 1
export PATH="/Users/michaeldaley/.bun/bin:$PATH"
b=$(command -v bun) && print -r -- "$b" && [[ "$b" = /Users/michaeldaley/.bun/bin/bun ]] || exit 1
x=$(command -v bunx) && print -r -- "$x" && [[ "$x" = /Users/michaeldaley/.bun/bin/bunx ]] || exit 1
l=$(readlink /Users/michaeldaley/.bun/bin/bunx) && print -r -- "$l" && [[ "$l" = bun ]] || exit 1
h=$(shasum -a 256 "$b") && print -r -- "$h" && [[ "$h" = "35d20dd0263e5c950194434b925454fdfa9ba6e4467da960410fa05b08a7a5b5  $b" ]] || exit 1
v=$(bun --version) && print -r -- "$v" && [[ "$v" = 1.4.2 ]] || exit 1
r=$(bun -e 'process.stdout.write(Bun.revision)') && print -r -- "$r" && [[ "$r" = 744846f844374847c902b5e7fd59b4342a51ef99 ]]
 8:19  up 12:24, 5 users, load averages: 1.15 1.33 1.46
Sat Jan  2 13:19:27 UTC 2027
/Users/michaeldaley/.bun/bin/bun
/Users/michaeldaley/.bun/bin/bunx
bun
35d20dd0263e5c950194434b925454fdfa9ba6e4467da960410fa05b08a7a5b5  /Users/michaeldaley/.bun/bin/bun
1.4.2
744846f844374847c902b5e7fd59b4342a51ef99
Sat Jan  2 13:19:27 UTC 2027
exit status 0
~~~~~~~


logs/217-wait.log d73559bc8d9efa7d80d14e83a5252571fe9b4c999bef72339c5ec149fdab574b

~~~~~~~
for i in {0..40}; do
reading=$(uptime) || exit 2
print -r -- "$reading"
print -r -- "$reading" | awk '/load averages:/ && $(NF-2) ~ /^[0-9]+[.][0-9]+$/ && $(NF-2)+0<2 {ok=1} END {exit !ok}' && exit 0
(( i == 40 )) && exit 1
sleep 30
done
 8:19  up 12:24, 5 users, load averages: 1.15 1.33 1.46
Sat Jan  2 13:19:28 UTC 2027
 8:19  up 12:24, 5 users, load averages: 1.15 1.33 1.46
Sat Jan  2 13:19:28 UTC 2027
exit status 0
~~~~~~~


logs/218-full.log 6e8d71fcb3d54eb4c5a8e6739eed3d60a713ffac73dd93d96eca00be50b6ab4a

~~~~~~~
 2294 pass
 0 fail
 29618 expect() calls
Ran 2294 tests across 208 files. [387.44s]
Sat Jan  2 13:25:55 UTC 2027
exit status 0
~~~~~~~


logs/223-comparison.log f767e954b65d83936d3a945c60a2108da6f180988e9c13f7e59089c3b5e5151b

~~~~~~~
cat > /private/tmp/m6-c3.WRUooL6p/compare.py <<'PY'
from evidence import *
from collections import Counter
def tests(n):return Counter(l for l in log(n).read_text().splitlines() if re.search(r'\.test\.tsx?: \(pass\) ',l))
a,b=tests(62),tests(int(sys.argv[1]))
prefix='test/phase3a/harness-lifecycle.test.ts: (pass) '
old=prefix+'pty_resize propagates the exact cols and rows to the child'
new=prefix+'pty_resize is acknowledged silently and subsequent input arrives'
print('Rename',old,'=>',new)
assert a.pop(old)==1 and b[new]==1
a[new]=1
print('Missing',list((a-b).elements()))
print('Added',*sorted((b-a).elements()),sep='\n')
assert not a-b and sum(a.values())==2279 and sum(b.values())==2294
assert all(l.startswith(('packages/pty-host/test/child-streams.test.ts:', 'test/phase3b/m6-correction-3.test.ts:')) for l in b-a)
print('2279 + 15 = 2294 passes, 206 + 2 = 208 files. No skip or todo.')
if int(sys.argv[1])!=222:assert b==tests(222)
PY
python3 -B /private/tmp/m6-c3.WRUooL6p/compare.py 222
 8:26  5 users, load averages: 2.06 1.94 1.74
Sat Jan  2 13:26:19 UTC 2027
Rename test/phase3a/harness-lifecycle.test.ts: (pass) pty_resize propagates the exact cols and rows to the child => test/phase3a/harness-lifecycle.test.ts: (pass) pty_resize is acknowledged silently and subsequent input arrives
Missing []
Added
packages/pty-host/test/child-streams.test.ts: (pass) T1 child leads its group without a terminal on any descriptor
packages/pty-host/test/child-streams.test.ts: (pass) T13 streams close before a voluntary exit and the host joins
packages/pty-host/test/child-streams.test.ts: (pass) T14 a live child with both streams closed is contained
packages/pty-host/test/child-streams.test.ts: (pass) T5 signalled close waits for settlement
packages/pty-host/test/child-streams.test.ts: (pass) T6 held streams fail closed and release after host termination
packages/pty-host/test/child-streams.test.ts: (pass) T6 held streams fail closed and release after voluntary exit
packages/pty-host/test/child-streams.test.ts: (pass) T7 unread input leaves the host clean
test/phase3b/m6-correction-3.test.ts: (pass) T10 resize is silent and subsequent input arrives
test/phase3b/m6-correction-3.test.ts: (pass) T11 start reports known failures in both forms
test/phase3b/m6-correction-3.test.ts: (pass) T12 start excludes execution ids and invalid pairs
test/phase3b/m6-correction-3.test.ts: (pass) T2 both surfaces attest and reach presentation
test/phase3b/m6-correction-3.test.ts: (pass) T3 a 100000 byte line arrives whole
test/phase3b/m6-correction-3.test.ts: (pass) T4 both streams precede drained and exited
test/phase3b/m6-correction-3.test.ts: (pass) T8 closed input contains the child without acknowledgement
test/phase3b/m6-correction-3.test.ts: (pass) T9 Claude stderr fails reattestation
2279 + 15 = 2294 passes, 206 + 2 = 208 files. No skip or todo.
Sat Jan  2 13:26:19 UTC 2027
exit status 0
~~~~~~~


logs/224-whitespace.log 7c0f72128973d380bcdd257ef8a3988462ad1b62f5d800963168e3687b861158

~~~~~~~
GIT_CONFIG_GLOBAL=/dev/null GIT_CONFIG_NOSYSTEM=1 git -C tui diff --check b22909b96b5a6066769430e40e2486da18884498 HEAD
 8:26  5 users, load averages: 2.06 1.94 1.74
Sat Jan  2 13:26:19 UTC 2027
Sat Jan  2 13:26:19 UTC 2027
exit status 0
~~~~~~~


logs/225-paths.log 3e1cc76e4569f4a8af9d5ecc02eb23f0274db5f15d13569f1bd5fe865cfac372

~~~~~~~
GIT_CONFIG_GLOBAL=/dev/null GIT_CONFIG_NOSYSTEM=1 git -C tui diff --name-status b22909b96b5a6066769430e40e2486da18884498 HEAD
 8:26  5 users, load averages: 2.06 1.94 1.74
Sat Jan  2 13:26:19 UTC 2027
M	apps/madbridge/src/commands/start.ts
M	apps/madbridge/src/tui/live/composition.ts
A	docs/verification/phase-3b-m6-correction-3-build-log.md
M	packages/pty-host/src/main.ts
M	packages/pty-host/src/terminal.ts
A	packages/pty-host/test/child-streams.test.ts
M	packages/pty-host/test/main-guard.test.ts
M	test/phase3a/environment-equality.test.ts
M	test/phase3a/fixture-adapters.ts
M	test/phase3a/harness-lifecycle.test.ts
M	test/phase3b/dispatch.test.ts
M	test/phase3b/end-stand-in.ts
M	test/phase3b/m2-offline.ts
M	test/phase3b/m4-stand-in.ts
A	test/phase3b/m6-correction-3.test.ts
M	test/phase3b/pty-input-echo.test.ts
M	test/phase3b/scenarios.ts
M	test/phase3b/stand-in.ts
M	test/phase3b/transport-stand-in.ts
M	test/phase3b/transport.ts
M	test/phase3b/unbridged-stand-in.ts
Sat Jan  2 13:26:19 UTC 2027
exit status 0
~~~~~~~


logs/226-hunks.log 35ec47895edc579a13eed64421b3ecf790f7375ee3c71410997492f008be39d6

~~~~~~~
GIT_CONFIG_GLOBAL=/dev/null GIT_CONFIG_NOSYSTEM=1 git -C tui diff -U0 b22909b96b5a6066769430e40e2486da18884498 HEAD -- packages/pty-host/src/main.ts packages/pty-host/test/main-guard.test.ts test/phase3b/pty-input-echo.test.ts test/phase3a/environment-equality.test.ts test/phase3b/dispatch.test.ts test/phase3a/harness-lifecycle.test.ts
 8:26  5 users, load averages: 2.06 1.94 1.74
Sat Jan  2 13:26:19 UTC 2027
diff --git a/packages/pty-host/src/main.ts b/packages/pty-host/src/main.ts
index c656c1e..877df9f 100644
--- a/packages/pty-host/src/main.ts
+++ b/packages/pty-host/src/main.ts
@@ -134,6 +134,3 @@ export function makeOutputPipeline(): {
- * The bound on awaiting PTY closure after `terminal.close()` — a safety net
- * for `ptyClosed` never resolving, not a completion signal in itself.
- * Reused, not invented: the same outer child-exit deadline the repo's M17
- * Bun.Terminal spike already establishes and uses for exactly this class of
- * bounded post-exit wait — `CHILD_EXIT_WAIT_MS`,
- * test/phase3a/spike/bun-terminal-spike.ts:108.
+ * Bound the wait for both output pipes after child exit. A surviving
+ * writer must not keep the host alive or produce a false drained fact.
+ * Same child-exit bound as test/phase3a/spike/bun-terminal-spike.ts:108.
@@ -252,7 +249,12 @@ function isZombiePid(pid: number): boolean {
-    const result = Bun.spawnSync(["ps", "-o", "state=", "-p", String(pid)], {
-      stdout: "pipe",
-      stderr: "ignore",
-    });
-    if (result.exitCode !== 0) return false;
-    const state = new TextDecoder().decode(result.stdout as Uint8Array).trim();
-    return isMacOsZombiePsState(state);
+    try {
+      const result = Bun.spawnSync(["/bin/ps", "-o", "state=", "-p", String(pid)], {
+        stdout: "pipe",
+        stderr: "ignore",
+      });
+      if (result.exitCode !== 0) return false;
+      const state = new TextDecoder().decode(result.stdout as Uint8Array).trim();
+      return isMacOsZombiePsState(state);
+    } catch {
+      // Without positive evidence of a zombie, contain the child.
+      return false;
+    }
@@ -436,23 +438,2 @@ export function makeSessionCloser(
-    // ptyPath === "await_pty": the child exited before the PTY was observed
-    // to settle. Two distinct callers reach this branch:
-    //  - the host itself just signaled the child (opts.signal === true —
-    //    a malformed frame, stdin EOF, a rejected second launch, or a
-    //    terminate command): this design sends a single SIGTERM with no
-    //    grace period, and empirically a signal-killed child's PTY slave
-    //    does not settle on its own without an explicit close() — so close
-    //    it immediately, exactly as this path always has.
-    //  - the child exited entirely on its own (opts.signal === false — the
-    //    only way this branch is reached without the host having sent
-    //    anything): a voluntary exit may have just written its final output
-    //    through the PTY, and on Linux child reaping can be observed before
-    //    that output is delivered through the `data` callback — the
-    //    confirmed defect. Force-closing here can discard it, so await
-    //    natural settlement first (empirically fast — verified via a
-    //    synthetic Bun.Terminal probe) and only close the master afterward.
-    if (opts.signal) {
-      try {
-        session.terminal.close();
-      } catch {
-        // Already closed.
-      }
-    }
+    // Reaping can precede the final bytes on either pipe, including after
+    // SIGTERM. Wait for both before releasing readers on either exit path.
@@ -479,8 +460,4 @@ export function makeSessionCloser(
-    if (!opts.signal) {
-      // Natural settlement (clean or EIO) is now confirmed alongside child
-      // exit — only now is closing the master safe.
-      try {
-        session.terminal.close();
-      } catch {
-        // Already closed by natural settlement.
-      }
+    try {
+      session.terminal.close();
+    } catch {
+      // Already closed.
@@ -709,16 +686,2 @@ export async function runSteadyState(
-      // Tier-2 FAIL remediation (round-7): the EOF-path close previously
-      // passed signal: false, relying on natural PTY settlement via
-      // session.ptyClosed. After onLifelineEof sends SIGTERM to the
-      // negative PGID, the dying child's PTY slave is not guaranteed to
-      // close promptly on macOS (the kernel can hold the slave until the
-      // last open fd in the group closes, and the master-side Bun.Terminal
-      // exit callback can be observed strictly after the host reaches the
-      // `ptySettledNow` flag check — a microtask-ordering race). When the
-      // race went the other way the host took the `await_pty` branch and
-      // hit PtyClosureTimeoutError after 3 s, exiting non-zero without
-      // emitting `drained`/`exited`. Fix: pass signal: true so the
-      // explicit terminal.close() in the await_pty branch (lines 436-442)
-      // is reached, forcing master-side settlement deterministically.
-      // terminateChildGroup with emitStarted: false is a no-op against an
-      // already-dead group (kill ESRCH swallowed by the seam), so no
-      // termination_started / ack is emitted and no double-signal occurs.
+      // Preserve group containment after lifeline EOF. If the streams
+      // have not settled yet, the closer still waits for both of them.
diff --git a/packages/pty-host/test/main-guard.test.ts b/packages/pty-host/test/main-guard.test.ts
index 87f1dd5..cb1a698 100644
--- a/packages/pty-host/test/main-guard.test.ts
+++ b/packages/pty-host/test/main-guard.test.ts
@@ -309 +309 @@ test("a valid session lifecycle emits every fact in order exactly once, with no
-  await host.waitForOutputContaining("ping\r\n"); // Output of /bin/cat.
+  await host.waitForOutputContaining("ping\n"); // Output of /bin/cat.
@@ -335 +335 @@ test("a valid session lifecycle emits every fact in order exactly once, with no
-  expect(outputText(facts)).toBe("ping\r\n");
+  expect(outputText(facts)).toBe("ping\n");
diff --git a/test/phase3a/environment-equality.test.ts b/test/phase3a/environment-equality.test.ts
index 51a289e..472389f 100644
--- a/test/phase3a/environment-equality.test.ts
+++ b/test/phase3a/environment-equality.test.ts
@@ -18 +18 @@ async function ready(output: AsyncIterator<OutputFrame>, frames: OutputFrame[] =
-        while (!text.includes("FIXTURE_READY\r\n")) {
+        while (!text.includes("FIXTURE_READY\n")) {
diff --git a/test/phase3a/harness-lifecycle.test.ts b/test/phase3a/harness-lifecycle.test.ts
index 7faa357..6926037 100644
--- a/test/phase3a/harness-lifecycle.test.ts
+++ b/test/phase3a/harness-lifecycle.test.ts
@@ -25,2 +25,2 @@ async function ready(output: AsyncIterator<OutputFrame>): Promise<void> {
-  while (!text.includes("FIXTURE_READY\r\n")) text += new TextDecoder().decode((await nextFrame(output)).bytes);
-  expect(text).toBe("FIXTURE_READY\r\n");
+  while (!text.includes("FIXTURE_READY\n")) text += new TextDecoder().decode((await nextFrame(output)).bytes);
+  expect(text).toBe("FIXTURE_READY\n");
@@ -83 +83 @@ test("exact bytes written through pty_input are echoed on the output stream", as
-test("pty_resize propagates the exact cols and rows to the child", async () => {
+test("pty_resize is acknowledged silently and subsequent input arrives", async () => {
@@ -91,0 +92,3 @@ test("pty_resize propagates the exact cols and rows to the child", async () => {
+    expect((await session.client.request({ kind: "pty_input", commandId: crypto.randomUUID(),
+      sessionId: snapshot.sessionId, executionId: "builder", fencingToken: snapshot.fencingToken!,
+      bytes: new TextEncoder().encode("after resize") })).ok).toBe(true);
@@ -93,2 +96,2 @@ test("pty_resize propagates the exact cols and rows to the child", async () => {
-    while (!report.endsWith("\n")) report += new TextDecoder().decode((await nextFrame(output)).bytes);
-    expect(report).toBe(`FIXTURE_RESIZE ${cols} ${rows}\r\n`);
+    while (report.length < 12) report += new TextDecoder().decode((await nextFrame(output)).bytes);
+    expect(report).toBe("after resize");
@@ -185,2 +188 @@ test("a refused pty_input or pty_resize never reaches the child", async () => {
-    // The echo and the resize report reach the output in either order, so read until both have arrived.
-    while (!text.includes("ACCEPTED_INPUT") || !text.includes("FIXTURE_RESIZE 91 29\r\n"))
+    while (!text.includes("ACCEPTED_INPUT"))
diff --git a/test/phase3b/dispatch.test.ts b/test/phase3b/dispatch.test.ts
index 734b214..19c150c 100644
--- a/test/phase3b/dispatch.test.ts
+++ b/test/phase3b/dispatch.test.ts
@@ -14 +14 @@ test("both host commands reach the child and wait for the matching ack", async (
-    expect(result.child).toEqual({ bytes: result.expected, cols: 73, rows: 19 });
+    expect(result.child).toEqual({ bytes: result.expected });
diff --git a/test/phase3b/pty-input-echo.test.ts b/test/phase3b/pty-input-echo.test.ts
index 5bc1ca1..9412542 100644
--- a/test/phase3b/pty-input-echo.test.ts
+++ b/test/phase3b/pty-input-echo.test.ts
@@ -41 +41 @@ test("the PTY host does not echo a line written before the child reads it", asyn
-          if (output.endsWith("received\r\n")) host.send({ kind: "terminate" });
+          if (output.endsWith("received\n")) host.send({ kind: "terminate" });
@@ -47 +47 @@ test("the PTY host does not echo a line written before the child reads it", asyn
-      expect(output).toBe("received\r\n");
+      expect(output).toBe("received\n");
Sat Jan  2 13:26:19 UTC 2027
exit status 0
~~~~~~~


logs/227-diffs.log c6923a22f9b07d139c025100966f1e29217efc4eea2245fc4083dbeed2cb8656

~~~~~~~
GIT_CONFIG_GLOBAL=/dev/null GIT_CONFIG_NOSYSTEM=1 git -C tui diff --diff-filter=M b22909b96b5a6066769430e40e2486da18884498 HEAD
 8:26  5 users, load averages: 2.06 1.94 1.74
Sat Jan  2 13:26:19 UTC 2027
diff --git a/apps/madbridge/src/commands/start.ts b/apps/madbridge/src/commands/start.ts
index cb767f7..db0a407 100644
--- a/apps/madbridge/src/commands/start.ts
+++ b/apps/madbridge/src/commands/start.ts
@@ -145,7 +145,17 @@ export async function startCommand(flags: CommandFlags, ctx: CommandContext): Pr
       },
     }).catch(() => undefined);
     if (composed === undefined) return fail("start_component_failed", "composition", 1);
-    if (composed.exitCode !== 0) return fail("start_component_failed", composed.component, 1);
+    if (composed.exitCode !== 0) {
+      const { component, failure, surface, cause } = composed;
+      const error = "start_component_failed";
+      if (failure === undefined) return fail(error, component, 1);
+      if (ctx.json) {
+        const stdout = JSON.stringify({ ok: false, error, component, failure, surface, cause });
+        return { exitCode: 1, stdout, stderr: "" };
+      }
+      const reason = [component, failure, surface, cause].filter(value => value !== undefined).join(", ");
+      return fail(error, reason, 1);
+    }
     try { await uiDone; }
     finally { await composed.close(); }
     return { exitCode: 0, stdout: "", stderr: "" };
diff --git a/apps/madbridge/src/tui/live/composition.ts b/apps/madbridge/src/tui/live/composition.ts
index d1ebb7f..fe127e3 100644
--- a/apps/madbridge/src/tui/live/composition.ts
+++ b/apps/madbridge/src/tui/live/composition.ts
@@ -4,7 +4,7 @@ import { parseTaskEnvelope, type TaskEnvelopeV1 } from "@madventures/protocol";
 import { attestClaudeSession } from "@madventures/adapter-claude-code";
 import { attestMadvSession } from "../../../../../packages/adapter-madv-surface/src/index";
 import { rollbackBuild, runLiveTransactionalBuild, runPurePreflight, type LiveBuildInput,
-  type PartialBuildState, type PreflightInput } from "../../../../../packages/supervisor/src/index";
+  type BuildFailureCode, type PartialBuildState, type PreflightFailure, type PreflightInput } from "../../../../../packages/supervisor/src/index";
 import { settingsSources } from "./settings-sources";

 interface Start {
@@ -15,10 +15,37 @@ interface Start {
   managedFolder?: string;
   present(client: BrokerClient): void | Promise<void>;
 }
-type Result = { exitCode: 0; close(): Promise<void> } | { exitCode: 1; component: string; detail: string };
+const sharedCauses = ["child_exited", "host_exited", "auth_failed", "identity_mismatch", "attestation_deadline",
+  "attestation_cancelled", "attestation_tool_call", "attestation_round_trips", "attestation_budget_exhausted"] as const;
+const causes = {
+  "claude-code": [...sharedCauses, "attestation_missing", "attestation_malformed", "attestation_duplicate"],
+  "madv-surface": [...sharedCauses, "endpoint_refused", "provider_error", "identity_unavailable", "model_refused", "domain_unresolved"],
+} as const;

-function failed(component: string, detail: string = component): Result {
-  return { exitCode: 1, component, detail };
+type Surface = keyof typeof causes;
+type Failure = {
+  exitCode: 1;
+  component: string;
+  detail: string;
+  failure?: PreflightFailure | BuildFailureCode;
+  surface?: Surface;
+  cause?: (typeof causes)[Surface][number];
+};
+type Result = { exitCode: 0; close(): Promise<void> } | Failure;
+
+function failed(component: string, detail: string = component, failure?: Failure["failure"]): Failure {
+  return { exitCode: 1, component, detail, ...(failure === undefined ? {} : { failure }) };
+}
+
+// Keep the supervisor's diagnostic private. Only a complete, recognized
+// suffix from a live reattestation failure can supply the public pair.
+function livePair(detail: string) {
+  const match = / surface=([^ ]+) cause=([^ ]+)$/.exec(detail);
+  if (!match) return {};
+  const [, surface, cause] = match;
+  if (surface !== "claude-code" && surface !== "madv-surface") return {};
+  const known = causes[surface].find(value => value === cause);
+  return known === undefined ? {} : { surface, cause: known } as const;
 }

 // The registered identity and auth probes have both passed when the build
@@ -89,7 +116,7 @@ export async function composeLiveSession(start: Start): Promise<Result> {
   if (!sources.ok) return failed(sources.cause);
   let envelope: TaskEnvelopeV1;
   try { envelope = parseTaskEnvelope(structuredClone({ ...start.envelope })); }
-  catch { return failed("preflight", "envelope_invalid"); }
+  catch { return failed("preflight", "envelope_invalid", "envelope_invalid"); }
   const controller = new AbortController();
   const abort = () => controller.abort();
   const caller = start.preflight.signal;
@@ -101,12 +128,14 @@ export async function composeLiveSession(start: Start): Promise<Result> {
   try {
     const preflight = await runPurePreflight({ ...start.preflight, envelope: { ...envelope },
       settingsSources: sources.paths, signal: controller.signal });
-    if (!preflight.ok) return failed("preflight", preflight.failure);
+    if (!preflight.ok) return failed("preflight", preflight.failure, preflight.failure);
     const built = await runLiveTransactionalBuild({ sessionId: crypto.randomUUID(), envelope, plan: preflight.plan,
       signal: controller.signal, attesterFor: createStartAttesters() });
     if (!built.ok) {
       await rollbackBuild(built.partialState);
-      return failed(built.failedStep, built.detail);
+      const result = failed(built.failedStep, built.detail, built.failure);
+      if (built.failedStep !== "reattest" || built.failure !== "reattestation_failed") return result;
+      return { ...result, ...livePair(built.detail) };
     }
     let closing: Promise<void> | undefined;
     const close = () => closing ??= closeActive(built.state);
diff --git a/packages/pty-host/src/main.ts b/packages/pty-host/src/main.ts
index c656c1e..877df9f 100644
--- a/packages/pty-host/src/main.ts
+++ b/packages/pty-host/src/main.ts
@@ -131,12 +131,9 @@ export function makeOutputPipeline(): {
 }

 /**
- * The bound on awaiting PTY closure after `terminal.close()` — a safety net
- * for `ptyClosed` never resolving, not a completion signal in itself.
- * Reused, not invented: the same outer child-exit deadline the repo's M17
- * Bun.Terminal spike already establishes and uses for exactly this class of
- * bounded post-exit wait — `CHILD_EXIT_WAIT_MS`,
- * test/phase3a/spike/bun-terminal-spike.ts:108.
+ * Bound the wait for both output pipes after child exit. A surviving
+ * writer must not keep the host alive or produce a false drained fact.
+ * Same child-exit bound as test/phase3a/spike/bun-terminal-spike.ts:108.
  */
 const PTY_CLOSE_WAIT_MS = 3000; // test/phase3a/spike/bun-terminal-spike.ts:108 (CHILD_EXIT_WAIT_MS)

@@ -249,13 +246,18 @@ function isZombiePid(pid: number): boolean {
     }
   }
   if (process.platform === "darwin") {
-    const result = Bun.spawnSync(["ps", "-o", "state=", "-p", String(pid)], {
-      stdout: "pipe",
-      stderr: "ignore",
-    });
-    if (result.exitCode !== 0) return false;
-    const state = new TextDecoder().decode(result.stdout as Uint8Array).trim();
-    return isMacOsZombiePsState(state);
+    try {
+      const result = Bun.spawnSync(["/bin/ps", "-o", "state=", "-p", String(pid)], {
+        stdout: "pipe",
+        stderr: "ignore",
+      });
+      if (result.exitCode !== 0) return false;
+      const state = new TextDecoder().decode(result.stdout as Uint8Array).trim();
+      return isMacOsZombiePsState(state);
+    } catch {
+      // Without positive evidence of a zombie, contain the child.
+      return false;
+    }
   }
   // Unknown platform: cannot discriminate zombies. Treat as not-zombie so
   // kill(0) success is interpreted as running (fail closed toward
@@ -433,29 +435,8 @@ export function makeSessionCloser(
       return;
     }

-    // ptyPath === "await_pty": the child exited before the PTY was observed
-    // to settle. Two distinct callers reach this branch:
-    //  - the host itself just signaled the child (opts.signal === true —
-    //    a malformed frame, stdin EOF, a rejected second launch, or a
-    //    terminate command): this design sends a single SIGTERM with no
-    //    grace period, and empirically a signal-killed child's PTY slave
-    //    does not settle on its own without an explicit close() — so close
-    //    it immediately, exactly as this path always has.
-    //  - the child exited entirely on its own (opts.signal === false — the
-    //    only way this branch is reached without the host having sent
-    //    anything): a voluntary exit may have just written its final output
-    //    through the PTY, and on Linux child reaping can be observed before
-    //    that output is delivered through the `data` callback — the
-    //    confirmed defect. Force-closing here can discard it, so await
-    //    natural settlement first (empirically fast — verified via a
-    //    synthetic Bun.Terminal probe) and only close the master afterward.
-    if (opts.signal) {
-      try {
-        session.terminal.close();
-      } catch {
-        // Already closed.
-      }
-    }
+    // Reaping can precede the final bytes on either pipe, including after
+    // SIGTERM. Wait for both before releasing readers on either exit path.
     try {
       await awaitPtyClosure(session.ptyClosed, ptyCloseWaitMs);
     } catch (err) {
@@ -476,14 +457,10 @@ export function makeSessionCloser(
         return;
       }
     }
-    if (!opts.signal) {
-      // Natural settlement (clean or EIO) is now confirmed alongside child
-      // exit — only now is closing the master safe.
-      try {
-        session.terminal.close();
-      } catch {
-        // Already closed by natural settlement.
-      }
+    try {
+      session.terminal.close();
+    } catch {
+      // Already closed.
     }
     markOutputClosed();
     emit({ kind: "drained" });
@@ -706,22 +683,8 @@ export async function runSteadyState(
       // the flag reflects the PTY's current state, not just registration
       // order.
       await new Promise((res) => setTimeout(res, 0));
-      // Tier-2 FAIL remediation (round-7): the EOF-path close previously
-      // passed signal: false, relying on natural PTY settlement via
-      // session.ptyClosed. After onLifelineEof sends SIGTERM to the
-      // negative PGID, the dying child's PTY slave is not guaranteed to
-      // close promptly on macOS (the kernel can hold the slave until the
-      // last open fd in the group closes, and the master-side Bun.Terminal
-      // exit callback can be observed strictly after the host reaches the
-      // `ptySettledNow` flag check — a microtask-ordering race). When the
-      // race went the other way the host took the `await_pty` branch and
-      // hit PtyClosureTimeoutError after 3 s, exiting non-zero without
-      // emitting `drained`/`exited`. Fix: pass signal: true so the
-      // explicit terminal.close() in the await_pty branch (lines 436-442)
-      // is reached, forcing master-side settlement deterministically.
-      // terminateChildGroup with emitStarted: false is a no-op against an
-      // already-dead group (kill ESRCH swallowed by the seam), so no
-      // termination_started / ack is emitted and no double-signal occurs.
+      // Preserve group containment after lifeline EOF. If the streams
+      // have not settled yet, the closer still waits for both of them.
       await close({ announce: false, signal: true, ptyPath: ptySettledNow ? "pty_already_settled_success" : "await_pty" });
       return;
     }
diff --git a/packages/pty-host/src/terminal.ts b/packages/pty-host/src/terminal.ts
index 9009665..25c0a77 100644
--- a/packages/pty-host/src/terminal.ts
+++ b/packages/pty-host/src/terminal.ts
@@ -1,26 +1,5 @@
-// packages/pty-host/src/terminal.ts
-// Minimal Bun.Terminal wrapper: one PTY, one governed child. No workspace
-// imports — private infrastructure, closed operation set only.
-
-/**
- * `Bun.Terminal`'s `exit` callback reports PTY lifecycle status, not the
- * subprocess exit code: `exitCode === 0` is a clean EOF, `exitCode === 1` is
- * a PTY read error. A read error is not a successful closure and must not
- * be treated as one.
- *
- * Authoritative contract (bun-types 1.3.14, bun.d.ts:7789): "Callback invoked
- * when the PTY stream closes (EOF or read error). Note: exitCode is a PTY
- * lifecycle status (0=clean EOF, 1=error), NOT the subprocess exit code. Use
- * Subprocess.exited or onExit callback for actual process exit information."
- *
- * Corroborating spike evidence (test/phase3a/spike/bun-terminal-spike.ts,
- * descriptor-hygiene criterion): the same child (`/bin/cat`, which exits 0)
- * reports `code:0` (EOF) on macOS and `code:1` (EIO on the slave read) on
- * Linux — the reported value tracks the PTY's read representation, not the
- * child's exit code. The child's authoritative exit code is read from
- * `Bun.Subprocess.exitCode`/`signalCode` after reaping, never from this
- * callback.
- */
+// The frame protocol retains the terminal names for a child on three pipes.
+// Only legacy terminal lifecycle errors represent normal Linux PTY closure.
 export class PtyReadError extends Error {
   constructor(exitCode: number, signal: string | null) {
     super(`PTY lifecycle reported a read error (exitCode=${exitCode}, signal=${signal ?? "null"})`);
@@ -29,58 +8,75 @@ export class PtyReadError extends Error {
 }

 export interface GovernedSession {
-  readonly terminal: Bun.Terminal;
+  readonly terminal: {
+    write(bytes: Uint8Array): void;
+    resize(cols: number, rows: number): void;
+    close(): void;
+  };
   readonly child: Bun.Subprocess;
   // A `detached: true` spawn makes the child the leader of its own new
   // process group, so its pgid equals its pid at spawn time.
   readonly pgid: number;
-  /**
-   * Settles once `Bun.Terminal`'s own `exit` lifecycle callback fires — PTY
-   * EOF/read closure, which is distinct from `Bun.Subprocess.exited` (child
-   * process reaping) and, empirically, fires strictly after every `data`
-   * callback the PTY will ever deliver. This is the only reliable "no
-   * further output callback can occur" signal; a fixed quiet interval since
-   * the last callback is not — it can only prove nothing has arrived *yet*,
-   * never that nothing more will.
-   *
-   * Resolves only on a clean EOF (`exitCode === 0`); rejects with
-   * `PtyReadError` on a PTY read error (`exitCode === 1`) — a non-clean
-   * lifecycle result is not a successful closure.
-   */
+  // Independent of child reaping. Both streams must reach EOF for success.
   readonly ptyClosed: Promise<void>;
 }

+const EXIT_AFTER_EOF_MS = 1000;
+
 export function spawnGoverned(
   path: string,
   argv: readonly string[],
   env: Readonly<Record<string, string>>,
   onOutput: (bytes: Uint8Array) => void,
 ): GovernedSession {
-  let resolvePtyClosed: () => void = () => {};
-  let rejectPtyClosed: (err: Error) => void = () => {};
-  const ptyClosed = new Promise<void>((resolve, reject) => {
-    resolvePtyClosed = resolve;
-    rejectPtyClosed = reject;
-  });
-
-  const terminal = new Bun.Terminal({
-    cols: 80,
-    rows: 24,
-    name: "xterm-256color",
-    data: (_terminal, chunk) => onOutput(chunk),
-    exit: (_terminal, exitCode, signal) => {
-      if (exitCode === 0) {
-        resolvePtyClosed();
-      } else {
-        rejectPtyClosed(new PtyReadError(exitCode, signal));
-      }
-    },
-  });
-  terminal.localFlags &= ~8; // ECHO on macOS and Linux.
   const child = Bun.spawn([path, ...argv], {
-    terminal,
+    stdin: "pipe", stdout: "pipe", stderr: "pipe",
     detached: true,
     env: { ...env },
   });
+  const stdout = child.stdout.getReader();
+  const stderr = child.stderr.getReader();
+  let closed = false;
+  async function forward(reader: typeof stdout): Promise<void> {
+    for (;;) {
+      const { done, value } = await reader.read();
+      if (done || closed) return;
+      onOutput(value);
+    }
+  }
+  // EOF can precede reaping. Give the exit observer a bounded opportunity
+  // to join, then let the host check liveness. Cancellation skips the wait.
+  const ptyClosed = Promise.all([forward(stdout), forward(stderr)]).then(async () => {
+    if (closed) return;
+    let timer: ReturnType<typeof setTimeout> | undefined;
+    try {
+      await Promise.race([
+        child.exited,
+        new Promise<void>(resolve => { timer = setTimeout(resolve, EXIT_AFTER_EOF_MS); }),
+      ]);
+    } finally { clearTimeout(timer); }
+  });
+
+  // FileSink can throw before returning or reject later with bytes pending.
+  // A later failure cannot retract an ack. Refuse all subsequent input.
+  let failed = false;
+  function observe(result: number | Promise<number> | void): void {
+    if (result instanceof Promise) void result.catch(() => { failed = true; });
+  }
+  const terminal = {
+    write(bytes: Uint8Array) {
+      if (closed || failed) throw new Error("child input closed");
+      observe(child.stdin.write(bytes));
+      observe(child.stdin.flush());
+    },
+    resize() { /* A pipe has no window. */ },
+    close() {
+      if (closed) return;
+      closed = true;
+      void stdout.cancel().catch(() => {});
+      void stderr.cancel().catch(() => {});
+      try { observe(child.stdin.end()); } catch { failed = true; }
+    },
+  };
   return { terminal, child, pgid: child.pid, ptyClosed };
 }
diff --git a/packages/pty-host/test/main-guard.test.ts b/packages/pty-host/test/main-guard.test.ts
index 87f1dd5..cb1a698 100644
--- a/packages/pty-host/test/main-guard.test.ts
+++ b/packages/pty-host/test/main-guard.test.ts
@@ -306,7 +306,7 @@ test("a valid session lifecycle emits every fact in order exactly once, with no

   host.write(encodeCommand({ kind: "input", bytes: new TextEncoder().encode("ping\n") }));
   await host.waitForFact((f) => f.kind === "ack" && f.ofKind === "input");
-  await host.waitForOutputContaining("ping\r\n"); // Output of /bin/cat.
+  await host.waitForOutputContaining("ping\n"); // Output of /bin/cat.

   host.write(encodeCommand({ kind: "resize", cols: 90, rows: 30 }));
   await host.waitForFact((f) => f.kind === "ack" && f.ofKind === "resize");
@@ -332,7 +332,7 @@ test("a valid session lifecycle emits every fact in order exactly once, with no

   const acks = facts.filter((f) => f.kind === "ack");
   expect(acks.map((f) => f.ofKind).sort()).toEqual(["input", "resize", "terminate"]);
-  expect(outputText(facts)).toBe("ping\r\n");
+  expect(outputText(facts)).toBe("ping\n");

   const termStartedIdx = kinds.indexOf("termination_started");
   const terminateAckIdx = facts.findIndex((f) => f.kind === "ack" && f.ofKind === "terminate");
diff --git a/test/phase3a/environment-equality.test.ts b/test/phase3a/environment-equality.test.ts
index 51a289e..472389f 100644
--- a/test/phase3a/environment-equality.test.ts
+++ b/test/phase3a/environment-equality.test.ts
@@ -15,7 +15,7 @@ async function ready(output: AsyncIterator<OutputFrame>, frames: OutputFrame[] =
   try {
     await Promise.race([
       (async () => {
-        while (!text.includes("FIXTURE_READY\r\n")) {
+        while (!text.includes("FIXTURE_READY\n")) {
           const frame = await output.next();
           expect(frame.done).toBe(false);
           frames.push(frame.value!);
diff --git a/test/phase3a/fixture-adapters.ts b/test/phase3a/fixture-adapters.ts
index bd4bafd..4ca57b9 100644
--- a/test/phase3a/fixture-adapters.ts
+++ b/test/phase3a/fixture-adapters.ts
@@ -32,18 +32,20 @@ const finish = () => process.stdout.write("", () => process.exit(0));
 process.on("SIGTERM", finish);
 process.on("SIGINT", finish);
 if (process.argv.includes("--fixture-run")) {
-  process.stdin.setRawMode(true);
+  if (process.stdin.isTTY) process.stdin.setRawMode(true);
   process.stdin.on("data", bytes => process.stdout.write(bytes));
   process.stdin.on("end", finish);
-  // Detached Bun children need an explicit refresh of cached terminal dimensions.
-  let size = process.stdout.getWindowSize().join(" ");
-  setInterval(() => {
-    process.stdout._refreshSize();
-    const observed = process.stdout.getWindowSize().join(" ");
-    if (observed === size) return;
-    size = observed;
-    process.stdout.write("FIXTURE_RESIZE " + observed + "\\n");
-  }, 10);
+  if (process.stdout.isTTY) {
+    // Detached Bun children need an explicit refresh of cached terminal dimensions.
+    let size = process.stdout.getWindowSize().join(" ");
+    setInterval(() => {
+      process.stdout._refreshSize();
+      const observed = process.stdout.getWindowSize().join(" ");
+      if (observed === size) return;
+      size = observed;
+      process.stdout.write("FIXTURE_RESIZE " + observed + "\\n");
+    }, 10);
+  }
   process.stdout.write("FIXTURE_READY\\n");
 } else if (process.argv.includes("--fixture-auth")) {
   console.log(JSON.stringify({ loggedIn: true, authMethod: "claude.ai", apiProvider: "firstParty", subscriptionType: "max" }));
diff --git a/test/phase3a/harness-lifecycle.test.ts b/test/phase3a/harness-lifecycle.test.ts
index 7faa357..6926037 100644
--- a/test/phase3a/harness-lifecycle.test.ts
+++ b/test/phase3a/harness-lifecycle.test.ts
@@ -22,8 +22,8 @@ async function nextFrame(output: AsyncIterator<OutputFrame>): Promise<OutputFram

 async function ready(output: AsyncIterator<OutputFrame>): Promise<void> {
   let text = "";
-  while (!text.includes("FIXTURE_READY\r\n")) text += new TextDecoder().decode((await nextFrame(output)).bytes);
-  expect(text).toBe("FIXTURE_READY\r\n");
+  while (!text.includes("FIXTURE_READY\n")) text += new TextDecoder().decode((await nextFrame(output)).bytes);
+  expect(text).toBe("FIXTURE_READY\n");
 }

 function alive(pid: number): boolean {
@@ -80,7 +80,7 @@ test("exact bytes written through pty_input are echoed on the output stream", as
   } finally { await output.return?.(); await session.close(); }
 }, 15_000);

-test("pty_resize propagates the exact cols and rows to the child", async () => {
+test("pty_resize is acknowledged silently and subsequent input arrives", async () => {
   const session = await startFixtureSession();
   const output = session.client.output("builder")[Symbol.asyncIterator]();
   try {
@@ -89,9 +89,12 @@ test("pty_resize propagates the exact cols and rows to the child", async () => {
     const cols = 113, rows = 37;
     expect((await session.client.request({ kind: "pty_resize", commandId: crypto.randomUUID(),
       sessionId: snapshot.sessionId, executionId: "builder", fencingToken: snapshot.fencingToken!, cols, rows })).ok).toBe(true);
+    expect((await session.client.request({ kind: "pty_input", commandId: crypto.randomUUID(),
+      sessionId: snapshot.sessionId, executionId: "builder", fencingToken: snapshot.fencingToken!,
+      bytes: new TextEncoder().encode("after resize") })).ok).toBe(true);
     let report = "";
-    while (!report.endsWith("\n")) report += new TextDecoder().decode((await nextFrame(output)).bytes);
-    expect(report).toBe(`FIXTURE_RESIZE ${cols} ${rows}\r\n`);
+    while (report.length < 12) report += new TextDecoder().decode((await nextFrame(output)).bytes);
+    expect(report).toBe("after resize");
   } finally { await output.return?.(); await session.close(); }
 }, 15_000);

@@ -182,8 +185,7 @@ test("a refused pty_input or pty_resize never reaches the child", async () => {
       bytes: new TextEncoder().encode("ACCEPTED_INPUT") })).ok).toBe(true);
     expect((await session.client.request({ kind: "pty_resize", ...target(snapshot.fencingToken!), cols: 91, rows: 29 })).ok).toBe(true);
     let text = "";
-    // The echo and the resize report reach the output in either order, so read until both have arrived.
-    while (!text.includes("ACCEPTED_INPUT") || !text.includes("FIXTURE_RESIZE 91 29\r\n"))
+    while (!text.includes("ACCEPTED_INPUT"))
       text += new TextDecoder().decode((await nextFrame(output)).bytes);
     expect(text).toContain("ACCEPTED_INPUT");
     expect(text).not.toContain("REFUSED_INPUT");
diff --git a/test/phase3b/dispatch.test.ts b/test/phase3b/dispatch.test.ts
index 734b214..19c150c 100644
--- a/test/phase3b/dispatch.test.ts
+++ b/test/phase3b/dispatch.test.ts
@@ -11,7 +11,7 @@ test("both host commands reach the child and wait for the matching ack", async (
       { kind: "resize", pending: true, cols: 73, rows: 19 },
       { kind: "input", pending: true, bytes: result.expected },
     ]);
-    expect(result.child).toEqual({ bytes: result.expected, cols: 73, rows: 19 });
+    expect(result.child).toEqual({ bytes: result.expected });
     expect(result.outcomes).toEqual((["pty_resize", "pty_input"] as const).map(kind => ({
       kind, registered: true, answeredWhileStopped: false, acceptedAfterResume: true,
     })));
diff --git a/test/phase3b/end-stand-in.ts b/test/phase3b/end-stand-in.ts
index 9d40e5f..87221cd 100644
--- a/test/phase3b/end-stand-in.ts
+++ b/test/phase3b/end-stand-in.ts
@@ -27,7 +27,7 @@ async function run() {
   const executable = process.argv[1]!.replace(/\.launch\.ts$/, "");
   const root = dirname(dirname(executable));
   // Only the private TTY launch takes a fault. All probes use the M1 stand-in.
-  if (!process.stdin.isTTY || process.cwd() !== join(root, "work") || !existsSync(join(root, "m2-case.json"))) {
+  if (!leadsGroup() || process.cwd() !== join(root, "work") || !existsSync(join(root, "m2-case.json"))) {
     throw new Error("expected private offline launch");
   }
   const surface: Surface = basename(executable) === "madbridge-claude-v5" ? "claude-code" : "madv-surface";
@@ -113,3 +113,11 @@ if (import.meta.main) {
     writeFileSync(1, "Z\n");
   } else await run();
 }
+
+function leadsGroup(): boolean {
+  try { process.kill(-process.pid, 0); return true; }
+  catch (error) {
+    if ((error as NodeJS.ErrnoException).code === "ESRCH") return false;
+    throw error;
+  }
+}
diff --git a/test/phase3b/m2-offline.ts b/test/phase3b/m2-offline.ts
index cf35148..5f0438e 100644
--- a/test/phase3b/m2-offline.ts
+++ b/test/phase3b/m2-offline.ts
@@ -11,7 +11,7 @@ export function prepareM2(surface: Surface, before: boolean, end: End) {
     const launch = readFileSync(new URL("./end-stand-in.ts", import.meta.url));
     const bun = "'" + process.execPath.replaceAll("'", "'\\''") + "'";
     const bootstrap = ["#!/bin/sh", 'cd "${0%/*}/../work" || exit 2',
-      'if [ -t 0 ]; then exec ' + bun + ' --no-env-file "$0.launch.ts" "$@"; fi',
+      'if kill -0 "-$$" 2>/dev/null; then exec ' + bun + ' --no-env-file "$0.launch.ts" "$@"; fi',
       'exec ' + bun + ' --no-env-file "$0.ts" "$@"', ""].join("\n");
     for (const child of f.plan.executions) {
       writeFileSync(child.executablePath, bootstrap);
diff --git a/test/phase3b/m4-stand-in.ts b/test/phase3b/m4-stand-in.ts
index 22a6acc..1f70519 100644
--- a/test/phase3b/m4-stand-in.ts
+++ b/test/phase3b/m4-stand-in.ts
@@ -10,7 +10,7 @@ async function run() {
   process.on("SIGTERM", () => process.exit(0));
   const binary = process.argv[1]!;
   const root = dirname(dirname(binary));
-  if (!process.stdin.isTTY || process.cwd() !== join(root, "work") || !existsSync(join(root, "m4-monitor.json"))) {
+  if (!leadsGroup() || process.cwd() !== join(root, "work") || !existsSync(join(root, "m4-monitor.json"))) {
     throw new Error("Expected private monitor fixture");
   }
   const setup: { surface: Surface; fault: MonitorFault } = JSON.parse(readFileSync(join(root, "m4-monitor.json"), "utf8"));
@@ -54,3 +54,11 @@ async function run() {
   }
 }
 if (import.meta.main) await run();
+
+function leadsGroup(): boolean {
+  try { process.kill(-process.pid, 0); return true; }
+  catch (error) {
+    if ((error as NodeJS.ErrnoException).code === "ESRCH") return false;
+    throw error;
+  }
+}
diff --git a/test/phase3b/pty-input-echo.test.ts b/test/phase3b/pty-input-echo.test.ts
index 5bc1ca1..9412542 100644
--- a/test/phase3b/pty-input-echo.test.ts
+++ b/test/phase3b/pty-input-echo.test.ts
@@ -38,13 +38,13 @@ test("the PTY host does not echo a line written before the child reads it", asyn
           writeFileSync(join(fixture.work, "permit-read"), "");
         } else if (fact.kind === "output") {
           output += Buffer.from(fact.bytes).toString("ascii");
-          if (output.endsWith("received\r\n")) host.send({ kind: "terminate" });
+          if (output.endsWith("received\n")) host.send({ kind: "terminate" });
         } else if (fact.kind === "exited") {
           exitCode = fact.code;
           host.closeStdin();
         }
       }
-      expect(output).toBe("received\r\n");
+      expect(output).toBe("received\n");
       expect(exitCode).toBe(0);
     } finally {
       clearTimeout(deadline);
diff --git a/test/phase3b/scenarios.ts b/test/phase3b/scenarios.ts
index 82eda36..8f25b61 100644
--- a/test/phase3b/scenarios.ts
+++ b/test/phase3b/scenarios.ts
@@ -6,14 +6,14 @@ import { runPurePreflight, runLiveTransactionalBuild } from "../../packages/supe
 import { closeOfflineBuild, offlineStart } from "./offline";
 import { offlinePreflight } from "./preflight-input";

-type Scenario = "healthy" | "barrier" | "attestation" | "fallback" | "madv-auth" | "cancel" | "user" | "managed" | "project" | "local";
+type Scenario = "stderr" | "healthy" | "barrier" | "attestation" | "fallback" | "madv-auth" | "cancel" | "user" | "managed" | "project" | "local";
 function prepare(mode: Scenario) {
   const f = offlineStart();
   try {
     const source = readFileSync(new URL("./stand-in.ts", import.meta.url), "utf8");
     const interpreter = "'" + process.execPath.replaceAll("'", "'\\''") + "'";
     const bootstrap = ["#!/bin/sh", 'cd "${0%/*}/../work" || exit 2',
-      'if [ -t 0 ]; then printf "%s\\n" "$$" > "$0.pid" || exit 2; fi',
+      'if kill -0 "-$$" 2>/dev/null; then printf "%s\\n" "$$" > "$0.pid" || exit 2; fi',
       'exec ' + interpreter + ' --no-env-file "$0.ts" "$@"', ""].join("\n");
     for (const child of f.plan.executions) {
       writeFileSync(child.executablePath + ".ts", source);
diff --git a/test/phase3b/stand-in.ts b/test/phase3b/stand-in.ts
index 2d9198f..971ccca 100644
--- a/test/phase3b/stand-in.ts
+++ b/test/phase3b/stand-in.ts
@@ -29,12 +29,16 @@ if (import.meta.main) {
     emit(claude ? { loggedIn: true, authMethod: "claude.ai", apiProvider: "firstParty", subscriptionType: "max" }
       : { loggedIn: true, authMethod: "plan_key", profile: "minimax", provider: "minimax", endpointHost: "api.minimax.io",
           verified: true, verifyMethod: "read_only_endpoint" });
-  } else if (!process.stdin.isTTY) {
+  } else if (!leadsGroup()) {
     const input = JSON.parse(readFileSync(0, "utf8"));
     if (input.message.content !== (claude ? "Report session initialization." : prompt) || input.no_tools !== undefined) process.exit(2);
     record("identity probe");
     if (claude) emit(init); else emit(init, response, assistant, result);
   } else {
+    if (claude && process.stdin.isTTY) {
+      writeFileSync(2, "Error: Input must be provided either through stdin or as a prompt argument when using --print\n");
+      process.exit(1);
+    }
     record("launch");
     let tail = "", count = 0;
     process.stdin.setEncoding("utf8");
@@ -48,6 +52,11 @@ if (import.meta.main) {
         if (count > 1) { record("extra write"); continue; }
         if (frame.message.content !== prompt || (claude ? frame.no_tools !== undefined : frame.no_tools !== true)) process.exit(3);
         record(claude ? "attestation write" : "attestation write no_tools=true");
+        if (mode === "stderr" && claude) {
+          writeFileSync(2, "synthetic error\n");
+          setTimeout(() => process.exit(1), 200);
+          continue;
+        }
         if (mode === "cancel" && claude) continue;
         if (mode === "attestation" && claude) { emit({ ...init, model: "wrong-synthetic-model" }); continue; }
         if (claude) emit(init, assistant, result); else emit(init, response, assistant, result);
@@ -67,3 +76,11 @@ if (import.meta.main) {
     process.stdin.resume();
   }
 }
+
+function leadsGroup(): boolean {
+  try { process.kill(-process.pid, 0); return true; }
+  catch (error) {
+    if ((error as NodeJS.ErrnoException).code === "ESRCH") return false;
+    throw error;
+  }
+}
diff --git a/test/phase3b/transport-stand-in.ts b/test/phase3b/transport-stand-in.ts
index ece675d..18fa5cb 100644
--- a/test/phase3b/transport-stand-in.ts
+++ b/test/phase3b/transport-stand-in.ts
@@ -5,7 +5,7 @@ import { attestationEvents, type Surface } from "./end-stand-in";
 async function run(): Promise<void> {
   const executable = process.argv[1]!;
   const root = dirname(dirname(executable));
-  if (!process.stdin.isTTY || process.cwd() !== join(root, "work") || !existsSync(join(root, "m3-transport"))) {
+  if (!leadsGroup() || process.cwd() !== join(root, "work") || !existsSync(join(root, "m3-transport"))) {
     throw new Error("expected a private transport stand-in");
   }
   const surface: Surface = basename(executable).startsWith("madbridge-claude-v5") ? "claude-code" : "madv-surface";
@@ -42,9 +42,7 @@ async function run(): Promise<void> {
           attested = true;
         } else {
           // Bun caches terminal dimensions until a resize notification is serviced.
-          const terminal = process.stdout as typeof process.stdout & { _refreshSize(): void };
-          terminal._refreshSize();
-          const observation = { bytes: [...wire], cols: process.stdout.columns, rows: process.stdout.rows };
+          const observation = { bytes: [...wire] };
           appendFileSync(join(root, surface + "-inputs"), JSON.stringify(observation) + "\n");
           const reply = message.message.content;
           emit(events.slice(1).map(event => ({ ...event, offlineReply: reply,
@@ -57,3 +55,11 @@ async function run(): Promise<void> {
 }

 if (import.meta.main) await run();
+
+function leadsGroup(): boolean {
+  try { process.kill(-process.pid, 0); return true; }
+  catch (error) {
+    if ((error as NodeJS.ErrnoException).code === "ESRCH") return false;
+    throw error;
+  }
+}
diff --git a/test/phase3b/transport.ts b/test/phase3b/transport.ts
index 797602d..e5b1894 100644
--- a/test/phase3b/transport.ts
+++ b/test/phase3b/transport.ts
@@ -59,7 +59,7 @@ export async function openTransport(surface: Surface, onFailure?: (surface: stri
     function release(target: Surface, sequence: number, bytes: string) {
       writeFileSync(join(f.root, target + "-output-" + sequence), bytes);
     }
-    function inputs(target: Surface): { bytes: number[]; cols: number; rows: number }[] {
+    function inputs(target: Surface): { bytes: number[] }[] {
       const file = join(f.root, target + "-inputs");
       return existsSync(file) ? readFileSync(file, "utf8").trim().split("\n").map(line => JSON.parse(line)) : [];
     }
diff --git a/test/phase3b/unbridged-stand-in.ts b/test/phase3b/unbridged-stand-in.ts
index f3f3acb..c16c5af 100644
--- a/test/phase3b/unbridged-stand-in.ts
+++ b/test/phase3b/unbridged-stand-in.ts
@@ -3,7 +3,6 @@ import { basename } from "node:path";
 if (import.meta.main) {
   process.on("SIGTERM", () => process.exit(0));
   if (process.argv.includes("--fixture-run")) {
-    process.stdin.setRawMode(true);
     process.stdin.on("data", data => process.stdout.write(data));
     process.stdin.on("end", () => process.exit(0));
     process.stdout.write("FIXTURE_READY\n");
Sat Jan  2 13:26:19 UTC 2027
exit status 0
~~~~~~~


logs/228-commits.log f0fb4e80570ef3ab8673e563d7e563a8e748b92988ba3a15a762bf3e8f96f5e3

~~~~~~~
GIT_CONFIG_GLOBAL=/dev/null GIT_CONFIG_NOSYSTEM=1 git -C tui rev-list --reverse b22909b96b5a6066769430e40e2486da18884498..HEAD | while read -r sha; do GIT_CONFIG_GLOBAL=/dev/null GIT_CONFIG_NOSYSTEM=1 git -C tui show --stat --format='%H %P %s' "$sha" || exit 1; done
 8:26  5 users, load averages: 2.06 1.94 1.74
Sat Jan  2 13:26:19 UTC 2027
4e25ddffb38f4e9c3361a0f5d98e0bcfd3d6b2af b22909b96b5a6066769430e40e2486da18884498 docs(verification): open the third M6 correction build log

 .../phase-3b-m6-correction-3-build-log.md          | 1580 ++++++++++++++++++++
 1 file changed, 1580 insertions(+)
9e3503671acee58936e83da3c54c5bbbc684546f 4e25ddffb38f4e9c3361a0f5d98e0bcfd3d6b2af fix(pty-host): use three pipes and join both streams on child exit

 packages/pty-host/src/main.ts                |  83 +++-------
 packages/pty-host/src/terminal.ts            | 114 ++++++-------
 packages/pty-host/test/child-streams.test.ts | 239 +++++++++++++++++++++++++++
 packages/pty-host/test/main-guard.test.ts    |   4 +-
 test/phase3a/environment-equality.test.ts    |   2 +-
 test/phase3a/fixture-adapters.ts             |  22 +--
 test/phase3a/harness-lifecycle.test.ts       |  16 +-
 test/phase3b/dispatch.test.ts                |   2 +-
 test/phase3b/end-stand-in.ts                 |  10 +-
 test/phase3b/m2-offline.ts                   |   2 +-
 test/phase3b/m4-stand-in.ts                  |  10 +-
 test/phase3b/m6-correction-3.test.ts         | 103 ++++++++++++
 test/phase3b/pty-input-echo.test.ts          |   4 +-
 test/phase3b/scenarios.ts                    |   4 +-
 test/phase3b/stand-in.ts                     |  19 ++-
 test/phase3b/transport-stand-in.ts           |  14 +-
 test/phase3b/transport.ts                    |   2 +-
 test/phase3b/unbridged-stand-in.ts           |   1 -
 18 files changed, 497 insertions(+), 154 deletions(-)
7d60f68f962be4056ee676618141f4aa9dfc025d 9e3503671acee58936e83da3c54c5bbbc684546f fix(start): report failure codes and validated surface causes

 apps/madbridge/src/commands/start.ts       |  12 +++-
 apps/madbridge/src/tui/live/composition.ts |  43 ++++++++++--
 test/phase3b/m6-correction-3.test.ts       | 105 ++++++++++++++++++++++++++++-
 3 files changed, 151 insertions(+), 9 deletions(-)
Sat Jan  2 13:26:19 UTC 2027
exit status 0
~~~~~~~


logs/229-status.log 587166fce33fb6e9c8ea543b09867dfee7adf373a7cc7e173040ca67a65ae2b9

~~~~~~~
GIT_CONFIG_GLOBAL=/dev/null GIT_CONFIG_NOSYSTEM=1 git -C tui status -sb
 8:26  5 users, load averages: 2.06 1.94 1.74
Sat Jan  2 13:26:19 UTC 2027
## build/3b-m6-r1...origin/build/3b-m6-r1 [ahead 3]
Sat Jan  2 13:26:19 UTC 2027
exit status 0
~~~~~~~


logs/230-others.log b1eb5e02111f360651e9681a647bf567d48ee0ac5c7b3e699877e666ccc7553e

~~~~~~~
GIT_CONFIG_GLOBAL=/dev/null GIT_CONFIG_NOSYSTEM=1 git -C tui ls-files --others --exclude-standard
 8:26  5 users, load averages: 2.06 1.94 1.74
Sat Jan  2 13:26:19 UTC 2027
Sat Jan  2 13:26:19 UTC 2027
exit status 0
~~~~~~~


logs/231-pins.log c771d0bde7a9d27061b889709f06f50c2a018f15ec95dcd66163334f401ee8a7

~~~~~~~
awk '/^(packages\/pty-host\/src\/(launch|frames|signals|index).ts |test\/phase3a\/runtime-harness.ts |packages\/supervisor\/src\/build.ts |apps\/madbridge\/test\/pty-focus.test.tsx |packages\/protocol\/src\/)/{print $1,$2}' logs/040-pins.log | while read -r f expected; do
hash=$(GIT_CONFIG_GLOBAL=/dev/null GIT_CONFIG_NOSYSTEM=1 git -C tui show "HEAD:$f" | shasum -a 256) || exit 1
print -r -- "$f $hash"
[[ "$hash" = "$expected  -" ]] || exit 1
done
 8:26  5 users, load averages: 2.06 1.94 1.74
Sat Jan  2 13:26:19 UTC 2027
packages/pty-host/src/launch.ts 125d689bc9ccfe43fd6cc3a4d5cd087f850cfa68a0280a352aac680608fcc46f  -
packages/pty-host/src/frames.ts 6e537b76016e48ebef50f13f5b62a0a432977b50c994b78e55cd248728641839  -
packages/pty-host/src/signals.ts c5d2814420dc7d431a28cb7ef03229304daf5896bd50e9630268ba3d637fa90e  -
packages/pty-host/src/index.ts 9ed7de294cad4e7091227d10d41c4ecd2a0fe55867033445a1499783ebe197f7  -
test/phase3a/runtime-harness.ts 785486c553e9fd4679f6858feddf0caa4bdc1775676989ea8d3eef19990a6db5  -
packages/supervisor/src/build.ts 210ba11211e152c6de15ba6210e3a39a464e1e2166072fa6f697de18b989854f  -
apps/madbridge/test/pty-focus.test.tsx 2faefe54d7c9be2051bce621629203072515263d58bc69b31bd2fe927faedb01  -
packages/protocol/src/adapter-registry.ts 6d96ef306ae724f0f6a8e2979c1c89388b0a3c9e10ea99f1842be6387bd8c5b4  -
packages/protocol/src/lifecycle-events.ts 9210012a505848a7379ab7b9cf9d840f33197de58f85b23c359653760479c603  -
Sat Jan  2 13:26:20 UTC 2027
exit status 0
~~~~~~~


### Limitations and declarations

No real surface ran through this changed host. A6 and Addendum 1 A2–A3 describe drafting trials and supply no evidence. A child has no window size, so no test shows a resize reaching it. A stream read error seen before the exit of a child that no longer runs is taken as its end under starting main.ts lines 555–563. A child that closes both streams and lives on can run up to 1000 ms longer before containment.

No live call, production start, real surface execution or probe, real key, additional approval source or Founder configuration read. Only tests called startCommand as allowed by B6 and none reached runPurePreflight through start. Offline composition independently exercised stand-ins. No process listing. The code under test uses a single-PID state query and signal zero, sends group SIGTERM and can escalate to SIGKILL. My tests use signal zero for their own child or group and do not signal unrelated processes. No real capture was used. Only A4's allowed refusal line was reproduced. No request left this host from my commands apart from any frozen-install downloads.

No delivery, record check, push, remote title or body update, Founder break, certification-host gate, Tier-2 review, B17 real offline trial, M7 live run or merge by this builder. Delivery version 8 belongs to the Founder. PR 264 stays a draft. There is no new candidate commit or evidence packet. No other deviation.

### Command index continued

Each number through 232 is used once. The first index covers 001–068. Each named log begins with its command. UTC readings give Bun start and end times. For untimed shell work the uptime line supplies local time to the minute. Wait logs precede their tests. Logs 219–221 cover read-only PR preparation during the suite. Closing and gate records follow in the final report.

Each entry gives the log, SHA-256, first uptime, UTC times when recorded and exit status. The log begins with the command.

- 069-opening.log a5e97df19837da0363c3f1e4f1ad33cb6fa4e79908d317348a61d1b8c55789bd  1:57  5 users, load averages: 2.04 2.12 2.01 exit status 0
- 070-open-check.log f0fe0e8dbeafc5666ba87cf103919f3ab8b5e336a28f3391a2fc629e779779af  1:57  5 users, load averages: 1.95 2.09 2.01 exit status 1
- 071-open-check.log 3e022b613fff9524001ea509fe97158773aa5260868ea3893ac9390cabab9637  1:57  5 users, load averages: 1.89 2.07 2.00 exit status 0
- 072-open-commit.log ef6745e6c20c6ff6125dbc638ca8a0a65433536fa98bc145146aba57cb43cd5f  1:57  5 users, load averages: 1.98 2.09 2.01 exit status 0
- 073-api.log ee1b865f30422e047b5a6d48a1d918828bd7eebbdf985fb40943e6dc933d8df6  1:57  5 users, load averages: 1.90 2.07 2.00 exit status 0
- 074-pipes.log 989d0541e7355220bf5c7c11a2a6e193e97a219730afc630d2e5e483282a536a  1:58  5 users, load averages: 1.69 2.00 1.98 exit status 0
- 075-session.log 281357b4089822d5d924917edfa7b01adc942b1eba80d1fb282c668ed16c6b9d  1:58  5 users, load averages: 1.64 1.98 1.97 exit status 0
- 076-dispatch-restore.log a53b990348463d7645969e3e2bd00baca9fee887235873d6101743e287527218  1:58  5 users, load averages: 1.85 2.01 1.98 exit status 0
- 077-stops.log fb513fc08e9df1ceaaa45236aaeeac0e1eb6abbbcf080b2f8fc73572e7ad2c91  1:58  5 users, load averages: 1.94 2.03 1.99 exit status 0
- 078-signals.log 352e69fc90a82bccc14f819dc7e8336591468ef78a86a592c6f6493a5b8a5505  1:58  5 users, load averages: 2.11 2.06 2.00 exit status 0
- 079-stream-tests.log e494e10818b771f78f9d489d13efdc315b0bf68ef17a1725e49576dab5578338  1:59  5 users, load averages: 1.45 1.90 1.94 exit status 0
- 080-offline-tests.log 41bbc346ce8ba1c40c9e45b9aa025e6f08fe6ddf19c327adf579668eee9208ca  1:59  5 users, load averages: 1.20 1.79 1.90 exit status 0
- 081-no-deadline.log 078c886a8f8ee82ff45f1cab9c56044b6e006985e5623485a190f30b9a41baa7  1:59  5 users, load averages: 1.10 1.76 1.89 exit status 0
- 082-tsc.log e38b4c925c0444383f8354a150ecbef436c8f2c0eb0f4fb4166090cfdac4d363  2:02  up  6:07, 5 users, load averages: 2.00 1.77 1.86 Sat Jan  2 07:02:06 UTC 2027 Sat Jan  2 07:02:09 UTC 2027 exit status 0
- 083-runtime.log 12811a4f8defd11af6c7828c4db1a292af3b46a0f45d807e954ba0c949da009e  2:02  up  6:07, 5 users, load averages: 1.92 1.76 1.86 Sat Jan  2 07:02:10 UTC 2027 Sat Jan  2 07:02:10 UTC 2027 exit status 0
- 084-wait.log 4edf7a8c6da7ae4316cebb8167636907254cf36094e0af565fd34b41201948ce  2:02  up  6:07, 5 users, load averages: 2.00 1.79 1.87 exit status 0
- 085-c1.log a68b968300261f984f34c1829518a589924ce4e009ce91775d61fefb923fa775  2:03  up  6:08, 5 users, load averages: 1.73 1.77 1.85 Sat Jan  2 07:03:24 UTC 2027 Sat Jan  2 07:03:27 UTC 2027 exit status 1
- 086-race.log 16ad3a1608bf29c039ffcbf7d63bb586f6b75d38521c3eb2cbdff7564b1b7a58  2:03  5 users, load averages: 1.92 1.81 1.87 exit status 0
- 087-wait.log 311468490d092af37ec28716dc82c24b6ea0c3bcbf22f095698b533586b7dd32  2:05  up  6:10, 5 users, load averages: 1.32 1.68 1.81 exit status 0
- 088-before.log 56357da495bd5741e6b340729202aa13e85d352ebb1b95528953c5098e28464d  2:05  up  6:10, 5 users, load averages: 1.32 1.68 1.81 Sat Jan  2 07:05:20 UTC 2027 Sat Jan  2 07:05:20 UTC 2027 Sat Jan  2 07:05:21 UTC 2027 Sat Jan  2 07:05:21 UTC 2027 Sat Jan  2 07:05:22 UTC 2027 Sat Jan  2 07:05:22 UTC 2027 Sat Jan  2 07:05:23 UTC 2027 Sat Jan  2 07:05:23 UTC 2027 Sat Jan  2 07:05:24 UTC 2027 Sat Jan  2 07:05:24 UTC 2027 Sat Jan  2 07:05:24 UTC 2027 Sat Jan  2 07:05:25 UTC 2027 Sat Jan  2 07:05:25 UTC 2027 Sat Jan  2 07:05:25 UTC 2027 Sat Jan  2 07:05:26 UTC 2027 Sat Jan  2 07:05:27 UTC 2027 Sat Jan  2 07:05:27 UTC 2027 Sat Jan  2 07:05:28 UTC 2027 Sat Jan  2 07:05:28 UTC 2027 Sat Jan  2 07:05:28 UTC 2027 Sat Jan  2 07:05:29 UTC 2027 Sat Jan  2 07:05:29 UTC 2027 Sat Jan  2 07:05:30 UTC 2027 Sat Jan  2 07:05:30 UTC 2027 Sat Jan  2 07:05:31 UTC 2027 Sat Jan  2 07:05:31 UTC 2027 Sat Jan  2 07:05:32 UTC 2027 Sat Jan  2 07:05:32 UTC 2027 Sat Jan  2 07:05:33 UTC 2027 Sat Jan  2 07:05:33 UTC 2027 Sat Jan  2 07:05:34 UTC 2027 Sat Jan  2 07:05:34 UTC 2027 Sat Jan  2 07:05:34 UTC 2027 Sat Jan  2 07:05:35 UTC 2027 Sat Jan  2 07:05:35 UTC 2027 Sat Jan  2 07:05:36 UTC 2027 Sat Jan  2 07:05:36 UTC 2027 Sat Jan  2 07:05:37 UTC 2027 Sat Jan  2 07:05:37 UTC 2027 Sat Jan  2 07:05:38 UTC 2027 Sat Jan  2 07:05:38 UTC 2027 Sat Jan  2 07:05:38 UTC 2027 exit status 0
- 089-wait.log 193e9833cb0a302af83591abfa16a0f0ed285b9dddec2421f4ea58cc7de31e17  2:08  up  6:13, 5 users, load averages: 1.45 1.63 1.76 exit status 0
- 090-before.log dd5a62b3b981311bed8e5004abcc754c2910f24f3698a9d6bd9be2d793032c2d  2:08  up  6:13, 5 users, load averages: 1.45 1.63 1.76 Sat Jan  2 07:08:38 UTC 2027 Sat Jan  2 07:08:38 UTC 2027 Sat Jan  2 07:08:39 UTC 2027 Sat Jan  2 07:08:39 UTC 2027 Sat Jan  2 07:08:41 UTC 2027 Sat Jan  2 07:08:41 UTC 2027 Sat Jan  2 07:08:42 UTC 2027 Sat Jan  2 07:08:42 UTC 2027 Sat Jan  2 07:08:44 UTC 2027 Sat Jan  2 07:08:44 UTC 2027 Sat Jan  2 07:08:45 UTC 2027 Sat Jan  2 07:08:45 UTC 2027 Sat Jan  2 07:08:47 UTC 2027 Sat Jan  2 07:08:47 UTC 2027 Sat Jan  2 07:08:48 UTC 2027 Sat Jan  2 07:08:48 UTC 2027 Sat Jan  2 07:08:49 UTC 2027 Sat Jan  2 07:08:50 UTC 2027 Sat Jan  2 07:08:51 UTC 2027 Sat Jan  2 07:08:51 UTC 2027 Sat Jan  2 07:08:52 UTC 2027 Sat Jan  2 07:08:52 UTC 2027 Sat Jan  2 07:08:54 UTC 2027 Sat Jan  2 07:08:54 UTC 2027 Sat Jan  2 07:08:55 UTC 2027 Sat Jan  2 07:08:55 UTC 2027 Sat Jan  2 07:08:57 UTC 2027 Sat Jan  2 07:08:57 UTC 2027 Sat Jan  2 07:08:58 UTC 2027 Sat Jan  2 07:08:58 UTC 2027 Sat Jan  2 07:08:59 UTC 2027 Sat Jan  2 07:09:00 UTC 2027 Sat Jan  2 07:09:01 UTC 2027 Sat Jan  2 07:09:01 UTC 2027 Sat Jan  2 07:09:02 UTC 2027 Sat Jan  2 07:09:02 UTC 2027 Sat Jan  2 07:09:04 UTC 2027 Sat Jan  2 07:09:04 UTC 2027 Sat Jan  2 07:09:05 UTC 2027 Sat Jan  2 07:09:05 UTC 2027 Sat Jan  2 07:09:06 UTC 2027 Sat Jan  2 07:09:06 UTC 2027 exit status 0
- 091-diagnostic.log 731f5d3f6c10cf16bc89abe157d9d44fe8479284931b0fe97bd6f83e25e112e5  2:09  5 users, load averages: 2.04 1.78 1.81 exit status 1
- 092-wait.log a0f728109df0ee2d20a6746431350167e5261623a7907f2f0b02620caaabbc30  2:26  up  6:31, 5 users, load averages: 1.64 1.55 1.63 Sat Jan  2 07:26:38 UTC 2027 Sat Jan  2 07:26:38 UTC 2027 exit status 0
- 093-diagnostic.log a3810912f6d263f4e3f4ac24eed1e0eab8e94f2f5e9a307b1c996e86012d7743  2:26  up  6:31, 5 users, load averages: 1.64 1.55 1.63 Sat Jan  2 07:26:38 UTC 2027 Sat Jan  2 07:26:40 UTC 2027 exit status 1
- 094-restore.log 9156875998656c9e3f6a88aa3a4c99b1b322b07718345198ec8e3812d39ed950  2:26  5 users, load averages: 1.99 1.63 1.66 exit status 0
- 095-lifecycle.log 7054a7be0f29c9bd47fbcb1bbb5e76b0c0ddb97add4af8feccb42148020c69e0  2:26  5 users, load averages: 4.88 2.24 1.87 exit status 0
- 096-live-child.log 85c1158ac9c1f91b46243fee02fed29765f8077cf6647ff42c9ee37e536e9260  2:27  5 users, load averages: 4.21 2.18 1.86 exit status 0
- 097-scope.log eb5dd73230d7c0b3df30a100653ed3b4b1cf1fca6871698a78f0e290adfd6572  2:27  5 users, load averages: 3.59 2.14 1.85 exit status 0
- 098-halt-1.log 4033e83fa5a8b474be75cbb30d45f8a0b3bb1ef2aa5ec1f9c246b53402da7f9b  2:27  5 users, load averages: 2.85 2.08 1.83 exit status 0
- 099-prompt.log 1bcf09af700ba896fed9304c005b6a6b7789a0ed7305ea66f7c82b11ebe11c91  3:27  5 users, load averages: 2.70 1.75 1.69 exit status 0
- 100-files.log 00a257b3c50befe6c296dc9ce7db4a4fbf5b800688871b542c339eb6ee3dde4f  3:27  5 users, load averages: 2.70 1.75 1.69 exit status 0
- 101-version.log 9f6309031974d427c2d29ccd0cda1ba285008c9f58f0583bd1c2cb6063912f11  3:27  5 users, load averages: 2.70 1.75 1.69 exit status 0
- 102-runtime.log bd828e9d996ebcf10f2c9cab73876239d801024cbec4d89a3a88cd341c3116bb  3:28  up  7:33, 5 users, load averages: 2.29 1.86 1.73 Sat Jan  2 08:28:51 UTC 2027 Sat Jan  2 08:28:51 UTC 2027 exit status 0
- 103-head.log 71baf4e4892a5996d8e029b0ad40bd4d974299e1f11494b1a7c432aa1bba7a87  3:28  5 users, load averages: 2.10 1.83 1.73 exit status 0
- 104-status.log 5b93473c44dc3ada94caed153237b6bfc73e6aef12a13e7f82f90dcb11a16a25  3:28  5 users, load averages: 2.10 1.83 1.73 exit status 0
- 105-answer.log a139e7ccdfa67d9485f9319e2a8a588779e469f0c3f3c1416ff07a14752275b4  3:29  5 users, load averages: 2.04 1.85 1.74 exit status 0
- 106-addendum.log b09d4fcc88cb63f575f3a4b1d4b0020f8bc8606b81bcf753c902d9c9f6035212  3:30  5 users, load averages: 2.79 2.05 1.81 exit status 0
- 107-verify.log 95baea60b37db8e084543011b87025df1ea7df771c2fa10bf1fe0c946e8524b7  3:35  up  7:40, 5 users, load averages: 1.41 1.73 1.76 Sat Jan  2 08:35:45 UTC 2027 Sat Jan  2 08:35:48 UTC 2027 exit status 0
- 108-wait.log 71e2926b6a56a7c64d1d28642f5ce05fbef48a7d6c77e868355876b036fbb783  3:52  up  7:57, 5 users, load averages: 1.71 1.53 1.56 Sat Jan  2 08:52:43 UTC 2027 Sat Jan  2 08:52:43 UTC 2027 exit status 0
- 109-verify.log 6194a56b60a213b86f4139bdf0a4a4349344fd35a7ce35c3709540b0c73e0fc4  3:52  up  7:57, 5 users, load averages: 1.71 1.53 1.56 Sat Jan  2 08:52:43 UTC 2027 Sat Jan  2 08:52:43 UTC 2027 Sat Jan  2 08:52:46 UTC 2027 Sat Jan  2 08:52:46 UTC 2027 exit status 1
- 110-exit-status.log 8e6ea25c3b5c8c1fa4d7d954d194a83fa8c0fdec4c4e10e14f78a5b2999797ac  3:52  5 users, load averages: 1.76 1.55 1.56 exit status 0
- 111-cleanup.log 2cf7e783b4654a75bc65cf0d866a8d34ece12ded58ef25e9ac012c5cf4ee6389  3:52  5 users, load averages: 1.78 1.56 1.56 exit status 0
- 112-wait.log b600ad0e0f27eb2f51a59e460392d0ac5d825a4fceeea280022906ef895eda3d  3:53  up  7:58, 5 users, load averages: 1.80 1.58 1.57 Sat Jan  2 08:53:15 UTC 2027 Sat Jan  2 08:53:15 UTC 2027 exit status 0
- 113-verify.log 57eb66f54d5ecde6b3dd2130933e951b9d198130a65182989430b9c3471d88a4  3:53  up  7:58, 5 users, load averages: 1.80 1.58 1.57 Sat Jan  2 08:53:15 UTC 2027 Sat Jan  2 08:53:15 UTC 2027 Sat Jan  2 08:53:17 UTC 2027 Sat Jan  2 08:53:17 UTC 2027 Sat Jan  2 08:53:20 UTC 2027 Sat Jan  2 08:53:20 UTC 2027 Sat Jan  2 08:53:22 UTC 2027 Sat Jan  2 08:53:22 UTC 2027 Sat Jan  2 08:53:24 UTC 2027 Sat Jan  2 08:53:24 UTC 2027 Sat Jan  2 08:53:27 UTC 2027 Sat Jan  2 08:53:27 UTC 2027 Sat Jan  2 08:53:29 UTC 2027 Sat Jan  2 08:53:29 UTC 2027 Sat Jan  2 08:53:32 UTC 2027 Sat Jan  2 08:53:32 UTC 2027 Sat Jan  2 08:53:34 UTC 2027 Sat Jan  2 08:53:34 UTC 2027 Sat Jan  2 08:53:37 UTC 2027 Sat Jan  2 08:53:37 UTC 2027 Sat Jan  2 08:53:39 UTC 2027 Sat Jan  2 08:53:39 UTC 2027 Sat Jan  2 08:53:42 UTC 2027 Sat Jan  2 08:53:42 UTC 2027 Sat Jan  2 08:53:44 UTC 2027 Sat Jan  2 08:53:44 UTC 2027 Sat Jan  2 08:53:46 UTC 2027 Sat Jan  2 08:53:46 UTC 2027 Sat Jan  2 08:53:49 UTC 2027 Sat Jan  2 08:53:49 UTC 2027 Sat Jan  2 08:53:52 UTC 2027 Sat Jan  2 08:53:52 UTC 2027 Sat Jan  2 08:53:54 UTC 2027 Sat Jan  2 08:53:54 UTC 2027 Sat Jan  2 08:53:56 UTC 2027 Sat Jan  2 08:53:56 UTC 2027 Sat Jan  2 08:53:59 UTC 2027 Sat Jan  2 08:53:59 UTC 2027 Sat Jan  2 08:54:02 UTC 2027 Sat Jan  2 08:54:02 UTC 2027 Sat Jan  2 08:54:04 UTC 2027 Sat Jan  2 08:54:04 UTC 2027 Sat Jan  2 08:54:06 UTC 2027 Sat Jan  2 08:54:06 UTC 2027 Sat Jan  2 08:54:09 UTC 2027 Sat Jan  2 08:54:09 UTC 2027 Sat Jan  2 08:54:11 UTC 2027 Sat Jan  2 08:54:11 UTC 2027 Sat Jan  2 08:54:14 UTC 2027 Sat Jan  2 08:54:14 UTC 2027 Sat Jan  2 08:54:16 UTC 2027 Sat Jan  2 08:54:16 UTC 2027 Sat Jan  2 08:54:18 UTC 2027 Sat Jan  2 08:54:18 UTC 2027 Sat Jan  2 08:54:21 UTC 2027 Sat Jan  2 08:54:21 UTC 2027 Sat Jan  2 08:54:23 UTC 2027 Sat Jan  2 08:54:23 UTC 2027 Sat Jan  2 08:54:26 UTC 2027 Sat Jan  2 08:54:26 UTC 2027 Sat Jan  2 08:54:28 UTC 2027 Sat Jan  2 08:54:28 UTC 2027 Sat Jan  2 08:54:31 UTC 2027 Sat Jan  2 08:54:31 UTC 2027 Sat Jan  2 08:54:33 UTC 2027 Sat Jan  2 08:54:33 UTC 2027 Sat Jan  2 08:54:36 UTC 2027 Sat Jan  2 08:54:36 UTC 2027 Sat Jan  2 08:54:38 UTC 2027 Sat Jan  2 08:54:38 UTC 2027 Sat Jan  2 08:54:40 UTC 2027 Sat Jan  2 08:54:40 UTC 2027 Sat Jan  2 08:54:43 UTC 2027 Sat Jan  2 08:54:43 UTC 2027 Sat Jan  2 08:54:45 UTC 2027 Sat Jan  2 08:54:45 UTC 2027 Sat Jan  2 08:54:48 UTC 2027 Sat Jan  2 08:54:48 UTC 2027 Sat Jan  2 08:54:50 UTC 2027 Sat Jan  2 08:54:50 UTC 2027 Sat Jan  2 08:54:52 UTC 2027 Sat Jan  2 08:54:52 UTC 2027 Sat Jan  2 08:54:55 UTC 2027 Sat Jan  2 08:54:55 UTC 2027 Sat Jan  2 08:54:57 UTC 2027 Sat Jan  2 08:54:57 UTC 2027 Sat Jan  2 08:55:00 UTC 2027 Sat Jan  2 08:55:00 UTC 2027 Sat Jan  2 08:55:02 UTC 2027 Sat Jan  2 08:55:02 UTC 2027 Sat Jan  2 08:55:05 UTC 2027 Sat Jan  2 08:55:05 UTC 2027 Sat Jan  2 08:55:07 UTC 2027 Sat Jan  2 08:55:07 UTC 2027 Sat Jan  2 08:55:10 UTC 2027 Sat Jan  2 08:55:10 UTC 2027 Sat Jan  2 08:55:12 UTC 2027 Sat Jan  2 08:55:12 UTC 2027 Sat Jan  2 08:55:15 UTC 2027 Sat Jan  2 08:55:15 UTC 2027 Sat Jan  2 08:55:17 UTC 2027 Sat Jan  2 08:55:17 UTC 2027 exit status 0
- 114-wait.log 9380047c7c935aa86ddc2d21d1260df8750e393fb1c4e73455d9b5ca88c595a7  3:55  up 8 hrs, 5 users, load averages: 3.12 2.24 1.84 Sat Jan  2 08:55:19 UTC 2027 Sat Jan  2 08:57:19 UTC 2027 exit status 0
- 115-verify.log d3aa00b28d8bc0bddfd1fe0a5c3927e52598d0c37f11835846de94fb24b5b103  3:57  up  8:02, 5 users, load averages: 1.75 2.03 1.81 Sat Jan  2 08:57:19 UTC 2027 Sat Jan  2 08:57:19 UTC 2027 Sat Jan  2 08:57:21 UTC 2027 Sat Jan  2 08:57:21 UTC 2027 Sat Jan  2 08:57:22 UTC 2027 Sat Jan  2 08:57:22 UTC 2027 Sat Jan  2 08:57:24 UTC 2027 Sat Jan  2 08:57:24 UTC 2027 Sat Jan  2 08:57:25 UTC 2027 Sat Jan  2 08:57:25 UTC 2027 Sat Jan  2 08:57:27 UTC 2027 Sat Jan  2 08:57:27 UTC 2027 Sat Jan  2 08:57:28 UTC 2027 Sat Jan  2 08:57:28 UTC 2027 Sat Jan  2 08:57:29 UTC 2027 Sat Jan  2 08:57:29 UTC 2027 Sat Jan  2 08:57:31 UTC 2027 Sat Jan  2 08:57:31 UTC 2027 Sat Jan  2 08:57:32 UTC 2027 Sat Jan  2 08:57:32 UTC 2027 Sat Jan  2 08:57:34 UTC 2027 Sat Jan  2 08:57:34 UTC 2027 Sat Jan  2 08:57:35 UTC 2027 Sat Jan  2 08:57:35 UTC 2027 Sat Jan  2 08:57:37 UTC 2027 Sat Jan  2 08:57:37 UTC 2027 Sat Jan  2 08:57:38 UTC 2027 Sat Jan  2 08:57:38 UTC 2027 Sat Jan  2 08:57:39 UTC 2027 Sat Jan  2 08:57:39 UTC 2027 Sat Jan  2 08:57:41 UTC 2027 Sat Jan  2 08:57:41 UTC 2027 Sat Jan  2 08:57:42 UTC 2027 Sat Jan  2 08:57:42 UTC 2027 Sat Jan  2 08:57:44 UTC 2027 Sat Jan  2 08:57:44 UTC 2027 Sat Jan  2 08:57:45 UTC 2027 Sat Jan  2 08:57:45 UTC 2027 Sat Jan  2 08:57:47 UTC 2027 Sat Jan  2 08:57:47 UTC 2027 Sat Jan  2 08:57:48 UTC 2027 Sat Jan  2 08:57:48 UTC 2027 Sat Jan  2 08:57:50 UTC 2027 Sat Jan  2 08:57:50 UTC 2027 Sat Jan  2 08:57:51 UTC 2027 Sat Jan  2 08:57:51 UTC 2027 Sat Jan  2 08:57:52 UTC 2027 Sat Jan  2 08:57:52 UTC 2027 Sat Jan  2 08:57:54 UTC 2027 Sat Jan  2 08:57:54 UTC 2027 Sat Jan  2 08:57:55 UTC 2027 Sat Jan  2 08:57:55 UTC 2027 Sat Jan  2 08:57:57 UTC 2027 Sat Jan  2 08:57:57 UTC 2027 Sat Jan  2 08:57:58 UTC 2027 Sat Jan  2 08:57:58 UTC 2027 Sat Jan  2 08:58:00 UTC 2027 Sat Jan  2 08:58:00 UTC 2027 Sat Jan  2 08:58:01 UTC 2027 Sat Jan  2 08:58:01 UTC 2027 Sat Jan  2 08:58:03 UTC 2027 Sat Jan  2 08:58:03 UTC 2027 Sat Jan  2 08:58:04 UTC 2027 Sat Jan  2 08:58:04 UTC 2027 Sat Jan  2 08:58:05 UTC 2027 Sat Jan  2 08:58:05 UTC 2027 Sat Jan  2 08:58:07 UTC 2027 Sat Jan  2 08:58:07 UTC 2027 Sat Jan  2 08:58:08 UTC 2027 Sat Jan  2 08:58:08 UTC 2027 Sat Jan  2 08:58:10 UTC 2027 Sat Jan  2 08:58:10 UTC 2027 Sat Jan  2 08:58:11 UTC 2027 Sat Jan  2 08:58:11 UTC 2027 Sat Jan  2 08:58:13 UTC 2027 Sat Jan  2 08:58:13 UTC 2027 Sat Jan  2 08:58:14 UTC 2027 Sat Jan  2 08:58:14 UTC 2027 Sat Jan  2 08:58:15 UTC 2027 Sat Jan  2 08:58:15 UTC 2027 Sat Jan  2 08:58:17 UTC 2027 Sat Jan  2 08:58:17 UTC 2027 Sat Jan  2 08:58:18 UTC 2027 Sat Jan  2 08:58:18 UTC 2027 Sat Jan  2 08:58:20 UTC 2027 Sat Jan  2 08:58:20 UTC 2027 Sat Jan  2 08:58:21 UTC 2027 Sat Jan  2 08:58:21 UTC 2027 Sat Jan  2 08:58:22 UTC 2027 Sat Jan  2 08:58:22 UTC 2027 Sat Jan  2 08:58:24 UTC 2027 Sat Jan  2 08:58:24 UTC 2027 Sat Jan  2 08:58:25 UTC 2027 Sat Jan  2 08:58:25 UTC 2027 Sat Jan  2 08:58:27 UTC 2027 Sat Jan  2 08:58:27 UTC 2027 Sat Jan  2 08:58:28 UTC 2027 Sat Jan  2 08:58:28 UTC 2027 Sat Jan  2 08:58:30 UTC 2027 Sat Jan  2 08:58:30 UTC 2027 Sat Jan  2 08:58:31 UTC 2027 Sat Jan  2 08:58:31 UTC 2027 exit status 0
- 116-review.log 41176514692466bdebf49bcbfc4c0c5d0f4da82b55c7442200ed50c9f3ea7673  3:58  5 users, load averages: 1.97 2.04 1.83 exit status 0
- 117-c1-check.log a6547137ad43c667fc068cd89456fe6dfe1f2e5bceaa2291eb4ca665be2d4987  3:58  5 users, load averages: 2.32 2.11 1.86 exit status 1
- 118-stage.log 77778006e91e45f79b17d37b7d9744e22de32d1776547d3b79c95c9f44c1fe2d  3:59  5 users, load averages: 2.43 2.14 1.87 exit status 0
- 119-c1.log 442d29d23dc87e14abac32a4a74143f73a56547360e37f2809a5b56898e55563  3:59  5 users, load averages: 2.43 2.14 1.87 exit status 0
- 120-K1-diff.log 3b43a2391db335cb56ddb9325e6527de9b54e3c222efdbe3f9c378c4f3e4e730  3:59  5 users, load averages: 2.11 2.09 1.86 Sat Jan  2 08:59:25 UTC 2027 Sat Jan  2 08:59:25 UTC 2027 exit status 0
- 121-K1-runtime.log ab2468379a08ff67737e1cfd73d091e2ed62dd699a9b89985a60a5182cb4d419  4:00  up  8:05, 5 users, load averages: 1.73 1.97 1.83 Sat Jan  2 09:00:19 UTC 2027 Sat Jan  2 09:00:19 UTC 2027 exit status 0
- 122-K1-wait.log 8c05ec04892385b3f06d373574ac361fdc5d827254cb7f0f64309d2d3cdf1edc  4:00  5 users, load averages: 1.73 1.97 1.83 Sat Jan  2 09:00:19 UTC 2027 Sat Jan  2 09:00:19 UTC 2027 exit status 0
- 123-K1-streams.log 992dd31147e2464c18e57b0fa3d6e0f8ea991eadacca2e4dcea53e9709f82203  4:00  up  8:05, 5 users, load averages: 1.75 1.97 1.83 Sat Jan  2 09:00:21 UTC 2027 Sat Jan  2 09:00:43 UTC 2027 exit status 1
- 124-K1-wait.log d6d6edb99fe5b0862b2438d68745f6ca0bbd0e9d2a3f63f0de1d52ae3c114179  4:00  5 users, load averages: 1.97 2.01 1.84 Sat Jan  2 09:00:43 UTC 2027 Sat Jan  2 09:00:43 UTC 2027 exit status 0
- 125-K1-offline.log df3fa74b01e9b33bfef610b852e64e86bc2a104629c6e2733f4623f3f7d136fb  4:01  up  8:06, 5 users, load averages: 1.14 1.76 1.76 Sat Jan  2 09:01:35 UTC 2027 Sat Jan  2 09:01:52 UTC 2027 exit status 1
- 126-K1-restore.log 889921075e2f65bd4fcdf608972b8b5903a48b7d11fc0623b839cd369899f74e  4:01  5 users, load averages: 1.11 1.72 1.75 Sat Jan  2 09:01:52 UTC 2027 Sat Jan  2 09:01:52 UTC 2027 exit status 0
- 127-K1-review.log e2db6190828b479f9b22229830a868ffb4927e2e94758ea10128edb92c7f4b39  4:01  5 users, load averages: 1.02 1.69 1.74 exit status 0
- 128-K1b-diff.log 042c72d49976c8e865422c2dd5ad9ecbe4239f3d86756f5bfba4e125a3cf018b  4:02  5 users, load averages: 1.07 1.65 1.72 Sat Jan  2 09:02:23 UTC 2027 Sat Jan  2 09:02:23 UTC 2027 exit status 0
- 129-K1b-runtime.log 2444acfb1d607ab8f6d2e7728841dc69b436af79f2ac18b015016ba8962f6c97  4:03  up  8:08, 5 users, load averages: 1.05 1.54 1.67 Sat Jan  2 09:03:43 UTC 2027 Sat Jan  2 09:03:43 UTC 2027 exit status 0
- 130-K1b-wait.log 61dc2395fa7abf25b78db741dcc13abf7a84daf39805fd946ffad61fd81f33ff  4:03  5 users, load averages: 1.05 1.54 1.67 Sat Jan  2 09:03:43 UTC 2027 Sat Jan  2 09:03:43 UTC 2027 exit status 0
- 131-K1b-streams.log 625994dddbdfaa597f41134b5893ef4e080b8be58a043be7621268984da54153  4:03  up  8:08, 5 users, load averages: 1.05 1.54 1.67 Sat Jan  2 09:03:45 UTC 2027 Sat Jan  2 09:03:51 UTC 2027 exit status 1
- 132-K1b-wait.log b799a32c2f0a525d44423fbc962b341fe5f2dea7494b624a74c006d9a90c542a  4:03  5 users, load averages: 2.48 1.82 1.77 Sat Jan  2 09:03:51 UTC 2027 Sat Jan  2 09:09:51 UTC 2027 exit status 0
- 133-K1b-offline.log 48e2b2b76e2fc932a407386e9e8bd04b8b2b2e697cb5512da92ca548287c4fc4  4:11  up  8:16, 5 users, load averages: 1.04 1.66 1.75 Sat Jan  2 09:11:37 UTC 2027 Sat Jan  2 09:11:42 UTC 2027 exit status 1
- 134-K1b-restore.log 8d5f0fb8585858aca6e6511e7e97ac2d613afaaed0203eb14e872be2e07e3a4d  4:11  5 users, load averages: 1.19 1.68 1.75 Sat Jan  2 09:11:42 UTC 2027 Sat Jan  2 09:11:42 UTC 2027 exit status 0
- 135-K2-diff.log d47c6c06157bfd5dfa559fd27253fa65b5b38ba70732c8afece7368c6a962019  4:12  5 users, load averages: 1.31 1.65 1.74 Sat Jan  2 09:12:17 UTC 2027 Sat Jan  2 09:12:17 UTC 2027 exit status 0
- 136-K2-runtime.log 087954426a2a92ab044184f6bbe6e1e64afc3cde3a60f18f2bc101132da2e491  4:12  up  8:17, 5 users, load averages: 1.28 1.64 1.73 Sat Jan  2 09:12:21 UTC 2027 Sat Jan  2 09:12:21 UTC 2027 exit status 0
- 137-K2-wait.log ba36d77a59526f1d1e017e648554247e1a9c9633c2b020e99e7dda74b1d447fb  4:12  up  8:17, 5 users, load averages: 1.28 1.64 1.73 Sat Jan  2 09:12:24 UTC 2027 Sat Jan  2 09:12:24 UTC 2027 exit status 0
- 138-K2-test.log 84bcf8b9dd539f0fed8267f307ca4c74dc606141df51b619beb780882d29b57f  4:12  up  8:17, 5 users, load averages: 1.28 1.64 1.73 Sat Jan  2 09:12:24 UTC 2027 Sat Jan  2 09:12:25 UTC 2027 exit status 1
- 139-K2-restore.log e1c4cd1956c12316da4ab99dd9f721a1d702e8844b13cbd8232af4a4c0b9f251  4:12  5 users, load averages: 1.28 1.64 1.73 Sat Jan  2 09:12:25 UTC 2027 Sat Jan  2 09:12:25 UTC 2027 exit status 0
- 140-K3-diff.log 264b0f3c13876532a396437f42fa89e143979792e88f68ac30356c3be608da09  4:12  5 users, load averages: 1.28 1.64 1.73 Sat Jan  2 09:12:25 UTC 2027 Sat Jan  2 09:12:25 UTC 2027 exit status 0
- 141-K3-runtime.log 4d9c76235c6c893daa8dd32a62adb21e736c9cdf34d8fafae4549d631e0f90e8  4:12  up  8:17, 5 users, load averages: 1.26 1.63 1.73 Sat Jan  2 09:12:28 UTC 2027 Sat Jan  2 09:12:28 UTC 2027 exit status 0
- 142-K3-wait.log 37e7954fc8e07d5df0981abe65fd097b89024c718d4fdc3e16358140832c40ed  4:12  up  8:17, 5 users, load averages: 1.26 1.63 1.73 Sat Jan  2 09:12:30 UTC 2027 Sat Jan  2 09:12:30 UTC 2027 exit status 0
- 143-K3-test.log 9d179af483823c189b0ed0c0a6f93cfb6af0e9bc3a75ef8fd13e2af617c06fca  4:12  up  8:17, 5 users, load averages: 1.26 1.63 1.73 Sat Jan  2 09:12:30 UTC 2027 Sat Jan  2 09:12:33 UTC 2027 exit status 1
- 144-K3-restore.log a1a6e6b0ee35ae39424e08826bd9e857173bb6ae227bf48633c4411c2517662a  4:12  5 users, load averages: 1.32 1.63 1.73 Sat Jan  2 09:12:33 UTC 2027 Sat Jan  2 09:12:33 UTC 2027 exit status 0
- 145-K4-diff.log 60b9e58dd071169f34816b970a3e3626514f903e014f9d12acc7fa54b144246d  4:12  5 users, load averages: 1.32 1.63 1.73 Sat Jan  2 09:12:33 UTC 2027 Sat Jan  2 09:12:33 UTC 2027 exit status 0
- 146-K4-runtime.log 73465e5cf34c14eaf21ce0c5677cff67860d3cdff04b7eaf9052e84f3af30c80  4:17  up  8:22, 5 users, load averages: 0.76 1.23 1.52 Sat Jan  2 09:17:29 UTC 2027 Sat Jan  2 09:17:29 UTC 2027 exit status 0
- 147-K4-wait.log 8fdd761b4e7761c567fed1b44c1a3d9439628bb4e5f0d4ba4580e8927756f126  4:17  up  8:22, 5 users, load averages: 0.76 1.23 1.52 Sat Jan  2 09:17:30 UTC 2027 Sat Jan  2 09:17:30 UTC 2027 exit status 0
- 148-K4-test.log dfe4c35d13b76e25d425e30f3667e7ee22553a873079cd59d67c3abc19bc92b0  4:17  up  8:22, 5 users, load averages: 0.76 1.23 1.52 Sat Jan  2 09:17:30 UTC 2027 Sat Jan  2 09:17:33 UTC 2027 exit status 1
- 149-K4-restore.log 7eaaebb117c6af95845fff238648e7f9cde75654929184d9d48152fb4a9a5663  4:17  5 users, load averages: 0.86 1.25 1.52 Sat Jan  2 09:17:33 UTC 2027 Sat Jan  2 09:17:33 UTC 2027 exit status 0
- 150-K5-diff.log 22398d614335e1dce65ee06da8ec130342a650ab290cbba6492ccb8a33921359  4:17  5 users, load averages: 0.86 1.25 1.52 Sat Jan  2 09:17:33 UTC 2027 Sat Jan  2 09:17:33 UTC 2027 exit status 0
- 151-K5-runtime.log 8086301c762006d7d396030afafea2aa259713e097339c3fb508ed2ec63babe0  4:17  up  8:22, 5 users, load averages: 0.86 1.25 1.52 Sat Jan  2 09:17:36 UTC 2027 Sat Jan  2 09:17:36 UTC 2027 exit status 0
- 152-K5-wait.log 0d5c9ccba49cc6691adf2c75c32dd751e340ba765befabcc1bd9adee6925df2f  4:17  up  8:22, 5 users, load averages: 0.87 1.24 1.52 Sat Jan  2 09:17:37 UTC 2027 Sat Jan  2 09:17:37 UTC 2027 exit status 0
- 153-K5-test.log 26d7797e781f15666184e65398fb92a968ea877f521f2ef08b118f21c05d6fcc  4:17  up  8:22, 5 users, load averages: 0.87 1.24 1.52 Sat Jan  2 09:17:37 UTC 2027 Sat Jan  2 09:17:39 UTC 2027 exit status 1
- 154-K5-restore.log 3f04c68d06ccc0a378c028d57e89a0184449102d676d4de9ef4d45a308a7d36e  4:17  5 users, load averages: 0.87 1.24 1.52 Sat Jan  2 09:17:39 UTC 2027 Sat Jan  2 09:17:39 UTC 2027 exit status 0
- 155-K6-diff.log f6f1da115f98b35de6ffca69dcded40ee4e0b7b0d5ac7056efb740963b9a1dd0  4:17  5 users, load averages: 0.87 1.24 1.52 Sat Jan  2 09:17:39 UTC 2027 Sat Jan  2 09:17:39 UTC 2027 exit status 0
- 156-K6-runtime.log 1060b1c410c904da1afcef586b49e9031154a818f285ad47816269d2b1824c27  5:14  up  9:19, 5 users, load averages: 1.20 1.23 1.23 Sat Jan  2 10:14:28 UTC 2027 Sat Jan  2 10:14:28 UTC 2027 exit status 0
- 157-K6-wait.log 440e5fbad79a1a9f24d39a102542431195297d72864f527c51833d3fa434c26f  5:14  up  9:20, 5 users, load averages: 1.48 1.29 1.25 Sat Jan  2 10:14:57 UTC 2027 Sat Jan  2 10:14:57 UTC 2027 exit status 0
- 158-K6-test.log 203180b90e510c58f0f20b7ea1c3d76aa74a0274c80eade6870b4f5d6b85f31d  5:14  up  9:20, 5 users, load averages: 1.48 1.29 1.25 Sat Jan  2 10:14:57 UTC 2027 Sat Jan  2 10:15:00 UTC 2027 exit status 1
- 159-K6-restore.log cae592d77a75e07e2471477e53bb2122588ec3cbf34e21c11bcbefbbea36b8dd  5:15  5 users, load averages: 1.60 1.31 1.26 Sat Jan  2 10:15:00 UTC 2027 Sat Jan  2 10:15:00 UTC 2027 exit status 0
- 160-K7-diff.log f39b42bba36c16e01762b0eff459f9c2a595eba429793f3aa6dbd90830841afe  5:15  5 users, load averages: 1.60 1.31 1.26 Sat Jan  2 10:15:00 UTC 2027 Sat Jan  2 10:15:00 UTC 2027 exit status 0
- 161-K7-runtime.log 8a8bd22321aa51a235510768f7d8592a33520f5cc508b7c6b76078f1c9d21d87  5:15  up  9:20, 5 users, load averages: 1.60 1.31 1.26 Sat Jan  2 10:15:02 UTC 2027 Sat Jan  2 10:15:02 UTC 2027 exit status 0
- 162-K7-wait.log 69dd3d2e43856bee64cf2f1d51fc58769288e41ac0009fd4f227bef1f0a7a978  5:15  up  9:20, 5 users, load averages: 1.63 1.33 1.27 Sat Jan  2 10:15:04 UTC 2027 Sat Jan  2 10:15:04 UTC 2027 exit status 0
- 163-K7-test.log 437f190ac664971de8948be72c5d2bd3b6658a2c611a68a5518f9f797d912fae  5:15  up  9:20, 5 users, load averages: 1.63 1.33 1.27 Sat Jan  2 10:15:04 UTC 2027 Sat Jan  2 10:15:06 UTC 2027 exit status 1
- 164-K7-restore.log 79887269fe78f151a0a6eaa94e208b58223fc615795d9416ef2f543e84353680  5:15  5 users, load averages: 1.63 1.33 1.27 Sat Jan  2 10:15:06 UTC 2027 Sat Jan  2 10:15:06 UTC 2027 exit status 0
- 165-K8-diff.log 4a0a3fac2b2b288e03ca09c979ae235a59b98a27453ca91147fc293620191ef9  5:15  5 users, load averages: 1.63 1.33 1.27 Sat Jan  2 10:15:06 UTC 2027 Sat Jan  2 10:15:06 UTC 2027 exit status 0
- 166-K8-runtime.log d42c843519958fb1c6c7a03bc70eafc1e2036477de39baadc1ce0c229b5fdade  5:15  up  9:20, 5 users, load averages: 1.63 1.33 1.27 Sat Jan  2 10:15:08 UTC 2027 Sat Jan  2 10:15:08 UTC 2027 exit status 0
- 167-K8-wait.log ee674df3e40024fdb3b78961151ef8a14f550ce7663631b4ce80fdd9f276c13a  5:15  up  9:20, 5 users, load averages: 2.22 1.45 1.31 Sat Jan  2 10:15:09 UTC 2027 Sat Jan  2 10:15:39 UTC 2027 exit status 0
- 168-K8-test.log b61959395f0d3095731369f3c1043aca54c20a40bab2dc4237c09ae8dbd872dc  5:15  up  9:20, 5 users, load averages: 1.96 1.47 1.32 Sat Jan  2 10:15:39 UTC 2027 Sat Jan  2 10:15:41 UTC 2027 exit status 1
- 169-K8-restore.log d4a8fa29ca19e44c4d4d1e9eb305c25585841cbd20ccf56cae8f1199cae6c994  5:15  5 users, load averages: 1.96 1.47 1.32 Sat Jan  2 10:15:41 UTC 2027 Sat Jan  2 10:15:41 UTC 2027 exit status 0
- 170-K12-diff.log 604f0ecf649f75e998bd57116c0537bc25a4d6da1cbe42541c53302ac272a082  5:15  5 users, load averages: 1.96 1.47 1.32 Sat Jan  2 10:15:41 UTC 2027 Sat Jan  2 10:15:41 UTC 2027 exit status 0
- 171-K12-runtime.log 507995b758536c00f305e9b9cafc73c22c7f595d0e51261e577de0e20ff0f54a  5:15  up  9:21, 5 users, load averages: 7.87 2.79 1.80 Sat Jan  2 10:15:53 UTC 2027 Sat Jan  2 10:15:53 UTC 2027 exit status 0
- 172-K12-wait.log 090d5b7f51042e3b9b169721040e9ca65402a31c7f832f8a5fc042657007b79e  5:15  up  9:21, 5 users, load averages: 7.32 2.76 1.79 Sat Jan  2 10:15:54 UTC 2027 Sat Jan  2 10:19:24 UTC 2027 exit status 0
- 173-K12-test.log bafbdb37a665be71e45ceb581586162a8e403563f8f2403378c2cbf27230cfde  5:19  up  9:24, 5 users, load averages: 1.97 2.37 1.83 Sat Jan  2 10:19:24 UTC 2027 Sat Jan  2 10:19:26 UTC 2027 exit status 1
- 174-K12-restore.log 026691fafc29051b20fcde429baab16d918ce38f61e96b93d48f67d81b296940  5:19  5 users, load averages: 1.97 2.37 1.83 Sat Jan  2 10:19:26 UTC 2027 Sat Jan  2 10:19:26 UTC 2027 exit status 0
- 175-K13-diff.log f12b5997291664b0d13dc07bb5287f5e9ab5fa34664d33e57899f5af08624008  5:19  5 users, load averages: 1.97 2.37 1.83 Sat Jan  2 10:19:26 UTC 2027 Sat Jan  2 10:19:26 UTC 2027 exit status 0
- 176-K13-runtime.log b9c2f5b064117d56c17e1e62257205b03833f8d4d88673345f867478a38472ee  7:33  up 11:38, 5 users, load averages: 0.69 1.01 1.21 Sat Jan  2 12:33:12 UTC 2027 Sat Jan  2 12:33:12 UTC 2027 exit status 0
- 177-K13-wait.log 6eee6bb1a39735da5370335ff46d2dcfa5f05b660968f706813224b0638666d7  7:33  up 11:38, 5 users, load averages: 0.89 1.02 1.21 Sat Jan  2 12:33:39 UTC 2027 Sat Jan  2 12:33:39 UTC 2027 exit status 0
- 178-K13-test.log e27c173745f500de65834aa9227196802ccb0a7ac7eaf53bf9cc81cc2585c71c  7:33  up 11:38, 5 users, load averages: 0.89 1.02 1.21 Sat Jan  2 12:33:39 UTC 2027 Sat Jan  2 12:33:44 UTC 2027 exit status 1
- 179-K13-restore.log 885a2fcb785375954d7a6028d17e430fe3872ba757317adbc9c4a544ac04e3b7  7:33  5 users, load averages: 1.06 1.06 1.22 Sat Jan  2 12:33:44 UTC 2027 Sat Jan  2 12:33:45 UTC 2027 exit status 0
- 180-c2-context.log 306fdb67297efdb08c1ad64979cbf6416a656a257f27a290033626f699eaa952  7:33  5 users, load averages: 1.36 1.12 1.24 exit status 1
- 181-preflight.log 3db96ab5eb82978472a16ee86e64201a42aeb2d93ad109cd82a69f4fe495ae59  7:33  5 users, load averages: 1.33 1.12 1.23 exit status 0
- 182-types.log 512c42e15092df547f78666bee2b66343d9a1482108ee29d16d11d72523ccafe  7:34  5 users, load averages: 1.42 1.15 1.24 exit status 0
- 183-constraints.log f84c3f2e5c4f767e3c0c9778e40cc4817ac38041def4533f703527bc0aa411e7  7:34  5 users, load averages: 1.55 1.18 1.25 exit status 0
- 184-mocks.log 071b09f728bffda60bfa5d0d6ac87d242bd553c07b167268f7a96eda12d80347  7:34  5 users, load averages: 1.43 1.16 1.25 exit status 0
- 185-c2.log cbe538609b1acbb933949b4c4438ee10637a5e1949a5162c350ee29d421ec5d3  7:34  5 users, load averages: 2.01 1.29 1.29 exit status 0
- 186-c2-tests.log e91c758e1df02dc4a4409f37b42a86a820a6890cbd965e761e207c21dc715c3f  7:35  5 users, load averages: 2.07 1.39 1.33 exit status 0
- 187-c2.log b10f7d0112ac38f39ad73394c93d7192ee9addcc6701066596ca5b9087b00ec6  7:36  up 11:41, 5 users, load averages: 1.64 1.44 1.35 Sat Jan  2 12:36:29 UTC 2027 Sat Jan  2 12:36:32 UTC 2027 exit status 0
- 188-wait.log a3038f8caa68c66fe3241b99492e49681ce974f8d2fb5b744ef2bc17fabaf86f  7:50  up 11:55, 5 users, load averages: 1.97 1.64 1.49 Sat Jan  2 12:50:20 UTC 2027 Sat Jan  2 12:50:20 UTC 2027 exit status 0
- 189-c2.log 360dcd07fe473b52b1fc54618c3e18621da74fb0b72dbf3c00f9fd636671dee1  7:50  up 11:55, 5 users, load averages: 1.97 1.64 1.49 Sat Jan  2 12:50:20 UTC 2027 Sat Jan  2 12:50:22 UTC 2027 exit status 1
- 190-fixture.log ae64475aa8f82c17bfe92c256a29941d47b841a51f6df48e6f4f69bb989956fc  7:50  5 users, load averages: 1.90 1.64 1.49 exit status 0
- 191-c2.log 1f8826c86366bb20b5b3cf52df72f4f3c35417fd5b54471789abfdc97fa70b52  7:54  up 11:59, 5 users, load averages: 1.29 1.54 1.49 Sat Jan  2 12:54:51 UTC 2027 Sat Jan  2 12:54:54 UTC 2027 exit status 0
- 192-wait.log 185d0bcc6841ec353b87ff3a84964eccdcd89e08ce2b0390ee0e4413dea1ff40  7:54  up 12 hrs, 5 users, load averages: 1.27 1.53 1.48 Sat Jan  2 12:54:57 UTC 2027 Sat Jan  2 12:54:57 UTC 2027 exit status 0
- 193-c2.log e1cc74b63dff216eb0dea00d302da564156b5eda23f9764869adcfdefb90f311  7:54  up 12 hrs, 5 users, load averages: 1.27 1.53 1.48 Sat Jan  2 12:54:57 UTC 2027 Sat Jan  2 12:54:58 UTC 2027 exit status 0
- 194-c2-check.log 660d083efbb287053f08a6dd5d358bcb3bca3d4d64be23723898fed9bf09cd67  7:55  5 users, load averages: 1.76 1.62 1.51 exit status 0
- 195-c2.log a0ff70dee07f20bab12e0a279d651455330be3997e01173b4101512d8cd2b12d  7:55  5 users, load averages: 1.76 1.62 1.51 exit status 0
- 196-K9-diff.log 7a8d96012bd7ca1dfe929b54b4b8285e05e68a11fdac2f3c26ecd7849f0be5fb  7:55  5 users, load averages: 1.72 1.62 1.52 Sat Jan  2 12:55:37 UTC 2027 Sat Jan  2 12:55:37 UTC 2027 exit status 0
- 197-K9-runtime.log e6635b84f5d6786492e49c119319c58ab9be930f99d52af818a54b4fca33cd7d  8:12  up 12:18, 5 users, load averages: 1.92 1.88 1.68 Sat Jan  2 13:12:53 UTC 2027 Sat Jan  2 13:12:53 UTC 2027 exit status 0
- 198-K9-wait.log 2c1a444ff5cdde8fb2c51dc763d439d0eb4c939ee9263766a65a1f498b5da753  8:12  up 12:18, 5 users, load averages: 1.92 1.88 1.68 Sat Jan  2 13:12:54 UTC 2027 Sat Jan  2 13:12:54 UTC 2027 exit status 0
- 199-K9-test.log 099716dd22ba9e6b6fb51026468f735a3b3fb5fb95a2af1c8f485e912d864852  8:12  up 12:18, 5 users, load averages: 1.92 1.88 1.68 Sat Jan  2 13:12:54 UTC 2027 Sat Jan  2 13:12:56 UTC 2027 exit status 1
- 200-K9-restore.log 5884109d8c49be3d67491b9d86fb41a0f6c08145acac6166838bbe7c978455f2  8:12  5 users, load averages: 1.85 1.86 1.68 Sat Jan  2 13:12:56 UTC 2027 Sat Jan  2 13:12:56 UTC 2027 exit status 0
- 201-K10-diff.log 4bb1e706fcfd13cca7ba213aac3bedd5e871bc692adbe76d8fb451494a0a2890  8:12  5 users, load averages: 1.85 1.86 1.68 Sat Jan  2 13:12:56 UTC 2027 Sat Jan  2 13:12:56 UTC 2027 exit status 0
- 202-K10-runtime.log cfe6287a5c09a22679137cdc561b3e7427ed9776ce1fe2fe784eb307c92943a4  8:12  up 12:18, 5 users, load averages: 1.85 1.86 1.68 Sat Jan  2 13:12:59 UTC 2027 Sat Jan  2 13:12:59 UTC 2027 exit status 0
- 203-K10-wait.log 75b2d5eaebd67341d56104dc3c6ab37776dfae0786d4b5e8e073cd24e53a6cd7  8:13  up 12:18, 5 users, load averages: 1.70 1.83 1.67 Sat Jan  2 13:13:00 UTC 2027 Sat Jan  2 13:13:00 UTC 2027 exit status 0
- 204-K10-test.log bb6b021fd9241add0ff7496260eb9bdeaf7af060c3eaefbf58de24bea2211c97  8:13  up 12:18, 5 users, load averages: 1.70 1.83 1.67 Sat Jan  2 13:13:00 UTC 2027 Sat Jan  2 13:13:02 UTC 2027 exit status 1
- 205-K10-restore.log 5ee96af99461c4b227bd3234681a944887083d6c9af23744ae8ff1f39f70fc73  8:13  5 users, load averages: 1.70 1.83 1.67 Sat Jan  2 13:13:02 UTC 2027 Sat Jan  2 13:13:02 UTC 2027 exit status 0
- 206-K11-diff.log f35aa46ca156fab0527034540a8c66379e06676b7ab05673ed3402ea9885b1dd  8:13  5 users, load averages: 1.70 1.83 1.67 Sat Jan  2 13:13:02 UTC 2027 Sat Jan  2 13:13:02 UTC 2027 exit status 0
- 207-K11-runtime.log 7ff43597589d846dc5249e084aafbc365ea49e716e0cb15b831ba84d81205304  8:13  up 12:18, 5 users, load averages: 1.70 1.83 1.67 Sat Jan  2 13:13:03 UTC 2027 Sat Jan  2 13:13:03 UTC 2027 exit status 0
- 208-K11-wait.log b8d3ca4d534e6585de1a1850c8f503e4585a67315f1fec191ca89969b50ee72e  8:13  up 12:18, 5 users, load averages: 1.70 1.83 1.67 Sat Jan  2 13:13:04 UTC 2027 Sat Jan  2 13:13:04 UTC 2027 exit status 0
- 209-K11-test.log 9ad383f32a5deea569a76049dfd6b234b1a7672b514c6e68c86821a0409ca5ae  8:13  up 12:18, 5 users, load averages: 1.70 1.83 1.67 Sat Jan  2 13:13:04 UTC 2027 Sat Jan  2 13:13:06 UTC 2027 exit status 1
- 210-K11-restore.log 3e7ff93f6b53f621cbb2217d0a28c19ce7535eb18bcd8ebe4edd8c3ab7de1eff  8:13  5 users, load averages: 1.72 1.84 1.67 Sat Jan  2 13:13:06 UTC 2027 Sat Jan  2 13:13:06 UTC 2027 exit status 0
- 211-runtime.log d7fe0e903df81f724868e9a0d1424cf352334d752943cf5ce7db627c466a80f4  8:19  up 12:24, 5 users, load averages: 1.00 1.31 1.46 Sat Jan  2 13:19:17 UTC 2027 Sat Jan  2 13:19:17 UTC 2027 exit status 0
- 212-lock.log 5e45d0381fd4fe3ab25397452f055f6654a8a5a911367e38a3f40a650f2adccb  8:19  5 users, load averages: 1.00 1.31 1.46 Sat Jan  2 13:19:17 UTC 2027 Sat Jan  2 13:19:17 UTC 2027 exit status 0
- 213-install.log 4788a258567dfc4e590b9fa334ba12eb4821fb113f35a6df2f21e063724567e7  8:19  up 12:24, 5 users, load averages: 1.00 1.31 1.46 Sat Jan  2 13:19:20 UTC 2027 Sat Jan  2 13:19:20 UTC 2027 exit status 0
- 214-check.log 581c6a1816068876ef29c27636759a3a84779b9806244fc419e968973b606bb9  8:19  5 users, load averages: 1.00 1.31 1.46 Sat Jan  2 13:19:20 UTC 2027 Sat Jan  2 13:19:20 UTC 2027 exit status 0
- 215-tsc.log cc024e37ba725b7c10694559233617b9d06c56e73fc7c8763b3565f4111d1a53  8:19  up 12:24, 5 users, load averages: 1.08 1.32 1.46 Sat Jan  2 13:19:22 UTC 2027 Sat Jan  2 13:19:25 UTC 2027 exit status 0
- 216-runtime.log c1929b2c194919357d411947da4012e14fb9cefd41c4a3ac62375f793400c7e9  8:19  up 12:24, 5 users, load averages: 1.15 1.33 1.46 Sat Jan  2 13:19:27 UTC 2027 Sat Jan  2 13:19:27 UTC 2027 exit status 0
- 217-wait.log d73559bc8d9efa7d80d14e83a5252571fe9b4c999bef72339c5ec149fdab574b  8:19  up 12:24, 5 users, load averages: 1.15 1.33 1.46 Sat Jan  2 13:19:28 UTC 2027 Sat Jan  2 13:19:28 UTC 2027 exit status 0
- 218-full.log 6e8d71fcb3d54eb4c5a8e6739eed3d60a713ffac73dd93d96eca00be50b6ab4a  8:19  up 12:24, 5 users, load averages: 1.15 1.33 1.46 Sat Jan  2 13:19:28 UTC 2027 Sat Jan  2 13:25:55 UTC 2027 exit status 0
- 219-pr-layout.log 7a6a69caff0fdb4c4718a00d6fff5a015562628e7a27bbc46904a25c66c5d5ba  8:21  5 users, load averages: 2.74 1.82 1.63 exit status 0
- 220-pr-structure.log d7c6fab4e26ecf169ce86494c5234ee6468292eecfd8eb8632b5196496466b40  8:21  5 users, load averages: 2.92 1.87 1.65 exit status 0
- 221-pr-record.log 882daeafdd96b92e33a7a131c01dcab479fa303ec6c9f5fc2ee5e6e301aba59e  8:21  5 users, load averages: 2.69 1.84 1.64 exit status 0
- 222-full-list.log b410962c36b899f038f23c96d1f77368a2bba6ba91260fd02780dd63c141ee85  8:26  5 users, load averages: 2.06 1.94 1.74 Sat Jan  2 13:26:19 UTC 2027 Sat Jan  2 13:26:19 UTC 2027 exit status 0
- 223-comparison.log f767e954b65d83936d3a945c60a2108da6f180988e9c13f7e59089c3b5e5151b  8:26  5 users, load averages: 2.06 1.94 1.74 Sat Jan  2 13:26:19 UTC 2027 Sat Jan  2 13:26:19 UTC 2027 exit status 0
- 224-whitespace.log 7c0f72128973d380bcdd257ef8a3988462ad1b62f5d800963168e3687b861158  8:26  5 users, load averages: 2.06 1.94 1.74 Sat Jan  2 13:26:19 UTC 2027 Sat Jan  2 13:26:19 UTC 2027 exit status 0
- 225-paths.log 3e1cc76e4569f4a8af9d5ecc02eb23f0274db5f15d13569f1bd5fe865cfac372  8:26  5 users, load averages: 2.06 1.94 1.74 Sat Jan  2 13:26:19 UTC 2027 Sat Jan  2 13:26:19 UTC 2027 exit status 0
- 226-hunks.log 35ec47895edc579a13eed64421b3ecf790f7375ee3c71410997492f008be39d6  8:26  5 users, load averages: 2.06 1.94 1.74 Sat Jan  2 13:26:19 UTC 2027 Sat Jan  2 13:26:19 UTC 2027 exit status 0
- 227-diffs.log c6923a22f9b07d139c025100966f1e29217efc4eea2245fc4083dbeed2cb8656  8:26  5 users, load averages: 2.06 1.94 1.74 Sat Jan  2 13:26:19 UTC 2027 Sat Jan  2 13:26:19 UTC 2027 exit status 0
- 228-commits.log f0fb4e80570ef3ab8673e563d7e563a8e748b92988ba3a15a762bf3e8f96f5e3  8:26  5 users, load averages: 2.06 1.94 1.74 Sat Jan  2 13:26:19 UTC 2027 Sat Jan  2 13:26:19 UTC 2027 exit status 0
- 229-status.log 587166fce33fb6e9c8ea543b09867dfee7adf373a7cc7e173040ca67a65ae2b9  8:26  5 users, load averages: 2.06 1.94 1.74 Sat Jan  2 13:26:19 UTC 2027 Sat Jan  2 13:26:19 UTC 2027 exit status 0
- 230-others.log b1eb5e02111f360651e9681a647bf567d48ee0ac5c7b3e699877e666ccc7553e  8:26  5 users, load averages: 2.06 1.94 1.74 Sat Jan  2 13:26:19 UTC 2027 Sat Jan  2 13:26:19 UTC 2027 exit status 0
- 231-pins.log c771d0bde7a9d27061b889709f06f50c2a018f15ec95dcd66163334f401ee8a7  8:26  5 users, load averages: 2.06 1.94 1.74 Sat Jan  2 13:26:19 UTC 2027 Sat Jan  2 13:26:20 UTC 2027 exit status 0
- 232-review.log 3207ea66886b9ca3d636c4b1291e3d2a61fc503304d08d42d8f18615742e826d  8:26  5 users, load averages: 2.05 1.94 1.74 exit status 0
