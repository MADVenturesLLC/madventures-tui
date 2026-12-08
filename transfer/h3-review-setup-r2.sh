cd ~ && bash -ec '
set -u
die() { echo "STOP: $1"; exit 1; }
h256() { shasum -a 256 "$1" | cut -c1-64; }
hex64() { case "$1" in ""|*[!0-9a-f]*) return 1;; esac; test ${#1} -eq 64; }
lsa() { LC_ALL=C ls -A "$1" | grep -vx -e .DS_Store || true; }
nof() { test -z "$(find "$1" -mindepth 1 ! -type f ! -type d | head -n 1)"; }
cpx() { cp -R "$1" "$2" && find "$2" -name .DS_Store -type f -exec rm -f {} +; }
nrm() { perl -0777 -pe "s/\r//g; s/\s+\z//" "$1"; }
echo "=== H3 Tier-2 review at the second head (DEC-20261201-01 B20 item 2 and B31; Addendum 1 B7): the review folder of the second Tier-2 review of pull request 262 (bash $BASH_VERSION)"
RP=review-prompt-h3-antigravity-r2.md; XRP=5886a0c372e766721f8ef58d7101defdbacabab841b25608e9cfcebcbd13e967
R=MADVenturesLLC/madventures-tui; G="env -u GH_TOKEN -u GITHUB_TOKEN gh"; N=262; BR=build/3b-h3-r1; TB=claude/awesome-cray-vqrzbt
D=/Users/michaeldaley/builds/review-h3-r2; RPT=/Users/michaeldaley/builds/review-h3-r2.md; KF=/Users/michaeldaley/.secrets/minimax-mplan.key
W=/Users/michaeldaley/builds/h3-r1; E5S=/Users/michaeldaley/builds/h3-record-check/check-20261208T121948Z; E6S=/Users/michaeldaley/builds/h3-founder-break/run-20261208T121948Z; B30M=/Users/michaeldaley/builds/h3-b30-macbook-890785
UH=michaeldaley@michaeldaley-z890-pro-rs-wifi-white; UB=/home/michaeldaley/builds/h3-b30-ubuntu-890785
H=890785108109294fb51302f39e736abdea27eb21; H1=65883f2f137efc7eff2ea47bc0cee27975216d80; B=af3099e187e8f87b9e751eade18f8641fd5ffd3c; BP=cc5452c637f212931b3c369e738069fab73f13d5; TBC=e0e984002a0e2d5f585a590c62b2837b8ceaffef; V1C=cb1f2cfde1465bd967a4005cda6d99ee5f41094a; A1C=b212e4a6eba993a72a3b94ec523861efb6c2bff8
C15="19c35fb4b0d98184f00aba3423e066f78e8b72a9 47d49a1cfcdd7d4412543b2b0125518b92f0aeaa 4bd0a0ccea0efaa39f96c111ba6f9e53d61e2382 e7b04c1d338d388e9c24820314a39227f33e4dfa fcca244bbe330dbc2e9b669fb51ca6291dfef08e 00e60f5bb4554f9b116e80c78fa138bd707247fc 2f9f2db8683771cc8e1ae6add24f4565a5454f04 ff36fe9577744f3639326566a487ea389dd00309 f257369bb25dac654892b9bcac8ce26e5f507ca2 d81ed2eba02140a012fb7598b1e7a8cf3f223200 65883f2f137efc7eff2ea47bc0cee27975216d80 b6cf05934c09340159c6f84ccb426d0986b1c384 20561e8031e7e5ca05debed7303783b30c6a03cd 40e73d58b0f563404f121350e070e00c248015cc 890785108109294fb51302f39e736abdea27eb21"
XPD=37825a2628edb1e07f69d022d2c0860079f70de8cebd0373a8200766d5c2d7da; XPB=54aae7cb660c7739594386374a153f9d42ce78176ab08c573a70369b97441a62; XPT=18578a8f7574fb2e534a52863e7add0d486036f81bd29388f1962ea9275e9ea5
XR=e0c43dfe634f00bc38f7678a3fe1ff7e81856d7d56b2292c6d8e2f624cf3913a; XR1=ff08c014c4b6735fde4315413c177a4e83592d9c890ce7562e75a73d473fe44d; HR1=29fe3a207676fd4846779ddc8fe28630e425eeba16cb81cad350af688c5391eb; XPS=f86cbec075613723904dc5c351d8eacbe149d73288c2cc60d6bd12cfd5d9047e
XFE=ff933a4b63bf64e02c179fcd105a3255bb6324b824705dcad3a8f174b88144d3; XFL=72555b4450c07b7f99dad5024e86ae927d04a92a6e122dea0019470362d75d49
XLI=c68e7527aa7cadd41be4d59843fc8807e16bf5417285b349c3f0e4ac20276f1f; LL=717-final-verification.log; XLL=7145b58327c21eab2653febea8b82e662a2c150ed898538bac8a08468db28115; XE=8e672107afce276d40cfd0c2efa71021e8e7261c632b135afc034b0367a46d62
LGX="536|557|571|580|588|596|606|613|619|625|631|637|643|649|656|671|705"
XE3=f5bf918a0fb26bd32e7576b0c7b3f64ef73805fdc7e2e2fdefcbaed7377969f8; XE4=a0bd5469bcd7c841a6b57e610b0a243a65ecf8cef45b8474c8b0ffaa6e830f1d
XM5=2d04887cb1f448e425b2508a1696f7f937d85808ce02d514d1c3f29fb847a5c1; XCK=fbbf3da77ab2106076758de56e6beb10e7cc10122120ff200fce07ab3a9f1093; XB4T=66ff7daa71e9d78d55ba5f2ff83a0d89ce94ecb3e9bad72c7ff609103e093a0f
XST=80700c44c33449427c55c2bb794c24bbb260b133fea504c279619a8acaddf746; MREC=rollout-2026-12-07T18-07-37-01a252c3-4121-7c93-9082-49267cc7dba1.jsonl
XM6=3c7a977cef618fa7e7cd94cbc275048a88ff41d8f0d43b051ea0890bdf30a9f6; XBR=316671f18284fbe0ba174350bf01e9490d9702e86adbdcaf0289d360af442d2f
XE7=51f56766941e53fbdad46b7b77a1966651692bbbf63b4801c7c9b905b2f41c58; E7P="transfer/h3/delivery transfer/h3/founder-delivery transfer/h3/founder-delivery-2 transfer/h3/halt-1"; NE7=110
CRJ=147458142166; CRL="##[error]unresolved threads present (4); resolve before approval"
CMX="7333000444 github-actions[bot];7335707659 decivantiq;7498689011 decivantiq"; RVX="6145199039 copilot-pull-request-reviewer[bot] COMMENTED $H1"; RCX="4765109171 4765109238 4765109315 4765109352"; NOTE2=7498689011
CPF="
copilot-review-6145199039.md d493d84500ba08d81c8c064948df9e106b81908575c13b4c69687e9204332023
copilot-comment-4765109171.md fa9bf67cf5ed7e39608012729e77f0bbf2cd232f86d75ee632d36e84bab964e5
copilot-comment-4765109238.md 39dafbf52b19f33a48887a12149a2e9a228f88cfbb849d128449bcf386dca2db
copilot-comment-4765109315.md 12795d531056520810ff13a73c4cd78bf6b4446c8a5f8f657ed138153aff9ffc
copilot-comment-4765109352.md ca6a355533884e742e9d703a0314136c8a9e90785d3138ed86c21a975b406a87
"
PRL="h3-halt-1-report.md h3-report-1.md h3-report.md pr-body.md pr-title.txt "
BPL="DEC-20261201-01-addendum-1-reinstall.md SHA256.txt builder-prompt-h3-codex-macbook.md builder-prompt-h3-s2-codex-macbook.md resume-h3-1-cleanup-wait.md "
FSL="evidence-SHA256.txt logs-index.txt "
EVL="SHA256.txt corrected-2 "
EVC="founder-close.json pty-refusal.json rejection-founder.json rejection-interrupt.json "
B30L="001-install.log 002-tsc.log 003-bare-bun-test.log "
E5L="MANIFEST.sha256 b4-count.mjs b4.txt check.txt h2-record-check.mjs main-record selftest-records selftest.txt "
E6P="1a.patch 1b.patch 4.1.patch 4.2.patch 4.3.patch 4.4.patch 4.5.patch "
E6D="1a 1b 4.1 4.2 4.3 4.4 4.5 install.log "
E6F="break.diff broken-test.log restore.txt restored-test.log waits.log "
E6O="1a 1b 4.1 4.2 4.3 4.4 4.5"
CIX="Analyze (actions);Analyze (javascript-typescript);Analyze (python);CodeQL;Verify;Verify (macOS);attribution-shape;code-review;fork-pr-notice;tui-chaos (macOS);tui-chaos (ubuntu-24.04);validate-code-review;"
MAINT="
decisions DEC-20261201-01-m4-records-and-h3.md 80b79a44aaf9932b9d412e0ea1a6610fb00ea61a7943a5532c5eacc9331c66b4
decisions DEC-20261129-01-m3-records-and-m4.md c5da9b23faed303ae523e7d8e5ddd9132476c9d2488f359bc6a33247fa68f8c4
verification phase-3b-m4-build-log.md c50bc6ae33f36a86b0dfefb0942a815a3befc29466414df3cd57c6710b73af24
verification phase-3b-m4-evidence.md ddfb4426ab3e99ed68e1fa59f8e25df54c6d94138fcd79e33c430fefe241249f
decisions DEC-20261127-01-m2-records-and-m3.md 78e2bed03efd2e466a224f4186971d06c51e7fb85e0b22f0db0e639cd99a4d97
decisions DEC-20261125-01-m1-records-and-m2.md 3a6259589ad33fd82f207560ca81b138516b4ce967e38523ec592b35c4cce3ac
decisions DEC-20261123-01-madv-surface-admission-records-and-m1.md e0f08199567641f47eba567ac0653bfc8f1ed9315b3ddfca8074d535b294cb8e
decisions DEC-20261123-01-addendum-1-environment-values-in-logs.md 5cd930a3f2dbb8f3a85c63cfba5ed95f8088418ee132e89872d57e63fad75666
decisions DEC-20261123-01-addendum-3-first-verdict.md b7ff8171407289c4b4db9be9c76dfa049fdd8b0fe4f80076613f9aa6b48e43f7
decisions DEC-20261108-04-phase-3b-standing-commission.md d373235e424bd7fbe4c1c5b1c5f4954eb1b02165db4e1365d9cfa1533aa93b29
decisions DEC-20261108-04-addendum-1-corrections.md 90e2f541fd0a232390ca0554067a2de8b37f15c933016eafe40ebde2cd2eff17
decisions DEC-20261015-05-phase-3a-process.md 7cecc6c1d08a2a199bc12b1677e77641fd6b9757df2f17351602e58bebd19e43
decisions DEC-20261108-01-phase-3b-approval.md 319ba65b340696d66a655e21f648fed742a9c38bcbb1d876776abc27a27a9738
decisions DEC-20261015-03-m20-checkpoint-closure.md e4148fde243d15508513fbf22b58584c519d1d842ca7fefb016d266bf6f08f61
decisions DEC-20261020-01-phase-3a-order-and-records.md e5299202a83ad37e11fd619231422b41fc43779308531b62ae6a5cf06ee3c6b7
decisions DEC-20261027-01-m22-execution-authorization.md 86f1374492a833ce87ebdf81293c59e8805c547d8bc29e1aa682b17a769bcd8b
decisions DEC-20261024-01-separation-pin-rule.md fa0d114dbe3a37db38a7538e9a5c33da42755a47250d7ae4069233043c6ac85e
decisions DEC-20261016-02-task46-correction.md 863f0b7bff5e7cc662bfc43084120d6fff39af07daa3117521bc85f887b8d3c9
decisions DEC-20261112-02-model-record.md 3151cb9e178e918f0c07f5a4eb9931fa9d529debedf0ad4d91f5999844883da7
decisions DEC-20261108-02-phase-3b-builder-qualification.md 38ec4066f5c9487547befc81e00b80b69126d9140f1e66c0a8dcb35e5fe815ef
decisions DEC-20261108-03-phase-3b-h1.md 10cdc674ce746568c963aa2c5c34c95a69d9960ea469438b044bfb5fe4b9e9de
decisions DEC-20261108-03-addendum-2-codex-harness.md e04b54065b0f0bb465b2d14e14a39f3b31f9cb34a874f6f8210a7d7e74a8c1c1
decisions DEC-20261108-03-addendum-3-image-tool.md f2a0ef1063379902935760d9517b68d532cabf6e24699cdebb789681f78ce15e
decisions DEC-20261108-03-addendum-4-sandbox-halt.md e817470aea6be2c176d4ae75856fd793ef982bd28c9eb793df9c9038a5c1dfbc
decisions DEC-20261108-03-addendum-5-own-work.md e86e94a62c7067e4656114afe1713c1478814ffe446d1ffcc8b788accfc3ff3d
decisions DEC-20261108-03-addendum-6-names-in-text.md 24cef0ed5c968aa80ada586e473526d0f4f0b1de1331eba1d5a35051b1254ac9
decisions DEC-20261108-03-addendum-10-second-verdict.md d90d48718bc4ea6056af6f011f797a78eddcfd14e7111f15f823085c4388bca0
decisions DEC-20261108-03-addendum-11-governed-build.md e2d28cbd12485e9025c928403eb7beead9552ee378b023ddf5bc9e18febe00df
decisions DEC-20261108-03-addendum-9-first-verdict.md 2381ba7b2b3778d4548b64120fe8198e3076e3c25fe28ce64965bf1c8fb902a0
decisions DEC-20261112-01-h1-records-and-merge.md bc32595bc609e22fdff2712b3fb6e4744840e5f1330a38d3955ce684ea7bea49
decisions DEC-20261112-03-addendum-2-gate-repeat.md 829248f1e2557ddbcfd33d6456f7056bfce73a008791cb88caa9660a5d979d29
decisions DEC-20261113-01-h2-records-and-merge.md 41e27eafc24a2eef238c080d1374b90fbe22d609f4ef5cbb66e07cccb5b347a5
decisions DEC-20261115-01-madv-surface-0.1.1-records.md 5bf1d2353fa44fd4c346ce0207286eaba0726e42fb4314af4c2fb2aa5fe5ccd6
decisions DEC-20261115-02-phase-3b-m0.md 5d8bd4a446d8b3120bddbc34dc11a5fdf83e3a07d9efcd04fbd7b8efdad8d22b
decisions DEC-20261115-02-addendum-3-phase-1-record-check.md 24f76dbb631d6058e81ccff93d3c9fecb11521b5a876c687ec0da1ee0f9e0a23
decisions DEC-20261115-02-addendum-4-key-check-and-clause-1.md 45131b839e0365a83462b3ee297007789ffe11cefc1a545a96784b85a1012bf4
decisions DEC-20261102-02-hardening-builds.md 04342fa77200737b676e51c6523b9813665b3303150309025be40178d9699550
decisions DEC-20261028-01-m22-checkpoint-closure.md 6f8f705fb9ea998a4029a240560c40cafb57ebe569494c53fee52d0d82db7c04
decisions DEC-20261023-01-standing-build-rules.md bafa95f9835c0d14d633ec882234b247ac3ff6841452a28d20332520f41a7ac5
decisions DEC-20261114-01-madv-surface-release.md 6bffc2c18927b90f4b5042f312947e5d39853ca53404a58a51b4602eb45652b8
decisions DEC-20261013-03-tests-4-6-ruling.md 249e80e8e76c2168495353128569b63eff7a7d1bd321fc26156b749a4a8a9cf7
decisions DEC-20261104-02-hardening-f-and-task58.md 011fb63332bd6c85bec4f9a9ec8a52e6805230dda690519a7406afcd371528c5
decisions DEC-20261117-01-linux-runtime-after-pr40304.md 252afc6bf85fb92a43e9b33cbbf718103a3c6060bdd04ffab9e2885b43d8c721
superpowers/plans 2026-09-19-phase-3b-live-tui-integration.md a48bf5457bf17cf5d554e541c5bb3609efacf6ad170ad6e56950b829a4269ccc
superpowers/specs 2026-09-19-phase-3b-live-tui-integration-design.md da8f4c8c35f617898368b340d710188686c9dc9faf2b23c4a6b284c1bb4d93fc
superpowers/specs 2026-08-12-phase-3a-runtime-foundation-design.md 472f3179c20f7f41c0e3feb5a65842bf3774cf6df01e8684a3ea86dcd811bce0
superpowers/plans 2026-08-12-phase-3a-runtime-foundation.md 400ae9b9b3bb83cf63a6432f04a11cfd6142e9530bdc80d36a941f7ec85e08e2
. AGENTS.md 0879ede2d3b07e137d1f3d5f75c131285277b44e61f1305d3d0d59da64f1dbca
decisions DEC-20261031-01-agents-merge-rule.md ec9a92c73db9aeaf5264f64b4446904df62fce147ae7bfafcc829aeab15b8bdd
"
TRT="
builder-prompt-h3-codex-macbook.md builder-prompt-h3-codex-macbook.md $TBC 3b6589907775c8b8fb8d9b13281171450b77ed4db4d0e00a578e7885aa2fd43f
resume-h3-1-cleanup-wait.md resume-h3-1-cleanup-wait.md $TBC 285581fa4b594e79b3e8e54ed0b105d5bd62b63c46d7704038730d0422c29c2b
h3-deliver-v1.sh h3-deliver.sh $V1C 62b6ee2aa0266307b5260af52e05170586977a1cfbb5482c75ed6138a5af0ecc
h3-deliver-v2.sh h3-deliver.sh $TBC 5337284eb6bd1a589fd61988b4be2e025a6f9105f5656e727e358002e31771b8
h3-deliver-v3.sh h3-deliver-3.sh $TBC 7ab75f0cc0bd8e2dc4ce22aa78a2274fb0178235b0890cdb235a0ffb683d43ff
DEC-20261201-01-addendum-1-reinstall.md DEC-20261201-01-addendum-1-reinstall.md $TBC 66388d9a15aa76343266bd9bd37cfb8105935f6a8982ed20863f3c7500804d0f
builder-prompt-h3-s2-codex-macbook.md builder-prompt-h3-s2-codex-macbook.md $TBC 1da054fef893e2974a4b16891231bf67c04cc19ba7bb44321126b24b92a2c59b
resume-h3-s2-1-unlogged-reads.md resume-h3-s2-1-unlogged-reads.md $TBC bfb421b7838de48e2725de28a360f2e891297b2f0bf2f15de688eabba7b2f5d1
resume-h3-s2-2-bunx-link.md resume-h3-s2-2-bunx-link.md $TBC 857a89840a269b225a36fef2ff882f1b05f0439eb1f546ee1e963b12aa21266f
pr262-copilot-note-2.md pr262-copilot-note-2.md $TBC 0fc68b62b6558dbfe94248e590d1b267de74356b3c920ca551fde2ecf407e0c9
h3-env-rebuild.sh h3-env-rebuild.sh $A1C 1c1b743795df32863fc61b9fff2dbf3e35defb742fc864e1d6e49668ef363a07
h3-s2-setup.sh h3-s2-setup.sh $A1C bb645a4be09882517cf8f1840989754242d291594d65b50a8b52ef865ff0719f
"
E5T="
h2-record-check.mjs c1834dcc689e94cf57fb123a09a0600225d8e97b428c648f14276136e3dd383f
b4-count.mjs 2dcff5987b35e4a1e7c60e1b9229f32f7ebca58376ea0af0d39ba2b6ef647689
"
NPX=$(( $(echo "$MAINT" | grep -c .) + $(echo "$TRT" | grep -c .) + $(echo "$E5T" | grep -c .) + $(echo "$CPF" | grep -c .) + 2 ))
HNM="her"; HNM="${HNM}mes"; HP="[${HNM:0:1}]${HNM:1}"
hz() { NH=$(ps -axo command= | grep -i -e "$HP" | grep -v -e chrome-devtools-mcp | wc -l | tr -d " ")
  echo "processes naming $HNM, counts only: $NH"; test "$NH" = 0 || die "stop $HNM first, by its launch agent: $NH processes name it, and this command reads GitHub as decivantiq (DEC-20261201-01 B18, Addendum 1 B9)$1"; }
T=""; P0=""; MADE=""; DONE=""
finish() { rc=$?; if [ -n "$T" ]; then rm -rf "$T"; fi
  if [ -n "$MADE" ] && [ -z "$DONE" ] && [ -d "$P0" ]; then chmod -R u+w "$P0" 2>/dev/null || true; rm -rf "$P0" && echo "the unfinished folder $P0 was removed; nothing is left in its place; you can run this command again" || echo "could not remove $P0; remove it before you run this command again"
  elif [ "$rc" != 0 ] && [ -n "$DONE" ]; then echo "$D is in place"
  elif [ "$rc" != 0 ]; then echo "nothing was made; you can run this command again"; fi
  exit $rc; }
trap finish EXIT
test "$(uname -sm)" = "Darwin arm64" || die "run this on the MacBook"
test -z "${CLAUDECODE:-}" || die "run this in a plain terminal, not inside an agent session"
hex64 "$XRP" || die "the review prompt SHA-256 in this command is not set"
for v in XPD XPB XPT XR XR1 HR1 XPS XFE XFL XLI XLL XE XE3 XE4 XM5 XCK XB4T XST XM6 XBR XE7; do hex64 "${!v}" || die "the SHA-256 $v in this command is not set"; done
test "$NPX" = 70 || die "the lists of texts in this command do not hold the 63 texts and five Copilot files the review prompt names"
for t in git perl ssh tar seq gh shasum pbcopy pbpaste sysctl; do command -v $t >/dev/null || die "$t not found"; done
test ! -e "$D" || die "already exists: $D (this command builds it once; nothing was changed)"
test ! -e "$RPT" || die "a report already exists: $RPT"
for s in "$W/logs" "$W/pr" "$W/prompt" "$W/evidence" "$W/first-session" "$E5S" "$E6S" "$B30M/logs"; do test -d "$s" || die "not found: $s"; done
KD=${KF%/*}; KSKIP=""; if test ! -e "$KF" && test ! -L "$KF"; then if test ! -e "$KD" || { test -d "$KD" && test -x "$KD"; }; then KSKIP=1; echo "no key file at $KF; the key search of step 11 is skipped (recorded)"; else die "the folder of the key file is present but cannot be searched, so an absent key file cannot be told from a hidden one"; fi; else test -r "$KF" && test "$(tr -d "\n\r" < "$KF" | wc -c | tr -d " ")" -ge 20 || die "the key file is not readable or holds no key"; fi
T=$(mktemp -d)
echo "=== 0. GitHub, read only, as decivantiq: pull request $N, its check runs, its comments, reviews and review comments, and its description"
hz ""
test "$($G api user --jq .login)" = decivantiq || die "gh login is not decivantiq"
PS=$($G api repos/$R/pulls/$N --jq "[.state,(.draft|tostring),.head.ref,.head.sha,.base.ref,.user.login]|join(\" \")") || die "cannot read pull request $N"
test "$PS" = "open true $BR $H main decivantiq" || die "pull request $N is not an open draft by decivantiq from $BR at $H into main: $PS; send this output to the drafting assistant"
test "$(h256 "$W/pr/pr-title.txt")" = $XPT || die "pr/pr-title.txt is not the title your delivery command posted, $XPT"
PT=$($G api repos/$R/pulls/$N --jq .title) || die "cannot read the title of pull request $N"; test "$PT" = "$(head -n 1 "$W/pr/pr-title.txt")" || die "the title of pull request $N is not pr/pr-title.txt"
$G api "repos/$R/commits/$H/check-runs?per_page=100" --jq "(.total_count|tostring), (.check_runs[]|[.name,.status,(.conclusion // \"none\"),(.id|tostring)]|join(\"|\"))" > "$T/ci" || die "cannot read the check runs at $H"
NCI=$(tail -n +2 "$T/ci" | grep -c "" || true); test "$(head -n 1 "$T/ci")" = "$NCI" || die "the check runs at $H are not all on one page"
CIB=$(tail -n +2 "$T/ci" | grep -vE -e "[|]completed[|]success[|][0-9]+\$" -e "^fork-pr-notice[|]completed[|]skipped[|][0-9]+\$" | tr "\n" ";")
test "$CIB" = "code-review|completed|failure|$CRJ;" || die "the check runs at $H are not each completed with success, but fork-pr-notice skipped and code-review failed in job $CRJ, as the review prompt states: ${CIB:-none other}; send this output to the drafting assistant"
CIN=$(tail -n +2 "$T/ci" | cut -d"|" -f1 | LC_ALL=C sort -u | tr "\n" ";"); test "$CIN" = "$CIX" || die "the check runs at $H are not those the review prompt names: $CIN"
$G api "repos/$R/actions/jobs/$CRJ/logs" > "$T/crlog.raw" || die "cannot read the log of the code-review job $CRJ"
tr -d "\r" < "$T/crlog.raw" > "$T/crlog"; NER=$(grep -a -c -F "##[error]" "$T/crlog" || true)
test "$NER" = 1 || die "the log of the code-review job $CRJ holds $NER error lines, not the one the review prompt names; send this output to the drafting assistant"
ERL=$(grep -a -F "##[error]" "$T/crlog"); case "$ERL" in *"$CRL") ;; *) die "the code-review job $CRJ failed for another reason than the review prompt names; send this output to the drafting assistant";; esac
echo "check runs at $H: $NCI, each completed: $(tail -n +2 "$T/ci" | cut -d"|" -f1,3 | tr "|\n" " ;"); code-review failed in job $CRJ with the one error line the review prompt names"
CM=$($G api "repos/$R/issues/$N/comments?per_page=100" --jq "map((.id|tostring)+\" \"+.user.login)|join(\";\")") || die "cannot read the comments of pull request $N"
RV=$($G api "repos/$R/pulls/$N/reviews?per_page=100" --jq "map((.id|tostring)+\" \"+.user.login+\" \"+.state+\" \"+.commit_id)|join(\";\")") && RC=$($G api "repos/$R/pulls/$N/comments?per_page=100" --jq "map(.id|tostring)|join(\" \")") || die "cannot read the reviews of pull request $N"
test "$CM" = "$CMX" && test "$RV" = "$RVX" && test "$RC" = "$RCX" || die "pull request $N does not hold exactly the comments, the review and the review comments the review prompt names (comments: ${CM:-none}; reviews: ${RV:-none}; review comments: ${RC:-none}); send this output to the drafting assistant"
mkdir "$T/cp"
$G api "repos/$R/pulls/$N/reviews/6145199039" --jq "([.id,.user.login,.state,.commit_id,.submitted_at]|map(tostring)|join(\" \")), .body" > "$T/cp/copilot-review-6145199039.md" || die "cannot read review 6145199039"
for c in $RCX; do $G api "repos/$R/pulls/comments/$c" --jq "([.id,.user.login,.path,.original_line,.original_commit_id,.pull_request_review_id,.created_at]|map(tostring)|join(\" \")), .body" > "$T/cp/copilot-comment-$c.md" || die "cannot read review comment $c"; done
echo "$CPF" | while read -r name x; do test -n "$name" || continue; test "$(h256 "$T/cp/$name")" = "$x" || { echo "DIFFERS $name"; exit 1; }; done || die "Copilot review 6145199039 or one of its four comments is not as the review prompt was drafted on; send this output to the drafting assistant"
$G api "repos/$R/issues/comments/$NOTE2" --jq .body > "$T/note2.raw" || die "cannot read comment $NOTE2"
$G api repos/$R/pulls/$N --jq .body > "$T/body.raw" || die "cannot read the description of pull request $N"
hz "; one may have started while this command read GitHub"
test "$(h256 "$W/pr/pr-body.md")" = $XPB || die "pr/pr-body.md is not the body your delivery command posted, $XPB"
nrm "$T/body.raw" > "$T/desc"; nrm "$W/pr/pr-body.md" > "$T/desc.local"
cmp -s "$T/desc" "$T/desc.local" || die "the posted description, carriage returns and trailing whitespace removed, is not pr/pr-body.md treated the same way"
test "$(h256 "$T/desc")" = $XPD || die "the posted description, normalized, is not $XPD"
echo "pull request $N: open draft by decivantiq at $H, titled as pr/pr-title.txt; comments $(echo "$CMX" | tr ";" ","); review 6145199039 and review comments $RCX, each as drafted on; the description as posted equals pr/pr-body.md, both normalized: $XPD, $(grep -c "" "$T/desc") lines"
echo "=== 1. E4 first: your Ubuntu run, from the PC over one plain ssh connection"
echo "ssh asks for the Ubuntu PC password right after you press Enter. The PC closes the connection if no password comes in time, so press Enter only when you are ready to type it."
printf "\a"; read -r -p "Press Enter when ready: " GO < /dev/tty || die "no terminal to read from; nothing was made"
mkdir "$T/E4"
{ ssh "$UH" "cd $UB && tar -cf - logs load-waits.log MANIFEST.sha256" < /dev/null && echo ok > "$T/ssh.ok"; } | tar -xf - -C "$T/E4" && test -f "$T/ssh.ok" || die "the copy from the Ubuntu PC failed (see the ssh message above); nothing was made; you can run this command again"
test "$(lsa "$T/E4" | tr "\n" " ")" = "MANIFEST.sha256 load-waits.log logs " && nof "$T/E4" || die "the Ubuntu copy is not logs/, load-waits.log and MANIFEST.sha256, files and folders only; nothing was made"
test "$(lsa "$T/E4/logs" | tr "\n" " ")" = "$B30L" || die "the Ubuntu logs are not $B30L; nothing was made"
test "$(h256 "$T/E4/MANIFEST.sha256")" = $XE4 || die "the Ubuntu manifest is not $XE4; nothing was made"
(cd "$T/E4/logs" && shasum -a 256 -c --status ../MANIFEST.sha256) || die "the Ubuntu logs do not match their manifest; nothing was made"
echo "fetched: manifest $XE4; logs/ ($(echo $B30L)), load-waits.log"
STAMP=$(date -u +%Y%m%dT%H%M%SZ); P0=$D.partial-$STAMP; test ! -e "$P0" || die "already exists: $P0"
mkdir "$P0"; MADE=1; mkdir "$P0/prompt" "$P0/E1" "$P0/E2" "$P0/E3" "$P0/E4" "$P0/E5" "$P0/E6" "$P0/E7" "$P0/logs" "$P0/scratch"
export GIT_CONFIG_GLOBAL=/dev/null GIT_CONFIG_NOSYSTEM=1 GIT_TERMINAL_PROMPT=0
echo "=== 2. repo/ at $H (built in $P0, which becomes $D only when every check has passed)"
git clone -q https://github.com/$R.git "$P0/repo" < /dev/null || die "clone failed"
cd "$P0/repo" || die "cannot enter the clone"
test "$(git rev-parse --is-shallow-repository)" = false || die "the clone is not a full clone"
test "$(git rev-parse "origin/$BR")" = $H || die "$BR is not at $H"
git checkout -q --detach $H || die "cannot check out $H"
test "$(git rev-parse HEAD)" = $H || die "HEAD differs"
test "$(git rev-list --reverse $B..$H | tr "\n" " ")" = "$C15 " && test "$(git rev-list --merges --count $B..$H)" = 0 || die "the branch is not the fifteen commits of the review prompt, without a merge, on $B"
F1=$(git rev-list --reverse $B..$H | head -n 1); test -n "$F1" && test "$(git rev-parse "$F1^@")" = $B || die "the first commit after $B does not have the parent $B alone"
git merge-base --is-ancestor $H1 $H && test "$(git rev-list --count $H1..$H)" = 4 || die "$H is not four commits on $H1, the head of the first session"
test "$(git rev-parse "$B^1")" = $BP || die "the first parent of $B is not $BP"
git diff --name-only $BP $B > "$T/bd" || die "cannot compare $BP with $B"; test -s "$T/bd" && test -z "$(grep -vE "^docs/(decisions|verification)/" "$T/bd" || true)" || die "$B changes more than docs/decisions/ and docs/verification/ against $BP"
git merge-base --is-ancestor $TBC "origin/$TB" && git merge-base --is-ancestor $V1C "origin/$TB" && git merge-base --is-ancestor $A1C "origin/$TB" || die "a pinned transfer commit, $TBC, $V1C or $A1C, is not on $TB"
echo "=== 3. the texts of prompt/, and E7 from $TB at $TBC"
echo "$MAINT" | while read -r dir name x; do test -n "$name" || continue; if [ "$dir" = . ]; then p=$name; else p=docs/$dir/$name; fi; git show "$B:$p" > "$P0/prompt/$name" 2>/dev/null || { echo "MISSING $name"; exit 1; }; test "$(h256 "$P0/prompt/$name")" = "$x" || { echo "DIFFERS $name"; exit 1; }; done || die "a text at the base $B is missing or differs"
echo "$TRT" | while read -r name src cm x; do test -n "$name" || continue; git show "$cm:transfer/$src" > "$P0/prompt/$name" 2>/dev/null || { echo "MISSING $name"; exit 1; }; test "$(h256 "$P0/prompt/$name")" = "$x" || { echo "DIFFERS $name"; exit 1; }; done || die "a text of $TB at $TBC, $V1C or $A1C is missing or differs"
TC=$(git log -1 --format=%H "origin/$TB" -- "transfer/$RP") || die "cannot read the history of $TB"; test -n "$TC" || die "$RP is not on $TB"
git show "$TC:transfer/$RP" > "$P0/prompt/$RP" || die "cannot read $RP at $TC"; test "$(h256 "$P0/prompt/$RP")" = $XRP || die "the review prompt at $TC is not the signed text $XRP"
grep -q -e DRAFT-NOT-SIGNED -e PLACEHOLDER -e "TBD-" "$P0/prompt/$RP" && die "the review prompt still holds a draft mark or a placeholder"
cp "$T/desc" "$P0/prompt/pr-$N-description.md"
echo "$CPF" | while read -r name x; do test -n "$name" || continue; cp "$T/cp/$name" "$P0/prompt/$name" || exit 1; done || die "cannot copy the Copilot review and its comments"
nrm "$T/note2.raw" > "$T/note2.posted"; nrm "$P0/prompt/pr262-copilot-note-2.md" > "$T/note2.signed"
cmp -s "$T/note2.posted" "$T/note2.signed" || die "comment $NOTE2, normalized, is not your second note on the Copilot review, pr262-copilot-note-2.md, normalized; send this output to the drafting assistant"
git ls-tree -r --name-only $TBC -- $E7P > "$T/e7list" || die "cannot list the record of H3 on $TB at $TBC"; test "$(grep -c "" "$T/e7list")" = $NE7 || die "the record of H3 on $TB at $TBC is not the $NE7 files of E7"
cat "$T/e7list" | while IFS= read -r p; do f=${p#transfer/h3/}; mkdir -p "$P0/E7/$(dirname "$f")" && git show "$TBC:$p" > "$P0/E7/$f" || { echo "MISSING $p"; exit 1; }; done || die "cannot copy the record of H3 from $TB at $TBC"
git remote remove origin || die "cannot remove the remote"
test -z "$(git remote)" && test -z "$(git for-each-ref refs/remotes)" || die "the clone still has a remote"
test -z "$(git status --porcelain --untracked-files=all)" || die "the clone is not clean"
cd "$P0" || die "cannot enter $P0"
echo "texts: $(ls prompt | wc -l | tr -d " ") in prompt/, each checked against its SHA-256; the review prompt from $TC; comment $NOTE2 equals your second note; repo/ at $(git -C repo rev-parse HEAD), no remote, clean"
echo "=== 4. E1: the builder files"
test "$(lsa "$W/pr" | tr "\n" " ")" = "$PRL" && nof "$W/pr" || die "pr/ is not the five expected files"
test "$(h256 "$W/pr/h3-halt-1-report.md")" = $HR1 && test "$(h256 "$W/pr/h3-report-1.md")" = $XR1 || die "the halt report or the final report of the first session changed"
test "$(h256 "$W/pr/h3-report.md")" = $XR && test "$(h256 "$W/pr/pr-title.txt")" = $XPT && test "$(h256 "$W/pr/pr-body.md")" = $XPB || die "h3-report.md, pr-title.txt or pr-body.md changed"
test "$(lsa "$W/prompt" | tr "\n" " ")" = "$BPL" && nof "$W/prompt" && test "$(h256 "$W/prompt/SHA256.txt")" = $XPS && test "$(grep -c "" "$W/prompt/SHA256.txt")" = 4 && (cd "$W/prompt" && shasum -a 256 -c --status SHA256.txt) || die "the builder prompt folder is not its four texts and the SHA256.txt $XPS of four lines that pass"
test "$(lsa "$W/first-session" | tr "\n" " ")" = "$FSL" && nof "$W/first-session" && test "$(h256 "$W/first-session/evidence-SHA256.txt")" = $XFE && test "$(h256 "$W/first-session/logs-index.txt")" = $XFL || die "first-session/ is not the two files of the first session, $XFE and $XFL"
nof "$W/logs" && test "$(lsa "$W/logs" | wc -l | tr -d " ")" = 213 && test "$(lsa "$W/logs" | grep -cvE "^[0-9]{3}-[A-Za-z0-9._-]+\.log\$" || true)" = 0 || die "logs/ is not 213 files named as logs"
test "$(lsa "$W/logs" | cut -c1-4 | tr "\n" " ")" = "$(seq -f "%03g-" 488 717 | grep -vxE "($LGX)-" | tr "\n" " ")" && test "$(lsa "$W/logs" | tail -n 1)" = $LL && test "$(h256 "$W/logs/$LL")" = $XLL || die "logs/ is not logs 488 to 717 but the seventeen numbers the review prompt names, each number once, ending with $LL $XLL"
(cd "$W/logs" && for f in $(lsa .); do echo "$(shasum -a 256 "$f" | cut -c1-64)  $(wc -c < "$f" | tr -d " ")  $f"; done) > "$T/logs-index.txt"
test "$(h256 "$T/logs-index.txt")" = $XLI || die "the logs are not those indexed in transfer/h3/delivery-2/logs-index.txt, $XLI"
cpx "$W/logs" "$P0/E1/logs" && cpx "$W/pr" "$P0/E1/pr" && cpx "$W/first-session" "$P0/E1/first-session" && cp "$W/prompt/SHA256.txt" "$P0/E1/prompt-SHA256.txt" || die "copy of E1 failed"
(cd "$P0/E1" && find logs pr first-session prompt-SHA256.txt -type f | LC_ALL=C sort | while IFS= read -r f; do shasum -a 256 "$f"; done) > "$P0/E1/builder-files.sha256"
(cd "$P0/E1" && shasum -a 256 -c --status builder-files.sha256) || die "E1 does not match its list"
test "$(grep -c "" "$P0/E1/builder-files.sha256")" = 221 && test "$(cd "$P0/E1" && find . -type f ! -name builder-files.sha256 | wc -l | tr -d " ")" = 221 || die "the E1 list does not hold every builder file"
(cd "$P0/prompt" && shasum -a 256 -c --status ../E1/prompt-SHA256.txt) || die "E1/prompt-SHA256.txt does not pass against the signed texts in prompt/"
echo "E1: 221 files listed: 213 logs as indexed ($XLI), 5 pr files, 2 first-session files, the prompt list $XPS"
echo "=== 5. E2: the builder transcripts"
test "$(lsa "$W/evidence" | tr "\n" " ")" = "$EVL" && test "$(lsa "$W/evidence/corrected-2" | tr "\n" " ")" = "$EVC" && nof "$W/evidence" || die "evidence/ is not the four transcripts of corrected-2/ and their SHA256.txt"
test "$(h256 "$W/evidence/SHA256.txt")" = $XE || die "the evidence list is not $XE"
cpx "$W/evidence/." "$P0/E2" || die "copy of E2 failed"
(cd "$P0/E2" && shasum -a 256 -c --status SHA256.txt) || die "E2 does not match its SHA256.txt"
test "$(grep -c "" "$P0/E2/SHA256.txt")" = 4 && test "$(cd "$P0/E2" && find . -type f ! -name SHA256.txt | wc -l | tr -d " ")" = 4 || die "E2 is not the four listed files"
echo "E2: 4 transcripts under corrected-2/, SHA256.txt $XE"
echo "=== 6. E3: your MacBook run"
test "$(h256 "$B30M/MANIFEST.sha256")" = $XE3 && test "$(grep -c "" "$B30M/MANIFEST.sha256")" = 4 || die "the MacBook manifest is not $XE3"
test "$(lsa "$B30M/logs" | tr "\n" " ")" = "$B30L" && nof "$B30M/logs" && test -f "$B30M/load-waits.log" && test ! -L "$B30M/load-waits.log" || die "the MacBook run is not logs/ with $B30L and load-waits.log"
(cd "$B30M/logs" && shasum -a 256 -c --status ../MANIFEST.sha256) || die "the MacBook logs do not match their manifest"
cpx "$B30M/logs" "$P0/E3/logs" && cp "$B30M/load-waits.log" "$B30M/MANIFEST.sha256" "$P0/E3/" || die "copy of E3 failed"
echo "=== 7. E4: your Ubuntu run, fetched in step 1"
cp -R "$T/E4/." "$P0/E4/" || die "copy of E4 failed"
for e in E3 E4; do (cd "$P0/$e/logs" && shasum -a 256 -c --status ../MANIFEST.sha256) || die "$e does not match its manifest"
  for f in "$P0/$e"/logs/*.log; do grep -q "  $(basename "$f")\$" "$P0/$e/MANIFEST.sha256" || die "$(basename "$f") of $e is not listed"; done; done
test "$(h256 "$P0/E3/MANIFEST.sha256")" = $XE3 && test "$(h256 "$P0/E4/MANIFEST.sha256")" = $XE4 || die "a manifest of E3 or E4 differs"
echo "E3: manifest $XE3; E4: manifest $XE4; each holds logs/ ($(echo $B30L)), load-waits.log and MANIFEST.sha256"
echo "=== 8. E5: your check of the session records, without main-record/"
test "$(h256 "$E5S/MANIFEST.sha256")" = $XM5 || die "the check folder is not the one your delivery command made, $XM5"
test "$(lsa "$E5S" | tr "\n" " ")" = "$E5L" || die "the check folder is not the eight entries your delivery command made"
test "$(lsa "$E5S/main-record")" = "$MREC" && test -L "$E5S/main-record/$MREC" || die "main-record/ does not hold only the link to the record of the build session"
nof "$E5S/selftest-records" && for e in $E5L; do case $e in main-record|selftest-records) ;; *) test -f "$E5S/$e" && test ! -L "$E5S/$e" || die "$e of the check folder is not a plain file";; esac; done || die "the self-test records are not files and folders only"
(cd "$E5S" && shasum -a 256 -c --status MANIFEST.sha256) || die "$E5S does not match its manifest"
for e in $E5L; do case $e in main-record) ;; *) cpx "$E5S/$e" "$P0/E5/$e" || die "copy of E5 failed";; esac; done
(cd "$P0/E5" && shasum -a 256 -c --status MANIFEST.sha256) || die "E5 does not match its manifest"
test "$(grep -c "" "$P0/E5/MANIFEST.sha256")" = "$(cd "$P0/E5" && find . -type f ! -name MANIFEST.sha256 | wc -l | tr -d " ")" && test -z "$(find "$P0/E5" -mindepth 1 ! -type f ! -type d)" || die "E5 holds a file its manifest does not list, or a link"
echo "$E5T" | while read -r name x; do test -n "$name" || continue; test "$(h256 "$P0/E5/$name")" = "$x" && cp "$P0/E5/$name" "$P0/prompt/$name" || { echo "DIFFERS $name"; exit 1; }; done || die "E5: a script is not the signed text"
test "$(h256 "$P0/E5/check.txt")" = $XCK && test "$(h256 "$P0/E5/b4.txt")" = $XB4T && test "$(h256 "$P0/E5/selftest.txt")" = $XST || die "E5: the output of the check, the count or the self-test differs"
test "$(tail -n 1 "$P0/E5/selftest.txt") $(tail -n 1 "$P0/E5/check.txt") $(tail -n 1 "$P0/E5/b4.txt")" = "SELFTEST_OK CHECK_OK B4_OK" || die "E5 does not end SELFTEST_OK, CHECK_OK and B4_OK"
echo "E5 from $(basename "$E5S"): $(grep -c "" "$P0/E5/MANIFEST.sha256") files in its manifest $XM5; SELFTEST_OK, CHECK_OK, B4_OK; main-record/ left out"
echo "=== 9. E6: your seven breaks at $H"
test "$(h256 "$E6S/MANIFEST.sha256")" = $XM6 && test "$(h256 "$E6S/break-record.txt")" = $XBR || die "the break folder is not the one your delivery command made"
test "$(lsa "$E6S/patches" | tr "\n" " ")" = "$E6P" && nof "$E6S/patches" || die "patches/ is not the seven patches"
test "$(lsa "$E6S/logs" | tr "\n" " ")" = "$E6D" && nof "$E6S/logs" || die "logs/ is not install.log and the seven break folders"
for LB in $E6O; do test "$(lsa "$E6S/logs/$LB" | tr "\n" " ")" = "$E6F" || die "logs/$LB is not $E6F"; done
(cd "$E6S" && shasum -a 256 -c --status MANIFEST.sha256) || die "$E6S does not match its manifest"
cpx "$E6S/patches" "$P0/E6/patches" && cpx "$E6S/logs" "$P0/E6/logs" && cp "$E6S/MANIFEST.sha256" "$E6S/break-record.txt" "$P0/E6/" || die "copy of E6 failed"
(cd "$P0/E6" && shasum -a 256 -c --status MANIFEST.sha256) || die "E6 does not match its manifest"
test "$(grep -c "" "$P0/E6/MANIFEST.sha256")" = 43 && test "$(cd "$P0/E6" && find . -type f ! -name MANIFEST.sha256 ! -name break-record.txt | wc -l | tr -d " ")" = 43 || die "E6 holds a file its manifest does not list"
test "$(h256 "$P0/E6/break-record.txt")" = $XBR && grep -qF "Head $H," "$P0/E6/break-record.txt" && grep -qxF "Files, MANIFEST.sha256 $XM6:" "$P0/E6/break-record.txt" || die "E6: break-record.txt is not the record of these breaks at $H"
awk "{ if (\$0 ~ /^Break /) l = \$2; else if (\$0 ~ /^  Verdict: /) print l \" \" \$2 }" "$P0/E6/break-record.txt" > "$T/verdicts" || die "E6: cannot read the verdicts of break-record.txt"
test "$(tr "\n" " " < "$T/verdicts")" = "$(for LB in $E6O; do echo "$LB: BREAK_CAUGHT:"; done | tr "\n" " ")" || die "E6: the record does not name the seven breaks, each BREAK_CAUGHT, in their order"
echo "E6 from $(basename "$E6S"): 43 files in its manifest $XM6; break-record.txt $XBR: seven BREAK_CAUGHT"
echo "=== 10. E7: the record of H3 on $TB at $TBC, copied in step 3"
test "$(cd "$P0/E7" && find . -type f | wc -l | tr -d " ")" = $NE7 && test -z "$(find "$P0/E7" -mindepth 1 ! -type f ! -type d)" || die "E7 is not the $NE7 files of the record, files and folders only"
test "$(lsa "$P0/E7" | tr "\n" " ")" = "delivery founder-delivery founder-delivery-2 halt-1 " || die "E7 is not delivery/, founder-delivery/, founder-delivery-2/ and halt-1/"
(cd "$P0/E7" && find delivery founder-delivery founder-delivery-2 halt-1 -type f | LC_ALL=C sort | while IFS= read -r f; do shasum -a 256 "$f"; done) > "$T/e7.sha256"
test "$(h256 "$T/e7.sha256")" = $XE7 || die "the record of H3 on $TB at $TBC is not the one the review prompt was drafted on, $XE7"
cp "$T/e7.sha256" "$P0/E7/SHA256.txt"; (cd "$P0/E7" && shasum -a 256 -c --status SHA256.txt) || die "E7 does not match its SHA256.txt"
echo "E7: $NE7 files of $TB at $TBC, delivery/, founder-delivery/, founder-delivery-2/ and halt-1/, listed in E7/SHA256.txt $XE7"
echo "=== 11. no key in what the reviewer reads"
if [ -n "$KSKIP" ]; then echo "no key file at $KF; the key search of step 11 is skipped (recorded)"; else
KEY=$(tr -d "\n\r" < "$KF"); test ${#KEY} -ge 20 || die "the key file does not hold a key"
grep -rlF -f <(printf "%s\n" "$KEY") "$P0/prompt" "$P0/E1" "$P0/E2" "$P0/E3" "$P0/E4" "$P0/E5" "$P0/E6" "$P0/E7" "$P0/repo" > "$T/hits" 2> "$T/kerr" && KRC=0 || KRC=$?; unset KEY
test $KRC -le 1 || die "the key search failed: $(head -n 2 "$T/kerr" | tr "\n" " ")"
NK=$(grep -c "" "$T/hits" || true); test "$NK" = 0 || die "$NK files hold the key itself; nothing goes to the reviewer"
echo "the key itself is in no file of the folder"; fi
echo "=== 12. prompt/SHA256.txt and the quotes of the review prompt"
(cd "$P0/prompt" && for f in $(LC_ALL=C ls); do shasum -a 256 "$f"; done; for m in ../E1/builder-files.sha256 ../E2/SHA256.txt ../E3/MANIFEST.sha256 ../E4/MANIFEST.sha256 ../E5/MANIFEST.sha256 ../E6/MANIFEST.sha256 ../E6/break-record.txt ../E7/SHA256.txt; do shasum -a 256 "$m"; done) > "$T/SHA256.txt"
cp "$T/SHA256.txt" "$P0/prompt/SHA256.txt"; (cd "$P0/prompt" && shasum -a 256 -c --status SHA256.txt) || die "prompt/SHA256.txt does not check"
NP=$(cd "$P0/prompt" && ls | grep -vx SHA256.txt | wc -l | tr -d " "); test "$NP" = $NPX && test "$(grep -c "" "$P0/prompt/SHA256.txt")" = $((NP+8)) || die "prompt/SHA256.txt does not list every file of prompt/, the six manifests, the break record and E7/SHA256.txt"
cat > "$T/qc.pl" <<"GEN_h3_QC"
use strict; use warnings;
my ($root, $prompt, $want) = @ARGV;
open(my $fh, "<", $prompt) or die "cannot read the prompt\n"; my @L = <$fh>; close $fh;
my ($ok, $bad, $unsourced) = (0, 0, 0); my @fails;
sub slurp { my $p = shift; open(my $h, "<", $p) or return undef; local $/; my $t = <$h>; close $h; $t .= "\n" if length($t) && substr($t, -1) ne "\n"; return $t; }
for (my $i = 0; $i < @L; $i++) {
  next unless $L[$i] =~ /^\s*```/;
  my $open = $i; my $j = $i + 1;
  $j++ while $j < @L && $L[$j] !~ /^\s*```\s*$/;
  my $content = join("", @L[$open+1 .. $j-1]);
  my $src = ($open > 0 && $L[$open-1] =~ /^Source: (\S+)\s*$/) ? $1 : undef;
  my $where = "prompt line " . ($open + 1);
  $i = $j;
  if (!defined $src) { $unsourced++; push @fails, "$where: fenced block with no Source line"; next; }
  if ($src =~ /\.\./ || $src !~ m{^(E3|E4|E5)/}) { $bad++; push @fails, "$where: source not allowed: $src"; next; }
  my $t = slurp("$root/$src");
  if (!defined $t) { $bad++; push @fails, "$where: no such file $src"; next; }
  if (index("\n" . $t, "\n" . $content) >= 0) { $ok++ } else { $bad++; push @fails, "$where: block not found in $src"; }
}
print "quote check: $ok blocks found as contiguous lines in their sources (of $want expected), $bad not found, $unsourced without a Source line\n";
print "  $_\n" for @fails;
exit(($bad + $unsourced || $ok != $want) ? 1 : 0);
GEN_h3_QC
perl "$T/qc.pl" "$P0" "$P0/prompt/$RP" 4 || die "a quote of the review prompt is not in its source; send this output to the drafting assistant"
echo "=== 13. read-only copies, the folder in place, the prompt on the clipboard"
chmod -R a-w "$P0/prompt" "$P0/E1" "$P0/E2" "$P0/E3" "$P0/E4" "$P0/E5" "$P0/E6" "$P0/E7"
test ! -e "$D" || die "$D appeared while this command ran"
mv "$P0" "$D" || die "cannot move $P0 to $D"; DONE=1; cd "$D"
(cd prompt && shasum -a 256 -c --status SHA256.txt) && test "$(git -C repo rev-parse HEAD)" = $H && test -z "$(git -C repo status --porcelain --untracked-files=all)" && test -z "$(ls -A logs)$(ls -A scratch)" || die "$D does not check after the move; move it away and run this command again"
pbcopy < "$D/prompt/$RP" || die "the clipboard could not be set; $D is complete and in place; copy prompt/$RP by hand"
test "$(pbpaste | shasum -a 256 | cut -c1-64)" = "$XRP" || die "the clipboard differs from the review prompt; $D is complete and in place; copy prompt/$RP by hand"
echo "REVIEW FOLDER READY: $D (repo at $(git -C "$D/repo" rev-parse HEAD)); prompt/SHA256.txt $(h256 "$D/prompt/SHA256.txt"), $(grep -c "" "$D/prompt/SHA256.txt") lines"
echo "PROMPT_COPIED; load now: $(sysctl -n vm.loadavg); processes naming $HNM: $(ps -axo command= | grep -i -e "$HP" | grep -v -e chrome-devtools-mcp | wc -l | tr -d " ")"
echo "NEXT, in a new terminal tab: cd $D && agy   then choose a Gemini model, start a new conversation and paste the prompt"
' || echo STOPPED
