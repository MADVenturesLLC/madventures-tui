cd ~ && bash -ec '
set -u
W=0; SA="not posted"; SM="not merged"
st() { ST="authorization: $SA; merge: $SM"; }
die() { if [ "$W" = 1 ]; then st; echo "STOP: $1; state: $ST"; else echo "STOP: $1; state: nothing changed"; fi; exit 1; }
h256() { shasum -a 256 "$1" | cut -c1-64; }
echo "=== pull request 263 (the filing of DEC-20261210-01, Addendum 1 of DEC-20261201-01 and Addendum 1 of DEC-20261210-01): the merge authorization and the merge under DEC-20261210-01 C2 as its Addendum 1 B2 reads it, version 4 (bash $BASH_VERSION)"
echo "GitHub writes this command makes, as decivantiq, and no other: (1) the signed merge authorization posted as one comment; (2) the merge, by merge commit with the head pinned (gh pr merge, else one REST PUT pulls/263/merge)."
echo "  It requests no reviewer, resolves no thread, re-runs nothing, pushes nothing and edits nothing. It can be run again: it finds a posted authorization and a merge."
G="env -u GH_TOKEN -u GITHUB_TOKEN gh"; R=MADVenturesLLC/madventures-tui; N=263; C=claude/awesome-cray-vqrzbt
H=fd899d71656f163fecf33f42fc2e334fc314b4eb; H1=a766483b651f90726de32b1a3f6b1b36ad2d9048; B=998bf121e7b83aeca6ed9c84618ccc632760dc82; TREE=c7b2b1211629d61c901e8fb31191ba36f9b62047
BH=6bb57b9780a6bfeefd0afb84b07b4dede997493d3dbcc4d3a8f99b1a0c365fe2; PSUM=e8305f20f7c9690d7614e97788dafa255f2b4d84d57dc5002a3b8261fcad3293; NC=2; NP=6; NAD=3; NMO=3
X=0527470d9a56e02e2197002e5e1220e47e5921d10622e85114a1ea13fe68eb0e; AF=transfer/pr263-merge-authorization.md
AP=docs/decisions/DEC-20261210-01-h3-records-and-m6.md; AX=a1798c0902d974acbc2ee67e64e2fbf0a93124588f6beffdd2e2ea5f29564873
DP=docs/decisions/DEC-20261201-01-addendum-1-reinstall.md; DX=66388d9a15aa76343266bd9bd37cfb8105935f6a8982ed20863f3c7500804d0f
LP=docs/verification/phase-3a-correction-rounds.md; LX=2c8a0fad50cf782a3b558f8c1209a9704eae3bc824e2781b078a4b9976b0d793
JP=docs/decisions/DEC-20261210-01-addendum-1-job-time-limits.md; JX=0982407ccddd3a5e9e15f0ef65ccfa74754331a317493bab134850b298d00071; JB=013610bc162739b2cccf9224487417867397946c; JF=transfer/DEC-20261210-01-addendum-1-job-time-limits.md
VP=.github/workflows/verify.yml; VX=b79aec5cbb65fc9931f1dac385f6989cfa549412d48c719c65711db1f7bfda23; KP=.github/workflows/code-review.yml; KX=3849b9c50e367741dfd9868f8359b13ea79096a1f63fe4473d4ab46e66c6a9a4
CB=7586239600; ICS="$CB"; CI=48596748163; CIS=2026-12-10T16:45:34Z
TJ="Verify (macOS):149331380639:904;Verify:149331381197:466;validate-code-review:149331381425:373"
RUNS="48596732673 48596732781 48596748163 48596748165 48596748172 48596748291 48597069571"; OLD=48546236767
TI="docs: file DEC-20261210-01 and Addendum 1 of DEC-20261201-01, enter H3, and raise three CI job time limits under DEC-20261210-01 Addendum 1"
QM="<!-- os-bridge:code-review quote -->"; APF="MERGE AUTHORIZATION"
D=$(mktemp -d) || die "cannot make a temporary folder"; trap "rm -rf \"$D\"" EXIT; F=$D/pr263-merge-authorization.md
PN="[.workflow_runs[]|.name]|unique|map(select(.==\"Attribution Shape Check\" or .==\"Code Quality: Push on main\" or .==\"Push on main\"))|length"
CRL="repos/$R/commits/$H/check-runs?per_page=100&filter=latest"; TLU="repos/$R/issues/$N/timeline?per_page=100"
raw() { $G api "repos/$R/contents/$1?ref=$H" -H "Accept: application/vnd.github.raw" | shasum -a 256 | cut -c1-64; }
bodyx() { $G api repos/$R/pulls/$N --jq .body | shasum -a 256 | cut -c1-64; }
revs() { $G api "repos/$R/pulls/$N/reviews?per_page=100" --jq length; }
rcs() { $G api "repos/$R/pulls/$N/comments?per_page=100" --jq length; }
heldn() { $G api "repos/$R/actions/runs?head_sha=$H&per_page=100" --jq "[.workflow_runs[]|select(.status!=\"completed\" or (.conclusion!=\"success\" and .conclusion!=\"skipped\" and .conclusion!=\"neutral\"))]|length"; }
crs() { $G api repos/$R/commits/$H/status --jq "[.statuses[]|select(.context==\"code-review\")|.state][0]"; }
cids() { $G api "repos/$R/issues/$N/comments?per_page=100" --jq "[.[]|(.body // \"\") as \$b|select(\$b|startswith(\"$1\"))|.id|tostring]|join(\" \")"; }
newc() { $G api "repos/$R/issues/$N/comments?per_page=100" --jq "[.[]|select((.id|tostring) as \$i|(\"$ICS $1\"|split(\" \")|index(\$i))|not)|.id|tostring]|join(\" \")"; }
tlc() { RD=$($G api "$TLU" --jq "[.[]|select(.event==\"ready_for_review\")|\"\(.actor.login) \(.created_at)\"]|join(\";\")") || die "cannot read the timeline of pull request $N"
  case "$RD" in "decivantiq "*) ;; *) die "the timeline does not hold one ready_for_review event by decivantiq (item 4): $RD";; esac
  case "$RD" in *";"*) die "the timeline holds more than one ready_for_review event (item 4): $RD";; esac
  test "$CIS" \< "${RD#decivantiq }" || die "the ready_for_review event is not after the push of the head, which CI run $CI shows at $CIS (item 4): $RD"
  OT=$($G api "$TLU" --jq "[.[]|select(.event==\"convert_to_draft\" or (.event==\"review_requested\" and .requested_team.slug!=\"owners\") or .event==\"review_request_removed\" or .event==\"copilot_work_started\" or .event==\"reviewed\" or .event==\"head_ref_force_pushed\")|.event]|join(\" \")") || die "cannot read the timeline of pull request $N"
  test -z "$OT" || die "the timeline holds what item 4 does not name: $OT; send this output to the drafting assistant"
  test "$($G api "$TLU" --jq "[.[]|select(.event==\"committed\")|.sha]|join(\" \")")" = "$H1 $H" || die "the timeline holds commits other than $H1 and $H; a push voids this authorization"; }
cic() { RA=$($G api "repos/$R/actions/runs?head_sha=$H&per_page=100" --jq "[(.workflow_runs|length|tostring),([.workflow_runs[]|select(.run_attempt!=1 or .status!=\"completed\" or .conclusion!=\"success\")|\"\(.id) \(.name) attempt \(.run_attempt) \(.status) \(.conclusion)\"]|join(\"; \"))]|join(\" | \")") || die "cannot read the runs at the head"
  case "$RA" in "0 | "*) die "no run at the head";; *" | ") ;; *) die "a run at the head is not at its first attempt or did not succeed (items 2 and 7): ${RA#* | }";; esac
  RI=$($G api "repos/$R/actions/runs?head_sha=$H&per_page=100" --jq "[.workflow_runs[].id|tostring]|sort|join(\" \")") || die "cannot read the runs at the head"
  test "$RI" = "$RUNS" || die "the workflow runs at the head are not the seven of item 2 (item 7): $RI"
  OR=$($G api repos/$R/actions/runs/$OLD --jq "[.name,.head_sha,(.run_attempt|tostring),.status,(.conclusion // \"-\")]|join(\" \")") || die "cannot read run $OLD"
  test "$OR" = "CI $H1 2 completed cancelled" || die "run $OLD at $H1 no longer stands at attempt 2, cancelled (items 2 and 7): $OR"
  CR=$($G api repos/$R/actions/runs/$CI --jq "[.name,.head_sha,(.run_attempt|tostring),.status,(.conclusion // \"-\"),.run_started_at]|join(\" \")") || die "cannot read run $CI"
  test "$CR" = "CI $H 1 completed success $CIS" || die "run $CI is not CI at the head, succeeded in its first attempt, started at $CIS (items 2 and 4): $CR"
  TT=$($G api "$CRL" --jq "[.check_runs[]|select(.name==\"Verify\" or .name==\"Verify (macOS)\" or .name==\"validate-code-review\")|\"\(.name):\(.id):\((.completed_at|fromdateiso8601)-(.started_at|fromdateiso8601))\"]|sort|join(\";\")") || die "cannot read the check runs"
  test "$TT" = "$TJ" || die "the check runs of Verify, Verify (macOS) and validate-code-review are not those of item 2: $TT"; }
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
  test "$($G api repos/$R/pulls/$N --jq "[.state,(.draft|tostring),.head.sha]|join(\" \")")" = "open false $H" || die "pull request $N is no longer open and ready at $H; a push voids this authorization"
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
  echo "item 7: open and ready at $H; main $B; description $BH; no review and no review comment; every run at the head succeeded in its first attempt, the check runs of item 2 unchanged; code-review success; comments $ICS (edits included) and $1 only; timeline as item 4: $RD"; }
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
TCJ=$($G api "repos/$R/commits?sha=$C&path=$JF&per_page=1" --jq ".[0].sha") || die "cannot read the history of $C"
test ${#TCJ} = 40 || die "$JF is not on $C"
test "$($G api "repos/$R/contents/$JF?ref=$TCJ" -H "Accept: application/vnd.github.raw" | shasum -a 256 | cut -c1-64)" = $JX && test "$($G api "repos/$R/contents/$JF?ref=$TCJ" --jq .sha)" = $JB || die "Addendum 1 of DEC-20261210-01 on $C, at its last commit $TCJ, is not the signed text $JX, blob $JB"
echo "Addendum 1 of DEC-20261210-01 on $C, at its last commit $TCJ, is the signed text $JX, blob $JB"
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
  test "$($G api repos/$R/pulls/$N --jq "[.state,(.draft|tostring),.head.sha,.base.ref,.user.login]|join(\" \")")" = "open false $H main daley40-lab" || die "pull request $N is not open and ready at $H against main, by daley40-lab; run pr263-ready.sh first"
  test "$($G api repos/$R/pulls/$N --jq .title)" = "$TI" || die "the title of pull request $N is not the one item 7 names"
  echo "pull request $N is open and ready at $H against main, by daley40-lab, with the title of item 7"
  test "$($G api repos/$R/commits/main --jq .sha)" = $B || die "main has moved from $B"; echo "main is still $B"
  test "$(bodyx)" = $BH || die "the description is not $BH as gh api --jq .body prints it"; echo "description $BH as gh api --jq .body prints it"
  test "$($G api repos/$R/compare/$B...$H --jq ".files[].filename" | LC_ALL=C sort | shasum -a 256 | cut -c1-64)" = $PSUM && test "$($G api repos/$R/compare/$B...$H --jq "[.ahead_by,.behind_by,(.files|length),([.files[]|select(.status==\"added\")]|length),([.files[]|select(.status==\"modified\")]|length)]|map(tostring)|join(\" \")")" = "$NC 0 $NP $NAD $NMO" || die "the head is not $NC commit on $B changing the $NP paths of item 1, $NAD added and $NMO modified"
  echo "$NC commit on $B; the $NP changed paths of item 1, $NAD added and $NMO modified"
  test "$($G api repos/$R/commits/$H --jq .commit.tree.sha)" = $TREE || die "the tree of the head is not $TREE"; echo "tree of the head $TREE"
  test "$(raw $AP)" = $AX || die "the act at the head is not the signed text $AX"; echo "the act at the head is the signed text $AX"
  test "$(raw $DP)" = $DX || die "Addendum 1 at the head is not the signed text $DX"; echo "Addendum 1 at the head is the signed text $DX"
  test "$(raw $LP)" = $LX || die "the log at the head is not $LX"; echo "the log at the head is $LX, the log at the base with the entry of C1 appended"
  test "$(raw $JP)" = $JX && test "$($G api "repos/$R/contents/$JP?ref=$H" --jq .sha)" = $JB || die "Addendum 1 of DEC-20261210-01 at the head is not the signed text $JX, blob $JB"; echo "Addendum 1 of DEC-20261210-01 at the head is the signed text $JX, committed as blob $JB"
  test "$(raw $VP)" = $VX && test "$(raw $KP)" = $KX || die "the workflows at the head are not $VX and $KX, the change of B1 of that addendum"; echo "the workflows at the head are $VX and $KX, the change of B1"
  test "$($G api repos/$R/compare/$B...$H --jq "[.commits[].sha]|join(\" \")")" = "$H1 $H" || die "the commits on $B are not $H1 then $H"; echo "the two commits: $H1, then $H"
  EXA0=$(cids "$APF") || die "cannot read the comments on pull request $N"
  if [ -n "$EXA0" ]; then W=1; SA="found as comment $EXA0"; echo "from an earlier run: authorization $EXA0"; fi
  echo "=== ready, reviews, comments and runs"
  tlc
  echo "ready_for_review: $RD, after the push of the head (CI run $CI started at $CIS); no convert_to_draft, no review request other than any of the owners team, no Copilot event, no review, no force-push, and the commits $H1 and $H (item 4)"
  cic
  echo "every run at the head succeeded in its first attempt; run $CI: $CR; check runs and seconds: $TJ (item 2)"
  RV=$(revs) || die "cannot read the reviews of pull request $N"; test "$RV" = 0 || die "a review exists on pull request $N, which this authorization does not name; send this output to the drafting assistant"
  RC=$(rcs) || die "cannot read the review comments of pull request $N"; test "$RC" = 0 || die "a review comment exists on pull request $N, which this authorization does not name; send this output to the drafting assistant"
  echo "no review and no review comment (item 3)"
  CM=$($G api "repos/$R/issues/$N/comments?per_page=100" --jq "[.[]|(.body // \"\") as \$b|select(\$b|startswith(\"$APF\")|not)|.id|tostring]|join(\" \")") || die "cannot read the comments on pull request $N"
  test "$CM" = "$ICS" || die "a comment other than $ICS exists; send this output to the drafting assistant"
  test "$($G api repos/$R/issues/comments/$CB --jq "[.user.login,((.body // \"\")|startswith(\"$QM\")|tostring)]|join(\" \")")" = "github-actions[bot] true" || die "comment $CB is not the code-review quote by github-actions"
  echo "comments: $ICS, the code-review quote by github-actions, and no other (item 3)"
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
  echo "the checks item 2 names succeeded: Verify, Verify (macOS), tui-chaos (ubuntu-24.04), tui-chaos (macOS), attribution-shape, validate-code-review, code-review, CodeQL"
  bad=$($G api "$CRL" --jq "[.check_runs[]|select(.app.slug!=\"cursor\")|select(.status!=\"completed\" or (.conclusion!=\"success\" and .conclusion!=\"skipped\" and .conclusion!=\"neutral\"))|.name]|join(\", \")") || die "cannot read the check runs"
  test -z "$bad" || die "a check run is not complete or did not succeed: $bad"; echo "every check run other than the Cursor ones complete; none failed"
  echo "Cursor check runs on the head: $($G api "repos/$R/commits/$H/check-runs?per_page=100&filter=all" --jq "[.check_runs[]|select(.app.slug==\"cursor\")|\"\(.id) \(.name) \(.status) \(.conclusion)\"]|join(\"; \")" || echo unread)"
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
SM="merged as $M and verified"; st; echo "state: $ST"
echo "RUNS ON MAIN SUCCEEDED at $M; MERGE VERIFIED; M6 may start only under a builder prompt the Founder signs; paste this whole output to the drafting assistant"
' || echo STOPPED
