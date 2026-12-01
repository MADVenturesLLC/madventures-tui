cd ~ && bash -ec '
set -u
die() { echo "STOP: $1"; exit 1; }
h256() { shasum -a 256 "$1" | cut -c1-64; }
echo "=== pull request 261 (the filing of DEC-20261201-01): the note on the Copilot review, then the merge authorization and the merge under DEC-20261201-01 C2, version 1 (bash $BASH_VERSION)"
G="env -u GH_TOKEN -u GITHUB_TOKEN gh"; R=MADVenturesLLC/madventures-tui; N=261; C=claude/awesome-cray-vqrzbt
H=1f4cf3eb2a1fecd51eba2c463dd8d6912c218197; B=cc5452c637f212931b3c369e738069fab73f13d5; TREE=0f6ba7ff52feb60fb57e353bfcf5eb321f262a5c
BH=54a12507db88e1b0b724f532841a0d171e519efb149bfee0c1f6e1e9629cbfb0; PSUM=f17033395d5cc37c840549b444d6f949511a503997c9963c0d55b1640975f964; NC=1; NP=2; NAD=1; NMO=1
X=73236b2d183f7a7470b8e2c5b4c6d93879ab52d77e89f8f70aada35eac112fd4; NX=7c86ab424a42a304960980b0c8ae6e9e22e650562747bcf86a2986329f35b8e8
AP=docs/decisions/DEC-20261201-01-m4-records-and-h3.md; AX=80b79a44aaf9932b9d412e0ea1a6610fb00ea61a7943a5532c5eacc9331c66b4; LP=docs/verification/phase-3a-correction-rounds.md; LX=9853ee8956fbf3df899fb3f47da927daece031ef5eb3bb6d32bffc616918a3cb; RDY="decivantiq 2026-12-01T03:13:48Z"; CB=7299330636; ICS="7299330636"
CPR=6124548688; CIDS=4748786159; CPATH=$AP; HELD="46567325871 46567326809"
REVS="$CPR copilot-pull-request-reviewer[bot] $H COMMENTED 2026-12-01T03:16:37Z"; RCS="$CIDS $CPR true $CPATH"
QM="<!-- os-bridge:code-review quote -->"; NPF="FOUNDER NOTE ON THE COPILOT REVIEW"; APF="MERGE AUTHORIZATION"
D=$(mktemp -d) || die "cannot make a temporary folder"; trap "rm -rf \"$D\"" EXIT; F=$D/pr261-merge-authorization.md; NF=$D/pr261-copilot-note.md
Q="{repository(owner:\"MADVenturesLLC\",name:\"madventures-tui\"){pullRequest(number:261){reviewThreads(first:50){nodes{id isResolved comments(first:1){nodes{databaseId author{login}}}}}}}}"
UNRES="[.data.repository.pullRequest.reviewThreads.nodes[]|select(.isResolved==false)]"
PN="[.workflow_runs[]|.name]|unique|map(select(.==\"Attribution Shape Check\" or .==\"Code Quality: Push on main\" or .==\"Push on main\"))|length"
bodyx() { $G api repos/$R/pulls/$N --jq .body | shasum -a 256 | cut -c1-64; }
revs() { $G api "repos/$R/pulls/$N/reviews?per_page=100" --jq "[.[]|[.id,.user.login,.commit_id,.state,.submitted_at]|map(tostring)|join(\" \")]|join(\";\")"; }
rcs() { $G api "repos/$R/pulls/$N/comments?per_page=100" --jq "[.[]|[.id,.pull_request_review_id,(.user.login|ascii_downcase|contains(\"copilot\")),.path]|map(tostring)|join(\" \")]|join(\";\")"; }
thr() { $G api graphql -f query="$Q" --jq "[.data.repository.pullRequest.reviewThreads.nodes[]|.comments.nodes[0].databaseId|tostring]|sort|join(\" \")"; }
unres() { $G api graphql -f query="$Q" --jq "$UNRES|length"; }
heldn() { $G api "repos/$R/actions/runs?head_sha=$H&per_page=100" --jq "[.workflow_runs[]|select(.conclusion!=\"success\" and .conclusion!=\"skipped\" and .conclusion!=\"neutral\")]|length"; }
crs() { $G api repos/$R/commits/$H/status --jq "[.statuses[]|select(.context==\"code-review\")|.state][0]"; }
cids() { $G api "repos/$R/issues/$N/comments?per_page=100" --jq "[.[]|(.body // \"\") as \$b|select(\$b|startswith(\"$1\"))|.id|tostring]|join(\" \")"; }
newc() { $G api "repos/$R/issues/$N/comments?per_page=100" --jq "[.[]|(.body // \"\") as \$b|select((.id|tostring) as \$i|(\"$ICS $1\"|split(\" \")|index(\$i))|not)|select((.user.login!=\"github-actions[bot]\") or (\$b|startswith(\"$QM\")|not))|.id|tostring]|join(\" \")"; }
HNM="her"; HNM="${HNM}mes"; HP="[${HNM:0:1}]${HNM:1}"
hz() { NBG=$(ps -axo command= | grep -i -e "$HP" | grep -v -e chrome-devtools-mcp | wc -l | tr -d " ")
  echo "processes naming $HNM, counts only: $NBG$1"; test "$NBG" = 0 || die "stop $HNM first: $NBG processes name it, and this command uses the decivantiq login (DEC-20261129-01 B14)"; }
mst() { S=-; for i in $(seq 1 30); do S=$($G api repos/$R/pulls/$N --jq .mergeable_state) || S=unread; echo "merge state: $S"; [ "$S" = clean ] && break; sleep 10; done
  if [ "$S" = unstable ]; then
    test "$($G api repos/$R/commits/$H/status --jq .state)" = success || die "merge state unstable and the combined status is not success (item 7)"
    test "$($G api "repos/$R/commits/$H/check-runs?per_page=100&filter=latest" --jq "[.check_runs[]|select(.app.slug!=\"cursor\" and (.status!=\"completed\" or (.conclusion!=\"success\" and .conclusion!=\"skipped\" and .conclusion!=\"neutral\")))]|length")" = 0 || die "merge state unstable, and not because of a Cursor check alone (item 7)"
    test "$($G api "repos/$R/commits/$H/check-runs?per_page=100&filter=latest" --jq "[.check_runs[]|select(.app.slug==\"cursor\" and (.status!=\"completed\" or .conclusion!=\"success\"))]|length")" -ge 1 || die "merge state unstable, and not because of a Cursor check (item 7)"
    echo "merge state unstable: a Cursor check alone leaves it so (item 7)"
  else test "$S" = clean || die "merge state is $S, not clean (item 7)"; fi; }
item7() {
  test "$($G api repos/$R/pulls/$N --jq "[.state,(.draft|tostring),.head.sha]|join(\" \")")" = "open false $H" || die "pull request $N is no longer open and ready at $H; a push voids this authorization"
  test "$($G api repos/$R/commits/main --jq .sha)" = $B || die "main has moved from $B; this authorization does not cover the merge (item 7)"
  test "$(bodyx)" = $BH || die "the description is no longer $BH; this authorization does not cover the merge (item 7)"
  test "$(revs)" = "$REVS" || die "a review appeared that this authorization does not name (item 7); send this output to the drafting assistant"
  test "$(rcs)" = "$RCS" || die "a review comment appeared that this authorization does not name (item 7); send this output to the drafting assistant"
  test "$(thr)" = "$CIDS" && test "$(unres)" = 0 || die "a review thread appeared or is open (item 7); send this output to the drafting assistant"
  HN=$(heldn) || die "cannot read the runs on the head"; test "$HN" = 0 || die "a run on the head is held or did not succeed (item 7)"
  test "$(crs)" = success || die "the code-review status is not success (item 7)"
  NEWC=$(newc "$1") || die "cannot read the comments on pull request $N"
  test -z "$NEWC" || die "a comment the authorization does not name appeared ($NEWC); nothing was merged; send this output to the drafting assistant"
  echo "item 7: open and ready at $H; main $B; description $BH; review $CPR, its comment and thread $CIDS resolved; no held run; code-review success; comments $ICS $1 and any code-review quote by github-actions"; }
test -z "${CLAUDECODE:-}" || die "run this in a plain terminal, not inside an agent session"
hz ""
case "$X$NX" in *[!0-9a-f]*) die "a SHA-256 of the signed texts in this command is not set";; esac
test ${#X} = 64 && test ${#NX} = 64 || die "a SHA-256 of the signed texts in this command is not set"
test "$(uname -s)" = Darwin || die "run this on the MacBook"
for t in perl shasum seq gh; do command -v $t >/dev/null || die "$t not found"; done
test "$($G api user --jq .login)" = decivantiq || die "gh login is not decivantiq"
if [ "$($G api repos/$R/pulls/$N --jq .merged)" = true ]; then
  echo "PULL REQUEST $N IS ALREADY MERGED; checking the merge only"
else
  echo "=== what the authorization rests on"
  test "$($G api repos/$R/pulls/$N --jq "[.state,(.draft|tostring),.head.sha,.base.ref]|join(\" \")")" = "open false $H main" || die "pull request $N is not open and ready at $H against main"
  echo "pull request $N is open and ready at $H against main"
  test "$($G api repos/$R/commits/main --jq .sha)" = $B || die "main has moved from $B"; echo "main is still $B"
  test "$(bodyx)" = $BH || die "the description is not $BH as gh api --jq .body prints it"; echo "description $BH as gh api --jq .body prints it"
  test "$($G api repos/$R/compare/$B...$H --jq ".files[].filename" | LC_ALL=C sort | shasum -a 256 | cut -c1-64)" = $PSUM && test "$($G api repos/$R/compare/$B...$H --jq "[.ahead_by,.behind_by,(.files|length),([.files[]|select(.status==\"added\")]|length),([.files[]|select(.status==\"modified\")]|length)]|map(tostring)|join(\" \")")" = "$NC 0 $NP $NAD $NMO" || die "the head is not $NC commits on $B changing the $NP paths of item 1, $NAD added and $NMO modified"
  echo "$NC commits on $B; the $NP changed paths of item 1, $NAD added and $NMO modified"
  test "$($G api repos/$R/commits/$H --jq .commit.tree.sha)" = $TREE || die "the tree of the head is not $TREE"; echo "tree of the head $TREE"
  test "$($G api "repos/$R/contents/$AP?ref=$H" -H "Accept: application/vnd.github.raw" | shasum -a 256 | cut -c1-64)" = $AX || die "the act at the head is not the signed text $AX"; echo "the act at the head is the signed text $AX"
  test "$($G api "repos/$R/contents/$LP?ref=$H" -H "Accept: application/vnd.github.raw" | shasum -a 256 | cut -c1-64)" = $LX || die "the log at the head is not $LX"; echo "the log at the head is $LX, the log at the base with the entry of C1 appended"
  TCA=$($G api "repos/$R/commits?sha=$C&path=transfer/pr261-merge-authorization.md&per_page=1" --jq ".[0].sha") || die "cannot read the history of $C"
  test ${#TCA} = 40 || die "transfer/pr261-merge-authorization.md is not on $C"
  $G api "repos/$R/contents/transfer/pr261-merge-authorization.md?ref=$TCA" -H "Accept: application/vnd.github.raw" > "$F" || die "cannot read the authorization at $TCA"
  test "$(h256 "$F")" = $X || die "the authorization on $C, at its last commit $TCA, is not the signed text $X"; echo "the authorization on $C, at its last commit $TCA, is the signed text $X"
  TCN=$($G api "repos/$R/commits?sha=$C&path=transfer/pr261-copilot-note.md&per_page=1" --jq ".[0].sha") || die "cannot read the history of $C"
  test ${#TCN} = 40 || die "transfer/pr261-copilot-note.md is not on $C"
  $G api "repos/$R/contents/transfer/pr261-copilot-note.md?ref=$TCN" -H "Accept: application/vnd.github.raw" > "$NF" || die "cannot read the note at $TCN"
  test "$(h256 "$NF")" = $NX || die "the note on $C, at its last commit $TCN, is not the signed text $NX"; echo "the note on $C, at its last commit $TCN, is the signed text $NX"
  echo "=== ready, reviews, comments, threads and runs"
  RD=$($G api "repos/$R/issues/$N/timeline?per_page=100" --jq "[.[]|select(.event==\"ready_for_review\")|\"\(.actor.login) \(.created_at)\"]|join(\";\")") || die "cannot read the timeline of pull request $N"
  test "$RD" = "$RDY" || die "the timeline does not hold exactly one ready_for_review event, by decivantiq at the time of item 4: $RD"
  CW=$($G api "repos/$R/issues/$N/timeline?per_page=100" --jq "[.[]|select(.event==\"copilot_work_started\")|.created_at]|join(\" \")") || die "cannot read the timeline of pull request $N"
  test -n "$CW" && test "${RDY#decivantiq }" \< "$CW" || die "the ready_for_review event is not before the start of Copilot work: $RD; $CW"
  echo "ready_for_review: $RD, before Copilot work started at $CW (item 4)"
  test "$(revs)" = "$REVS" || die "the reviews are not exactly Copilot review $CPR at the head; send this output to the drafting assistant"
  echo "one review: Copilot $CPR at the head, COMMENTED at 2026-12-01T03:16:37Z"
  test "$(rcs)" = "$RCS" || die "the review comments are not exactly $CIDS of review $CPR on $CPATH; send this output to the drafting assistant"
  echo "one review comment, $CIDS, of review $CPR, on $CPATH"
  test "$(thr)" = "$CIDS" || die "the review threads are not exactly that of $CIDS"; echo "one review thread, that of $CIDS"
  test "$($G api "repos/$R/issues/$N/comments?per_page=100" --jq "[.[]|(.body // \"\") as \$b|select((\$b|startswith(\"$APF\")|not) and (\$b|startswith(\"$NPF\")|not))|select((.user.login==\"github-actions[bot]\" and (\$b|startswith(\"$QM\")) and .id!=$CB)|not)|.id|tostring]|join(\" \")")" = "$ICS" || die "a comment other than $ICS exists; send this output to the drafting assistant"
  test "$($G api repos/$R/issues/comments/$CB --jq "[.user.login,((.body // \"\")|startswith(\"$QM\")|tostring)]|join(\" \")")" = "github-actions[bot] true" || die "comment $CB is not the code-review quote by github-actions"
  echo "comments: $ICS; $CB is the code-review quote by github-actions"
  OTHER=$($G api "repos/$R/actions/runs?head_sha=$H&per_page=100" --jq "[.workflow_runs[]|select(.conclusion!=\"success\" and .conclusion!=\"skipped\" and .conclusion!=\"neutral\")|select((.name==\"code-review\" and .conclusion==\"action_required\" and .actor.login==\"Copilot\" and (((.id|tostring) as \$i|\"$HELD\"|split(\" \")|index(\$i))!=null))|not)|\"\(.id) \(.name) \(.status) \(.conclusion)\"]|join(\"; \")") || die "cannot read the runs on the head"
  test -z "$OTHER" || die "a run on the head has not succeeded, other than the held runs $HELD of item 2: $OTHER; send this output to the drafting assistant"
  for RID in $HELD; do test "$($G api repos/$R/actions/runs/$RID --jq "[.name,.head_sha,.actor.login]|join(\" \")")" = "code-review $H Copilot" || die "run $RID is not a code-review run of Copilot at the head"; done
  echo "every run on the head succeeded but the held code-review runs of item 2; still held: $($G api "repos/$R/actions/runs?head_sha=$H&per_page=100" --jq "[.workflow_runs[]|select(.conclusion==\"action_required\")|.id|tostring]|sort|join(\" \")")"
  echo "=== the note on the Copilot review"
  EXN=$(cids "$NPF") || die "cannot read the comments on pull request $N"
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
  cmp -s "$NF.posted" "$NF.signed" || die "comment $EXN differs from the signed note"
  echo "comment $EXN equals the signed note, line endings normalized"
  for CID in $CIDS; do
    T=$($G api graphql -f query="$Q" --jq ".data.repository.pullRequest.reviewThreads.nodes[]|select(.comments.nodes[0].databaseId==$CID)|[.id,(.isResolved|tostring),.comments.nodes[0].author.login]|@tsv") || die "cannot read the review threads"
    test -n "$T" || die "thread $CID not found"
    case "$(printf "%s" "$T" | cut -f3 | tr A-Z a-z)" in *copilot*) ;; *) die "thread $CID is not Copilot";; esac
    if [ "$(printf "%s" "$T" | cut -f2)" = true ]; then echo "ALREADY RESOLVED $CID"; else
      TID=$(printf "%s" "$T" | cut -f1)
      test "$($G api graphql -f query="mutation{resolveReviewThread(input:{threadId:\"$TID\"}){thread{isResolved}}}" --jq .data.resolveReviewThread.thread.isResolved)" = true || die "could not resolve thread $CID"
      echo "RESOLVED $CID"
    fi
  done
  test "$(unres)" = 0 || die "an open review thread; send this output to the drafting assistant"; echo "NO OPEN REVIEW THREAD"
  echo "=== the code-review gate"
  BUSY=-
  for i in $(seq 1 60); do
    BUSY=$($G api "repos/$R/actions/runs?head_sha=$H&per_page=100" --jq "[.workflow_runs[]|select(.status!=\"completed\")]|length") || BUSY=unread
    [ "$BUSY" = 0 ] && break; echo "waiting: $BUSY runs in progress"; sleep 10
  done
  test "$BUSY" = 0 || die "runs still in progress after ten minutes"
  for RID in $HELD; do
    CO=$($G api repos/$R/actions/runs/$RID --jq .conclusion) || die "cannot read run $RID"
    if [ "$CO" = success ]; then echo "code-review run $RID has already succeeded"; continue; fi
    test "$CO" = action_required || die "code-review run $RID is $CO, neither held nor succeeded; this authorization does not cover the merge (item 7)"
    A0=$($G api repos/$R/actions/runs/$RID --jq .run_attempt) || die "cannot read run $RID"
    $G api -X POST repos/$R/actions/runs/$RID/rerun >/dev/null || die "could not re-run $RID"; echo "RERAN code-review run $RID from attempt $A0 (one at a time)"
    AT=$A0; ST=-
    for i in $(seq 1 90); do sleep 10; AT=$($G api repos/$R/actions/runs/$RID --jq .run_attempt) || AT=$A0; ST=$($G api repos/$R/actions/runs/$RID --jq "[.status,(.conclusion//\"-\")]|@tsv") || ST=-; [ "$AT" -gt "$A0" ] && case "$ST" in completed*) break;; esac; done
    echo "$RID attempt $AT: $ST"; test "$AT" -gt "$A0" && test "$ST" = "$(printf "completed\tsuccess")" || die "re-run $RID did not succeed; this authorization does not cover the merge (item 7)"
  done
  test "$(heldn)" = 0 || die "a run on the head did not succeed"; echo "ALL RUNS ON THE HEAD SUCCEEDED"
  echo "code-review status: $($G api repos/$R/commits/$H/status --jq "[.statuses[]|select(.context==\"code-review\")|\"\(.state) \(.updated_at) \(.description)\"][0]")"
  test "$(crs)" = success || die "the code-review status is not success after the re-runs; this authorization does not cover the merge (item 7)"
  for c in "Verify" "Verify (macOS)" "tui-chaos (ubuntu-24.04)" "tui-chaos (macOS)" "attribution-shape" "validate-code-review" "code-review" "CodeQL" "copilot-pull-request-reviewer"; do
    test "$($G api "repos/$R/commits/$H/check-runs?per_page=100&filter=latest" --jq "[.check_runs[]|select(.name==\"$c\")|.conclusion]|unique|join(\" \")")" = success || die "the check $c of item 2 did not succeed"
  done
  test "$($G api "repos/$R/commits/$H/check-runs?per_page=100&filter=latest" --jq "[.check_runs[]|select(.name|startswith(\"Analyze\"))|.conclusion]|unique|join(\" \")")" = success || die "an Analyze job of item 2 did not succeed"
  echo "the checks item 2 names succeeded: Verify, Verify (macOS), tui-chaos (ubuntu-24.04), tui-chaos (macOS), attribution-shape, validate-code-review, code-review, CodeQL, every Analyze job, copilot-pull-request-reviewer"
  bad=$($G api "repos/$R/commits/$H/check-runs?per_page=100&filter=latest" --jq "[.check_runs[]|select(.app.slug!=\"cursor\")|select(.status!=\"completed\" or (.conclusion!=\"success\" and .conclusion!=\"skipped\" and .conclusion!=\"neutral\"))|.name]|join(\", \")") || die "cannot read the check runs"
  test -z "$bad" || die "a check run is not complete or did not succeed: $bad"; echo "every check run other than the Cursor ones complete; none failed"
  echo "Cursor check runs on the head: $($G api "repos/$R/commits/$H/check-runs?per_page=100&filter=all" --jq "[.check_runs[]|select(.app.slug==\"cursor\")|\"\(.id) \(.name) \(.status) \(.conclusion)\"]|join(\"; \")")"
  mst
  item7 "$EXN"
  echo CHECKS_OK
  echo "=== the authorization comment"
  EX=$(cids "$APF") || die "cannot read the comments on pull request $N"
  if [ -z "$EX" ]; then
    hz " (before the authorization)"
    EX=$($G api repos/$R/issues/$N/comments -F body=@"$F" --jq .id) || die "the authorization may not have been posted; run this command again, it finds a posted authorization"
    echo "POSTED the authorization: comment $EX"
  else
    test "$(echo $EX | wc -w | tr -d " ")" = 1 || die "more than one authorization comment: $EX"
    echo "the authorization is already posted as comment $EX"
  fi
  test "$($G api repos/$R/issues/comments/$EX --jq .user.login)" = decivantiq || die "comment $EX is not by decivantiq"
  $G api repos/$R/issues/comments/$EX --jq .body | perl -0777 -pe "s/\r//g; s/\n+\z//" > "$F.posted" || die "cannot read comment $EX"
  perl -0777 -pe "s/\n+\z//" "$F" > "$F.signed"
  cmp -s "$F.posted" "$F.signed" || die "comment $EX differs from the signed authorization"
  echo "comment $EX equals the signed authorization, line endings normalized"
  echo "=== the merge"
  item7 "$EXN $EX"
  mst
  hz " (before the merge)"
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
M=$($G api repos/$R/pulls/$N --jq .merge_commit_sha) || die "cannot read the merge commit"; test ${#M} = 40 || die "no merge commit"
MS=$($G api repos/$R/compare/$M...main --jq .status) || MS=unread; case "$MS" in identical|ahead) ;; *) die "main does not contain $M; do not rewrite main";; esac
test "$($G api repos/$R/commits/$M --jq "[.parents[].sha]|join(\" \")")" = "$B $H" || die "the parents of $M are not $B then $H; do not rewrite main"; echo "parents: $B then $H"
test "$($G api repos/$R/commits/$M --jq .commit.tree.sha)" = $TREE || die "the tree of $M is not $TREE; do not rewrite main"; echo "tree $TREE"
test "$($G api repos/$R/compare/$B...$M --jq ".files[].filename" | LC_ALL=C sort | shasum -a 256 | cut -c1-64)" = $PSUM && test "$($G api repos/$R/compare/$B...$M --jq "[(.files|length),([.files[]|select(.status==\"added\")]|length),([.files[]|select(.status==\"modified\")]|length)]|map(tostring)|join(\" \")")" = "$NP $NAD $NMO" || die "the paths changed against $B are not the $NP of item 1; do not rewrite main"
echo "changed against $B: exactly the $NP paths of item 1, $NAD added and $NMO modified"
echo "MERGED $N as $M by $($G api repos/$R/pulls/$N --jq .merged_by.login) at $($G api repos/$R/pulls/$N --jq .merged_at); main is $MS with it"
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
echo "RUNS ON MAIN SUCCEEDED at $M; MERGE VERIFIED; paste this whole output to the drafting assistant"
' || echo STOPPED
