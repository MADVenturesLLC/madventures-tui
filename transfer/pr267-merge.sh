cd ~ && bash -ec '
set -u
W=0; SA="not posted"; SM="not merged"
st() { ST="authorization: $SA; merge: $SM"; }
die() { if [ "$W" = 1 ]; then st; echo "STOP: $1; state: $ST"; else echo "STOP: $1; state: nothing changed"; fi; exit 1; }
h256() { shasum -a 256 "$1" | cut -c1-64; }
echo "=== pull request 267 (the filing of DEC-20261216-01, and of Addendum 1 of DEC-20261215-01 and version 4 of the record check): the merge authorization and the merge under DEC-20261216-01 C2, version 1 (bash $BASH_VERSION)"
echo "GitHub writes this command makes, as decivantiq, and no other: (1) the signed merge authorization posted as one comment; (2) the merge, by merge commit with the head pinned (gh pr merge, else one REST PUT pulls/267/merge)."
echo "  It requests no reviewer, resolves no thread, re-runs nothing, pushes nothing and edits nothing, and it reads pull request 264 and changes nothing on it. It can be run again: it finds a posted authorization and a merge."
G="env -u GH_TOKEN -u GITHUB_TOKEN gh"; R=MADVenturesLLC/madventures-tui; N=267; C=claude/awesome-cray-vqrzbt
H=1537da766f48c95a831d0a0d1bae2fe15f46ab64; B=bf948c03a9cf58ef26f69535163e7ab42ad3fbfa; TREE=3209ae44adc8757ee386a947ec6a614663dbdd5f
BH=d213119cc6fd60d9f209782e822bcf2663e6d87c6ad3859d0ce80858893a013b; PSUM=22e89ace18c2b28057e0dfcc0bc9fe4508406c6d45a83cca84b7c244c7a4d60d; NC=1; NP=4; NAD=3; NMO=1
X=b2c25fe9914b36da1111923cbb293d9f13993994aa24a579476a72a4f5bd6a9b; AF=transfer/pr267-merge-authorization.md
AP=docs/decisions/DEC-20261216-01-m6-correction-verdict.md; AX=f82b39b2351619f6256e422ec41c2f2508c3f2fcd2dcc2d78637c330264d7e4d; AB=a9da0469225e69969840e4337ffb62564fc3654a; AT=transfer/DEC-20261216-01-m6-correction-verdict.md
P1=docs/decisions/DEC-20261215-01-addendum-1-model-refused.md; X1=2039ca7f11259d0f983809848ed2eb969bcbab815033d0c8f005a33a484387a7
K1=docs/decisions/DEC-20261215-01-record-check-2-slice-v4.mjs.txt; Y1=b2366a292b34ac789895e41b673ef7f42005d0c5dab08306b600f8b11964c8d3
LP=docs/verification/phase-3a-correction-rounds.md; LX=2f12580d571d817a474b836addc2bcaaaf14f174f27b95689a9b6b35f9c06c38
CB=7758739587; ICS="$CB"; CI=49714020681; CIS=2026-12-16T03:55:42Z
TJ="Verify (macOS):153141220637:869;Verify:153141220197:455;validate-code-review:153141219653:368"
CK="Analyze (actions):153141212830:completed:success;Analyze (javascript-typescript):153141213486:completed:success;Analyze (javascript-typescript):153141214524:completed:success;Analyze (python):153141214199:completed:success;CodeQL:153141464014:completed:success;Verify (macOS):153141220637:completed:success;Verify:153141220197:completed:success;attribution-shape:153141220219:completed:success;code-review:153143968214:completed:success;fork-pr-notice:153141222562:completed:skipped;tui-chaos (macOS):153141220651:completed:success;tui-chaos (ubuntu-24.04):153141220994:completed:success;validate-code-review:153141219653:completed:success"
RUNS="49714016618 49714016818 49714020615 49714020679 49714020681 49714020765"
Q=$(printf "\047"); TI="docs: file DEC-20261216-01 and enter the verdict of M6${Q}s correction"
N4=264; H4=cefbef52bdc17b7b10d2292dbf88ae91d7a8922d; C4="7700621105 7714518725 7757016351"; XR4="cross-referenced daley40-lab 2026-12-15T02:10:46Z 265 -; referenced decivantiq 2026-12-15T03:26:49Z - 5ccd02b4c1f3bcff39eecf35263da691fa033dd1; renamed decivantiq 2026-12-15T20:33:46Z - -"
QM="<!-- os-bridge:code-review quote -->"; APF="MERGE AUTHORIZATION"
D=$(mktemp -d) || die "cannot make a temporary folder"; trap "rm -rf \"$D\"" EXIT; F=$D/pr267-merge-authorization.md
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
  test "$($G api repos/$R/pulls/$N4 --jq "[.state,(.draft|tostring),(.merged|tostring),.head.sha]|join(\" \")")" = "open true false $H4" || die "pull request $N4 is not an open draft at $H4$1, as DEC-20261216-01 B7 and DEC-20261108-04 C7 keep it (item 3); send this output to the drafting assistant"
  test "$($G api "repos/$R/issues/$N4/comments?per_page=100" --jq "[.[].id|tostring]|join(\" \")")" = "$C4" || die "the comments on pull request $N4 are not exactly $C4$1 (item 3); send this output to the drafting assistant"
  test "$($G api "repos/$R/pulls/$N4/reviews?per_page=100" --jq length)" = 0 || die "pull request $N4 has a review$1 (item 3); send this output to the drafting assistant"
  test "$($G api "repos/$R/pulls/$N4/comments?per_page=100" --jq length)" = 0 || die "pull request $N4 has a review comment$1 (item 3); send this output to the drafting assistant"
  T4=$(t264) || die "cannot read the timeline of pull request $N4"; }
p264pre() { p264 "$1"
  test "$T4" = "$XR4" || die "the timeline of pull request $N4 holds, besides its commits and comments, other than the cross-reference from pull request 265, the reference from its merge commit and the renaming of its title (item 3): $T4$1; send this output to the drafting assistant"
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
test "$($G api "repos/$R/contents/$AT?ref=$TCT" -H "Accept: application/vnd.github.raw" | shasum -a 256 | cut -c1-64)" = $AX && test "$($G api "repos/$R/contents/$AT?ref=$TCT" --jq .sha)" = $AB || die "DEC-20261216-01 on $C, at its last commit $TCT, is not the signed text $AX, blob $AB"
echo "DEC-20261216-01 on $C, at its last commit $TCT, is the signed text $AX, blob $AB"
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
  test "$($G api repos/$R/pulls/$N --jq "[.state,(.draft|tostring),.head.sha,.base.ref,.user.login,(.auto_merge == null|tostring)]|join(\" \")")" = "open false $H main daley40-lab true" || die "pull request $N is not open and ready at $H against main, by daley40-lab, with no automatic merge; run pr267-ready.sh first"
  test "$($G api repos/$R/pulls/$N --jq .title)" = "$TI" || die "the title of pull request $N is not the one item 7 names"
  echo "pull request $N is open and ready at $H against main, by daley40-lab, with no automatic merge and the title of item 7"
  test "$($G api repos/$R/commits/main --jq .sha)" = $B || die "main has moved from $B"; echo "main is still $B"
  test "$(bodyx)" = $BH || die "the description is not $BH as gh api --jq .body prints it"; echo "description $BH as gh api --jq .body prints it"
  test "$($G api repos/$R/compare/$B...$H --jq ".files[].filename" | LC_ALL=C sort | shasum -a 256 | cut -c1-64)" = $PSUM && test "$($G api repos/$R/compare/$B...$H --jq "[.ahead_by,.behind_by,(.files|length),([.files[]|select(.status==\"added\")]|length),([.files[]|select(.status==\"modified\")]|length)]|map(tostring)|join(\" \")")" = "$NC 0 $NP $NAD $NMO" || die "the head is not $NC commit on $B changing the $NP paths of item 1, $NAD added and $NMO modified"
  echo "$NC commit on $B; the $NP changed paths of item 1, $NAD added and $NMO modified"
  test "$($G api repos/$R/commits/$H --jq .commit.tree.sha)" = $TREE || die "the tree of the head is not $TREE"; echo "tree of the head $TREE"
  test "$(raw $AP)" = $AX && test "$($G api "repos/$R/contents/$AP?ref=$H" --jq .sha)" = $AB || die "DEC-20261216-01 at the head is not the signed text $AX, blob $AB"; echo "DEC-20261216-01 at the head is the signed text $AX, committed as blob $AB"
  test "$(raw $P1)" = $X1 || die "Addendum 1 of DEC-20261215-01 at the head is not the signed text $X1"; echo "Addendum 1 of DEC-20261215-01 at the head is the signed text $X1"
  test "$(raw $K1)" = $Y1 || die "version 4 of the record check at the head is not the text $Y1"; echo "version 4 of the record check at the head is the text $Y1 that C2 of DEC-20261216-01 names"
  test "$(raw $LP)" = $LX || die "the log at the head is not $LX"; echo "the log at the head is $LX, the log at the base with the entry of C1 of DEC-20261216-01 appended"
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
test "$T4" = "$XR4" || die "after the merge the timeline of pull request $N4 holds, besides its commits and its comments, other than the cross-reference from pull request 265, the reference from its merge commit and the renaming of its title, so an event was added (item 3): $T4; send this output to the drafting assistant; do not rewrite main"
echo "pull request $N4: still an open draft at $H4, comments $C4 only, no review and no review comment, and no event added to its timeline; besides its commits and its comments it holds only (item 3): $T4"
st; echo "state: $ST"
echo "RUNS ON MAIN SUCCEEDED at $M; MERGE VERIFIED; pull request 264 unchanged; this merge starts nothing and does not commission M7, which starts only on its own act (DEC-20261214-01 B7; DEC-20261216-01 B7); paste this whole output to the drafting assistant"
' || echo STOPPED
