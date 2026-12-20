[[ -n "${BASH_VERSION:-}" && $- == *p* ]] || { echo "STOP: start this file with /bin/bash -p and its path, so that bash reads no start-up file and takes no inherited function; nothing was done"; exit 1; }
set -u; set -o pipefail; umask 077
W=0; OUT="UNMERGED"; PS="not attempted"; MG="not attempted"; LO=""
# DL is the limit in force, as a value of SECONDS, and DLN its name; both are empty when none is in force. GX, when set, is the time limit of the next call in place of GLM. LSD, when set, is the latest moment at which gh may be launched for the next call, in seconds of the clock since 1970.
DL=""; DLN=""; GX=""; LSD=""
# Three outcomes, and every stop names one. UNMERGED: no merge call was made, or one was made and failed and the pull request then read open and not merged twice, thirty seconds apart. MERGED: the pull request read merged. UNCERTAIN: a merge call was made and what followed could not be read, or did not agree.
die() { local x=$1; if test -n "$DL" && test "$SECONDS" -ge "$DL"; then x="$x; $DLN had passed when this stop was reached: past it no call to GitHub is started, and a call under way is ended at it"; fi; if test "$W" = 0; then echo "STOP: $x. OUTCOME: $OUT. Nothing was changed on GitHub by this command: it made no posting and no merge call. The restoration of the tool is owed now."; else echo "STOP: $x. OUTCOME: $OUT. The posting: $PS. The merge: $MG. The latest state of pull request $N that this command read, which may no longer hold: ${LO:-none since the posting}. The restoration of the tool is owed now, whatever this line says. Do not start this command again, and do not merge by any other means, without the Founder's decision. Never rewrite main. Send this whole output to the drafting assistant."; fi; exit 1; }
echo "=== pull request 268, the filing of DEC-20261216-02: the merge authorization and the merge, under C1 of DEC-20261216-02 and B5 of DEC-20261015-05: version 4 (bash $BASH_VERSION, flags $-); it shows no value of any variable of the environment"
echo "The two GitHub writes this command makes, as decivantiq, each once and with no retry: (1) the signed merge authorization posted as one comment on pull request 268; (2) the merge of pull request 268, by merge commit, with the head pinned and no message supplied. Between them it waits for GitHub to report the merge state clean, and merges on no other state. A first limit of fifteen minutes runs from the start of the posting call and holds the posting, the reading back, every pause and every read before the merge: no call to GitHub is started at or past it, a call under way is ended at it, an answer that comes at or past it is not accepted, and the merge call is started only while at least five seconds of it remain. That latest start is carried, as a time of the clock, into the very step that launches gh for the merge call: if it has passed when gh is about to be launched, gh is not launched and no merge request is made. The answer to the merge call is awaited on a clock of its own, sixty seconds at most. After the merge it checks the merge commit at once. A second limit of fifteen minutes then holds the verification of the runs of the push to main at that commit. The three last reads each have their own limit of sixty seconds, and all three must pass. Every time GitHub gives for the comment, for the merge and for a run must be a genuine date and time written as in 2026-12-20T10:05:00Z, and the three must stand in order. A call that stalls ends and reads as a failure: status 124 is a call ended at its time limit, status 123 a call not started because the limit had passed. It requests no reviewer, re-runs nothing, edits nothing, pushes nothing, deletes nothing and changes nothing on pull request 264. It can be started once: a second start finds the comment of the first and stops before any write."
GHB=/opt/homebrew/bin/gh; GS=ed90a65dee67b3fd2e0dee748c533f37bce8be7c7aa9680d4176b51a128d410d
R=MADVenturesLLC/madventures-tui; N=268; ME=decivantiq; AU=daley40-lab; BR=docs/dec-20261216-02-filing
H=7c23a453d6125f55c6cb8e280198f6dd533b999f; B=def63a49c6fa25e0df9dea524a35238ff25f4296
AP=docs/decisions/DEC-20261216-02-host-reestablishment.md; AX=02d2278bfda6ecc17dcc644cb96d330cb6b1a16870ffd797889fab8ad166f2d8
TI="docs: file DEC-20261216-02 (Stage 1 of the host re-establishment)"
# The corrected description: its SHA-256 as gh api --jq .body prints it, which is the body and then one newline, and its length as GitHub holds it.
BP=76905ad20c3a37096fc2c65d62d59e33ac2c08a579a74bdb33cec1ac51621ab2; BL=16124
TREE=80c468d54bcc0f9c4c359be484a9f2fc83a81f84; BLOB=b303cb46f65b90e7c4b2cb731bb3efdca88b2237
# The signed authorization: its SHA-256, the branch and the path it is read from, and the one number it may name after a number sign.
# TSP is the SHA-256 that gh api --jq .body prints for a comment holding the signed bytes exactly, which is those bytes and one more newline; TLN is their number, all ASCII.
TSP=f77f0fd50303e30061bb83dec40a2269dfa3f0d2fa84b08e7c1c173f427f280c; TLN=23327
TS=5a940f6f1dce71433473568eb55ffff2d59472dfab997c6e838b3034e41712b0; TB=claude/awesome-cray-vqrzbt; TF=transfer/pr268-merge-authorization.md; APF="MERGE AUTHORIZATION: MADVenturesLLC/madventures-tui"
CB=7856540528; QM="<!-- os-bridge:code-review quote -->"; RDT=2026-12-19T14:01:28Z; RQT=2026-12-19T14:01:29Z
# The whole timeline as item 4 of the authorization leaves it: the commit, the code-review quote, the one ready event and the request of the owners team. Each event is written as kind, account, time and what it concerns.
TL0="committed:-:-:$H | commented:github-actions[bot]:2026-12-18T23:43:00Z:$CB | ready_for_review:$ME:$RDT:- | review_requested:$ME:$RQT:owners"
TLQ="[.[]|\"\(.event):\(if .event == \"committed\" then \"-\" else (.actor.login // .user.login // \"-\") end):\(.created_at // \"-\"):\(if .event == \"commented\" then (.id|tostring) elif .event == \"committed\" then .sha else (.requested_team.slug // .requested_reviewer.login // \"-\") end)\"]|\"\(length)|\" + join(\" | \")"
N4=264; H4=cefbef52bdc17b7b10d2292dbf88ae91d7a8922d; A4=decivantiq; B4R=build/3b-m6-r1
REQ="Verify;Verify (macOS);code-review"
RUNS="50411583961 50411584252 50411587526 50411587542 50411587572 50411588008 50433753265"
CK="Analyze (actions):155539100807:completed:success;Analyze (javascript-typescript):155539100408:completed:success;Analyze (javascript-typescript):155539100463:completed:success;Analyze (python):155539100778:completed:success;CodeQL:155539347633:completed:success;Verify (macOS):155539105716:completed:success;Verify:155539105453:completed:success;attribution-shape:155539104656:completed:success;attribution-shape:155613266252:completed:success;code-review:155542036522:completed:success;fork-pr-notice:155539109425:completed:skipped;tui-chaos (macOS):155539104986:completed:success;tui-chaos (ubuntu-24.04):155539105281:completed:success;validate-code-review:155539107026:completed:success"
CRA="repos/$R/commits/$H/check-runs?per_page=100&filter=all"; CRL="repos/$R/commits/$H/check-runs?per_page=100&filter=latest"
# The limits, in seconds. D1 is the first limit, from the start of the posting call: it holds the posting, the reading back, every pause and every read before the merge. SM is how much of D1 must remain when the merge call is started. MW is the most the answer to the merge call is awaited, on a clock of its own. D2 is the second limit, for the verification of the runs on main, from the end of the check of the merge commit. P0 is the pause before the first read of the merge state; IV the pause between reads; GLM the most any other call to GitHub may take; RW the pause between the two reads after the merge call.
D1=900; D2=900; P0=30; IV=15; GLM=60; RW=30; MW=60; SM=5
# finding 5: the three runs of the push to main, each as name, path and event
MRX="[\"Attribution Shape Check|.github/workflows/attribution-shape.yml|push\",\"Push on main|dynamic/github-code-scanning/codeql|dynamic\",\"Code Quality: Push on main|dynamic/github-code-quality/codeql|dynamic\"]"
# gh, started under a time limit: GLM seconds, or GX when it is set, and never more than what is left of the limit in force; when nothing is left the call is not started and reads as status 123. The ten variables are removed as before, with seven that would steer perl. perl starts gh, takes what gh prints through a pipe of its own, and passes it on only when gh has ended inside the limit. When the time runs out it ends gh and returns at once with status 124 and passes nothing on, whatever gh had printed and whatever other process still holds that pipe. It watches the clock itself and uses no alarm signal; it counts in whole seconds, so the limit holds to within a second. The 1 given to waitpid asks it not to wait. A gh ended by any other signal reads as 128 and the number of the signal. When LSD is set, the last thing done before gh is launched is to look at the clock: if the moment LSD has come, gh is not launched, the words NOT-STARTED are passed on in place of an answer, and the status is 122. The limit and LSD must each be written in digits alone, or nothing is launched and the status is 125. perl knows that gh was launched by a second pipe that closes at the launch; the time limit of the call counts from then.
g() { local l=${GX:-$GLM} r; if test -n "$DL"; then r=$((DL - SECONDS)); test "$r" -gt 0 || return 123; test "$r" -ge "$l" || l=$r; fi; /usr/bin/env -u GH_TOKEN -u GITHUB_TOKEN -u GH_ENTERPRISE_TOKEN -u GITHUB_ENTERPRISE_TOKEN -u GH_HOST -u GH_REPO -u GH_DEBUG -u DEBUG -u GH_FORCE_TTY -u CLICOLOR_FORCE -u PERL5OPT -u PERL5LIB -u PERLLIB -u PERL5DB -u PERLIO -u PERL_UNICODE -u PERL_SIGNALS /usr/bin/perl -e 'my $t = shift @ARGV; my $sd = shift @ARGV; exit 125 unless $t =~ /\A[0-9]+\z/ and $sd =~ /\A[0-9]+\z/; pipe(my $r, my $w) or exit 125; pipe(my $sr, my $sw) or exit 125; my $p = fork; exit 125 unless defined $p; if (!$p) { close $r; close $sr; open(STDOUT, ">&", $w) or exit 126; close $w; if ($sd > 0 && time >= $sd) { syswrite($sw, "L"); exit 122 } exec { $ARGV[0] } @ARGV; exit 127 } close $w; close $sw; my $m = ""; my $k; do { $k = sysread($sr, $m, 1) } until defined $k or !$!{EINTR}; close $sr; if ($m eq "L") { waitpid($p, 0); syswrite(STDOUT, "NOT-STARTED\n"); exit 122 } my $end = time + $t; my $o = ""; my $in = ""; vec($in, fileno($r), 1) = 1; while (1) { my $l = $end - time; if ($l <= 0) { kill "KILL", $p; exit 124 } my $n = select(my $x = $in, undef, undef, $l); next unless $n > 0; my $k = sysread($r, my $b, 65536); next unless defined $k; last unless $k; $o .= $b } while (waitpid($p, 1) == 0) { if (time >= $end) { kill "KILL", $p; exit 124 } select(undef, undef, undef, 0.05) } my $s = $?; exit(128 + ($s & 127)) if $s & 127; my $f = 0; while ($f < length $o) { my $n = syswrite(STDOUT, $o, length($o) - $f, $f); exit 125 unless defined $n; $f += $n } exit($s >> 8)' "$l" "${LSD:-0}" "$GHB" "$@"; }
sha() { local x; x=$(/usr/bin/env -i /usr/bin/shasum -a 256) || return 1; echo "${x%% *}"; }
# tsn succeeds only when its argument is a genuine date and time written exactly as YYYY-MM-DDTHH:MM:SSZ: twenty characters, digits where digits belong, a month from 01 to 12, a day that month has in that year, an hour to 23, a minute and a second to 59. It then leaves in TN the fourteen digits, a number that orders two such times as the calendar does. The lists of digits are written out, so that no locale decides what a digit is.
tsn() { local s=$1 y m d h n c x
  test "${#s}" = 20 || return 1
  test "${s:4:1}${s:7:1}${s:10:1}${s:13:1}${s:16:1}${s:19:1}" = "--T::Z" || return 1
  x=${s:0:4}${s:5:2}${s:8:2}${s:11:2}${s:14:2}${s:17:2}
  test "${#x}" = 14 || return 1
  case "$x" in *[!0123456789]*) return 1;; esac
  y=$((10#${s:0:4})); m=$((10#${s:5:2})); d=$((10#${s:8:2})); h=$((10#${s:11:2})); n=$((10#${s:14:2})); c=$((10#${s:17:2}))
  test "$y" -ge 1 && test "$m" -ge 1 && test "$m" -le 12 && test "$d" -ge 1 && test "$h" -le 23 && test "$n" -le 59 && test "$c" -le 59 || return 1
  case "$m" in 4|6|9|11) x=30;; 2) if test $((y % 4)) = 0 && { test $((y % 100)) != 0 || test $((y % 400)) = 0; }; then x=29; else x=28; fi;; *) x=31;; esac
  test "$d" -le "$x" || return 1
  TN=${s:0:4}${s:5:2}${s:8:2}${s:11:2}${s:14:2}${s:17:2}; }
# the pinned time of the last event before the comment, as such a number
tsn "$RQT" || die "the pinned time of the request of the owners team is not a genuine date and time"
RQN=$TN
# Every read of the state of the pull request passes through here. A pull request that reads merged before this command has made its merge call is named as such, so that no stop calls it unmerged.
seen() { if test "$4" = true && test "$MG" = "not attempted"; then OUT="MERGED, BUT NOT BY THIS COMMAND: pull request $N read merged, and this command made no merge call"; fi; test "$W" = 1 || return 0; LO="state $2, draft $3, merged $4, head $5, $1"; }
HNM="her"; HNM="${HNM}mes"
hz() { local o tot own more
  o=$(/bin/ps -axww -o pid= -o command= | /usr/bin/awk -v me="$$" -v a="${HNM:0:3}" -v b="${HNM:3}" 'BEGIN { p = a b } { if ($1 == me) k++; if (index(tolower($0), p) > 0) n++ } END { printf "%d %d %d\n", NR, k, n }') || die "the processes could not be listed and counted$1, so the count of DEC-20261129-01 B14 was not taken"
  case "$o" in ""|*[!0-9\ ]*) die "the count of the processes did not come back as three numbers$1, so the count of DEC-20261129-01 B14 was not taken";; esac
  read -r tot own NBG more <<< "$o"
  test -n "$tot" && test -n "$own" && test -n "$NBG" && test -z "$more" || die "the count of the processes did not come back as three numbers$1, so the count of DEC-20261129-01 B14 was not taken"
  test "$own" = 1 || die "the list of $tot processes does not hold this command once, as it must if the list is whole$1, so the count of DEC-20261129-01 B14 was not taken"
  echo "processes listed: $tot, this command among them; processes naming $HNM, with no exception, counts only: $NBG$1"
  test "$NBG" = 0 || die "stop $HNM first: $NBG processes name it, and this command uses the decivantiq login (DEC-20261129-01 B14; DEC-20261201-01 Addendum 1 B9)"; }
same() {
  V=$(g api user --jq .login) || die "cannot read the gh login$1"
  test "$V" = "$ME" || die "gh acts as $V, not $ME$1"
  V=$(g api repos/$R --jq "[.full_name,(.archived|tostring),.default_branch]|join(\" \")") || die "cannot read the repository$1"
  test "$V" = "$R false main" || die "the repository is not $R, not archived, with main as its default branch: $V$1"
  V=$(g api repos/$R/pulls/$N --jq "[.state,(.draft|tostring),(.merged|tostring),(.locked|tostring),.user.login,.base.ref,.base.repo.full_name,.head.ref,.head.repo.full_name,.head.sha,(.commits|tostring),(.changed_files|tostring),(.auto_merge == null|tostring)]|join(\" \")") || die "cannot read pull request $N$1"
  read -r s1 s2 s3 x4 x5 x6 x7 x8 x9 s10 xr <<< "$V"; seen "as read with the pins$1" "$s1" "$s2" "$s3" "$s10"
  test "$V" = "open false false false $AU main $R $BR $R $H 1 1 true" || die "pull request $N is not open, ready, unlocked, by $AU, from $BR at $H against main, with one commit, one file and no automatic merge: $V$1; a push voids the authorization"
  V=$(g api repos/$R/pulls/$N --jq .title) || die "cannot read the title$1"
  test "$V" = "$TI" || die "the title of pull request $N is not the one the ready command checked (item 7)$1"
  V=$(g api repos/$R/git/ref/heads/$BR --jq "[.ref,.object.type,.object.sha]|join(\" \")") || die "cannot read the branch $BR$1"
  test "$V" = "refs/heads/$BR commit $H" || die "the branch $BR is not at $H: $V$1"
  V=$(g api repos/$R/commits/main --jq .sha) || die "cannot read main$1"
  test "$V" = "$B" || die "main has moved from $B: $V (item 7)$1"
  V=$(g api "repos/$R/compare/$B...$H" --jq "[.status,(.ahead_by|tostring),(.behind_by|tostring)]+[.commits[]|.sha+\":\"+.commit.tree.sha]+[.files[]|.filename+\":\"+.status+\":\"+.sha]|join(\" \")") || die "cannot compare main and the head$1"
  test "$V" = "ahead 1 0 $H:$TREE $AP:added:$BLOB" || die "the head is not the one commit $H, tree $TREE, on $B that adds the one path as blob $BLOB: $V$1"
  V=$(g api "repos/$R/contents/$AP?ref=$H" -H "Accept: application/vnd.github.raw" | sha) || die "cannot read the act at the head$1"
  test "$V" = "$AX" || die "the act at the head is not the signed text $AX: $V$1"
  V=$(g api repos/$R/pulls/$N --jq .body | sha) || die "cannot read the description$1"
  test "$V" = "$BP" || die "the description is not the corrected one: as gh prints it, SHA-256 $V, not $BP (item 7)$1"
  V=$(g api repos/$R/pulls/$N --jq ".body|length") || die "cannot read the length of the description$1"
  test "$V" = "$BL" || die "the description GitHub holds has $V characters, not $BL$1"
  echo "as $ME, in $R: pull request $N is open, ready, by $AU from $BR at $H against main, with no automatic merge and the title the ready command checked; the branch is at $H; main is $B; the head is one commit, tree $TREE, adding the one path as blob $BLOB; the act is the signed text $AX; the description is the corrected one, $BP as gh prints it$1"; }
checks() {
  V=$(g api "$CRL" --jq "[.check_runs[]|select(.app.slug!=\"cursor\" and .status!=\"completed\")]|length") || die "cannot read the check runs$1"
  test "$V" = 0 || die "$V checks at the head are still running$1"
  V=$(g api "repos/$R/actions/runs?head_sha=$H&per_page=100" --jq "[.workflow_runs[]|select(.run_attempt!=1 or .status!=\"completed\" or .conclusion!=\"success\")|\"\(.id) \(.name) attempt \(.run_attempt) \(.status) \(.conclusion)\"]|join(\"; \")") || die "cannot read the runs at the head$1"
  test -z "$V" || die "a run at the head is not at its first attempt or did not succeed: $V$1"
  V=$(g api "repos/$R/actions/runs?head_sha=$H&per_page=100" --jq "\"\(.total_count)|\" + ([.workflow_runs[].id|tostring]|sort|join(\" \"))") || die "cannot read the runs at the head$1"
  test "$V" = "7|$RUNS" || die "the workflow runs at the head are not the seven this command names: $V$1"
  V=$(g api "$CRA" --jq "\"\(.total_count == (.check_runs|length))|\" + ([.check_runs[]|select(.app.slug!=\"cursor\")|\"\(.name):\(.id):\(.status):\(.conclusion)\"]|sort|join(\";\"))") || die "cannot read the check runs$1"
  test "$V" = "true|$CK" || die "the check runs at the head, other than any Cursor one, are not the fourteen this command names: $V$1"
  V=$(g api "repos/$R/rules/branches/main" --jq "[.[]|select(.type==\"required_status_checks\")|.parameters.required_status_checks[].context]|sort|join(\";\")") || die "cannot read the rules of main$1"
  test "$V" = "$REQ" || die "the checks that the rules of main require are not Verify, Verify (macOS) and code-review: $V$1"
  for c in "Verify" "Verify (macOS)" "code-review" "attribution-shape"; do
    V=$(g api "$CRL" --jq "[.check_runs[]|select(.name==\"$c\")|.conclusion]|if length==0 then \"missing\" elif all(.==\"success\") then \"success\" else \"bad\" end") || die "cannot read the check runs$1"
    test "$V" = success || die "$c is $V$1"
  done
  V=$(g api repos/$R/commits/$H/status --jq "[.statuses[]|select(.context==\"code-review\")|.state][0]") || die "cannot read the status of the head$1"
  test "$V" = success || die "the code-review status is not success: $V$1"
  V=-; for i in 1 2 3; do V=$(g api repos/$R/pulls/$N --jq "[.mergeable_state,(.mergeable|tostring)]|join(\" \")") || die "cannot read the merge state$1"; test "$V" = "clean true" && break; test "$i" = 3 || /bin/sleep 5; done
  test "$V" = "clean true" || die "GitHub does not report pull request $N mergeable with the merge state clean: $V; the authorization covers a merge on no other state (item 7)$1"
  echo "the checks of item 2: no check at the head is running; the seven runs at the head each succeeded at their first attempt; the fourteen check runs, other than any of the app cursor, are the ones named, fork-pr-notice skipped and every other one succeeded; the rules of main require Verify, Verify (macOS) and code-review; the code-review status is success; GitHub reports the merge state clean$1"; }
quiet() {
  V=$(g api repos/$R/pulls/$N --jq "[([.requested_reviewers[].login]|join(\",\")),([.requested_teams[].slug]|join(\",\"))]|join(\" | \")") || die "cannot read the requested reviewers$1"
  case "$V" in " | "|" | owners") ;; *) die "a review is requested of a person, or of a team other than owners: $V (item 7)$1";; esac
  RQ=${V# | }
  V=$(g api "repos/$R/issues/$N/comments?per_page=100" --jq "[.[]|.id|tostring]|join(\" \")") || die "cannot read the comments$1"
  test "$V" = "$CB${2:+ $2}" || die "the comments on pull request $N are not exactly the code-review quote $CB${2:+ and the authorization $2}: $V (item 7)$1"
  V=$(g api repos/$R/issues/comments/$CB --jq "[.user.login,((.body // \"\")|startswith(\"$QM\")|tostring)]|join(\" \")") || die "cannot read comment $CB$1"
  test "$V" = "github-actions[bot] true" || die "comment $CB is not the code-review quote by github-actions$1"
  V=$(g api "repos/$R/pulls/$N/reviews?per_page=100" --jq length) || die "cannot read the reviews$1"
  test "$V" = 0 || die "a review exists on pull request $N (item 7)$1"
  V=$(g api "repos/$R/pulls/$N/comments?per_page=100" --jq length) || die "cannot read the review comments$1"
  test "$V" = 0 || die "a review comment exists on pull request $N (item 7)$1"
  V=$(g api "repos/$R/issues/$N/timeline?per_page=100" --jq "$TLQ") || die "cannot read the timeline$1"
  case "$V" in 100\|*) die "the timeline answer holds 100 events, a full page, so it may not be whole (item 7)$1";; esac
  if test -z "$2"; then X="4|$TL0"; TN="four events"; else X="5|$TL0 | commented:$ME:$EXT:$2"; TN="five events"; fi
  test "$V" = "$X" || die "the timeline of pull request $N is not exactly what item 4 of the authorization leaves${2:+, with the authorization comment $2 and nothing else added}; as number of events, then each as kind, account, time and subject, it reads: $V (item 7)$1"
  echo "reviews, requests and comments: no review and no review comment; a review asked of no person, and of no team but owners (teams asked: ${RQ:-none}); the comments are the code-review quote $CB${2:+ and the authorization $2} and no other; the timeline holds exactly its $TN: the commit $H, the code-review quote, the one ready_for_review event, by $ME at $RDT, the request of the owners team${2:+ and the authorization comment $2}, and no other event of any kind$1"; }
p264() {
  V=$(g api repos/$R/pulls/$N4 --jq "[.state,(.draft|tostring),(.merged|tostring),.user.login,.head.ref,.head.sha,.base.ref,(.auto_merge == null|tostring)]|join(\" \")") || die "cannot read pull request $N4$1"
  test "$V" = "open true false $A4 $B4R $H4 main true" || die "pull request $N4 is not an open draft, not merged, by $A4, from $B4R at $H4 against main, with no automatic merge: $V (items 3 and 7)$1"
  echo "pull request $N4, read only: an open draft, not merged, by $A4, from $B4R at $H4 against main, with no automatic merge$1"; }
gate() {
  hz "$1"
  V=$(g api user --jq .login) || die "cannot read the gh login$1"
  test "$V" = "$ME" || die "gh acts as $V, not $ME$1"
  V=$(g api repos/$R/commits/main --jq .sha) || die "cannot read main$1"
  test "$V" = "$B" || die "main has moved from $B: $V$1"
  V=$(g api repos/$R/pulls/$N --jq "[.state,(.draft|tostring),(.merged|tostring),(.locked|tostring),.user.login,.base.ref,.base.repo.full_name,.head.ref,.head.repo.full_name,.head.sha,(.commits|tostring),(.changed_files|tostring),(.auto_merge == null|tostring),.mergeable_state,(.mergeable|tostring)]|join(\" \")") || die "cannot read pull request $N$1"
  read -r s1 s2 s3 x4 x5 x6 x7 x8 x9 s10 xr <<< "$V"; seen "as read at the gate$1" "$s1" "$s2" "$s3" "$s10"
  test "$V" = "open false false false $AU main $R $BR $R $H 1 1 true clean true" || die "pull request $N is not open, ready, unlocked, by $AU, from $BR at $H against main, with one commit, one file and no automatic merge, mergeable and clean: $V$1"
  V=$(g api "repos/$R/issues/$N/comments?per_page=100" --jq "[.[]|.id|tostring]|join(\" \")") || die "cannot read the comments$1"
  test "$V" = "$CB${2:+ $2}" || die "the comments on pull request $N are not exactly $CB${2:+ and $2}: $V$1"
  echo "the last reads before the $3: no process naming $HNM; gh acts as $ME; main is $B; pull request $N is open and ready at $H against main, mergeable and clean; its comments are $CB${2:+ and $2} and no other$1"; }
cmt() {
  V=$(g api repos/$R/issues/comments/$EX --jq "[.user.login,(.body|length|tostring),(.created_at // \"-\"|tostring|gsub(\"[^0-9TZ:-]\";\"x\")|if . == \"\" then \"-\" else . end)]|join(\" \")") || die "comment $EX$1 could not be read"
  read -r c1 c2 EXT xr <<< "$V"
  PH=$(g api repos/$R/issues/comments/$EX --jq .body | sha) || die "comment $EX$1 could not be read"
  CMS="by $c1, $c2 characters, SHA-256 $PH as gh prints its body, created at $EXT"
  test "$c1" = "$ME" || die "comment $EX$1 is not by $ME: $CMS"
  if test "$PH" != "$TSP" || test "$c2" != "$TLN"; then
    if test "$PH" = "$TS" && test "$c2" = $((TLN - 1)); then die "comment $EX$1 holds the signed authorization without its final newline and is otherwise the same byte for byte ($CMS); this command makes no exception for that, and does not merge"; fi
    die "comment $EX$1 does not hold the signed authorization byte for byte: it is $CMS; the signed bytes are $TLN characters and print as $TSP; this command does not merge"
  fi
  tsn "$EXT" || die "comment $EX$1 bears no genuine date and time of creation written as YYYY-MM-DDTHH:MM:SSZ: it reads $EXT; this command does not merge"
  EXN=$TN
  test "$EXN" -gt "$RQN" || die "comment $EX$1 reads created at $EXT, which is not after the request of the owners team at $RQT; the two do not stand in order, and this command does not merge"; }
rdm() { V=$(g api repos/$R/pulls/$N --jq "[.state,(.merged|tostring),(.merge_commit_sha // \"-\"),.head.sha,(.merged_by.login // \"-\"),(.merged_at // \"-\"|tostring|gsub(\"[^0-9TZ:-]\";\"x\")|if . == \"\" then \"-\" else . end),(.draft|tostring)]|join(\" \")") || V=unread
  test "$V" = unread || { read -r s1 s2 s3 s4 s5 s6 s7 <<< "$V"; seen "$1" "$s1" "$s7" "$s2" "$s4"; }; }
test -z "${CLAUDECODE:-}${CODEX_SANDBOX:-}${CODEX_THREAD_ID:-}" || die "run this in a plain terminal, not inside an agent session"
U=$(/usr/bin/uname -s) || die "uname failed"
test "$U" = Darwin || die "run this on the MacBook"
for t in "$GHB" /usr/bin/env /usr/bin/shasum /bin/ps /usr/bin/awk /usr/bin/sort /usr/bin/tr /bin/sleep /usr/bin/perl; do test -x "$t" || die "$t is not an executable file"; done
V=$(sha < "$GHB") || die "cannot take the SHA-256 of $GHB"
test "$V" = "$GS" || die "$GHB is not the gh this command was reviewed with, SHA-256 $GS"
hz ""
echo "=== the signed authorization, read from the transfer branch"
TC=$(g api "repos/$R/commits?sha=$TB&path=$TF&per_page=1" --jq ".[0].sha // \"-\"") || die "cannot read the history of $TF on $TB"
case "$TC" in *[!0-9a-f]*|"") die "$TF is not on $TB: the authorization has not been issued and pushed";; esac
test ${#TC} = 40 || die "$TF is not on $TB: the authorization has not been issued and pushed"
V=$(g api "repos/$R/contents/$TF?ref=$TC" -H "Accept: application/vnd.github.raw" | sha) || die "cannot read $TF at $TC"
test "$V" = "$TS" || die "$TF on $TB, at its last commit $TC, is not the signed authorization $TS: $V"
TXT=$(g api "repos/$R/contents/$TF?ref=$TC" -H "Accept: application/vnd.github.raw") || die "cannot read $TF at $TC"
V=$(printf '%s\n' "$TXT" | sha) || die "cannot take the SHA-256 of the text read"
test "$V" = "$TS" || die "the text read for posting is not the signed authorization $TS: $V"
case "$TXT" in "$APF#$N"*) ;; *) die "the signed authorization does not begin with its heading for pull request $N";; esac
V=$(printf '%s\n' "$TXT" | /usr/bin/awk '{ s = $0; while (match(s, /#[0-9]+/)) { print substr(s, RSTART, RLENGTH); s = substr(s, RSTART + RLENGTH) } }' | /usr/bin/sort -u | /usr/bin/tr '\n' ' ') || die "cannot search the authorization for numbers after a number sign"
test "$V" = "#$N " || die "the authorization names a number after a number sign other than its own $N: $V; GitHub would add a reference to that issue or pull request"
CRX=$'\r'
echo "the authorization on $TB, at its last commit $TC, is the signed text $TS; it names no pull request or issue after a number sign but its own"
echo "=== before: the account, the repository, the pull request, the head, the act, the description, the checks, the reviews and pull request $N4"
same ""
checks ""
quiet "" ""
p264 ""
echo CHECKS_OK
echo "=== the posting"
same " (read again before the posting)"
checks " (read again before the posting)"
quiet " (read again before the posting)" ""
p264 " (read again before the posting)"
gate " (immediately before the posting)" "" "posting"
# TE is the clock, in seconds since 1970, read immediately before T0, so that TE is not later than the start of the posting call; SDE is the latest launch of gh for the merge call as such a time, SM seconds before the end of the first limit.
TE=$(/usr/bin/env -i /usr/bin/perl -e 'print time') || die "the clock could not be read"
case "$TE" in ""|*[!0123456789]*) die "the clock did not read as a number of seconds";; esac
T0=$SECONDS; DL=$((T0 + D1)); DLN="the first limit, $D1 seconds from the start of the posting call,"; SDE=$((TE + D1 - SM))
W=1; PS="attempted once; its outcome has not been read"
EX=$(printf '%s\n' "$TXT" | g api "repos/$R/issues/$N/comments" -F body=@- --jq .id); RC=$?
CL=$(g api "repos/$R/issues/$N/comments?per_page=100" --jq "[.[]|\"\(.id):\(.user.login)\"]|join(\" \")") || CL=unread
PS="attempted once; gh ended with status $RC; the comments then read, as number and account: $CL"
test "$RC" = 0 || die "the posting call ended with status $RC; it is not repeated"
case "$EX" in ""|*[!0-9]*) die "the posting call did not return the number of a comment; it is not repeated";; esac
test "$CL" = "$CB:github-actions[bot] $EX:$ME" || die "after the posting the comments are not exactly the code-review quote and comment $EX by $ME"
PS="posted once, as comment $EX by $ME; it has not been found equal to the signed text"
cmt ", read back after the posting,"
PS="posted once, as comment $EX by $ME at $EXT, read back and equal to the signed text byte for byte: $TLN characters, SHA-256 $TSP as gh prints its body"
echo "POSTED: the authorization, $PS"
echo "=== the wait for a clean merge state: no answer is accepted $D1 seconds or more after the posting call began"
/bin/sleep "$P0"
i=0
while :; do
  L=$((D1 - (SECONDS - T0)))
  test "$L" -gt 0 || die "GitHub did not report the merge state clean within $D1 seconds of the start of the posting call; the merge was not attempted, and the authorization covers a merge on no other state (item 7)"
  V=$(g api repos/$R/pulls/$N --jq "[.state,(.draft|tostring),(.merged|tostring),.head.sha,.mergeable_state,(.mergeable|tostring)]|join(\" \")"); RC=$?
  E=$((SECONDS - T0))
  test "$RC" = 0 || die "pull request $N could not be read while waiting for a clean merge state: the read ended with status $RC, $E seconds after the posting call began; the merge was not attempted"
  test "$E" -lt "$D1" || die "an answer on the merge state came $E seconds after the posting call began, at or past the limit of $D1; it is not accepted, whatever it says ($V); the merge was not attempted"
  read -r s1 s2 s3 s4 s5 s6 xr <<< "$V"; seen "as read while waiting for a clean merge state" "$s1" "$s2" "$s3" "$s4"
  test "$s1 $s2 $s3 $s4" = "open false false $H" || die "while waiting for a clean merge state pull request $N was no longer open, ready and not merged at $H: $V; the merge was not attempted"
  test "$s5 $s6" = "clean true" && break
  case "$s5 $s6" in dirty*|*" false") die "GitHub reports that pull request $N cannot be merged: $s5 $s6; the merge was not attempted";; esac
  i=$((i+1)); echo "waiting: the merge state reads $s5 $s6 (read $i, $E seconds after the posting call began)"
  L=$((D1 - E)); /bin/sleep $((L < IV ? L : IV))
done
echo "the merge state reads clean, $E seconds after the posting call began"
V=$(g api "$CRA" --jq "[.check_runs[]|select(.app.slug==\"cursor\")|\"\(.id) \(.name) \(.status) \(.conclusion // \"-\")\"]|join(\"; \")") || die "cannot read the check runs; the merge was not attempted"
echo "check runs of the app cursor on the head, which are no check, review or gate (DEC-20261112-01 B7), and on which the authorization does not rest: ${V:-none}"
echo "=== the merge"
same " (read again before the merge)"
checks " (read again before the merge)"
quiet " (read again before the merge)" "$EX"
p264 " (read again before the merge)"
cmt ", read again before the merge,"
gate " (immediately before the merge)" "$EX" "merge call"
ES=$((SECONDS - T0)); test "$ES" -lt $((D1 - SM)) || die "the last reads before the merge call ended $ES seconds after the posting call began; the merge call is started only while at least $SM seconds of the first limit of $D1 remain, so it was not started, and the merge was not attempted"
echo "the clock before the merge call: this check passed $ES seconds after the posting call began, with at least $SM seconds of the first limit of $D1 left; the same latest start goes with the call, and gh is not launched for it if that moment has passed by then; its answer is awaited on a clock of its own, $MW seconds at most from the launch"
DL=""; DLN=""; GX=$MW; LSD=$SDE
OUT="UNCERTAIN"; MG="attempted once; its outcome has not been read"
TM0=$SECONDS; MR=$(g api -i -X PUT "repos/$R/pulls/$N/merge" -f merge_method=merge -f sha="$H"); RC=$?; TMW=$((SECONDS - TM0)); GX=""; LSD=""
if test "$RC" = 122 && test "$MR" = "NOT-STARTED"; then OUT="UNMERGED"; MG="not attempted: gh was not launched for the merge call, the latest start having passed, and no merge request was made"; die "the merge call was not started: the clock check before it passed $ES seconds after the posting call began, and when gh was about to be launched, within the $TMW seconds that followed, the latest start, $SM seconds before the end of the first limit of $D1, had passed; gh was not launched and no merge request was made"; fi
MC="the clock check before it passed $ES seconds after the posting call began, gh was launched for it before the latest start, and from that check to the end of the call $TMW seconds went by, the answer being awaited $MW at most from the launch"
HL=${MR%%$'\n'*}; HL=${HL%$CRX}; HC=none
case "$HL" in "HTTP/"*) read -r hp HC hr <<< "$HL";; esac
case "$HC" in ""|*[!0-9]*) HC=none;; esac
# AN is what the call established: accepted, only when GitHub answered 200 and gh ended with 0; refused, only when GitHub itself answered with one of its refusals; anything else is no answer, and establishes nothing.
case "$HC:$RC" in 200:0) AN="accepted";; 403:*|404:*|405:*|409:*|422:*) AN="refused";; *) AN="no answer";; esac
case "$AN" in accepted) MA="GitHub answered HTTP 200";; refused) MA="GitHub refused it with HTTP $HC";; *) MA="it brought no answer that settles it (HTTP status ${HC}, gh ended with status $RC)";; esac
MG="attempted once and not repeated, $MC; $MA"
rdm "as read immediately after the merge call"; R1=$V; R2="not needed"
case "$R1" in "closed true "*) ;; *) /bin/sleep "$RW"; rdm "as read $RW seconds after the merge call"; R2=$V;; esac
RD="read at once: $R1; read $RW seconds later: $R2"
case "$R1|$R2" in
  "closed true "*|*"|closed true "*) OUT="MERGED"
     test "$AN" != refused || { MG="$MG; yet pull request $N reads merged ($RD)"; die "GitHub refused the merge call and pull request $N reads merged; the two do not agree, and this command goes no further";};;
  "open false "*"|open false "*)
     if test "$AN" = refused; then OUT="UNMERGED"; MG="$MG; and pull request $N read open and not merged, at once and $RW seconds later"; die "GitHub refused the merge call, and pull request $N is not merged; the call is not repeated"; fi
     MG="$MG; pull request $N read open and not merged, at once and $RW seconds later, which does not settle it either"
     if test "$AN" = accepted; then die "GitHub answered the merge call with HTTP 200 and pull request $N does not read merged; the two do not agree"; fi
     die "the merge call brought no answer from GitHub that settles it, so this command does not know whether the merge was refused, lost or is still to come; the call is not repeated";;
  *) MG="$MG; afterwards pull request $N could not be read to settle it ($RD)"; die "pull request $N could not be read after the merge call, so this command does not know whether it merged";;
esac
case "$R1" in "closed true "*) V=$R1;; *) V=$R2;; esac
read -r s1 s2 M s4 MB MT xr <<< "$V"
MG="merged, as pull request $N reads: merge commit $M, by $MB at $MT; of the one merge call, $MC, $MA; nothing of the merge commit has been verified yet"
case "$M" in *[!0-9a-f]*|"") die "pull request $N reads merged and names no merge commit: $M; do not rewrite main";; esac
test ${#M} = 40 || die "pull request $N reads merged and names no merge commit: $M; do not rewrite main"
test "$s4" = "$H" || die "pull request $N reads merged at another head than $H: $s4; do not rewrite main"
test "$MB" = "$ME" || die "pull request $N reads merged by $MB, not by $ME; do not rewrite main"
tsn "$MT" || die "pull request $N reads merged and gives no genuine date and time of the merge written as YYYY-MM-DDTHH:MM:SSZ: it reads $MT; without one no run can be judged to be of this push; do not rewrite main"
MTN=$TN
test "$MTN" -ge "$EXN" || die "pull request $N reads merged at $MT, before the authorization comment $EX, created at $EXT; the two do not stand in order; do not rewrite main"
echo "=== the merge commit $M, checked at once"
V=$(g api "repos/$R/compare/$M...main" --jq .status) || die "cannot compare $M and main; do not rewrite main"
case "$V" in identical|ahead) ;; *) die "main does not hold $M: $V; do not rewrite main";; esac
MST=$V
V=$(g api repos/$R/commits/$M --jq "[.parents[].sha]+[.commit.tree.sha]|join(\" \")") || die "cannot read the merge commit $M; do not rewrite main"
test "$V" = "$B $H $TREE" || die "the merge commit $M does not have the parents $B and then $H and the tree $TREE: $V; do not rewrite main"
V=$(g api "repos/$R/compare/$B...$M" --jq "[.files[]|.filename+\":\"+.status+\":\"+.sha]|join(\" \")") || die "cannot compare $B and $M; do not rewrite main"
test "$V" = "$AP:added:$BLOB" || die "against $B the merge commit $M does not change exactly the one path, added as blob $BLOB: $V; do not rewrite main"
V=$(g api repos/$R/commits/$M --jq ".commit.message|split(\"\n\")|.[0]") || V=unread
MG="merged as $M by $MB at $MT, after the one merge call, $MC, of which $MA; its parents are $B and then $H, its tree is $TREE, the head's, and against $B it changes exactly the one path; main is $MST with it; the runs on main are not yet verified"
echo "MERGED: pull request $N, $MG. First line of its message, as GitHub made it: $V"
echo "=== the runs of the push to main at $M: no answer is accepted $D2 seconds or more after the check of the merge commit ended"
MRQ="$MRX as \$x|[.workflow_runs[]|{k:\"\(.name)|\(.path)|\(.event)\", own:(.head_sha == \"$M\" and .head_branch == \"main\"), dn:(.status == \"completed\"), ok:(.conclusion == \"success\" and .run_attempt == 1), t:\"\(.id) \(.name), \(.event), \(.path), on \(.head_branch) at \(.head_sha), created \(.created_at), attempt \(.run_attempt), \(.status) \(.conclusion // \"-\")\"}] as \$r|(\$x|map(. as \$k|[\$r[]|select(.k == \$k)]|length)) as \$c|(if .total_count != (\$r|length) then \"PAGE\" elif ([\$r[]|select(.own|not)]|length) > 0 or (\$c|any(. > 1)) then \"CONTRADICTORY\" elif ([\$r[]|select(.dn and (.ok|not))]|length) > 0 then \"FAILED\" elif (\$c|any(. == 0)) or ([\$r[]|select(.dn|not)]|length) > 0 then \"WAITING\" else \"COMPLETE\" end), ([.workflow_runs[]|.created_at|tostring|gsub(\"[^0-9TZ:-]\";\"x\")|if . == \"\" then \"x\" else . end]|join(\" \")), ([\$r[]|.t]|join(\"; \"))"
T1=$SECONDS; DL=$((T1 + D2)); DLN="the second limit, $D2 seconds from the end of the check of the merge commit,"; i=0
while :; do
  L=$((D2 - (SECONDS - T1)))
  test "$L" -gt 0 || die "the runs of the push to main at $M were not all seen to succeed within $D2 seconds; the last answer read: ${MV:-none}; no other merge is attempted and main is not rewritten"
  V=$(g api "repos/$R/actions/runs?head_sha=$M&per_page=100" --jq "$MRQ"); RC=$?
  E=$((SECONDS - T1))
  if test "$RC" != 0; then MV="a read that ended with status $RC, $E seconds into the wait"
  else
    MV=${V%%$'\n'*}; MTS=""; ML=""; case "$V" in *$'\n'*) X=${V#*$'\n'}; MTS=${X%%$'\n'*}; case "$X" in *$'\n'*) ML=${X#*$'\n'};; esac;; esac
    test "$E" -lt "$D2" || die "an answer on the runs of the push to main came $E seconds into the wait, at or past the limit of $D2; it is not accepted, whatever it says ($MV: ${ML:-no run}); no other merge is attempted and main is not rewritten"
    for x in $MTS; do
      tsn "$x" || die "a run listed for $M bears no genuine date and time of creation written as YYYY-MM-DDTHH:MM:SSZ; with every other character shown as x, the times read: $MTS; the runs: $ML; no other merge is attempted and main is not rewritten"
      test "$TN" -ge "$MTN" || die "a run listed for $M reads created at $x, before the merge at $MT, so it is not of this push: $ML; no other merge is attempted and main is not rewritten"
    done
    case "$MV" in
      COMPLETE) break;;
      WAITING) ;;
      FAILED) die "a run at $M did not succeed, or not at its first attempt: $ML; no other merge is attempted and main is not rewritten";;
      CONTRADICTORY) die "the runs listed for $M do not agree with a push to main at it: one is not on main at $M, or one of the three expected runs is there twice: $ML; no other merge is attempted and main is not rewritten";;
      PAGE) die "the answer on the runs at $M does not hold all of them, so it is not judged; no other merge is attempted and main is not rewritten";;
      *) die "the answer on the runs at $M could not be judged: $V; no other merge is attempted and main is not rewritten";;
    esac
    MV="$MV: ${ML:-no run yet}"
  fi
  i=$((i+1)); echo "waiting: the runs of the push to main, $E seconds into the wait (read $i): $MV"
  L=$((D2 - E)); test "$L" -gt 0 || continue; /bin/sleep $((L < IV ? L : IV))
done
MG="merged as $M by $MB at $MT, after the one merge call, $MC, of which $MA; its parents, its tree and its one changed path verified; the three runs of the push to main at it succeeded"
echo "the runs of the push to main at $M, judged and listed from one answer, $E seconds into the wait: the three expected, Attribution Shape Check, Push on main and Code Quality: Push on main, each once, on main at $M, created at a genuine time at or after the merge at $MT, completed and succeeded at its first attempt, and no run there that is not: $ML"
DL=""; DLN=""
echo "=== after the merge: pull request $N4, and the last reads"
p264 " (after the merge)"
rdm "as read last, immediately before the end"
case "$V" in "closed true $M $H $ME $MT "*) ;; *) die "at the last read pull request $N does not read closed and merged as $M at $H by $ME at $MT: $V; do not rewrite main";; esac
V=$(g api "repos/$R/compare/$M...main" --jq .status) || die "cannot compare $M and main at the end; do not rewrite main"
case "$V" in identical|ahead) ;; *) die "at the end main does not hold $M: $V; do not rewrite main";; esac
echo "DONE. OUTCOME: MERGED. The posting: $PS. The merge: $MG. The last reads, made immediately before this line: pull request $N is closed and merged as $M at $H by $ME, and main is $V with $M; pull request $N4 is still an open draft at $H4. Neither the comment nor the merge starts anything an act of the Founder governs; each guarded command of DEC-20261216-02 runs only when he starts it. The restoration of the tool is owed now. Send this whole output to the drafting assistant."
