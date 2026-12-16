cd ~ && bash -ec '
set -u
die() { echo "STOP: $*; nothing was uploaded unless a line above says UPLOADED"; exit 1; }
F=/Users/michaeldaley/builds/review-m6-c1.md; X=cf962505cf79185b1d8fe4eab9f0da94dcfd9ee7477a3de16420e3110cb599c4
R=MADVenturesLLC/madventures-tui; TB=claude/awesome-cray-vqrzbt; P=transfer/m6/review-c1/review-m6-c1-correction-1.md
G="env -u GH_TOKEN -u GITHUB_TOKEN gh"
echo "=== M6 correction review report r1, after correction 1: the Founder copy for the drafting assistant (upload only; posts nothing on pull request 264)"
HNM="her"; HNM="${HNM}mes"; HP="[${HNM:0:1}]${HNM:1}"
HC=$(ps -axo command= | grep -ci "$HP" || true); echo "processes naming $HNM, counts only: $HC"
test "$HC" = 0 || die "stop $HNM first, by its launch agent: $HC processes name it (this command uses the decivantiq login)"
test -f "$F" && test ! -L "$F" || die "$F is not a plain file"
test "$(shasum -a 256 "$F" | cut -c1-64)" = "$X" || die "$F is not the report the reviewer printed, $X"
KN=$(grep -cE "sk-[A-Za-z0-9_-]{20,}|ghp_[A-Za-z0-9]{20,}|github_pat_[A-Za-z0-9_]{20,}|gho_[A-Za-z0-9]{20,}|AKIA[0-9A-Z]{16}|-----BEGIN [A-Z ]*PRIVATE KEY" "$F" || true)
test "$KN" = 0 || die "the report holds $KN key-like line(s); paste nothing of it"
test "$($G api user --jq .login)" = decivantiq || die "gh login is not decivantiq"
if $G api "repos/$R/contents/$P?ref=$TB" --jq .sha > /dev/null 2>&1; then die "$P is already on $TB"; fi
T=$(mktemp -d); trap "rm -rf \"\$T\"" EXIT
base64 -i "$F" | tr -d "\n" > "$T/c.b64"; test -s "$T/c.b64" || die "cannot encode the report"
jq -n --arg m "transfer: M6 correction review report, correction 1 (Founder copy)" --arg b "$TB" --rawfile c "$T/c.b64" "{message:\$m,branch:\$b,content:\$c}" > "$T/put.json" || die "cannot build the upload"
C=$($G api -X PUT "repos/$R/contents/$P" --input "$T/put.json" --jq .commit.sha) || die "the upload failed"
BS=$($G api "repos/$R/contents/$P?ref=$C" --jq .sha) || die "cannot read $P back at $C; it may be uploaded"
Y=$($G api "repos/$R/git/blobs/$BS" --jq .content | perl -MMIME::Base64 -0777 -ne "print decode_base64(\$_)" | shasum -a 256 | cut -c1-64)
test "$Y" = "$X" || die "$P at $C reads back as $Y, not $X"
echo "UPLOADED $P, SHA-256 $X, in transfer commit $C"
HC=$(ps -axo command= | grep -ci "$HP" || true); echo "processes naming $HNM at the end, counts only: $HC; start it again by its launch agent"
' || echo STOPPED
