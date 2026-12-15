cd ~ && bash -ec '
set -u
W=0; SA="not posted"; SM="not merged"
st() { ST="authorization: $SA; merge: $SM"; }
die() { if [ "$W" = 1 ]; then st; echo "STOP: $1; state: $ST"; else echo "STOP: $1; state: nothing changed"; fi; exit 1; }
h256() { shasum -a 256 "$1" | cut -c1-64; }
echo "=== pull request 265 (the filing of DEC-20261214-01, DEC-20261212-01 and Addenda 2 to 5 of DEC-20261210-01): the merge authorization and the merge under DEC-20261214-01 C2, version 1 (bash $BASH_VERSION)"
echo "GitHub writes this command makes, as decivantiq, and no other: (1) the signed merge authorization posted as one comment; (2) the merge, by merge commit with the head pinned (gh pr merge, else one REST PUT pulls/265/merge)."
echo "  It requests no reviewer, resolves no thread, re-runs nothing, pushes nothing and edits nothing, and it reads pull request 264 and changes nothing on it. It can be run again: it finds a posted authorization and a merge."
G="env -u GH_TOKEN -u GITHUB_TOKEN gh"; R=MADVenturesLLC/madventures-tui; N=265; C=claude/awesome-cray-vqrzbt
H=0681f2a6388cc6a28de246efd27782865ee59fdd; B=b8e39d52dcf85839332acfc612ebe8e6dcc109e5; TREE=1757037fb7c095afe2ebaeb47b9e4bf166c8b983
BH=9618834a5aad7edd46a6f9cd49b12be441402a07c0cf9356de9ee2bd4e2f5f34; PSUM=cfbd6e29b316a09839be1f6d373171c5a7c94961d9369b008f14cfb2e721b30a; NC=1; NP=8; NAD=6; NMO=2
X=a26a087bbcdecfa1baf2ebb00931f6685bd5a5f5f108d5ba47da4d1f0737341a; AF=transfer/pr265-merge-authorization.md
AP=docs/decisions/DEC-20261214-01-m6-records.md; AX=f2ce021892f8abfb7f547ca18cff495dffe11a6f01e8f69f9c0a7762a8aeb43c; AB=eb29068af4b02f14e932448cc61a8b00c6826fc2; AT=transfer/DEC-20261214-01-m6-records.md
FP=docs/decisions/DEC-20261212-01-host-facts-branch.md; FX=72e5bb1c3a2133b81eea4997864ddf422f9b3caba30cffc4d0a8fd563e5d5236
P2=docs/decisions/DEC-20261210-01-addendum-2-governed-configuration.md; X2=826c527540e7682ce257491ab90579b88cb8240d247f1221b43300a3b278fbbd
P3=docs/decisions/DEC-20261210-01-addendum-3-closing-after-failed-stream.md; X3=c03f650ab551c8146179d41d4cb13dc94716096b13aecf331ccc8f0a65ae5151
P4=docs/decisions/DEC-20261210-01-addendum-4-record-reader-and-rollback-race.md; X4=ae43e5da5d5429f2f7cbae6997ec8891c03a4738c210c6c9f5e5d181d4a50f8e
P5=docs/decisions/DEC-20261210-01-addendum-5-model-in-the-configuration.md; X5=6c9f6151dec155ba6d13e017bb078c81a4fc2f66a1723ab55377c439b30ce6e9
SP=docs/superpowers/specs/2026-08-12-phase-3a-runtime-foundation-design.md; SX=80a7a829c725468de42614376615af9f6c8cd76204f362af247dec86a8e9045c
LP=docs/verification/phase-3a-correction-rounds.md; LX=d1377f35563b194ae370184dd98ae71a289f4b5f54f5fe71eebd9fc2c1f19785
CB=7720925011; ICS="$CB"; CI=49444559324; CIS=2026-12-15T02:10:48Z
TJ="Verify (macOS):152202225800:856;Verify:152202226120:431;validate-code-review:152202232925:381"
CK="Analyze (actions):152202218931:completed:success;Analyze (javascript-typescript):152202219302:completed:success;Analyze (javascript-typescript):152202221662:completed:success;Analyze (python):152202222009:completed:success;CodeQL:152202553104:completed:success;Verify (macOS):152202225800:completed:success;Verify:152202226120:completed:success;attribution-shape:152202226009:completed:success;code-review:152205341575:completed:success;fork-pr-notice:152202234445:completed:skipped;tui-chaos (macOS):152202226167:completed:success;tui-chaos (ubuntu-24.04):152202225832:completed:success;validate-code-review:152202232925:completed:success"
RUNS="49444554671 49444555983 49444559324 49444559364 49444559387 49444559463"
TI="docs: file DEC-20261214-01, DEC-20261212-01 and Addenda 2 to 5 of DEC-20261210-01, and enter M6"
N4=264; H4=71576fb428c0d50fb0ca4b024adcc42c7f91331f; C4="7700621105 7714518725"; XR4="cross-referenced daley40-lab 2026-12-15T02:10:46Z 265 -"
QM="<!-- os-bridge:code-review quote -->"; APF="MERGE AUTHORIZATION"
D=$(mktemp -d) || die "cannot make a temporary folder"; trap "rm -rf \"$D\"" EXIT; F=$D/pr265-merge-authorization.md
PN="[.workflow_runs[]|.name]|unique|map(select(.==\"Attribution Shape Check\" or .==\"Code Quality: Push on main\" or .==\"Push on main\"))|length"
CRL="repos/$R/commits/$H/check-runs?per_page=100&filter=latest"; CRA="repos/$R/commits/$H/check-runs?per_page=100&filter=all"; TLU="repos/$R/issues/$N/timeline?per_page=100"
raw() { $G api "repos/$R/contents/$1?ref=$H" -H "Accept: application/vnd.github.raw" | shasum -a 256 | cut -c1-64; }
bodyx() { $G api repos/$R/pulls/$N --jq .body | shasum -a 256 | cut -c1-64; }
revs() { $G api "repos/$R/pulls/$N/reviews?per_page=100" --jq length; }
rcs() { $G api "repos/$R/pulls/$N/comments?per_page=100" --jq length; }
heldn() { $G api "repos/$R/actions/runs?head_sha=$H&per_page=100" --jq "[.workflow_runs[]|select(.status!=\"completed\" or (.conclusion!=\"success\" and .conclusion!=\"skipped\" and .conclusion!=\"neutral\"))]|length"; }
crs() { $G api repos/$R/commits/$H/status --jq "[.statuses[]|select(.context==\"code-review\")|.state][0]"; }
cids() { $G api "repos/$R/issues/$N/comments?per_page=100" --jq "[.[]|(.body // \"\") as \$b|select(\$b|startswith(\"$1\"))|.id|tostring]|join(\" \")"; }
newc() { $G api "repos/$R/issues/$N/comments?per_page=100" --jq "[.[]|select((.id|tostring) as \$i|(\"$ICS $1\"|split(\" \")|index(\$i))|not)|.id|tostring]|join(\" \")"; }
t264() { $G api "repos/$R/issues/$N4/timeline?per_page=100" --jq "[.[]|select(.event!=\"committed\" and .event!=\"commented\")|\"\(.event) \(.actor.login // \"-\") \(.created_at // \"-\") \(.source.issue.number // \"-\") \(.commit_id // \"-\")\"]|join(\"; \")"; }
p264() {
  test "$($G api repos/$R/pulls/$N4 --jq "[.state,(.draft|tostring),(.merged|tostring),.head.sha]|join(\" \")")" = "open true false $H4" || die "pull request $N4 is not an open draft at $H4$1, as DEC-20261214-01 B7 and DEC-20261108-04 C7 keep it (item 3); send this output to the drafting assistant"
  test "$($G api "repos/$R/issues/$N4/comments?per_page=100" --jq "[.[].id|tostring]|join(\" \")")" = "$C4" || die "the comments on pull request $N4 are not exactly $C4$1 (item 3); send this output to the drafting assistant"
  test "$($G api "repos/$R/pulls/$N4/reviews?per_page=100" --jq length)" = 0 || die "pull request $N4 has a review$1 (item 3); send this output to the drafting assistant"
  test "$($G api "repos/$R/pulls/$N4/comments?per_page=100" --jq length)" = 0 || die "pull request $N4 has a review comment$1 (item 3); send this output to the drafting assistant"
  T4=$(t264) || die "cannot read the timeline of pull request $N4"; }
p264pre() { p264 "$1"
  test "$T4" = "$XR4" || die "the timeline of pull request $N4 holds, besides its commits and comments, other than the one cross-reference from pull request $N (item 3): $T4$1; send this output to the drafting assistant"
  echo "pull request $N4, read only: an open draft at $H4; comments $C4 only; no review and no review comment; besides its commits and comments its timeline holds only: $T4$1 (item 3)"; }
tlc() { RD=$($G api "$TLU" --jq "[.[]|select(.event==\"ready_for_review\")|\"\(.actor.login) \(.created_at)\"]|join(\";\")") || die "cannot read the timeline of pull request $N"
  case "$RD" in "decivantiq "*) ;; *) die "the timeline does not hold one ready_for_review event by decivantiq (item 4): $RD";; esac
  case "$RD" in *";"*) die "the timeline holds more than one ready_for_review event (item 4): $RD";; esac
  test "$CIS" \< "${RD#decivantiq }" || die "the ready_for_review event is not after the push of the head, which CI run $CI shows at $CIS (item 4): $RD"
  OT=$($G api "$TLU" --jq "[.[]|select(.event==\"convert_to_draft\" or (.event==\"review_requested\" and .requested_team.slug!=\"owners\") or .event==\"review_request_removed\" or .event==\"copilot_work_started\" or .event==\"reviewed\" or .event==\"head_ref_force_pushed\" or .event==\"auto_merge_enabled\")|.event]|join(\" \")") || die "cannot read the timeline of pull request $N"
  test -z "$OT" || die "the timeline holds what item 4 does not name: $OT; send this output to the drafting assistant"
  test "$($G api "$TLU" --jq "[.[]|select(.event==\"committed\")|.sha]|join(\" \")")" = "$H" || die "the timeline holds commits other than $H; a push voids this authorization"; }
cic() { RA=$($G api "repos/$R/actions/runs?head_sha=$H&per_page=100" --jq "[(.workflow_runs|length|tostring),([.workflow_runs[]|select(.run_attempt!=1 or .status!=\"completed\" or .conclusion!=\"success\")|\"\(.id) \(.name) attempt \(.run_attempt) \(.status) \(.conclusion)\"]|join(\"; \"))]|join(\" | \")") || die "cannot read the runs at the head"
  case "$RA" in "0 | "*) die "no run at the head";; *" | ") ;; *) die "a run at the head is not at its first attempt or did not succeed (items 2 and 7): ${RA#* | }";; esac
  RI=$($G api "repos/$R/actions/runs?head_sha=$H&per_page=100" --jq "[.workflow_runs[].id|tostring]|sort|join(\" \")") || die "cannot read the runs at the head"
  test "$RI" = "$RUNS" || die "the workflow runs at the head are not the six of item 2 (item 7): $RI"
  CR=$($G api repos/$R/actions/runs/$CI --jq "[.name,.head_sha,(.run_attempt|tostring),.status,(.conclusion // \"-\"),.run_started_at]|join(\" \")") || die "cannot read run $CI"
  test "$CR" = "CI $H 1 completed success $CIS" || die "run $CI is not CI at the head, succeeded in its first attempt, started at $CIS (items 2 and 4): $CR"
  TT=$($G api "$CRL" --jq "[.check_runs[]|select(.name==\"Verify\" or .name==\"Verify (macOS)\" or .name==\"validate-code-review\")|\"\(.name):\(.id):\((.completed_at|fromdateiso8601)-(.started_at|fromdateiso8601))\"]|sort|join(\";\")") || die "cannot read the check runs"
  test "$TT" = "$TJ" || die "the check runs of Verify, Verify (macOS) and validate-code-review are not those of item 2: $TT"
  TK=$($G api "$CRA" --jq "[.check_runs[]|select(.app.slug!=\"cursor\")|\"\(.name):\(.id):\(.status):\(.conclusion)\"]|sort|join(\";\")") || die "cannot read the check runs"
  test "$TK" = "$CK" || die "the check runs at the head, other than any Cursor one, are not the thirteen of item 2 (item 7): $TK"; }
HNM="her"; HNM="${HNM}mes"; HP="[${HNM:0:1}]${HNM:1}"
hz() { NBG=$(ps -axo command= | grep -i -e "$HP" | grep -v -e chrome-devtools-mcp | wc -l | tr -d " ")
  echo "processes naming $HNM, counts only: $NBG$1"; test "$NBG" = 0 || die "stop $HNM first: $NBG processes name it, and this command uses the decivantiq login (DEC-20261129-01 B14; DEC-20261201-01 Addendum 1 B9)"; }
mst() { S=-; for i in $(seq 1 30); do S=$($G api repos/$R/pulls/$N --jq .mergeable_state) || S=unread; echo "merge state: $S"; [ "$S" = clean ] && break; sleep 10; done
  if [ "$S" = unstable ]; then
    test "$($G api repos/$R/commits/$H/status --jq .state)" = success || die "merge state unstable and the combined status is not success (item 7)"
    test "$($G api "$CRL" --jq "[.check_runs[]|select(.app.slug!=\"cursor\" and (.status!=\"completed\" or (.conclusion!=\"success\" and .conclusion!=\"skipped\" and .conclusion!=\"neutral\")))]|length")" = 0 || die "merge state unstable, and not because of a Cursor check alone (item 7)"
    test "$($G api "$CRL" --jq "[.check_runs[]|select(.app.slug==\"cursor\" and (.status!=\"completed\" or .conclusion!=\"success\"))]|length")" -ge 1 || die "merge state unstable, and not because of a Cursor check (item 7)"
    echo "merge state unstable: a Cursor check alone leaves it so (item 7)"
  else test "$S" = clean || die "merge state is $S, not clean (item 7)"; fi; }
item7() {
  test "$($G api repos/$R/pulls/$N --jq "[.state,(.draft|tostring),.head.sha,(.auto_merge == null|tostring)]|join(\" \")")" = "open false $H true" || die "pull request $N is no longer open and ready at $H with no automatic merge; a push voids this authorization"
  test "$($G api repos/$R/commits/main --jq .sha)" = $B || die "main has moved from $B; this authorization does not cover the merge (item 7)"
  test "$(bodyx)" = $BH || die "the description is no longer $BH; this authorization does not cover the merge (item 7)"
  TN=$($G api repos/$R/pulls/$N --jq .title) || die "cannot read the title of pull request $N"
  test "$TN" = "$TI" || die "the title of pull request $N changed; this authorization does not cover the merge (item 7)"
  RV=$(revs) || die "cannot read the reviews of pull request $N"; test "$RV" = 0 || die "a review appeared, which this authorization does not name (item 7); nothing was merged; send this output to the drafting assistant"
  RC=$(rcs) || die "cannot read the review comments of pull request $N"; test "$RC" = 0 || die "a review comment appeared, which this authorization does not name (item 7); nothing was merged; send this output to the drafting assistant"
  HN=$(heldn) || die "cannot read the runs on the head"; test "$HN" = 0 || die "a run on the head is held, running or did not succeed (item 7)"
  test "$(crs)" = success || die "the code-review status is not success (item 7)"
  NEWC=$(newc "$1") || die "cannot read the comments on pull request $N"
  test -z "$NEWC" || die "a comment the authorization does not name appeared ($NEWC); nothing was merged; send this output to the drafting assistant"
  tlc
  cic
  p264pre " (read again)"
  echo "item 7: open and ready at $H with no automatic merge; main $B; description $BH; no review and no review comment; every run at the head succeeded in its first attempt, the check runs of item 2 unchanged; code-review success; comments $ICS (edits included) and $1 only; timeline as item 4: $RD; pull request $N4 as item 3 reads it"; }
test -z "${CLAUDECODE:-}" || die "run this in a plain terminal, not inside an agent session"
hz ""
case "$X" in *[!0-9a-f]*) die "the SHA-256 of the signed authorization in this command is not set";; esac
test ${#X} = 64 || die "the SHA-256 of the signed authorization in this command is not set"
test "$(uname -s)" = Darwin || die "run this on the MacBook"
for t in perl shasum seq gh; do command -v $t >/dev/null || die "$t not found"; done
test "$($G api user --jq .login)" = decivantiq || die "gh login is not decivantiq"
TCA=$($G api "repos/$R/commits?sha=$C&path=$AF&per_page=1" --jq ".[0].sha") || die "cannot read the history of $C"
test ${#TCA} = 40 || die "$AF is not on $C"
$G api "repos/$R/contents/$AF?ref=$TCA" -H "Accept: application/vnd.github.raw" > "$F" || die "cannot read the authorization at $TCA"
test "$(h256 "$F")" = $X || die "the authorization on $C, at its last commit $TCA, is not the signed text $X"; echo "the authorization on $C, at its last commit $TCA, is the signed text $X"
perl -0777 -pe "s/\n+\z//" "$F" > "$F.signed" || die "cannot prepare the signed text"
test "$(grep -o "#[0-9][0-9]*" "$F" | LC_ALL=C sort -u | tr "\n" " ")" = "#$N " || die "the authorization names a number after # other than its own $N; GitHub would add a reference to that issue or pull request"
TCT=$($G api "repos/$R/commits?sha=$C&path=$AT&per_page=1" --jq ".[0].sha") || die "cannot read the history of $C"
test ${#TCT} = 40 || die "$AT is not on $C"
test "$($G api "repos/$R/contents/$AT?ref=$TCT" -H "Accept: application/vnd.github.raw" | shasum -a 256 | cut -c1-64)" = $AX && test "$($G api "repos/$R/contents/$AT?ref=$TCT" --jq .sha)" = $AB || die "DEC-20261214-01 on $C, at its last commit $TCT, is not the signed text $AX, blob $AB"
echo "DEC-20261214-01 on $C, at its last commit $TCT, is the signed text $AX, blob $AB"
if [ "$($G api repos/$R/pulls/$N --jq .merged)" = true ]; then
  W=1; SA="as before this run"; SM="merged before this run"
  echo "PULL REQUEST $N IS ALREADY MERGED; checking the authorization and the merge only"
  EX=$(cids "$APF") || die "cannot read the comments on pull request $N"
  test -n "$EX" && test "$(echo $EX | wc -w | tr -d " ")" = 1 || die "pull request $N is merged, and it does not hold exactly one authorization comment: ${EX:-none}; send this output to the drafting assistant"
  MAT=$($G api repos/$R/pulls/$N --jq .merged_at) || die "cannot read the merge time"
  test "$($G api repos/$R/issues/comments/$EX --jq .user.login)" = decivantiq || die "comment $EX is not by decivantiq"
  CAT=$($G api repos/$R/issues/comments/$EX --jq .created_at) || die "cannot read comment $EX"
  test -n "$CAT" && test "$CAT" \< "$MAT" || die "comment $EX, created at $CAT, is not before the merge at $MAT"
  $G api repos/$R/issues/comments/$EX --jq .body | perl -0777 -pe "s/\r//g; s/\n+\z//" > "$F.posted" || die "cannot read comment $EX"
  cmp -s "$F.posted" "$F.signed" || die "comment $EX differs from the signed authorization"
  SA="found as comment $EX"; echo "the authorization: comment $EX by decivantiq, created at $CAT, before the merge at $MAT, equal to the signed text"
else
  echo "=== what the authorization rests on"
  test "$($G api repos/$R/pulls/$N --jq "[.state,(.draft|tostring),.head.sha,.base.ref,.user.login,(.auto_merge == null|tostring)]|join(\" \")")" = "open false $H main daley40-lab true" || die "pull request $N is not open and ready at $H against main, by daley40-lab, with no automatic merge; run pr265-ready.sh first"
  test "$($G api repos/$R/pulls/$N --jq .title)" = "$TI" || die "the title of pull request $N is not the one item 7 names"
  echo "pull request $N is open and ready at $H against main, by daley40-lab, with no automatic merge and the title of item 7"
  test "$($G api repos/$R/commits/main --jq .sha)" = $B || die "main has moved from $B"; echo "main is still $B"
  test "$(bodyx)" = $BH || die "the description is not $BH as gh api --jq .body prints it"; echo "description $BH as gh api --jq .body prints it"
  test "$($G api repos/$R/compare/$B...$H --jq ".files[].filename" | LC_ALL=C sort | shasum -a 256 | cut -c1-64)" = $PSUM && test "$($G api repos/$R/compare/$B...$H --jq "[.ahead_by,.behind_by,(.files|length),([.files[]|select(.status==\"added\")]|length),([.files[]|select(.status==\"modified\")]|length)]|map(tostring)|join(\" \")")" = "$NC 0 $NP $NAD $NMO" || die "the head is not $NC commit on $B changing the $NP paths of item 1, $NAD added and $NMO modified"
  echo "$NC commit on $B; the $NP changed paths of item 1, $NAD added and $NMO modified"
  test "$($G api repos/$R/commits/$H --jq .commit.tree.sha)" = $TREE || die "the tree of the head is not $TREE"; echo "tree of the head $TREE"
  test "$(raw $AP)" = $AX && test "$($G api "repos/$R/contents/$AP?ref=$H" --jq .sha)" = $AB || die "DEC-20261214-01 at the head is not the signed text $AX, blob $AB"; echo "DEC-20261214-01 at the head is the signed text $AX, committed as blob $AB"
  test "$(raw $FP)" = $FX || die "DEC-20261212-01 at the head is not the signed text $FX"; echo "DEC-20261212-01 at the head is the signed text $FX"
  test "$(raw $P2)" = $X2 || die "Addendum 2 at the head is not the signed text $X2"; echo "Addendum 2 of DEC-20261210-01 at the head is the signed text $X2"
  test "$(raw $P3)" = $X3 || die "Addendum 3 at the head is not the signed text $X3"; echo "Addendum 3 of DEC-20261210-01 at the head is the signed text $X3"
  test "$(raw $P4)" = $X4 || die "Addendum 4 at the head is not the signed text $X4"; echo "Addendum 4 of DEC-20261210-01 at the head is the signed text $X4"
  test "$(raw $P5)" = $X5 || die "Addendum 5 at the head is not the signed text $X5"; echo "Addendum 5 of DEC-20261210-01 at the head is the signed text $X5"
  test "$(raw $SP)" = $SX || die "the design at the head is not $SX"; echo "the design at the head is $SX, the design at the base with the patch of DEC-20261212-01 applied"
  test "$(raw $LP)" = $LX || die "the log at the head is not $LX"; echo "the log at the head is $LX, the log at the base with the entry of C1 of DEC-20261214-01 appended"
  test "$($G api repos/$R/compare/$B...$H --jq "[.commits[].sha]|join(\" \")")" = "$H" || die "the commits on $B are not $H alone"; echo "the one commit: $H"
  EXA0=$(cids "$APF") || die "cannot read the comments on pull request $N"
  if [ -n "$EXA0" ]; then W=1; SA="found as comment $EXA0"; echo "from an earlier run: authorization $EXA0"; fi
  echo "=== ready, reviews, comments and runs"
  tlc
  echo "ready_for_review: $RD, after the push of the head (CI run $CI started at $CIS); no convert_to_draft, no review request other than any of the owners team, no Copilot event, no review, no force-push, no automatic merge, and the one commit $H (item 4)"
  cic
  echo "every run at the head succeeded in its first attempt; run $CI: $CR; check runs and seconds: $TJ; the thirteen check runs other than any Cursor one: $CK (item 2)"
  RV=$(revs) || die "cannot read the reviews of pull request $N"; test "$RV" = 0 || die "a review exists on pull request $N, which this authorization does not name; send this output to the drafting assistant"
  RC=$(rcs) || die "cannot read the review comments of pull request $N"; test "$RC" = 0 || die "a review comment exists on pull request $N, which this authorization does not name; send this output to the drafting assistant"
  echo "no review and no review comment (item 3)"
  CM=$($G api "repos/$R/issues/$N/comments?per_page=100" --jq "[.[]|(.body // \"\") as \$b|select(\$b|startswith(\"$APF\")|not)|.id|tostring]|join(\" \")") || die "cannot read the comments on pull request $N"
  test "$CM" = "$ICS" || die "a comment other than $ICS exists; send this output to the drafting assistant"
  test "$($G api repos/$R/issues/comments/$CB --jq "[.user.login,((.body // \"\")|startswith(\"$QM\")|tostring)]|join(\" \")")" = "github-actions[bot] true" || die "comment $CB is not the code-review quote by github-actions"
  echo "comments: $ICS, the code-review quote by github-actions, and no other (item 3)"
  p264pre ""
  BUSY=-
  for i in $(seq 1 60); do
    BUSY=$($G api "repos/$R/actions/runs?head_sha=$H&per_page=100" --jq "[.workflow_runs[]|select(.status!=\"completed\")]|length") || BUSY=unread
    [ "$BUSY" = 0 ] && break; echo "waiting: $BUSY runs in progress"; sleep 10
  done
  test "$BUSY" = 0 || die "runs on the head still in progress after ten minutes"
  OTHER=$($G api "repos/$R/actions/runs?head_sha=$H&per_page=100" --jq "[.workflow_runs[]|select(.conclusion!=\"success\" and .conclusion!=\"skipped\" and .conclusion!=\"neutral\")|\"\(.id) \(.name) \(.status) \(.conclusion)\"]|join(\"; \")") || die "cannot read the runs on the head"
  test -z "$OTHER" || die "a run on the head has not succeeded: $OTHER; send this output to the drafting assistant"
  echo "every run on the head succeeded"
  echo "code-review status: $($G api repos/$R/commits/$H/status --jq "[.statuses[]|select(.context==\"code-review\")|\"\(.state) \(.updated_at) \(.description)\"][0]" || echo unread)"
  test "$(crs)" = success || die "the code-review status is not success (item 7)"
  for c in "Verify" "Verify (macOS)" "tui-chaos (ubuntu-24.04)" "tui-chaos (macOS)" "attribution-shape" "validate-code-review" "code-review" "CodeQL"; do
    test "$($G api "$CRL" --jq "[.check_runs[]|select(.name==\"$c\")|.conclusion]|unique|join(\" \")")" = success || die "the check $c of item 2 did not succeed"
  done
  test "$($G api "$CRL" --jq "[.check_runs[]|select(.name|startswith(\"Analyze\"))|.conclusion]|unique|join(\" \")")" = success || die "an Analyze job of item 2 did not succeed"
  echo "the checks item 2 names succeeded: Verify, Verify (macOS), tui-chaos (ubuntu-24.04), tui-chaos (macOS), attribution-shape, validate-code-review, code-review, CodeQL and every Analyze job"
  bad=$($G api "$CRL" --jq "[.check_runs[]|select(.app.slug!=\"cursor\")|select(.status!=\"completed\" or (.conclusion!=\"success\" and (.name!=\"fork-pr-notice\" or .conclusion!=\"skipped\")))|.name]|join(\", \")") || die "cannot read the check runs"
  test -z "$bad" || die "a check run is not complete or did not succeed: $bad"; echo "every check run other than the Cursor ones complete and succeeded, but fork-pr-notice, which was skipped"
  echo "Cursor check runs on the head: $($G api "$CRA" --jq "[.check_runs[]|select(.app.slug==\"cursor\")|\"\(.id) \(.name) \(.status) \(.conclusion)\"]|join(\"; \")" || echo unread)"
  mst
  item7 "$EXA0"
  echo CHECKS_OK
  echo "=== the authorization comment"
  EX=$(cids "$APF") || die "cannot read the comments on pull request $N"
  if [ -z "$EX" ]; then
    hz " (before the authorization)"
    W=1; SA="post requested"
    EX=$($G api repos/$R/issues/$N/comments -F body=@"$F" --jq .id) || die "the authorization may not have been posted; run this command again, it finds a posted authorization"
    SA="posted as comment $EX"; echo "POSTED the authorization: comment $EX"
  else
    W=1; SA="found as comment $EX"
    test "$(echo $EX | wc -w | tr -d " ")" = 1 || die "more than one authorization comment: $EX"
    echo "the authorization is already posted as comment $EX"
  fi
  test "$($G api repos/$R/issues/comments/$EX --jq .user.login)" = decivantiq || die "comment $EX is not by decivantiq"
  $G api repos/$R/issues/comments/$EX --jq .body | perl -0777 -pe "s/\r//g; s/\n+\z//" > "$F.posted" || die "cannot read comment $EX"
  cmp -s "$F.posted" "$F.signed" || die "comment $EX differs from the signed authorization"
  echo "comment $EX equals the signed authorization, line endings normalized"
  echo "=== the merge"
  mst
  item7 "$EX"
  hz " (before the merge)"
  SM="merge requested"
  $G pr merge $N -R $R --merge --match-head-commit "$H" || true
  sleep 5
  if [ "$($G api repos/$R/pulls/$N --jq .merged)" != true ]; then
    echo "gh pr merge did not merge; trying the REST merge"
    $G api -X PUT repos/$R/pulls/$N/merge -f merge_method=merge -f sha="$H" --jq .merged || true
    sleep 5
  fi
fi
echo "=== the merge commit"
test "$($G api repos/$R/pulls/$N --jq .merged)" = true || die "not merged; send this output to the drafting assistant"
SM="merged"
M=$($G api repos/$R/pulls/$N --jq .merge_commit_sha) || die "cannot read the merge commit"; test ${#M} = 40 || die "no merge commit"
SM="merged as $M, not yet verified"
MS=$($G api repos/$R/compare/$M...main --jq .status) || MS=unread; case "$MS" in identical|ahead) ;; *) die "main does not contain $M; do not rewrite main";; esac
test "$($G api repos/$R/commits/$M --jq "[.parents[].sha]|join(\" \")")" = "$B $H" || die "the parents of $M are not $B then $H; do not rewrite main"; echo "parents: $B then $H"
test "$($G api repos/$R/commits/$M --jq .commit.tree.sha)" = $TREE || die "the tree of $M is not $TREE; do not rewrite main"; echo "tree $TREE"
test "$($G api repos/$R/compare/$B...$M --jq ".files[].filename" | LC_ALL=C sort | shasum -a 256 | cut -c1-64)" = $PSUM && test "$($G api repos/$R/compare/$B...$M --jq "[(.files|length),([.files[]|select(.status==\"added\")]|length),([.files[]|select(.status==\"modified\")]|length)]|map(tostring)|join(\" \")")" = "$NP $NAD $NMO" || die "the paths changed against $B are not the $NP of item 1; do not rewrite main"
echo "changed against $B: exactly the $NP paths of item 1, $NAD added and $NMO modified"
SM="merged as $M, parents, tree and paths verified; runs on main not yet verified"
echo "MERGED $N as $M by $($G api repos/$R/pulls/$N --jq .merged_by.login || echo unread) at $($G api repos/$R/pulls/$N --jq .merged_at || echo unread); main is $MS with it"
echo "=== the runs on main at $M (waiting up to 60 minutes for Attribution Shape Check, Code Quality: Push on main and Push on main)"
NR=0; BUSY=-
for i in $(seq 1 120); do
  NR=$($G api "repos/$R/actions/runs?head_sha=$M&per_page=50" --jq "$PN") || NR=0
  BUSY=$($G api "repos/$R/actions/runs?head_sha=$M&per_page=50" --jq "[.workflow_runs[]|select(.status!=\"completed\")]|length") || BUSY=unread
  [ "$NR" = 3 ] && [ "$BUSY" = 0 ] && break; sleep 30
done
$G api "repos/$R/actions/runs?head_sha=$M&per_page=50" --jq ".workflow_runs[]|\"\(.name) | \(.event) | \(.status) | \(.conclusion) | run \(.id)\"" || true
PB=$($G api "repos/$R/actions/runs?head_sha=$M&per_page=50" --jq "[.workflow_runs[]|select(.status!=\"completed\" or (.conclusion!=\"success\" and .conclusion!=\"skipped\" and .conclusion!=\"neutral\"))]|length") || PB=unread
test "$NR" = 3 && test "$PB" = 0 || die "THE RUNS ON MAIN AT $M HAVE NOT ALL SUCCEEDED ($NR of the three seen, $PB not succeeded): send this output to the drafting assistant; do not rewrite main"
SM="merged as $M and verified"
echo "=== pull request 264 after the merge, read only"
p264 " after the merge of $N"
case "$T4" in "$XR4") RF="none shown yet";; "$XR4; referenced decivantiq "*" - $M") RF="${T4#*; }";; *) RF=bad;; esac
case "$RF" in bad|*";"*) die "after the merge the timeline of pull request $N4 holds, besides its commits, its comments and the cross-reference from pull request $N, other than one reference from the merge commit $M (item 3): $T4; send this output to the drafting assistant; do not rewrite main";; esac
echo "pull request $N4: still an open draft at $H4, comments $C4 only, no review and no review comment; the reference from the merge commit $M that GitHub adds for the mentions of pull request $N4 in the body of pull request $N, not an action on it (item 3): $RF"
st; echo "state: $ST"
echo "RUNS ON MAIN SUCCEEDED at $M; MERGE VERIFIED; pull request 264 unchanged; the correction of the candidate starts only on the act of DEC-20261214-01 B7 that commissions it; paste this whole output to the drafting assistant"
' || echo STOPPED
