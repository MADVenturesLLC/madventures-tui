cd ~ && bash -ec '
set -u
W=0; SR="not requested"
die() { if [ "$W" = 1 ]; then echo "STOP: $1; state: ready: $SR"; else echo "STOP: $1; state: nothing changed"; fi; exit 1; }
echo "=== mark pull request 265 ready: the filing of DEC-20261214-01, DEC-20261212-01 and Addenda 2 to 5 of DEC-20261210-01, under DEC-20261015-05 B4, version 1 (bash $BASH_VERSION)"
echo "GitHub writes this command makes, as decivantiq, and no other: (1) pull request 265 marked ready, gh pr ready, up to three tries. It requests no reviewer and cancels none, posts no comment, re-runs nothing, pushes nothing and edits nothing. It reads pull request 264 and changes nothing on it."
G="env -u GH_TOKEN -u GITHUB_TOKEN gh"; R=MADVenturesLLC/madventures-tui; N=265
H=0681f2a6388cc6a28de246efd27782865ee59fdd; B=b8e39d52dcf85839332acfc612ebe8e6dcc109e5; TREE=1757037fb7c095afe2ebaeb47b9e4bf166c8b983
BH=9618834a5aad7edd46a6f9cd49b12be441402a07c0cf9356de9ee2bd4e2f5f34; CB=7720925011; CI=49444559324; CIS=2026-12-15T02:10:48Z
TI="docs: file DEC-20261214-01, DEC-20261212-01 and Addenda 2 to 5 of DEC-20261210-01, and enter M6"
TJ="Verify (macOS):152202225800:856;Verify:152202226120:431;validate-code-review:152202232925:381"
CK="Analyze (actions):152202218931:completed:success;Analyze (javascript-typescript):152202219302:completed:success;Analyze (javascript-typescript):152202221662:completed:success;Analyze (python):152202222009:completed:success;CodeQL:152202553104:completed:success;Verify (macOS):152202225800:completed:success;Verify:152202226120:completed:success;attribution-shape:152202226009:completed:success;code-review:152205341575:completed:success;fork-pr-notice:152202234445:completed:skipped;tui-chaos (macOS):152202226167:completed:success;tui-chaos (ubuntu-24.04):152202225832:completed:success;validate-code-review:152202232925:completed:success"
RUNS="49444554671 49444555983 49444559324 49444559364 49444559387 49444559463"
AP=docs/decisions/DEC-20261214-01-m6-records.md; AX=f2ce021892f8abfb7f547ca18cff495dffe11a6f01e8f69f9c0a7762a8aeb43c
FP=docs/decisions/DEC-20261212-01-host-facts-branch.md; FX=72e5bb1c3a2133b81eea4997864ddf422f9b3caba30cffc4d0a8fd563e5d5236
P2=docs/decisions/DEC-20261210-01-addendum-2-governed-configuration.md; X2=826c527540e7682ce257491ab90579b88cb8240d247f1221b43300a3b278fbbd
P3=docs/decisions/DEC-20261210-01-addendum-3-closing-after-failed-stream.md; X3=c03f650ab551c8146179d41d4cb13dc94716096b13aecf331ccc8f0a65ae5151
P4=docs/decisions/DEC-20261210-01-addendum-4-record-reader-and-rollback-race.md; X4=ae43e5da5d5429f2f7cbae6997ec8891c03a4738c210c6c9f5e5d181d4a50f8e
P5=docs/decisions/DEC-20261210-01-addendum-5-model-in-the-configuration.md; X5=6c9f6151dec155ba6d13e017bb078c81a4fc2f66a1723ab55377c439b30ce6e9
SP=docs/superpowers/specs/2026-08-12-phase-3a-runtime-foundation-design.md; SX=80a7a829c725468de42614376615af9f6c8cd76204f362af247dec86a8e9045c
LP=docs/verification/phase-3a-correction-rounds.md; LX=d1377f35563b194ae370184dd98ae71a289f4b5f54f5fe71eebd9fc2c1f19785
EXP="$P2:added $P3:added $P4:added $P5:added $FP:added $AP:added $SP:modified $LP:modified"; QM="<!-- os-bridge:code-review quote -->"
N4=264; H4=71576fb428c0d50fb0ca4b024adcc42c7f91331f; C4="7700621105 7714518725"; XR4="cross-referenced daley40-lab 2026-12-15T02:10:46Z 265 -"
raw() { $G api "repos/$R/contents/$1?ref=$H" -H "Accept: application/vnd.github.raw" | shasum -a 256 | cut -c1-64; }
bodyx() { $G api repos/$R/pulls/$N --jq .body | shasum -a 256 | cut -c1-64; }
CRL="repos/$R/commits/$H/check-runs?per_page=100&filter=latest"; CRA="repos/$R/commits/$H/check-runs?per_page=100&filter=all"
HNM="her"; HNM="${HNM}mes"; HP="[${HNM:0:1}]${HNM:1}"
hz() { NBG=$(ps -axo command= | grep -i -e "$HP" | grep -v -e chrome-devtools-mcp | wc -l | tr -d " ")
  echo "processes naming $HNM, counts only: $NBG$1"; test "$NBG" = 0 || die "stop $HNM first: $NBG processes name it, and this command uses the decivantiq login (DEC-20261129-01 B14; DEC-20261201-01 Addendum 1 B9)"; }
same() {
  test "$($G api repos/$R/pulls/$N --jq "[.state,(.draft|tostring),.head.sha,.base.ref,.user.login,(.auto_merge == null|tostring)]|join(\" \")")" = "open true $H main daley40-lab true" || die "pull request $N is not an open draft at $H against main, by daley40-lab, with no automatic merge$1"
  test "$($G api repos/$R/commits/main --jq .sha)" = $B || die "main has moved from $B$1; send this output to the drafting assistant"
  test "$(bodyx)" = $BH || die "the description changed$1"; }
p264() {
  test "$($G api repos/$R/pulls/$N4 --jq "[.state,(.draft|tostring),(.merged|tostring),.head.sha]|join(\" \")")" = "open true false $H4" || die "pull request $N4 is not an open draft at $H4$1, as DEC-20261214-01 B7 and DEC-20261108-04 C7 keep it; send this output to the drafting assistant"
  test "$($G api "repos/$R/issues/$N4/comments?per_page=100" --jq "[.[].id|tostring]|join(\" \")")" = "$C4" || die "the comments on pull request $N4 are not exactly $C4$1; send this output to the drafting assistant"
  test "$($G api "repos/$R/pulls/$N4/reviews?per_page=100" --jq length)" = 0 || die "pull request $N4 has a review$1; send this output to the drafting assistant"
  test "$($G api "repos/$R/pulls/$N4/comments?per_page=100" --jq length)" = 0 || die "pull request $N4 has a review comment$1; send this output to the drafting assistant"
  T4=$($G api "repos/$R/issues/$N4/timeline?per_page=100" --jq "[.[]|select(.event!=\"committed\" and .event!=\"commented\")|\"\(.event) \(.actor.login // \"-\") \(.created_at // \"-\") \(.source.issue.number // \"-\") \(.commit_id // \"-\")\"]|join(\"; \")") || die "cannot read the timeline of pull request $N4"
  test "$T4" = "$XR4" || die "the timeline of pull request $N4 holds, besides its commits and comments, other than the one cross-reference from pull request $N: $T4$1; send this output to the drafting assistant"
  echo "pull request $N4, read only: an open draft at $H4; comments $C4 only; no review and no review comment; besides its commits and comments its timeline holds only: $T4$1"; }
test -z "${CLAUDECODE:-}" || die "run this in a plain terminal, not inside an agent session"
hz ""
test "$(uname -s)" = Darwin || die "run this on the MacBook"
for t in shasum seq gh; do command -v $t >/dev/null || die "$t not found"; done
test "$($G api user --jq .login)" = decivantiq || die "gh login is not decivantiq"
echo "=== the head, the paths, the texts and the description"
same ""
test "$($G api repos/$R/pulls/$N --jq .title)" = "$TI" || die "the title of pull request $N changed"
echo "pull request $N is an open draft at $H against main, by daley40-lab, with no automatic merge and the title the filing prompt sets; main is still $B"
test "$($G api repos/$R/commits/$H --jq "[.parents[].sha]|join(\" \")")" = $B || die "the parent of the head is not $B"
test "$($G api repos/$R/compare/$B...$H --jq "[.status,(.ahead_by|tostring),(.behind_by|tostring)]+[.commits[].sha]|join(\" \")")" = "ahead 1 0 $H" || die "the head is not the one commit $H on $B"
echo "ONE COMMIT: $H, on $B"
test "$($G api repos/$R/compare/$B...$H --jq "[.files[]|.filename+\":\"+.status]|sort|join(\" \")")" = "$EXP" || die "the changed paths differ"
test "$($G api repos/$R/commits/$H --jq .commit.tree.sha)" = $TREE || die "the tree of the head is not $TREE"
echo "THE EIGHT PATHS ONLY: the two acts and the four addenda added, the design and the log modified; tree $TREE"
test "$(raw $AP)" = $AX || die "DEC-20261214-01 at the head is not the signed text $AX"; echo "DEC-20261214-01 IS THE SIGNED TEXT: $AX"
test "$(raw $FP)" = $FX || die "DEC-20261212-01 at the head is not the signed text $FX"; echo "DEC-20261212-01 IS THE SIGNED TEXT: $FX"
test "$(raw $P2)" = $X2 || die "Addendum 2 at the head is not the signed text $X2"; echo "ADDENDUM 2 IS THE SIGNED TEXT: $X2"
test "$(raw $P3)" = $X3 || die "Addendum 3 at the head is not the signed text $X3"; echo "ADDENDUM 3 IS THE SIGNED TEXT: $X3"
test "$(raw $P4)" = $X4 || die "Addendum 4 at the head is not the signed text $X4"; echo "ADDENDUM 4 IS THE SIGNED TEXT: $X4"
test "$(raw $P5)" = $X5 || die "Addendum 5 at the head is not the signed text $X5"; echo "ADDENDUM 5 IS THE SIGNED TEXT: $X5"
test "$(raw $SP)" = $SX || die "the design at the head is not $SX, the design at the base with the patch of DEC-20261212-01"; echo "THE DESIGN IS THE EXPECTED FILE: the design at the base with the patch of DEC-20261212-01 applied, $SX"
test "$(raw $LP)" = $LX || die "the correction-round log at the head is not $LX"; echo "THE LOG IS THE EXPECTED FILE: the log at the base with the entry of C1 of DEC-20261214-01 appended, $LX"
echo "DESCRIPTION UNCHANGED: $BH"
test "$($G api repos/$R/pulls/$N --jq .body | grep -c "[][]" || true)" = 0 || die "the description has square brackets"; echo "the description has no square brackets"
echo "=== pull request 264, read only"
p264 ""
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
test "$RI" = "$RUNS" || die "the workflow runs at the head are not the six of item 2 of the authorization: $RI; send this output to the drafting assistant"
echo "the six runs at the head: $RUNS"
CR=$($G api repos/$R/actions/runs/$CI --jq "[.name,.head_sha,(.run_attempt|tostring),.status,(.conclusion // \"-\"),.run_started_at]|join(\" \")") || die "cannot read run $CI"
test "$CR" = "CI $H 1 completed success $CIS" || die "run $CI is not CI at the head, succeeded in its first attempt, started at $CIS: $CR"
TT=$($G api "$CRL" --jq "[.check_runs[]|select(.name==\"Verify\" or .name==\"Verify (macOS)\" or .name==\"validate-code-review\")|\"\(.name):\(.id):\((.completed_at|fromdateiso8601)-(.started_at|fromdateiso8601))\"]|sort|join(\";\")") || die "cannot read the check runs"
test "$TT" = "$TJ" || die "the check runs of Verify, Verify (macOS) and validate-code-review are not those of item 2 of the authorization: $TT"
echo "every run at the head succeeded in its first attempt; CI run $CI started at $CIS; check runs and seconds: $TJ"
TK=$($G api "$CRA" --jq "[.check_runs[]|select(.app.slug!=\"cursor\")|\"\(.name):\(.id):\(.status):\(.conclusion)\"]|sort|join(\";\")") || die "cannot read the check runs"
test "$TK" = "$CK" || die "the check runs at the head, other than any Cursor one, are not the thirteen of item 2 of the authorization: $TK; send this output to the drafting assistant"
echo "the thirteen check runs at the head other than any Cursor one, each completed, fork-pr-notice skipped and every other one succeeded: $CK"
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
bad=$($G api "$CRL" --jq "[.check_runs[]|select(.app.slug!=\"cursor\")|select(.status!=\"completed\" or (.conclusion!=\"success\" and (.name!=\"fork-pr-notice\" or .conclusion!=\"skipped\")))|.name]|join(\", \")") || die "cannot read the check runs"
test -z "$bad" || die "a check did not succeed: $bad"; echo "every check other than any Cursor one succeeded, but fork-pr-notice, which was skipped"
S=-; for i in $(seq 1 30); do S=$($G api repos/$R/pulls/$N --jq "[.mergeable_state,(.mergeable|tostring)]|join(\" \")") || S=unread; echo "merge state, mergeable: $S"; [ "$S" = "clean true" ] && break; [ "$S" = "unstable true" ] && break; sleep 10; done
if [ "$S" = "unstable true" ]; then
  test "$($G api repos/$R/commits/$H/status --jq .state)" = success || die "merge state unstable and the combined status is not success"
  test "$($G api "$CRL" --jq "[.check_runs[]|select(.app.slug!=\"cursor\" and (.status!=\"completed\" or (.conclusion!=\"success\" and .conclusion!=\"skipped\" and .conclusion!=\"neutral\")))]|length")" = 0 || die "merge state unstable, and not because of a Cursor check alone"
  test "$($G api "$CRL" --jq "[.check_runs[]|select(.app.slug==\"cursor\" and (.status!=\"completed\" or .conclusion!=\"success\"))]|length")" -ge 1 || die "merge state unstable, and not because of a Cursor check"
  echo "merge state unstable: a Cursor check alone leaves it so"
else test "$S" = "clean true" || die "GitHub does not report pull request $N mergeable and clean: $S"; fi
echo "Cursor check runs on the head: $($G api "$CRA" --jq "[.check_runs[]|select(.app.slug==\"cursor\")|\"\(.id) \(.name) \(.status) \(.conclusion)\"]|join(\"; \")" || echo unread)"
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
p264 " (read again just before the ready)"
echo "read again: an open draft at $H with no automatic merge, main $B, description $BH; pull request $N4 unchanged"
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
p264 " (after the ready)"
echo "DONE: pull request $N ready at $H; state: ready: $SR. Run pr265-merge.sh next; send this whole output to the drafting assistant if anything above is not as expected"
' || echo STOPPED
