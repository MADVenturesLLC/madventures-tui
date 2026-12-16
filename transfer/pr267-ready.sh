cd ~ && bash -ec '
set -u
W=0; SR="not requested"
die() { if [ "$W" = 1 ]; then echo "STOP: $1; state: ready: $SR"; else echo "STOP: $1; state: nothing changed"; fi; exit 1; }
echo "=== mark pull request 267 ready: the filing of DEC-20261216-01, and of Addendum 1 of DEC-20261215-01 and version 4 of the record check, under DEC-20261015-05 B4, version 1 (bash $BASH_VERSION)"
echo "GitHub writes this command makes, as decivantiq, and no other: (1) pull request 267 marked ready, gh pr ready, up to three tries. It requests no reviewer and cancels none, posts no comment, re-runs nothing, pushes nothing and edits nothing. It reads pull request 264 and changes nothing on it."
G="env -u GH_TOKEN -u GITHUB_TOKEN gh"; R=MADVenturesLLC/madventures-tui; N=267
H=1537da766f48c95a831d0a0d1bae2fe15f46ab64; B=bf948c03a9cf58ef26f69535163e7ab42ad3fbfa; TREE=3209ae44adc8757ee386a947ec6a614663dbdd5f
BH=d213119cc6fd60d9f209782e822bcf2663e6d87c6ad3859d0ce80858893a013b; CB=7758739587; CI=49714020681; CIS=2026-12-16T03:55:42Z
Q=$(printf "\047"); TI="docs: file DEC-20261216-01 and enter the verdict of M6${Q}s correction"
TJ="Verify (macOS):153141220637:869;Verify:153141220197:455;validate-code-review:153141219653:368"
CK="Analyze (actions):153141212830:completed:success;Analyze (javascript-typescript):153141213486:completed:success;Analyze (javascript-typescript):153141214524:completed:success;Analyze (python):153141214199:completed:success;CodeQL:153141464014:completed:success;Verify (macOS):153141220637:completed:success;Verify:153141220197:completed:success;attribution-shape:153141220219:completed:success;code-review:153143968214:completed:success;fork-pr-notice:153141222562:completed:skipped;tui-chaos (macOS):153141220651:completed:success;tui-chaos (ubuntu-24.04):153141220994:completed:success;validate-code-review:153141219653:completed:success"
RUNS="49714016618 49714016818 49714020615 49714020679 49714020681 49714020765"
AP=docs/decisions/DEC-20261216-01-m6-correction-verdict.md; AX=f82b39b2351619f6256e422ec41c2f2508c3f2fcd2dcc2d78637c330264d7e4d
P1=docs/decisions/DEC-20261215-01-addendum-1-model-refused.md; X1=2039ca7f11259d0f983809848ed2eb969bcbab815033d0c8f005a33a484387a7
K1=docs/decisions/DEC-20261215-01-record-check-2-slice-v4.mjs.txt; Y1=b2366a292b34ac789895e41b673ef7f42005d0c5dab08306b600f8b11964c8d3
LP=docs/verification/phase-3a-correction-rounds.md; LX=2f12580d571d817a474b836addc2bcaaaf14f174f27b95689a9b6b35f9c06c38
EXP="$P1:added $K1:added $AP:added $LP:modified"; QM="<!-- os-bridge:code-review quote -->"
N4=264; H4=cefbef52bdc17b7b10d2292dbf88ae91d7a8922d; C4="7700621105 7714518725 7757016351"; XR4="cross-referenced daley40-lab 2026-12-15T02:10:46Z 265 -; referenced decivantiq 2026-12-15T03:26:49Z - 5ccd02b4c1f3bcff39eecf35263da691fa033dd1; renamed decivantiq 2026-12-15T20:33:46Z - -"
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
  test "$($G api repos/$R/pulls/$N4 --jq "[.state,(.draft|tostring),(.merged|tostring),.head.sha]|join(\" \")")" = "open true false $H4" || die "pull request $N4 is not an open draft at $H4$1, as DEC-20261216-01 B7 and DEC-20261108-04 C7 keep it; send this output to the drafting assistant"
  test "$($G api "repos/$R/issues/$N4/comments?per_page=100" --jq "[.[].id|tostring]|join(\" \")")" = "$C4" || die "the comments on pull request $N4 are not exactly $C4$1; send this output to the drafting assistant"
  test "$($G api "repos/$R/pulls/$N4/reviews?per_page=100" --jq length)" = 0 || die "pull request $N4 has a review$1; send this output to the drafting assistant"
  test "$($G api "repos/$R/pulls/$N4/comments?per_page=100" --jq length)" = 0 || die "pull request $N4 has a review comment$1; send this output to the drafting assistant"
  T4=$($G api "repos/$R/issues/$N4/timeline?per_page=100" --jq "[.[]|select(.event!=\"committed\" and .event!=\"commented\")|\"\(.event) \(.actor.login // \"-\") \(.created_at // \"-\") \(.source.issue.number // \"-\") \(.commit_id // \"-\")\"]|join(\"; \")") || die "cannot read the timeline of pull request $N4"
  test "$T4" = "$XR4" || die "the timeline of pull request $N4 holds, besides its commits and comments, other than the cross-reference from pull request 265, the reference from its merge commit and the renaming of its title: $T4$1; send this output to the drafting assistant"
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
echo "THE FOUR PATHS ONLY: the act, Addendum 1 of DEC-20261215-01 and version 4 of the record check added, the log modified; tree $TREE"
test "$(raw $AP)" = $AX || die "DEC-20261216-01 at the head is not the signed text $AX"; echo "DEC-20261216-01 IS THE SIGNED TEXT: $AX"
test "$(raw $P1)" = $X1 || die "Addendum 1 of DEC-20261215-01 at the head is not the signed text $X1"; echo "ADDENDUM 1 OF DEC-20261215-01 IS THE SIGNED TEXT: $X1"
test "$(raw $K1)" = $Y1 || die "version 4 of the record check at the head is not the text $Y1"; echo "VERSION 4 OF THE RECORD CHECK IS THE TEXT C2 NAMES: $Y1"
test "$(raw $LP)" = $LX || die "the correction-round log at the head is not $LX"; echo "THE LOG IS THE EXPECTED FILE: the log at the base with the entry of C1 of DEC-20261216-01 appended, $LX"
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
echo "DONE: pull request $N ready at $H; state: ready: $SR. Run pr267-merge.sh next; send this whole output to the drafting assistant if anything above is not as expected"
' || echo STOPPED
