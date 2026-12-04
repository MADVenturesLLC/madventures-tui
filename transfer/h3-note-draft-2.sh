cd ~ && bash -ec '
set -u
die() { echo "STOP: $1"; exit 1; }
h256() { shasum -a 256 "$1" | cut -c1-64; }
echo "=== pull request 262 (H3): the note on the Copilot review, version 2 under DEC-20261201-01 Addendum 1, then back to draft (bash $BASH_VERSION)"
echo "This command can be run again: it finds a posted note and a pull request already in draft."
G="env -u GH_TOKEN -u GITHUB_TOKEN gh"; R=MADVenturesLLC/madventures-tui; N=262; C=claude/awesome-cray-vqrzbt
H=65883f2f137efc7eff2ea47bc0cee27975216d80
NX=0fc68b62b6558dbfe94248e590d1b267de74356b3c920ca551fde2ecf407e0c9; XM2=1da054fef893e2974a4b16891231bf67c04cc19ba7bb44321126b24b92a2c59b
NFN=pr262-copilot-note-2.md; M2=builder-prompt-h3-s2-codex-macbook.md
CPR=6145199039; ICS="7333000444 7335707659"
REVS="$CPR copilot-pull-request-reviewer[bot] $H COMMENTED 2026-12-02T05:21:20Z"
RCS="4765109171 $CPR true apps/madbridge/src/tui/live/composition.ts 64;4765109238 $CPR true apps/madbridge/src/tui/live/composition.ts 100;4765109315 $CPR true packages/supervisor/src/build.ts 581;4765109352 $CPR true packages/supervisor/src/build.ts 590"
QM="<!-- os-bridge:code-review quote -->"; NPF="FOUNDER NOTE ON THE COPILOT REVIEW"
D=$(mktemp -d) || die "cannot make a temporary folder"; trap "rm -rf \"$D\"" EXIT; NF=$D/$NFN
prs() { $G api repos/$R/pulls/$N --jq "[.state,.head.sha,.base.ref]|join(\" \")"; }
drf() { $G api repos/$R/pulls/$N --jq ".draft|tostring"; }
revs() { $G api "repos/$R/pulls/$N/reviews?per_page=100" --jq "[.[]|[.id,.user.login,.commit_id,.state,.submitted_at]|map(tostring)|join(\" \")]|join(\";\")"; }
rcs() { $G api "repos/$R/pulls/$N/comments?per_page=100" --jq "[.[]|[.id,.pull_request_review_id,(.user.login|ascii_downcase|contains(\"copilot\")),.path,.line]|map(tostring)|join(\" \")]|join(\";\")"; }
cids() { $G api "repos/$R/issues/$N/comments?per_page=100" --jq "[.[]|(.body // \"\") as \$b|select(\$b|startswith(\"$1\"))|.id|tostring]|join(\" \")"; }
newc() { $G api "repos/$R/issues/$N/comments?per_page=100" --jq "[.[]|(.body // \"\") as \$b|select((.id|tostring) as \$i|(\"$ICS $1\"|split(\" \")|index(\$i))|not)|select((.user.login!=\"github-actions[bot]\") or (\$b|startswith(\"$QM\")|not))|.id|tostring]|join(\" \")"; }
HNM="her"; HNM="${HNM}mes"; HP="[${HNM:0:1}]${HNM:1}"
hz() { NBG=$(ps -axo command= | grep -i -e "$HP" | grep -v -e chrome-devtools-mcp | wc -l | tr -d " ")
  echo "processes naming $HNM, counts only: $NBG$1"; test "$NBG" = 0 || die "stop $HNM first by its launch agent: $NBG processes name it, and this command uses the decivantiq login (DEC-20261129-01 B14; DEC-20261201-01 Addendum 1 B9)"; }
test -z "${CLAUDECODE:-}" || die "run this in a plain terminal, not inside an agent session"
hz ""
case "$NX$XM2" in *[!0-9a-f]*) die "a SHA-256 of the signed texts in this command is not set";; esac
test ${#NX} = 64 && test ${#XM2} = 64 || die "a SHA-256 of the signed texts in this command is not set"
test "$(uname -s)" = Darwin || die "run this on the MacBook"
for t in perl shasum gh grep; do command -v $t >/dev/null || die "$t not found"; done
test "$($G api user --jq .login)" = decivantiq || die "gh login is not decivantiq"
echo "=== the pull request, its reviews and its comments"
test "$(prs)" = "open $H main" || die "pull request $N is not open at $H against main"
DR=$(drf) || die "cannot read pull request $N"; echo "pull request $N is open at $H against main; draft: $DR"
test "$(revs)" = "$REVS" || die "the reviews are not exactly Copilot review $CPR at the head; send this output to the drafting assistant"
echo "one review: Copilot $CPR at the head, COMMENTED at 2026-12-02T05:21:20Z"
test "$(rcs)" = "$RCS" || die "the review comments are not exactly the four of review $CPR that the note answers; send this output to the drafting assistant"
echo "four review comments of review $CPR: 4765109171, 4765109238, 4765109315, 4765109352, on the paths and lines the note names"
EXN=$(cids "$NPF") || die "cannot read the comments on pull request $N"
NEWC=$(newc "$EXN") || die "cannot read the comments on pull request $N"
test -z "$NEWC" || die "a comment other than $ICS, the note and a code-review quote by github-actions exists ($NEWC); nothing was posted or changed; send this output to the drafting assistant"
echo "comments: $ICS (the code-review quote and the Tier-2 verdict), and a posted note if any"
echo "=== the signed texts on $C"
TCN=$($G api "repos/$R/commits?sha=$C&path=transfer/$NFN&per_page=1" --jq ".[0].sha") || die "cannot read the history of $C"
test ${#TCN} = 40 || die "transfer/$NFN is not on $C"
$G api "repos/$R/contents/transfer/$NFN?ref=$TCN" -H "Accept: application/vnd.github.raw" > "$NF" || die "cannot read the note at $TCN"
test "$(h256 "$NF")" = $NX || die "the note on $C, at its last commit $TCN, is not the signed text $NX"; echo "the note on $C, at its last commit $TCN, is the signed text $NX"
TCM=$($G api "repos/$R/commits?sha=$C&path=transfer/$M2&per_page=1" --jq ".[0].sha") || die "cannot read the history of $C"
test ${#TCM} = 40 || die "transfer/$M2 is not on $C"
$G api "repos/$R/contents/transfer/$M2?ref=$TCM" -H "Accept: application/vnd.github.raw" > "$D/$M2" || die "cannot read the second-session prompt at $TCM"
test "$(h256 "$D/$M2")" = $XM2 || die "the second-session prompt on $C, at its last commit $TCM, is not the signed text $XM2"
test "$(grep -c -e "$XM2" "$NF")" = 1 || die "the note does not quote the SHA-256 of the second-session prompt"
echo "the second-session prompt on $C, at its last commit $TCM, is the signed text $XM2, which the note quotes"
echo "=== the note on the Copilot review"
if [ -z "$EXN" ]; then
  hz " (before the note)"
  EXN=$($G api repos/$R/issues/$N/comments -F body=@"$NF" --jq .id) || die "the note may not have been posted; run this command again, it finds a posted note"
  echo "POSTED the note: comment $EXN"
else
  test "$(echo $EXN | wc -w | tr -d " ")" = 1 || die "more than one note comment: $EXN"
  echo "the note is already posted as comment $EXN"
fi
test "$($G api repos/$R/issues/comments/$EXN --jq .user.login)" = decivantiq || die "comment $EXN is not by decivantiq"
$G api repos/$R/issues/comments/$EXN --jq .body | perl -0777 -pe "s/\r//g; s/\n+\z//" > "$NF.posted" || die "cannot read comment $EXN"
perl -0777 -pe "s/\n+\z//" "$NF" > "$NF.signed"
cmp -s "$NF.posted" "$NF.signed" || die "comment $EXN differs from the signed note; send this output to the drafting assistant"
echo "comment $EXN equals the signed note, line endings normalized"
echo "=== back to draft"
DR=$(drf) || die "cannot read pull request $N"
if [ "$DR" = true ]; then echo "pull request $N is already a draft"; else
  test "$(prs)" = "open $H main" || die "pull request $N is no longer open at $H against main"
  PID=$($G api repos/$R/pulls/$N --jq .node_id) || die "cannot read pull request $N"
  test -n "$PID" || die "pull request $N has no node id"
  hz " (before the change to draft)"
  CD=$($G api graphql -f query="mutation{convertPullRequestToDraft(input:{pullRequestId:\"$PID\"}){pullRequest{isDraft}}}" --jq .data.convertPullRequestToDraft.pullRequest.isDraft) || die "the change to draft failed; the note is posted; run this command again"
  test "$CD" = true || die "the change to draft did not report a draft: $CD; the note is posted; run this command again"
  echo "CHANGED pull request $N to draft"
fi
test "$(drf)" = true || die "pull request $N is not a draft; the note is posted; run this command again"
test "$(prs)" = "open $H main" || die "pull request $N is no longer open at $H against main"
test "$(revs)" = "$REVS" && test "$(rcs)" = "$RCS" || die "a review or a review comment appeared while this ran; send this output to the drafting assistant"
echo "NOTE POSTED as comment $EXN, equal to the signed note $NX; PULL REQUEST $N IS A DRAFT at $H; no thread was resolved and no run was re-run; paste this whole output to the drafting assistant"
' || echo STOPPED
