cd ~ && bash -ec '
set -u
W=0; SR="not requested"
die() { if [ "$W" = 1 ]; then echo "STOP: $1; state: ready: $SR"; else echo "STOP: $1; state: nothing changed"; fi; exit 1; }
echo "=== mark pull request 263 ready: the filing of DEC-20261210-01 and Addendum 1 of DEC-20261201-01, and Addendum 1 of DEC-20261210-01, under DEC-20261015-05 B4, version 4 (bash $BASH_VERSION)"
echo "GitHub writes this command makes, as decivantiq, and no other: (1) pull request 263 marked ready, gh pr ready, up to three tries. It requests no reviewer and cancels none, posts no comment, re-runs nothing, pushes nothing and edits nothing."
G="env -u GH_TOKEN -u GITHUB_TOKEN gh"; R=MADVenturesLLC/madventures-tui; N=263
H=fd899d71656f163fecf33f42fc2e334fc314b4eb; H1=a766483b651f90726de32b1a3f6b1b36ad2d9048; B=998bf121e7b83aeca6ed9c84618ccc632760dc82; TREE=c7b2b1211629d61c901e8fb31191ba36f9b62047
BH=6bb57b9780a6bfeefd0afb84b07b4dede997493d3dbcc4d3a8f99b1a0c365fe2; CB=7586239600; CI=48596748163; CIS=2026-12-10T16:45:34Z
TI="docs: file DEC-20261210-01 and Addendum 1 of DEC-20261201-01, enter H3, and raise three CI job time limits under DEC-20261210-01 Addendum 1"
TJ="Verify (macOS):149331380639:904;Verify:149331381197:466;validate-code-review:149331381425:373"
RUNS="48596732673 48596732781 48596748163 48596748165 48596748172 48596748291 48597069571"; OLD=48546236767
AP=docs/decisions/DEC-20261210-01-h3-records-and-m6.md; AX=a1798c0902d974acbc2ee67e64e2fbf0a93124588f6beffdd2e2ea5f29564873
DP=docs/decisions/DEC-20261201-01-addendum-1-reinstall.md; DX=66388d9a15aa76343266bd9bd37cfb8105935f6a8982ed20863f3c7500804d0f
LP=docs/verification/phase-3a-correction-rounds.md; LX=2c8a0fad50cf782a3b558f8c1209a9704eae3bc824e2781b078a4b9976b0d793
JP=docs/decisions/DEC-20261210-01-addendum-1-job-time-limits.md; JX=0982407ccddd3a5e9e15f0ef65ccfa74754331a317493bab134850b298d00071
VP=.github/workflows/verify.yml; VX=b79aec5cbb65fc9931f1dac385f6989cfa549412d48c719c65711db1f7bfda23; KP=.github/workflows/code-review.yml; KX=3849b9c50e367741dfd9868f8359b13ea79096a1f63fe4473d4ab46e66c6a9a4
EXP="$KP:modified $VP:modified $DP:added $JP:added $AP:added $LP:modified"; QM="<!-- os-bridge:code-review quote -->"
raw() { $G api "repos/$R/contents/$1?ref=$H" -H "Accept: application/vnd.github.raw" | shasum -a 256 | cut -c1-64; }
bodyx() { $G api repos/$R/pulls/$N --jq .body | shasum -a 256 | cut -c1-64; }
CRL="repos/$R/commits/$H/check-runs?per_page=100&filter=latest"
HNM="her"; HNM="${HNM}mes"; HP="[${HNM:0:1}]${HNM:1}"
hz() { NBG=$(ps -axo command= | grep -i -e "$HP" | grep -v -e chrome-devtools-mcp | wc -l | tr -d " ")
  echo "processes naming $HNM, counts only: $NBG$1"; test "$NBG" = 0 || die "stop $HNM first: $NBG processes name it, and this command uses the decivantiq login (DEC-20261129-01 B14; DEC-20261201-01 Addendum 1 B9)"; }
same() {
  test "$($G api repos/$R/pulls/$N --jq "[.state,(.draft|tostring),.head.sha,.base.ref,.user.login]|join(\" \")")" = "open true $H main daley40-lab" || die "pull request $N is not an open draft at $H against main, by daley40-lab$1"
  test "$($G api repos/$R/commits/main --jq .sha)" = $B || die "main has moved from $B$1; send this output to the drafting assistant"
  test "$(bodyx)" = $BH || die "the description changed$1"; }
test -z "${CLAUDECODE:-}" || die "run this in a plain terminal, not inside an agent session"
hz ""
test "$(uname -s)" = Darwin || die "run this on the MacBook"
for t in shasum seq gh; do command -v $t >/dev/null || die "$t not found"; done
test "$($G api user --jq .login)" = decivantiq || die "gh login is not decivantiq"
echo "=== the head, the paths, the texts and the description"
same ""
test "$($G api repos/$R/pulls/$N --jq .title)" = "$TI" || die "the title of pull request $N changed"
echo "pull request $N is an open draft at $H against main, by daley40-lab, with the title the filing prompt sets; main is still $B"
test "$($G api repos/$R/commits/$H --jq "[.parents[].sha]|join(\" \")")" = $H1 || die "the parent of the head is not $H1"
test "$($G api repos/$R/compare/$B...$H --jq "[.status,(.ahead_by|tostring),(.behind_by|tostring)]+[.commits[].sha]|join(\" \")")" = "ahead 2 0 $H1 $H" || die "the head is not the two commits $H1 and $H on $B"
echo "TWO COMMITS: $H1, then $H, on $B"
test "$($G api repos/$R/compare/$B...$H --jq "[.files[]|.filename+\":\"+.status]|sort|join(\" \")")" = "$EXP" || die "the changed paths differ"
test "$($G api repos/$R/commits/$H --jq .commit.tree.sha)" = $TREE || die "the tree of the head is not $TREE"
echo "THE SIX PATHS ONLY: the act and both addenda added, the log and the two workflows modified; tree $TREE"
test "$(raw $AP)" = $AX || die "DEC-20261210-01 at the head is not the signed text $AX"; echo "THE ACT IS THE SIGNED TEXT: $AX"
test "$(raw $DP)" = $DX || die "Addendum 1 at the head is not the signed text $DX"; echo "ADDENDUM 1 IS THE SIGNED TEXT: $DX"
test "$(raw $LP)" = $LX || die "the correction-round log at the head is not $LX"; echo "THE LOG IS THE EXPECTED FILE: the log at the base with the entry of C1 appended, $LX"
test "$(raw $JP)" = $JX || die "Addendum 1 of DEC-20261210-01 at the head is not the signed text $JX"; echo "ADDENDUM 1 OF DEC-20261210-01 IS THE SIGNED TEXT: $JX"
test "$(raw $VP)" = $VX && test "$(raw $KP)" = $KX || die "the workflows at the head are not $VX and $KX, the change of B1 of that addendum"; echo "THE WORKFLOWS ARE THE CHANGE OF B1: $VX, $KX"
echo "DESCRIPTION UNCHANGED: $BH"
test "$($G api repos/$R/pulls/$N --jq .body | grep -c "[][]" || true)" = 0 || die "the description has square brackets"; echo "the description has no square brackets"
echo "=== the checks at the head"
P=-
for i in $(seq 1 90); do
  P=$($G api "$CRL" --jq "[.check_runs[]|select(.app.slug!=\"cursor\" and .status!=\"completed\")]|length") || die "cannot read the check runs"
  echo "checks still running (Cursor not counted): $P"; [ "$P" = 0 ] && break; sleep 20
done
test "$P" = 0 || die "checks still running after 30 minutes; send this output to the drafting assistant"
RA=$($G api "repos/$R/actions/runs?head_sha=$H&per_page=100" --jq "[(.workflow_runs|length|tostring),([.workflow_runs[]|select(.run_attempt!=1 or .status!=\"completed\" or .conclusion!=\"success\")|\"\(.id) \(.name) attempt \(.run_attempt) \(.status) \(.conclusion)\"]|join(\"; \"))]|join(\" | \")") || die "cannot read the runs at the head"
echo "runs at the head | not at attempt 1 or not succeeded: $RA"
case "$RA" in "0 | "*) die "no run at the head";; *" | ") ;; *) die "a run at the head is not at its first attempt or did not succeed: ${RA#* | }; send this output to the drafting assistant";; esac
RI=$($G api "repos/$R/actions/runs?head_sha=$H&per_page=100" --jq "[.workflow_runs[].id|tostring]|sort|join(\" \")") || die "cannot read the runs at the head"
test "$RI" = "$RUNS" || die "the workflow runs at the head are not the seven of item 2 of the authorization: $RI; send this output to the drafting assistant"
OR=$($G api repos/$R/actions/runs/$OLD --jq "[.name,.head_sha,(.run_attempt|tostring),.status,(.conclusion // \"-\")]|join(\" \")") || die "cannot read run $OLD"
test "$OR" = "CI $H1 2 completed cancelled" || die "run $OLD at $H1 no longer stands at attempt 2, cancelled: $OR; send this output to the drafting assistant"
echo "the seven runs at the head: $RUNS; run $OLD at $H1: attempt 2, cancelled, as Addendum 1 B3 leaves it"
CR=$($G api repos/$R/actions/runs/$CI --jq "[.name,.head_sha,(.run_attempt|tostring),.status,(.conclusion // \"-\"),.run_started_at]|join(\" \")") || die "cannot read run $CI"
test "$CR" = "CI $H 1 completed success $CIS" || die "run $CI is not CI at the head, succeeded in its first attempt, started at $CIS: $CR"
TT=$($G api "$CRL" --jq "[.check_runs[]|select(.name==\"Verify\" or .name==\"Verify (macOS)\" or .name==\"validate-code-review\")|\"\(.name):\(.id):\((.completed_at|fromdateiso8601)-(.started_at|fromdateiso8601))\"]|sort|join(\";\")") || die "cannot read the check runs"
test "$TT" = "$TJ" || die "the check runs of Verify, Verify (macOS) and validate-code-review are not those of item 2 of the authorization: $TT"
echo "every run at the head succeeded in its first attempt; CI run $CI started at $CIS; check runs and seconds: $TJ"
echo "--- every check run at the head (latest):"
$G api "$CRL" --jq ".check_runs[]|\"\(.id) | \(.name) | \(.status) | \(.conclusion) | \(.completed_at) | \(.app.slug)\"" || die "cannot read the check runs"
for c in "Verify" "Verify (macOS)" "code-review" "attribution-shape" "validate-code-review" "tui-chaos (ubuntu-24.04)" "tui-chaos (macOS)" "CodeQL"; do
  s=$($G api "$CRL" --jq "[.check_runs[]|select(.name==\"$c\")|.conclusion]|if length==0 then \"missing\" elif all(.==\"success\") then \"success\" else \"bad\" end") || die "cannot read the check runs"
  echo "$c: $s"; test "$s" = success || die "$c is $s"
done
s=$($G api "$CRL" --jq "[.check_runs[]|select(.name|startswith(\"Analyze\"))|.conclusion]|if length==0 then \"missing\" elif all(.==\"success\") then \"success\" else \"bad\" end") || die "cannot read the check runs"
echo "every Analyze job: $s"; test "$s" = success || die "an Analyze job is $s"
CS=$($G api repos/$R/commits/$H/status --jq "[.statuses[]|select(.context==\"code-review\")|.state][0]") || die "cannot read the status of the head"
test "$CS" = success || die "the code-review status is not success"; echo "code-review status: success"
bad=$($G api "$CRL" --jq "[.check_runs[]|select(.app.slug!=\"cursor\")|select(.conclusion!=\"success\" and .conclusion!=\"skipped\" and .conclusion!=\"neutral\")|.name]|join(\", \")") || die "cannot read the check runs"
test -z "$bad" || die "a check did not succeed: $bad"; echo "every check other than any Cursor one succeeded, was skipped or was neutral"
S=-; for i in $(seq 1 30); do S=$($G api repos/$R/pulls/$N --jq "[.mergeable_state,(.mergeable|tostring)]|join(\" \")") || S=unread; echo "merge state, mergeable: $S"; [ "$S" = "clean true" ] && break; [ "$S" = "unstable true" ] && break; sleep 10; done
if [ "$S" = "unstable true" ]; then
  test "$($G api repos/$R/commits/$H/status --jq .state)" = success || die "merge state unstable and the combined status is not success"
  test "$($G api "$CRL" --jq "[.check_runs[]|select(.app.slug!=\"cursor\" and (.status!=\"completed\" or (.conclusion!=\"success\" and .conclusion!=\"skipped\" and .conclusion!=\"neutral\")))]|length")" = 0 || die "merge state unstable, and not because of a Cursor check alone"
  test "$($G api "$CRL" --jq "[.check_runs[]|select(.app.slug==\"cursor\" and (.status!=\"completed\" or .conclusion!=\"success\"))]|length")" -ge 1 || die "merge state unstable, and not because of a Cursor check"
  echo "merge state unstable: a Cursor check alone leaves it so"
else test "$S" = "clean true" || die "GitHub does not report pull request $N mergeable and clean: $S"; fi
echo "Cursor check runs on the head: $($G api "repos/$R/commits/$H/check-runs?per_page=100&filter=all" --jq "[.check_runs[]|select(.app.slug==\"cursor\")|\"\(.id) \(.name) \(.status) \(.conclusion)\"]|join(\"; \")" || echo unread)"
echo "=== comments, reviews and the timeline"
CM=$($G api --paginate "repos/$R/issues/$N/comments?per_page=100" --jq ".[]|.id") || die "cannot read the comments on pull request $N"
test "$CM" = $CB || die "the comments on pull request $N are not exactly comment $CB; send this output to the drafting assistant"
test "$($G api repos/$R/issues/comments/$CB --jq "[.user.login,((.body // \"\")|startswith(\"$QM\")|tostring)]|join(\" \")")" = "github-actions[bot] true" || die "comment $CB is not the code-review quote by github-actions"
RV=$($G api "repos/$R/pulls/$N/reviews?per_page=100" --jq length) || die "cannot read the reviews of pull request $N"
test "$RV" = 0 || die "a review already exists on pull request $N; send this output to the drafting assistant"
RC=$($G api "repos/$R/pulls/$N/comments?per_page=100" --jq length) || die "cannot read the review comments of pull request $N"
test "$RC" = 0 || die "a review comment already exists on pull request $N; send this output to the drafting assistant"
echo "no review and no review comment; one comment, $CB, the code-review quote by github-actions"
TL=$($G api "repos/$R/issues/$N/timeline?per_page=100" --jq "[.[]|select(.event==\"ready_for_review\" or .event==\"convert_to_draft\" or .event==\"review_requested\" or .event==\"copilot_work_started\" or .event==\"head_ref_force_pushed\")|.event]|join(\" \")") || die "cannot read the timeline of pull request $N"
test -z "$TL" || die "the timeline already holds: $TL; send this output to the drafting assistant"
echo "the timeline holds no ready, draft, review request, Copilot or force-push event"
echo CHECKS_OK
echo "=== ready"
same " (read again just before the ready)"
echo "read again: an open draft at $H, main $B, description $BH"
hz " (before the ready)"
W=1; SR="requested"
for i in 1 2 3; do $G pr ready $N -R $R && break; sleep 15; done
test "$($G api repos/$R/pulls/$N --jq "[.state,(.draft|tostring),.head.sha]|join(\" \")")" = "open false $H" || die "pull request $N is not open and ready at $H after three tries; look at it before anything else"
SR="marked ready at $H"
echo "READY $N at $H at $($G api repos/$R/pulls/$N --jq .updated_at || echo unread)"
echo "=== after ready: what GitHub did, read only (this command requests no reviewer and cancels none)"
sleep 30
$G api "repos/$R/issues/$N/timeline?per_page=100" --jq ".[]|\"  timeline: \(.event) \(.actor.login // \"-\") \(.requested_reviewer.login // .requested_team.slug // \"-\") \(.created_at // .submitted_at // \"-\")\"" || die "cannot read the timeline of pull request $N"
RD=$($G api "repos/$R/issues/$N/timeline?per_page=100" --jq "[.[]|select(.event==\"ready_for_review\")|\"\(.actor.login) \(.created_at)\"]|join(\";\")") || die "cannot read the timeline of pull request $N"
case "$RD" in "decivantiq "*) ;; *) die "the timeline does not hold one ready_for_review event by decivantiq: $RD";; esac
case "$RD" in *";"*) die "the timeline holds more than one ready_for_review event: $RD";; esac
test "$CIS" \< "${RD#decivantiq }" || die "the ready_for_review event is not after the push of the head, which CI run $CI shows at $CIS: $RD"
SR="marked ready at $H at ${RD#decivantiq }"
echo "one ready_for_review event: $RD, after the push of the head (CI run $CI started at $CIS)"
OT=$($G api "repos/$R/issues/$N/timeline?per_page=100" --jq "[.[]|select((.event==\"review_requested\" and .requested_team.slug!=\"owners\") or .event==\"copilot_work_started\" or .event==\"reviewed\" or .event==\"convert_to_draft\")|.event]|join(\" \")") || die "cannot read the timeline of pull request $N"
test -z "$OT" || die "after the ready the timeline holds: $OT; this command requested none of it; do not run the merge command; send this output to the drafting assistant"
echo "no review request other than any of the owners team, no Copilot event and no review after the ready"
echo "DONE: pull request $N ready at $H; state: ready: $SR. Run pr263-merge.sh next; send this whole output to the drafting assistant if anything above is not as expected"
' || echo STOPPED
