cd ~ && bash -ec '
set -u
die() { echo "STOP: $1"; exit 1; }
h256() { shasum -a 256 "$1" | cut -c1-64; }
hex64() { case "$1" in ""|*[!0-9a-f]*) return 1;; esac; test ${#1} -eq 64; }
lsa() { LC_ALL=C ls -A "$1" | grep -vx -e .DS_Store || true; }
nof() { test -z "$(find "$1" -mindepth 1 ! -type f ! -type d | head -n 1)"; }
cpx() { cp -R "$1" "$2" && find "$2" -name .DS_Store -type f -exec rm -f {} +; }
nrm() { perl -0777 -pe "s/\r//g; s/\s+\z//" "$1"; }
echo "=== M6 Tier-2 review at the head (DEC-20261210-01 B20 item 2 and B32): the review folder of the Tier-2 review of pull request 264 (bash $BASH_VERSION)"
RP=review-prompt-m6-antigravity-r1.md; XRP=61e5a6684ba5f7f6b595ca8d7cbf839097f4f9c6d0a8d49c7576af3bac351e42
R=MADVenturesLLC/madventures-tui; G="env -u GH_TOKEN -u GITHUB_TOKEN gh"; N=264; BR=build/3b-m6-r1; TB=claude/awesome-cray-vqrzbt
D=/Users/michaeldaley/builds/review-m6-r1; RPT=/Users/michaeldaley/builds/review-m6-r1.md; KF=/Users/michaeldaley/.secrets/minimax-mplan.key
W=/Users/michaeldaley/builds/m6-r1; E5S=/Users/michaeldaley/builds/m6-record-check/check-20261214T132541Z; E6S=/Users/michaeldaley/builds/m6-record-check/check-20261214T040319Z; B31M=/Users/michaeldaley/builds/m6-b31-macbook-71576fb
UH=michaeldaley@michaeldaley-z890-pro-rs-wifi-white; UB=/home/michaeldaley/builds/m6-b31-ubuntu-71576fb
H=71576fb428c0d50fb0ca4b024adcc42c7f91331f; B=998bf121e7b83aeca6ed9c84618ccc632760dc82; BP=af3099e187e8f87b9e751eade18f8641fd5ffd3c; B2=890785108109294fb51302f39e736abdea27eb21; BT=12b57ae63b707582a7ea75ae7819f9e01fafee80
XM=b8e39d52dcf85839332acfc612ebe8e6dcc109e5; XM2=fd899d71656f163fecf33f42fc2e334fc314b4eb; TBC=884fafd7538f79ee748da1876b4948e50cc873ed; D1C=d358ab191fa71a2009277757f05c2eb9d391fc48; D2C=359fb388b5a4e5d4e717dab343549a14c6452f95
C10="4695d61c447ec64e278909dd4ba78fbc5f96649f ec243635dc7bbb28e57114c97e9abaa650f7277a 5834978e82295eb4cb1359abbaab2b3356ef13ff 36010ac6bb46c16fe07f36d31f30945e8c034a88 095abeb95427c3061763b39537314e3935016c03 bb677d16afcd1a54065af43f17c884f17ddbaa0b 1022986a0cd9035b2c7cbcaff5076116770de9cb fb08c6fce2516fd2a96bf9f15b894fcda1d8bfe9 769e86d3b66e3b939f7036d8c00a53c755448957 71576fb428c0d50fb0ca4b024adcc42c7f91331f"
MLX=".github/workflows/code-review.yml .github/workflows/verify.yml docs/decisions/DEC-20261201-01-addendum-1-reinstall.md docs/decisions/DEC-20261210-01-addendum-1-job-time-limits.md docs/decisions/DEC-20261210-01-h3-records-and-m6.md docs/verification/phase-3a-correction-rounds.md "
XPD=eb10ff511619951a006ef3b4c2029d453bdb171135a9e11006d1adfd9d685d13; XPB=82b7a6ceafb3d8a51c1689369182a438d4dbcc534507e74e673eab3b0a5c93c1; XPT=a0f43d71fead45d675672bb8985a9459610c5ca12b5a7370a29a923b385da47d
XR=e30b7e66b276048dc375913bfd628d4647258a1da776473ce0dc40d960053f45; HR1=3c98ae82d4b40dfe45086108152f8987542d0ddfe4b70b9b55d5199ff4bd3d59; HR2=b599371448d1342460c39df174502751fc978283f76a1de6a64e431c40929873
HR3=b04c4cc125622629b9ece3096ab8649d071e4b3bb58e1799f6d5345549e0f80e; HR4=0137db10134e617ed6b90418f614e921c9c68614626b8d9496776e5e5f0c1b9d; XPS=4bea96d0249bcc76bdbb02d39495e0ecd8ab57a6b11221bd51ef1e0f45360642
XLI=96ed2f8b138bbd0ffc21cec9f971c0f3a238cbef4f0b7035317547634b101101; LL=523-final-delivery-digests.log; XLL=a718cd22e81d1ca10734d7502464b55043063f3d370ccf533b3728a7b88c1e09; NLG=426
LGX="027|064|071|078|083|086|087|088|089|090|091|092|093|094|095|096|097|098|099|100|101|102|103|104|105|106|107|108|109|110|111|112|113|114|115|116|117|118|119|120|121|122|123|124|125|126|127|128|129|161|164|167|170|173|176|179|182|185|188|191|194|197|200|203|206|209|237|265|268|272|281|287|294|301|308|314|320|326|332|354|355|356|359|369|381|384|390|402|408|414|420|426|435|457|463|471|511"
XE=2348cf8ee09409c81f1ef93c48b694a5369cf755785c3846d0477aee5766119f; EVL="SHA256.txt close-active-drains.json terminator-iterator-close.json terminator-stream-rejection.json "
XE3=35f50e40a8b624d81ca5027387bd34057cd8072958ec5f09b9c547869652a623; XE4=56cae796532e7df5bba2905ecf897d6f5b3990a077f02229b650898a7913d65a; B31L="001-install.log 002-tsc.log 003-bare-bun-test.log "
XM5=b9acedf9c7b7726abb44c9652b95c49d153c1a9ab2e1f46858070a4aa9ada840; XCK=bb78e40b47a435e3ccbc898e8c46073006f16a80bc81e4482aeedba7deb6c06f; XB4T=0f73d8402aabbc672cbd29c099809fce1064cc207af3926338105e32af034384
XST=80700c44c33449427c55c2bb794c24bbb260b133fea504c279619a8acaddf746; XGC=8d543552382c7309ed31bd9e53574cb2706357dde5a043aa529c117342ba5722; MREC=rollout-2026-12-12T11-37-30-01a26b1d-e32e-7f70-a184-df937b7d15a8.jsonl
E5L="MANIFEST.sha256 b4-count.mjs b4.txt check.txt governed-config.txt h2-record-check.mjs main-record selftest-records selftest.txt "; NE5=72
XMD=a45faba1e8a9017a13982f836684c758a4e23a2ddd3e6a0502ef1ed8c6034864; E6L="governed-config.masked.diff governed-config.txt "
XE7=314e94134ec09fe6e65f8cdd9cdb5fd0e45a01a34534321c933b20c5ac670af8; E7P="transfer/m6/final transfer/m6/founder-delivery/run-20261214T132541Z transfer/m6/halt-1 transfer/m6/halt-2 transfer/m6/halt-3 transfer/m6/halt-4"; NE7=53
NCX=13; CIX="Analyze (actions);Analyze (javascript-typescript);Analyze (python);CodeQL;Verify;Verify (macOS);attribution-shape;code-review;fork-pr-notice;tui-chaos (macOS);tui-chaos (ubuntu-24.04);validate-code-review;"
CMX="7700621105 github-actions[bot]"; RVX=""; RCX=""; BOT=7700621105
CPF="
pr-264-comment-7700621105.md b63da46a3a66e5fad2689f50f7068f3cec57400c879c12d396d8dcf7aa10c8f2
"
PRL="m6-halt-1-report.md m6-halt-2-report.md m6-halt-3-report.md m6-halt-4-report.md m6-report.md pr-body.md pr-title.txt "
BPL="DEC-20261201-01-addendum-1-reinstall.md DEC-20261210-01-addendum-1-job-time-limits.md DEC-20261210-01-h3-records-and-m6.md DEC-20261212-01-host-facts-branch.md SHA256.txt builder-prompt-m6-codex-macbook.md "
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
decisions DEC-20261210-01-h3-records-and-m6.md a1798c0902d974acbc2ee67e64e2fbf0a93124588f6beffdd2e2ea5f29564873
decisions DEC-20261210-01-addendum-1-job-time-limits.md 0982407ccddd3a5e9e15f0ef65ccfa74754331a317493bab134850b298d00071
decisions DEC-20261201-01-addendum-1-reinstall.md 66388d9a15aa76343266bd9bd37cfb8105935f6a8982ed20863f3c7500804d0f
verification phase-3b-h3-build-log.md a6d0a542f535e971fb6d7d0dfd2dfd1f3a374faba96b6e7b2bed807137cece28
verification phase-3b-h3-evidence.md 92c5506fc8a5630eab095591b9fbdc8ae931ce7fd29618c7a94c44fc201691bd
"
TRT="
DEC-20261210-01-addendum-2-governed-configuration.md 826c527540e7682ce257491ab90579b88cb8240d247f1221b43300a3b278fbbd
DEC-20261210-01-addendum-3-closing-after-failed-stream.md c03f650ab551c8146179d41d4cb13dc94716096b13aecf331ccc8f0a65ae5151
DEC-20261210-01-addendum-4-record-reader-and-rollback-race.md ae43e5da5d5429f2f7cbae6997ec8891c03a4738c210c6c9f5e5d181d4a50f8e
DEC-20261210-01-addendum-5-model-in-the-configuration.md 6c9f6151dec155ba6d13e017bb078c81a4fc2f66a1723ab55377c439b30ce6e9
DEC-20261212-01-host-facts-branch.md 72e5bb1c3a2133b81eea4997864ddf422f9b3caba30cffc4d0a8fd563e5d5236
spec-host-facts-branch.patch 1a69ec4a1cb85cb952bdfaabb660c22225e3183a409ae663ec6686f90997b8a7
DEC-20261213-01-governed-codex-0.177.4.md b3d16b636e4fa051dc6319cbd92628f64f6f9b746c35acf5f41f40cd3bc0c5df
builder-prompt-m6-codex-macbook.md e83adc1506ee0ab713a87ac6f1fba63bf4004c675ce81f3c560200611ef3b9f3
resume-m6-1-host-facts.md 72ebf53afda8cd2577ab8c2d6f7769af5fe43a4e4825eb59247b75d58748ca1f
resume-m6-2-runtime-check.md 3e47007e1d7cb6b91a60c2795412974596bbf479804da1808537fdbdd7753a60
resume-m6-3-closing.md 854e3ead0953ac5b320cb37db54af774d99850566b63be0b222d74a0b92a23a0
resume-m6-4-guard-and-race.md 3064be8061671ce5b816120848bb3ad8ba29c166317320bf430ca6984c616576
m6-setup.sh 08c4bcfdf2709a2d03b39495ada590afa25c97d498170aef79e22347e634757f
m6-resume1-add.sh bb1c493acc99bf83e618fec2d5ce5d087861a36248c5baf2da9528ea2789dcb0
m6-deliver.sh bca335885b2e487c40bd2787134285ce98b9380abb36fe12fe035e96704a646a
m6-deliver-2.sh afde1501a1c96e266bcd23754ffc284d907339b165f69cc836c3d305ade30e6e
pr262-copilot-note-3.md a3c3bd247ae421a86589b9da7b6a3888d5e27e2079a2aa606bfbe235bcb22035
builder-prompt-h3-codex-macbook.md 3b6589907775c8b8fb8d9b13281171450b77ed4db4d0e00a578e7885aa2fd43f
builder-prompt-h3-s2-codex-macbook.md 1da054fef893e2974a4b16891231bf67c04cc19ba7bb44321126b24b92a2c59b
h3-env-rebuild.sh 1c1b743795df32863fc61b9fff2dbf3e35defb742fc864e1d6e49668ef363a07
"
E5T="
h2-record-check.mjs c1834dcc689e94cf57fb123a09a0600225d8e97b428c648f14276136e3dd383f
b4-count.mjs 2dcff5987b35e4a1e7c60e1b9229f32f7ebca58376ea0af0d39ba2b6ef647689
"
NPX=$(( $(echo "$MAINT" | grep -c .) + $(echo "$TRT" | grep -c .) + $(echo "$E5T" | grep -c .) + $(echo "$CPF" | grep -c .) + 2 ))
HNM="her"; HNM="${HNM}mes"; HP="[${HNM:0:1}]${HNM:1}"
hz() { NH=$(ps -axo command= | grep -i -e "$HP" | grep -v -e chrome-devtools-mcp | wc -l | tr -d " ")
  echo "processes naming $HNM, counts only: $NH"; test "$NH" = 0 || die "stop $HNM first, by its launch agent, or, if its launch agent is not loaded, quit its app, so that no process names it: $NH processes name it, and this command reads GitHub as decivantiq (DEC-20261210-01 B19 and Addendum 2 B5; DEC-20261201-01 Addendum 1 B9)$1"; }
T=""; P0=""; MADE=""; DONE=""
finish() { rc=$?; if [ -n "$T" ]; then rm -rf "$T"; fi
  if [ -n "$MADE" ] && [ -z "$DONE" ] && [ -d "$P0" ]; then chmod -R u+w "$P0" 2>/dev/null || true; rm -rf "$P0" && echo "the unfinished folder $P0 was removed; nothing is left in its place; you can run this command again" || echo "could not remove $P0; remove it before you run this command again"
  elif [ "$rc" != 0 ] && [ -n "$DONE" ]; then echo "$D is in place"
  elif [ "$rc" != 0 ]; then echo "nothing was made; you can run this command again"; fi
  exit $rc; }
trap finish EXIT
test "$(uname -sm)" = "Darwin arm64" || die "run this on the MacBook"
test -z "${CLAUDECODE:-}${CODEX_SANDBOX:-}" || die "run this in a plain terminal, not inside an agent session"
hex64 "$XRP" || die "the review prompt SHA-256 in this command is not set"
for v in XPD XPB XPT XR HR1 HR2 HR3 HR4 XPS XLI XLL XE XE3 XE4 XM5 XCK XB4T XST XGC XMD XE7; do hex64 "${!v}" || die "the SHA-256 $v in this command is not set"; done
test "$NPX" = 79 || die "the lists of texts in this command do not hold the 76 texts and the comment the review prompt names"
for t in git perl ssh tar seq gh shasum pbcopy pbpaste sysctl; do command -v $t >/dev/null || die "$t not found"; done
test ! -e "$D" || die "already exists: $D (this command builds it once; nothing was changed)"
test ! -e "$RPT" || die "a report already exists: $RPT"
for s in "$W/logs" "$W/pr" "$W/prompt" "$W/evidence" "$E5S" "$B31M/logs"; do test -d "$s" || die "not found: $s"; done
KD=${KF%/*}; KSKIP=""; if test ! -e "$KF" && test ! -L "$KF"; then if test ! -e "$KD" || { test -d "$KD" && test -x "$KD"; }; then KSKIP=1; echo "no key file at $KF; the key search of step 11 is skipped (recorded)"; else die "the folder of the key file is present but cannot be searched, so an absent key file cannot be told from a hidden one"; fi; else test -r "$KF" && test "$(tr -d "\n\r" < "$KF" | wc -c | tr -d " ")" -ge 20 || die "the key file is not readable or holds no key"; fi
T=$(mktemp -d)
echo "=== 0. GitHub, read only, as decivantiq: pull request $N, its check runs, its comments, reviews and review comments, and its description"
hz ""
test "$($G api user --jq .login)" = decivantiq || die "gh login is not decivantiq"
PS=$($G api repos/$R/pulls/$N --jq "[.state,(.draft|tostring),.head.ref,.head.sha,.base.ref,.user.login,(.auto_merge|tostring)]|join(\" \")") || die "cannot read pull request $N"
test "$PS" = "open true $BR $H main decivantiq null" || die "pull request $N is not an open draft by decivantiq from $BR at $H into main with auto-merge not set: $PS; send this output to the drafting assistant"
test "$(h256 "$W/pr/pr-title.txt")" = $XPT || die "pr/pr-title.txt is not the title your delivery command posted, $XPT"
PT=$($G api repos/$R/pulls/$N --jq .title) || die "cannot read the title of pull request $N"; test "$PT" = "$(head -n 1 "$W/pr/pr-title.txt")" || die "the title of pull request $N is not pr/pr-title.txt"
$G api "repos/$R/commits/$H/check-runs?per_page=100" --jq "(.total_count|tostring), (.check_runs[]|[.name,.status,(.conclusion // \"none\"),(.id|tostring),(.app.slug // \"none\")]|join(\"|\"))" > "$T/ci" || die "cannot read the check runs at $H"
NCI=$(tail -n +2 "$T/ci" | grep -c "" || true); test "$(head -n 1 "$T/ci")" = "$NCI" || die "the check runs at $H are not all on one page"
tail -n +2 "$T/ci" | grep -v -e "[|]cursor\$" > "$T/cin" || true; tail -n +2 "$T/ci" | grep -e "[|]cursor\$" > "$T/cur" || true; NCU=$(grep -c "" "$T/cur" || true); NCO=$(grep -c "" "$T/cin" || true)
CIB=$(grep -vE -e "[|]completed[|]success[|][0-9]+[|][^|]+\$" -e "^fork-pr-notice[|]completed[|]skipped[|][0-9]+[|][^|]+\$" "$T/cin" | tr "\n" ";")
test -z "$CIB" || die "the check runs at $H are not each completed with success, but fork-pr-notice skipped, as the review prompt states: $CIB; send this output to the drafting assistant"
test "$NCO" = "$NCX" || die "the check runs at $H other than those of the GitHub app cursor are $NCO, not the $NCX the review prompt states; send this output to the drafting assistant"
CIN=$(cut -d"|" -f1 "$T/cin" | LC_ALL=C sort -u | tr "\n" ";"); test "$CIN" = "$CIX" || die "the check runs at $H are not those the review prompt names: $CIN"
echo "check runs at $H: $NCO, each completed: $(cut -d"|" -f1,3 "$T/cin" | tr "|\n" " ;")"
if [ "$NCU" != 0 ]; then echo "besides them, $NCU check run(s) of the GitHub app cursor, which are not a check, review or gate (DEC-20261112-01 B7), for information: $(cut -d"|" -f1,3 "$T/cur" | tr "|\n" " ;")"; fi
CM=$($G api "repos/$R/issues/$N/comments?per_page=100" --jq "map((.id|tostring)+\" \"+.user.login)|join(\";\")") || die "cannot read the comments of pull request $N"
RV=$($G api "repos/$R/pulls/$N/reviews?per_page=100" --jq "map((.id|tostring)+\" \"+.user.login+\" \"+.state+\" \"+.commit_id)|join(\";\")") && RC=$($G api "repos/$R/pulls/$N/comments?per_page=100" --jq "map(.id|tostring)|join(\" \")") || die "cannot read the reviews of pull request $N"
test "$CM" = "$CMX" && test "$RV" = "$RVX" && test "$RC" = "$RCX" || die "pull request $N does not hold exactly the one comment the review prompt names and no review or review comment (comments: ${CM:-none}; reviews: ${RV:-none}; review comments: ${RC:-none}); send this output to the drafting assistant"
mkdir "$T/cp"
$G api "repos/$R/issues/comments/$BOT" --jq "([.id,.user.login,.created_at]|map(tostring)|join(\" \")), .body" > "$T/cp/pr-$N-comment-$BOT.md" || die "cannot read comment $BOT"
CUP=$($G api "repos/$R/issues/comments/$BOT" --jq .updated_at) || die "cannot read comment $BOT"; echo "comment $BOT last updated at $CUP, for information (the code-review workflow updates it when it runs again)"
echo "$CPF" | while read -r name x; do test -n "$name" || continue; test "$(h256 "$T/cp/$name")" = "$x" || { echo "DIFFERS $name"; exit 1; }; done || die "comment $BOT is not as the review prompt was drafted on; send this output to the drafting assistant"
$G api repos/$R/pulls/$N --jq .body > "$T/body.raw" || die "cannot read the description of pull request $N"
hz "; one may have started while this command read GitHub"
test "$(h256 "$W/pr/pr-body.md")" = $XPB || die "pr/pr-body.md is not the body your delivery command posted, $XPB"
nrm "$T/body.raw" > "$T/desc"; nrm "$W/pr/pr-body.md" > "$T/desc.local"
cmp -s "$T/desc" "$T/desc.local" || die "the posted description, carriage returns and trailing whitespace removed, is not pr/pr-body.md treated the same way"
test "$(h256 "$T/desc")" = $XPD || die "the posted description, normalized, is not $XPD"
echo "pull request $N: open draft by decivantiq at $H, auto-merge not set, titled as pr/pr-title.txt; comment $BOT as drafted on, no review, no review comment; the description as posted equals pr/pr-body.md, both normalized: $XPD, $(grep -c "" "$T/desc") lines"
echo "=== 1. E4 first: your Ubuntu run, from the PC over one plain ssh connection"
echo "ssh asks for the Ubuntu PC password right after you press Enter. The PC closes the connection if no password comes in time, so press Enter only when you are ready to type it."
printf "\a"; read -r -p "Press Enter when ready: " GO < /dev/tty || die "no terminal to read from; nothing was made"
mkdir "$T/E4"
{ ssh "$UH" "cd $UB && tar -cf - logs load-waits.log MANIFEST.sha256" < /dev/null && echo ok > "$T/ssh.ok"; } | tar -xf - -C "$T/E4" && test -f "$T/ssh.ok" || die "the copy from the Ubuntu PC failed (see the ssh message above); nothing was made; you can run this command again"
test "$(lsa "$T/E4" | tr "\n" " ")" = "MANIFEST.sha256 load-waits.log logs " && nof "$T/E4" || die "the Ubuntu copy is not logs/, load-waits.log and MANIFEST.sha256, files and folders only; nothing was made"
test "$(lsa "$T/E4/logs" | tr "\n" " ")" = "$B31L" || die "the Ubuntu logs are not $B31L; nothing was made"
test "$(h256 "$T/E4/MANIFEST.sha256")" = $XE4 || die "the Ubuntu manifest is not $XE4; nothing was made"
(cd "$T/E4/logs" && shasum -a 256 -c --status ../MANIFEST.sha256) || die "the Ubuntu logs do not match their manifest; nothing was made"
echo "fetched: manifest $XE4; logs/ ($(echo $B31L)), load-waits.log"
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
test "$(git rev-list --reverse $B..$H | tr "\n" " ")" = "$C10 " && test "$(git rev-list --merges --count $B..$H)" = 0 || die "the branch is not the ten commits of the review prompt, without a merge, on $B"
F1=$(git rev-list --reverse $B..$H | head -n 1); test -n "$F1" && test "$(git rev-parse "$F1^@")" = $B || die "the first commit after $B does not have the parent $B alone"
test "$(git rev-parse "$B^1") $(git rev-parse "$B^2") $(git rev-parse "$B^{tree}") $(git rev-parse "$B2^{tree}")" = "$BP $B2 $BT $BT" || die "the base $B is not the merge of $B2 on $BP with the tree $BT"
git merge-base --is-ancestor $XM origin/main && test "$(git rev-parse "$XM^1") $(git rev-parse "$XM^2")" = "$B $XM2" || die "main does not hold $XM, the merge of $XM2 on $B"
test "$(git diff --name-only $B $XM | tr "\n" " ")" = "$MLX" || die "$XM differs from $B in other paths than the six the review prompt names"
git merge-base --is-ancestor $TBC "origin/$TB" && git merge-base --is-ancestor $D1C "origin/$TB" && git merge-base --is-ancestor $D2C "origin/$TB" || die "a pinned transfer commit, $TBC, $D1C or $D2C, is not on $TB"
echo "=== 3. the texts of prompt/, and E7 from $TB at $TBC"
echo "$MAINT" | while read -r dir name x; do test -n "$name" || continue; if [ "$dir" = . ]; then p=$name; else p=docs/$dir/$name; fi; git show "$XM:$p" > "$P0/prompt/$name" 2>/dev/null || { echo "MISSING $name"; exit 1; }; test "$(h256 "$P0/prompt/$name")" = "$x" || { echo "DIFFERS $name"; exit 1; }; done || die "a text on main at $XM is missing or differs"
echo "$TRT" | while read -r name x; do test -n "$name" || continue; git show "$TBC:transfer/$name" > "$P0/prompt/$name" 2>/dev/null || { echo "MISSING $name"; exit 1; }; test "$(h256 "$P0/prompt/$name")" = "$x" || { echo "DIFFERS $name"; exit 1; }; done || die "a text of $TB at $TBC is missing or differs"
test "$(git diff --name-only --diff-filter=A $D1C^ $D1C -- transfer/m6-deliver.sh) $(git diff --name-only --diff-filter=A $D2C^ $D2C -- transfer/m6-deliver-2.sh)" = "transfer/m6-deliver.sh transfer/m6-deliver-2.sh" || die "$D1C or $D2C did not add the version of your delivery command the review prompt names"
TC=$(git log -1 --format=%H "origin/$TB" -- "transfer/$RP") || die "cannot read the history of $TB"; test -n "$TC" || die "$RP is not on $TB"
git show "$TC:transfer/$RP" > "$P0/prompt/$RP" || die "cannot read $RP at $TC"; test "$(h256 "$P0/prompt/$RP")" = $XRP || die "the review prompt at $TC is not the signed text $XRP"
grep -q -e DRAFT-NOT-SIGNED -e PLACEHOLDER -e "TBD-" "$P0/prompt/$RP" && die "the review prompt still holds a draft mark or a placeholder"
cp "$T/desc" "$P0/prompt/pr-$N-description.md"
echo "$CPF" | while read -r name x; do test -n "$name" || continue; cp "$T/cp/$name" "$P0/prompt/$name" || exit 1; done || die "cannot copy comment $BOT"
git ls-tree -r --name-only $TBC -- $E7P > "$T/e7list" || die "cannot list the record of M6 on $TB at $TBC"; test "$(grep -c "" "$T/e7list")" = $NE7 || die "the record of M6 on $TB at $TBC is not the $NE7 files of E7"
cat "$T/e7list" | while IFS= read -r p; do f=${p#transfer/m6/}; mkdir -p "$P0/E7/$(dirname "$f")" && git show "$TBC:$p" > "$P0/E7/$f" || { echo "MISSING $p"; exit 1; }; done || die "cannot copy the record of M6 from $TB at $TBC"
git remote remove origin || die "cannot remove the remote"
test -z "$(git remote)" && test -z "$(git for-each-ref refs/remotes)" || die "the clone still has a remote"
test -z "$(git status --porcelain --untracked-files=all)" || die "the clone is not clean"
cd "$P0" || die "cannot enter $P0"
echo "texts: $(ls prompt | wc -l | tr -d " ") in prompt/, each checked against its SHA-256; the review prompt from $TC; repo/ at $(git -C repo rev-parse HEAD), no remote, clean"
echo "=== 4. E1: the builder files"
test "$(lsa "$W/pr" | tr "\n" " ")" = "$PRL" && nof "$W/pr" || die "pr/ is not the seven expected files"
test "$(h256 "$W/pr/m6-halt-1-report.md")" = $HR1 && test "$(h256 "$W/pr/m6-halt-2-report.md")" = $HR2 && test "$(h256 "$W/pr/m6-halt-3-report.md")" = $HR3 && test "$(h256 "$W/pr/m6-halt-4-report.md")" = $HR4 || die "a halt report of pr/ changed"
test "$(h256 "$W/pr/m6-report.md")" = $XR && test "$(h256 "$W/pr/pr-title.txt")" = $XPT && test "$(h256 "$W/pr/pr-body.md")" = $XPB || die "m6-report.md, pr-title.txt or pr-body.md changed"
test "$(lsa "$W/prompt" | tr "\n" " ")" = "$BPL" && nof "$W/prompt" && test "$(h256 "$W/prompt/SHA256.txt")" = $XPS && test "$(grep -c "" "$W/prompt/SHA256.txt")" = 5 && (cd "$W/prompt" && shasum -a 256 -c --status SHA256.txt) || die "the builder prompt folder is not its five texts and the SHA256.txt $XPS of five lines that pass"
nof "$W/logs" && test "$(lsa "$W/logs" | wc -l | tr -d " ")" = $NLG && test "$(lsa "$W/logs" | grep -cvE "^[0-9]{3}-[A-Za-z0-9._-]+\.log\$" || true)" = 0 || die "logs/ is not $NLG files named as logs"
test "$(lsa "$W/logs" | cut -c1-4 | tr "\n" " ")" = "$(seq -f "%03g-" 1 523 | grep -vxE "($LGX)-" | tr "\n" " ")" && test "$(lsa "$W/logs" | tail -n 1)" = $LL && test "$(h256 "$W/logs/$LL")" = $XLL || die "logs/ is not logs 001 to 523 but the ninety-seven numbers the review prompt names, each number once, ending with $LL $XLL"
(cd "$W/logs" && for f in $(lsa .); do echo "$(shasum -a 256 "$f" | cut -c1-64)  $(wc -c < "$f" | tr -d " ")  $f"; done) > "$T/logs-index.txt"
test "$(h256 "$T/logs-index.txt")" = $XLI || die "the logs are not those indexed in transfer/m6/final/logs-index.txt, $XLI"
cpx "$W/logs" "$P0/E1/logs" && cpx "$W/pr" "$P0/E1/pr" && cp "$W/prompt/SHA256.txt" "$P0/E1/prompt-SHA256.txt" || die "copy of E1 failed"
(cd "$P0/E1" && find logs pr prompt-SHA256.txt -type f | LC_ALL=C sort | while IFS= read -r f; do shasum -a 256 "$f"; done) > "$P0/E1/builder-files.sha256"
(cd "$P0/E1" && shasum -a 256 -c --status builder-files.sha256) || die "E1 does not match its list"
test "$(grep -c "" "$P0/E1/builder-files.sha256")" = $((NLG+8)) && test "$(cd "$P0/E1" && find . -type f ! -name builder-files.sha256 | wc -l | tr -d " ")" = $((NLG+8)) || die "the E1 list does not hold every builder file"
(cd "$P0/prompt" && shasum -a 256 -c --status ../E1/prompt-SHA256.txt) || die "E1/prompt-SHA256.txt does not pass against the signed texts in prompt/"
echo "E1: $((NLG+8)) files listed: $NLG logs as indexed ($XLI), 7 pr files, the prompt list $XPS"
echo "=== 5. E2: the builder transcripts"
test "$(lsa "$W/evidence" | tr "\n" " ")" = "$EVL" && nof "$W/evidence" && test -z "$(find "$W/evidence" -mindepth 1 -type d | head -n 1)" || die "evidence/ is not the three transcripts and their SHA256.txt"
test "$(h256 "$W/evidence/SHA256.txt")" = $XE || die "the evidence list is not $XE"
cpx "$W/evidence/." "$P0/E2" || die "copy of E2 failed"
(cd "$P0/E2" && shasum -a 256 -c --status SHA256.txt) || die "E2 does not match its SHA256.txt"
test "$(grep -c "" "$P0/E2/SHA256.txt")" = 3 && test "$(cd "$P0/E2" && find . -type f ! -name SHA256.txt | wc -l | tr -d " ")" = 3 || die "E2 is not the three listed files"
echo "E2: 3 transcripts, SHA256.txt $XE"
echo "=== 6. E3: your MacBook run"
test "$(h256 "$B31M/MANIFEST.sha256")" = $XE3 && test "$(grep -c "" "$B31M/MANIFEST.sha256")" = 4 || die "the MacBook manifest is not $XE3"
test "$(lsa "$B31M/logs" | tr "\n" " ")" = "$B31L" && nof "$B31M/logs" && test -f "$B31M/load-waits.log" && test ! -L "$B31M/load-waits.log" || die "the MacBook run is not logs/ with $B31L and load-waits.log"
(cd "$B31M/logs" && shasum -a 256 -c --status ../MANIFEST.sha256) || die "the MacBook logs do not match their manifest"
cpx "$B31M/logs" "$P0/E3/logs" && cp "$B31M/load-waits.log" "$B31M/MANIFEST.sha256" "$P0/E3/" || die "copy of E3 failed"
echo "=== 7. E4: your Ubuntu run, fetched in step 1"
cp -R "$T/E4/." "$P0/E4/" || die "copy of E4 failed"
for e in E3 E4; do (cd "$P0/$e/logs" && shasum -a 256 -c --status ../MANIFEST.sha256) || die "$e does not match its manifest"
  for f in "$P0/$e"/logs/*.log; do grep -q "  $(basename "$f")\$" "$P0/$e/MANIFEST.sha256" || die "$(basename "$f") of $e is not listed"; done; done
test "$(h256 "$P0/E3/MANIFEST.sha256")" = $XE3 && test "$(h256 "$P0/E4/MANIFEST.sha256")" = $XE4 || die "a manifest of E3 or E4 differs"
echo "E3: manifest $XE3; E4: manifest $XE4; each holds logs/ ($(echo $B31L)), load-waits.log and MANIFEST.sha256"
echo "=== 8. E5: your check of the session records, without main-record/"
test "$(h256 "$E5S/MANIFEST.sha256")" = $XM5 || die "the check folder is not the one your delivery command made, $XM5"
test "$(lsa "$E5S" | tr "\n" " ")" = "$E5L" || die "the check folder is not the nine entries your delivery command made"
test "$(lsa "$E5S/main-record")" = "$MREC" && test -L "$E5S/main-record/$MREC" || die "main-record/ does not hold only the link to the record of the build session"
nof "$E5S/selftest-records" && for e in $E5L; do case $e in main-record|selftest-records) ;; *) test -f "$E5S/$e" && test ! -L "$E5S/$e" || die "$e of the check folder is not a plain file";; esac; done || die "the self-test records are not files and folders only"
(cd "$E5S" && shasum -a 256 -c --status MANIFEST.sha256) || die "$E5S does not match its manifest"
for e in $E5L; do case $e in main-record) ;; *) cpx "$E5S/$e" "$P0/E5/$e" || die "copy of E5 failed";; esac; done
(cd "$P0/E5" && shasum -a 256 -c --status MANIFEST.sha256) || die "E5 does not match its manifest"
test "$(grep -c "" "$P0/E5/MANIFEST.sha256")" = $NE5 && test "$(cd "$P0/E5" && find . -type f ! -name MANIFEST.sha256 | wc -l | tr -d " ")" = $NE5 && test -z "$(find "$P0/E5" -mindepth 1 ! -type f ! -type d)" || die "E5 holds a file its manifest does not list, or a link"
echo "$E5T" | while read -r name x; do test -n "$name" || continue; test "$(h256 "$P0/E5/$name")" = "$x" && cp "$P0/E5/$name" "$P0/prompt/$name" || { echo "DIFFERS $name"; exit 1; }; done || die "E5: a script is not the signed text"
test "$(h256 "$P0/E5/check.txt")" = $XCK && test "$(h256 "$P0/E5/b4.txt")" = $XB4T && test "$(h256 "$P0/E5/selftest.txt")" = $XST && test "$(h256 "$P0/E5/governed-config.txt")" = $XGC || die "E5: the output of the check, the count, the self-test or the line on the governed configuration differs"
test "$(tail -n 1 "$P0/E5/selftest.txt") $(tail -n 1 "$P0/E5/check.txt") $(tail -n 1 "$P0/E5/b4.txt")" = "SELFTEST_OK CHECK_OK B4_OK" || die "E5 does not end SELFTEST_OK, CHECK_OK and B4_OK"
echo "E5 from $(basename "$E5S"): $NE5 files in its manifest $XM5; SELFTEST_OK, CHECK_OK, B4_OK; main-record/ left out"
echo "=== 9. E6: the stop record of version 1 of your delivery command, if this MacBook kept it"
RCL=$(lsa "${E5S%/*}" | tr "\n" " "); case "$RCL" in "${E6S##*/} ${E5S##*/} "|"${E5S##*/} ") ;; *) die "${E5S%/*} holds $RCL, not the folder of version 2 and at most the folder of version 1 the review prompt names; send this output to the drafting assistant";; esac
if test -e "$E6S" || test -L "$E6S"; then
  test -d "$E6S" && test ! -L "$E6S" && test "$(lsa "$E6S" | tr "\n" " ")" = "$E6L" && nof "$E6S" || die "$E6S is not the two files version 1 wrote at its check 1d; send this output to the drafting assistant"
  for e in $E6L; do test -f "$E6S/$e" && test ! -L "$E6S/$e" || die "$e of $E6S is not a plain file"; done
  test "$(h256 "$E6S/governed-config.txt")" = $XGC || die "governed-config.txt of $E6S is not the line the review prompt was drafted on; send this output to the drafting assistant"
  case "$(sed -n 1p "$E6S/governed-config.masked.diff")" in "--- text-of-B1.masked"*) ;; *) die "governed-config.masked.diff of $E6S does not begin as version 1 wrote it; send this output to the drafting assistant";; esac
  case "$(sed -n 2p "$E6S/governed-config.masked.diff")" in "+++ config.toml.masked"*) ;; *) die "governed-config.masked.diff of $E6S does not begin as version 1 wrote it; send this output to the drafting assistant";; esac
  tail -n +3 "$E6S/governed-config.masked.diff" > "$T/md"; test "$(h256 "$T/md")" = $XMD || die "governed-config.masked.diff of $E6S does not show the difference Addendum 5 A2 records; send this output to the drafting assistant"
  for e in $E6L; do cp "$E6S/$e" "$P0/E6/$e" || die "copy of E6 failed"; done
  (cd "$P0/E6" && for e in $E6L; do shasum -a 256 "$e"; done) > "$P0/E6/SHA256.txt"; (cd "$P0/E6" && shasum -a 256 -c --status SHA256.txt) || die "E6 does not match its SHA256.txt"
  echo "E6: version 1 stop record copied from $E6S: $(echo $E6L)"
else : > "$P0/E6/SHA256.txt"; echo "E6: no folder $E6S on this MacBook; version 1 left no stop record here; E6/ holds an empty SHA256.txt (recorded, not a stop)"; fi
echo "=== 10. E7: the record of M6 on $TB at $TBC, copied in step 3"
test "$(cd "$P0/E7" && find . -type f | wc -l | tr -d " ")" = $NE7 && test -z "$(find "$P0/E7" -mindepth 1 ! -type f ! -type d)" || die "E7 is not the $NE7 files of the record, files and folders only"
test "$(lsa "$P0/E7" | tr "\n" " ")" = "final founder-delivery halt-1 halt-2 halt-3 halt-4 " || die "E7 is not final/, founder-delivery/ and halt-1/ to halt-4/"
(cd "$P0/E7" && find final founder-delivery halt-1 halt-2 halt-3 halt-4 -type f | LC_ALL=C sort | while IFS= read -r f; do shasum -a 256 "$f"; done) > "$T/e7.sha256"
test "$(h256 "$T/e7.sha256")" = $XE7 || die "the record of M6 on $TB at $TBC is not the one the review prompt was drafted on, $XE7"
cp "$T/e7.sha256" "$P0/E7/SHA256.txt"; (cd "$P0/E7" && shasum -a 256 -c --status SHA256.txt) || die "E7 does not match its SHA256.txt"
echo "E7: $NE7 files of $TB at $TBC, final/, founder-delivery/ and halt-1/ to halt-4/, listed in E7/SHA256.txt $XE7"
echo "=== 11. no key in what the reviewer reads"
if [ -n "$KSKIP" ]; then echo "no key file at $KF; the key search of step 11 is skipped (recorded)"; else
KEY=$(tr -d "\n\r" < "$KF"); test ${#KEY} -ge 20 || die "the key file does not hold a key"
grep -rlF -f <(printf "%s\n" "$KEY") "$P0/prompt" "$P0/E1" "$P0/E2" "$P0/E3" "$P0/E4" "$P0/E5" "$P0/E6" "$P0/E7" "$P0/repo" > "$T/hits" 2> "$T/kerr" && KRC=0 || KRC=$?; unset KEY
test $KRC -le 1 || die "the key search failed: $(head -n 2 "$T/kerr" | tr "\n" " ")"
NK=$(grep -c "" "$T/hits" || true); test "$NK" = 0 || die "$NK files hold the key itself; nothing goes to the reviewer"
echo "the key itself is in no file of the folder"; fi
echo "=== 12. prompt/SHA256.txt and the quotes of the review prompt"
(cd "$P0/prompt" && for f in $(LC_ALL=C ls); do shasum -a 256 "$f"; done; for m in ../E1/builder-files.sha256 ../E2/SHA256.txt ../E3/MANIFEST.sha256 ../E4/MANIFEST.sha256 ../E5/MANIFEST.sha256 ../E6/SHA256.txt ../E7/SHA256.txt; do shasum -a 256 "$m"; done) > "$T/SHA256.txt"
cp "$T/SHA256.txt" "$P0/prompt/SHA256.txt"; (cd "$P0/prompt" && shasum -a 256 -c --status SHA256.txt) || die "prompt/SHA256.txt does not check"
NP=$(cd "$P0/prompt" && ls | grep -vx SHA256.txt | wc -l | tr -d " "); test "$NP" = $NPX && test "$(grep -c "" "$P0/prompt/SHA256.txt")" = $((NP+7)) || die "prompt/SHA256.txt does not list every file of prompt/, the three manifests and the four lists"
cat > "$T/qc.pl" <<"GEN_m6_QC"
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
GEN_m6_QC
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
