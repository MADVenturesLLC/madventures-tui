cd ~ && bash -ec '
die() { echo "STOP: $1"; exit 1; }
h256() { shasum -a 256 "$1" | cut -c1-64; }
echo "=== M4: follow-up 2 of the Founder delivery command of DEC-20261129-01 B12 (m4-deliver.sh 041cff46): B25 on the Ubuntu PC over ssh from the MacBook, after the first run and follow-up 1 could not open ssh there (bash $BASH_VERSION)"
TR=MADVenturesLLC/madventures-tui; G="env -u GH_TOKEN -u GITHUB_TOKEN gh"; TB=claude/awesome-cray-vqrzbt; BR=build/3b-m4-r1; N=260
H=6ac5b5eb8633deb02230935b5190f2f7229b40d8; XIN=ff6235a60fda3759322f03c46e8c8683d2e25cdbfc91ca6a7c5f0342c42be627
XF1=a24f3ee2170260a66a64373e675fec5bd928cb51ab9f54a9994bfc5a8007ee7c; XS2=c5ed93eaa33382826c6e8bd8f54d8abb49427d8e547b77faa779e637591608ea; XU2=ed29dd36dd93719aaa923b1f4f46e3290b4be538a4dd649f4ede77a5af1f1af5
RUN=20261130T163442Z; E3=/Users/michaeldaley/builds/m4-delivery/run-$RUN; U5=$E3/upload; F1=$E3/follow-up-1; F2=$E3/follow-up-2
UP=transfer/m4/founder-delivery; UH=michaeldaley@michaeldaley-z890-pro-rs-wifi-white; UF=m4-b25-run-6ac5b5eb.sh
KEYRE="sk-(cp|ant)-[A-Za-z0-9_-]{12,}|gh[pousr]_[A-Za-z0-9]{20,}|github_pat_[A-Za-z0-9_]{20,}|AKIA[0-9A-Z]{16}|xox[abposr]-[A-Za-z0-9-]{10,}|npm_[A-Za-z0-9]{36}|BEGIN [A-Z ]*PRIVATE KEY|(^|[^A-Za-z0-9])sk-[A-Za-z0-9_-]{20,}"
RLRE="^host=|^runtime OK|^fresh clone|^[0-9]{3}-.*command_exit=|^bare bun test summary|^against the builder|^NOTE|^HALT REASON|^processes naming|^manifest_sha256=|^M4_B25_|^run exit status"
HNM="her"; HNM="${HNM}mes"
test -z "${CLAUDECODE:-}" || die "run this in a plain terminal, not inside an agent session"
test "$(uname -sm)" = "Darwin arm64" || die "run this on the MacBook"
for t in jq perl shasum base64 ssh caffeinate; do command -v $t >/dev/null || die "$t not found"; done
T2=$(mktemp -d); trap "rm -rf \"$T2\"" EXIT
caffeinate -i -w $$ >/dev/null 2>&1 &
NOTES=""; note() { NOTES="$NOTES
NOTE: $1"; echo "NOTE: $1"; }
hz() { NH=$(ps -axo command= | grep -i "[h]ermes" | grep -v -e chrome-devtools-mcp | wc -l | tr -d " ")
  echo "processes naming $HNM, counts only: $NH"; test "$NH" = 0 || die "pause $HNM first: $NH processes name it (this command uses the decivantiq login; DEC-20261129-01 B14)$1"; }
gethash() { BS=$($G api "repos/$TR/contents/$UP/$1?ref=$2" --jq .sha < /dev/null) || { echo unreadable; return 0; }
  $G api "repos/$TR/git/blobs/$BS" --jq .content < /dev/null | perl -MMIME::Base64 -0777 -ne "print decode_base64(\$_)" | shasum -a 256 | cut -c1-64; }
NU=0; NW=0
up() { f=$1; S=$2; X1=$(h256 "$S")
  n=$(grep -cE "$KEYRE" "$S" || true); if [ "$n" != 0 ]; then NW=$((NW+1)); note "$f holds $n key-like strings; it was not uploaded; paste nothing of it"; return 0; fi
  b=$(echo "$f" | tr "/" "_"); base64 -i "$S" | tr -d "\n" > "$T2/$b.b64"
  jq -n --arg m "transfer: M4 Founder delivery, $f" --arg b "$TB" --rawfile c "$T2/$b.b64" "{message:\$m,branch:\$b,content:\$c}" > "$T2/$b.json" || die "cannot build the upload of $f after $NU files"
  c=$($G api -X PUT "repos/$TR/contents/$UP/$f" --input "$T2/$b.json" --jq .commit.sha < /dev/null) || die "the upload of $f failed after $NU files; send this output to the drafting assistant"
  test "$(gethash "$f" "$c")" = "$X1" || die "$UP/$f on GitHub differs, or cannot be read back"
  NU=$((NU+1)); echo "$UP/$f $X1 in $c"; sleep 1; }

echo "=== 0. the MacBook and GitHub before any change"
for e in "$E3" "$U5" "$F1"; do test -d "$e" || die "not found: $e"; done
test ! -e "$F2" || die "ALREADY EXISTS: $F2 (this follow-up has run before; send this output to the drafting assistant)"
test "$(h256 "$E3/m4-b25-run.sh")" = $XIN || die "the B25 run script of the first run is not $XIN"
test "$(h256 "$F1/follow-up-1.txt")" = $XF1 && test "$(h256 "$F1/b25-summary-2.txt")" = $XS2 && test "$(h256 "$F1/b25-ubuntu-2.txt")" = $XU2 || die "the record of follow-up 1 on the MacBook is not the one it uploaded"
grep -qx "M4_B25_DONE host=macbook head=$H result=PASS" "$U5/b25/b25-macbook.txt" || die "the MacBook B25 record of the first run is not a PASS"
hz ""
test "$($G api user --jq .login)" = decivantiq || die "gh login is not decivantiq"
PS=$($G api repos/$TR/pulls/$N --jq "[.state,(.draft|tostring),.head.ref,.head.sha,.base.ref,.user.login]|join(\" \")") || die "cannot read pull request $N"
test "$PS" = "open true $BR $H main decivantiq" || die "pull request $N is not an open draft by decivantiq from $BR at $H into main: $PS"
test "$($G api "repos/$TR/git/ref/heads/$BR" --jq .object.sha)" = "$H" || die "$BR on GitHub is not at $H"
M=$($G api repos/$TR/commits/main --jq .sha) || die "cannot read main"
TC=$($G api "repos/$TR/git/ref/heads/$TB" --jq .object.sha) || die "cannot read $TB"
test "$(gethash follow-up-1.txt "$TC")" = $XF1 && test "$(gethash b25/b25-summary-2.txt "$TC")" = $XS2 && test "$(gethash b25/b25-ubuntu-2.txt "$TC")" = $XU2 || die "the copies of follow-up 1 on $TB are not the ones it uploaded"
for f in b25/b25-ubuntu-3.txt b25/b25-ubuntu-3-MANIFEST.sha256 b25/b25-summary-3.txt follow-up-2.txt; do EX=$($G api --silent "repos/$TR/contents/$UP/$f?ref=$TC" 2>&1 < /dev/null) && die "$UP/$f is already on $TB"; case "$EX" in *"Not Found"*) ;; *) die "cannot confirm that $UP/$f is absent: $EX";; esac; done
echo "the B25 run script $XIN; the MacBook B25 PASS of the first run; follow-up 1 recorded on the MacBook and on $TB at $TC; gh login decivantiq; pull request $N an open draft by decivantiq from $BR at $H into main; main is $M"

echo "=== 4. B25 on the Ubuntu PC from a fresh clone at $H (B12 item 4, B14, B25), over ssh from this MacBook, the run script $XIN"
echo "ssh asks for the Ubuntu PC password right after you press Enter. The PC closes the connection if no password comes in time, so press Enter only when you are ready to type it."
printf "\a"; read -r -p "Press Enter when ready: " GO < /dev/tty || die "no terminal to read from; nothing was changed"
O=$T2/b25-ubuntu-3.txt
{ ssh "$UH" "cat > $UF && if test \"\$(sha256sum $UF | cut -c1-64)\" = $XIN; then bash $UF < /dev/null; else echo M4_B25_NOT_STARTED: the copy on the Ubuntu PC is not $XIN; exit 1; fi" < "$E3/m4-b25-run.sh" 2>&1 && echo "run exit status 0" || echo "run exit status $?"; } | tee "$O"
grep -qE "^=== M4: the Founder run of DEC-20261129-01 B25|^M4_B25_NOT_STARTED" "$O" || die "the run did not start on the Ubuntu PC (see the ssh message above); nothing was recorded or uploaded; you can run this command again"
mkdir -p "$F2"; mv "$O" "$F2/b25-ubuntu-3.txt"; O=$F2/b25-ubuntu-3.txt
RL=$(grep -E "^M4_B25_(DONE|NOT_STARTED)" "$O" | tail -1 || true)
case "$RL" in "M4_B25_DONE host=ubuntu head=$H result=PASS") RU=PASS;; *) RU=NOT_PASSED; note "B25 on the ubuntu host did not pass: ${RL:-no result line}; recorded; pull request $N stays a draft";; esac
sed -n "/^manifest:\$/,/^manifest_sha256=/p" "$O" | sed -e "1d" -e "\$d" > "$F2/b25-ubuntu-3-MANIFEST.sha256"
XM3=$(sed -n "s/^manifest_sha256=//p" "$O" | tail -1); if [ -n "$XM3" ] && [ "$(h256 "$F2/b25-ubuntu-3-MANIFEST.sha256")" = "$XM3" ]; then echo "ubuntu: manifest $XM3"; else rm -f "$F2/b25-ubuntu-3-MANIFEST.sha256"; note "no manifest of the ubuntu run could be read from its output"; fi
{ echo "B25 of DEC-20261129-01 at $H, third summary, by follow-up 2 of the Founder delivery command: the MacBook run of the first run (run $RUN) and the Ubuntu run of this follow-up, over ssh from the MacBook, from fresh clones of GitHub, run m4-b25-run.sh $XIN."
  echo; echo "macbook (first run, b25-macbook.txt):"; grep -E "$RLRE" "$U5/b25/b25-macbook.txt" | sed "s/^/    /" || true
  echo; echo "ubuntu (this follow-up, b25-ubuntu-3.txt; the first run and follow-up 1 did not start it: the Ubuntu PC closed each ssh connection at its password prompt):"; grep -E "$RLRE" "$O" | sed "s/^/    /" || true
  echo; echo "Result: macbook=PASS ubuntu=$RU"; } > "$F2/b25-summary-3.txt"
cat "$F2/b25-summary-3.txt"

echo "=== 5. the copies of this follow-up, as decivantiq, to $UP on $TB"
hz "; the Ubuntu record is on the MacBook in $F2; nothing was uploaded; send this output to the drafting assistant"
test "$($G api user --jq .login)" = decivantiq || die "gh login is not decivantiq"
{ echo "Follow-up 2 of the M4 Founder delivery command (m4-deliver.sh 041cff46), run on the MacBook after follow-up 1."
  echo; echo "The first run and follow-up 1 could not open ssh to the Ubuntu PC: each time the PC closed the connection at the password prompt. A later plain ssh from the MacBook, with the password typed at once, authenticated. This follow-up waited for Enter before it called ssh, then copied the run script and ran it over one plain ssh connection."
  echo; echo "Before any change it checked: the B25 run script $XIN; the MacBook B25 PASS of the first run; the record of follow-up 1 on the MacBook and on $TB at $TC; pull request $N an open draft by decivantiq from $BR at $H into main; main at $M."
  echo; echo "Ubuntu B25: $RU. It then copies, each read back as a git blob and unless it holds a key-like string, b25/b25-ubuntu-3.txt, b25/b25-ubuntu-3-MANIFEST.sha256 when the manifest was read, b25/b25-summary-3.txt and this file, follow-up-2.txt; the output of the command lists each copy."
  echo; echo "Notes:${NOTES:- none}"; } > "$F2/follow-up-2.txt"
for f in b25-ubuntu-3.txt b25-ubuntu-3-MANIFEST.sha256 b25-summary-3.txt; do if [ -f "$F2/$f" ]; then up "b25/$f" "$F2/$f"; fi; done
up follow-up-2.txt "$F2/follow-up-2.txt"
echo "notes:${NOTES:- none}"
echo "M4 B25 BY FOLLOW-UP 2: macbook=PASS (first run) ubuntu=$RU; pull request $N is an open draft at $H; $NU files copied to $UP on $TB, $NW withheld; paste this whole output to the drafting assistant, and restart $HNM if you stopped it"
' || echo STOPPED
