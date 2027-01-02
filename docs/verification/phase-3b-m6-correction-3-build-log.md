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
