cd ~ && bash -ec '
# Run once, on the MacBook, in a terminal that is not an agent session. It makes the folder of the Tier-2 review of the
# second correction of M6 and changes nothing else. It uses no GitHub login and no credential: the repository is public,
# and it reads the pull request and the clone as anyone can. It does not open the folder of any key and reads no session
# record. If it stops, send the whole output to the drafting assistant.
set -u
die() { echo "STOP: $1"; exit 1; }
h256() { shasum -a 256 "$1" | cut -c1-64; }
hex64() { case "$1" in ""|*[!0-9a-f]*) return 1;; esac; test ${#1} -eq 64; }
lsa() { LC_ALL=C ls -A "$1" | grep -vx -e .DS_Store || true; }
nof() { test -z "$(find "$1" -mindepth 1 ! -type f ! -type d | head -n 1)"; }
cpx() { cp -R "$1" "$2" && find "$2" -name .DS_Store -type f -exec rm -f {} +; }
nrm() { perl -0777 -pe "s/\r//g; s/\s+\z//" "$1"; }
echo "=== second M6 correction, Tier-2 review at the head (DEC-20261228-01 B18): the review folder for pull request 264 (bash $BASH_VERSION)"
RP=review-prompt-m6-c2-antigravity-r2.md; XRP=22fbeddc418d31413be774bf027b7e9ce54a8e829a5280e990fe82ab48de6460
A2=DEC-20261228-01-addendum-2-review.md; XA2=4c631968e0df1ef8a93695af7ddeaf0936c0ccad8c84b046ed4bac4fe1348d13
R=MADVenturesLLC/madventures-tui; N=264; BR=build/3b-m6-r1; TB=claude/awesome-cray-vqrzbt
D=/Users/michaeldaley/builds/review-m6-c2; RPT=/Users/michaeldaley/builds/review-m6-c2.md
W=/Users/michaeldaley/builds/m6-c2; E5S=/Users/michaeldaley/builds/m6-c2-record-check/check-20261229T021546Z; B17M=/Users/michaeldaley/builds/m6c2-b17-macbook-b22909b
MREC=rollout-2026-12-28T17-18-58-01a2bebc-40cb-7050-a170-73ea91da2d14.jsonl
UH=michaeldaley@michaeldaley-z890-pro-rs-wifi-white; UB=/home/michaeldaley/builds/m6c2-b17-ubuntu-b22909b
H=b22909b96b5a6066769430e40e2486da18884498; HT=23724728609678f8fdf8d149cf908c6fa84fca0b; H0=cefbef52bdc17b7b10d2292dbf88ae91d7a8922d; H0T=6d2acf7a734978b91fa8a0ff761a337b283eab9f; B=998bf121e7b83aeca6ed9c84618ccc632760dc82
XM=f590d2aebddf7cf73cd65fb79763a9ba144ec5ab; XM1=72ec411b535bde34b141dcfb9c4b79c2dadf63ea; XM2=158d702088728d41b7bd6274839666e03d7d9522; TBC=621ca692552177ffc54cc0f01341c8cb45eb9cf8
C17="4695d61c447ec64e278909dd4ba78fbc5f96649f ec243635dc7bbb28e57114c97e9abaa650f7277a 5834978e82295eb4cb1359abbaab2b3356ef13ff 36010ac6bb46c16fe07f36d31f30945e8c034a88 095abeb95427c3061763b39537314e3935016c03 bb677d16afcd1a54065af43f17c884f17ddbaa0b 1022986a0cd9035b2c7cbcaff5076116770de9cb fb08c6fce2516fd2a96bf9f15b894fcda1d8bfe9 769e86d3b66e3b939f7036d8c00a53c755448957 71576fb428c0d50fb0ca4b024adcc42c7f91331f 427dc509b48679d90eb2062d1aaaedf2e6336359 d57b543058e29d98a19bec1715e9f0746c29bf34 94ff1145f930a4935bda58277c167b487ca45670 cefbef52bdc17b7b10d2292dbf88ae91d7a8922d 461fe63de0db63c2a6fdd3a64475d9afbbea95a8 1da14cd842320e2e1b51ad2c62e41e97720431f5 b22909b96b5a6066769430e40e2486da18884498"
PTH="A docs/verification/phase-3b-m6-correction-2-build-log.md M packages/supervisor/src/attestation.ts M packages/supervisor/test/attestation.test.ts "
XPT=708cbf6ae63768cf1d3434b81d04dee2238357d108271e5f6317372b8284eb3e; XPB=a9d11bd7ef0fda0339770830eb0726ff1a87da7179360219058ff9df01be272a; XPD=f893110db382aeea4de70c0afa802762e637f1e5f348ce333bf2b360e1f7a7f9
XR=47861723138df861d8d4fb6bfc261365a1b8c952b0dbb8130003b8919adee60b; XDB=fcf33dfbe13c2354bf0e1b063f9fb422747a46cee00b7420bceff2b81457b345
XPS=39a04154c392ee4ecd2d2e06813fbf90051d694115c005912f95c1d396c03f59; XMS=3d14272233f6e7984f6479ee28ea75d61bec6b8212c4b2634355094b364eb939
XBL=8ea6e8f04213e873cf575f3c96c6549b6ca86c712de8d173d7c5d476b7da25a2; BLP=docs/verification/phase-3b-m6-correction-2-build-log.md; NRG=159
XLI=f6b798879ef5961cf6b3f88bc12a4d8eb39ca29434f407bf8ae22fb2fb3887db; NLG=243
XE3=90010c35ebc151b5db235e3b9e28033d2b653c3aef951106f278b9b850c68ca5; XE4=824589e86822f61c15629522b5b2708e9128acdbdd2489e86ee90f0ca01f1307; B17L="001-install.log 002-tsc.log 003-bare-bun-test.log "
XM5=b49eaede3e02e1c382c9b475eee0d09d9e5d3b6b310c6b55f653dddbea065ecd; NE5=6
E5L="MANIFEST.sha256 b4-count.mjs b4.txt check.txt governed-config.txt main-record record-check-2-slice.mjs selftest-records selftest.txt "
E5T="
b4-count.mjs 2dcff5987b35e4a1e7c60e1b9229f32f7ebca58376ea0af0d39ba2b6ef647689
b4.txt 51dac92bbedb5799e944ffd01873f591551c54c8d7b6ec0a807b31bd1239cc51
check.txt a746c816db8797d1b65d7f482a870ee2b28993d205b02d14b6efa32d67711a84
governed-config.txt 66bbc97f874950aabb22a256c79d3c850587ad3acd2ec2969edc938c1005eb48
record-check-2-slice.mjs b2366a292b34ac789895e41b673ef7f42005d0c5dab08306b600f8b11964c8d3
selftest.txt c195f392b11c07024154bd4e93acc17801ddc8c31997ebfcfaa4f072ec811c84
"
XE6=9a903697d1ba18e7634074427252a20bc4d3554d307b8df5d515b03616a2c661; E6P=transfer/m6/founder-delivery-6/run-20261229T021546Z; NE6=8
NCX=14; CIX="Analyze (actions);Analyze (javascript-typescript);Analyze (python);CodeQL;Verify;Verify (macOS);attribution-shape;code-review;fork-pr-notice;tui-chaos (macOS);tui-chaos (ubuntu-24.04);validate-code-review;"
CMX="7700621105 github-actions[bot];7714518725 decivantiq;7757016351 decivantiq"; BOT=7700621105
CMT="
7700621105 7e1e1188b14a54111433c33ba7c1fed761d5bcdbf5ff212da99e16c3f8e36469
7714518725 85fc0dcfa8fd3f36d9fcb27754869c91cbc0c6c4923680b4e49c80754b01ac99
7757016351 c2c03002651f43463155ed127a75df3c8aa90f7dd8a56c5ebad53261acd5eb9e
"
PRL="declined-breaks.txt m6-c2-report.md pr-body.md pr-title.txt "; M6L="SHA256.txt pr-body.md pr-title.txt "
BPL="DEC-20261201-01-addendum-1-reinstall.md DEC-20261210-01-addendum-2-governed-configuration.md DEC-20261210-01-addendum-5-model-in-the-configuration.md DEC-20261210-01-h3-records-and-m6.md DEC-20261213-01-addendum-1-first-configuration.md DEC-20261213-01-addendum-2-probe-findings.md DEC-20261213-01-governed-codex-0.177.4.md DEC-20261214-01-m6-records.md DEC-20261215-01-addendum-1-model-refused.md DEC-20261215-01-m6-correction.md DEC-20261216-01-m6-correction-verdict.md DEC-20261227-01-m7-certification.md DEC-20261228-01-m6-correction-2.md SHA256.txt builder-prompt-m6-c2-codex-macbook.md "
MAINT="
DEC-20261228-01-m6-correction-2.md 49384bcadf0f216a30cbd54d5f6a407b34a17c12414735bff7c3f892300945b4
DEC-20261227-01-m7-certification.md 5b373ea43365b1e868f10834c3bc9b7525f8424c36e785fbca27e4d9d6e9f24d
DEC-20261216-01-m6-correction-verdict.md f82b39b2351619f6256e422ec41c2f2508c3f2fcd2dcc2d78637c330264d7e4d
DEC-20261215-01-m6-correction.md 8d72b1f10ef8131f5318c08a29dd15dda45c0e9616f8bbe3b152d52fb11c630a
DEC-20261215-01-addendum-1-model-refused.md 2039ca7f11259d0f983809848ed2eb969bcbab815033d0c8f005a33a484387a7
DEC-20261214-01-m6-records.md f2ce021892f8abfb7f547ca18cff495dffe11a6f01e8f69f9c0a7762a8aeb43c
DEC-20261213-01-governed-codex-0.177.4.md b3d16b636e4fa051dc6319cbd92628f64f6f9b746c35acf5f41f40cd3bc0c5df
DEC-20261213-01-addendum-1-first-configuration.md d1cf9e44b2f18f61369d1344245e19eecb8bf515bae815077f04a61aa0e5bfca
DEC-20261213-01-addendum-2-probe-findings.md ee47d33c89192e61e7fffd00a38752873b0074966dcb1f75d767e3788d36d48a
DEC-20261210-01-h3-records-and-m6.md a1798c0902d974acbc2ee67e64e2fbf0a93124588f6beffdd2e2ea5f29564873
DEC-20261210-01-addendum-2-governed-configuration.md 826c527540e7682ce257491ab90579b88cb8240d247f1221b43300a3b278fbbd
DEC-20261210-01-addendum-5-model-in-the-configuration.md 6c9f6151dec155ba6d13e017bb078c81a4fc2f66a1723ab55377c439b30ce6e9
DEC-20261201-01-addendum-1-reinstall.md 66388d9a15aa76343266bd9bd37cfb8105935f6a8982ed20863f3c7500804d0f
"
TRT="
DEC-20261228-01-addendum-1-configuration.md af03e7af9351ec212b01d683e2e7015fabe33fdcc0ed033a54e164b05f2e6ea5
builder-prompt-m6-c2-codex-macbook.md eaa8672753ed31aa081057609d2dc3ce0ee8d19a2219dcdfdb5e9750666eb247
m6-c2-setup.sh 8c088fa82601b0c12ec8ea1c7e23c45035a85961f6bb23b1f656a93392694df5
m6-deliver-5.sh 2307ba92ff7e129a1aa3928e10a640b9857f7c9dcfb463a13baee700e1e2e78f
m6-deliver-6.sh c6f335bca48b274540875905b6a2efdf36373cf503ab02fb7972c5b428b33329
m6-c2-config-restore.sh 46c2c32e7a767227800a9382fd498f42618dc3f892152d1506c9526a8653fc5c
record-check-2-slice.mjs b2366a292b34ac789895e41b673ef7f42005d0c5dab08306b600f8b11964c8d3
"
NPX=$(( $(echo "$MAINT" | grep -c .) + $(echo "$TRT" | grep -c .) + 5 ))
HNM="her"; HNM="${HNM}mes"; HP="[${HNM:0:1}]${HNM:1}"
hz() { echo "processes naming $HNM, counts only: $(ps -axo command= | grep -i -e "$HP" | grep -v -e chrome-devtools-mcp | wc -l | tr -d " ") (recorded, not a stop: this command uses no decivantiq login, DEC-20261129-01 B14)"; }
T=""; P0=""; MADE=""; DONE=""
finish() { rc=$?; if [ -n "$T" ]; then rm -rf "$T"; fi
  if [ -n "$MADE" ] && [ -z "$DONE" ] && [ -d "$P0" ]; then chmod -R u+w "$P0" 2>/dev/null || true; rm -rf "$P0" && echo "the unfinished folder $P0 was removed; nothing is left in its place; you can run this command again" || echo "could not remove $P0; remove it before you run this command again"
  elif [ "$rc" != 0 ] && [ -n "$DONE" ]; then echo "$D is in place"
  elif [ "$rc" != 0 ]; then echo "nothing was made; you can run this command again"; fi
  exit $rc; }
trap finish EXIT
test "$(uname -sm)" = "Darwin arm64" || die "run this on the MacBook"
test -z "${CLAUDECODE:-}${CODEX_SANDBOX:-}${CODEX_SANDBOX_NETWORK_DISABLED:-}${CODEX_THREAD_ID:-}" || die "run this in a plain terminal, not inside an agent session"
for v in XRP XA2 XPT XPB XPD XR XDB XPS XMS XBL XLI XE3 XE4 XM5 XE6; do hex64 "${!v}" || die "the SHA-256 $v in this command is not set"; done
test "$NPX" = 25 || die "the lists of texts in this command do not hold the 25 files of prompt/ but SHA256.txt"
for t in git perl ssh tar seq curl jq shasum pbcopy pbpaste sysctl; do command -v $t >/dev/null || die "$t not found"; done
test ! -e "$D" && test ! -L "$D" || die "already exists: $D (this command builds it once; nothing was changed)"
test ! -e "$RPT" && test ! -L "$RPT" || die "a report already exists: $RPT"
for s in "$W/logs" "$W/pr" "$W/prompt" "$W/m6" "$E5S" "$B17M/logs"; do test -d "$s" || die "not found: $s"; done
T=$(mktemp -d)
echo "=== 0. GitHub, read only and with no login: pull request $N, its check runs, comments, reviews and description"
hz
# One GET of the public REST API, with no credential: -q reads no curlrc, and nothing here sends a token.
api() { curl -q -sS --fail --max-time 60 --retry 2 -H "Accept: application/vnd.github+json" -A curl "https://api.github.com/repos/$R/$1" -o "$2" || die "cannot read $1 from GitHub; without a login GitHub allows 60 reads an hour from one address; nothing was made; you can run this command again later"; jq -e . "$2" >/dev/null 2>&1 || die "GitHub did not answer $1 with JSON; nothing was made"; }
api "pulls/$N" "$T/pr.json"
PS=$(jq -r "[.state,(.draft|tostring),.head.ref,.head.sha,.base.ref,.user.login,(.auto_merge|tostring)]|join(\" \")" "$T/pr.json")
test "$PS" = "open true $BR $H main decivantiq null" || die "pull request $N is not an open draft by decivantiq from $BR at $H into main with auto-merge not set: $PS; send this output to the drafting assistant"
test "$(h256 "$W/pr/pr-title.txt")" = $XPT && test "$(h256 "$W/pr/pr-body.md")" = $XPB || die "pr/pr-title.txt or pr/pr-body.md is not the text your delivery command posted"
test "$(jq -r .title "$T/pr.json")" = "$(head -n 1 "$W/pr/pr-title.txt")" || die "the title of pull request $N is not pr/pr-title.txt"
api "commits/$H/check-runs?per_page=100" "$T/ci.json"
jq -r ".check_runs[]|[.name,.status,(.conclusion // \"none\"),(.app.slug // \"none\")]|join(\"|\")" "$T/ci.json" > "$T/ci"
test "$(jq -r .total_count "$T/ci.json")" = "$(grep -c "" "$T/ci" || true)" || die "the check runs at $H are not all on one page"
grep -v -e "[|]cursor\$" "$T/ci" > "$T/cin" || true; NCU=$(grep -c -e "[|]cursor\$" "$T/ci" || true); NCO=$(grep -c "" "$T/cin" || true)
CIB=$(grep -vE -e "[|]completed[|]success[|][^|]+\$" -e "^fork-pr-notice[|]completed[|]skipped[|][^|]+\$" "$T/cin" | tr "\n" ";" || true)
test -z "$CIB" || die "the check runs at $H are not each completed with success, but fork-pr-notice skipped, as the review prompt states: $CIB; send this output to the drafting assistant"
test "$NCO" = "$NCX" && test "$(cut -d"|" -f1 "$T/cin" | LC_ALL=C sort -u | tr "\n" ";")" = "$CIX" || die "the check runs at $H, $NCO besides those of the GitHub app cursor, are not the $NCX the review prompt names: $(cut -d"|" -f1 "$T/cin" | tr "\n" ";"); send this output to the drafting assistant"
echo "check runs at $H: $NCO, each completed: $(cut -d"|" -f1,3 "$T/cin" | tr "|\n" " ;"); besides them, $NCU of the GitHub app cursor, which are not a check, review or gate (DEC-20261112-01 B7)"
api "issues/$N/comments?per_page=100" "$T/cm.json"; api "pulls/$N/reviews?per_page=100" "$T/rv.json"; api "pulls/$N/comments?per_page=100" "$T/rc.json"
CM=$(jq -r "map((.id|tostring)+\" \"+.user.login)|join(\";\")" "$T/cm.json")
test "$CM" = "$CMX" && test "$(jq -r length "$T/rv.json") $(jq -r length "$T/rc.json")" = "0 0" || die "pull request $N does not hold exactly the three comments the review prompt names, with no review and no review comment (comments: ${CM:-none}; reviews: $(jq -r length "$T/rv.json"); review comments: $(jq -r length "$T/rc.json")); send this output to the drafting assistant"
echo "$CMT" | while read -r id x; do test -n "$id" || continue; jq -r ".[]|select(.id==$id)|([.id,.user.login,.created_at]|map(tostring)|join(\" \")), .body" "$T/cm.json" > "$T/c-$id.md"; test "$(h256 "$T/c-$id.md")" = "$x" || { echo "DIFFERS comment $id"; exit 1; }; done || die "a comment of pull request $N is not as the review prompt was drafted on; send this output to the drafting assistant"
echo "comment $BOT last updated at $(jq -r ".[]|select(.id==$BOT)|.updated_at" "$T/cm.json"), for information (the code-review workflow updates it when it runs again)"
jq -r .body "$T/pr.json" > "$T/body.raw"; nrm "$T/body.raw" > "$T/desc"; nrm "$W/pr/pr-body.md" > "$T/desc.local"
cmp -s "$T/desc" "$T/desc.local" && test "$(h256 "$T/desc")" = $XPD || die "the posted description, carriage returns and trailing whitespace removed, is not pr/pr-body.md treated the same way, $XPD"
echo "pull request $N: open draft by decivantiq at $H, auto-merge not set, titled as pr/pr-title.txt; its three comments as drafted on, no review, no review comment; the description as posted equals pr/pr-body.md, both normalized: $XPD"
echo "=== 1. E4 first: your Ubuntu run, from the PC over one plain ssh connection"
echo "ssh asks for the Ubuntu PC password right after you press Enter. The PC closes the connection if no password comes in time, so press Enter only when you are ready to type it."
printf "\a"; read -r -p "Press Enter when ready: " GO < /dev/tty || die "no terminal to read from; nothing was made"
mkdir "$T/E4"
{ ssh "$UH" "cd $UB && tar -cf - logs load-waits.log MANIFEST.sha256" < /dev/null && echo ok > "$T/ssh.ok"; } | tar -xf - -C "$T/E4" && test -f "$T/ssh.ok" || die "the copy from the Ubuntu PC failed (see the ssh message above); nothing was made; you can run this command again"
test "$(lsa "$T/E4" | tr "\n" " ")" = "MANIFEST.sha256 load-waits.log logs " && nof "$T/E4" && test "$(lsa "$T/E4/logs" | tr "\n" " ")" = "$B17L" || die "the Ubuntu copy is not logs/ with $B17L, load-waits.log and MANIFEST.sha256"
test "$(h256 "$T/E4/MANIFEST.sha256")" = $XE4 && (cd "$T/E4/logs" && shasum -a 256 -c --status ../MANIFEST.sha256) || die "the Ubuntu logs or their manifest are not those of your delivery, $XE4"
echo "fetched: manifest $XE4; logs/ ($(echo $B17L)), load-waits.log"
STAMP=$(date -u +%Y%m%dT%H%M%SZ); P0=$D.partial-$STAMP; test ! -e "$P0" || die "already exists: $P0"
mkdir "$P0"; MADE=1; mkdir "$P0/prompt" "$P0/E1" "$P0/E3" "$P0/E4" "$P0/E5" "$P0/E6" "$P0/logs" "$P0/scratch"
export GIT_CONFIG_GLOBAL=/dev/null GIT_CONFIG_NOSYSTEM=1 GIT_TERMINAL_PROMPT=0
echo "=== 2. repo/ at $H (built in $P0, which becomes $D only when every check has passed)"
git -c credential.helper= clone -q https://github.com/$R.git "$P0/repo" < /dev/null || die "clone failed"
cd "$P0/repo" || die "cannot enter the clone"
test "$(git rev-parse --is-shallow-repository)" = false || die "the clone is not a full clone"
test "$(git rev-parse "origin/$BR")" = $H || die "$BR is not at $H"
git checkout -q --detach $H && test "$(git rev-parse HEAD)" = $H || die "cannot check out $H"
test "$(git rev-list --reverse $B..$H | tr "\n" " ")" = "$C17 " && test "$(git rev-list --merges --count $B..$H)" = 0 && test "$(git rev-parse "${C17%% *}^@")" = $B || die "the branch is not the seventeen commits of the review prompt, without a merge, on $B"
test "$(git rev-parse "$H^{tree}") $(git rev-parse "$H0^{tree}")" = "$HT $H0T" || die "the tree of $H or of $H0 is not the one the review prompt gives"
test "$(git diff --name-status $H0 $H | tr "\t\n" "  ")" = "$PTH" || die "the correction does not change exactly the three paths the review prompt names"
git merge-base --is-ancestor $XM origin/main && test "$(git rev-parse "$XM^@" | tr "\n" " ")" = "$XM1 $XM2 " || die "main does not hold $XM, the merge of $XM2 on $XM1"
test "$(git show "$H:$BLP" | shasum -a 256 | cut -c1-64)" = $XBL || die "the build log at $H is not $XBL"
git merge-base --is-ancestor $TBC "origin/$TB" || die "the pinned transfer commit $TBC is not on $TB"
echo "=== 3. the texts of prompt/, and E6 from $TB at $TBC"
echo "$MAINT" | while read -r name x; do test -n "$name" || continue; git show "$XM:docs/decisions/$name" > "$P0/prompt/$name" 2>/dev/null || { echo "MISSING $name"; exit 1; }; test "$(h256 "$P0/prompt/$name")" = "$x" || { echo "DIFFERS $name"; exit 1; }; done || die "a text on main at $XM is missing or differs"
echo "$TRT" | while read -r p x; do test -n "$p" || continue; git show "$TBC:transfer/$p" > "$P0/prompt/$p" 2>/dev/null || { echo "MISSING $p"; exit 1; }; test "$(h256 "$P0/prompt/$p")" = "$x" || { echo "DIFFERS $p"; exit 1; }; done || die "a text of $TB at $TBC is missing or differs"
for t in "$RP $XRP" "$A2 $XA2"; do f=${t% *}; x=${t#* }; TC=$(git log -1 --format=%H "origin/$TB" -- "transfer/$f") || die "cannot read the history of $TB"; test -n "$TC" || die "$f is not on $TB"
  git show "$TC:transfer/$f" > "$P0/prompt/$f" && test "$(h256 "$P0/prompt/$f")" = "$x" || die "$f at $TC is not the signed text $x"
  echo "$f, $x, from $TB at $TC"; done
cp "$T/desc" "$P0/prompt/pr-$N-description.md" && cp "$T/c-$BOT.md" "$P0/prompt/pr-$N-comment-$BOT.md" || die "cannot copy the description or comment $BOT"
git ls-tree -r --name-only $TBC -- $E6P > "$T/e6list" && test "$(grep -c "" "$T/e6list")" = $NE6 || die "the record of the delivery on $TB at $TBC is not the $NE6 files of E6"
while IFS= read -r p; do f=${p#transfer/m6/}; mkdir -p "$P0/E6/$(dirname "$f")" && git show "$TBC:$p" > "$P0/E6/$f" || die "cannot copy $p from $TB at $TBC"; done < "$T/e6list"
git remote remove origin && test -z "$(git remote)" && test -z "$(git for-each-ref refs/remotes)" || die "the clone still has a remote"
git cat-file -e "$XM:docs/decisions/DEC-20261228-01-m6-correction-2.md" || die "the clone no longer holds $XM, which the review prompt has the reviewer read"
test -z "$(git status --porcelain --untracked-files=all)" || die "the clone is not clean"
cd "$P0" || die "cannot enter $P0"
echo "texts: $(ls prompt | wc -l | tr -d " ") in prompt/ so far, each checked against its SHA-256; repo/ at $(git -C repo rev-parse HEAD), no remote, clean; the build log $XBL"
echo "=== 4. E1: the builder files"
XTR=$(lsa "$W" | grep -vx -e logs -e m6 -e pr -e prompt -e tui | tr "\n" " " || true); test -z "$XTR" || echo "besides logs, m6, pr, prompt and tui, $W holds: $XTR(recorded; not copied)"
test "$(lsa "$W/pr" | tr "\n" " ")" = "$PRL" && nof "$W/pr" && test "$(h256 "$W/pr/m6-c2-report.md")" = $XR && test "$(h256 "$W/pr/declined-breaks.txt")" = $XDB || die "pr/ is not the four files your delivery command checked"
test "$(lsa "$W/prompt" | tr "\n" " ")" = "$BPL" && nof "$W/prompt" && test "$(h256 "$W/prompt/SHA256.txt")" = $XPS && (cd "$W/prompt" && shasum -a 256 -c --status SHA256.txt) || die "the builder prompt folder is not its fourteen texts and the SHA256.txt $XPS that passes"
test "$(lsa "$W/m6" | tr "\n" " ")" = "$M6L" && nof "$W/m6" && test "$(h256 "$W/m6/SHA256.txt")" = $XMS && (cd "$W/m6" && shasum -a 256 -c --status SHA256.txt) || die "m6/ is not its two texts and the SHA256.txt $XMS that passes"
nof "$W/logs" && test "$(lsa "$W/logs" | wc -l | tr -d " ")" = $NLG && test "$(lsa "$W/logs" | cut -c1-4 | tr "\n" " ")" = "$(seq -f "%03g-" 1 $NLG | tr "\n" " ")" || die "logs/ is not logs 001 to $NLG, each number once"
(cd "$W/logs" && for f in $(lsa .); do echo "$(shasum -a 256 "$f" | cut -c1-64)  $(wc -c < "$f" | tr -d " ")  $f"; done) > "$T/logs-index.txt"
test "$(h256 "$T/logs-index.txt")" = $XLI || die "the logs are not those your delivery command indexed, $XLI"
sed -nE "s|^(logs/[0-9]{3}-[A-Za-z0-9._-]+\.log) ([0-9a-f]{64})\$|\2  \1|p" "$P0/repo/$BLP" | LC_ALL=C sort -u > "$T/reg"
test "$(grep -c "" "$T/reg" || true)" = $NRG || die "the register of the build log at $H does not name $NRG logs"
(cd "$W" && shasum -a 256 -c "$T/reg" > "$T/regout" 2>&1) || { grep -v -e ": OK\$" "$T/regout" | head -n 50; die "a log that the register of the build log at $H names is missing from logs/ or differs from the SHA-256 it gives; send this output to the drafting assistant"; }
cpx "$W/logs" "$P0/E1/logs" && cpx "$W/pr" "$P0/E1/pr" && cpx "$W/m6" "$P0/E1/m6" && cp "$W/prompt/SHA256.txt" "$P0/E1/prompt-SHA256.txt" || die "copy of E1 failed"
(cd "$P0/E1" && find logs pr m6 prompt-SHA256.txt -type f | LC_ALL=C sort | while IFS= read -r f; do shasum -a 256 "$f"; done) > "$P0/E1/builder-files.sha256"
test "$(grep -c "" "$P0/E1/builder-files.sha256")" = $((NLG+8)) && test "$(cd "$P0/E1" && find . -type f ! -name builder-files.sha256 | wc -l | tr -d " ")" = $((NLG+8)) && (cd "$P0/E1" && shasum -a 256 -c --status builder-files.sha256) || die "the E1 list does not hold every builder file, or does not check"
(cd "$P0/prompt" && shasum -a 256 -c --status ../E1/prompt-SHA256.txt) || die "E1/prompt-SHA256.txt does not pass against the signed texts in prompt/"
echo "E1: $((NLG+8)) files listed: $NLG logs as indexed ($XLI), $NRG of them as the register of the build log gives them, 4 pr files, m6/ $XMS, the prompt list $XPS"
echo "=== 5. E3 and E4: your runs of B17"
test "$(h256 "$B17M/MANIFEST.sha256")" = $XE3 && test "$(lsa "$B17M/logs" | tr "\n" " ")" = "$B17L" && nof "$B17M/logs" && test -f "$B17M/load-waits.log" && test ! -L "$B17M/load-waits.log" && (cd "$B17M/logs" && shasum -a 256 -c --status ../MANIFEST.sha256) || die "the MacBook run is not the one your delivery command recorded, $XE3"
cpx "$B17M/logs" "$P0/E3/logs" && cp "$B17M/load-waits.log" "$B17M/MANIFEST.sha256" "$P0/E3/" && cp -R "$T/E4/." "$P0/E4/" || die "copy of E3 or E4 failed"
for e in "E3 $XE3" "E4 $XE4"; do e1=${e%% *}; test "$(h256 "$P0/$e1/MANIFEST.sha256")" = "${e#* }" && test "$(grep -c "" "$P0/$e1/MANIFEST.sha256")" = 4 && (cd "$P0/$e1/logs" && shasum -a 256 -c --status ../MANIFEST.sha256) || die "$e1 does not match its manifest"; done
echo "E3: manifest $XE3; E4: manifest $XE4; each holds logs/ ($(echo $B17L)), load-waits.log and MANIFEST.sha256"
echo "=== 6. E5: your check of the session record, without main-record/ and selftest-records/"
test "$(lsa "$E5S" | tr "\n" " ")" = "$E5L" && test "$(h256 "$E5S/MANIFEST.sha256")" = $XM5 || die "the check folder is not the one your delivery command made, $XM5"
test "$(lsa "$E5S/main-record")" = "$MREC" && test -L "$E5S/main-record/$MREC" || die "main-record/ does not hold only the link to the record of the builder session"
echo "MANIFEST.sha256 $XM5$E5T" | while read -r name x; do test -n "$name" || continue; test -f "$E5S/$name" && test ! -L "$E5S/$name" && cp "$E5S/$name" "$P0/E5/$name" && test "$(h256 "$P0/E5/$name")" = "$x" || { echo "DIFFERS $name"; exit 1; }; done || die "E5: a file of the check folder is not the one your delivery command saved"
(cd "$P0/E5" && shasum -a 256 -c --status MANIFEST.sha256) && test "$(grep -c "" "$P0/E5/MANIFEST.sha256")" = $NE5 && test "$(lsa "$P0/E5" | wc -l | tr -d " ")" = $((NE5+1)) || die "E5 does not match its manifest"
test "$(tail -n 1 "$P0/E5/selftest.txt") $(tail -n 1 "$P0/E5/check.txt") $(tail -n 1 "$P0/E5/b4.txt")" = "SELFTEST_OK CHECK_OK B4_OK" || die "E5 does not end SELFTEST_OK, CHECK_OK and B4_OK"
cp "$P0/E5/b4-count.mjs" "$P0/prompt/b4-count.mjs" && cmp -s "$P0/E5/record-check-2-slice.mjs" "$P0/prompt/record-check-2-slice.mjs" || die "E5: a script is not the signed text"
echo "E5 from $(basename "$E5S"): $NE5 files in its manifest $XM5; SELFTEST_OK, CHECK_OK, B4_OK; main-record/ and selftest-records/ left out"
echo "=== 7. E6: the record of your delivery on $TB at $TBC, copied in step 3"
(cd "$P0/E6" && find . -type f | LC_ALL=C sort | sed "s|^\./||" | while IFS= read -r f; do shasum -a 256 "$f"; done) > "$T/e6.sha256"
test "$(grep -c "" "$T/e6.sha256")" = $NE6 && test "$(h256 "$T/e6.sha256")" = $XE6 || die "the record of your delivery on $TB at $TBC is not the one the review prompt was drafted on, $XE6"
cp "$T/e6.sha256" "$P0/E6/SHA256.txt" && (cd "$P0/E6" && shasum -a 256 -c --status SHA256.txt) || die "E6 does not match its SHA256.txt"
echo "E6: $NE6 files of $TB at $TBC, listed in E6/SHA256.txt $XE6"
echo "=== 8. key-shaped strings in what the reviewer reads (by shape; no key file is opened)"
KRE="sk-(ant|cp)-[A-Za-z0-9_-]{12,}|sk-[A-Za-z0-9_-]{20,}|gh[pousr]_[A-Za-z0-9]{20,}|github_pat_[A-Za-z0-9_]{20,}|AKIA[0-9A-Z]{16}|xox[abpors]-[A-Za-z0-9-]{10,}|npm_[A-Za-z0-9]{36}|-----BEGIN [A-Z ]*PRIVATE KEY"
GR=0; LC_ALL=C grep -arhoE -e "$KRE" "$P0/prompt" "$P0/E1" "$P0/E3" "$P0/E4" "$P0/E5" "$P0/E6" > "$T/s1" || GR=$?; test $GR -le 1 || die "the search for key-shaped strings failed"
GR=0; LC_ALL=C grep -arhoE --exclude-dir=.git -e "$KRE" "$P0/repo" > "$T/s2" || GR=$?; test $GR -le 1 || die "the search for key-shaped strings failed"
LC_ALL=C sort -u "$T/s1" > "$T/shapes"; LC_ALL=C sort -u "$T/s2" > "$T/shapes.repo"
NK=$(LC_ALL=C comm -23 "$T/shapes" "$T/shapes.repo" | grep -c "" || true); NL=$(LC_ALL=C comm -12 "$T/shapes" "$T/shapes.repo" | grep -c "" || true)
test "$NK" = 0 || die "$NK key-shaped string(s) that no file of the repository holds are in the folder, not printed here; nothing goes to the reviewer; send this output, and nothing of the files, to the drafting assistant"
echo "key-shaped strings outside repo/: $NL, each a literal that a file of the repository holds; others: 0"
echo "=== 9. prompt/SHA256.txt and the quotes of the review prompt"
(cd "$P0/prompt" && for f in $(LC_ALL=C ls); do shasum -a 256 "$f"; done; for m in ../E1/builder-files.sha256 ../E3/MANIFEST.sha256 ../E4/MANIFEST.sha256 ../E5/MANIFEST.sha256 ../E6/SHA256.txt; do shasum -a 256 "$m"; done) > "$T/SHA256.txt"
cp "$T/SHA256.txt" "$P0/prompt/SHA256.txt"; (cd "$P0/prompt" && shasum -a 256 -c --status SHA256.txt) || die "prompt/SHA256.txt does not check"
NP=$(cd "$P0/prompt" && ls | grep -vx SHA256.txt | wc -l | tr -d " "); test "$NP" = $NPX && test "$(grep -c "" "$P0/prompt/SHA256.txt")" = $((NP+5)) || die "prompt/ holds $NP files besides SHA256.txt, not $NPX, or SHA256.txt does not list them all"
cat > "$T/qc.pl" <<"GEN_m6c2_QC"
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
GEN_m6c2_QC
perl "$T/qc.pl" "$P0" "$P0/prompt/$RP" 4 || die "a quote of the review prompt is not in its source; send this output to the drafting assistant"
echo "=== 10. read-only copies, the folder in place, the prompt on the clipboard"
chmod -R a-w "$P0/prompt" "$P0/E1" "$P0/E3" "$P0/E4" "$P0/E5" "$P0/E6"
test ! -e "$D" || die "$D appeared while this command ran"
mv "$P0" "$D" || die "cannot move $P0 to $D"; DONE=1; cd "$D"
(cd prompt && shasum -a 256 -c --status SHA256.txt) && test "$(git -C repo rev-parse HEAD)" = $H && test -z "$(git -C repo status --porcelain --untracked-files=all)" && test -z "$(ls -A logs)$(ls -A scratch)" || die "$D does not check after the move; move it away and run this command again"
pbcopy < "$D/prompt/$RP" || die "the clipboard could not be set; $D is complete and in place; copy prompt/$RP by hand"
test "$(pbpaste | shasum -a 256 | cut -c1-64)" = "$XRP" || die "the clipboard differs from the review prompt; $D is complete and in place; copy prompt/$RP by hand"
echo "REVIEW FOLDER READY: $D (repo at $(git -C "$D/repo" rev-parse HEAD)); prompt/SHA256.txt $(h256 "$D/prompt/SHA256.txt"), $(grep -c "" "$D/prompt/SHA256.txt") lines"
echo "PROMPT_COPIED; load now: $(sysctl -n vm.loadavg)"; hz
echo "NEXT, in a new terminal tab: cd $D && agy   then choose a Gemini model, start a new conversation and paste the prompt"
' || echo STOPPED
