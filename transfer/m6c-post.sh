cd ~ && bash -ec '
set -u
RX0=cf962505cf79185b1d8fe4eab9f0da94dcfd9ee7477a3de16420e3110cb599c4
VPIN=PASS:21:0:0:0:0:31:7:31
die() { echo "STOP: $1"; exit 1; }
h256() { shasum -a 256 "$1" | cut -c1-64; }
hex64() { case "$1" in ""|*[!0-9a-f]*) return 1;; esac; test ${#1} -eq 64; }
nfi() { find "$1" -type f | wc -l | tr -d " "; }
nln() { if [ -f "$1" ]; then grep -c "" "$1" || true; else echo 0; fi; }
echo "=== M6 correction, Tier-2 review (review c1, r1): the check of Phase 3B plan section 2C, and the report posted on pull request 264, which stays a draft, as decivantiq (DEC-20261215-01 B23; DEC-20261108-04 C7), version 1 (bash $BASH_VERSION)"
echo "GitHub writes this command makes, as decivantiq, and no other: (1) the report posted verbatim, after a note, as one or more comments on pull request 264."
echo "  It marks nothing ready, resolves no review thread, re-runs nothing, requests or cancels no reviewer, pushes nothing and edits nothing: under DEC-20261215-01 B23 and DEC-20261108-04 C7 pull request 264 stays a draft and is not merged in this correction."
echo "No exception to the check of plan section 2C: every value of section 7 must be the SHA-256 of its file, every quoted block must be in its source, and any fault stops this command before anything is posted."
echo "The report is the correction 1, by the reviewer, of its first report (SHA-256 ed40a876ee09fb28826b6aa5b1cf36db6139a6adfb029bb3bbdaa673162180d1), made under correction 1 of the Founder (SHA-256 95438e091dab87550bd5d1e047873292574216fe349ecd8d43516cfb72033aad), which changed no result."
W=/Users/michaeldaley/builds/review-m6-c1; RP=/Users/michaeldaley/builds/review-m6-c1.md
H=cefbef52bdc17b7b10d2292dbf88ae91d7a8922d; B=998bf121e7b83aeca6ed9c84618ccc632760dc82; XM=bf948c03a9cf58ef26f69535163e7ab42ad3fbfa; PF=review-prompt-m6-c1-antigravity-r1.md
PX=f5bdd2113fc03c5b647f5b85a74090855897c51a21a5b369e2fefcd871f3bf0a; XPD=a4a7ea5a4d8becbe22c32cdca0253cdd764f3de302778e03ef68ac58f060913d; XPB=c04080466973371a6c94fc3bfde91ada0f15bdb51db874dd5a326ae09434aa16
XPT=0dee2309d95c108fb34256470f8d3796030ae4498e27c70d64b292aa932d2bff; XR=fa85c38e0d64306c4d6c99dfe6c42acd56cb3201ba11aadfa4e50ca2a7eae7f3; XDB=fcf33dfbe13c2354bf0e1b063f9fb422747a46cee00b7420bceff2b81457b345
HR1=37f9f7485f4420c81c9b1fe221135eb2fc7bfbd4aabcc2611321d557208e251a; HR2=43609afc1f4cfcc80e4e313342dcdfccd46e44a9ce359fa25f116de6d7ceb132
HR3=5f4dd802b2d1ec4a2b87f53f987bae9821e8d7c315f8c3a01c270418405b720c; HR4=3506e901f61d10760b8075f0e34f5e95e1e7c967a9bd4ba4be36ae13f13809f6
XPS=a460d83ce21b6aa3503f46e0665093a02937644776e6bfb2394ede27e474c02a; XMS=8a8e18047d59cdd5cb217d4263c1da480a72874d18abd5ceecdcfb473753cac8; XLI=a71ba670773137e3db741fe8be9ebfded95e19f6f15c27bc56bcf15ffeff591d; NLG=220
XE3=43e80139159409f8b0ff744be1d97ca43d66c2dd9afeb3ae6e67c895567a6f75; XE4=4b33071fc399a51d2c006d4e19edea72da285a17cd3e9a0076366319764c3a46
XM5=be3c1e27b0ca7a7b6aa2839d6a86c0c676cabc09d046b4d713677b9f3a649b0b; XE6=a96fc73b8d9f12c06f2006d574e4eda5458b11c2b8ff0ad4e846024f005fccc4
CPF=4862827ae841be82254e524a22b1c9318be9e517258c37f496f3064fb5c137a7; XCV=85fc0dcfa8fd3f36d9fcb27754869c91cbc0c6c4923680b4e49c80754b01ac99; XIN=cb3d4d43f34f3f32edcf33be9d628849c63651efcffc659fb467c0f4dd1b096a
G="env -u GH_TOKEN -u GITHUB_TOKEN gh"; R=MADVenturesLLC/madventures-tui; N=264; BR=build/3b-m6-r1; TB=claude/awesome-cray-vqrzbt; NI=21
CMX="7700621105 github-actions[bot] 7714518725 decivantiq"; BOT=7700621105; VCM=7714518725; NCX=14
CIX="Analyze (actions);Analyze (javascript-typescript);Analyze (python);CodeQL;Verify;Verify (macOS);attribution-shape;code-review;fork-pr-notice;tui-chaos (macOS);tui-chaos (ubuntu-24.04);validate-code-review;"
hex64 "$RX0" || die "the SHA-256 of the report (RX0) is not set in this command; it is filled in only from the value the reviewer printed"
hex64 "$XIN" || die "the SHA-256 XIN in this command is not set"
case "$VPIN" in PASS:*|FAIL:*|INCONCLUSIVE:*) ;; *) die "what the Founder read in the reviewer output (VPIN) is not set in this command";; esac
test -z "${CLAUDECODE:-}${CODEX_SANDBOX:-}${CODEX_SANDBOX_NETWORK_DISABLED:-}${CODEX_THREAD_ID:-}" || die "run this in a plain terminal, not inside an agent session"
test "$(uname -sm)" = "Darwin arm64" || die "run this on the MacBook"
for t in git perl gh shasum seq; do command -v $t >/dev/null || die "$t not found"; done
test -f "$RP" && test -d "$W" || die "no report at $RP or no folder at $W"
HNM="her"; HNM="${HNM}mes"; HP="[${HNM:0:1}]${HNM:1}"
hz() { NBG=$(ps -axo command= | grep -i -e "$HP" | grep -v -e chrome-devtools-mcp | wc -l | tr -d " ")
  echo "processes naming $HNM, counts only: $NBG"; test "$NBG" = 0 || die "stop $HNM first, by its launch agent, or, if its launch agent is not loaded, quit its app: $NBG processes name it, and this command uses the decivantiq login (DEC-20261215-01 B13; DEC-20261129-01 B14; DEC-20261201-01 Addendum 1 B9)$1"; }
hz ""
FAILS=""
fail() { echo "FAILED: $1"; FAILS="$FAILS; $1"; }
T=$(mktemp -d) || die "cannot make a temporary folder"; trap "rm -rf \"$T\"" EXIT
echo "=== 1. the report"
RX=$(h256 "$RP")
echo "report $RX, $(grep -c "" "$RP") lines, $(wc -c < "$RP" | tr -d " ") bytes"
test "$RX" = "$RX0" && echo "it is the SHA-256 the reviewer printed" || fail "the report is not the $RX0 the reviewer printed"
KD=${W%/*}; KB=${W##*/}.report-
find "$KD" -maxdepth 1 -name "$KB*.md" | LC_ALL=C sort > "$T/kept"
while IFS= read -r k; do x=$(h256 "$k"); n=${k##*/}; echo "kept copy of an earlier run: $n, SHA-256 $x"; case "$n" in "$KB"[1-9]*-"$(echo "$x" | cut -c1-8)".md) ;; *) fail "the kept copy $n is not the report whose SHA-256 its name begins";; esac; done < "$T/kept"
RK=$(grep -e "-$(echo "$RX" | cut -c1-8)[.]md\$" "$T/kept" | head -n 1 || true)
NK=$(grep -c "" "$T/kept" || true)
if [ -z "$RK" ]; then RK=$W.report-$((NK + 1))-$(echo "$RX" | cut -c1-8).md; test ! -e "$RK" || die "$RK exists but was not listed"; cp -p "$RP" "$RK" && chmod a-w "$RK" || die "cannot keep a copy of the report at $RK"; fi
test "$(h256 "$RK")" = "$RX" && echo "a read-only copy of this report is kept at $RK" || fail "the kept copy at $RK is not this report"
TKR="gh[pousr]_[A-Za-z0-9]{30,}|github_pat_[A-Za-z0-9_]{20,}|sk-ant-[A-Za-z0-9_-]{20,}|sk-cp-[A-Za-z0-9_-]{16,}|sk-[A-Za-z0-9]{32,}|AKIA[0-9A-Z]{16}|xox[abprs]-[A-Za-z0-9-]{10,}|(^|[^A-Za-z0-9_])sk-[A-Za-z0-9_.-]{8,}"
TK=$(grep -cE "$TKR" "$RK" || true)
echo "token-shaped lines in the report: $TK"; test "$TK" = 0 || die "the report has $TK token-shaped lines; nothing of its text was printed and nothing was posted; send this output to the drafting assistant"
echo "=== 2. the folder the reviewer read"
test "$(git -C "$W/repo" rev-parse HEAD)" = $H && echo "repo/ at $H" || fail "repo/ is not at $H"
GS=$(git --no-optional-locks -c core.fsmonitor= -C "$W/repo" status --porcelain --untracked-files=all) || GS="git status failed"
test -z "$GS" && echo "repo/ clean" || { echo "$GS" | head -20; fail "repo/ is not clean: the reviewer left a change"; }
test ! -e "$W/E2" && test ! -e "$W/E7" && echo "no E2/ and no E7/, as your setup built the folder" || fail "the folder holds E2/ or E7/, which your setup did not make"
NTL=$(LC_ALL=C ls -A "$W" | grep -vx -e .DS_Store -e E1 -e E3 -e E4 -e E5 -e E6 -e logs -e prompt -e repo -e scratch | tr "\n" " " || true)
if [ -n "$NTL" ]; then echo "NOTE: the folder holds, besides E1 E3 E4 E5 E6 logs prompt repo scratch and any .DS_Store, entries your setup did not make, not checked and not posted: $NTL"; fi
RW=$(find "$W/prompt" "$W/E1" "$W/E3" "$W/E4" "$W/E5" "$W/E6" -perm -200 | head -n 5)
NR=$(find "$W/prompt" "$W/E1" "$W/E3" "$W/E4" "$W/E5" "$W/E6" "$W/logs" "$W/scratch" ! -type f ! -type d | head -n 5)
test -z "$RW$NR" && echo "prompt/, E1 and E3 to E6 read-only, as your setup left them; no link or other special file in them or in logs/ and scratch/" || fail "writable or special entries under the folder: $(echo $RW $NR)"
cat > "$T/exp-a" <<"EXP"
80a7a829c725468de42614376615af9f6c8cd76204f362af247dec86a8e9045c  2026-08-12-phase-3a-runtime-foundation-design.md
400ae9b9b3bb83cf63a6432f04a11cfd6142e9530bdc80d36a941f7ec85e08e2  2026-08-12-phase-3a-runtime-foundation.md
da8f4c8c35f617898368b340d710188686c9dc9faf2b23c4a6b284c1bb4d93fc  2026-09-19-phase-3b-live-tui-integration-design.md
a48bf5457bf17cf5d554e541c5bb3609efacf6ad170ad6e56950b829a4269ccc  2026-09-19-phase-3b-live-tui-integration.md
0879ede2d3b07e137d1f3d5f75c131285277b44e61f1305d3d0d59da64f1dbca  AGENTS.md
fd6d9ad9cc014f2bead775929e3d133583113283b41b669099c18e17eba25d1d  DEC-20261013-01-task45-execution-authorization.md
249e80e8e76c2168495353128569b63eff7a7d1bd321fc26156b749a4a8a9cf7  DEC-20261013-03-tests-4-6-ruling.md
314b3fc57e7f6d8ff2ebf281429760a7461729c01d3aa2e0e4465b513795431e  DEC-20261013-05-claude-code-2-1-296.md
2f84abda77be4e15143a09c47e0b75f0a4693b856937f3a8079e39ff34425927  DEC-20261014-02-task45-async-preflight.md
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
66388d9a15aa76343266bd9bd37cfb8105935f6a8982ed20863f3c7500804d0f  DEC-20261201-01-addendum-1-reinstall.md
80b79a44aaf9932b9d412e0ea1a6610fb00ea61a7943a5532c5eacc9331c66b4  DEC-20261201-01-m4-records-and-h3.md
0982407ccddd3a5e9e15f0ef65ccfa74754331a317493bab134850b298d00071  DEC-20261210-01-addendum-1-job-time-limits.md
826c527540e7682ce257491ab90579b88cb8240d247f1221b43300a3b278fbbd  DEC-20261210-01-addendum-2-governed-configuration.md
c03f650ab551c8146179d41d4cb13dc94716096b13aecf331ccc8f0a65ae5151  DEC-20261210-01-addendum-3-closing-after-failed-stream.md
ae43e5da5d5429f2f7cbae6997ec8891c03a4738c210c6c9f5e5d181d4a50f8e  DEC-20261210-01-addendum-4-record-reader-and-rollback-race.md
6c9f6151dec155ba6d13e017bb078c81a4fc2f66a1723ab55377c439b30ce6e9  DEC-20261210-01-addendum-5-model-in-the-configuration.md
a1798c0902d974acbc2ee67e64e2fbf0a93124588f6beffdd2e2ea5f29564873  DEC-20261210-01-h3-records-and-m6.md
72e5bb1c3a2133b81eea4997864ddf422f9b3caba30cffc4d0a8fd563e5d5236  DEC-20261212-01-host-facts-branch.md
d1cf9e44b2f18f61369d1344245e19eecb8bf515bae815077f04a61aa0e5bfca  DEC-20261213-01-addendum-1-first-configuration.md
ee47d33c89192e61e7fffd00a38752873b0074966dcb1f75d767e3788d36d48a  DEC-20261213-01-addendum-2-probe-findings.md
b3d16b636e4fa051dc6319cbd92628f64f6f9b746c35acf5f41f40cd3bc0c5df  DEC-20261213-01-governed-codex-0.177.4.md
b7d8fbf98c6e6347017b89bff99d3ed60e937462435095f56237883e571d2574  DEC-20261213-01-record-check-2-slice.mjs.txt
f2ce021892f8abfb7f547ca18cff495dffe11a6f01e8f69f9c0a7762a8aeb43c  DEC-20261214-01-m6-records.md
2039ca7f11259d0f983809848ed2eb969bcbab815033d0c8f005a33a484387a7  DEC-20261215-01-addendum-1-model-refused.md
8d72b1f10ef8131f5318c08a29dd15dda45c0e9616f8bbe3b152d52fb11c630a  DEC-20261215-01-m6-correction.md
b60676aa47b216c36d9080c884650943cdac93dd12109d2864ebcf0eb6887d8c  PLAN-OPEN-2-environment-allowlists.md
2dcff5987b35e4a1e7c60e1b9229f32f7ebca58376ea0af0d39ba2b6ef647689  b4-count.mjs
3b6589907775c8b8fb8d9b13281171450b77ed4db4d0e00a578e7885aa2fd43f  builder-prompt-h3-codex-macbook.md
1da054fef893e2974a4b16891231bf67c04cc19ba7bb44321126b24b92a2c59b  builder-prompt-h3-s2-codex-macbook.md
b2f4bb4b224689f3a693ea490a7cdd6c08e30ccc4fda022ffe8ddb48393a86a7  builder-prompt-m6-c1-codex-macbook.md
e83adc1506ee0ab713a87ac6f1fba63bf4004c675ce81f3c560200611ef3b9f3  builder-prompt-m6-codex-macbook.md
e5aee71be5835636cb23bcd6b36121b76e9be7f851a3889998c73f9be8df6ea8  m6-c1-setup.sh
1e275bc5a02731e19a6f97da05b8e84d37923bee46de131a1097e7eaf5fd0f25  m6-deliver-3.sh
991ba4432ac10806f1b4cff64b0f26bb35dda3171763df2f26506be6f57066b3  m6-deliver-4.sh
a6d0a542f535e971fb6d7d0dfd2dfd1f3a374faba96b6e7b2bed807137cece28  phase-3b-h3-build-log.md
92c5506fc8a5630eab095591b9fbdc8ae931ce7fd29618c7a94c44fc201691bd  phase-3b-h3-evidence.md
c50bc6ae33f36a86b0dfefb0942a815a3befc29466414df3cd57c6710b73af24  phase-3b-m4-build-log.md
ddfb4426ab3e99ed68e1fa59f8e25df54c6d94138fcd79e33c430fefe241249f  phase-3b-m4-evidence.md
4862827ae841be82254e524a22b1c9318be9e517258c37f496f3064fb5c137a7  pr-264-comment-7700621105.md
a4a7ea5a4d8becbe22c32cdca0253cdd764f3de302778e03ef68ac58f060913d  pr-264-description.md
a3c3bd247ae421a86589b9da7b6a3888d5e27e2079a2aa606bfbe235bcb22035  pr262-copilot-note-3.md
b2366a292b34ac789895e41b673ef7f42005d0c5dab08306b600f8b11964c8d3  record-check-2-slice.mjs
60f07cf8ba13794b401f935f6517113616c4a019971347a0e4a4d6ac4cd058c1  review-m6-r1-correction-1.md
f5bdd2113fc03c5b647f5b85a74090855897c51a21a5b369e2fefcd871f3bf0a  review-prompt-m6-c1-antigravity-r1.md
EXP
cat > "$T/exp-b" <<"EXP"
43e80139159409f8b0ff744be1d97ca43d66c2dd9afeb3ae6e67c895567a6f75  ../E3/MANIFEST.sha256
4b33071fc399a51d2c006d4e19edea72da285a17cd3e9a0076366319764c3a46  ../E4/MANIFEST.sha256
be3c1e27b0ca7a7b6aa2839d6a86c0c676cabc09d046b4d713677b9f3a649b0b  ../E5/MANIFEST.sha256
a96fc73b8d9f12c06f2006d574e4eda5458b11c2b8ff0ad4e846024f005fccc4  ../E6/SHA256.txt
EXP
{ cat "$T/exp-a"; echo "$(h256 "$W/E1/builder-files.sha256")  ../E1/builder-files.sha256"; cat "$T/exp-b"; } > "$T/exp-prompt"
if cmp -s "$T/exp-prompt" "$W/prompt/SHA256.txt"; then echo "prompt/SHA256.txt is the list your setup wrote: 89 lines, every one pinned here but that of E1/builder-files.sha256, which is checked with E1 below, SHA-256 $(h256 "$W/prompt/SHA256.txt")"; else diff "$T/exp-prompt" "$W/prompt/SHA256.txt" | head -20; fail "prompt/SHA256.txt is not the list your setup wrote"; fi
(cd "$W/prompt" && shasum -a 256 -c --status SHA256.txt) && test "$(nfi "$W/prompt")" = 85 && test "$(h256 "$W/prompt/$PF")" = $PX && echo "prompt/: 84 texts and SHA256.txt, every one matching, with every manifest and list of E1 and E3 to E6; the review prompt is $PX" || fail "prompt/ does not match its SHA256.txt, holds other files, or the review prompt is not $PX"
(cd "$W/E1/logs" && for f in $(LC_ALL=C ls -A); do echo "$(shasum -a 256 "$f" | cut -c1-64)  $(wc -c < "$f" | tr -d " ")  $f"; done) > "$T/li" || fail "E1/logs/ could not be read"
test "$(h256 "$T/li")" = $XLI && test "$(grep -c "" "$T/li")" = $NLG && echo "E1/logs/: the $NLG logs of the builder session that your delivery command indexed, $XLI" || fail "E1/logs/ are not the $NLG logs your delivery command indexed, $XLI"
test "$(h256 "$W/E1/pr/m6-c1-halt-1-report.md") $(h256 "$W/E1/pr/m6-c1-halt-2-report.md") $(h256 "$W/E1/pr/m6-c1-halt-3-report.md") $(h256 "$W/E1/pr/m6-c1-halt-4-report.md") $(h256 "$W/E1/pr/m6-c1-report.md") $(h256 "$W/E1/pr/pr-body.md") $(h256 "$W/E1/pr/pr-title.txt") $(h256 "$W/E1/pr/declined-breaks.txt")" = "$HR1 $HR2 $HR3 $HR4 $XR $XPB $XPT $XDB" && test "$(nfi "$W/E1/pr")" = 8 && echo "E1/pr/: the four halt reports, the final report, pr-body.md, pr-title.txt and declined-breaks.txt, each its signed SHA-256" || fail "E1/pr/ is not the eight builder files"
test "$(h256 "$W/E1/m6/SHA256.txt")" = $XMS && test "$(grep -c "" "$W/E1/m6/SHA256.txt")" = 3 && (cd "$W/E1/m6" && shasum -a 256 -c --status SHA256.txt) && test "$(nfi "$W/E1/m6")" = 4 && echo "E1/m6/: its three texts and SHA256.txt $XMS" || fail "E1/m6/ is not its three texts and the SHA256.txt $XMS"
test "$(h256 "$W/E1/prompt-SHA256.txt")" = $XPS && (cd "$W/prompt" && shasum -a 256 -c --status ../E1/prompt-SHA256.txt) && echo "E1/prompt-SHA256.txt: $XPS, whose texts match those in prompt/" || fail "E1/prompt-SHA256.txt is not $XPS, or does not pass against the signed texts in prompt/"
(cd "$W/E1" && find logs pr m6 prompt-SHA256.txt -type f | LC_ALL=C sort | while IFS= read -r f; do shasum -a 256 "$f"; done) > "$T/bf" || fail "the files of E1 could not be listed"
cmp -s "$T/bf" "$W/E1/builder-files.sha256" && test "$(nfi "$W/E1")" = $((NLG + 14)) && echo "E1/builder-files.sha256: every file of E1 by its SHA-256, $((NLG + 13)) lines, $(h256 "$W/E1/builder-files.sha256")" || fail "E1/builder-files.sha256 is not the list of the files of E1, or E1 holds another file"
(cd "$W/E3/logs" && shasum -a 256 -c --status ../MANIFEST.sha256) && test "$(h256 "$W/E3/MANIFEST.sha256")" = $XE3 && test "$(nfi "$W/E3")" = $(( $(nln "$W/E3/MANIFEST.sha256") + 1 )) && echo "E3 unchanged: MANIFEST.sha256 $XE3" || fail "E3 does not match its manifest $XE3, or holds another file"
(cd "$W/E4/logs" && shasum -a 256 -c --status ../MANIFEST.sha256) && test "$(h256 "$W/E4/MANIFEST.sha256")" = $XE4 && test "$(nfi "$W/E4")" = $(( $(nln "$W/E4/MANIFEST.sha256") + 1 )) && echo "E4 unchanged: MANIFEST.sha256 $XE4" || fail "E4 does not match its manifest $XE4, or holds another file"
(cd "$W/E5" && shasum -a 256 -c --status MANIFEST.sha256) && test "$(h256 "$W/E5/MANIFEST.sha256")" = $XM5 && test "$(nfi "$W/E5")" = $(( $(nln "$W/E5/MANIFEST.sha256") + 1 )) && test ! -e "$W/E5/main-record" && test ! -e "$W/E5/selftest-records" && echo "E5 unchanged: MANIFEST.sha256 $XM5, without main-record/ and selftest-records/, as your setup left it" || fail "E5 does not match its manifest $XM5, holds another file, or holds main-record/ or selftest-records/"
(cd "$W/E6" && shasum -a 256 -c --status SHA256.txt) && test "$(h256 "$W/E6/SHA256.txt")" = $XE6 && test "$(grep -c "" "$W/E6/SHA256.txt")" = 8 && test "$(nfi "$W/E6")" = 9 && test "$(LC_ALL=C ls -A "$W/E6" | tr "\n" " ")" = "SHA256.txt founder-delivery-4 " && echo "E6 unchanged: the 8 files of the record of your delivery on $TB at 33ba6b34, each as E6/SHA256.txt $XE6 lists it" || fail "E6 is not the 8 files of the record your setup copied, as E6/SHA256.txt $XE6 lists them"
test -d "$W/logs" && test -d "$W/scratch" || fail "logs/ or scratch/ is missing"
echo "logs/: $(nfi "$W/logs") files; scratch/: $(nfi "$W/scratch") files; hidden files there, not counted and not checked: $(find "$W/logs" "$W/scratch" -mindepth 1 -maxdepth 1 -name ".*" | sed "s|^$W/||" | tr "\n" " ")"
test -z "$(find "$W/logs" "$W/scratch" -mindepth 1 ! -type f)" || fail "logs/ or scratch/ holds something other than files"
cat > "$T/qc.pl" <<"PL"
use strict; use warnings;
my ($root, $report, $head) = @ARGV;
open(my $fh, "<", $report) or die "cannot read the report\n"; my @L = <$fh>; close $fh;
my %ti = (1 => "Identity and head", 2 => "Verdict", 3 => "Findings", 4 => "What you executed", 5 => "Mutations, breaks and attempts", 6 => "Checks by script", 7 => "Logs and scripts", 8 => "Not run or not verified", 9 => "Disagreements");
my ($ok, $bad, $uns, $lst, $sec) = (0, 0, 0, 0, 0); my @fails;
sub nope { $bad++; push @fails, "report line " . ($_[0] + 1) . ": " . $_[1]; }
sub head { my ($l, $k) = @_; return ($l eq "## $k. $ti{$k}\n") ? 1 : 0; }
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
  if ($src !~ m{^(?:logs/[^/]+|scratch/[^/]+|E[156]/.+|E[34]/logs/[^/]+|prompt/[^/]+)$}) { nope($open, "a source not in a form of HOW TO QUOTE: $src"); next; }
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
my %ti = (1 => "Identity and head", 2 => "Verdict", 3 => "Findings", 4 => "What you executed", 5 => "Mutations, breaks and attempts", 6 => "Checks by script", 7 => "Logs and scripts", 8 => "Not run or not verified", 9 => "Disagreements");
sub head { my ($l, $k) = @_; return ($l eq "## $k. $ti{$k}\n") ? 1 : 0; }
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
my %ish = map { $_ => 1 } map { @{$h{$_} || []} } (1 .. 9); my @oth = grep { !$in[$_] && $L[$_] =~ /^#/ && $_ != 0 && !$ish{$_} } (0 .. $#L);
if (!@L || $in[0] || $L[0] !~ /^#/ || $ish{0}) { $good = 0; unshift @pos, "title:none"; } else { unshift @pos, "title:1"; }
if (@oth) { $good = 0; push @pos, "; other lines beginning with # outside fenced blocks: " . join(" ", map { $_ + 1 } @oth); }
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
if ($mode eq "names") {
  my $t = join("", map { $in[$_] ? "\n" : $L[$_] } span(2, 0));
  while ($t =~ /Item[*_\s]+(\d+)[*_\s]*\(([^)]*)\)[*_:\s`]*(PASS|FAIL|INCONCLUSIVE)\b/g) { print "$1 $2\n"; }
  exit 0;
}
if ($mode eq "findings") {
  my @i3 = grep { !$in[$_] } span(3, 0); my (@mf, @mn, @mt);
  for my $i (@i3) { my $l = $L[$i];
    if ($l =~ /^(?:#{1,6}[ \t]+|[-*+][ \t]+)?(?:\*\*|__)?Finding[ \t]+(\d+)\b/) { push @mf, [$i, $1]; }
    elsif ($l =~ /^(?:#{1,6}[ \t]+)?(?:\*\*|__)?(\d+)[.)](?:\*\*|__)?[ \t]/) { push @mn, [$i, $1]; }
    elsif ($l =~ /^\|[ \t]*(?:\*\*)?(?:Finding[ \t]+)?(\d+)(?:\*\*)?[ \t]*\|/) { push @mt, [$i, $1]; } }
  my @m = @mf ? @mf : @mn ? @mn : @mt;
  my @lb; for my $i (@i3) { push @lb, [$i, $1, (defined $2 ? 1 : 0)] if $L[$i] =~ /^[ \t]*(?:[-*+][ \t]+)?(?:#{1,6}[ \t]+)?(?:\*\*|__)?(SUBSTANTIVE|ADVISORY|NOT COUNTING)(?:\*\*|__)?[ \t]*:[ \t]*(?:\*\*|__)?[ \t]*((?:\*\*|__)?none(?:\*\*|__)?[ \t]*\.?)?[ \t]*$/; }
  my %islb = map { $_->[0] => 1 } @lb;
  if (!@m) { my $t = join(" ", map { $L[$_] } grep { $L[$_] =~ /\S/ && !$islb{$_} } @i3); if ($t =~ /^[^A-Za-z]*none[^A-Za-z]*$/i || ($t eq "" && @lb && !grep { !$_->[2] } @lb)) { print "none\n"; } else { print "BAD no numbered finding, and not the word none\n"; } exit 0; }
  my $end = (span(3, 0))[-1] + 1;
  for my $k (0 .. $#m) {
    my ($s, $num) = @{$m[$k]}; my $e = $k < $#m ? $m[$k+1][0] : $end; for my $b (@lb) { $e = $b->[0] if $b->[0] > $s && $b->[0] < $e; } my @E = grep { !$in[$_] } ($s .. $e - 1);
    my (%lab, %hd, %all);
    for my $i (@E) { my $l = $L[$i]; $lab{$1} = 1 while $l =~ /Classification[*_:\s`]*(SUBSTANTIVE|ADVISORY|NOT COUNTING)\b/g; $all{$1} = 1 while $l =~ /\b(SUBSTANTIVE|ADVISORY|NOT COUNTING)\b/g; }
    $hd{$1} = 1 while $L[$s] =~ /\b(SUBSTANTIVE|ADVISORY|NOT COUNTING)\b/g;
    my @c = %lab ? keys %lab : %hd ? keys %hd : keys %all;
    my ($g) = grep { $_->[0] < $s } reverse @lb;
    if (!@c && $g) { if ($g->[2]) { print "BAD finding $num: under the label $g->[1], which says none\n"; next; } @c = ($g->[1]); }
    elsif (@c == 1 && $g && $g->[1] ne $c[0]) { print "BAD finding $num: classified $c[0] under the label $g->[1]\n"; next; }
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
QO=$(perl "$T/qc.pl" "$W" "$RK" $H) || fail "a quoted block is not in its source, breaks HOW TO QUOTE, or has no Source line"
echo "$QO"; QN=$(echo "$QO" | sed -n "s/^quote check: \([0-9]*\) quoted.*/\1/p")
echo "=== 4. the sections, and section 7: every log and script by SHA-256"
SH=$(perl "$T/sec.pl" heads "$RK") && echo "$SH" || { echo "$SH"; grep -n -E "^[[:space:]]*([#*_]|[0-9])" "$RK" | cut -c1-90 | head -80; die "the nine sections of FINAL REPORT were not found once each and in order by their headings; nothing was posted; send this output to the drafting assistant"; }
perl "$T/sec.pl" s7 "$RK" "$W" > "$T/s7p" || die "section 7 could not be read; nothing was posted; send this output to the drafting assistant"
grep "^BAD " "$T/s7p" | sed "s/^BAD /  not one file with one 64-character SHA-256: /" | cut -c1-200 || true
if grep -q "^BAD " "$T/s7p"; then fail "section 7 has a line that does not pair one file with one 64-character SHA-256"; fi
grep "^OK " "$T/s7p" | cut -d" " -f2,3 | LC_ALL=C sort -u > "$T/listed" || true
for d in logs scratch; do for f in $(cd "$W/$d" && find . -mindepth 1 -maxdepth 1 -type f ! -name ".*" | sed "s|^\./||" | LC_ALL=C sort); do if ! cut -d" " -f1 "$T/listed" | grep -qxF "$d/$f"; then echo "  NOT LISTED WITH A SHA-256: $d/$f, which is $(h256 "$W/$d/$f")"; fail "$d/$f is not listed with a SHA-256"; fi; done; done
while read -r n x; do if [ ! -f "$W/$n" ]; then echo "  LISTED BUT MISSING: $n"; fail "$n is listed but missing"; elif [ "$(h256 "$W/$n")" != "$x" ]; then echo "  SHA-256 DIFFERS: $n is $(h256 "$W/$n"), listed $x"; fail "$n differs from its listed SHA-256"; fi; done < "$T/listed"
LN=$(grep -c "" "$T/listed" || true); NLL=$(grep -c "^logs/" "$T/listed" || true); NLS=$(grep -c "^scratch/" "$T/listed" || true)
echo "files listed with a SHA-256: $LN ($NLL in logs/, $NLS in scratch/); files in logs/ and scratch/: $(( $(nfi "$W/logs") + $(nfi "$W/scratch") ))"
RRL=$(ls -1 "$W/logs" | grep -i -e compact -e reread -e re-read || true)
echo "re-read logs by name (compact, reread, re-read): $(echo "$RRL" | grep -c . || true)"
for f in $RRL; do grep -q "$PX" "$W/logs/$f" && echo "re-read log $f shows the prompt SHA-256" || fail "re-read log $f does not show the prompt SHA-256"; done
echo "=== 5. what the report states (sections 1 to 3)"
echo "lines naming the head $H: $(grep -c "$H" "$RK" || true)"
V=$(perl "$T/sec.pl" verdict "$RK") || V=""
echo "overall verdict as stated: $V"
case "$V" in PASS|FAIL|INCONCLUSIVE) ;; *) fail "section 2 does not state one overall verdict";; esac
perl "$T/sec.pl" items "$RK" > "$T/items" || true
echo "items: $(tr "\n" " " < "$T/items")"
IOK=0; test "$(cut -d" " -f1 "$T/items" | tr "\n" " ")" = "$(seq 1 $NI | tr "\n" " ")" && IOK=1 || fail "section 2 does not give items 1 to $NI, in order, each once with PASS, FAIL or INCONCLUSIVE"
perl "$T/sec.pl" names "$RK" > "$T/names" || true
if [ "$(h256 "$T/names")" = $XIN ]; then echo "item names: those the review prompt gives items 1 to $NI, each the words before its first parenthesis or colon"; else echo "item names as section 2 gives them:"; cat "$T/names"; fail "section 2 does not name items 1 to $NI as the review prompt names them (the words before the first parenthesis of each item, or before its colon where it has none), SHA-256 $XIN"; fi
perl "$T/sec.pl" findings "$RK" > "$T/fd" || true
echo "findings, by number and classification: $(tr "\n" ";" < "$T/fd")"
NGL=$(perl "$T/sec.pl" sec "$RK" 3 | grep -cE "^[[:space:]]*([-*+][[:space:]]+)?[*_]*(SUBSTANTIVE|ADVISORY|NOT COUNTING)[*_]*[[:space:]]*:" || true)
if [ "$NGL" -gt 0 ]; then fail "section 3 classifies findings by $NGL group labels above them, not on each finding; the Founder accepted that form for the second review of H3 only (2026-12-09), not for this report"; fi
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
CS="The report is the correction 1, by the reviewer, of its first report (SHA-256 ed40a876ee09fb28826b6aa5b1cf36db6139a6adfb029bb3bbdaa673162180d1), made under correction 1 of the Founder (SHA-256 95438e091dab87550bd5d1e047873292574216fe349ecd8d43516cfb72033aad), which changed no result."
echo "recorded, not checked: $CS"
echo "=== the verdict"
NIP=$(grep -c " PASS$" "$T/items" || true)
echo "classifications in order: $CL; failing items: $(grep " FAIL$" "$T/items" | cut -d" " -f1 | tr "\n" " " || true); inconclusive items: $(grep " INCONCLUSIVE$" "$T/items" | cut -d" " -f1 | tr "\n" " " || true)"
if [ "$NH" = 0 ]; then FTX="no finding"; else FTX="$NH findings: $NS SUBSTANTIVE, $NA ADVISORY and $NN NOT COUNTING"; fi
test "$V:$NIP:$NH:$NS:$NA:$NN:$NLL:$NLS:$QN" = "$VPIN" || die "the report does not give what the Founder read in the reviewer output, $VPIN (verdict, items PASS, findings, SUBSTANTIVE, ADVISORY, NOT COUNTING, logs listed, scripts listed, quoted blocks); it gives $V:$NIP:$NH:$NS:$NA:$NN:$NLL:$NLS:$QN; nothing was posted; send this output to the drafting assistant"
echo "the report gives what the Founder read: $VPIN (verdict, items PASS, findings, SUBSTANTIVE, ADVISORY, NOT COUNTING, logs listed, scripts listed, quoted blocks)"
if [ "$V" = PASS ]; then
  for s in "2274 pass" "0 fail"; do grep -qF -- "$s" "$RK" || die "the report does not hold $s, which the note this command posts says it reports; nothing was posted; send this output to the drafting assistant"; done
  echo "the report holds its own run of bare bun test at 2274 pass and 0 fail, as the note says"
fi
if [ "$V" = PASS ]; then
  test "$NIP" = $NI && test "$NS" = 0 || die "the report states PASS, but not every item passes or a finding is SUBSTANTIVE; nothing was posted; send this output to the drafting assistant"
  echo "VERDICT PASS: ITEMS 1 TO $NI PASS; $FTX; NO SUBSTANTIVE FINDING"
else
  echo "VERDICT $V: of items 1 to $NI, $NIP PASS, $NF FAIL and $NIC INCONCLUSIVE; $FTX. It is posted as it stands; under DEC-20261215-01 B23 a FAIL or a SUBSTANTIVE finding returns to the Founder, and the pull request stays a draft, as it does on a PASS"
fi
echo "=== GitHub, before posting: as the setup of this review left it"
hz "; one may have started while this command ran; nothing was posted"
test "$($G api user --jq .login)" = decivantiq || die "gh login is not decivantiq; nothing was posted"
PRS=$($G api repos/$R/pulls/$N --jq "[.state,(.draft|tostring),.head.ref,.head.sha,.base.ref,.user.login,(.auto_merge|tostring)]|join(\" \")") || die "cannot read pull request $N; nothing was posted"
test "$PRS" = "open true $BR $H main decivantiq null" || die "pull request $N is not an open draft by decivantiq from $BR at $H into main with auto-merge not set ($PRS); nothing was posted; send this output to the drafting assistant"
test "$($G api repos/$R/pulls/$N --jq .title | shasum -a 256 | cut -c1-64)" = $XPT || die "the title of pull request $N is not pr-title.txt $XPT; nothing was posted"
test "$($G api repos/$R/commits/main --jq .sha)" = $XM || die "main has moved from $XM; nothing was posted; send this output to the drafting assistant"
test "$($G api repos/$R/compare/$B...$H --jq "[.status,(.ahead_by|tostring),(.behind_by|tostring),(.files|length|tostring)]|join(\" \")")" = "ahead 14 0 37" || die "the head is not 14 commits ahead of $B with 37 paths; nothing was posted"
test "$($G api -H "Accept: application/vnd.github.raw" "repos/$R/contents/transfer/$PF?ref=$TB" | shasum -a 256 | cut -c1-64)" = $PX || die "the review prompt on the transfer branch is not $PX; nothing was posted"
test "$($G api repos/$R/pulls/$N --jq .body | perl -0777 -pe "s/\r//g; s/\s+\z//" | shasum -a 256 | cut -c1-64)" = $XPD || die "the description is not pr-body.md $XPB as posted, $XPD; nothing was posted"
echo "pull request $N: open draft by decivantiq from $BR at $H, auto-merge not set, 14 commits and 37 paths on $B, into main, which is still $XM; the title and the description are those your delivery command posted; the review prompt on the transfer branch matches"
$G api "repos/$R/commits/$H/check-runs?per_page=100" --jq "(.total_count|tostring), (.check_runs[]|[.name,.status,(.conclusion // \"none\"),(.id|tostring),(.app.slug // \"none\")]|join(\"|\"))" > "$T/ci" || die "cannot read the check runs at $H; nothing was posted"
NCI=$(tail -n +2 "$T/ci" | grep -c "" || true); test "$(head -n 1 "$T/ci")" = "$NCI" || die "the check runs at $H are not all on one page; nothing was posted"
tail -n +2 "$T/ci" | grep -v -e "[|]cursor\$" > "$T/cin" || true; tail -n +2 "$T/ci" | grep -e "[|]cursor\$" > "$T/cur" || true; NCU=$(grep -c "" "$T/cur" || true); NCO=$(grep -c "" "$T/cin" || true)
CIB=$(grep -vE -e "[|]completed[|]success[|][0-9]+[|][^|]+\$" -e "^fork-pr-notice[|]completed[|]skipped[|][0-9]+[|][^|]+\$" "$T/cin" | tr "\n" ";")
test -z "$CIB" || die "the check runs at $H are not each completed with success, but fork-pr-notice skipped, as the setup of this review found them: $CIB; nothing was posted; send this output to the drafting assistant"
test "$NCO" = "$NCX" || die "the check runs at $H other than those of the GitHub app cursor are $NCO, not the $NCX the setup of this review found; nothing was posted; send this output to the drafting assistant"
CIN=$(cut -d"|" -f1 "$T/cin" | LC_ALL=C sort -u | tr "\n" ";"); test "$CIN" = "$CIX" || die "the check runs at $H are not those the setup of this review found: $CIN; nothing was posted"
test "$($G api repos/$R/commits/$H/status --jq "[.statuses[]|select(.context==\"code-review\")|.state+\" \"+.description][0]")" = "success typecheck and tests passed; review threads resolved" || die "the code-review status at $H is not the success the setup of this review found; nothing was posted; send this output to the drafting assistant"
echo "check runs at $H: $NCO, each completed with success but fork-pr-notice skipped; commit status code-review success, as at the setup of this review"
if [ "$NCU" != 0 ]; then echo "besides them, $NCU check run(s) of the GitHub app cursor, which are not a check, review or gate (DEC-20261112-01 B7), for information: $(cut -d"|" -f1,3 "$T/cur" | tr "|\n" " ;")"; fi
CM0=$($G api --paginate "repos/$R/issues/$N/comments?per_page=100" --jq ".[]|\"\(.id) \(.user.login)\"") || die "could not list the comments on pull request $N; nothing was posted"
CM0=$(printf "%s\n" "$CM0" | tr "\n" " " | sed "s/ *$//")
test "$CM0" = "$CMX" || die "pull request $N does not hold exactly the two comments the setup of this review found, $CMX (found: $CM0); nothing was posted; send this output to the drafting assistant"
$G api "repos/$R/issues/comments/$BOT" --jq "([.id,.user.login,.created_at]|map(tostring)|join(\" \")), .body" > "$T/cpf" || die "cannot read comment $BOT; nothing was posted"
test "$(h256 "$T/cpf")" = $CPF || die "comment $BOT is not as the review prompt was drafted on and the setup of this review copied it, $CPF; nothing was posted; send this output to the drafting assistant"
CUP=$($G api "repos/$R/issues/comments/$BOT" --jq .updated_at) || die "cannot read comment $BOT; nothing was posted"
$G api "repos/$R/issues/comments/$VCM" --jq "([.id,.user.login,.created_at]|map(tostring)|join(\" \")), .body" > "$T/cv" || die "cannot read comment $VCM; nothing was posted"
test "$(h256 "$T/cv")" = $XCV || die "comment $VCM, the post of the verdict of M6, is not as the setup of this review found it, $XCV; nothing was posted; send this output to the drafting assistant"
RV0=$($G api --paginate "repos/$R/pulls/$N/reviews?per_page=100" --jq ".[]|(.id|tostring)+\" \"+.user.login+\" \"+.state") || die "cannot read the reviews of pull request $N; nothing was posted"
test -z "$(echo $RV0)" || die "pull request $N holds a review, and the setup of this review found none (found: $(echo $RV0)); nothing was posted; send this output to the drafting assistant"
RC0=$($G api --paginate "repos/$R/pulls/$N/comments?per_page=100" --jq ".[]|.id") || die "cannot read the review comments of pull request $N; nothing was posted"
test -z "$(echo $RC0)" || die "pull request $N holds a review comment, and the setup of this review found none (found: $(echo $RC0)); nothing was posted; send this output to the drafting assistant"
echo "comments exactly $CMX: comment $BOT as the setup of this review copied it ($CPF; last updated at $CUP, for information) and comment $VCM, the post of the verdict of M6, as the setup found it ($XCV); no review; no review comment"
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
NP=$(perl "$T/split.pl" "$RK" "$T" 60000) || die "the report could not be split; nothing was posted"
PARTS=""; for i in $(seq 1 $NP); do PARTS="$PARTS $T/part$i"; done
cat $PARTS | cmp -s - "$RK" || die "the parts do not join to the report; nothing was posted"; test "$(cat $PARTS | shasum -a 256 | cut -c1-64)" = "$RX0" || die "the parts do not join to the report $RX0; nothing was posted"
TOT=$(grep -c "" "$RK"); BYT=$(wc -c < "$RK" | tr -d " ")
if [ "$V" != PASS ]; then NRS="This verdict is not PASS. Under DEC-20261215-01 B23 a FAIL or a SUBSTANTIVE finding returns to the Founder, who rules on what follows. This command posts this report and nothing else; the pull request stays a draft."; else NRS="The reviewer reports that its own run of bare bun test at the head ended with 2274 pass and 0 fail; every test passed in the runs of the Founder on both certification hosts at this head, and the checks Verify and Verify (macOS) passed at the head. This command posts this report and nothing else: it marks nothing ready, resolves no thread, re-runs nothing and requests no review."; fi
XTX=" $CS"
S7TX="each of the $LN files in the reviewer log and scratch folders is listed with a matching SHA-256"
NOTE="Tier-2 review of the correction of Phase 3B slice M6 under DEC-20261215-01 B23, at the exact head of its builder session, from the review prompt with SHA-256 $PX (transfer/$PF on branch $TB of $R), run in Antigravity on the MacBook of the Founder, reviewer id antigravity. The report records the harness and the model as the harness showed them. The check of Phase 3B plan section 2C that the Founder ran on the MacBook passed on this report: each of its $QN quoted blocks is in the log, script, evidence file, prompt text or repository lines it names; $S7TX; the review clone is at the head and clean; and the prompt, the description and the evidence folders E1 and E3 to E6 are unchanged against their pins (the folder has no E2). The report gives $V, with $NIP of items 1 to $NI PASS, $NF FAIL and $NIC INCONCLUSIVE, and $FTX. Under DEC-20261215-01 B23 this review gives the verdict of the correction, which counts under its B3, and is not the exact-SHA verdict of plan section 3 M7; a FAIL or a SUBSTANTIVE finding returns to the Founder; a review comment or thread on this pull request is answered, by him or by a commit he authorizes; and under DEC-20261108-04 C7 this pull request stays a draft, is not marked ready and is not merged in this correction.$XTX $NRS"
for i in $(seq 1 $NP); do test $(( $(wc -c < "$T/part$i") + ${#NOTE} + 1200 )) -le 65000 || die "part $i is too long for one comment; nothing was posted"; done
echo "the report: $TOT lines, $BYT bytes, in $NP part(s); CHECKS_OK: posting as decivantiq"
C=""; START=1; VL=""
st() { ST="posted ${VL:-nothing this command could confirm}; nothing else done: nothing marked ready, no thread resolved, nothing re-run, no reviewer requested"; }
dst() { st; die "$1; state: $ST; send this output to the drafting assistant"; }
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
  C=$($G api repos/$R/issues/$N/comments -F body=@"$T/b$i" --jq .id) || dst "posting part $i reported a failure, so part $i may or may not be on pull request $N; look at it; a run of this command again first checks the comments and stops if one was added"
  case "$C" in ""|*[!0-9]*) dst "posting part $i returned no comment id, but: $C; so part $i may or may not be on pull request $N; look at it; a run of this command again first checks the comments and stops if one was added";; esac
  echo "POSTED part $i: $C"; eval "C$i=$C"; VL=$(echo $VL $C)
done
st; echo "state: $ST"
OKV=1
for i in $(seq 1 $NP); do
  eval "CI=\$C$i"; HL=$(grep -c "" "$T/h$i")
  $G api repos/$R/issues/comments/$CI --jq .body > "$T/w$i" || true; tail -n +$((HL + 1)) "$T/w$i" > "$T/g$i"
  perl "$T/same.pl" "$T/w$i" "$T/b$i" || { echo "MISMATCH: comment $CI differs from what was posted as part $i, header and note included"; OKV=0; }
  perl "$T/same.pl" "$T/g$i" "$T/part$i" || { echo "MISMATCH: comment $CI differs from part $i"; OKV=0; }
  test "$($G api repos/$R/issues/comments/$CI --jq "[.user.login,(.issue_url|split(\"/\")|last)]|join(\" \")")" = "decivantiq $N" || { echo "comment $CI is not by decivantiq on pull request $N"; OKV=0; }
done
[ $OKV = 1 ] || dst "POSTED BUT NOT VERIFIED on pull request $N: $VL; do not run this again"
echo "VERIFIED: each posted body, header and note included, equals what was sent, and each posted part equals its part of the report"
echo "VERDICT POSTED on pull request $N: $VL"
echo "=== the posted verdict, read back"
CM1=$($G api --paginate "repos/$R/issues/$N/comments?per_page=100" --jq ".[]|\"\(.id) \(.user.login)\"") || dst "cannot read the comments on pull request $N"
CM1=$(printf "%s\n" "$CM1" | tr "\n" " " | sed "s/ *$//"); CMV=""; for c in $VL; do CMV="$CMV $c decivantiq"; done
test "$CM1" = "$CMX$CMV" || dst "pull request $N does not hold exactly comment $BOT of github-actions, comment $VCM of decivantiq and the verdict $VL by decivantiq (found: $CM1)"
PRS1=$($G api repos/$R/pulls/$N --jq "[.state,(.draft|tostring),.head.sha,(.auto_merge|tostring)]|join(\" \")") || dst "cannot read pull request $N"
test "$PRS1" = "open true $H null" || dst "pull request $N is no longer an open draft at $H with auto-merge not set ($PRS1); look at it before anything else"
echo "comments: $BOT of github-actions, $VCM of decivantiq and this verdict $VL by decivantiq, and no other; still an open draft at $H, auto-merge not set"
st
echo "POSTED $V AT $H: comments $VL, together the report $RX"
if [ -n "$NTL" ]; then echo "NOTE: the folder holds, besides what your setup made, entries not checked and not posted: $NTL"; fi
echo "DONE: the verdict is posted on pull request $N, which stays a draft (DEC-20261215-01 B23; DEC-20261108-04 C7); state: $ST. Send this whole output to the drafting assistant."
' || echo STOPPED
