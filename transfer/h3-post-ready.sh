cd ~ && bash -ec '
set -u
READY=1
RX0=608a8259c7a1c0b0fe31fd96f57e8e585c83d003a7ab3895f0eb831a5e58a4ca
die() { echo "STOP: $1"; exit 1; }
h256() { shasum -a 256 "$1" | cut -c1-64; }
hex64() { case "$1" in ""|*[!0-9a-f]*) return 1;; esac; test ${#1} -eq 64; }
nfi() { find "$1" -type f | wc -l | tr -d " "; }
nln() { if [ -f "$1" ]; then grep -c "" "$1" || true; else echo 0; fi; }
if [ "$READY" = 1 ]; then MODE="then, on a PASS, ready and Copilot asked (READY=1)"; else MODE="left a draft (READY=0)"; fi
echo "=== H3 Tier-2 review (review r1): the check of Phase 3B plan section 2C, the verdict posted on pull request 262, $MODE, as decivantiq (DEC-20261201-01 B31), version 2 (bash $BASH_VERSION)"
W=/Users/michaeldaley/builds/review-h3-r1; RP=/Users/michaeldaley/builds/review-h3-r1.md
H=65883f2f137efc7eff2ea47bc0cee27975216d80; B=af3099e187e8f87b9e751eade18f8641fd5ffd3c; PF=review-prompt-h3-antigravity-r1.md
PX=8c6fccbc0dd58a55097ac8ebb3189c7e9e3237dd760a911fb88c97f6517442c3; XPD=7541c3fc6265c2689e4abc093de1242aac30177ed4b936484ef3a5151940baad; XPB=71459c3987337d147dcd7eda9dd6a60ffb243e93695c88fdd052d78b118f1a43
XR=ff08c014c4b6735fde4315413c177a4e83592d9c890ce7562e75a73d473fe44d; HR1=29fe3a207676fd4846779ddc8fe28630e425eeba16cb81cad350af688c5391eb; XPT=9be4d1dd2f9bb35f67c882abe356212331a9934f900819e52c9948bc5af84cdb; XPS=a0e6edf02b3736b402b4bb40b8bcf787a1edb9753aa7de655fb115af9d976c13
XLI=72555b4450c07b7f99dad5024e86ae927d04a92a6e122dea0019470362d75d49; XBF=7667f043760c8d7d0cce353fec617e6645c0e2841247ef7ac3bafca098d529db; XE=ff933a4b63bf64e02c179fcd105a3255bb6324b824705dcad3a8f174b88144d3
XE3=9cc77de3c0f2409e4703ee8420868505075cf9e5ef8c091b357320454b2768c8; XE4=7989924cbd9abc4b98a47529ad312ad47c8d187055f47e339e303f54bfd5b47f
XM5=dcc78d431a7053177989c3f55ff64bfa4b6614bedd67e576636ed4c86df7db89; XM6=6f7cae69919d89462da2c843c208c7acc8951241784cfe054176c33aa3326cc5; XBR=529a2db121c33ed10c3b7302649fad2ff600f65029167e948274c2dcd52c631e
XB7=bf08424f5e6a53d56c158ce91d9eae425176da50d742dc8be00877024fd46b8b; XD7=2f74666d50f295773e56c63d9bc693c97b5d3e865b9c4687eb95a4c7d61cd6a6
G="env -u GH_TOKEN -u GITHUB_TOKEN gh"; R=MADVenturesLLC/madventures-tui; N=262; TB=claude/awesome-cray-vqrzbt; CB=7333000444; NI=18
hex64 "$RX0" || die "the SHA-256 of the report (RX0) is not set in this command; it is filled in only from the value the reviewer printed"
test -z "${CLAUDECODE:-}" || die "run this in a plain terminal, not inside an agent session"
test "$(uname -sm)" = "Darwin arm64" || die "run this on the MacBook"
for t in git perl gh shasum seq; do command -v $t >/dev/null || die "$t not found"; done
test -f "$RP" && test -d "$W" || die "no report at $RP or no folder at $W"
HNM="her"; HNM="${HNM}mes"; HP="[${HNM:0:1}]${HNM:1}"
hz() { NBG=$(ps -axo command= | grep -i -e "$HP" | grep -v -e chrome-devtools-mcp | wc -l | tr -d " ")
  echo "processes naming $HNM, counts only: $NBG"; test "$NBG" = 0 || die "stop $HNM first: $NBG processes name it, and this command uses the decivantiq login (DEC-20261201-01 B18)$1"; }
hz ""
FAILS=""
fail() { echo "FAILED: $1"; FAILS="$FAILS; $1"; }
T=$(mktemp -d) || die "cannot make a temporary folder"; trap "rm -rf \"$T\"" EXIT
echo "=== 1. the report"
RX=$(h256 "$RP")
echo "report $RX, $(grep -c "" "$RP") lines, $(wc -c < "$RP" | tr -d " ") bytes"
test "$RX" = "$RX0" && echo "it is the SHA-256 the reviewer printed" || fail "the report is not the $RX0 the reviewer printed"
RK=$W.report-1-$(echo "$RX" | cut -c1-8).md
if [ ! -e "$RK" ]; then cp -p "$RP" "$RK" && chmod a-w "$RK" || die "cannot keep a copy of the report at $RK"; fi
test "$(h256 "$RK")" = "$RX" && echo "a read-only copy of this report is kept at $RK" || fail "the kept copy at $RK is not this report"
echo "=== 2. the folder the reviewer read"
test "$(git -C "$W/repo" rev-parse HEAD)" = $H && echo "repo/ at $H" || fail "repo/ is not at $H"
GS=$(git --no-optional-locks -C "$W/repo" status --porcelain) || GS="git status failed"
test -z "$GS" && echo "repo/ clean" || { echo "$GS" | head -20; fail "repo/ is not clean: the reviewer left a change"; }
RW=$(find "$W/prompt" "$W/E1" "$W/E2" "$W/E3" "$W/E4" "$W/E5" "$W/E6" "$W/E7" -perm -200 | head -n 5)
NR=$(find "$W/prompt" "$W/E1" "$W/E2" "$W/E3" "$W/E4" "$W/E5" "$W/E6" "$W/E7" "$W/logs" "$W/scratch" ! -type f ! -type d | head -n 5)
test -z "$RW$NR" && echo "prompt/ and E1 to E7 read-only, as your setup left them; no link or other special file in them or in logs/ and scratch/" || fail "writable or special entries under the folder: $(echo $RW $NR)"
cat > "$T/exp-a" <<"EXP"
472f3179c20f7f41c0e3feb5a65842bf3774cf6df01e8684a3ea86dcd811bce0  2026-08-12-phase-3a-runtime-foundation-design.md
400ae9b9b3bb83cf63a6432f04a11cfd6142e9530bdc80d36a941f7ec85e08e2  2026-08-12-phase-3a-runtime-foundation.md
da8f4c8c35f617898368b340d710188686c9dc9faf2b23c4a6b284c1bb4d93fc  2026-09-19-phase-3b-live-tui-integration-design.md
a48bf5457bf17cf5d554e541c5bb3609efacf6ad170ad6e56950b829a4269ccc  2026-09-19-phase-3b-live-tui-integration.md
0879ede2d3b07e137d1f3d5f75c131285277b44e61f1305d3d0d59da64f1dbca  AGENTS.md
249e80e8e76c2168495353128569b63eff7a7d1bd321fc26156b749a4a8a9cf7  DEC-20261013-03-tests-4-6-ruling.md
e4148fde243d15508513fbf22b58584c519d1d842ca7fefb016d266bf6f08f61  DEC-20261015-03-m20-checkpoint-closure.md
7cecc6c1d08a2a199bc12b1677e77641fd6b9757df2f17351602e58bebd19e43  DEC-20261015-05-phase-3a-process.md
863f0b7bff5e7cc662bfc43084120d6fff39af07daa3117521bc85f887b8d3c9  DEC-20261016-02-task46-correction.md
e5299202a83ad37e11fd619231422b41fc43779308531b62ae6a5cf06ee3c6b7  DEC-20261020-01-phase-3a-order-and-records.md
bafa95f9835c0d14d633ec882234b247ac3ff6841452a28d20332520f41a7ac5  DEC-20261023-01-standing-build-rules.md
fa0d114dbe3a37db38a7538e9a5c33da42755a47250d7ae4069233043c6ac85e  DEC-20261024-01-separation-pin-rule.md
86f1374492a833ce87ebdf81293c59e8805c547d8bc29e1aa682b17a769bcd8b  DEC-20261027-01-m22-execution-authorization.md
6f8f705fb9ea998a4029a240560c40cafb57ebe569494c53fee52d0d82db7c04  DEC-20261028-01-m22-checkpoint-closure.md
ec9a92c73db9aeaf5264f64b4446904df62fce147ae7bfafcc829aeab15b8bdd  DEC-20261031-01-agents-merge-rule.md
04342fa77200737b676e51c6523b9813665b3303150309025be40178d9699550  DEC-20261102-02-hardening-builds.md
011fb63332bd6c85bec4f9a9ec8a52e6805230dda690519a7406afcd371528c5  DEC-20261104-02-hardening-f-and-task58.md
319ba65b340696d66a655e21f648fed742a9c38bcbb1d876776abc27a27a9738  DEC-20261108-01-phase-3b-approval.md
38ec4066f5c9487547befc81e00b80b69126d9140f1e66c0a8dcb35e5fe815ef  DEC-20261108-02-phase-3b-builder-qualification.md
d90d48718bc4ea6056af6f011f797a78eddcfd14e7111f15f823085c4388bca0  DEC-20261108-03-addendum-10-second-verdict.md
e2d28cbd12485e9025c928403eb7beead9552ee378b023ddf5bc9e18febe00df  DEC-20261108-03-addendum-11-governed-build.md
e04b54065b0f0bb465b2d14e14a39f3b31f9cb34a874f6f8210a7d7e74a8c1c1  DEC-20261108-03-addendum-2-codex-harness.md
f2a0ef1063379902935760d9517b68d532cabf6e24699cdebb789681f78ce15e  DEC-20261108-03-addendum-3-image-tool.md
e817470aea6be2c176d4ae75856fd793ef982bd28c9eb793df9c9038a5c1dfbc  DEC-20261108-03-addendum-4-sandbox-halt.md
e86e94a62c7067e4656114afe1713c1478814ffe446d1ffcc8b788accfc3ff3d  DEC-20261108-03-addendum-5-own-work.md
24cef0ed5c968aa80ada586e473526d0f4f0b1de1331eba1d5a35051b1254ac9  DEC-20261108-03-addendum-6-names-in-text.md
2381ba7b2b3778d4548b64120fe8198e3076e3c25fe28ce64965bf1c8fb902a0  DEC-20261108-03-addendum-9-first-verdict.md
10cdc674ce746568c963aa2c5c34c95a69d9960ea469438b044bfb5fe4b9e9de  DEC-20261108-03-phase-3b-h1.md
90e2f541fd0a232390ca0554067a2de8b37f15c933016eafe40ebde2cd2eff17  DEC-20261108-04-addendum-1-corrections.md
d373235e424bd7fbe4c1c5b1c5f4954eb1b02165db4e1365d9cfa1533aa93b29  DEC-20261108-04-phase-3b-standing-commission.md
bc32595bc609e22fdff2712b3fb6e4744840e5f1330a38d3955ce684ea7bea49  DEC-20261112-01-h1-records-and-merge.md
3151cb9e178e918f0c07f5a4eb9931fa9d529debedf0ad4d91f5999844883da7  DEC-20261112-02-model-record.md
829248f1e2557ddbcfd33d6456f7056bfce73a008791cb88caa9660a5d979d29  DEC-20261112-03-addendum-2-gate-repeat.md
41e27eafc24a2eef238c080d1374b90fbe22d609f4ef5cbb66e07cccb5b347a5  DEC-20261113-01-h2-records-and-merge.md
6bffc2c18927b90f4b5042f312947e5d39853ca53404a58a51b4602eb45652b8  DEC-20261114-01-madv-surface-release.md
5bf1d2353fa44fd4c346ce0207286eaba0726e42fb4314af4c2fb2aa5fe5ccd6  DEC-20261115-01-madv-surface-0.1.1-records.md
24f76dbb631d6058e81ccff93d3c9fecb11521b5a876c687ec0da1ee0f9e0a23  DEC-20261115-02-addendum-3-phase-1-record-check.md
45131b839e0365a83462b3ee297007789ffe11cefc1a545a96784b85a1012bf4  DEC-20261115-02-addendum-4-key-check-and-clause-1.md
5d8bd4a446d8b3120bddbc34dc11a5fdf83e3a07d9efcd04fbd7b8efdad8d22b  DEC-20261115-02-phase-3b-m0.md
252afc6bf85fb92a43e9b33cbbf718103a3c6060bdd04ffab9e2885b43d8c721  DEC-20261117-01-linux-runtime-after-pr40304.md
5cd930a3f2dbb8f3a85c63cfba5ed95f8088418ee132e89872d57e63fad75666  DEC-20261123-01-addendum-1-environment-values-in-logs.md
b7ff8171407289c4b4db9be9c76dfa049fdd8b0fe4f80076613f9aa6b48e43f7  DEC-20261123-01-addendum-3-first-verdict.md
e0f08199567641f47eba567ac0653bfc8f1ed9315b3ddfca8074d535b294cb8e  DEC-20261123-01-madv-surface-admission-records-and-m1.md
3a6259589ad33fd82f207560ca81b138516b4ce967e38523ec592b35c4cce3ac  DEC-20261125-01-m1-records-and-m2.md
78e2bed03efd2e466a224f4186971d06c51e7fb85e0b22f0db0e639cd99a4d97  DEC-20261127-01-m2-records-and-m3.md
c5da9b23faed303ae523e7d8e5ddd9132476c9d2488f359bc6a33247fa68f8c4  DEC-20261129-01-m3-records-and-m4.md
80b79a44aaf9932b9d412e0ea1a6610fb00ea61a7943a5532c5eacc9331c66b4  DEC-20261201-01-m4-records-and-h3.md
2dcff5987b35e4a1e7c60e1b9229f32f7ebca58376ea0af0d39ba2b6ef647689  b4-count.mjs
3b6589907775c8b8fb8d9b13281171450b77ed4db4d0e00a578e7885aa2fd43f  builder-prompt-h3-codex-macbook.md
c1834dcc689e94cf57fb123a09a0600225d8e97b428c648f14276136e3dd383f  h2-record-check.mjs
62b6ee2aa0266307b5260af52e05170586977a1cfbb5482c75ed6138a5af0ecc  h3-deliver-v1.sh
5337284eb6bd1a589fd61988b4be2e025a6f9105f5656e727e358002e31771b8  h3-deliver-v2.sh
c50bc6ae33f36a86b0dfefb0942a815a3befc29466414df3cd57c6710b73af24  phase-3b-m4-build-log.md
ddfb4426ab3e99ed68e1fa59f8e25df54c6d94138fcd79e33c430fefe241249f  phase-3b-m4-evidence.md
7541c3fc6265c2689e4abc093de1242aac30177ed4b936484ef3a5151940baad  pr-262-description.md
285581fa4b594e79b3e8e54ed0b105d5bd62b63c46d7704038730d0422c29c2b  resume-h3-1-cleanup-wait.md
8c6fccbc0dd58a55097ac8ebb3189c7e9e3237dd760a911fb88c97f6517442c3  review-prompt-h3-antigravity-r1.md
EXP
cat > "$T/exp-b" <<"EXP"
7667f043760c8d7d0cce353fec617e6645c0e2841247ef7ac3bafca098d529db  ../E1/builder-files.sha256
ff933a4b63bf64e02c179fcd105a3255bb6324b824705dcad3a8f174b88144d3  ../E2/SHA256.txt
9cc77de3c0f2409e4703ee8420868505075cf9e5ef8c091b357320454b2768c8  ../E3/MANIFEST.sha256
7989924cbd9abc4b98a47529ad312ad47c8d187055f47e339e303f54bfd5b47f  ../E4/MANIFEST.sha256
dcc78d431a7053177989c3f55ff64bfa4b6614bedd67e576636ed4c86df7db89  ../E5/MANIFEST.sha256
6f7cae69919d89462da2c843c208c7acc8951241784cfe054176c33aa3326cc5  ../E6/MANIFEST.sha256
529a2db121c33ed10c3b7302649fad2ff600f65029167e948274c2dcd52c631e  ../E6/break-record.txt
EXP
cat > "$T/exp-c" <<"EXP"
bf08424f5e6a53d56c158ce91d9eae425176da50d742dc8be00877024fd46b8b  ../E7/break-record.txt
2f74666d50f295773e56c63d9bc693c97b5d3e865b9c4687eb95a4c7d61cd6a6  ../E7/logs/1a/break.diff
DISK  ../E7/logs/1a/broken-test.log
DISK  ../E7/logs/1a/waits.log
DISK  ../E7/logs/install.log
8ca647e0dbff968760cfb7427a866f29ba308b86e158b10689be7cd31e33469c  ../E7/patches/1a.patch
adf8d47f6f35d07c3ca80f04ef939a9a83f6154bdf4bb89297ba886586c756fe  ../E7/patches/1b.patch
db1db46b4006bf664b179eb042e79a24f09ed37e175a1b8fdba25e436bd5e28a  ../E7/patches/4.1.patch
7607d31ee08b903e57ad4997843b63df02d4581a8ef25ac0ce11ac91c4405c1e  ../E7/patches/4.2.patch
c066805a0330693cbf78827dad99adc24cebceebe3d7d5498f8644325c25806a  ../E7/patches/4.3.patch
9f38f0a5f426c14e62d06ee2069fa96d93d640da0001e4477984a03a753bbde2  ../E7/patches/4.4.patch
d68742e5639c1cfeb724d8be92671305dc54c315e9cf9a1bd867ad49e2e0d198  ../E7/patches/4.5.patch
EXP
{ cat "$T/exp-a" "$T/exp-b"; while read -r x n; do if [ "$x" = DISK ]; then echo "$(h256 "$W/E7/${n#../E7/}")  $n"; else echo "$x  $n"; fi; done < "$T/exp-c"; } > "$T/exp-prompt"
if cmp -s "$T/exp-prompt" "$W/prompt/SHA256.txt"; then echo "prompt/SHA256.txt is the list your setup wrote: 76 lines, SHA-256 $(h256 "$W/prompt/SHA256.txt") (73 lines pinned here; the lines of the three logs of E7 that no signed text pins are read from E7 and printed below)"; else diff "$T/exp-prompt" "$W/prompt/SHA256.txt" | head -20; fail "prompt/SHA256.txt is not the list your setup wrote"; fi
(cd "$W/prompt" && shasum -a 256 -c --status SHA256.txt) && test "$(nfi "$W/prompt")" = 58 && test "$(h256 "$W/prompt/$PF")" = $PX && echo "prompt/: 57 texts and SHA256.txt, every one matching, with every manifest of E1 to E6, the break record and the twelve files of E7; the review prompt is $PX" || fail "prompt/ does not match its SHA256.txt, holds other files, or the review prompt is not $PX"
(cd "$W/E1/logs" && for f in $(LC_ALL=C ls -A); do echo "$(shasum -a 256 "$f" | cut -c1-64)  $(wc -c < "$f" | tr -d " ")  $f"; done) > "$T/li" || true
test "$(h256 "$T/li")" = $XLI && echo "E1/logs/: the 456 builder logs your delivery indexed, $XLI" || fail "E1/logs/ are not the 456 logs your delivery indexed, $XLI"
test "$(h256 "$W/E1/pr/h3-halt-1-report.md") $(h256 "$W/E1/pr/h3-report.md") $(h256 "$W/E1/pr/pr-body.md") $(h256 "$W/E1/pr/pr-title.txt")" = "$HR1 $XR $XPB $XPT" && test "$(nfi "$W/E1/pr")" = 4 && echo "E1/pr/: the halt report, the final report, pr-body.md and pr-title.txt, each its signed SHA-256" || fail "E1/pr/ is not the four builder files"
test "$(h256 "$W/E1/prompt-SHA256.txt")" = $XPS && (cd "$W/prompt" && shasum -a 256 -c --status ../E1/prompt-SHA256.txt) && echo "E1/prompt-SHA256.txt: $XPS, whose two texts match those in prompt/" || fail "E1/prompt-SHA256.txt is not $XPS, or does not pass against the signed texts in prompt/"
(cd "$W/E1" && find logs pr prompt-SHA256.txt -type f | LC_ALL=C sort | while IFS= read -r f; do shasum -a 256 "$f"; done) > "$T/bf" || true
cmp -s "$T/bf" "$W/E1/builder-files.sha256" && test "$(h256 "$W/E1/builder-files.sha256")" = $XBF && test "$(nfi "$W/E1")" = 462 && echo "E1/builder-files.sha256: every file of E1 by its SHA-256, 461 lines, $XBF" || fail "E1/builder-files.sha256 is not $XBF, the list of the files of E1, or E1 holds another file"
(cd "$W/E2" && shasum -a 256 -c --status SHA256.txt) && test "$(h256 "$W/E2/SHA256.txt")" = $XE && test "$(nfi "$W/E2")" = 9 && echo "E2 unchanged: 8 transcripts, 4 of them under corrected/, SHA256.txt $XE" || fail "E2 does not match its SHA256.txt $XE, or holds another file"
(cd "$W/E3/logs" && shasum -a 256 -c --status ../MANIFEST.sha256) && test "$(h256 "$W/E3/MANIFEST.sha256")" = $XE3 && test "$(nfi "$W/E3")" = $(( $(nln "$W/E3/MANIFEST.sha256") + 1 )) && echo "E3 unchanged: MANIFEST.sha256 $XE3" || fail "E3 does not match its manifest $XE3, or holds another file"
(cd "$W/E4/logs" && shasum -a 256 -c --status ../MANIFEST.sha256) && test "$(h256 "$W/E4/MANIFEST.sha256")" = $XE4 && test "$(nfi "$W/E4")" = $(( $(nln "$W/E4/MANIFEST.sha256") + 1 )) && echo "E4 unchanged: MANIFEST.sha256 $XE4" || fail "E4 does not match its manifest $XE4, or holds another file"
(cd "$W/E5" && shasum -a 256 -c --status MANIFEST.sha256) && test "$(h256 "$W/E5/MANIFEST.sha256")" = $XM5 && test "$(nfi "$W/E5")" = $(( $(nln "$W/E5/MANIFEST.sha256") + 1 )) && test ! -e "$W/E5/main-record" && echo "E5 unchanged: MANIFEST.sha256 $XM5, without main-record/, as your setup left it" || fail "E5 does not match its manifest $XM5, holds another file, or holds main-record/"
(cd "$W/E6" && shasum -a 256 -c --status MANIFEST.sha256) && test "$(h256 "$W/E6/MANIFEST.sha256")" = $XM6 && test "$(h256 "$W/E6/break-record.txt")" = $XBR && test "$(nfi "$W/E6")" = $(( $(nln "$W/E6/MANIFEST.sha256") + 2 )) && echo "E6 unchanged: MANIFEST.sha256 $XM6, break-record.txt $XBR" || fail "E6 does not match its manifest $XM6 or break-record.txt $XBR, or holds another file"
test ! -e "$W/E7/MANIFEST.sha256" && test "$(h256 "$W/E7/break-record.txt") $(h256 "$W/E7/logs/1a/break.diff")" = "$XB7 $XD7" && test "$(nfi "$W/E7")" = 12 && test "$(grep -c "  [.][.]/E7/" "$W/prompt/SHA256.txt")" = 12 && echo "E7 unchanged: its twelve files, each as prompt/SHA256.txt lists it, with no manifest; break-record.txt $XB7, logs/1a/break.diff $XD7 and the seven patches of version 1 pinned here; no signed text pins logs/install.log $(h256 "$W/E7/logs/install.log"), logs/1a/waits.log $(h256 "$W/E7/logs/1a/waits.log") or logs/1a/broken-test.log $(h256 "$W/E7/logs/1a/broken-test.log")" || fail "E7 is not the twelve files of the first attempt of break 1a that your setup copied"
test -d "$W/logs" && test -d "$W/scratch" || fail "logs/ or scratch/ is missing"
echo "logs/: $(nfi "$W/logs") files; scratch/: $(nfi "$W/scratch") files; hidden files there, not counted and not checked: $(find "$W/logs" "$W/scratch" -mindepth 1 -maxdepth 1 -name ".*" | sed "s|^$W/||" | tr "\n" " ")"
test -z "$(find "$W/logs" "$W/scratch" -mindepth 1 ! -type f)" || fail "logs/ or scratch/ holds something other than files"
cat > "$T/qc.pl" <<"PL"
use strict; use warnings;
my ($root, $report, $head) = @ARGV;
open(my $fh, "<", $report) or die "cannot read the report\n"; my @L = <$fh>; close $fh;
my %kw = (1 => "identity", 2 => "verdict", 3 => "findings", 4 => "what you executed", 5 => "the mutations", 6 => "the check", 7 => "every log", 8 => "anything", 9 => "disagreements");
my ($ok, $bad, $uns, $lst, $sec) = (0, 0, 0, 0, 0); my @fails;
sub nope { $bad++; push @fails, "report line " . ($_[0] + 1) . ": " . $_[1]; }
sub head { my ($l, $k) = @_; return 0 unless $l =~ /^\s*(?:#+\s*)?(?:\*\*)?\s*(\d+)\\?[.)]\s*(?:\*\*)?\s*(.*)/; return ($1 == $k && index(lc($2), $kw{$k}) == 0) ? 1 : 0; }
sub slurp { my $p = shift; return undef unless -f $p; open(my $h, "<", $p) or return undef; local $/; my $t = <$h>; close $h; $t = "" unless defined $t; $t .= "\n" if length($t) && substr($t, -1) ne "\n"; return $t; }
sub blob { my $p = shift; open(my $e, ">&", \*STDERR) or return undef; open(STDERR, ">", "/dev/null"); my $o = open(my $g, "-|", "git", "-C", "$root/repo", "cat-file", "blob", "$head:$p"); open(STDERR, ">&", $e); return undef unless $o; local $/; my $t = <$g>; return undef unless close($g); $t = "" unless defined $t; $t .= "\n" if length($t) && substr($t, -1) ne "\n"; return $t; }
sub trimt { my $s = shift; $s =~ s/[ \t]+\n/\n/g; return $s; }
for my $i (0 .. $#L) { nope($i, "a control character or a carriage return, which cannot be posted and read back verbatim") if $L[$i] =~ /[\x00-\x08\x0b-\x1f\x7f]/; }
{ my $all = join("", @L); if (!utf8::decode($all)) { $bad++; push @fails, "the report is not valid UTF-8, which GitHub would change"; } }
for (my $i = 0; $i < @L; $i++) {
  my $l = $L[$i];
  $sec++ if $sec < 9 && head($l, $sec + 1);
  if ($l =~ /^[ \t]*>[ \t>]*(`{3,}|~{3,})/) { nope($i, "a fence inside a block quote, which HOW TO QUOTE does not allow"); next; }
  if ($l =~ /^[ \t]*>?[ \t]*(?:\*\*|__)?Source(?:\*\*|__)?:/) {
    if ($l !~ /^[ \t]*Source: \S+[ \t]*$/) { nope($i, "a Source line not in the form Source: <path>"); next; }
    if (!($i + 1 < @L && $L[$i+1] =~ /^[ \t]*`{3,}[^`]*$/)) { nope($i, "a Source line not directly followed by an opening fence of backticks"); }
    next;
  }
  next unless $l =~ /^([ \t]*)(`{3,}|~{3,})(.*)$/;
  my ($ws, $fence, $info) = ($1, $2, $3);
  my $ch = substr($fence, 0, 1); my $n = length($fence);
  next if $ch eq "`" && index($info, "`") >= 0;
  my $open = $i; my $j = $i + 1;
  while ($j < @L) { last if $L[$j] =~ /^[ \t]*(`{3,}|~{3,})[ \t]*$/ && substr($1, 0, 1) eq $ch && length($1) >= $n; $j++; }
  if ($j >= @L) { nope($open, "a fence that is never closed"); last; }
  $i = $j;
  if ($ch ne "`") { nope($open, "a block fenced with tildes; HOW TO QUOTE asks for backticks"); next; }
  if ($ws =~ /\t/) { nope($open, "a fence indented with a tab"); next; }
  my $ind = length($ws); my @c = @L[$open+1 .. $j-1];
  for (@c) { my $k = 0; $k++ while $k < $ind && substr($_, $k, 1) eq " "; $_ = substr($_, $k); }
  my $content = join("", @c);
  my $src = ($open > 0 && $L[$open-1] =~ /^[ \t]*Source: (\S+)[ \t]*$/) ? $1 : undef;
  if (grep { /^(`+)/ && length($1) >= $n } @c) { nope($open, "a line inside the block begins with as many backticks as its fence"); next; }
  if ($content =~ /\x1b/) { nope($open, "a quoted line holds a terminal escape sequence"); next; }
  if (!defined $src) {
    if ($sec == 7 && $content =~ /\S/ && !grep { /\S/ && !/^[0-9a-f]{64}  (?:logs|scratch)\/[A-Za-z0-9][A-Za-z0-9._-]*$/ } @c) { $lst++; next; }
    $uns++; push @fails, "report line " . ($open + 1) . ": a fenced block with no Source line directly above it"; next;
  }
  if ($content !~ /\S/) { nope($open, "an empty block"); next; }
  if ($src =~ m{(?:^|/)\.\.?(?:/|$)} || $src =~ m{//} || $src =~ m{^/}) { nope($open, "a source with an empty, . or .. part: $src"); next; }
  if ($src =~ m{^repo/(.+):(\d+)-(\d+)$}) {
    my ($p, $a, $b) = ($1, $2, $3); my $t = blob($p);
    if (!defined $t) { nope($open, "no file repo/$p at the head"); next; }
    my @fl = split(/(?<=\n)/, $t);
    if ($a < 1 || $b < $a || $b > @fl) { nope($open, "lines $a-$b are not lines of repo/$p, which has " . scalar(@fl)); next; }
    my $want = join("", @fl[$a-1 .. $b-1]);
    if ($want eq $content) { $ok++ } else { nope($open, "the block is not repo/$p lines $a-$b at the head" . (trimt($want) eq trimt($content) ? " (equal if spaces at line ends are ignored)" : "")); }
    next;
  }
  if ($src !~ m{^(?:logs/[^/]+|scratch/[^/]+|E[12567]/.+|E[34]/logs/[^/]+|prompt/[^/]+)$}) { nope($open, "a source not in a form of HOW TO QUOTE: $src"); next; }
  my $t = slurp("$root/$src");
  if (!defined $t) { nope($open, "no such file $src"); next; }
  if (index("\n" . $t, "\n" . $content) >= 0) { $ok++ } else { nope($open, "the block is not in $src as contiguous lines" . (index("\n" . trimt($t), "\n" . trimt($content)) >= 0 ? " (found if spaces at line ends are ignored)" : "")); }
}
if ($ok == 0) { $bad++; push @fails, "no quoted block at all"; }
print "quote check: $ok quoted blocks found in their sources; $bad faults; $uns fenced blocks without a Source line; $lst fenced listings in section 7, not quotes\n";
print "  $_\n" for @fails;
exit(($bad + $uns) ? 1 : 0);
PL
cat > "$T/sec.pl" <<"PL"
use strict; use warnings;
my ($mode, $report, @a) = @ARGV;
my %kw = (1 => "identity", 2 => "verdict", 3 => "findings", 4 => "what you executed", 5 => "mutations", 6 => "check", 7 => "log", 8 => "anything", 9 => "disagreements");
sub head { my ($l, $k) = @_; return 0 unless $l =~ /^\s*(?:#+\s*)?(?:\*\*)?\s*(\d+)\\?[.)]\s*(?:\*\*)?\s*(.*)/; my ($n, $x) = ($1, lc($2)); $x =~ s/^(?:the|every)\s+//; return ($n == $k && index($x, $kw{$k}) == 0) ? 1 : 0; }
open(my $fh, "<", $report) or die "cannot read the report\n"; my @L = <$fh>; close $fh;
my @in = (0) x @L; my $f = "";
for my $i (0 .. $#L) {
  if ($f eq "") { if ($L[$i] =~ /^[ \t]*(`{3,}|~{3,})(.*)$/ && !(substr($1, 0, 1) eq "`" && index($2, "`") >= 0)) { $f = $1; $in[$i] = 1; } }
  else { $in[$i] = 1; $f = "" if $L[$i] =~ /^[ \t]*(`{3,}|~{3,})[ \t]*$/ && substr($1, 0, 1) eq substr($f, 0, 1) && length($1) >= length($f); }
}
my (%at, %atx);
for my $i (0 .. $#L) { next if $in[$i]; for my $k (1 .. 9) { next unless head($L[$i], $k); push @{$at{$k}}, $i; push @{$atx{$k}}, $i if $L[$i] =~ /^\s*#/; } }
my $useatx = 1; for my $k (1 .. 9) { $useatx = 0 unless $atx{$k}; }
my %h = $useatx ? %atx : %at;
my @pos; my $good = 1; my $prev = -1;
for my $k (1 .. 9) { my @p = $h{$k} ? @{$h{$k}} : (); if (@p != 1) { $good = 0; push @pos, "$k:" . (@p ? join("+", map { $_ + 1 } @p) : "none"); next; } push @pos, "$k:" . ($p[0] + 1); $good = 0 if $p[0] <= $prev; $prev = $p[0]; }
if ($mode eq "heads") { print "sections at report lines (section:line): @pos\n"; exit($good ? 0 : 1); }
exit 1 unless $good;
sub span { my ($k, $wh) = @_; my $s = $h{$k}[0]; my $e = $k < 9 ? $h{$k+1}[0] : scalar(@L); my $st = $wh ? $s : $s + 1; return ($st .. $e - 1); }
if ($mode eq "sec") { print @L[span($a[0], 0)]; exit 0; }
if ($mode eq "verdict") {
  my %v;
  for my $i (span(2, 1)) { next if $in[$i]; my $l = $L[$i]; next if $l =~ /PASS, FAIL|FAIL or INCONCLUSIVE/; if ($l =~ /^[^A-Za-z]*(?:overall\s+)?verdict[^A-Za-z]*([A-Za-z]+)/i) { my $w = $1; $v{$w} = 1 if $w =~ /^(?:PASS|FAIL|INCONCLUSIVE)$/; } }
  for my $i (span(2, 0)) { next unless $L[$i] =~ /\S/; my $x = $L[$i]; $x =~ s/[*_`#>.:\s]//g; $v{$x} = 1 if $x =~ /^(?:PASS|FAIL|INCONCLUSIVE)$/; last; }
  print join(" ", sort keys %v), "\n"; exit 0;
}
if ($mode eq "items") {
  my $t = join("", map { $in[$_] ? "\n" : $L[$_] } span(2, 0));
  while ($t =~ /Item[*_\s]+(\d+)[*_\s]*\(([^)]*)\)[*_:\s`]*(PASS|FAIL|INCONCLUSIVE)\b/g) { print "$1 $3\n"; }
  exit 0;
}
if ($mode eq "findings") {
  my @i3 = grep { !$in[$_] } span(3, 0); my (@mf, @mn, @mt);
  for my $i (@i3) { my $l = $L[$i];
    if ($l =~ /^(?:#{1,6}[ \t]+|[-*+][ \t]+)?(?:\*\*|__)?Finding[ \t]+(\d+)\b/) { push @mf, [$i, $1]; }
    elsif ($l =~ /^(?:#{1,6}[ \t]+)?(?:\*\*|__)?(\d+)[.)](?:\*\*|__)?[ \t]/) { push @mn, [$i, $1]; }
    elsif ($l =~ /^\|[ \t]*(?:\*\*)?(?:Finding[ \t]+)?(\d+)(?:\*\*)?[ \t]*\|/) { push @mt, [$i, $1]; } }
  my @m = @mf ? @mf : @mn ? @mn : @mt;
  if (!@m) { my $t = join(" ", map { $L[$_] } grep { $L[$_] =~ /\S/ } @i3); if ($t =~ /^[^A-Za-z]*none[^A-Za-z]*$/i) { print "none\n"; } else { print "BAD no numbered finding, and not the word none\n"; } exit 0; }
  my $end = (span(3, 0))[-1] + 1;
  for my $k (0 .. $#m) {
    my ($s, $num) = @{$m[$k]}; my $e = $k < $#m ? $m[$k+1][0] : $end; my @E = grep { !$in[$_] } ($s .. $e - 1);
    my (%lab, %hd, %all);
    for my $i (@E) { my $l = $L[$i]; $lab{$1} = 1 while $l =~ /Classification[*_:\s`]*(SUBSTANTIVE|ADVISORY|NOT COUNTING)\b/g; $all{$1} = 1 while $l =~ /\b(SUBSTANTIVE|ADVISORY|NOT COUNTING)\b/g; }
    $hd{$1} = 1 while $L[$s] =~ /\b(SUBSTANTIVE|ADVISORY|NOT COUNTING)\b/g;
    my @c = %lab ? keys %lab : %hd ? keys %hd : keys %all;
    print @c == 1 ? "$num $c[0]\n" : "BAD finding $num: not one classification (" . join(" or ", sort @c) . ")\n";
  }
  exit 0;
}
if ($mode eq "s7") {
  my $w = $a[0]; my %has;
  for my $d ("logs", "scratch") { opendir(my $dh, "$w/$d") or die "cannot read $d\n"; for my $n (readdir($dh)) { push @{$has{$n}}, $d if $n !~ /^\./ && -f "$w/$d/$n"; } closedir($dh); }
  for my $i (span(7, 0)) {
    my $x = $L[$i]; $x =~ s/[`*]//g; $x =~ s/__//g; $x =~ s/\s+\z//;
    my @hx = ($x =~ /(?<![0-9A-Fa-f])([0-9a-f]{64})(?![0-9A-Fa-f])/g);
    my @lx = grep { length($_) != 64 || /[A-F]/ } ($x =~ /(?<![0-9A-Fa-f])([0-9A-Fa-f]{40,})(?![0-9A-Fa-f])/g);
    my @p = map { my $q = $_; $q =~ s/\.+$//; $q } ($x =~ m{(?<![\w/.-])((?:logs|scratch)/[A-Za-z0-9][A-Za-z0-9._-]*)}g);
    next unless @hx || @lx || @p;
    if (!@p && @hx == 1 && !@lx) { for my $t ($x =~ /(?<![\w\/.-])([A-Za-z0-9][A-Za-z0-9._-]*)/g) { $t =~ s/\.+$//; next if $t eq $hx[0]; push @p, map { "$_/$t" } @{$has{$t}} if $has{$t}; } }
    print +(@hx == 1 && !@lx && @p == 1) ? "OK $p[0] $hx[0]\n" : "BAD $x\n";
  }
  exit 0;
}
die "unknown mode\n";
PL
echo "=== 3. the quotes"
QO=$(perl "$T/qc.pl" "$W" "$RP" $H) || fail "a quoted block is not in its source, breaks HOW TO QUOTE, or has no Source line"
echo "$QO"; QN=$(echo "$QO" | sed -n "s/^quote check: \([0-9]*\) quoted.*/\1/p")
echo "=== 4. the sections, and section 7: every log and script by SHA-256"
SH=$(perl "$T/sec.pl" heads "$RP") && echo "$SH" || { echo "$SH"; grep -n -E "^[[:space:]]*([#*_]|[0-9])" "$RP" | cut -c1-90 | head -80; die "the nine sections of FINAL REPORT were not found once each and in order by their headings; nothing was posted; send this output to the drafting assistant"; }
perl "$T/sec.pl" s7 "$RP" "$W" > "$T/s7p" || die "section 7 could not be read; nothing was posted; send this output to the drafting assistant"
grep "^BAD " "$T/s7p" | sed "s/^BAD /  not one file with one 64-character SHA-256: /" | cut -c1-200 || true
if grep -q "^BAD " "$T/s7p"; then fail "section 7 has a line that does not pair one file with one 64-character SHA-256"; fi
grep "^OK " "$T/s7p" | cut -d" " -f2,3 | LC_ALL=C sort -u > "$T/listed" || true
for d in logs scratch; do for f in $(cd "$W/$d" && find . -mindepth 1 -maxdepth 1 -type f ! -name ".*" | sed "s|^\./||" | LC_ALL=C sort); do if ! cut -d" " -f1 "$T/listed" | grep -qxF "$d/$f"; then echo "  NOT LISTED WITH A SHA-256: $d/$f, which is $(h256 "$W/$d/$f")"; fail "$d/$f is not listed with a SHA-256"; fi; done; done
while read -r n x; do if [ ! -f "$W/$n" ]; then echo "  LISTED BUT MISSING: $n"; fail "$n is listed but missing"; elif [ "$(h256 "$W/$n")" != "$x" ]; then echo "  SHA-256 DIFFERS: $n is $(h256 "$W/$n"), listed $x"; fail "$n differs from its listed SHA-256"; fi; done < "$T/listed"
LN=$(grep -c "" "$T/listed" || true); NLL=$(grep -c "^logs/" "$T/listed" || true); NLS=$(grep -c "^scratch/" "$T/listed" || true)
echo "files listed with a 64-character SHA-256: $LN ($NLL in logs/, $NLS in scratch/); files in logs/ and scratch/: $(( $(nfi "$W/logs") + $(nfi "$W/scratch") ))"
RRL=$(ls -1 "$W/logs" | grep -i -e compact -e reread -e re-read || true)
echo "re-read logs by name (compact, reread, re-read): $(echo "$RRL" | grep -c . || true)"
for f in $RRL; do grep -q "$PX" "$W/logs/$f" && echo "re-read log $f shows the prompt SHA-256" || fail "re-read log $f does not show the prompt SHA-256"; done
echo "=== 5. no token or key in the report"
TKR="gh[pousr]_[A-Za-z0-9]{30,}|github_pat_[A-Za-z0-9_]{20,}|sk-ant-[A-Za-z0-9_-]{20,}|sk-cp-[A-Za-z0-9_-]{16,}|sk-[A-Za-z0-9]{32,}|AKIA[0-9A-Z]{16}|xox[abprs]-[A-Za-z0-9-]{10,}|(^|[^A-Za-z0-9_])sk-[A-Za-z0-9_.-]{8,}"
TK=$(grep -cE "$TKR" "$RP" || true)
echo "token-shaped lines: $TK"; test "$TK" = 0 || fail "the report has a token-shaped line"
echo "=== 6. what the report states (sections 1 to 3)"
echo "lines naming the head $H: $(grep -c "$H" "$RP" || true)"
V=$(perl "$T/sec.pl" verdict "$RP") || V=""
echo "overall verdict as stated: $V"
case "$V" in PASS|FAIL|INCONCLUSIVE) ;; *) fail "section 2 does not state one overall verdict";; esac
perl "$T/sec.pl" items "$RP" > "$T/items" || true
echo "items: $(tr "\n" " " < "$T/items")"
IOK=0; test "$(cut -d" " -f1 "$T/items" | tr "\n" " ")" = "$(seq 1 $NI | tr "\n" " ")" && IOK=1 || fail "section 2 does not give items 1 to $NI, in order, each once with PASS, FAIL or INCONCLUSIVE"
perl "$T/sec.pl" findings "$RP" > "$T/fd" || true
echo "findings, by number and classification: $(tr "\n" ";" < "$T/fd")"
FOK=0; NH=0
if [ ! -s "$T/fd" ] || grep -q "^BAD" "$T/fd"; then fail "section 3 does not give each finding, numbered from 1, one classification: SUBSTANTIVE, ADVISORY or NOT COUNTING"
elif [ "$(cat "$T/fd")" = none ]; then FOK=1; echo "section 3 says none"
else NH=$(grep -c "" "$T/fd"); test "$(cut -d" " -f1 "$T/fd" | tr "\n" " ")" = "$(seq 1 $NH | tr "\n" " ")" && FOK=1 || fail "the findings of section 3 are not numbered 1 to $NH in order"; fi
CL=""; if [ "$NH" -gt 0 ]; then CL=$(cut -d" " -f2- "$T/fd" | tr "\n" ";"); fi
NS=$(grep -c " SUBSTANTIVE$" "$T/fd" || true); NA=$(grep -c " ADVISORY$" "$T/fd" || true); NN=$(grep -c " NOT COUNTING$" "$T/fd" || true)
echo "findings by classification: SUBSTANTIVE $NS, ADVISORY $NA, NOT COUNTING $NN"
NF=$(grep -c " FAIL$" "$T/items" || true); NIC=$(grep -c " INCONCLUSIVE$" "$T/items" || true)
if [ "$IOK" != 1 ] || [ "$FOK" != 1 ]; then echo "verdict consistency not checked, as the items or the findings did not parse"; elif [ "$NS" -gt 0 ] || [ "$NF" -gt 0 ]; then test "$V" = FAIL || fail "an item fails or a finding is SUBSTANTIVE, but the overall verdict is not FAIL"; elif [ "$NIC" -gt 0 ]; then test "$V" = INCONCLUSIVE || fail "an item is INCONCLUSIVE, but the overall verdict is not INCONCLUSIVE"; else test "$V" = PASS || fail "every item passes and no finding is SUBSTANTIVE, but the overall verdict is not PASS"; fi
test -z "$FAILS" || die "the check failed$FAILS; nothing was posted"
echo "SECTION_2C_CHECK: PASSED on report $RX: $QN quoted blocks found, $LN files listed with a matching SHA-256"
echo "=== the verdict"
NIP=$(grep -c " PASS$" "$T/items" || true)
echo "classifications in order: $CL; failing items: $(grep " FAIL$" "$T/items" | cut -d" " -f1 | tr "\n" " " || true); inconclusive items: $(grep " INCONCLUSIVE$" "$T/items" | cut -d" " -f1 | tr "\n" " " || true)"
if [ "$NH" = 0 ]; then FTX="no finding"; else FTX="$NH findings: $NS SUBSTANTIVE, $NA ADVISORY and $NN NOT COUNTING"; fi
test "$V:$NIP:$NH:$NS:$NA:$NN:$NLL:$NLS" = "PASS:18:3:0:3:0:24:4" || die "the report does not give what the Founder read in the reviewer output: PASS, 18 items PASS, 3 findings all ADVISORY, 24 logs and 4 scripts listed; it gives $V, $NIP items PASS, $NH findings ($NS SUBSTANTIVE, $NA ADVISORY, $NN NOT COUNTING), $NLL logs and $NLS scripts; nothing was posted; send this output to the drafting assistant"
for s in "2213 pass" "6 fail" apps/madv-agent/test/model-client.test.ts apps/madv-agent/test/cli.test.ts 127.0.0.1; do grep -qF -- "$s" "$RK" || die "the report does not hold $s, which the note this command posts says it reports; nothing was posted; send this output to the drafting assistant"; done
echo "the report gives what the Founder read: PASS, 18 items PASS, 3 findings all ADVISORY, 24 logs and 4 scripts listed, and the six failures the note names"
if [ "$V" = PASS ]; then
  test "$NIP" = $NI && test "$NS" = 0 || die "the report states PASS, but not every item passes or a finding is SUBSTANTIVE; nothing was posted; send this output to the drafting assistant"
  echo "VERDICT PASS: ITEMS 1 TO $NI PASS; $FTX; NO SUBSTANTIVE FINDING"
else
  echo "VERDICT $V: of items 1 to $NI, $NIP PASS, $NF FAIL and $NIC INCONCLUSIVE; $FTX. It is posted as it stands; the pull request stays a draft, as under DEC-20261201-01 B31 a verdict other than PASS returns to the Founder"
fi
echo "=== GitHub, before posting"
hz "; one may have started while this command ran; nothing was posted"
test "$($G api user --jq .login)" = decivantiq || die "gh login is not decivantiq"
PRS=$($G api repos/$R/pulls/$N --jq "[.state,(.draft|tostring),.head.sha,.base.ref,.user.login]|join(\" \")") || die "cannot read pull request $N; nothing was posted"
test "$PRS" = "open true $H main decivantiq" || die "pull request $N is not an open draft by decivantiq at $H against main ($PRS); nothing was posted; send this output to the drafting assistant"
test "$($G api repos/$R/commits/main --jq .sha)" = $B || die "main has moved from $B; nothing was posted; send this output to the drafting assistant"
test "$($G api repos/$R/compare/$B...$H --jq "[.status,(.ahead_by|tostring),(.behind_by|tostring),(.files|length|tostring)]|join(\" \")")" = "ahead 11 0 29" || die "the head is not 11 commits ahead of $B with 29 paths; nothing was posted"
test "$($G api -H "Accept: application/vnd.github.raw" "repos/$R/contents/transfer/$PF?ref=$TB" | shasum -a 256 | cut -c1-64)" = $PX || die "the review prompt on the transfer branch is not $PX; nothing was posted"
test "$($G api -H "Accept: application/vnd.github.raw" "repos/$R/contents/transfer/h3/delivery/pr-body.md?ref=$TB" | shasum -a 256 | cut -c1-64)" = $XPB || die "transfer/h3/delivery/pr-body.md is not $XPB; nothing was posted"
test "$($G api repos/$R/pulls/$N --jq .body | perl -0777 -pe "s/\r//g; s/\s+\z//" | shasum -a 256 | cut -c1-64)" = $XPD || die "the description is not pr-body.md $XPB as posted, $XPD; nothing was posted"
echo "pull request $N: open draft by decivantiq at $H, 11 commits and 29 paths on main, which is still $B; the description is the one your delivery command posted; the review prompt on the transfer branch matches"
test "$($G api "repos/$R/pulls/$N/reviews?per_page=100" --jq length)" = 0 || die "a review exists on pull request $N; nothing was posted; send this output to the drafting assistant"
test "$($G api "repos/$R/pulls/$N/comments?per_page=100" --jq length)" = 0 || die "a review comment exists on pull request $N; nothing was posted; send this output to the drafting assistant"
CM0=$($G api --paginate "repos/$R/issues/$N/comments?per_page=100" --jq ".[]|\"\(.id) \(.user.login)\"") || die "could not list the comments on pull request $N; nothing was posted"
CM0=$(printf "%s\n" "$CM0" | tr "\n" " " | sed "s/ *$//")
test "$CM0" = "$CB github-actions[bot]" || die "pull request $N does not hold only the code-review quote $CB by github-actions (found: $CM0); nothing was posted; send this output to the drafting assistant"
echo "no review, no review comment, and no comment but the code-review quote $CB by github-actions, on pull request $N"
cat > "$T/split.pl" <<"PL"
use strict; use warnings;
my ($rp, $dir, $max) = @ARGV;
open(my $fh, "<", $rp) or die "cannot read report\n"; my @L = <$fh>; close $fh;
my (@u, @uh); my $cur = ""; my $curh = 1; my $in = "";
for my $l (@L) {
  if ($in eq "") {
    if ($l =~ /^ {0,3}#{1,6} /) { if (length($cur)) { push @u, $cur; push @uh, $curh; $cur = ""; } $curh = 1; }
    elsif ($l =~ /^[ \t]*(`{3,}|~{3,})/) { $in = $1; }
  } elsif ($l =~ /^[ \t]*(`{3,}|~{3,})[ \t]*\r?$/ && substr($1, 0, 1) eq substr($in, 0, 1) && length($1) >= length($in)) { $in = ""; $cur .= $l; next; }
  $cur .= $l;
  if ($in eq "" && $l =~ /^\s*$/) { push @u, $cur; push @uh, $curh; $cur = ""; $curh = 0; }
}
if (length($cur)) { push @u, $cur; push @uh, $curh; }
my (@secs, @cs);
for my $k (0 .. $#u) { if ($uh[$k] && @cs) { push @secs, [@cs]; @cs = (); } push @cs, $u[$k]; }
push @secs, [@cs] if @cs;
my @parts; my $p = "";
for my $s (@secs) {
  my $t = join("", @$s);
  if (length($p) + length($t) <= $max) { $p .= $t; next; }
  if (length($t) <= $max) { push @parts, $p if length($p); $p = $t; next; }
  for my $x (@$s) { die "a paragraph is longer than one comment\n" if length($x) > $max; if (length($p) + length($x) > $max) { push @parts, $p if length($p); $p = ""; } $p .= $x; }
}
push @parts, $p if length($p);
for my $i (0 .. $#parts) { open(my $o, ">", "$dir/part" . ($i + 1)) or die "cannot write\n"; print $o $parts[$i]; close $o; }
print scalar(@parts), "\n";
PL
cat > "$T/same.pl" <<"PL"
use strict; use warnings;
local $/; open(my $a, "<", $ARGV[0]) or exit 1; open(my $b, "<", $ARGV[1]) or exit 1;
my $x = <$a>; my $y = <$b>; $x = "" unless defined $x; $y = "" unless defined $y; $x =~ s/\s+\z//; $y =~ s/\s+\z//;
exit($x eq $y ? 0 : 1);
PL
NP=$(perl "$T/split.pl" "$RK" "$T" 56000) || die "the report could not be split; nothing was posted"
PARTS=""; for i in $(seq 1 $NP); do PARTS="$PARTS $T/part$i"; done
cat $PARTS | cmp -s - "$RK" || die "the parts do not join to the report; nothing was posted"; test "$(cat $PARTS | shasum -a 256 | cut -c1-64)" = "$RX0" || die "the parts do not join to the report $RX0; nothing was posted"
TOT=$(grep -c "" "$RK"); BYT=$(wc -c < "$RK" | tr -d " ")
if [ "$V" != PASS ]; then NRS="This verdict is not PASS, so it returns to the Founder, and this command leaves the pull request a draft."; elif [ "$READY" = 1 ]; then NRS="The reviewer reports that its own run of bare bun test at the head ended with 2213 pass and 6 fail. The six are in apps/madv-agent/test/model-client.test.ts and apps/madv-agent/test/cli.test.ts, which H3 does not change; the reviewer attributes them to a proxy of its harness that answered their requests to 127.0.0.1. The same tests passed in the runs of the Founder on both certification hosts and in CI at the head. The Founder accepts the PASS and records those failures in the act that records the merge of H3. This command marks it ready once the checks at the head have passed."; else NRS="This command leaves it a draft: the Founder rules on how the findings count before it is marked ready."; fi
NOTE="Tier-2 review of Phase 3B slice H3 under DEC-20261201-01 B20 item 2 and B31, at the exact head, from the review prompt with SHA-256 $PX (transfer/$PF on branch $TB of $R), run in Antigravity on the MacBook of the Founder. The report records the harness and the model as the harness showed them. The check of Phase 3B plan section 2C that the Founder ran on the MacBook passed on this report, the first the reviewer saved: each of its $QN quoted blocks is in the log, script, evidence file, prompt text or repository lines it names; each of the $LN files in the reviewer log and scratch folders is listed with a matching SHA-256; the review clone is at the head and clean; and the prompt, the description and the seven evidence folders are unchanged. The report gives $V, with $NIP of items 1 to $NI PASS, $NF FAIL and $NIC INCONCLUSIVE, and $FTX. Under DEC-20261201-01 B31 only a posted PASS at the exact head, after these checks, lets this pull request be marked ready; a FAIL, or any SUBSTANTIVE finding, returns to the Founder; it merges only by the merge authorization of the Founder naming its exact head and every review and review comment on it, by merge commit. $NRS"
for i in $(seq 1 $NP); do test $(( $(wc -c < "$T/part$i") + ${#NOTE} + 1200 )) -le 65000 || die "part $i is too long for one comment; nothing was posted"; done
echo "the report: $TOT lines, $BYT bytes, in $NP part(s); CHECKS_OK: posting as decivantiq"
C=""; START=1; VL=""
for i in $(seq 1 $NP); do
  PT="$T/part$i"; PH=$(h256 "$PT"); PL=$(grep -c "" "$PT")
  if [ $i = 1 ]; then
    { printf "TIER-2 REVIEW VERDICT: MADVenturesLLC/madventures-tui#%s (part 1 of %s)\n\n" $N $NP
      printf "Reviewer id: antigravity\nHead reviewed: %s\nVerdict: %s; %s of items 1 to %s PASS, %s FAIL, %s INCONCLUSIVE; %s\n" $H $V $NIP $NI $NF $NIC "$FTX"
      printf "Report SHA-256: %s (%s lines, %s bytes), as saved on the MacBook of the Founder at %s\n" $RX $TOT $BYT "$RP"
      printf "%s\n" "$NOTE"
      if [ $NP = 1 ]; then printf "The report is posted verbatim below in one part, lines 1 to %s, SHA-256 %s.\n\n" $((START+PL-1)) $PH; else printf "The report is posted verbatim in %s parts, split between sections or paragraphs and outside quoted blocks. This part holds lines 1 to %s, SHA-256 %s. The parts joined in order are the report byte for byte.\n\n" $NP $((START+PL-1)) $PH; fi; } > "$T/h$i"
  else
    { printf "TIER-2 REVIEW VERDICT, CONTINUED: MADVenturesLLC/madventures-tui#%s (part %s of %s)\n\n" $N $i $NP
      printf "Head reviewed: %s\nReport SHA-256: %s. Continues comment %s from line %s of the report, to line %s; this part SHA-256 %s.\n\n" $H $RX $C $START $((START+PL-1)) $PH; } > "$T/h$i"
  fi
  cat "$T/h$i" "$PT" > "$T/b$i"
  START=$((START+PL))
  C=$($G api repos/$R/issues/$N/comments -F body=@"$T/b$i" --jq .id) || die "posting part $i reported a failure; check pull request $N, do not run this again, and send this output to the drafting assistant"
  echo "POSTED part $i: $C"; eval "C$i=$C"; VL="$VL $C"
done
VL=$(echo $VL)
OKV=1
for i in $(seq 1 $NP); do
  eval "CI=\$C$i"; HL=$(grep -c "" "$T/h$i")
  $G api repos/$R/issues/comments/$CI --jq .body | tail -n +$((HL + 1)) > "$T/g$i" || true
  perl "$T/same.pl" "$T/g$i" "$T/part$i" || { echo "MISMATCH: comment $CI differs from part $i"; OKV=0; }
  test "$($G api repos/$R/issues/comments/$CI --jq "[.user.login,(.issue_url|split(\"/\")|last)]|join(\" \")")" = "decivantiq $N" || { echo "comment $CI is not by decivantiq on pull request $N"; OKV=0; }
done
[ $OKV = 1 ] || die "POSTED BUT NOT VERIFIED on pull request $N: $VL; the pull request is still a draft; do not run this again; send this output to the drafting assistant"
echo "VERIFIED: each posted part equals its part of the report"
echo "VERDICT POSTED on pull request $N: $VL"
echo "=== the posted verdict, read back"
VR=$($G api --paginate "repos/$R/issues/$N/comments?per_page=100" --jq ".[]|(.body // \"\") as \$b|select(\$b|startswith(\"TIER-2 REVIEW VERDICT\"))|.id") || die "cannot read the comments on pull request $N; the verdict is posted ($VL) and the pull request is still a draft; send this output to the drafting assistant"
test "$(echo $VR)" = "$VL" || die "the verdict comments on pull request $N are not exactly $VL (found: $(echo $VR)); the pull request is still a draft; send this output to the drafting assistant"
OC=$($G api --paginate "repos/$R/issues/$N/comments?per_page=100" --jq ".[]|select(.user.login!=\"github-actions[bot]\")|.id") || die "cannot read the comments on pull request $N; the pull request is still a draft"
test "$(echo $OC)" = "$VL" || die "a comment other than the verdict and those of github-actions is on pull request $N (found: $(echo $OC)); the pull request is still a draft; send this output to the drafting assistant"
BC=$($G api --paginate "repos/$R/issues/$N/comments?per_page=100" --jq ".[]|select(.user.login==\"github-actions[bot]\")|.id") || die "cannot read the comments on pull request $N; the pull request is still a draft"
echo "comments: the verdict $VL; by github-actions: $(echo $BC)"
echo "POSTED $V AT $H: comments $VL, together the report $RX"
if [ "$V" != PASS ]; then echo "VERDICT $V POSTED: the pull request stays a draft; under DEC-20261201-01 B31 it returns to the Founder; nothing more is done. Send this whole output to the drafting assistant."; exit 0; fi
if [ "$READY" != 1 ]; then echo "READY=0: the pull request stays a draft; nothing more is done. Send this whole output to the drafting assistant."; exit 0; fi
echo "=== the checks at the head"
P=""
for i in $(seq 1 90); do
  P=$($G api "repos/$R/commits/$H/check-runs?per_page=100&filter=latest" --jq "[.check_runs[]|select(.app.slug!=\"cursor\" and .status!=\"completed\")]|length") || P=x
  echo "checks still running (Cursor not counted): $P"; [ "$P" = 0 ] && break; sleep 20
done
test "$P" = 0 || die "checks still running after 30 minutes; the verdict is posted and the pull request is still a draft; send this output to the drafting assistant"
echo "--- every check run at the head (latest):"
$G api "repos/$R/commits/$H/check-runs?per_page=100&filter=latest" --jq ".check_runs[]|\"\(.id) | \(.name) | \(.status) | \(.conclusion) | \(.completed_at) | \(.app.slug)\"" || die "cannot list the check runs at $H; the pull request is still a draft"
for c in "Verify" "Verify (macOS)" "tui-chaos (ubuntu-24.04)" "tui-chaos (macOS)" "attribution-shape" "validate-code-review" "code-review" "CodeQL" "Analyze (actions)" "Analyze (javascript-typescript)" "Analyze (python)"; do
  s=$($G api "repos/$R/commits/$H/check-runs?per_page=100&filter=latest" --jq "[.check_runs[]|select(.name==\"$c\")|.conclusion]|if length==0 then \"missing\" elif all(.==\"success\") then \"success\" else \"bad\" end") || s=unread
  echo "$c: $s"; test "$s" = success || die "$c is $s; the verdict is posted and the pull request is still a draft; send this output to the drafting assistant"
done
test "$($G api repos/$R/commits/$H/status --jq "[.statuses[]|select(.context==\"code-review\")|.state][0]")" = success || die "the code-review status is not success; the pull request is still a draft"; echo "code-review status: success"
bad=$($G api "repos/$R/commits/$H/check-runs?per_page=100&filter=latest" --jq "[.check_runs[]|select(.app.slug!=\"cursor\")|select(.conclusion!=\"success\" and .conclusion!=\"skipped\" and .conclusion!=\"neutral\")|.name]|join(\", \")") || bad=unread
test -z "$bad" || die "a check did not succeed: $bad; the pull request is still a draft"; echo "every check other than any Cursor one succeeded or was skipped"
MS=""; for i in $(seq 1 30); do MS=$($G api repos/$R/pulls/$N --jq .mergeable_state) || MS=unread; echo "merge state: $MS"; [ "$MS" = clean ] && break; sleep 10; done
case "$MS" in clean) ;; *) die "merge state is $MS; the pull request is still a draft";; esac
test "$($G api "repos/$R/pulls/$N/reviews?per_page=100" --jq length)" = 0 || die "a review exists on pull request $N; the pull request is still a draft; send this output to the drafting assistant"
test "$($G api repos/$R/pulls/$N --jq "[.state,(.draft|tostring),.head.sha]|join(\" \")")" = "open true $H" || die "pull request $N is no longer an open draft at $H"
hz "; the verdict is posted and the pull request is still a draft"
echo CHECKS_OK
echo "=== ready"
for i in 1 2 3; do $G pr ready $N -R $R && break; sleep 15; done
test "$($G api repos/$R/pulls/$N --jq "[.state,(.draft|tostring),.head.sha]|join(\" \")")" = "open false $H" || die "pull request $N is not open and ready at $H; send this output to the drafting assistant"
echo "READY $N at $H at $($G api repos/$R/pulls/$N --jq .updated_at)"
sleep 15
test "$($G api "repos/$R/pulls/$N/reviews?per_page=100" --jq "[.[]|select(.user.login|startswith(\"copilot-pull-request-reviewer\"))]|length")" = 0 || die "a Copilot review already exists; send this output to the drafting assistant"
A0=$($G api "repos/$R/issues/$N/timeline?per_page=100" --jq "[.[]|select((.event==\"review_requested\" and .requested_reviewer.login==\"Copilot\") or .event==\"copilot_work_started\")]|length") || die "cannot read the timeline of pull request $N; it is ready; send this output to the drafting assistant"
if [ "${A0:-0}" -ge 1 ]; then
  echo "GitHub already requested Copilot at ready; no request made by this command"
else
  $G pr edit $N -R $R --add-reviewer @copilot && echo "REQUESTED with gh pr edit" || { echo "gh pr edit could not request Copilot; trying the REST call"; $G api -X POST repos/$R/pulls/$N/requested_reviewers -f "reviewers[]=copilot-pull-request-reviewer[bot]" --jq "[.requested_reviewers[].login]|join(\",\")" || die "could not request Copilot; the pull request is ready; send this output to the drafting assistant"; }
fi
CW=0
for i in $(seq 1 30); do
  CW=$($G api "repos/$R/issues/$N/timeline?per_page=100" --jq "[.[]|select(.event==\"copilot_work_started\")]|length") || CW=0
  [ "${CW:-0}" -ge 1 ] && break; sleep 10
done
test "${CW:-0}" -ge 1 || die "Copilot did not start within five minutes; the pull request is ready; send this output to the drafting assistant"
echo "COPILOT STARTED on pull request $N; when its review is in, send this whole output to the drafting assistant"
' || echo STOPPED
