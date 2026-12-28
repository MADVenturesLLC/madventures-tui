cd ~ && bash -ec '
# Run once, on the MacBook, in a terminal that is not an agent session, after the filing pull request of C2 of
# DEC-20261228-01 has merged and while no governed session on either build runs. It makes the builder folder of the
# second correction of M6 and changes nothing else; it reads two files of the folder of the first correction and
# changes nothing there; it runs nothing of the first governed build. If it stops after the line MAKING THE FOLDER,
# send the whole output to the drafting assistant before running anything else.
set -u
die() { echo "STOP: $1"; exit 1; }
h256() { shasum -a 256 "$1" | cut -c1-64; }
echo "=== second M6 correction: the builder folder, under DEC-20261228-01 B4 to B6 and DEC-20261213-01 B12 item 2 (bash $BASH_VERSION)"
ME=/Users/michaeldaley; W=$ME/builds/m6-c2; W1=$ME/builds/m6-c1; D=$W/tui; TB=claude/awesome-cray-vqrzbt; BR=build/3b-m6-r1
GH=https://github.com/MADVenturesLLC/madventures-tui.git
B=998bf121e7b83aeca6ed9c84618ccc632760dc82; M0=72ec411b535bde34b141dcfb9c4b79c2dadf63ea
H=cefbef52bdc17b7b10d2292dbf88ae91d7a8922d; HT=6d2acf7a734978b91fa8a0ff761a337b283eab9f; AG=fc65afa33e4b8492a1489e8b46549ffec3bfe5c7
C14="4695d61c447ec64e278909dd4ba78fbc5f96649f ec243635dc7bbb28e57114c97e9abaa650f7277a 5834978e82295eb4cb1359abbaab2b3356ef13ff 36010ac6bb46c16fe07f36d31f30945e8c034a88 095abeb95427c3061763b39537314e3935016c03 bb677d16afcd1a54065af43f17c884f17ddbaa0b 1022986a0cd9035b2c7cbcaff5076116770de9cb fb08c6fce2516fd2a96bf9f15b894fcda1d8bfe9 769e86d3b66e3b939f7036d8c00a53c755448957 71576fb428c0d50fb0ca4b024adcc42c7f91331f 427dc509b48679d90eb2062d1aaaedf2e6336359 d57b543058e29d98a19bec1715e9f0746c29bf34 94ff1145f930a4935bda58277c167b487ca45670 cefbef52bdc17b7b10d2292dbf88ae91d7a8922d"
L2=$ME/builds/codex-governed-2; LX2=409e6f9021cc05cf123157eb569ad4257d38dd945b665b12968f6ccd9a4cd75b
G2=$ME/builds/codex-governed-0.177.4; JX2=f9b71b1aa583ce0044f5b064997068db96696706e1922eff0dd071e25d9e6004; NX2=6d04966587a2a8e4673cb93d1e2ea42c750b272b30abfa03c69e70a32012dd53; NS2=287628112
CH2=$ME/.codex-governed-2; CX2=2066eed52bc2d2269050633e2768117fb2f2b98515fd18badb65e6f07139d1cc
L1=$ME/builds/codex-governed; LX1=2b2735adbe0716568bcd346281113b3a3043da6c9f6f9cac03405f18d35f7c19; G1=$ME/builds/codex-governed-0.167.0
CH1=$ME/.codex-governed; CX1=7c3b7e2a863ec3b423de16251a00d7d41a81bdfa56e1bb56ef88e2ae86ec3a78
RD=$ME/.bun/bin; RB=$RD/bun; RX=35d20dd0263e5c950194434b925454fdfa9ba6e4467da960410fa05b08a7a5b5; RV=744846f844374847c902b5e7fd59b4342a51ef99
FEAT2="multi_agent multi_agent_v2 image_generation goals browser_use browser_use_external browser_use_full_cdp_access in_app_browser skill_mcp_dependency_install tool_suggest in_app_local_automation daemon_auto_start in_app_updates plugins remote_plugin plugin_discovery_prefetch plugin_sharing apps computer_use hooks memories chronicle bedrock_setup_wizard gateway_setup_wizard gcp_setup_wizard tui_workspace defer_async_user_messaging defer_goal_tools hide_model_catalog_in_context model_catalog_lookup pets pets_creation"
ACT=DEC-20261228-01-m6-correction-2.md; P1=builder-prompt-m6-c2-codex-macbook.md; X1=eaa8672753ed31aa081057609d2dc3ce0ee8d19a2219dcdfdb5e9750666eb247
FIL="docs/decisions/DEC-20261228-01-m6-correction-2.md docs/verification/phase-3a-correction-rounds.md"
MAIN="DEC-20261227-01-m7-certification.md:5b373ea43365b1e868f10834c3bc9b7525f8424c36e785fbca27e4d9d6e9f24d DEC-20261216-01-m6-correction-verdict.md:f82b39b2351619f6256e422ec41c2f2508c3f2fcd2dcc2d78637c330264d7e4d DEC-20261215-01-m6-correction.md:8d72b1f10ef8131f5318c08a29dd15dda45c0e9616f8bbe3b152d52fb11c630a DEC-20261215-01-addendum-1-model-refused.md:2039ca7f11259d0f983809848ed2eb969bcbab815033d0c8f005a33a484387a7 DEC-20261214-01-m6-records.md:f2ce021892f8abfb7f547ca18cff495dffe11a6f01e8f69f9c0a7762a8aeb43c DEC-20261213-01-governed-codex-0.177.4.md:b3d16b636e4fa051dc6319cbd92628f64f6f9b746c35acf5f41f40cd3bc0c5df DEC-20261213-01-addendum-1-first-configuration.md:d1cf9e44b2f18f61369d1344245e19eecb8bf515bae815077f04a61aa0e5bfca DEC-20261213-01-addendum-2-probe-findings.md:ee47d33c89192e61e7fffd00a38752873b0074966dcb1f75d767e3788d36d48a DEC-20261210-01-h3-records-and-m6.md:a1798c0902d974acbc2ee67e64e2fbf0a93124588f6beffdd2e2ea5f29564873 DEC-20261210-01-addendum-2-governed-configuration.md:826c527540e7682ce257491ab90579b88cb8240d247f1221b43300a3b278fbbd DEC-20261210-01-addendum-5-model-in-the-configuration.md:6c9f6151dec155ba6d13e017bb078c81a4fc2f66a1723ab55377c439b30ce6e9 DEC-20261201-01-addendum-1-reinstall.md:66388d9a15aa76343266bd9bd37cfb8105935f6a8982ed20863f3c7500804d0f"
TXT="DEC-20261215-01-record-check-2-slice-v4.mjs.txt:b2366a292b34ac789895e41b673ef7f42005d0c5dab08306b600f8b11964c8d3"
XFER="prompt/$P1:$P1:$X1"
LOCAL="pr-title.txt:0dee2309d95c108fb34256470f8d3796030ae4498e27c70d64b292aa932d2bff pr-body.md:c04080466973371a6c94fc3bfde91ada0f15bdb51db874dd5a326ae09434aa16"
PINS="packages/supervisor/src/attestation.ts:0ab3acc0dbe779e66e9de890fbd0dc8614650f43538a6362118f29244aacb952 packages/supervisor/test/attestation.test.ts:770e54450c19d3376e78b1986e3ab5f1d70c1018366d33268e4b89555ce9ad18 packages/supervisor/test/m6-identity.test.ts:ebc3cab913445ed6956b95e2f094b7f919be9cf7a70e76e3218346597e356753 packages/supervisor/test/madv-probes.test.ts:8686ee176ee12bfade2e6a8175aa05b351450e5a15e52dd00c850661e8238a68 packages/supervisor/src/preflight.ts:7021477b7ba80671ef457892af84a69170f4ba36300e60568372b19c595851f5 packages/supervisor/src/build.ts:210ba11211e152c6de15ba6210e3a39a464e1e2166072fa6f697de18b989854f apps/madbridge/test/pty-focus.test.tsx:2faefe54d7c9be2051bce621629203072515263d58bc69b31bd2fe927faedb01 packages/protocol/src/adapter-registry.ts:6d96ef306ae724f0f6a8e2979c1c89388b0a3c9e10ea99f1842be6387bd8c5b4 packages/protocol/src/lifecycle-events.ts:9210012a505848a7379ab7b9cf9d840f33197de58f85b23c359653760479c603 bun.lock:a4456b4e2133404912b477ccf0196e4cfa41aed132f117d5ef85d4a25ce99830"
ACTS="AGENTS.md:0879ede2d3b07e137d1f3d5f75c131285277b44e61f1305d3d0d59da64f1dbca docs/decisions/DEC-20261013-01-task45-execution-authorization.md:fd6d9ad9cc014f2bead775929e3d133583113283b41b669099c18e17eba25d1d docs/decisions/DEC-20261013-03-tests-4-6-ruling.md:249e80e8e76c2168495353128569b63eff7a7d1bd321fc26156b749a4a8a9cf7 docs/decisions/DEC-20261013-05-claude-code-2-1-296.md:314b3fc57e7f6d8ff2ebf281429760a7461729c01d3aa2e0e4465b513795431e docs/decisions/DEC-20261014-02-task45-async-preflight.md:2f84abda77be4e15143a09c47e0b75f0a4693b856937f3a8079e39ff34425927 docs/decisions/DEC-20261015-03-m20-checkpoint-closure.md:e4148fde243d15508513fbf22b58584c519d1d842ca7fefb016d266bf6f08f61 docs/decisions/DEC-20261015-05-phase-3a-process.md:7cecc6c1d08a2a199bc12b1677e77641fd6b9757df2f17351602e58bebd19e43 docs/decisions/DEC-20261016-02-task46-correction.md:863f0b7bff5e7cc662bfc43084120d6fff39af07daa3117521bc85f887b8d3c9 docs/decisions/DEC-20261020-01-phase-3a-order-and-records.md:e5299202a83ad37e11fd619231422b41fc43779308531b62ae6a5cf06ee3c6b7 docs/decisions/DEC-20261023-01-standing-build-rules.md:bafa95f9835c0d14d633ec882234b247ac3ff6841452a28d20332520f41a7ac5 docs/decisions/DEC-20261024-01-separation-pin-rule.md:fa0d114dbe3a37db38a7538e9a5c33da42755a47250d7ae4069233043c6ac85e docs/decisions/DEC-20261027-01-m22-execution-authorization.md:86f1374492a833ce87ebdf81293c59e8805c547d8bc29e1aa682b17a769bcd8b docs/decisions/DEC-20261028-01-m22-checkpoint-closure.md:6f8f705fb9ea998a4029a240560c40cafb57ebe569494c53fee52d0d82db7c04 docs/decisions/DEC-20261031-01-agents-merge-rule.md:ec9a92c73db9aeaf5264f64b4446904df62fce147ae7bfafcc829aeab15b8bdd docs/decisions/DEC-20261102-02-hardening-builds.md:04342fa77200737b676e51c6523b9813665b3303150309025be40178d9699550 docs/decisions/DEC-20261104-02-hardening-f-and-task58.md:011fb63332bd6c85bec4f9a9ec8a52e6805230dda690519a7406afcd371528c5 docs/decisions/DEC-20261108-01-phase-3b-approval.md:319ba65b340696d66a655e21f648fed742a9c38bcbb1d876776abc27a27a9738 docs/decisions/DEC-20261108-02-phase-3b-builder-qualification.md:38ec4066f5c9487547befc81e00b80b69126d9140f1e66c0a8dcb35e5fe815ef docs/decisions/DEC-20261108-03-phase-3b-h1.md:10cdc674ce746568c963aa2c5c34c95a69d9960ea469438b044bfb5fe4b9e9de docs/decisions/DEC-20261108-03-addendum-2-codex-harness.md:e04b54065b0f0bb465b2d14e14a39f3b31f9cb34a874f6f8210a7d7e74a8c1c1 docs/decisions/DEC-20261108-03-addendum-3-image-tool.md:f2a0ef1063379902935760d9517b68d532cabf6e24699cdebb789681f78ce15e docs/decisions/DEC-20261108-03-addendum-4-sandbox-halt.md:e817470aea6be2c176d4ae75856fd793ef982bd28c9eb793df9c9038a5c1dfbc docs/decisions/DEC-20261108-03-addendum-5-own-work.md:e86e94a62c7067e4656114afe1713c1478814ffe446d1ffcc8b788accfc3ff3d docs/decisions/DEC-20261108-03-addendum-6-names-in-text.md:24cef0ed5c968aa80ada586e473526d0f4f0b1de1331eba1d5a35051b1254ac9 docs/decisions/DEC-20261108-03-addendum-9-first-verdict.md:2381ba7b2b3778d4548b64120fe8198e3076e3c25fe28ce64965bf1c8fb902a0 docs/decisions/DEC-20261108-03-addendum-10-second-verdict.md:d90d48718bc4ea6056af6f011f797a78eddcfd14e7111f15f823085c4388bca0 docs/decisions/DEC-20261108-03-addendum-11-governed-build.md:e2d28cbd12485e9025c928403eb7beead9552ee378b023ddf5bc9e18febe00df docs/decisions/DEC-20261108-04-phase-3b-standing-commission.md:d373235e424bd7fbe4c1c5b1c5f4954eb1b02165db4e1365d9cfa1533aa93b29 docs/decisions/DEC-20261108-04-addendum-1-corrections.md:90e2f541fd0a232390ca0554067a2de8b37f15c933016eafe40ebde2cd2eff17 docs/decisions/DEC-20261112-01-h1-records-and-merge.md:bc32595bc609e22fdff2712b3fb6e4744840e5f1330a38d3955ce684ea7bea49 docs/decisions/DEC-20261112-02-model-record.md:3151cb9e178e918f0c07f5a4eb9931fa9d529debedf0ad4d91f5999844883da7 docs/decisions/DEC-20261112-03-addendum-2-gate-repeat.md:829248f1e2557ddbcfd33d6456f7056bfce73a008791cb88caa9660a5d979d29 docs/decisions/DEC-20261113-01-h2-records-and-merge.md:41e27eafc24a2eef238c080d1374b90fbe22d609f4ef5cbb66e07cccb5b347a5 docs/decisions/DEC-20261114-01-madv-surface-release.md:6bffc2c18927b90f4b5042f312947e5d39853ca53404a58a51b4602eb45652b8 docs/decisions/DEC-20261115-02-phase-3b-m0.md:5d8bd4a446d8b3120bddbc34dc11a5fdf83e3a07d9efcd04fbd7b8efdad8d22b docs/decisions/DEC-20261115-02-addendum-3-phase-1-record-check.md:24f76dbb631d6058e81ccff93d3c9fecb11521b5a876c687ec0da1ee0f9e0a23 docs/decisions/DEC-20261123-01-madv-surface-admission-records-and-m1.md:e0f08199567641f47eba567ac0653bfc8f1ed9315b3ddfca8074d535b294cb8e docs/decisions/DEC-20261123-01-addendum-1-environment-values-in-logs.md:5cd930a3f2dbb8f3a85c63cfba5ed95f8088418ee132e89872d57e63fad75666 docs/decisions/DEC-20261123-01-addendum-3-first-verdict.md:b7ff8171407289c4b4db9be9c76dfa049fdd8b0fe4f80076613f9aa6b48e43f7 docs/decisions/DEC-20261125-01-m1-records-and-m2.md:3a6259589ad33fd82f207560ca81b138516b4ce967e38523ec592b35c4cce3ac docs/decisions/DEC-20261127-01-m2-records-and-m3.md:78e2bed03efd2e466a224f4186971d06c51e7fb85e0b22f0db0e639cd99a4d97 docs/decisions/DEC-20261129-01-m3-records-and-m4.md:c5da9b23faed303ae523e7d8e5ddd9132476c9d2488f359bc6a33247fa68f8c4 docs/decisions/DEC-20261201-01-m4-records-and-h3.md:80b79a44aaf9932b9d412e0ea1a6610fb00ea61a7943a5532c5eacc9331c66b4 docs/decisions/PLAN-OPEN-2-environment-allowlists.md:b60676aa47b216c36d9080c884650943cdac93dd12109d2864ebcf0eb6887d8c docs/superpowers/plans/2026-09-19-phase-3b-live-tui-integration.md:a48bf5457bf17cf5d554e541c5bb3609efacf6ad170ad6e56950b829a4269ccc docs/superpowers/plans/2026-08-12-phase-3a-runtime-foundation.md:400ae9b9b3bb83cf63a6432f04a11cfd6142e9530bdc80d36a941f7ec85e08e2 docs/superpowers/specs/2026-09-19-phase-3b-live-tui-integration-design.md:da8f4c8c35f617898368b340d710188686c9dc9faf2b23c4a6b284c1bb4d93fc docs/superpowers/specs/2026-08-12-phase-3a-runtime-foundation-design.md:472f3179c20f7f41c0e3feb5a65842bf3774cf6df01e8684a3ea86dcd811bce0 docs/verification/phase-3b-m6-correction-build-log.md:d95b96cb5d3952f9de058908a2dd13f88037206a4ae2014c0ef0bc70768ea3dc"
test -z "${CLAUDECODE:-}${CODEX_SANDBOX:-}${CODEX_SANDBOX_NETWORK_DISABLED:-}${CODEX_MANAGED_BY_NPM:-}${CODEX_MANAGED_PACKAGE_ROOT:-}${CODEX_THREAD_ID:-}" || die "run this in a plain terminal, not inside an agent session"
test "$(uname -sm)" = "Darwin arm64" || die "run this on the MacBook"
test "$HOME" = "$ME" || die "the home folder is not $ME"
for t in git jq shasum pbcopy pbpaste pgrep lsof readlink find awk sort; do command -v $t >/dev/null || die "$t not found"; done
case "$X1" in *[!0-9a-f]*) die "the SHA-256 of the signed prompt in this command is not set";; esac
test ${#X1} = 64 && test "$X1" != 0000000000000000000000000000000000000000000000000000000000000000 || die "the SHA-256 of the signed prompt in this command is not set"
test "$(echo $FEAT2 | wc -w | tr -d " ")" = 32 && test "$(echo $C14 | wc -w | tr -d " ")" = 14 && test "$(echo $FIL | wc -w | tr -d " ")" = 2 || die "a list in this command is not of its length"
test "$(echo $MAIN | wc -w | tr -d " ")" = 12 && test "$(echo $TXT | wc -w | tr -d " ")" = 1 && test "$(echo $XFER | wc -w | tr -d " ")" = 1 && test "$(echo $LOCAL | wc -w | tr -d " ")" = 2 && test "$(echo $PINS | wc -w | tr -d " ")" = 10 && test "$(echo $ACTS | wc -w | tr -d " ")" = 49 || die "a list of hashes in this command is not of its length"
test ! -e "$W" && test ! -L "$W" || die "ALREADY EXISTS: $W; nothing was changed; send this output to the drafting assistant"
for t in $LOCAL; do f=$W1/pr/${t%%:*}; test -f "$f" && test ! -L "$f" && test "$(h256 "$f")" = "${t##*:}" || die "$f is missing, is a link or is not ${t##*:}: the title and body of pull request 264 as the first correction left them (DEC-20261228-01 B4 item 4); nothing was changed; send this output to the drafting assistant"; done
A="madv-"; A="/Users/michaeldaley/${A}harness"
BUSY=""; for p in $(lsof -a -d cwd -u "$(id -u)" -Fpn 2>/dev/null | awk -v a="$A" "/^p/{p=substr(\$0,2)} /^n/{d=substr(\$0,2); if (d==a || index(d, a \"/\")==1 || index(d, a \"-\")==1) print p}"); do c=$(ps -o ucomm= -p "$p" 2>/dev/null | tr -d " "); case "$c" in ""|zsh|-zsh|bash|-bash|sh|-sh|fish|-fish|login) ;; *) BUSY="$BUSY $c";; esac; done
NC=$(echo $BUSY | wc -w | tr -d " ")
NP=$(pgrep -f "$A" | wc -l | tr -d " ")
echo "programs working in them, idle shells not counted: $NC$BUSY; naming them: $NP"
test "$NC" = 0 && test "$NP" = 0 || die "stop what works in or names the madv-harness folders first"
HNM="her"; HNM="${HNM}mes"; HP="[${HNM:0:1}]${HNM:1}"
NH=$(ps -axo command= | grep -i -e "$HP" | grep -v -e chrome-devtools-mcp | wc -l | tr -d " ")
echo "processes naming $HNM, counts only: $NH, recorded; this command uses no decivantiq credential and does not stop for it (DEC-20261129-01 B14; DEC-20261228-01 B8)"
echo "=== the second governed build of DEC-20261213-01 B1 to B4, with the harness of its Addendum 2 B1 (DEC-20261228-01 B6)"
P2="codex-governed-"; P2="$ME/builds/${P2}0.177.4/node_modules/@openai/codex(-darwin-arm64/vendor/|/bin/codex[.]js)"
ND2=$(pgrep -f "$CH2/packages/" | wc -l | tr -d " "); N2=$(pgrep -f "$P2" | wc -l | tr -d " ")
test "$ND2" = 0 && test "$N2" = 0 || die "a background server or updater of $CH2, or a process of the second build, runs ($ND2, $N2): quit every governed session first"
X2=$G2/node_modules/@openai/codex-darwin-arm64/vendor/aarch64-apple-darwin/bin/codex
test -f "$L2" && test -f "$CH2/config.toml" && test -f "$X2" || die "the second launcher, configuration or executable is missing"
test "$(h256 "$L2")" = "$LX2" || die "the second launcher is not $LX2 of DEC-20261213-01 B4"
test "$(h256 "$G2/node_modules/@openai/codex/bin/codex.js")" = "$JX2" || die "the second codex.js is not $JX2 of DEC-20261213-01 A3"
test "$(h256 "$X2")" = "$NX2" && test "$(wc -c < "$X2" | tr -d " ")" = "$NS2" || die "the second executable is not $NX2 of $NS2 bytes"
test "$(h256 "$CH2/config.toml")" = "$CX2" || die "the second governed configuration is not $CX2 of DEC-20261213-01 B2"
V=$("$L2" --version 2>&1 | tail -1); echo "second launcher: $V"; test "$V" = "codex-cli 0.177.4" || die "the second launcher stopped or is not codex-cli 0.177.4"
LS=$("$L2" login status 2>&1 | tail -1)
case "$LS" in *ChatGPT*) echo "second governed sign-in: ChatGPT";; *) die "the second governed Codex is not signed in with ChatGPT (DEC-20261213-01 B5)";; esac
FL=$(mktemp) || die "cannot make a temporary file"
env -i HOME="$HOME" PATH="$PATH" CODEX_HOME="$CH2" "$G2/node_modules/.bin/codex" features list > "$FL" 2>/dev/null || { rm -f "$FL"; die "features list of the second build failed"; }
for f in $FEAT2; do test "$(grep -c -E "^$f +[a-z ]+ +false *$" "$FL")" = 1 || { rm -f "$FL"; die "the feature $f is not false (DEC-20261213-01 B3)"; }; done; rm -f "$FL"
test "$(h256 "$CH2/config.toml")" = "$CX2" || die "the second governed configuration changed while this command ran: it is not $CX2"
ND2=$(pgrep -f "$CH2/packages/" | wc -l | tr -d " "); N2=$(pgrep -f "$P2" | wc -l | tr -d " "); test "$ND2" = 0 && test "$N2" = 0 || die "a background server or updater of $CH2, or a process of the second build, runs ($ND2, $N2)"
echo "second build 0.177.4: launcher $LX2, codex.js $JX2, executable $NX2 of $NS2 bytes, configuration $CX2 before and after, the 32 features of FEAT2 false, no background server, no process"
echo "=== the first governed build, unchanged and not run (DEC-20261228-01 B5 item 2)"
N1=$(pgrep -f "$G1/" | wc -l | tr -d " "); ND1=$(pgrep -f "$CH1/packages/" | wc -l | tr -d " ")
test "$N1" = 0 && test "$ND1" = 0 || die "a process of the first governed build or of $CH1 runs ($N1, $ND1)"
test "$(h256 "$L1")" = "$LX1" && test "$(h256 "$CH1/config.toml")" = "$CX1" || die "the first launcher or configuration is not $LX1, $CX1 of DEC-20261213-01 Addendum 1 B1"
echo "first build: launcher $LX1, configuration $CX1, no process, not run"
echo "=== the session records of both builds"
n=0; r=0; for SD in "$CH1/sessions" "$CH1/archived_sessions" "$CH2/sessions" "$CH2/archived_sessions"; do if [ -d "$SD" ]; then for f in $(find "$SD" -type f -name "rollout-*.jsonl" | LC_ALL=C sort); do r=$((r+1)); c=$(jq -r --arg w "$W" "select(.type==\"session_meta\" or .type==\"turn_context\") | (.payload.cwd // empty) | select(. == \$w or startswith(\$w + \"/\"))" "$f" 2>/dev/null) || die "a session record cannot be read: $f"; test -z "$c" || n=$((n+1)); done; fi; done
test "$n" = 0 || die "$n session record(s) under $CH1 or $CH2 already name $W (DEC-20261228-01 B7)"
echo "session records read: $r; none names $W"
test "$(h256 "$RB")" = "$RX" && test "$("$RB" --version)" = 1.4.2 && test "$("$RB" -e "process.stdout.write(Bun.revision)")" = "$RV" || die "the Bun runtime is not 1.4.2 $RV $RX"
test -L "$RD/bunx" && test "$(readlink "$RD/bunx")" = bun && test "$(cd "$RD" && shasum -a 256 bunx | cut -c1-64)" = "$RX" || die "$RD/bunx is not the link to bun of DEC-20261210-01 B9 item 5"
echo "Bun 1.4.2 $RV $RX, bunx a link to bun; macOS $(sw_vers -productVersion) build $(sw_vers -buildVersion); node $(node --version 2>/dev/null); load: $(uptime | sed "s/.*load averages*: //")"
echo "=== project layers of Codex configuration above the folder (DEC-20261213-01 B12 item 2, as DEC-20261215-01 B5 item 8 reads it, which DEC-20261228-01 B5 item 2 applies)"
for P in "$ME/builds" "$ME" "${ME%/*}" /; do Q=${P%/}
  test ! -e "$Q/.git" && test ! -L "$Q/.git" || die "$P holds .git, which would make it the project root of a session in $W"
  if [ "$P" != "$ME" ]; then for x in .codex .agents; do test ! -e "$Q/$x" && test ! -L "$Q/$x" || die "$P holds $x, a project layer of Codex configuration"; done; fi
done
if [ -e "$ME/.agents" ] || [ -L "$ME/.agents" ]; then HA=present; else HA=absent; fi
echo "no .git above $W; no .codex or .agents in $ME/builds, ${ME%/*} or /; $ME/.agents: $HA, recorded; $ME/.codex is the folder of the everyday Codex, not looked into"
echo "=== MAKING THE FOLDER"
CHG=1
onexit() { rc=$?; if [ $rc -ne 0 ] && [ $CHG = 1 ]; then echo "STOPPED AFTER MAKING PART OF $W: send this whole output to the drafting assistant before running anything else"; fi; }
trap onexit EXIT
mkdir -p "$W/logs" "$W/pr" "$W/prompt" "$W/m6"; chmod 700 "$W"
git clone -q "$GH" "$D"
cd "$D"
case "$(git remote get-url origin)" in https://*) ;; *) die "origin is not https";; esac
git config user.name daley40-lab
git config user.email 293512385+daley40-lab@users.noreply.github.com
test -z "$(git config --local --get-regexp "^credential" || true)" || die "the clone has a credential helper in its own configuration"
git fetch -q origin main "$BR:refs/remotes/origin/$BR" "$TB:refs/remotes/origin/$TB" || die "cannot fetch main, $BR and $TB from GitHub"
RH=$(git ls-remote --heads origin "refs/heads/$BR" | cut -c1-40) || die "cannot list the branches of origin"
test "$RH" = "$H" && test "$(git rev-parse "origin/$BR")" = "$H" || die "$BR on GitHub is not $H, the head of the first correction (DEC-20261228-01 B4 item 1)"
git switch -q -c "$BR" --track "origin/$BR"
test "$(git rev-parse HEAD)" = "$H" && test "$(git branch --show-current)" = "$BR" && test "$(git rev-parse "HEAD^{tree}")" = "$HT" || die "HEAD is not $H with tree $HT on $BR"
test "$(git rev-list --reverse "$B..HEAD" | tr "\n" " " | sed "s/ $//")" = "$C14" && test "$(git rev-list --merges --count "$B..HEAD")" = 0 || die "$H is not the ten commits of M6 and the four of its first correction on $B"
test -z "$(git status --porcelain --untracked-files=all --ignored)" && test -z "$(git stash list)" || die "the clone is not clean"
test ! -e docs/verification/phase-3b-m6-correction-2-build-log.md || die "the starting head already has the build log of this correction"
for pair in $PINS $ACTS; do p=${pair%%:*}; test "$(git show "HEAD:$p" 2>/dev/null | shasum -a 256 | cut -c1-64)" = "${pair##*:}" || die "$p at $H is not ${pair##*:}"; done
echo "$BR at $H, tree $HT, the ten commits of M6 and the four of its first correction, clean; the $(echo $PINS | wc -w | tr -d " ") pinned files and the $(echo $ACTS | wc -w | tr -d " ") authority files of the builder prompt match at $H"
echo "=== main, after the filing of C2 of DEC-20261228-01"
MT=$(git rev-parse origin/main)
git merge-base --is-ancestor "$B" "$MT" && git merge-base --is-ancestor "$M0" "$MT" || die "main $MT does not hold $B and $M0"
test -n "$(git rev-parse -q --verify "$MT^2" || true)" || die "main $MT is not a merge"
test "$(git diff --name-only "$MT^1" "$MT" | LC_ALL=C sort | tr "\n" " " | sed "s/ $//")" = "$(echo $FIL | tr " " "\n" | LC_ALL=C sort | tr "\n" " " | sed "s/ $//")" || die "main $MT is not the merge of the filing of C2: it changes other paths than the two it files"
for t in $MAIN; do nm=${t%%:*}; git show "$MT:docs/decisions/$nm" > "$W/prompt/$nm" 2>/dev/null || die "docs/decisions/$nm is not on main"; test "$(h256 "$W/prompt/$nm")" = "${t##*:}" || die "docs/decisions/$nm at main is not ${t##*:}"; echo "$nm: ${t##*:}"; done
for t in $TXT; do nm=${t%%:*}; test "$(git show "$MT:docs/decisions/$nm" 2>/dev/null | shasum -a 256 | cut -c1-64)" = "${t##*:}" || die "docs/decisions/$nm at main is not ${t##*:} (DEC-20261228-01 A7 item 1)"; echo "$nm: ${t##*:}, filed, not copied"; done
git show "$MT:docs/decisions/$ACT" > "$W/prompt/$ACT" 2>/dev/null || die "the act is not on main"
TC=$(git log -1 --format=%H "origin/$TB" -- "transfer/$ACT"); test -n "$TC" || die "transfer/$ACT is not on $TB"
git cat-file -e "$TC:transfer/$ACT" 2>/dev/null || die "transfer/$ACT was deleted at $TC"
test "$(git show "$TC:transfer/$ACT" | shasum -a 256 | cut -c1-64)" = "$(h256 "$W/prompt/$ACT")" || die "the act at main differs from transfer/$ACT at $TC"
grep -q "^Actor-Id: founder$" "$W/prompt/$ACT" && ! grep -q -e "^DRAFT-NOT-SIGNED" -e "DRAFT FOR SIGNATURE" -e "^Not signed" "$W/prompt/$ACT" || die "the act at main is not signed or still reads as a draft"
XA=$(h256 "$W/prompt/$ACT")
echo "main $MT; $ACT at main equals transfer/$ACT at $TC; ITS SHA-256 IS $XA: compare it with the act you signed"
echo "=== project layers of Codex configuration in the folder and the clone (DEC-20261213-01 B12 item 2, as DEC-20261215-01 B5 item 8 reads it, which DEC-20261228-01 B5 item 2 applies)"
FD=$(find "$W" -path "$D/.git" -prune -o \( -name .codex -o -name .agents \) -print)
test "$FD" = "$D/.agents" || die "the folder or the clone holds a project layer of Codex configuration: $(echo $FD)"
test "$(git rev-parse HEAD:.agents)" = "$AG" && test -z "$(git status --porcelain --ignored -- .agents)" || die "tui/.agents is not the folder of the repository at $H"
test ! -e "$W/.git" || die "$W holds .git"
echo "no .codex in $W or the clone; the one .agents is $D/.agents, the repository own folder $AG at $H, outside the folder the session starts in"
echo "=== the signed prompt from the transfer branch, and the title and body of pull request 264 from $W1/pr (DEC-20261228-01 B4 item 4)"
for t in $XFER; do dst=${t%%:*}; r=${t#*:}; src=${r%%:*}; x=${r##*:}
  TC=$(git log -1 --format=%H "origin/$TB" -- "transfer/$src"); test -n "$TC" || die "transfer/$src is not on $TB"
  git cat-file -e "$TC:transfer/$src" 2>/dev/null || die "transfer/$src was deleted at $TC"
  git show "$TC:transfer/$src" > "$W/$dst"; test "$(h256 "$W/$dst")" = "$x" || die "$dst, from transfer/$src at $TC, is not $x"
  echo "$dst from $TC: $x"; done
for t in $LOCAL; do nm=${t%%:*}; cp "$W1/pr/$nm" "$W/m6/$nm"; test "$(h256 "$W/m6/$nm")" = "${t##*:}" || die "m6/$nm, copied from $W1/pr, is not ${t##*:}"; echo "m6/$nm from $W1/pr: ${t##*:}"; done
(cd "$W/prompt" && shasum -a 256 "$ACT" $(for t in $MAIN; do echo ${t%%:*}; done) "$P1" > SHA256.txt)
(cd "$W/m6" && shasum -a 256 pr-title.txt pr-body.md > SHA256.txt)
chmod 444 "$W/prompt"/* "$W/m6"/*; chmod 555 "$W/prompt" "$W/m6"
(cd "$W/prompt" && shasum -a 256 -c --status SHA256.txt) && test "$(grep -c "" "$W/prompt/SHA256.txt")" = 14 && test "$(ls -A "$W/prompt" | wc -l | tr -d " ")" = 15 || die "prompt/SHA256.txt does not pass"
(cd "$W/m6" && shasum -a 256 -c --status SHA256.txt) && test "$(grep -c "" "$W/m6/SHA256.txt")" = 2 && test "$(ls -A "$W/m6" | wc -l | tr -d " ")" = 3 || die "m6/SHA256.txt does not pass"
test -z "$(ls -A "$W/logs")" && test -z "$(ls -A "$W/pr")" || die "logs or pr not empty"
test "$(ls -A "$W" | LC_ALL=C sort | tr "\n" " ")" = "logs m6 pr prompt tui " || die "$W holds more than logs, m6, pr, prompt and tui"
pbcopy < "$W/prompt/$P1"
test "$(pbpaste | shasum -a 256 | cut -c1-64)" = "$X1" || die "clipboard differs from the prompt"
CHG=0
echo "SETUP OK: $D on $(git branch --show-current) at $(git rev-parse HEAD) as $(git config user.name); main $MT; act $XA; prompt SHA256.txt $(h256 "$W/prompt/SHA256.txt"); m6 SHA256.txt $(h256 "$W/m6/SHA256.txt"); builder prompt COPIED"
echo "NEXT: cd $W && $L2 -s workspace-write -a on-request"
echo "If a prompt appears when the session first starts, such as a prompt to trust the folder or a notice of a model, choose the option that saves nothing; if every option saves something, quit and send what it said to the drafting assistant."
echo "Type /mcp and confirm it lists no MCP server. Use no other slash command, none that writes the configuration: not /model, /experimental, /theme, /personality, /fast or /permissions. Then paste the prompt as your first message."
echo "Answer each approval request with the option that approves that one command once. Never choose an option that approves for the session, remembers a choice, lets later commands or files run without asking, grants more permissions or full access, or saves a default: the record check stops on a turn whose permissions change (DEC-20261215-01 B7 item 1, which DEC-20261228-01 B6 applies), and only a new act can then correct it."
echo "Keep the session open through every halt and answer each halt in it: the second launcher cannot resume a session (DEC-20261228-01 B7). If Codex refuses the model gpt-6.3-astra or shows a model picker, choose nothing, quit, and send what it said to the drafting assistant (B6 item 3)."
' || echo STOPPED
