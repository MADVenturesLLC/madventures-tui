cd ~ && bash -ec '
set -u
RX0=f48e382f9e9df0686fb8b9180dcd3d2d775441f892d581fea65ef8546f390577
VPIN=PASS:14:0:0:0:0:49:5:15
die() { echo "STOP: $1"; exit 1; }
h256() { shasum -a 256 "$1" | cut -c1-64; }
hex40() { case "$1" in ""|*[!0-9a-f]*) return 1;; esac; test ${#1} -eq 40; }
hex64() { case "$1" in ""|*[!0-9a-f]*) return 1;; esac; test ${#1} -eq 64; }
nfi() { find "$1" -type f | wc -l | tr -d " "; }
nln() { if [ -f "$1" ]; then grep -c "" "$1" || true; else echo 0; fi; }
echo "=== second M6 correction, Tier-2 review: the check of Phase 3B plan section 2C, the report uploaded to the transfer branch and the verdict posted on pull request 264, which stays a draft, as decivantiq (DEC-20261228-01 B18 and its Addendum 2 B3; DEC-20261108-04 C7) (bash $BASH_VERSION)"
echo "GitHub writes this command makes, as decivantiq, and no other: (1) one commit on claude/awesome-cray-vqrzbt that adds the report as transfer/m6/review-c2/review-m6-c2.md; (2) the report posted verbatim, after a note, as one or more new comments on pull request 264."
echo "  It marks nothing ready, merges nothing, edits no title, description or comment, resolves no thread, re-runs nothing, requests no reviewer and pushes nothing else."
echo "Every check comes before the first write. If it stops before it says UPLOADED or that an upload or a post may have been made, nothing was written and it may run again. After a write, do not run it again: the next step is yours (Addendum 2 B3)."
W=/Users/michaeldaley/builds/review-m6-c2; RP=/Users/michaeldaley/builds/review-m6-c2.md; UP=transfer/m6/review-c2/review-m6-c2.md
H=b22909b96b5a6066769430e40e2486da18884498; B=998bf121e7b83aeca6ed9c84618ccc632760dc82; PF=review-prompt-m6-c2-antigravity-r2.md
PX=22fbeddc418d31413be774bf027b7e9ce54a8e829a5280e990fe82ab48de6460; XPD=f893110db382aeea4de70c0afa802762e637f1e5f348ce333bf2b360e1f7a7f9; XPB=a9d11bd7ef0fda0339770830eb0726ff1a87da7179360219058ff9df01be272a
XPT=708cbf6ae63768cf1d3434b81d04dee2238357d108271e5f6317372b8284eb3e; XR=47861723138df861d8d4fb6bfc261365a1b8c952b0dbb8130003b8919adee60b; XDB=fcf33dfbe13c2354bf0e1b063f9fb422747a46cee00b7420bceff2b81457b345
XPS=39a04154c392ee4ecd2d2e06813fbf90051d694115c005912f95c1d396c03f59; XMS=3d14272233f6e7984f6479ee28ea75d61bec6b8212c4b2634355094b364eb939; XLI=f6b798879ef5961cf6b3f88bc12a4d8eb39ca29434f407bf8ae22fb2fb3887db; NLG=243
XE3=90010c35ebc151b5db235e3b9e28033d2b653c3aef951106f278b9b850c68ca5; XE4=824589e86822f61c15629522b5b2708e9128acdbdd2489e86ee90f0ca01f1307
XM5=b49eaede3e02e1c382c9b475eee0d09d9e5d3b6b310c6b55f653dddbea065ecd; XE6=9a903697d1ba18e7634074427252a20bc4d3554d307b8df5d515b03616a2c661
CPF=7e1e1188b14a54111433c33ba7c1fed761d5bcdbf5ff212da99e16c3f8e36469; XCV=85fc0dcfa8fd3f36d9fcb27754869c91cbc0c6c4923680b4e49c80754b01ac99; XCV2=c2c03002651f43463155ed127a75df3c8aa90f7dd8a56c5ebad53261acd5eb9e
XIN=200dde91f4caad3d353a68d508c0d1bb31079e8717abe8a08b570b31eeb7792c
G="env -u GH_TOKEN -u GITHUB_TOKEN gh"; R=MADVenturesLLC/madventures-tui; N=264; BR=build/3b-m6-r1; TB=claude/awesome-cray-vqrzbt; NI=14
CMX="7700621105 github-actions[bot] 7714518725 decivantiq 7757016351 decivantiq"; BOT=7700621105; VCM=7714518725; VCM2=7757016351; NCX=14
CIX="Analyze (actions);Analyze (javascript-typescript);Analyze (python);CodeQL;Verify;Verify (macOS);attribution-shape;code-review;fork-pr-notice;tui-chaos (macOS);tui-chaos (ubuntu-24.04);validate-code-review;"
hex64 "$RX0" || die "the SHA-256 of the report (RX0) is not set in this command; it is filled in only from the value the reviewer printed"
hex64 "$XIN" || die "the SHA-256 XIN in this command is not set"
case "$VPIN" in PASS:*|FAIL:*|INCONCLUSIVE:*) ;; *) die "what the Founder read in the reviewer output (VPIN) is not set in this command";; esac
test -z "${CLAUDECODE:-}${CODEX_SANDBOX:-}${CODEX_SANDBOX_NETWORK_DISABLED:-}${CODEX_THREAD_ID:-}" || die "run this in a plain terminal, not inside an agent session"
test "$(uname -sm)" = "Darwin arm64" || die "run this on the MacBook"
for t in git perl gh jq base64 shasum seq; do command -v $t >/dev/null || die "$t not found"; done
test -f "$RP" && test -d "$W" || die "no report at $RP or no folder at $W"
HNM="her"; HNM="${HNM}mes"; HP="[${HNM:0:1}]${HNM:1}"
hz() { NBG=$(ps -axo command= | grep -i -e "$HP" | grep -v -e chrome-devtools-mcp | wc -l | tr -d " ")
  echo "processes naming $HNM, counts only: $NBG"; test "$NBG" = 0 || die "stop $HNM first, by its launch agent, or, if its launch agent is not loaded, quit its app: $NBG processes name it, and this command uses the decivantiq login (DEC-20261228-01 Addendum 2 B3; DEC-20261129-01 B14)$1"; }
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
66388d9a15aa76343266bd9bd37cfb8105935f6a8982ed20863f3c7500804d0f  DEC-20261201-01-addendum-1-reinstall.md
826c527540e7682ce257491ab90579b88cb8240d247f1221b43300a3b278fbbd  DEC-20261210-01-addendum-2-governed-configuration.md
6c9f6151dec155ba6d13e017bb078c81a4fc2f66a1723ab55377c439b30ce6e9  DEC-20261210-01-addendum-5-model-in-the-configuration.md
a1798c0902d974acbc2ee67e64e2fbf0a93124588f6beffdd2e2ea5f29564873  DEC-20261210-01-h3-records-and-m6.md
d1cf9e44b2f18f61369d1344245e19eecb8bf515bae815077f04a61aa0e5bfca  DEC-20261213-01-addendum-1-first-configuration.md
ee47d33c89192e61e7fffd00a38752873b0074966dcb1f75d767e3788d36d48a  DEC-20261213-01-addendum-2-probe-findings.md
b3d16b636e4fa051dc6319cbd92628f64f6f9b746c35acf5f41f40cd3bc0c5df  DEC-20261213-01-governed-codex-0.177.4.md
f2ce021892f8abfb7f547ca18cff495dffe11a6f01e8f69f9c0a7762a8aeb43c  DEC-20261214-01-m6-records.md
2039ca7f11259d0f983809848ed2eb969bcbab815033d0c8f005a33a484387a7  DEC-20261215-01-addendum-1-model-refused.md
8d72b1f10ef8131f5318c08a29dd15dda45c0e9616f8bbe3b152d52fb11c630a  DEC-20261215-01-m6-correction.md
f82b39b2351619f6256e422ec41c2f2508c3f2fcd2dcc2d78637c330264d7e4d  DEC-20261216-01-m6-correction-verdict.md
5b373ea43365b1e868f10834c3bc9b7525f8424c36e785fbca27e4d9d6e9f24d  DEC-20261227-01-m7-certification.md
af03e7af9351ec212b01d683e2e7015fabe33fdcc0ed033a54e164b05f2e6ea5  DEC-20261228-01-addendum-1-configuration.md
4c631968e0df1ef8a93695af7ddeaf0936c0ccad8c84b046ed4bac4fe1348d13  DEC-20261228-01-addendum-2-review.md
49384bcadf0f216a30cbd54d5f6a407b34a17c12414735bff7c3f892300945b4  DEC-20261228-01-m6-correction-2.md
2dcff5987b35e4a1e7c60e1b9229f32f7ebca58376ea0af0d39ba2b6ef647689  b4-count.mjs
eaa8672753ed31aa081057609d2dc3ce0ee8d19a2219dcdfdb5e9750666eb247  builder-prompt-m6-c2-codex-macbook.md
46c2c32e7a767227800a9382fd498f42618dc3f892152d1506c9526a8653fc5c  m6-c2-config-restore.sh
8c088fa82601b0c12ec8ea1c7e23c45035a85961f6bb23b1f656a93392694df5  m6-c2-setup.sh
2307ba92ff7e129a1aa3928e10a640b9857f7c9dcfb463a13baee700e1e2e78f  m6-deliver-5.sh
c6f335bca48b274540875905b6a2efdf36373cf503ab02fb7972c5b428b33329  m6-deliver-6.sh
7e1e1188b14a54111433c33ba7c1fed761d5bcdbf5ff212da99e16c3f8e36469  pr-264-comment-7700621105.md
f893110db382aeea4de70c0afa802762e637f1e5f348ce333bf2b360e1f7a7f9  pr-264-description.md
b2366a292b34ac789895e41b673ef7f42005d0c5dab08306b600f8b11964c8d3  record-check-2-slice.mjs
22fbeddc418d31413be774bf027b7e9ce54a8e829a5280e990fe82ab48de6460  review-prompt-m6-c2-antigravity-r2.md
EXP
cat > "$T/exp-b" <<"EXP"
90010c35ebc151b5db235e3b9e28033d2b653c3aef951106f278b9b850c68ca5  ../E3/MANIFEST.sha256
824589e86822f61c15629522b5b2708e9128acdbdd2489e86ee90f0ca01f1307  ../E4/MANIFEST.sha256
b49eaede3e02e1c382c9b475eee0d09d9e5d3b6b310c6b55f653dddbea065ecd  ../E5/MANIFEST.sha256
9a903697d1ba18e7634074427252a20bc4d3554d307b8df5d515b03616a2c661  ../E6/SHA256.txt
EXP
{ cat "$T/exp-a"; echo "$(h256 "$W/E1/builder-files.sha256")  ../E1/builder-files.sha256"; cat "$T/exp-b"; } > "$T/exp-prompt"
if cmp -s "$T/exp-prompt" "$W/prompt/SHA256.txt"; then echo "prompt/SHA256.txt is the list your setup wrote: 30 lines, every one pinned here but that of E1/builder-files.sha256, which is checked with E1 below, SHA-256 $(h256 "$W/prompt/SHA256.txt")"; else diff "$T/exp-prompt" "$W/prompt/SHA256.txt" | head -20; fail "prompt/SHA256.txt is not the list your setup wrote"; fi
(cd "$W/prompt" && shasum -a 256 -c --status SHA256.txt) && test "$(nfi "$W/prompt")" = 26 && test "$(h256 "$W/prompt/$PF")" = $PX && echo "prompt/: 25 texts and SHA256.txt, every one matching, with every manifest and list of E1 and E3 to E6; the review prompt is $PX" || fail "prompt/ does not match its SHA256.txt, holds other files, or the review prompt is not $PX"
(cd "$W/E1/logs" && for f in $(LC_ALL=C ls -A); do echo "$(shasum -a 256 "$f" | cut -c1-64)  $(wc -c < "$f" | tr -d " ")  $f"; done) > "$T/li" || fail "E1/logs/ could not be read"
test "$(h256 "$T/li")" = $XLI && test "$(grep -c "" "$T/li")" = $NLG && echo "E1/logs/: the $NLG logs of the builder session that your delivery command indexed, $XLI" || fail "E1/logs/ are not the $NLG logs your delivery command indexed, $XLI"
test "$(h256 "$W/E1/pr/m6-c2-report.md") $(h256 "$W/E1/pr/pr-body.md") $(h256 "$W/E1/pr/pr-title.txt") $(h256 "$W/E1/pr/declined-breaks.txt")" = "$XR $XPB $XPT $XDB" && test "$(nfi "$W/E1/pr")" = 4 && echo "E1/pr/: the final report, pr-body.md, pr-title.txt and declined-breaks.txt, each its known SHA-256" || fail "E1/pr/ is not the four builder files"
test "$(h256 "$W/E1/m6/SHA256.txt")" = $XMS && test "$(grep -c "" "$W/E1/m6/SHA256.txt")" = 2 && (cd "$W/E1/m6" && shasum -a 256 -c --status SHA256.txt) && test "$(nfi "$W/E1/m6")" = 3 && echo "E1/m6/: its two texts and SHA256.txt $XMS" || fail "E1/m6/ is not its two texts and the SHA256.txt $XMS"
test "$(h256 "$W/E1/prompt-SHA256.txt")" = $XPS && (cd "$W/prompt" && shasum -a 256 -c --status ../E1/prompt-SHA256.txt) && echo "E1/prompt-SHA256.txt: $XPS, whose texts match those in prompt/" || fail "E1/prompt-SHA256.txt is not $XPS, or does not pass against the signed texts in prompt/"
(cd "$W/E1" && find logs pr m6 prompt-SHA256.txt -type f | LC_ALL=C sort | while IFS= read -r f; do shasum -a 256 "$f"; done) > "$T/bf" || fail "the files of E1 could not be listed"
cmp -s "$T/bf" "$W/E1/builder-files.sha256" && test "$(nfi "$W/E1")" = $((NLG + 9)) && echo "E1/builder-files.sha256: every file of E1 by its SHA-256, $((NLG + 8)) lines, $(h256 "$W/E1/builder-files.sha256")" || fail "E1/builder-files.sha256 is not the list of the files of E1, or E1 holds another file"
(cd "$W/E3/logs" && shasum -a 256 -c --status ../MANIFEST.sha256) && test "$(h256 "$W/E3/MANIFEST.sha256")" = $XE3 && test "$(nfi "$W/E3")" = $(( $(nln "$W/E3/MANIFEST.sha256") + 1 )) && echo "E3 unchanged: MANIFEST.sha256 $XE3" || fail "E3 does not match its manifest $XE3, or holds another file"
(cd "$W/E4/logs" && shasum -a 256 -c --status ../MANIFEST.sha256) && test "$(h256 "$W/E4/MANIFEST.sha256")" = $XE4 && test "$(nfi "$W/E4")" = $(( $(nln "$W/E4/MANIFEST.sha256") + 1 )) && echo "E4 unchanged: MANIFEST.sha256 $XE4" || fail "E4 does not match its manifest $XE4, or holds another file"
(cd "$W/E5" && shasum -a 256 -c --status MANIFEST.sha256) && test "$(h256 "$W/E5/MANIFEST.sha256")" = $XM5 && test "$(nfi "$W/E5")" = $(( $(nln "$W/E5/MANIFEST.sha256") + 1 )) && test ! -e "$W/E5/main-record" && test ! -e "$W/E5/selftest-records" && echo "E5 unchanged: MANIFEST.sha256 $XM5, without main-record/ and selftest-records/, as your setup left it" || fail "E5 does not match its manifest $XM5, holds another file, or holds main-record/ or selftest-records/"
(cd "$W/E6" && shasum -a 256 -c --status SHA256.txt) && test "$(h256 "$W/E6/SHA256.txt")" = $XE6 && test "$(grep -c "" "$W/E6/SHA256.txt")" = 8 && test "$(nfi "$W/E6")" = 9 && test "$(LC_ALL=C ls -A "$W/E6" | tr "\n" " ")" = "SHA256.txt founder-delivery-6 " && echo "E6 unchanged: the 8 files of the record of your delivery on $TB at 621ca692, each as E6/SHA256.txt $XE6 lists it" || fail "E6 is not the 8 files of the record your setup copied, as E6/SHA256.txt $XE6 lists them"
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
echo "=== the verdict"
NIP=$(grep -c " PASS$" "$T/items" || true)
echo "classifications in order: $CL; failing items: $(grep " FAIL$" "$T/items" | cut -d" " -f1 | tr "\n" " " || true); inconclusive items: $(grep " INCONCLUSIVE$" "$T/items" | cut -d" " -f1 | tr "\n" " " || true)"
if [ "$NH" = 0 ]; then FTX="no finding"; else FTX="$NH findings: $NS SUBSTANTIVE, $NA ADVISORY and $NN NOT COUNTING"; fi
test "$V:$NIP:$NH:$NS:$NA:$NN:$NLL:$NLS:$QN" = "$VPIN" || die "the report does not give what the Founder read in the reviewer output, $VPIN (verdict, items PASS, findings, SUBSTANTIVE, ADVISORY, NOT COUNTING, logs listed, scripts listed, quoted blocks); it gives $V:$NIP:$NH:$NS:$NA:$NN:$NLL:$NLS:$QN; nothing was posted; send this output to the drafting assistant"
echo "the report gives what the Founder read: $VPIN (verdict, items PASS, findings, SUBSTANTIVE, ADVISORY, NOT COUNTING, logs listed, scripts listed, quoted blocks)"
if [ "$V" = PASS ]; then
  for s in "2279 pass" "0 fail"; do grep -qF -- "$s" "$RK" || die "the report does not hold $s, which the note this command posts says it reports; nothing was posted; send this output to the drafting assistant"; done
  echo "the report holds its own run of bare bun test at 2279 pass and 0 fail, as the note says"
fi
if [ "$V" = PASS ]; then
  test "$NIP" = $NI && test "$NS" = 0 || die "the report states PASS, but not every item passes or a finding is SUBSTANTIVE; nothing was posted; send this output to the drafting assistant"
  echo "VERDICT PASS: ITEMS 1 TO $NI PASS; $FTX; NO SUBSTANTIVE FINDING"
else
  echo "VERDICT $V: of items 1 to $NI, $NIP PASS, $NF FAIL and $NIC INCONCLUSIVE; $FTX. It is posted as it stands; under DEC-20261228-01 B18 a FAIL or a SUBSTANTIVE finding returns to the Founder, and the pull request stays a draft, as it does on a PASS"
fi
echo "=== GitHub, before posting: as the setup of this review left it"
hz "; one may have started while this command ran; nothing was posted"
test "$($G api user --jq .login)" = decivantiq || die "gh login is not decivantiq; nothing was posted"
PRS=$($G api repos/$R/pulls/$N --jq "[.state,(.draft|tostring),.head.ref,.head.sha,.base.ref,.user.login,(.auto_merge|tostring)]|join(\" \")") || die "cannot read pull request $N; nothing was posted"
test "$PRS" = "open true $BR $H main decivantiq null" || die "pull request $N is not an open draft by decivantiq from $BR at $H into main with auto-merge not set ($PRS); nothing was posted; send this output to the drafting assistant"
test "$($G api repos/$R/pulls/$N --jq .title | shasum -a 256 | cut -c1-64)" = $XPT || die "the title of pull request $N is not pr-title.txt $XPT; nothing was posted"
MNOW=$($G api repos/$R/commits/main --jq .sha) || die "cannot read main; nothing was posted"
test "$($G api repos/$R/compare/$B...$H --jq "[.status,(.ahead_by|tostring),(.behind_by|tostring),(.files|length|tostring)]|join(\" \")")" = "ahead 17 0 38" || die "the head is not 17 commits ahead of $B with 38 paths; nothing was posted"
test "$($G api -H "Accept: application/vnd.github.raw" "repos/$R/contents/transfer/$PF?ref=$TB" | shasum -a 256 | cut -c1-64)" = $PX || die "the review prompt on the transfer branch is not $PX; nothing was posted"
test "$($G api repos/$R/pulls/$N --jq .body | perl -0777 -pe "s/\r//g; s/\s+\z//" | shasum -a 256 | cut -c1-64)" = $XPD || die "the description is not pr-body.md $XPB as posted, $XPD; nothing was posted"
echo "pull request $N: open draft by decivantiq from $BR at $H, auto-merge not set, 17 commits and 38 paths on $B, into main, now at $MNOW (recorded); the title and the description are those your delivery command posted; the review prompt on the transfer branch matches"
$G api "repos/$R/commits/$H/check-runs?per_page=100" --jq "(.total_count|tostring), (.check_runs[]|[.name,.status,(.conclusion // \"none\"),(.id|tostring),(.app.slug // \"none\")]|join(\"|\"))" > "$T/ci" || die "cannot read the check runs at $H; nothing was posted"
NCI=$(tail -n +2 "$T/ci" | grep -c "" || true); test "$(head -n 1 "$T/ci")" = "$NCI" || die "the check runs at $H are not all on one page; nothing was posted"
tail -n +2 "$T/ci" | grep -v -e "[|]cursor\$" > "$T/cin" || true; tail -n +2 "$T/ci" | grep -e "[|]cursor\$" > "$T/cur" || true; NCU=$(grep -c "" "$T/cur" || true); NCO=$(grep -c "" "$T/cin" || true)
CIB=$(grep -vE -e "[|]completed[|]success[|][0-9]+[|][^|]+\$" -e "^fork-pr-notice[|]completed[|]skipped[|][0-9]+[|][^|]+\$" "$T/cin" | tr "\n" ";")
test -z "$CIB" || die "the check runs at $H are not each completed with success, but fork-pr-notice skipped, as the setup of this review found them: $CIB; nothing was posted; send this output to the drafting assistant"
test "$NCO" = "$NCX" || die "the check runs at $H other than those of the GitHub app cursor are $NCO, not the $NCX the setup of this review found; nothing was posted; send this output to the drafting assistant"
CIN=$(cut -d"|" -f1 "$T/cin" | LC_ALL=C sort -u | tr "\n" ";"); test "$CIN" = "$CIX" || die "the check runs at $H are not those the setup of this review found: $CIN; nothing was posted"
echo "check runs at $H: $NCO, each completed with success but fork-pr-notice skipped, as at the setup of this review"
if [ "$NCU" != 0 ]; then echo "besides them, $NCU check run(s) of the GitHub app cursor, which are not a check, review or gate (DEC-20261112-01 B7), for information: $(cut -d"|" -f1,3 "$T/cur" | tr "|\n" " ;")"; fi
CM0=$($G api --paginate "repos/$R/issues/$N/comments?per_page=100" --jq ".[]|\"\(.id) \(.user.login)\"") || die "could not list the comments on pull request $N; nothing was posted"
CM0=$(printf "%s\n" "$CM0" | tr "\n" " " | sed "s/ *$//")
test "$CM0" = "$CMX" || die "pull request $N does not hold exactly the three comments the setup of this review found, $CMX (found: $CM0); nothing was posted; send this output to the drafting assistant"
$G api "repos/$R/issues/comments/$BOT" --jq "([.id,.user.login,.created_at]|map(tostring)|join(\" \")), .body" > "$T/cpf" || die "cannot read comment $BOT; nothing was posted"
test "$(h256 "$T/cpf")" = $CPF || die "comment $BOT is not as the review prompt was drafted on and the setup of this review copied it, $CPF; nothing was posted; send this output to the drafting assistant"
CUP=$($G api "repos/$R/issues/comments/$BOT" --jq .updated_at) || die "cannot read comment $BOT; nothing was posted"
$G api "repos/$R/issues/comments/$VCM" --jq "([.id,.user.login,.created_at]|map(tostring)|join(\" \")), .body" > "$T/cv" || die "cannot read comment $VCM; nothing was posted"
test "$(h256 "$T/cv")" = $XCV || die "comment $VCM, the post of the verdict of M6, is not as the setup of this review found it, $XCV; nothing was posted; send this output to the drafting assistant"
$G api "repos/$R/issues/comments/$VCM2" --jq "([.id,.user.login,.created_at]|map(tostring)|join(\" \")), .body" > "$T/cv2" || die "cannot read comment $VCM2; nothing was posted"
test "$(h256 "$T/cv2")" = $XCV2 || die "comment $VCM2, the post of the verdict of the first correction, is not as the setup of this review found it, $XCV2; nothing was posted; send this output to the drafting assistant"
RV0=$($G api --paginate "repos/$R/pulls/$N/reviews?per_page=100" --jq ".[]|(.id|tostring)+\" \"+.user.login+\" \"+.state") || die "cannot read the reviews of pull request $N; nothing was posted"
test -z "$(echo $RV0)" || die "pull request $N holds a review, and the setup of this review found none (found: $(echo $RV0)); nothing was posted; send this output to the drafting assistant"
RC0=$($G api --paginate "repos/$R/pulls/$N/comments?per_page=100" --jq ".[]|.id") || die "cannot read the review comments of pull request $N; nothing was posted"
test -z "$(echo $RC0)" || die "pull request $N holds a review comment, and the setup of this review found none (found: $(echo $RC0)); nothing was posted; send this output to the drafting assistant"
echo "comments exactly $CMX: comment $BOT as the setup of this review copied it ($CPF; last updated at $CUP, for information) and comment $VCM, the post of the verdict of M6 ($XCV), and comment $VCM2, that of the first correction ($XCV2), as the setup found them; no review; no review comment"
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
if [ "$V" != PASS ]; then NRS="This verdict is not PASS. Under DEC-20261228-01 B18 a FAIL or a SUBSTANTIVE finding returns to the Founder, who rules on what follows. This command copies this report to the transfer branch, posts it here and does nothing else; the pull request stays a draft."; else NRS="The reviewer reports that its own run of bare bun test at the head ended with 2279 pass and 0 fail; every test passed in the runs of the Founder on both certification hosts at this head, and the checks Verify and Verify (macOS) passed at the head. This command copies this report to the transfer branch, posts it here and does nothing else: it marks nothing ready, resolves no thread, re-runs nothing and requests no review."; fi
S7TX="each of the $LN files in the reviewer log and scratch folders is listed with a matching SHA-256"
NOTE="Tier-2 review of the second correction of Phase 3B slice M6 under DEC-20261228-01 B18, at the exact head of its builder session, from the review prompt with SHA-256 $PX (transfer/$PF on branch $TB of $R), run in Antigravity on the MacBook of the Founder, reviewer id antigravity. The report records the harness and the model as the harness showed them. The check of Phase 3B plan section 2C that the Founder ran on the MacBook passed on this report: each of its $QN quoted blocks is in the log, script, evidence file, prompt text or repository lines it names; $S7TX; the review clone is at the head and clean; and the prompt, the description and the evidence folders E1 and E3 to E6 are unchanged against their pins (the folder has no E2). The report gives $V, with $NIP of items 1 to $NI PASS, $NF FAIL and $NIC INCONCLUSIVE, and $FTX. Under DEC-20261228-01 B18 this review gives the verdict of this correction, which counts under its B3, and is not the exact-SHA verdict of plan section 3 M7; a FAIL or a SUBSTANTIVE finding returns to the Founder; a review comment or thread on this pull request is answered, by him or by a commit he authorizes; and under DEC-20261108-04 C7 this pull request stays a draft, is not marked ready and is not merged in this correction. $NRS"
for i in $(seq 1 $NP); do test $(( $(wc -c < "$T/part$i") + ${#NOTE} + 1200 )) -le 65000 || die "part $i is too long for one comment; nothing was posted"; done
echo "the report: $TOT lines, $BYT bytes, in $NP part(s)"
if $G api "repos/$R/contents/$UP?ref=$TB" --jq .sha > "$T/there" 2> "$T/there.err"; then die "$UP is already on $TB; nothing was written by this run; send this output to the drafting assistant"; fi
grep -q "HTTP 404" "$T/there.err" || die "cannot tell whether $UP is on $TB: $(head -n 1 "$T/there.err" | cut -c1-200); nothing was written"
TB0=$($G api "repos/$R/git/ref/heads/$TB" --jq .object.sha) || die "cannot read $TB; nothing was written"; hex40 "$TB0" || die "$TB has no commit id: $TB0; nothing was written"
base64 -i "$RK" | tr -d "\n" > "$T/up.b64" && test -s "$T/up.b64" || die "cannot encode the report; nothing was written"
jq -n --arg m "transfer: Tier-2 review report of the second M6 correction (Founder copy)" --arg b "$TB" --rawfile c "$T/up.b64" "{message:\$m,branch:\$b,content:\$c}" > "$T/put.json" || die "cannot build the upload; nothing was written"
echo "CHECKS_OK: uploading, then posting, as decivantiq"
echo "=== the upload"
UC=$($G api -X PUT "repos/$R/contents/$UP" --input "$T/put.json" --jq .commit.sha) || die "the upload reported a failure, so $UP may or may not be on $TB, and nothing was posted on pull request $N; do not run this again; send this output to the drafting assistant"
hex40 "$UC" || die "the upload returned no commit id, but: $UC; $UP may or may not be on $TB, and nothing was posted on pull request $N; do not run this again; send this output to the drafting assistant"
UPX="$UP is in transfer commit $UC"
UF=$($G api "repos/$R/commits/$UC" --jq "([.parents[].sha]|join(\",\"))+\" \"+([.files[]|.status+\":\"+.filename]|join(\",\"))") || die "$UPX, but the commit cannot be read back; nothing was posted on pull request $N; do not run this again; send this output to the drafting assistant"
test "$UF" = "$TB0 added:$UP" || die "$UPX, but that commit is not one that adds that file alone on $TB0: $UF; nothing was posted on pull request $N; do not run this again; send this output to the drafting assistant"
UB=$($G api -H "Accept: application/vnd.github.raw" "repos/$R/contents/$UP?ref=$UC" | shasum -a 256 | cut -c1-64)
test "$UB" = "$RX0" || die "$UPX, but it reads back as $UB, not $RX0; nothing was posted on pull request $N; do not run this again; send this output to the drafting assistant"
echo "UPLOADED $UP, SHA-256 $RX0, in transfer commit $UC, on $TB0, that file alone"
echo "=== the post"
C=""; START=1; VL=""
st() { ST="uploaded $UP in $UC; posted ${VL:-nothing this command could confirm}; nothing else done: nothing marked ready, no thread resolved, nothing re-run, no reviewer requested"; }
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
  C=$($G api repos/$R/issues/$N/comments -F body=@"$T/b$i" --jq .id) || dst "posting part $i reported a failure, so part $i may or may not be on pull request $N; look at it, and do not run this command again"
  case "$C" in ""|*[!0-9]*) dst "posting part $i returned no comment id, but: $C; so part $i may or may not be on pull request $N; look at it, and do not run this command again";; esac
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
test "$CM1" = "$CMX$CMV" || dst "pull request $N does not hold exactly comment $BOT of github-actions, comments $VCM and $VCM2 of decivantiq and the verdict $VL by decivantiq (found: $CM1)"
PRS1=$($G api repos/$R/pulls/$N --jq "[.state,(.draft|tostring),.head.sha,(.auto_merge|tostring)]|join(\" \")") || dst "cannot read pull request $N"
test "$PRS1" = "open true $H null" || dst "pull request $N is no longer an open draft at $H with auto-merge not set ($PRS1); look at it before anything else"
echo "comments: $BOT of github-actions, $VCM and $VCM2 of decivantiq and this verdict $VL by decivantiq, and no other; still an open draft at $H, auto-merge not set"
st
echo "POSTED $V AT $H: comments $VL, together the report $RX"
if [ -n "$NTL" ]; then echo "NOTE: the folder holds, besides what your setup made, entries not checked and not posted: $NTL"; fi
echo "processes naming $HNM at the end, counts only: $(ps -axo command= | grep -i -e "$HP" | grep -v -e chrome-devtools-mcp | wc -l | tr -d " "); you can start it again now"
echo "DONE: the verdict is posted on pull request $N, which stays a draft (DEC-20261228-01 B18; DEC-20261108-04 C7); state: $ST. Send this whole output to the drafting assistant."
' || echo STOPPED
