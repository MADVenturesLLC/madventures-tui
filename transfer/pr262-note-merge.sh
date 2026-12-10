cd ~ && bash -ec '
set -u
W=0; SN="not posted"; RN=0; RR=0; RS=none; SA="not posted"; SM="not merged"
st() { ST="note: $SN; threads resolved by this run: $RN of 4; held code-review runs re-run: $RR, succeeded: $RS; authorization: $SA; merge: $SM"; }
die() { if [ "$W" = 1 ]; then st; echo "STOP: $1; state: $ST"; else echo "STOP: $1"; fi; exit 1; }
h256() { shasum -a 256 "$1" | cut -c1-64; }
echo "=== pull request 262 (H3): the note on the second Copilot review, then the merge authorization and the merge under DEC-20261201-01 B31, version 1 (bash $BASH_VERSION)"
echo "GitHub writes this command makes, as decivantiq, and no other: (1) the signed note on the review 6270917298 of Copilot posted as one comment; (2) the four review threads of that review (first comments 4865059830, 4865059887, 4865059923, 4865059966) resolved, one GraphQL resolveReviewThread each, with no reply;"
echo "  (3) each of the code-review runs 48427640880, 48427642088, 48427642108, 48427642355, 48427642371 that the review held and that is still held re-run, one REST POST actions/runs/ID/rerun each, one at a time, each awaited; (4) the signed merge authorization posted as one comment; (5) the merge, by merge commit with the head pinned (gh pr merge, else one REST PUT pulls/262/merge)."
echo "  It requests no reviewer, re-runs nothing else, pushes nothing and edits nothing. It can be run again: it finds a posted note, resolved threads, succeeded runs, a posted authorization and a merge."
G="env -u GH_TOKEN -u GITHUB_TOKEN gh"; R=MADVenturesLLC/madventures-tui; N=262; C=claude/awesome-cray-vqrzbt
H=890785108109294fb51302f39e736abdea27eb21; B=af3099e187e8f87b9e751eade18f8641fd5ffd3c; TREE=12b57ae63b707582a7ea75ae7819f9e01fafee80; H1=65883f2f137efc7eff2ea47bc0cee27975216d80
BX=37825a2628edb1e07f69d022d2c0860079f70de8cebd0373a8200766d5c2d7da; PSUM=e2c90a0075ea3325bcad4c999a2b721b67cb0f28c136946c5175ee967720dd19; NC=15; NP=32; NAD=24; NMO=8
X=947ab5ef6148dc96b8f964c130ea9659ba0f069d8ee4d385ef5c8b95104d97e3; NX=a3c3bd247ae421a86589b9da7b6a3888d5e27e2079a2aa606bfbe235bcb22035
AF=transfer/pr262-merge-authorization.md; NFN=transfer/pr262-copilot-note-3.md
V1=7335707659; XV1=c7e9649c421b0fe34b9d675779538968d7716146a301c57e69f99c76cb0bb6e3; V2=7568636476; XV2=6782080dd569e731ad54c4bd3d8d0b4dcdff355b12492c57c04f867d5613c5da
RX=774b8dd221d3c55a999ee0c95708ae1bbb0dc977c50314286a5b0f0dbdc27631; N2=7498689011; XN2=8cc8311d8dfd736a6479403b8eb52eb58270cf7adc4bc1ecefde0a6f1bb6b5ea
CB=7333000444; ICS="7333000444 7335707659 7498689011 7568636476"
RDY="decivantiq 2026-12-02T05:16:32Z;decivantiq 2026-12-09T23:04:57Z"; CVD="decivantiq 2026-12-07T22:52:48Z"; CWX="2026-12-02T05:17:03Z 2026-12-09T23:05:36Z"
CP1=6145199039; CPR=6270917298; OLD="4765109171 4765109238 4765109315 4765109352"; CIDS="4865059830 4865059887 4865059923 4865059966"; ALLT="$OLD $CIDS"
HELD="48427640880 48427642088 48427642108 48427642355 48427642371"
REVS="$CP1 copilot-pull-request-reviewer[bot] $H1 COMMENTED 2026-12-02T05:21:20Z;$CPR copilot-pull-request-reviewer[bot] $H COMMENTED 2026-12-09T23:09:20Z"
P1=apps/madbridge/src/tui/live/composition.ts; P2=packages/supervisor/src/build.ts
RCS="4765109171 $CP1 true $P1;4765109238 $CP1 true $P1;4765109315 $CP1 true $P2;4765109352 $CP1 true $P2;4865059830 $CPR true $P1;4865059887 $CPR true $P2;4865059923 $CPR true $P2;4865059966 $CPR true $P2"
QM="<!-- os-bridge:code-review quote -->"; NPF="FOUNDER NOTE ON THE SECOND COPILOT REVIEW"; APF="MERGE AUTHORIZATION"
D=$(mktemp -d) || die "cannot make a temporary folder"; trap "rm -rf \"$D\"" EXIT; F=$D/pr262-merge-authorization.md; NF=$D/pr262-copilot-note-3.md
Q="{repository(owner:\"MADVenturesLLC\",name:\"madventures-tui\"){pullRequest(number:262){reviewThreads(first:50){nodes{id isResolved comments(first:1){nodes{databaseId author{login}}}}}}}}"
UNRES="[.data.repository.pullRequest.reviewThreads.nodes[]|select(.isResolved==false)]"
PN="[.workflow_runs[]|.name]|unique|map(select(.==\"Attribution Shape Check\" or .==\"Code Quality: Push on main\" or .==\"Push on main\"))|length"
nrm() { perl -0777 -pe "s/\r//g; s/\s+\z//"; }
bodyx() { $G api repos/$R/pulls/$N --jq .body | nrm | shasum -a 256 | cut -c1-64; }
cbx() { $G api repos/$R/issues/comments/$1 --jq .body | nrm | shasum -a 256 | cut -c1-64; }
revs() { $G api "repos/$R/pulls/$N/reviews?per_page=100" --jq "[.[]|[.id,.user.login,.commit_id,.state,.submitted_at]|map(tostring)|join(\" \")]|join(\";\")"; }
rcs() { $G api "repos/$R/pulls/$N/comments?per_page=100" --jq "[.[]|[.id,.pull_request_review_id,(.user.login|ascii_downcase|contains(\"copilot\")),.path]|map(tostring)|join(\" \")]|join(\";\")"; }
thr() { $G api graphql -f query="$Q" --jq "[.data.repository.pullRequest.reviewThreads.nodes[]|.comments.nodes[0].databaseId|tostring]|sort|join(\" \")"; }
unres() { $G api graphql -f query="$Q" --jq "$UNRES|length"; }
unl() { $G api graphql -f query="$Q" --jq "$UNRES|map(.comments.nodes[0].databaseId|tostring)|sort|join(\" \")"; }
heldn() { $G api "repos/$R/actions/runs?head_sha=$H&per_page=100" --jq "[.workflow_runs[]|select(.conclusion!=\"success\" and .conclusion!=\"skipped\" and .conclusion!=\"neutral\")]|length"; }
crs() { $G api repos/$R/commits/$H/status --jq "[.statuses[]|select(.context==\"code-review\")|.state][0]"; }
cids() { $G api "repos/$R/issues/$N/comments?per_page=100" --jq "[.[]|(.body // \"\") as \$b|select(\$b|startswith(\"$1\"))|.id|tostring]|join(\" \")"; }
newc() { $G api "repos/$R/issues/$N/comments?per_page=100" --jq "[.[]|(.body // \"\") as \$b|select((.id|tostring) as \$i|(\"$ICS $1\"|split(\" \")|index(\$i))|not)|select((.user.login!=\"github-actions[bot]\") or (\$b|startswith(\"$QM\")|not))|.id|tostring]|join(\" \")"; }
HNM="her"; HNM="${HNM}mes"; HP="[${HNM:0:1}]${HNM:1}"
hz() { NBG=$(ps -axo command= | grep -i -e "$HP" | grep -v -e chrome-devtools-mcp | wc -l | tr -d " ")
  echo "processes naming $HNM, counts only: $NBG$1"; test "$NBG" = 0 || die "stop $HNM first: $NBG processes name it, and this command uses the decivantiq login (DEC-20261129-01 B14; DEC-20261201-01 Addendum 1 B9)"; }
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
  test "$(bodyx)" = $BX || die "the description is no longer $BX; this authorization does not cover the merge (item 7)"
  test "$(revs)" = "$REVS" || die "a review appeared that this authorization does not name (item 7); send this output to the drafting assistant"
  test "$(rcs)" = "$RCS" || die "a review comment appeared that this authorization does not name (item 7); send this output to the drafting assistant"
  test "$(thr)" = "$ALLT" && test "$(unres)" = 0 || die "a review thread appeared or is open (item 7); send this output to the drafting assistant"
  HN=$(heldn) || die "cannot read the runs on the head"; test "$HN" = 0 || die "a run on the head is held or did not succeed (item 7)"
  test "$(crs)" = success || die "the code-review status is not success (item 7)"
  NEWC=$(newc "$1") || die "cannot read the comments on pull request $N"
  test -z "$NEWC" || die "a comment the authorization does not name appeared ($NEWC); nothing was merged; send this output to the drafting assistant"
  echo "item 7: open and ready at $H; main $B; description $BX; reviews $CP1 and $CPR, their eight comments and threads resolved; no held run; code-review success; comments $ICS $1 and any code-review quote by github-actions"; }
test -z "${CLAUDECODE:-}" || die "run this in a plain terminal, not inside an agent session"
hz ""
case "$X$NX" in *[!0-9a-f]*) die "a SHA-256 of the signed texts in this command is not set";; esac
test ${#X} = 64 && test ${#NX} = 64 || die "a SHA-256 of the signed texts in this command is not set"
test "$(uname -s)" = Darwin || die "run this on the MacBook"
for t in perl shasum seq gh; do command -v $t >/dev/null || die "$t not found"; done
test "$($G api user --jq .login)" = decivantiq || die "gh login is not decivantiq"
if [ "$($G api repos/$R/pulls/$N --jq .merged)" = true ]; then
  W=1; SN="as before this run"; SA="as before this run"; SM="merged before this run"
  echo "PULL REQUEST $N IS ALREADY MERGED; checking the merge only"
else
  echo "=== what the authorization rests on"
  test "$($G api repos/$R/pulls/$N --jq "[.state,(.draft|tostring),.head.sha,.base.ref,.user.login]|join(\" \")")" = "open false $H main decivantiq" || die "pull request $N is not open and ready at $H against main, by decivantiq"
  echo "pull request $N is open and ready at $H against main, by decivantiq"
  test "$($G api repos/$R/commits/main --jq .sha)" = $B || die "main has moved from $B"; echo "main is still $B"
  test "$(bodyx)" = $BX || die "the description is not $BX as GitHub stores it, carriage returns and trailing whitespace removed"; echo "description $BX, as GitHub stores it, carriage returns and trailing whitespace removed"
  test "$($G api repos/$R/compare/$B...$H --jq ".files[].filename" | LC_ALL=C sort | shasum -a 256 | cut -c1-64)" = $PSUM && test "$($G api repos/$R/compare/$B...$H --jq "[.ahead_by,.behind_by,(.files|length),([.files[]|select(.status==\"added\")]|length),([.files[]|select(.status==\"modified\")]|length)]|map(tostring)|join(\" \")")" = "$NC 0 $NP $NAD $NMO" || die "the head is not $NC commits on $B changing the $NP paths of item 1, $NAD added and $NMO modified"
  echo "$NC commits on $B; the $NP changed paths of item 1, $NAD added and $NMO modified"
  test "$($G api repos/$R/commits/$H --jq .commit.tree.sha)" = $TREE || die "the tree of the head is not $TREE"; echo "tree of the head $TREE"
  TCA=$($G api "repos/$R/commits?sha=$C&path=$AF&per_page=1" --jq ".[0].sha") || die "cannot read the history of $C"
  test ${#TCA} = 40 || die "$AF is not on $C"
  $G api "repos/$R/contents/$AF?ref=$TCA" -H "Accept: application/vnd.github.raw" > "$F" || die "cannot read the authorization at $TCA"
  test "$(h256 "$F")" = $X || die "the authorization on $C, at its last commit $TCA, is not the signed text $X"; echo "the authorization on $C, at its last commit $TCA, is the signed text $X"
  TCN=$($G api "repos/$R/commits?sha=$C&path=$NFN&per_page=1" --jq ".[0].sha") || die "cannot read the history of $C"
  test ${#TCN} = 40 || die "$NFN is not on $C"
  $G api "repos/$R/contents/$NFN?ref=$TCN" -H "Accept: application/vnd.github.raw" > "$NF" || die "cannot read the note at $TCN"
  test "$(h256 "$NF")" = $NX || die "the note on $C, at its last commit $TCN, is not the signed text $NX"; echo "the note on $C, at its last commit $TCN, is the signed text $NX"
  EXN0=$(cids "$NPF") || die "cannot read the comments on pull request $N"; EXA0=$(cids "$APF") || die "cannot read the comments on pull request $N"
  if [ -n "$EXN0$EXA0" ]; then W=1; test -z "$EXN0" || SN="found as comment $EXN0"; test -z "$EXA0" || SA="found as comment $EXA0"; echo "from an earlier run: note ${EXN0:-not posted}, authorization ${EXA0:-not posted}"; fi
  echo "=== verdicts, ready, reviews, comments, threads and runs"
  test "$($G api repos/$R/issues/comments/$V2 --jq "[.user.login,((.body // \"\")|contains(\"Head reviewed: $H\")|tostring),((.body // \"\")|contains(\"Verdict: PASS; 22 of items 1 to 22 PASS, 0 FAIL, 0 INCONCLUSIVE; 3 findings: 0 SUBSTANTIVE, 3 ADVISORY and 0 NOT COUNTING\")|tostring),((.body // \"\")|contains(\"Report SHA-256: $RX \")|tostring),(.created_at==.updated_at|tostring)]|join(\" \")")" = "decivantiq true true true true" || die "comment $V2 is not the posted PASS at $H of report $RX, unedited"
  test "$(cbx $V2)" = $XV2 || die "comment $V2 is not as posted, $XV2"
  echo "the posted PASS at $H: comment $V2, report $RX, unedited, $XV2"
  test "$($G api repos/$R/issues/comments/$V1 --jq "[.user.login,((.body // \"\")|contains(\"Head reviewed: $H1\")|tostring),(.created_at==.updated_at|tostring)]|join(\" \")")" = "decivantiq true true" && test "$(cbx $V1)" = $XV1 || die "comment $V1 is not the posted PASS at $H1, unedited, $XV1"
  echo "the posted PASS at $H1: comment $V1, unedited, $XV1"
  test "$($G api repos/$R/issues/comments/$N2 --jq .user.login)" = decivantiq && test "$(cbx $N2)" = $XN2 || die "comment $N2 is not your note on the first review of Copilot as posted, $XN2"
  echo "comment $N2 is your note on the first review of Copilot, $XN2"
  RD=$($G api "repos/$R/issues/$N/timeline?per_page=100" --jq "[.[]|select(.event==\"ready_for_review\")|\"\(.actor.login) \(.created_at)\"]|join(\";\")") || die "cannot read the timeline of pull request $N"
  test "$RD" = "$RDY" || die "the timeline does not hold exactly the two ready_for_review events of item 6, by decivantiq: $RD"
  CV=$($G api "repos/$R/issues/$N/timeline?per_page=100" --jq "[.[]|select(.event==\"convert_to_draft\")|\"\(.actor.login) \(.created_at)\"]|join(\";\")") || die "cannot read the timeline of pull request $N"
  test "$CV" = "$CVD" || die "the timeline does not hold exactly the one convert_to_draft event of item 6: $CV"
  CW=$($G api "repos/$R/issues/$N/timeline?per_page=100" --jq "[.[]|select(.event==\"copilot_work_started\")|.created_at]|join(\" \")") || die "cannot read the timeline of pull request $N"
  test "$CW" = "$CWX" || die "the timeline does not hold exactly the two starts of Copilot work of item 6: $CW"
  echo "ready_for_review: $RD; convert_to_draft: $CV; Copilot work started: $CW (item 6)"
  test "$(revs)" = "$REVS" || die "the reviews are not exactly Copilot reviews $CP1 at $H1 and $CPR at the head; send this output to the drafting assistant"
  echo "two reviews: Copilot $CP1 at $H1, COMMENTED at 2026-12-02T05:21:20Z; Copilot $CPR at the head, COMMENTED at 2026-12-09T23:09:20Z"
  test "$(rcs)" = "$RCS" || die "the review comments are not exactly the eight of item 5, with no reply; send this output to the drafting assistant"
  echo "eight review comments: $OLD of review $CP1 and $CIDS of review $CPR; no reply"
  test "$(thr)" = "$ALLT" || die "the review threads are not exactly the eight of item 5"; echo "eight review threads, those of $ALLT"
  UL=$(unl) || die "cannot read the review threads"
  for CID in $UL; do case " $CIDS " in *" $CID "*) ;; *) die "the thread of $CID, which this command does not resolve, is open; send this output to the drafting assistant";; esac; done
  echo "open review threads: ${UL:-none}; those of $OLD are resolved"
  test "$($G api "repos/$R/issues/$N/comments?per_page=100" --jq "[.[]|(.body // \"\") as \$b|select((\$b|startswith(\"$APF\")|not) and (\$b|startswith(\"$NPF\")|not))|select((.user.login==\"github-actions[bot]\" and (\$b|startswith(\"$QM\")) and .id!=$CB)|not)|.id|tostring]|join(\" \")")" = "$ICS" || die "a comment other than $ICS exists; send this output to the drafting assistant"
  test "$($G api repos/$R/issues/comments/$CB --jq "[.user.login,((.body // \"\")|startswith(\"$QM\")|tostring)]|join(\" \")")" = "github-actions[bot] true" || die "comment $CB is not the code-review quote by github-actions"
  echo "comments: $ICS; $CB is the code-review quote by github-actions"
  OTHER=$($G api "repos/$R/actions/runs?head_sha=$H&per_page=100" --jq "[.workflow_runs[]|select(.conclusion!=\"success\" and .conclusion!=\"skipped\" and .conclusion!=\"neutral\")|select((.name==\"code-review\" and .conclusion==\"action_required\" and .actor.login==\"Copilot\" and (((.id|tostring) as \$i|\"$HELD\"|split(\" \")|index(\$i))!=null))|not)|\"\(.id) \(.name) \(.status) \(.conclusion)\"]|join(\"; \")") || die "cannot read the runs on the head"
  test -z "$OTHER" || die "a run on the head has not succeeded, other than the held runs $HELD of item 3: $OTHER; send this output to the drafting assistant"
  for RID in $HELD; do test "$($G api repos/$R/actions/runs/$RID --jq "[.name,.head_sha,.actor.login]|join(\" \")")" = "code-review $H Copilot" || die "run $RID is not a code-review run of Copilot at the head"; done
  echo "every run on the head succeeded but the held code-review runs of item 3; still held: $($G api "repos/$R/actions/runs?head_sha=$H&per_page=100" --jq "[.workflow_runs[]|select(.conclusion==\"action_required\")|.id|tostring]|sort|join(\" \")")"
  echo "=== the note on the second Copilot review"
  EXN=$(cids "$NPF") || die "cannot read the comments on pull request $N"
  if [ -z "$EXN" ]; then
    hz " (before the note)"
    W=1; SN="post requested"
    EXN=$($G api repos/$R/issues/$N/comments -F body=@"$NF" --jq .id) || die "the note may not have been posted; run this command again, it finds a posted note"
    SN="posted as comment $EXN"; echo "POSTED the note: comment $EXN"
  else
    W=1; SN="found as comment $EXN"
    test "$(echo $EXN | wc -w | tr -d " ")" = 1 || die "more than one note comment: $EXN"
    echo "the note is already posted as comment $EXN"
  fi
  test "$($G api repos/$R/issues/comments/$EXN --jq .user.login)" = decivantiq || die "comment $EXN is not by decivantiq"
  $G api repos/$R/issues/comments/$EXN --jq .body | perl -0777 -pe "s/\r//g; s/\n+\z//" > "$NF.posted" || die "cannot read comment $EXN"
  perl -0777 -pe "s/\n+\z//" "$NF" > "$NF.signed"
  cmp -s "$NF.posted" "$NF.signed" || die "comment $EXN differs from the signed note"
  echo "comment $EXN equals the signed note, line endings normalized"
  EXA=$(cids "$APF") || die "cannot read the comments on pull request $N"; test -z "$EXA" || SA="found as comment $EXA"
  NEWC=$(newc "$EXN $EXA") || die "cannot read the comments on pull request $N"
  test -z "$NEWC" || die "a comment the authorization does not name appeared ($NEWC); nothing further was done; send this output to the drafting assistant"
  for CID in $CIDS; do
    T=$($G api graphql -f query="$Q" --jq ".data.repository.pullRequest.reviewThreads.nodes[]|select(.comments.nodes[0].databaseId==$CID)|[.id,(.isResolved|tostring),.comments.nodes[0].author.login]|@tsv") || die "cannot read the review threads"
    test -n "$T" || die "thread $CID not found"
    case "$(printf "%s" "$T" | cut -f3 | tr A-Z a-z)" in *copilot*) ;; *) die "thread $CID is not Copilot";; esac
    if [ "$(printf "%s" "$T" | cut -f2)" = true ]; then echo "ALREADY RESOLVED $CID"; else
      TID=$(printf "%s" "$T" | cut -f1)
      test "$($G api graphql -f query="mutation{resolveReviewThread(input:{threadId:\"$TID\"}){thread{isResolved}}}" --jq .data.resolveReviewThread.thread.isResolved)" = true || die "could not resolve thread $CID"
      RN=$((RN+1)); echo "RESOLVED $CID"
    fi
  done
  test "$(unres)" = 0 || die "an open review thread; send this output to the drafting assistant"; echo "NO OPEN REVIEW THREAD"
  test "$(rcs)" = "$RCS" || die "the review comments are no longer the eight of item 5 with no reply; send this output to the drafting assistant"
  echo "=== the code-review gate"
  BUSY=-
  for i in $(seq 1 60); do
    BUSY=$($G api "repos/$R/actions/runs?head_sha=$H&per_page=100" --jq "[.workflow_runs[]|select(.status!=\"completed\")]|length") || BUSY=unread
    [ "$BUSY" = 0 ] && break; echo "waiting: $BUSY runs in progress"; sleep 10
  done
  test "$BUSY" = 0 || die "runs still in progress after ten minutes"
  for RID in $HELD; do
    CO=$($G api repos/$R/actions/runs/$RID --jq .conclusion) || die "cannot read run $RID"
    if [ "$CO" = success ]; then echo "code-review run $RID has already succeeded"; RS=$(echo ${RS#none} $RID); continue; fi
    test "$CO" = action_required || die "code-review run $RID is $CO, neither held nor succeeded; this authorization does not cover the merge (item 7)"
    A0=$($G api repos/$R/actions/runs/$RID --jq .run_attempt) || die "cannot read run $RID"
    $G api -X POST repos/$R/actions/runs/$RID/rerun >/dev/null || die "could not re-run $RID"; RR=$((RR+1)); echo "RERAN code-review run $RID from attempt $A0 (one at a time)"
    AT=$A0; RST=-
    for i in $(seq 1 120); do sleep 10; AT=$($G api repos/$R/actions/runs/$RID --jq .run_attempt) || AT=$A0; RST=$($G api repos/$R/actions/runs/$RID --jq "[.status,(.conclusion//\"-\")]|@tsv") || RST=-; [ "$AT" -gt "$A0" ] && case "$RST" in completed*) break;; esac; done
    echo "$RID attempt $AT: $RST"; test "$AT" -gt "$A0" && test "$RST" = "$(printf "completed\tsuccess")" || die "re-run $RID did not succeed; this authorization does not cover the merge (item 7)"
    RS=$(echo ${RS#none} $RID)
  done
  test "$(heldn)" = 0 || die "a run on the head did not succeed"; echo "ALL RUNS ON THE HEAD SUCCEEDED"
  echo "code-review status: $($G api repos/$R/commits/$H/status --jq "[.statuses[]|select(.context==\"code-review\")|\"\(.state) \(.updated_at) \(.description)\"][0]")"
  test "$(crs)" = success || die "the code-review status is not success after the re-runs; this authorization does not cover the merge (item 7)"
  for c in "Verify" "Verify (macOS)" "tui-chaos (ubuntu-24.04)" "tui-chaos (macOS)" "attribution-shape" "validate-code-review" "code-review" "CodeQL" "copilot-pull-request-reviewer"; do
    test "$($G api "repos/$R/commits/$H/check-runs?per_page=100&filter=latest" --jq "[.check_runs[]|select(.name==\"$c\")|.conclusion]|unique|join(\" \")")" = success || die "the check $c of item 3 did not succeed"
  done
  test "$($G api "repos/$R/commits/$H/check-runs?per_page=100&filter=latest" --jq "[.check_runs[]|select(.name|startswith(\"Analyze\"))|.conclusion]|unique|join(\" \")")" = success || die "an Analyze job of item 3 did not succeed"
  echo "the checks item 3 names succeeded: Verify, Verify (macOS), tui-chaos (ubuntu-24.04), tui-chaos (macOS), attribution-shape, validate-code-review, code-review, CodeQL, every Analyze job, copilot-pull-request-reviewer"
  bad=$($G api "repos/$R/commits/$H/check-runs?per_page=100&filter=latest" --jq "[.check_runs[]|select(.app.slug!=\"cursor\")|select(.status!=\"completed\" or (.conclusion!=\"success\" and .conclusion!=\"skipped\" and .conclusion!=\"neutral\"))|.name]|join(\", \")") || die "cannot read the check runs"
  test -z "$bad" || die "a check run is not complete or did not succeed: $bad"; echo "every check run other than the Cursor ones complete; none failed"
  echo "Cursor check runs on the head: $($G api "repos/$R/commits/$H/check-runs?per_page=100&filter=all" --jq "[.check_runs[]|select(.app.slug==\"cursor\")|\"\(.id) \(.name) \(.status) \(.conclusion)\"]|join(\"; \")")"
  mst
  item7 "$(echo $EXN $EXA)"
  echo CHECKS_OK
  echo "=== the authorization comment"
  EX=$(cids "$APF") || die "cannot read the comments on pull request $N"
  if [ -z "$EX" ]; then
    hz " (before the authorization)"
    SA="post requested"
    EX=$($G api repos/$R/issues/$N/comments -F body=@"$F" --jq .id) || die "the authorization may not have been posted; run this command again, it finds a posted authorization"
    SA="posted as comment $EX"; echo "POSTED the authorization: comment $EX"
  else
    SA="found as comment $EX"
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
SM="merged as $M and verified"; st; echo "state: $ST"
echo "RUNS ON MAIN SUCCEEDED at $M; MERGE VERIFIED; paste this whole output to the drafting assistant"
' || echo STOPPED
