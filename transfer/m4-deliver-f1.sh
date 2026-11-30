cd ~ && bash -ec '
die() { echo "STOP: $1"; exit 1; }
h256() { shasum -a 256 "$1" | cut -c1-64; }
echo "=== M4: follow-up 1 of the Founder delivery command of DEC-20261129-01 B12 (m4-deliver.sh 041cff46): B25 on the Ubuntu PC and the rest of the copies, after run 20261130T163442Z stopped in part 5 (bash $BASH_VERSION)"
TR=MADVenturesLLC/madventures-tui; G="env -u GH_TOKEN -u GITHUB_TOKEN gh"; TB=claude/awesome-cray-vqrzbt; BR=build/3b-m4-r1; N=260
B=97b8b4c67a4170c942dc1c3db96379783f718773; H=6ac5b5eb8633deb02230935b5190f2f7229b40d8
XIN=ff6235a60fda3759322f03c46e8c8683d2e25cdbfc91ca6a7c5f0342c42be627; XM1=5553c386ba29b29585adc80aa25ba0cd4e44d8a37b939fd8070261c6e5558a97
XEM1=10e3dd0050fd6c628cd07cb99726f4e6c47736ebd5add56cbbf1badb12d3aa67; XEM2=6fdd596038fcdcf80a8cc32ba276f34ea7f9f32552add955a69b2a4fbd382dae; XREC2=ab35af642a5ccff47eb09da1b6afd603f0546e61165e435a858e2c76f3d40d5f
RUN=20261130T163442Z; E1=/Users/michaeldaley/builds/m4-record-check/check-$RUN; E2=/Users/michaeldaley/builds/m4-founder-break/run-$RUN; E3=/Users/michaeldaley/builds/m4-delivery/run-$RUN; U5=$E3/upload; F1=$E3/follow-up-1
UP=transfer/m4/founder-delivery; UH=michaeldaley@michaeldaley-z890-pro-rs-wifi-white; UF=m4-b25-run-6ac5b5eb.sh
KEYRE="sk-(cp|ant)-[A-Za-z0-9_-]{12,}|gh[pousr]_[A-Za-z0-9]{20,}|github_pat_[A-Za-z0-9_]{20,}|AKIA[0-9A-Z]{16}|xox[abposr]-[A-Za-z0-9-]{10,}|npm_[A-Za-z0-9]{36}|BEGIN [A-Z ]*PRIVATE KEY|(^|[^A-Za-z0-9])sk-[A-Za-z0-9_-]{20,}"
HNM="her"; HNM="${HNM}mes"
test -z "${CLAUDECODE:-}" || die "run this in a plain terminal, not inside an agent session"
test "$(uname -sm)" = "Darwin arm64" || die "run this on the MacBook"
for t in jq perl shasum base64 ssh caffeinate; do command -v $t >/dev/null || die "$t not found"; done
T2=$(mktemp -d); CM=$T2/cm
bye() { ssh -o ControlPath="$CM" -O exit "$UH" >/dev/null 2>&1 || true; rm -rf "$T2"; }
trap bye EXIT
caffeinate -i -w $$ >/dev/null 2>&1 &
NOTES=""; note() { NOTES="$NOTES
NOTE: $1"; echo "NOTE: $1"; }
hz() { NH=$(ps -axo command= | grep -i "[h]ermes" | grep -v -e chrome-devtools-mcp | wc -l | tr -d " ")
  echo "processes naming $HNM, counts only: $NH"; test "$NH" = 0 || die "pause $HNM first: $NH processes name it (this command uses the decivantiq login; DEC-20261129-01 B14)$1"; }
gethash() { BS=$($G api "repos/$TR/contents/$UP/$1?ref=$2" --jq .sha < /dev/null) || { echo unreadable; return 0; }
  $G api "repos/$TR/git/blobs/$BS" --jq .content < /dev/null | perl -MMIME::Base64 -0777 -ne "print decode_base64(\$_)" | shasum -a 256 | cut -c1-64; }
cat > "$T2/landed.txt" <<"M4_F1_LANDED_5e2a"
5553c386ba29b29585adc80aa25ba0cd4e44d8a37b939fd8070261c6e5558a97 b25/b25-macbook-MANIFEST.sha256
5d544299cedfd17934fb00c281dfceff7b4b3b6867dbf3eda8361e3e0fa07849 b25/b25-macbook.txt
861ca60b75d92330429935b7ce37eee2e9d9c9e96614c57990cd32c8b352b421 b25/b25-summary.txt
a5832aae0dab4bd625936967ec5bbc749572d432e6745609030d2dcb4b2b9f03 b25/b25-ubuntu.txt
7b7b5f2961b2bf34270a033d0b4739b7030c39e4e0e8c0b3d688f6b0e75d89ed breaks/5b/break.diff
23bc95f0720ae635db69eeb955491b21ae9c73b3466f48fb7d89a55bdb518927 breaks/5b/broken-test.log
0697f4a7214f70fb45febba481226e893dbe21c0a6aa29eab5f272ceef30dbac breaks/5b/restore.txt
af228977b1752973c0791b58bb85a9270e1165c77db9f664b65e2faa3542be6f breaks/5b/restored-test.log
d82ccd53fcde1851ee32fb9aeae6d9c6cc7d2b73af9c8ce07b5f69d860ea3057 breaks/5b/waits.log
27f730d38198923b161f0b1411136618b9986a9dbafa390d53f6e068eb9ae01e breaks/6.1/break.diff
2d3e0264cad6d2c428ec4ec6fc29a93028d326a8190554533b9326fc01bfe4d7 breaks/6.1/broken-test.log
1fa898ca8e12de52e10b3b10152f4d6e23a03b76360909e02371dc1ef679f9ba breaks/6.1/restore.txt
51c0e244594686f9cf4e36696b22c90590daeac171e8546d32fd1f2528ae3bb2 breaks/6.1/restored-test.log
be52f34e44c96bee6f1a2f29e8c5ec564125d418e8ad83a58c668ce691166782 breaks/6.1/waits.log
0ce3a8609cbc7ee536d39f667b1ae27968e2e5d77302dfec758a7db8f95dd867 breaks/6.11/break.diff
58e5362cbcefc354cd085a1f91d81809dddd9d3e071f7ca6fd57570a36ac33fc breaks/6.11/broken-test.log
6de07e87c743ea8406273385beb379f5e5afc11df75fe7368e5dcce478ca2a09 breaks/6.11/restore.txt
489cf69142a6e1a6141d2e0c8191f13948bf8a70e12ee488bb1c4bcd8cc87cc4 breaks/6.11/restored-test.log
153da36d44f2c76084d3159700c92a38607c51b4438058174c4b32795dd6576e breaks/6.11/waits.log
806e6f0e257c1ea7d64d561c35c2bdef1cbb8a1784ab7dd06284343a7413155f breaks/6.12/break.diff
a363b34ac2c7c04af433754e78b7fca70872db5da93ccc15bb26b811f5e748b0 breaks/6.12/broken-test.log
08fe095fc9d44c12a04f7c87089d6ebee597793a7775b6dd849cdc7c3488f9e0 breaks/6.12/restore.txt
54be9022d485277bdcec596ce3a66370c0f1f73e0da6894dc74ce585fc42b768 breaks/6.12/restored-test.log
d0408e006c231f844130a16f9e03aee01a94701b6bae603eea20d1ade6385527 breaks/6.12/waits.log
00f9d1cf02391c12e32d9bedac559fd09d419140f4d8207378d2356beacbc14b breaks/6.2/break.diff
80e6ed0e0c10c24fec4951d2c8de946c9abe80f09933cbfc886fdbe03b1e0c69 breaks/6.2/broken-test.log
cde50dc78c24c2d3ed0bf5ba3c24fb4b69c6f4dc6c0b38758c65bc689c5d220a breaks/6.2/restore.txt
d1d1213fd18f3f09e1f1bea62573a8d9e2d2b7cb8745b893b6250b0a7dc4c0e0 breaks/6.2/restored-test.log
a772df30efd483dc84aee1220234dfe3234ee006673eb6498287bb05e28db084 breaks/6.2/waits.log
1424aab877bbe8ac06bd78a2e7d78622b0e788dfabd715ee16ea72e654555ce3 breaks/6.5/break.diff
98e273283c95c2f3b6ea88468a9c2405834c8aac214af640ae96802abaa35a3d breaks/6.5/broken-test.log
a29fc0b3ce93c1c745761419dc4a756be508c57471355e1903c28515065d2f26 breaks/6.5/restore.txt
fd9fe27418265d56025fdae69091bcb085c368d15d46d07baf0e6026b44b3e49 breaks/6.5/restored-test.log
ad5aa1bcd731719e67304d5b4721e1377bcefe66660fdb0abf615d0774919a8f breaks/6.5/waits.log
a8da0194fe66264c56a847b9b516da0640a1da5fef84d316088d8bea9755175f breaks/6.7d/break.diff
c4f06a531d7396c7162dd268f78a71e613159d9697d1ddc0c18be796c527fe2f breaks/6.7d/broken-test.log
ee92604c3724770b9149f7ee1fe23311dfa36c3c4243055ce5bd8dc9a5757a22 breaks/6.7d/restore.txt
ba761f942a080e4fee6926c9446f521db25ff4defbb5b88b577cb012a29105ec breaks/6.7d/restored-test.log
bd2292749fce514d2eed78376a12a1b28108111b8db29dd218501d08c3e2180a breaks/6.7d/waits.log
0ca4af50d15259dd06fb8a0fd71d915fc83ed95f161ffd7ba485cdab82adc302 breaks/6.7e/break.diff
2814d571e4154d42f2f3b3c7ed34a44d090e8698e72f7a0bea38034d6b353688 breaks/6.7e/broken-test.log
ee92604c3724770b9149f7ee1fe23311dfa36c3c4243055ce5bd8dc9a5757a22 breaks/6.7e/restore.txt
b6b02c36e412a234d957a58a54990ef53ccffb0385b660bb0137087b6dbaee20 breaks/6.7e/restored-test.log
2d855dc39beb3d70fc1b8faa078fd2e6b6df28c925a79d8c9ec8ee5b0402976f breaks/6.7e/waits.log
0d46651ef0c3bba03721898e7534dc4333e2a2872a3130b9f49630b6445778ef breaks/6.8/break.diff
33112ec6c77c6d37cf853dd64d337df57f5666f8a817384500b86863c2824c64 breaks/6.8/broken-test.log
71c13595785cd73f871bca77d46eb70419e159fdf33cb2e1424400c525dbdb95 breaks/6.8/restore.txt
1b0fbc3a28685bd51ecaa9a88719dc46f9b9ec4d61213d3102cb5b07c45a0af8 breaks/6.8/restored-test.log
5a9ffb49ab448332e41bfaa55668bd6d3d125697bcc7e177511fc49a7118f365 breaks/6.8/waits.log
7e884411ff6496549d740820b3b6a1669ccbef1fbcf50b59ff9d63b65b409914 breaks/6.9a/break.diff
594853d21242f0f6ffbbdf4f61a628a364f162d14ad62c733457e3144c0cb389 breaks/6.9a/broken-test.log
e763a91540680b381ca5cf446850fd89c5cee8fa34da088d092fa78ab9d8deae breaks/6.9a/restore.txt
1b1db84f26f48fb61e12bf3b93d51e7f4e3f4d144df9577b8276b455c9f7c83b breaks/6.9a/restored-test.log
975eeb1b011c75cff994b43c2c4c568129233ab642ad9a34dbf7406ec36b4a7c breaks/6.9a/waits.log
5e28048e2a6cd851aed09f57fb0120335ce0543e00fdaa3225f29c7ab2f2ad7e breaks/7.1/break.diff
eff61a4526ad2168b32cca118c84b3ebb5d059990c495d6d0244f5c0a2cbe3d8 breaks/7.1/broken-test.log
M4_F1_LANDED_5e2a
cat > "$T2/rest.txt" <<"M4_F1_REST_8b1c"
breaks/7.1/restore.txt
breaks/7.1/restored-test.log
breaks/7.1/waits.log
breaks/7.4/break.diff
breaks/7.4/broken-test.log
breaks/7.4/restore.txt
breaks/7.4/restored-test.log
breaks/7.4/waits.log
breaks/7.6/break.diff
breaks/7.6/broken-test.log
breaks/7.6/restore.txt
breaks/7.6/restored-test.log
breaks/7.6/waits.log
breaks/7.6b/break.diff
breaks/7.6b/broken-test.log
breaks/7.6b/restore.txt
breaks/7.6b/restored-test.log
breaks/7.6b/waits.log
breaks/7.7/break.diff
breaks/7.7/broken-test.log
breaks/7.7/restore.txt
breaks/7.7/restored-test.log
breaks/7.7/waits.log
breaks/MANIFEST.sha256
breaks/break-record.txt
breaks/install.log
pr-facts.txt
record-check.txt
store-locate.txt
M4_F1_REST_8b1c
test "$(wc -l < "$T2/landed.txt" | tr -d " ")" = 56 && test "$(wc -l < "$T2/rest.txt" | tr -d " ")" = 29 || die "the lists of this command are not 56 and 29 files"

echo "=== 0. the first run, the MacBook and GitHub before any change"
for e in "$E1" "$E2" "$E3" "$U5"; do test -d "$e" || die "not found: $e"; done
test ! -e "$F1" || die "ALREADY EXISTS: $F1 (this follow-up has run before; send this output to the drafting assistant)"
test "$(h256 "$E1/MANIFEST.sha256")" = $XEM1 || die "the record-check evidence MANIFEST.sha256 is not $XEM1"
test "$(h256 "$E2/MANIFEST.sha256")" = $XEM2 && test "$(h256 "$E2/break-record.txt")" = $XREC2 || die "the break record or its MANIFEST.sha256 is not the one the first run printed"
(cd "$E2" && shasum -a 256 -c --status MANIFEST.sha256) || die "a file of the break run differs from its MANIFEST.sha256"
test "$(h256 "$E3/m4-b25-run.sh")" = $XIN || die "the B25 run script of the first run is not $XIN"
test "$(h256 "$E3/b25-macbook-MANIFEST.sha256")" = $XM1 || die "the MacBook B25 manifest is not $XM1"
test ! -e "$U5/.DS_Store" || note "$U5 holds a .DS_Store (a Finder file); it is left out"
(cd "$U5" && find . -type f ! -name .DS_Store | sed "s|^\./||" | LC_ALL=C sort) > "$T2/u5.txt"
(cut -d" " -f2 "$T2/landed.txt"; cat "$T2/rest.txt") | LC_ALL=C sort > "$T2/want.txt"
cmp -s "$T2/u5.txt" "$T2/want.txt" || die "the upload folder $U5 does not hold exactly the 85 files of the first run"
while read -r x f; do test "$(h256 "$U5/$f")" = "$x" || die "$U5/$f is not $x"; done < "$T2/landed.txt"
for LB in 7.4=12e73a955d9fe51ff2b99812016feea0be6dd7c51af1df81929aceebebb8aa10 7.6=d382053a601dda8da7b7ea87f5166b6a6d4bcdb7e5373a82435df784b2e051d0 7.6b=e1c04a306e0a1f7ea9127c3f03c4c9da802459222c1f1641d66ae826ec7b0775 7.7=7c1425448ecec66670006a2c62caea42147acdbd1439ec477e36f310d07fe15f; do
  test "$(h256 "$U5/breaks/${LB%%=*}/break.diff")" = "${LB#*=}" || die "breaks/${LB%%=*}/break.diff is not the signed patch"; done
test "$(h256 "$U5/breaks/MANIFEST.sha256")" = $XEM2 && test "$(h256 "$U5/breaks/break-record.txt")" = $XREC2 || die "the copies of the break record differ from the run"
while read -r f; do case "$f" in breaks/MANIFEST.sha256|breaks/break-record.txt) ;; breaks/*) grep -qxF "$(h256 "$U5/$f")  logs/${f#breaks/}" "$E2/MANIFEST.sha256" || die "$U5/$f is not as in the break run manifest";; esac; done < "$T2/rest.txt"
grep -qxF "$(h256 "$U5/store-locate.txt")  ./store-locate.txt" "$E1/MANIFEST.sha256" || die "$U5/store-locate.txt is not as in the record-check manifest"
cmp -s "$U5/pr-facts.txt" "$E3/pr-facts.txt" || die "$U5/pr-facts.txt differs from $E3/pr-facts.txt"
grep -qx "M4_B25_DONE host=macbook head=$H result=PASS" "$U5/b25/b25-macbook.txt" || die "the MacBook B25 record of the first run is not a PASS"
echo "the first run: record-check MANIFEST $XEM1; break record $XREC2, MANIFEST $XEM2, every file as listed; B25 run script $XIN; MacBook B25 PASS, manifest $XM1; the upload folder holds the 85 files: the 56 copied ones as on GitHub, the 26 break files left as in the break manifest, store-locate.txt as in the record-check manifest, pr-facts.txt as written"
hz ""
test "$($G api user --jq .login)" = decivantiq || die "gh login is not decivantiq"
PS=$($G api repos/$TR/pulls/$N --jq "[.state,(.draft|tostring),.head.ref,.head.sha,.base.ref,.user.login]|join(\" \")") || die "cannot read pull request $N"
test "$PS" = "open true $BR $H main decivantiq" || die "pull request $N is not an open draft by decivantiq from $BR at $H into main: $PS"
test "$($G api "repos/$TR/git/ref/heads/$BR" --jq .object.sha)" = "$H" || die "$BR on GitHub is not at $H"
M=$($G api repos/$TR/commits/main --jq .sha) || die "cannot read main"
echo "gh login decivantiq; pull request $N an open draft by decivantiq from $BR at $H into main; main is $M"
TC=$($G api "repos/$TR/commits/$TB" --jq .sha) || die "cannot read $TB"
while read -r x f; do test "$(gethash "$f" "$TC")" = "$x" || die "$UP/$f on $TB is not $x"; done < "$T2/landed.txt"
while read -r f; do EX=$($G api --silent "repos/$TR/contents/$UP/$f?ref=$TC" 2>&1 < /dev/null) && die "$UP/$f is already on $TB"; case "$EX" in *"Not Found"*) ;; *) die "cannot confirm that $UP/$f is absent: $EX";; esac; done < "$T2/rest.txt"
echo "$TB at $TC: the 56 copies of the first run there, each read back as a git blob and equal to the local file (breaks/7.1/broken-test.log among them); the other 29 absent"
mkdir -p "$F1"

echo "=== 4a. one ssh connection to the Ubuntu PC, opened now while you are here; type the Ubuntu PC password once if ssh asks for it"
UB=1
ssh -o ConnectTimeout=15 -o ServerAliveInterval=30 -o ForwardAgent=no -o ForwardX11=no -o ControlMaster=yes -o ControlPath="$CM" -o ControlPersist=2h -fN "$UH" || { UB=0; note "the ssh connection to the Ubuntu PC could not be opened; B25 there not started; the copies go on"; }
if [ $UB = 1 ]; then echo "connected; the Ubuntu run comes after the copies of part 5a"; fi
sx() { ssh -o ControlPath="$CM" -o ControlMaster=no -o BatchMode=yes "$UH" "$@"; }

echo "=== 5a. the 29 copies the first run did not make, as decivantiq, to $UP on $TB (read back as git blobs, not raw)"
hz "; nothing more was copied"
NU=0; NW=0
up() { f=$1; S=$2; X1=$(h256 "$S")
  n=$(grep -cE "$KEYRE" "$S" || true); if [ "$n" != 0 ]; then NW=$((NW+1)); note "$f holds $n key-like strings; it was not uploaded; paste nothing of it"; return 0; fi
  b=$(echo "$f" | tr "/" "_"); base64 -i "$S" | tr -d "\n" > "$T2/$b.b64"
  jq -n --arg m "transfer: M4 Founder delivery, $f" --arg b "$TB" --rawfile c "$T2/$b.b64" "{message:\$m,branch:\$b,content:\$c}" > "$T2/$b.json" || die "cannot build the upload of $f after $NU files of this follow-up"
  c=$($G api -X PUT "repos/$TR/contents/$UP/$f" --input "$T2/$b.json" --jq .commit.sha < /dev/null) || die "the upload of $f failed after $NU files of this follow-up; send this output to the drafting assistant"
  test "$(gethash "$f" "$c")" = "$X1" || die "$UP/$f on GitHub differs, or cannot be read back"
  NU=$((NU+1)); echo "$UP/$f $X1 in $c"; sleep 1; }
while read -r f; do up "$f" "$U5/$f"; done < "$T2/rest.txt"

echo "=== 4b. B25 on the Ubuntu PC from a fresh clone at $H (B12 item 4, B14, B25), the same run script $XIN; a failure here is recorded and leaves pull request $N a draft"
O=$F1/b25-ubuntu-2.txt
if [ $UB = 1 ]; then
  if sx "cat > $UF" < "$E3/m4-b25-run.sh"; then
    { sx "if test \"\$(sha256sum $UF | cut -c1-64)\" = $XIN; then bash $UF; else echo M4_B25_NOT_STARTED: the copy on the Ubuntu PC is not $XIN; exit 1; fi" < /dev/null 2>&1 && echo "run exit status 0" || echo "run exit status $?"; } | tee "$O"
  else echo "M4_B25_NOT_STARTED: the copy of the run script over ssh failed" | tee "$O"; fi
else echo "M4_B25_NOT_STARTED: no ssh connection to the Ubuntu PC" | tee "$O"; fi
RL=$(grep -E "^M4_B25_(DONE|NOT_STARTED)" "$O" | tail -1 || true)
case "$RL" in "M4_B25_DONE host=ubuntu head=$H result=PASS") RU=PASS;; *) RU=NOT_PASSED; note "B25 on the ubuntu host did not pass: ${RL:-no result line}; recorded; pull request $N stays a draft";; esac
sed -n "/^manifest:\$/,/^manifest_sha256=/p" "$O" | sed -e "1d" -e "\$d" > "$F1/b25-ubuntu-2-MANIFEST.sha256"
XM2=$(sed -n "s/^manifest_sha256=//p" "$O" | tail -1); if [ -n "$XM2" ] && [ "$(h256 "$F1/b25-ubuntu-2-MANIFEST.sha256")" = "$XM2" ]; then echo "ubuntu: manifest $XM2"; else rm -f "$F1/b25-ubuntu-2-MANIFEST.sha256"; note "no manifest of the ubuntu run could be read from its output"; fi
{ echo "B25 of DEC-20261129-01 at $H, second summary, by follow-up 1 of the Founder delivery command: the MacBook run of the first run (run $RUN) and the Ubuntu run of this follow-up, from fresh clones of GitHub, run m4-b25-run.sh $XIN."
  echo; echo "macbook (first run, b25-macbook.txt):"; grep -E "^host=|^runtime OK|^fresh clone|^[0-9]{3}-.*command_exit=|^bare bun test summary|^against the builder|^NOTE|^HALT REASON|^processes naming|^manifest_sha256=|^M4_B25_|^run exit status" "$U5/b25/b25-macbook.txt" | sed "s/^/    /" || true
  echo; echo "ubuntu (this follow-up, b25-ubuntu-2.txt; the first run did not start it: its scp of the run script ended with Connection closed):"; grep -E "^host=|^runtime OK|^fresh clone|^[0-9]{3}-.*command_exit=|^bare bun test summary|^against the builder|^NOTE|^HALT REASON|^processes naming|^manifest_sha256=|^M4_B25_|^run exit status" "$O" | sed "s/^/    /" || true
  echo; echo "Result: macbook=PASS ubuntu=$RU"; } > "$F1/b25-summary-2.txt"
cat "$F1/b25-summary-2.txt"

echo "=== 5b. the copies of this follow-up, as decivantiq"
hz "; the 29 copies of part 5a are made; the Ubuntu record is on the MacBook in $F1; send this output to the drafting assistant"
{ echo "Follow-up 1 of the M4 Founder delivery command (m4-deliver.sh 041cff46), run on the MacBook after run $RUN stopped in part 5."
  echo; echo "The first run stopped at the read-back of breaks/7.1/broken-test.log: gh refused to print the raw file because it holds terminal escape sequences. The upload itself had landed. Its scp of the B25 run script to the Ubuntu PC ended with Connection closed, so B25 did not start there."
  echo; echo "This follow-up checked, before any change: the first run folders (record-check MANIFEST $XEM1; break record $XREC2 and MANIFEST $XEM2 with every file as listed; B25 run script $XIN; MacBook B25 manifest $XM1); the upload folder holding exactly the 85 files; the 56 copies on $TB at $TC, each read back as a git blob and equal to the local file; the other 29 absent; pull request $N an open draft by decivantiq from $BR at $H; main at $M."
  echo; echo "It copied the 29 files ($NU uploaded, $NW withheld), each read back as a git blob, and ran B25 on the Ubuntu PC over one ssh connection (ubuntu=$RU). It then copies, in the same way, b25/b25-summary-2.txt, b25/b25-ubuntu-2.txt, b25/b25-ubuntu-2-MANIFEST.sha256 when its manifest was read, and this file, follow-up-1.txt, each unless it holds a key-like string; the output of the command lists each copy."
  echo; echo "Notes:${NOTES:- none}"; } > "$F1/follow-up-1.txt"
for f in b25-summary-2.txt b25-ubuntu-2.txt b25-ubuntu-2-MANIFEST.sha256; do if [ -f "$F1/$f" ]; then up "b25/$f" "$F1/$f"; fi; done
up follow-up-1.txt "$F1/follow-up-1.txt"
echo "notes:${NOTES:- none}"
echo "M4 DELIVERY COMPLETED BY FOLLOW-UP 1: pull request $N is an open draft at $H; B25: macbook=PASS (first run) ubuntu=$RU; $((56 + NU)) files on $TB under $UP, $NW withheld; paste this whole output to the drafting assistant, and restart $HNM if you stopped it"
' || echo STOPPED
