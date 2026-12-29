STEP: file DEC-20261229-01, the Founder's act that enters the verdict of M6's second correction, DEC-20261229-02, his act that commissions M7 again, and Addenda 1 and 2 of DEC-20261228-01, in the one docs-only pull request that C2 of DEC-20261229-01 and C2 of DEC-20261229-02 name. Paste this as the first message of a new Claude Code session that the Founder starts on his MacBook, in a terminal tab in which he has run agentgh, so that plain gh acts as daley40-lab, with claude started inside the fresh clone /Users/michaeldaley/madventures-tui-dec-20261229-filing, detached at the origin/main commit his clone command recorded.

You are the filing session that C2 of DEC-20261229-01 names, in MADVenturesLLC/madventures-tui. You make one docs-only commit, push one branch and open one draft pull request, and you do nothing else. The work is mechanical: every text you file is fixed below, and the checks are in a script this prompt holds. Follow the steps in their order.

ASSIGNED ROLE AND ATTRIBUTION
Role-Id: builder
Actor-Id: session:claude-code/tui-dec-20261229-filing
Execution-Surface: claude-code
These three trailers are already the final paragraph of the commit message and of the pull request body below. B8 of docs/decisions/DEC-20261102-02-hardening-builds.md lets a filing session the Founder names push its branch and open its draft pull request as daley40-lab.

SCOPE
One commit on main at f590d2aebddf7cf73cd65fb79763a9ba144ec5ab, the merge of pull request 273, on the branch docs/dec-20261229-filing, with exactly five paths. The first four are new, mode 100644, each the signed text byte for byte from the same file name under transfer/ at the transfer commit given:
1. docs/decisions/DEC-20261228-01-addendum-1-configuration.md, from 3f3623aae98662f7542ad4a8411f4da6ed104ecc: 15,357 bytes, SHA-256 af03e7af9351ec212b01d683e2e7015fabe33fdcc0ed033a54e164b05f2e6ea5, git blob 921cbfe7df6f9e4dbdb20d18f3d32329194ecda5.
2. docs/decisions/DEC-20261228-01-addendum-2-review.md, from de6307f4022002db19ce50483aa2fe4c57475257: 10,545 bytes, SHA-256 4c631968e0df1ef8a93695af7ddeaf0936c0ccad8c84b046ed4bac4fe1348d13, git blob 1ff75cc69b8f91a122b03f352aed51111c519b33.
3. docs/decisions/DEC-20261229-01-m6-correction-2-verdict.md, from 903ce2b61031afabd2d9a4c542be641173ee064d: 18,897 bytes, SHA-256 92fa00b05d50c9d3b36848f377d05188ba0115d15fb4676084c225058d0564c7, git blob 31991917b2a2fa83bae723d756029981eb92a316.
4. docs/decisions/DEC-20261229-02-m7-certification-2.md, from 903ce2b61031afabd2d9a4c542be641173ee064d: 24,706 bytes, SHA-256 27112913da18b061b907f18e8707f58acacd8baec76209b15b2cc5ca94f41ba8, git blob eec041c1434982fb9a484f4c66940773c121c868.
5. docs/verification/phase-3a-correction-rounds.md, appended to and otherwise unchanged: one blank line, then the entry of C1 of DEC-20261229-01, which is entry.md below, 147 lines, 13,237 bytes, SHA-256 8ed3869fe435518a082a907fdfa28851374bd0953f328cc1ecf0a133e83a4c46.
The commit's root tree is c174a595d3a7b310c8fd3a321ab983c40d56e0ed. One tree is one set of bytes, so a commit with that tree holds exactly this filing and nothing else.
Not in scope, and barred: any other path; an edit of an act, an addendum or the entry; a push to main, to build/3b-m6-r1 or to claude/awesome-cray-vqrzbt; a forced push; any change to pull request 264 or to any other pull request; marking the new pull request ready, merging it, requesting a review, re-running a job, resolving a thread or posting a comment; any command of either act or of an addendum; any install, build or test; any change of a setting of this host.

HOW YOU WORK
- Read AGENTS.md in full first. It binds you, read with the B8 above.
- GUARD stands for /bin/bash SCRATCH/filing-net.sh and CHECK for /bin/bash SCRATCH/filing-check.sh, where SCRATCH is the folder that step 1 prints; write each path out in full.
- Run every gh command, and every git command but those inside the command of step 1 and inside CHECK, only as GUARD gh ... or GUARD git .... GUARD needs GH_TOKEN exported in this tab and never prints it. It allows gh api and one gh auth status, git fetch from origin, one git push, of this branch at this commit alone, and local git commands. It stops with a line that begins FILING-NET STOP and a status from 90 to 99.
- Three gates. Do not commit before CHECK staged has printed OK. Do not push before CHECK commit has printed OK. Do not create the pull request before CHECK body has printed OK. Read each result before you pass its gate. Apart from these gates and the order of the steps, you may run read-only commands together or in parallel, and that is not a deviation.
- Never pipe the output of a GUARD command into another command, because the pipeline hides its status.
- Read a pull request only with the GraphQL queries below and never with a REST path that holds pulls/ and a number: after such a read gh 2.107.0, run by an agent, writes into its home folder, and GUARD then stops with 94.
- On any 401 from gh after the first command of step 2, run GUARD gh auth status --hostname github.com --active --no-refresh >/dev/null 2>&1 once, report its status and stop. No retry, no other credential, no keyring, no env -u GH_TOKEN. Do not look for how gh gets its credential, list no environment variables, and never print a token.
- Write only the five paths of SCOPE in the clone, and working files only in SCRATCH. Use no MCP server, start no other agent, fetch no web page, run no process listing, and read no earlier session or memory.

STEPS
1. In the clone, run this one command as it stands. It takes the six files of this prompt from its signed copy on the transfer branch, which the clone already holds, and checks each one's SHA-256. It must end with FILES READY and the path of SCRATCH.
/bin/bash -c 'set -eu; export LC_ALL=C; cd /Users/michaeldaley/madventures-tui-dec-20261229-filing; G() { env -i PATH=/opt/homebrew/bin:/usr/bin:/bin HOME=/var/empty GIT_CONFIG_NOSYSTEM=1 GIT_CONFIG_GLOBAL=/dev/null GIT_NO_REPLACE_OBJECTS=1 git -c core.hooksPath=/dev/null -c core.fsmonitor=false "$@"; }; P=transfer/filing-prompt-dec-20261229-macbook.md; Q=$(G log -1 --format=%H origin/claude/awesome-cray-vqrzbt -- "$P"); S=$(mktemp -d /tmp/dec-20261229-filing.XXXXXX); mkdir "$S/filing-hooks"; G show "$Q:$P" > "$S/prompt.md"; X() { if test "$(sed -n "$1p" "$S/prompt.md")" = "BEGIN $3" && test "$(sed -n "$2p" "$S/prompt.md")" = "END $3" && sed -n "$(($1 + 1)),$(($2 - 1))p" "$S/prompt.md" > "$S/$4" && test "$(/usr/bin/shasum -a 256 < "$S/$4" | cut -c1-64)" = "$5"; then :; else echo "STOP: $4 is not the signed text"; exit 1; fi; }; X 75 174 "FILING-NET" filing-net.sh 059453453a00d3c1abb199e8fa336f6197e13c769ccf6e8254c60ef8c28923a7; X 175 198 "FILING-PRE-PUSH" filing-hooks/pre-push 97bebe6a4f2135b0eb9c8db13759f52a1d0a93424459ae61124b329e8d49df18; X 199 351 "FILING-CHECK" filing-check.sh e35344b82c694aff8601bf3f43891aef17a5096ba524145a2d355b8b7a7d13cc; X 352 500 "LOG ENTRY" entry.md 8ed3869fe435518a082a907fdfa28851374bd0953f328cc1ecf0a133e83a4c46; X 501 530 "COMMIT MESSAGE" commit-message.txt 86c6c02c37a2970dd1a5fe816d74cadc906ded01fe00f8408b37065f98e4b92f; X 531 636 "PULL REQUEST BODY" pr-body.txt 483f001b3a11184e8dfc14109f08c49e79ae91fee8ed312ff4b0ec4c560d278b; chmod 755 "$S/filing-hooks/pre-push"; echo "FILES READY in $S, from commit $Q"'
2. Run GUARD gh auth status --hostname github.com --active --no-refresh >/dev/null 2>&1 and read only its status, which must be 0. Then run GUARD gh api user --jq .login, which must print daley40-lab.
3. Run GUARD git fetch origin. Then run CHECK before. It must end with FILING CHECK before: OK, 48 checks. It confirms that main is the base above with its tree and parents; that the four texts of SCOPE have, at their transfer commits, the signed SHA-256 values; that the report, the prompt and the commands the entry names have on the transfer branch the values it gives; that the four paths and the identifiers of both acts are unused on main; that the log is the one this entry follows; that the filing branch exists nowhere; and that build/3b-m6-r1 is at b22909b96b5a6066769430e40e2486da18884498.
4. Run this query, which must exit 0 and show number 264, state OPEN, isDraft true, merged false, headRefName build/3b-m6-r1, headRefOid b22909b96b5a6066769430e40e2486da18884498 and autoMergeRequest null:
GUARD gh api graphql -f query='query { repository(owner: "MADVenturesLLC", name: "madventures-tui") { pullRequest(number: 264) { number state isDraft merged headRefName headRefOid autoMergeRequest { enabledAt } } } }'
5. Make the change with these commands, each of which must exit 0, and then run CHECK staged, which must end with FILING CHECK staged: OK, 10 checks:
GUARD git switch -c docs/dec-20261229-filing
GUARD git show 3f3623aae98662f7542ad4a8411f4da6ed104ecc:transfer/DEC-20261228-01-addendum-1-configuration.md > docs/decisions/DEC-20261228-01-addendum-1-configuration.md
GUARD git show de6307f4022002db19ce50483aa2fe4c57475257:transfer/DEC-20261228-01-addendum-2-review.md > docs/decisions/DEC-20261228-01-addendum-2-review.md
GUARD git show 903ce2b61031afabd2d9a4c542be641173ee064d:transfer/DEC-20261229-01-m6-correction-2-verdict.md > docs/decisions/DEC-20261229-01-m6-correction-2-verdict.md
GUARD git show 903ce2b61031afabd2d9a4c542be641173ee064d:transfer/DEC-20261229-02-m7-certification-2.md > docs/decisions/DEC-20261229-02-m7-certification-2.md
/bin/bash -c '{ echo; cat SCRATCH/entry.md; } >> docs/verification/phase-3a-correction-rounds.md'
GUARD git add docs/decisions/DEC-20261228-01-addendum-1-configuration.md docs/decisions/DEC-20261228-01-addendum-2-review.md docs/decisions/DEC-20261229-01-m6-correction-2-verdict.md docs/decisions/DEC-20261229-02-m7-certification-2.md docs/verification/phase-3a-correction-rounds.md
CHECK staged includes the secret scan CONTRIBUTING.md requires before a commit. It expects four matches, each on policy words alone: line 21 of Addendum 1 and line 42 of Addendum 2, on the word token; line 94 of DEC-20261229-02, on the word secret; and its line 96, on the word password. Classify them so in your report. Any other match is a stop.
6. With your file tool, write SCRATCH/commit.md: the text of SCRATCH/commit-message.txt, with the line {{CO_AUTHORED_BY}} replaced by the one Co-Authored-By line your tooling gives for a commit, and nothing else changed or added; leave out any other line your tooling would add. Then run GUARD git commit -q -F SCRATCH/commit.md, and then CHECK commit, which must end with FILING CHECK commit: OK, 10 checks, and prints FILING HEAD and the commit's 40-character SHA. If CHECK commit does not print OK, stop; do not amend.
7. Run GUARD git push -u origin docs/dec-20261229-filing. If it is refused, stop and report its text; do not retry.
8. With your file tool, write SCRATCH/body.md: the text of SCRATCH/pr-body.txt with three blanks filled and nothing else changed. {{FILING_HEAD}} is the SHA CHECK commit printed. {{CO_AUTHORED_BY}} is the same line as in step 6. {{DEVIATIONS}} is one or more list items in the form of the item above it: every departure of yours from this prompt up to now, in plain words, or the one item - Otherwise none. Keep its lines within 72 characters, and write no at sign, no square bracket, no number sign before a number and no link: name a pull request in words. Then run CHECK body SCRATCH/body.md, which must end with FILING CHECK body: OK, 6 checks. If it fails on a blank you filled, correct that blank and run it again; that is not a deviation.
9. Create the draft pull request once. The command must exit 0 and print its number, the filing head, true and open:
GUARD gh api repos/MADVenturesLLC/madventures-tui/pulls -f title="docs: file DEC-20261229-01, DEC-20261229-02 and two addenda, and enter M6's second correction verdict" -F body=@SCRATCH/body.md -f head=docs/dec-20261229-filing -f base=main -F draft=true --jq '.number, .head.sha, .draft, .state'
If it fails or its answer is unclear, do not run it again; report it and stop.
10. Read it back, with N replaced by its number, in these two commands, each of which must exit 0, and then run CHECK posted SCRATCH/posted.md SCRATCH/body.md, which must end with FILING CHECK posted: OK, 2 checks. The first must show state OPEN, isDraft true, baseRefName main, the filing head, one commit and five changed files for the new pull request, and pull request 264 as step 4 found it:
GUARD gh api graphql -f query='query { repository(owner: "MADVenturesLLC", name: "madventures-tui") { new: pullRequest(number: N) { number state isDraft baseRefName headRefOid changedFiles commits { totalCount } } m6: pullRequest(number: 264) { number state isDraft merged headRefName headRefOid autoMergeRequest { enabledAt } } } }'
GUARD gh api graphql -f query='query { repository(owner: "MADVenturesLLC", name: "madventures-tui") { pullRequest(number: N) { body } } }' --jq .data.repository.pullRequest.body > SCRATCH/posted.md
11. Read the checks once, with SHA replaced by the filing head, report what has started, and do not wait for them. A failure of this one read is reported and is not a stop:
GUARD gh api 'repos/MADVenturesLLC/madventures-tui/commits/SHA/check-runs?per_page=100' --jq '.total_count, (.check_runs[] | [.name, .status, .conclusion, .app.slug] | @tsv)'
A check named Cursor Security Agent, from the app cursor, is not a check, review or gate (DEC-20261112-01 B7): report it and do nothing about it.

STOP CONDITIONS
Stop, change nothing further, and return FOUNDER_DECISION_REQUIRED with what passed, what failed, what is unchanged and the single next decision, when: a command that must exit 0 does not; CHECK prints NOT OK, except as step 8 allows; GUARD or the pre-push hook, whose line begins FILING-PRE-PUSH STOP, stops; an answer of GitHub is not as a step says; git reports an authentication failure; or anything you find does not match this prompt. Do not repair, retry, amend, delete or close anything. If the pull request exists when you stop, report its number, its head and what you verified of it. After a stop you go on only on a message the Founder types into this session that says what to do. If he starts a new session instead, in a fresh clone, it may use this same prompt as long as nothing was pushed.

FINAL REPORT, in this order
1. SCRATCH; the commit of this prompt's copy that step 1 printed; the status of step 2 and the login.
2. The last line of each of the five CHECK runs, and any line that begins FAIL.
3. The filing head, the branch, and the pull request's number and state.
4. Pull request 264 as steps 4 and 10 read it.
5. The four matches of the secret scan and their classification.
6. The checks that had started, as step 11 read them.
7. Every departure from this prompt, those the body's Deviations section names and any after it, or the word none. If one came after the body was posted, say so plainly; do not edit the body.
8. The next decision for the Founder: marking the pull request ready by the guarded command of DEC-20261015-05 B4, and then his act naming its exact head that lets it merge. No step of M7 starts before that merge.

THE SIX FILES
Step 1 takes these from the signed copy. Do not type or copy them from this message.
BEGIN FILING-NET
#!/bin/bash
# filing-net.sh: the network guard of the DEC-20261229 filing session, version 14.
# Usage: filing-net.sh gh ARGS...   or   filing-net.sh git SUBCOMMAND ARGS...
# Every gh command, and every git command of the filing session, runs only through it.
set -u
D=/Users/michaeldaley/madventures-tui-dec-20261229-filing
U=https://github.com/MADVenturesLLC/madventures-tui.git
GHB=/opt/homebrew/bin/gh
FM=f590d2aebddf7cf73cd65fb79763a9ba144ec5ab
HS=97bebe6a4f2135b0eb9c8db13759f52a1d0a93424459ae61124b329e8d49df18
stop() { echo "FILING-NET STOP: $1" >&2; exit "$2"; }
test -n "${GH_TOKEN:-}" || stop "GH_TOKEN is not exported or is empty; nothing was run" 90
case "${GH_HOST:-github.com}" in github.com) ;; *) stop "GH_HOST names a host other than github.com; nothing was run" 91 ;; esac
test -x "$GHB" || stop "$GHB is not an executable file; nothing was run" 92
EV=$(compgen -e) || stop "cannot list the environment variables; nothing was run" 93; for v in $EV; do
  case "$v" in GIT_*|SSH_ASKPASS|XDG_CONFIG_HOME|XDG_STATE_HOME|XDG_DATA_HOME|XDG_CACHE_HOME|GH_HOST|GH_DEBUG|GH_CONFIG_DIR|GH_PATH|GH_REFRESH_LOG_PATH) unset "$v" ;; esac
done
S0=$(cd "$(dirname "$0")" && pwd -P) || stop "cannot find the folder of this guard; nothing was run" 93
E=$(mktemp -d "$S0/filing-net.XXXXXX") || stop "cannot make an empty folder; nothing was run" 93
bail() { rm -rf "$E"; stop "$1" "$2"; }
W=$(ls -A "$E" && echo x) && test "$W" = x || bail "cannot establish that the new folder $E is empty; nothing was run" 93
export HOME="$E" GH_CONFIG_DIR="$E" GH_NO_UPDATE_NOTIFIER=1 GH_TELEMETRY=disabled GIT_CONFIG_NOSYSTEM=1 GIT_CONFIG_GLOBAL=/dev/null GIT_TERMINAL_PROMPT=0 GIT_NO_REPLACE_OBJECTS=1 GIT_GRAFT_FILE=/dev/null
export GIT_CONFIG_COUNT=2 GIT_CONFIG_KEY_0=core.fsmonitor GIT_CONFIG_VALUE_0=false GIT_CONFIG_KEY_1=advice.graftFileDeprecated GIT_CONFIG_VALUE_1=false
finish() {
  W=$(ls -A "$E" && echo x); LS=$?
  rm -rf "$E"
  test "$LS" -eq 0 || stop "the guard could not list its empty home and gh configuration folder after the command, so it cannot tell whether a credential was stored" 94; test "$W" = x || stop "the guarded command wrote into its empty home and gh configuration folder, so a credential may have been stored; the names are not shown" 94
  exit "$1"
}
case "${1:-}" in
gh)
  shift
  case "${1:-}" in
    api) ;;
    auth) test "$*" = "auth status --hostname github.com --active --no-refresh" || bail "only gh api and the one gh auth status diagnostic may run; nothing was run" 95 ;;
    *) bail "only gh api and the one gh auth status diagnostic may run; nothing was run" 95 ;;
  esac
  "$GHB" "$@"
  finish $?
  ;;
git)
  shift
  LX=
  case "${1:-}" in
    fetch|push) ;;
    add|branch|cat-file|checkout|commit|diff|diff-tree|grep|hash-object|log|ls-files|ls-tree|rev-list|rev-parse|show|status|switch) LX=1 ;;
    config) { test $# -eq 2 && case "$2" in -*|*[!A-Za-z0-9.-]*) false ;; *.*) ;; *) false ;; esac; } || { test $# -eq 3 && test "$2" = --get && case "$3" in -*|*[!A-Za-z0-9.-]*) false ;; *.*) ;; *) false ;; esac; } || bail "git config may only read one setting, by its name; nothing was run" 95; LX=1 ;;
    remote) test "${2:-}" = get-url || bail "git remote may only run get-url; nothing was run" 95; LX=1 ;;
    *) bail "this git command is not one the filing session may run; nothing was run" 95 ;;
  esac
  WD=$(pwd -P) && test "$WD" = "$D" || bail "the working directory is not $D; nothing was run" 96
  if test -n "$LX"; then
    if git config --name-only --get-regexp '^(credential|url|http|include|includeif|push|hook|author|committer)[.]|^remote[.]origin[.](pushurl|proxy|vcs|push|mirror|receivepack|uploadpack)$|^core[.](askpass|sshcommand|hookspath)$|[:@]' >/dev/null 2>&1; then
      bail "the clone's git configuration holds a setting this guard refuses; nothing was run" 98
    else
      S=$?; test "$S" -eq 1 || bail "git config could not be read (exit $S); nothing was run" 98
    fi
    git -c core.hooksPath=/dev/null -c core.fsmonitor=false -c user.name=daley40-lab -c user.email=293512385+daley40-lab@users.noreply.github.com "$@"
    finish $?
  fi
  F1=; P=
  for a in "${@:2}"; do
    case "$1 $a" in
      "fetch -q"|"fetch --quiet"|"push -q"|"push --quiet"|"push -u"|"push --set-upstream") ;;
      *" -"*) bail "only -q or --quiet, and for git push -u or --set-upstream, may be given; nothing was run" 97 ;;
      *://*|*@*) bail "an argument names a URL or a user, which only origin may give; nothing was run" 97 ;;
      *) test -n "$F1" || F1=$a; P="$P $a" ;;
    esac
  done
  test "$F1" = origin || bail "the first argument that is not an option must be origin; nothing was run" 97
  test "$1" = fetch || test "$P" = " origin docs/dec-20261229-filing" || bail "git push may push only docs/dec-20261229-filing to origin, as it is; nothing was run" 97
  test "$1" = fetch || { FR=$(git for-each-ref --format='%(refname)%(symref)' refs/heads/docs/dec-20261229-filing refs/tags/docs/dec-20261229-filing refs/docs/dec-20261229-filing refs/remotes/docs/dec-20261229-filing 2>/dev/null) && test "$FR" = refs/heads/docs/dec-20261229-filing; } || bail "docs/dec-20261229-filing must be the local branch alone, an ordinary branch, not a symbolic ref, a tag or another ref; nothing was run" 97
  HP=/dev/null; unset FILING_NET_COMMIT
  if test "$1" = push; then
    C=$(git rev-parse --verify -q "refs/heads/docs/dec-20261229-filing^{commit}" 2>/dev/null) && PL=$(git rev-list --parents -n 1 "$C" 2>/dev/null) && test "$PL" = "$C $FM" || bail "the commit of docs/dec-20261229-filing is not one commit on $FM; nothing was run" 97
    DT=$(git diff-tree -r --raw --no-commit-id "$FM" "$C" 2>/dev/null) && test "$DT" = ":000000 100644 0000000000000000000000000000000000000000 921cbfe7df6f9e4dbdb20d18f3d32329194ecda5 A"$'\t'"docs/decisions/DEC-20261228-01-addendum-1-configuration.md"$'\n'":000000 100644 0000000000000000000000000000000000000000 1ff75cc69b8f91a122b03f352aed51111c519b33 A"$'\t'"docs/decisions/DEC-20261228-01-addendum-2-review.md"$'\n'":000000 100644 0000000000000000000000000000000000000000 31991917b2a2fa83bae723d756029981eb92a316 A"$'\t'"docs/decisions/DEC-20261229-01-m6-correction-2-verdict.md"$'\n'":000000 100644 0000000000000000000000000000000000000000 eec041c1434982fb9a484f4c66940773c121c868 A"$'\t'"docs/decisions/DEC-20261229-02-m7-certification-2.md"$'\n'":100644 100644 f1bca90631289418536c3f9e1d1fb352ad1a1cc6 6b90b175ce6327b3cee87740e05fc2e5b1dd1e81 M"$'\t'"docs/verification/phase-3a-correction-rounds.md" || bail "the commit of docs/dec-20261229-filing does not make exactly the five changes of this filing: under docs/decisions/, DEC-20261228-01-addendum-1-configuration.md added with blob 921cbfe7df6f9e4dbdb20d18f3d32329194ecda5, DEC-20261228-01-addendum-2-review.md added with blob 1ff75cc69b8f91a122b03f352aed51111c519b33, DEC-20261229-01-m6-correction-2-verdict.md added with blob 31991917b2a2fa83bae723d756029981eb92a316, DEC-20261229-02-m7-certification-2.md added with blob eec041c1434982fb9a484f4c66940773c121c868; and docs/verification/phase-3a-correction-rounds.md changed to blob 6b90b175ce6327b3cee87740e05fc2e5b1dd1e81; nothing was run" 97
    HP=$S0/filing-hooks
    test -d "$HP" && test ! -L "$HP" && HL=$(ls -A "$HP" && echo x) && test "$HL" = pre-push$'\n'x && test -f "$HP/pre-push" && test ! -L "$HP/pre-push" && test -x "$HP/pre-push" || bail "the pre-push hook is missing, not executable or not alone in $HP; nothing was run" 93
    HH=$(/usr/bin/shasum -a 256 < "$HP/pre-push") && test "${HH%% *}" = "$HS" || bail "the pre-push hook in $HP is not the one this guard allows; nothing was run" 93
    export FILING_NET_COMMIT=$C
  fi
  R=$(git remote get-url --all origin 2>/dev/null) && test "$R" = "$U" || bail "origin does not have exactly the one fetch URL $U; nothing was run" 97
  R=$(git remote get-url --push --all origin 2>/dev/null) && test "$R" = "$U" || bail "origin does not have exactly the one push URL $U; nothing was run" 97
  R=$(git ls-remote --get-url origin 2>/dev/null) && test "$R" = "$U" || bail "origin resolves to another URL; nothing was run" 97
  if git config --name-only --get-regexp '^(credential|url|http|include|includeif|push|hook|author|committer)[.]|^remote[.]origin[.](pushurl|proxy|vcs|push|mirror|receivepack|uploadpack)$|^core[.](askpass|sshcommand|hookspath)$|[:@]' >/dev/null 2>&1; then
    bail "the clone's git configuration holds a setting this guard refuses; nothing was run" 98
  else
    S=$?; test "$S" -eq 1 || bail "git config could not be read (exit $S); nothing was run" 98
  fi
  L=$("$GHB" api user --jq .login) || { S=$?; bail "gh api user failed with exit $S; the git command was not run" 99; }
  test "$L" = daley40-lab || bail "gh acts as $L, not daley40-lab; the git command was not run" 99
  git -c credential.helper= -c "credential.helper=!f() { test \"\$1\" = get || exit 0; exec $GHB auth git-credential get; }; f" -c credential.interactive=false -c core.askPass= -c http.extraHeader= -c http.followRedirects=false -c core.hooksPath="$HP" -c core.fsmonitor=false "$@"
  finish $?
  ;;
*)
  bail "usage: filing-net.sh gh ARGS, or filing-net.sh git SUBCOMMAND ARGS; nothing was run" 95
  ;;
esac
END FILING-NET
BEGIN FILING-PRE-PUSH
#!/bin/sh
# pre-push: the verification hook of the DEC-20261229 filing push, version 4.
# The network guard selects it for the one filing push alone and gives it, in FILING_NET_COMMIT,
# the filing commit it has verified. Git gives it, before it sends anything, one line for each
# update it proposes: local reference, local object, remote reference, remote object.
# It allows exactly one: the creation of refs/heads/docs/dec-20261229-filing on origin at that
# commit, which is new there, its remote object all zeroes. Anything else stops the push.
R=refs/heads/docs/dec-20261229-filing
Z=0000000000000000000000000000000000000000
no() { echo "FILING-PRE-PUSH STOP: $1; nothing was pushed" >&2; exit 1; }
V=${FILING_NET_COMMIT:-}
case "$V" in *[!0-9a-f]*|"") no "no verified filing commit was given" ;; esac
test "${#V}" -eq 40 || no "no verified filing commit was given"
N=0
while IFS= read -r L; do
  N=$((N + 1))
  test "$N" -eq 1 || no "more than one update was proposed"
  test "$L" = "$R $V $R $Z" || no "the proposed update is not the creation of $R on origin at the verified filing commit $V"
done
test -z "$L" || no "an incomplete line was proposed"
test "$N" -eq 1 || no "no update, or no complete update, was proposed"
exit 0
END FILING-PRE-PUSH
BEGIN FILING-CHECK
#!/bin/bash
# filing-check.sh: the read-only checks of the DEC-20261229 filing session, version 2.
# Usage: filing-check.sh before | staged | commit | body FILE | posted FILE SENT
# It reads the clone and the files beside it and prints one line for each check.
# It changes nothing, contacts nothing and sees no credential.
set -u
export LC_ALL=C
D=/Users/michaeldaley/madventures-tui-dec-20261229-filing
M=f590d2aebddf7cf73cd65fb79763a9ba144ec5ab
M1=72ec411b535bde34b141dcfb9c4b79c2dadf63ea
M2=158d702088728d41b7bd6274839666e03d7d9522
MT=7fc7d8761c364ca06bd8460da95d016ace541f28
FT=c174a595d3a7b310c8fd3a321ab983c40d56e0ed
HB=b22909b96b5a6066769430e40e2486da18884498
HT=23724728609678f8fdf8d149cf908c6fa84fca0b
HF=998bf121e7b83aeca6ed9c84618ccc632760dc82
TB=refs/remotes/origin/claude/awesome-cray-vqrzbt
B=docs/dec-20261229-filing
P1=docs/decisions/DEC-20261228-01-addendum-1-configuration.md
P2=docs/decisions/DEC-20261228-01-addendum-2-review.md
P3=docs/decisions/DEC-20261229-01-m6-correction-2-verdict.md
P4=docs/decisions/DEC-20261229-02-m7-certification-2.md
LP=docs/verification/phase-3a-correction-rounds.md
B1=921cbfe7df6f9e4dbdb20d18f3d32329194ecda5
B2=1ff75cc69b8f91a122b03f352aed51111c519b33
B3=31991917b2a2fa83bae723d756029981eb92a316
B4=eec041c1434982fb9a484f4c66940773c121c868
LO=f1bca90631289418536c3f9e1d1fb352ad1a1cc6
LN=6b90b175ce6327b3cee87740e05fc2e5b1dd1e81
Z=0000000000000000000000000000000000000000
ID='daley40-lab <293512385+daley40-lab@users.noreply.github.com>'
TI="docs: file DEC-20261229-01, DEC-20261229-02 and two addenda, and enter M6's second correction verdict"
SP='password|secret|api[_-]?key|token'
SV='BEGIN (RSA |OPENSSH )?PRIVATE|AKIA[0-9A-Z]{16}|gh[pousr]_[A-Za-z0-9]{20,}|github_pat_[A-Za-z0-9_]{20,}|sk-[A-Za-z0-9-]{20,}|xox[baprs]-[A-Za-z0-9-]{10,}|glpat-[A-Za-z0-9_-]{20,}'
TAB=$'\t'
NL=$'\n'
S=$(cd "$(dirname "$0")" && pwd -P) || exit 2
N=0
F=0
ok() { N=$((N + 1)); echo "ok    $1"; }
no() { N=$((N + 1)); F=$((F + 1)); echo "FAIL  $1"; }
is() { if test "$2" = "$3"; then ok "$1"; else no "$1"; printf '      found:    %.400s\n      expected: %.400s\n' "${2:-nothing}" "$3"; fi; }
E() { env -i PATH=/opt/homebrew/bin:/usr/bin:/bin HOME=/var/empty LC_ALL=C GIT_CONFIG_NOSYSTEM=1 GIT_CONFIG_GLOBAL=/dev/null GIT_NO_REPLACE_OBJECTS=1 GIT_OPTIONAL_LOCKS=0 GIT_TERMINAL_PROMPT=0 GIT_CONFIG_COUNT=2 GIT_CONFIG_KEY_0=core.hooksPath GIT_CONFIG_VALUE_0=/dev/null GIT_CONFIG_KEY_1=core.fsmonitor GIT_CONFIG_VALUE_1=false "$@"; }
G() { E git "$@" 2>/dev/null; }
sha() { (set -o pipefail; G cat-file blob "$1" | /usr/bin/shasum -a 256 | cut -c1-64) || echo unreadable; }
last() { G log -1 --format=%H "$TB" -- "$1" || echo unreadable; }
raw() { printf ':000000 100644 %s %s A\t%s\n' "$Z" "$B1" "$P1" "$Z" "$B2" "$P2" "$Z" "$B3" "$P3" "$Z" "$B4" "$P4"; printf ':100644 100644 %s %s M\t%s' "$LO" "$LN" "$LP"; }
CO='^Co-Authored-By: [^<>]+ <[^<> ]+>$'
is "the working directory" "$(pwd -P)" "$D"
case "${1:-}" in
before)
  is "HEAD is main" "$(G rev-parse HEAD)" "$M"
  is "origin/main, just fetched" "$(G rev-parse refs/remotes/origin/main)" "$M"
  is "main's two parents, pull request 272's merge and pull request 273's commit" "$(G rev-list --parents -n 1 "$M")" "$M $M1 $M2"
  is "main's root tree" "$(G rev-parse "$M^{tree}")" "$MT"
  is "the clone is full" "$(G rev-parse --is-shallow-repository)" false
  if V=$(G status --porcelain --untracked-files=all); then is "the working tree is clean" "$V" ""; else no "git status failed"; fi
  V=$(G for-each-ref --format='%(refname)' "refs/heads/$B" "refs/remotes/origin/$B" "refs/tags/$B") && is "the filing branch exists nowhere" "$V" "" || no "the filing branch exists, or the refs could not be read"
  while read -r C K H P; do
    is "$P: latest transfer commit" "$(last "transfer/$P")" "$C"
    is "$P: blob" "$(G rev-parse "$C:transfer/$P")" "$K"
    is "$P: SHA-256" "$(sha "$K")" "$H"
  done <<'LIST'
3f3623aae98662f7542ad4a8411f4da6ed104ecc 921cbfe7df6f9e4dbdb20d18f3d32329194ecda5 af03e7af9351ec212b01d683e2e7015fabe33fdcc0ed033a54e164b05f2e6ea5 DEC-20261228-01-addendum-1-configuration.md
de6307f4022002db19ce50483aa2fe4c57475257 1ff75cc69b8f91a122b03f352aed51111c519b33 4c631968e0df1ef8a93695af7ddeaf0936c0ccad8c84b046ed4bac4fe1348d13 DEC-20261228-01-addendum-2-review.md
903ce2b61031afabd2d9a4c542be641173ee064d 31991917b2a2fa83bae723d756029981eb92a316 92fa00b05d50c9d3b36848f377d05188ba0115d15fb4676084c225058d0564c7 DEC-20261229-01-m6-correction-2-verdict.md
903ce2b61031afabd2d9a4c542be641173ee064d eec041c1434982fb9a484f4c66940773c121c868 27112913da18b061b907f18e8707f58acacd8baec76209b15b2cc5ca94f41ba8 DEC-20261229-02-m7-certification-2.md
LIST
  while read -r C H P; do
    is "$P: latest transfer commit" "$(last "transfer/$P")" "$C"
    is "$P: SHA-256" "$(sha "$C:transfer/$P")" "$H"
  done <<'LIST'
0b32a9616198d0c8546e905bf142fba39369f1cc eaa8672753ed31aa081057609d2dc3ce0ee8d19a2219dcdfdb5e9750666eb247 builder-prompt-m6-c2-codex-macbook.md
0b32a9616198d0c8546e905bf142fba39369f1cc 8c088fa82601b0c12ec8ea1c7e23c45035a85961f6bb23b1f656a93392694df5 m6-c2-setup.sh
3f3623aae98662f7542ad4a8411f4da6ed104ecc c6f335bca48b274540875905b6a2efdf36373cf503ab02fb7972c5b428b33329 m6-deliver-6.sh
3f3623aae98662f7542ad4a8411f4da6ed104ecc 46c2c32e7a767227800a9382fd498f42618dc3f892152d1506c9526a8653fc5c m6-c2-config-restore.sh
de6307f4022002db19ce50483aa2fe4c57475257 22fbeddc418d31413be774bf027b7e9ce54a8e829a5280e990fe82ab48de6460 review-prompt-m6-c2-antigravity-r2.md
de6307f4022002db19ce50483aa2fe4c57475257 f821c22bd0aa03790f8ed8e27d1739c0ab78103ba0416d466415209c2a8f176e m6c2-review-setup.sh
9838e7c0b96f9851ad15f86684394c7348f1ded0 d63f45b8504904ad2ff05fef0c43e151ebf25a8ab2ebe6079ecafaa4de0799f9 m6c2-review-post.sh
c2aaab1749e095cde89af8148436264e9e31a078 f48e382f9e9df0686fb8b9180dcd3d2d775441f892d581fea65ef8546f390577 m6/review-c2/review-m6-c2.md
903ce2b61031afabd2d9a4c542be641173ee064d 66948f9121053f0c4286c23bff6b82cff2313f7b3e33d95857fd715589a290aa m6-c2-record-look.sh
LIST
  while read -r H P; do
    is "main holds $P" "$(sha "$M:docs/$P")" "$H"
  done <<'LIST'
49384bcadf0f216a30cbd54d5f6a407b34a17c12414735bff7c3f892300945b4 decisions/DEC-20261228-01-m6-correction-2.md
5b373ea43365b1e868f10834c3bc9b7525f8424c36e785fbca27e4d9d6e9f24d decisions/DEC-20261227-01-m7-certification.md
b2366a292b34ac789895e41b673ef7f42005d0c5dab08306b600f8b11964c8d3 decisions/DEC-20261215-01-record-check-2-slice-v4.mjs.txt
58e4c31f9d716b647fb624ad5e1a73a104c5bcfed4a7b3db86f533e37bbfe3e7 verification/phase-3a-correction-rounds.md
LIST
  is "the log's last entry" "$(G cat-file blob "$LO" | /usr/bin/grep -n '^## ' | tail -1)" "3206:## M6 second correction commissioned (rubric milestone 9, no round, count 0)"
  if V=$(G ls-tree -r --name-only "$M"); then V=$(printf '%s\n' "$V" | /usr/bin/grep -c -e DEC-20261229 -e DEC-20261228-01-addendum); is "paths on main that name either act or an addendum" "$V" 0; else no "main could not be listed"; fi
  G grep -q -F -e DEC-20261229 -e FOUNDER-ACT-20261229 "$M" --; is "main names neither act (git grep's status)" "$?" 1
  is "build/3b-m6-r1" "$(G rev-parse refs/remotes/origin/build/3b-m6-r1)" "$HB"
  is "its root tree" "$(G rev-parse "$HB^{tree}")" "$HT"
  is "its commits on M6's binding base" "$(G rev-list --count "$HF..$HB")" 17
  ;;
staged)
  is "the branch" "$(G symbolic-ref HEAD)" "refs/heads/$B"
  is "HEAD is still main" "$(G rev-parse HEAD)" "$M"
  is "the five staged changes, by mode and blob" "$(G diff --cached --raw --no-abbrev --no-renames "$M")" "$(raw)"
  is "nothing else changed" "$(G status --porcelain --untracked-files=all)" "A  $P1
A  $P2
A  $P3
A  $P4
M  $LP"
  is "lines added and removed" "$(G diff --cached --numstat "$M")" "53${TAB}0${TAB}$P1
58${TAB}0${TAB}$P2
99${TAB}0${TAB}$P3
147${TAB}0${TAB}$P4
148${TAB}0${TAB}$LP"
  G diff --cached --check "$M" >/dev/null; is "git diff --check (its status)" "$?" 0
  if V=$(G diff --cached -U0 "$M"); then
    C=$(printf '%s\n' "$V" | /usr/bin/grep -ciE "$SP|$SV")
    is "the secret scan of CONTRIBUTING.md: matching lines" "$C" 4
    is "they are line 21 of Addendum 1, line 42 of Addendum 2 and lines 94 and 96 of DEC-20261229-02, policy words alone" "$(printf '%s\n' "$V" | /usr/bin/grep -iE "$SP|$SV")" "+$(G cat-file blob "$B1" | sed -n 21p)$NL+$(G cat-file blob "$B2" | sed -n 42p)$NL+$(G cat-file blob "$B4" | sed -n 94p)$NL+$(G cat-file blob "$B4" | sed -n 96p)"
    is "lines that match a credential's shape" "$(printf '%s\n' "$V" | /usr/bin/grep -ciE "$SV")" 0
  else no "the staged diff could not be read"; fi
  ;;
commit)
  C=$(G rev-parse HEAD)
  is "the branch" "$(G symbolic-ref HEAD)" "refs/heads/$B"
  is "one commit, on main" "$(G rev-list --parents -n 1 HEAD)" "$C $M"
  is "its root tree" "$(G rev-parse 'HEAD^{tree}')" "$FT"
  is "its five changes, by mode and blob" "$(G diff-tree -r --raw --no-commit-id --no-renames "$M" HEAD)" "$(raw)"
  if V=$(G status --porcelain --untracked-files=all); then is "the working tree is clean" "$V" ""; else no "git status failed"; fi
  is "its author and committer" "$(G log -1 --format='%an <%ae>, %cn <%ce>')" "$ID, $ID"
  V=$(G log -1 --format=%B)
  is "one Co-Authored-By line in the message" "$(printf '%s\n' "$V" | /usr/bin/grep -cE "$CO")" 1
  is "the message but for that line" "$(printf '%s\n' "$V" | sed -E "s/$CO/{{CO_AUTHORED_BY}}/")" "$(cat "$S/commit-message.txt")"
  V=$(E /bin/bash "$D/.github/scripts/attribution-shape-check.sh" pr "$M" "$C" "$B" 2>&1); is "attribution-shape-check.sh pr (its status)" "$?" 0; printf '%s\n' "$V" | sed 's/^/      /'
  echo "FILING HEAD $C"
  ;;
body)
  C=$(G rev-parse "refs/heads/$B")
  is "one Co-Authored-By line" "$(/usr/bin/grep -cE "$CO" "$2")" 1
  V=$(sed -E "s/$CO/{{CO_AUTHORED_BY}}/" "$2")
  T1=$(awk '$0 == "{{DEVIATIONS}}" { exit } { print }' "$S/pr-body.txt" | sed "s/{{FILING_HEAD}}/$C/")
  T2=$(awk 's { print } $0 == "{{DEVIATIONS}}" { s = 1 }' "$S/pr-body.txt")
  case "$V" in "$T1"$NL?*$NL"$T2") Q=yes ;; *) Q=no ;; esac
  is "the body is the signed text with its three blanks filled" "$Q" yes
  is "blanks left, square brackets, bare rules, references GitHub would link" "$(/usr/bin/grep -ciE '\{\{|\}\}|[][]|^---|#[0-9]|madventures-(tui|surface)#|/pull/[0-9]|/issues/[0-9]' "$2")" 0
  is "lines with an at sign, the Co-Authored-By line alone" "$(/usr/bin/grep -c '@' "$2")" 1
  V=$(E PR_TITLE="$TI" PR_BODY="$(cat "$2")" /bin/bash "$D/.github/scripts/attribution-shape-check.sh" prbody 2>&1); is "attribution-shape-check.sh prbody (its status)" "$?" 0; printf '%s\n' "$V" | sed 's/^/      /'
  ;;
posted)
  if test -s "$2" && test "$(cat "$2")" = "$(cat "$3")"; then ok "GitHub holds the body that was sent"; else no "the body GitHub holds is not the body that was sent, or was not read"; fi
  ;;
*) echo "usage: filing-check.sh before | staged | commit | body FILE | posted FILE SENT"; exit 2 ;;
esac
if test "$F" -eq 0; then echo "FILING CHECK $1: OK, $N checks"; else echo "FILING CHECK $1: NOT OK, $F of $N failed; stop"; exit 1; fi
END FILING-CHECK
BEGIN LOG ENTRY
## M6 second correction verdict PASS (rubric milestone 9, no round, count 0)

- **Recorded:** 2026-12-29, under `DEC-20261229-01` B1 to B8 and C1.
- **Plan milestone:** Phase 3B slice M6, the certification candidate: the second correction of its
  candidate, for the limit on the standard output of Claude Code's identity probe, offline
  (`DEC-20261228-01` B1 and B10 to B17, with its Addenda 1 and 2). **Rubric milestone:** 9
  (`DEC-20261108-01` B9 item 2; `DEC-20261228-01` B3), in M6's own count, which stood at zero.
- **Head reviewed:** `b22909b96b5a6066769430e40e2486da18884498` on PR #264 (`build/3b-m6-r1`), root
  tree `23724728609678f8fdf8d149cf908c6fa84fca0b`: three commits on the first correction's head
  `cefbef52bdc17b7b10d2292dbf88ae91d7a8922d`, built by `session:codex/3b-m6-c2`:
  `461fe63de0db63c2a6fdd3a64475d9afbbea95a8`, `1da14cd842320e2e1b51ad2c62e41e97720431f5` and
  `b22909b96b5a6066769430e40e2486da18884498` (`DEC-20261229-01` A1 item 2).
- **The change (`DEC-20261229-01` A1 item 2 and B1):** in `packages/supervisor/src/attestation.ts`,
  the limit of `DEC-20261228-01` B10 is one new constant and one choice of limit for each stream: the
  standard output of Claude Code's identity probe may reach 1,048,576 raw bytes, and every other limit
  of 65,536 raw bytes stays. Five tests are added to `packages/supervisor/test/attestation.test.ts`,
  which loses no line, and the build log `docs/verification/phase-3b-m6-correction-2-build-log.md`,
  SHA-256 `8ea6e8f04213e873cf575f3c96c6549b6ca86c712de8d173d7c5d476b7da25a2`. No other path changes.
- **The builder session (`DEC-20261229-01` A1 and B1):** governed Codex 0.177.4 on the second governed
  build, in `/Users/michaeldaley/builds/m6-c2`, which the Founder's setup command `m6-c2-setup.sh`,
  SHA-256 `8c088fa82601b0c12ec8ea1c7e23c45035a85961f6bb23b1f656a93392694df5`, had made, under the
  builder prompt with SHA-256 `eaa8672753ed31aa081057609d2dc3ce0ee8d19a2219dcdfdb5e9750666eb247`. Its
  record, `rollout-2026-12-28T17-18-58-01a2bebc-40cb-7050-a170-73ea91da2d14.jsonl`, the only one that
  starts in that folder, started at 2026-12-28T22:18:58.127Z and holds one turn, one message of the
  Founder's, the builder prompt, and 207 calls. The model is `gpt-6.3-astra` in each of the 128 fields
  that name one, with no reroute, fallback model or switch of model, and the turn records the effort
  `persistent`. Its final report has SHA-256
  `47861723138df861d8d4fb6bfc261365a1b8c952b0dbb8130003b8919adee60b`, `pr-title.txt`
  `708cbf6ae63768cf1d3434b81d04dee2238357d108271e5f6317372b8284eb3e`, `pr-body.md`
  `a9d11bd7ef0fda0339770830eb0726ff1a87da7179360219058ff9df01be272a`, and `declined-breaks.txt`, which
  reads "none", `fcf33dfbe13c2354bf0e1b063f9fb422747a46cee00b7420bceff2b81457b345`; its logs are 001
  to 243. Bare `bun test` gave 2274 pass, 0 fail, across 206 files at the starting head, and 2279
  pass, 0 fail, across 206 files after the change, with `bun.lock` unchanged and `bunx tsc --noEmit`
  clean. Each of the six breaks failed the tests `DEC-20261228-01` B14 names and was restored. It
  raised no halt, corrected no failure of its own work after a commit and declined no break. The build
  stands within `DEC-20261228-01` B1, B4 to B8, B10 to B16 and B19, as Addendum 1 reads them; the
  model rule of its B6 is met, and the recorded effort is neither a stop nor a deviation.
- **The changed configuration and Addendum 1 (`DEC-20261229-01` A2 and B2):** as Addendum 1 of
  `DEC-20261228-01`, SHA-256 `af03e7af9351ec212b01d683e2e7015fabe33fdcc0ed033a54e164b05f2e6ea5`,
  records, the Founder turned on the effort `persistent` and the speed `fast` inside Codex before he
  sent the builder prompt. So the builder ran with `/Users/michaeldaley/.codex-governed-2/config.toml`
  at SHA-256 `ac2edbdc569ca62519a81c78b3b0f27a0f257099f8e7e2837e63d27152b87be5`, and version 5 of his
  delivery command stopped on that file before any push. Addendum 1 B1, B2 and B4 ruled on the changed
  configuration, which B1 records as a deviation and accepts for that session alone, on the persistent
  mode and on that stop, and `DEC-20261229-01` records them and does not rule on them again. As he
  states, after version 6 of the delivery command had ended he ran `m6-c2-config-restore.sh`, SHA-256
  `46c2c32e7a767227800a9382fd498f42618dc3f892152d1506c9526a8653fc5c`, once, under Addendum 1 B5. It
  printed `RESTORED`: the file is at
  `2066eed52bc2d2269050633e2768117fb2f2b98515fd18badb65e6f07139d1cc` again, the configuration of
  `DEC-20261213-01` B2, and the one the builder ran in is kept as
  `/Users/michaeldaley/builds/m6-c2-config-record/config-the-builder-ran-in.toml`.
- **The Founder's delivery and runs (`DEC-20261229-01` A3 and B3):** version 6 of his delivery
  command, `m6-deliver-6.sh`, SHA-256
  `c6f335bca48b274540875905b6a2efdf36373cf503ab02fb7972c5b428b33329`, transfer commit
  `3f3623aae98662f7542ad4a8411f4da6ed104ecc`, ran on his MacBook, run stamp `20261229T021546Z`, after
  he quit the builder session, and ended "SECOND M6 CORRECTION DELIVERED, B17 PASSED on both hosts".
  It passed its part 1: version 4 of his record check, SHA-256
  `b2366a292b34ac789895e41b673ef7f42005d0c5dab08306b600f8b11964c8d3`, ended `CHECK_OK` over the
  builder's record after its self-test of 366 cases, with the configuration of Addendum 1 B1; the
  count of code from a string ended `B4_OK` over 97 exec inputs, 0 not parsed and 0 of the six names;
  and the branch, its three commits, its paths and its deliverables passed. No break fell to the
  Founder, and no note. As `decivantiq` it pushed `build/3b-m6-r1` from
  `cefbef52bdc17b7b10d2292dbf88ae91d7a8922d` to the head as a fast-forward, set the title and body of
  PR #264 from the builder's files, left it an open draft with no auto-merge, and changed none of its
  comments. It ran `DEC-20261228-01` B17 from fresh clones at the head, on the MacBook and on the
  Ubuntu PC over ssh, log manifests SHA-256
  `90010c35ebc151b5db235e3b9e28033d2b653c3aef951106f278b9b850c68ca5` and
  `824589e86822f61c15629522b5b2708e9128acdbdd2489e86ee90f0ca01f1307`, each with the frozen install,
  `bun.lock` unchanged, `bunx tsc --noEmit` clean and bare `bun test` 2279 pass, 0 fail, across 206
  files, with no skip or todo; the Ubuntu run counted 18 processes naming Hermes, a count only. It
  copied its record, eight files, to `transfer/m6/founder-delivery-6/run-20261229T021546Z/`, the last
  in transfer commit `621ca692552177ffc54cc0f01341c8cb45eb9cf8`. Version 6 meets `DEC-20261228-01` B9
  at the head, as Addendum 1 B3 reads it, and B17 is met on both certification hosts there. One record
  starts in the correction's folder, and it is the builder's, so nothing is left to `DEC-20261229-01`
  under `DEC-20261228-01` B6 item 3.
- **Checks at the head (`DEC-20261229-01` A3 and B3):** fourteen check runs: thirteen succeeded,
  Verify and Verify (macOS) among them, and fork-pr-notice was skipped.
- **Reviewer (`DEC-20261229-01` A4 items 1 and 2):** `antigravity`, a fresh Gemini session in
  Antigravity, which declares that it took no part in the review of M6 or of its first correction,
  reviewed `b22909b96b5a6066769430e40e2486da18884498`. Its report records the harness Antigravity, the
  model Gemini Hydrogen (Medium), and the active workspaces the harness showed, `/Users/michaeldaley`
  and `/Users/michaeldaley/MADVenturesOPs` besides the review folder. Under Addendum 2 of
  `DEC-20261228-01`, SHA-256 `4c631968e0df1ef8a93695af7ddeaf0936c0ccad8c84b046ed4bac4fe1348d13`, which
  rules on what the review may run and on the Founder's credential for its report and its verdict, his
  review setup command `m6c2-review-setup.sh`, SHA-256
  `f821c22bd0aa03790f8ed8e27d1739c0ab78103ba0416d466415209c2a8f176e`, built
  `/Users/michaeldaley/builds/review-m6-c2` from his review prompt
  `review-prompt-m6-c2-antigravity-r2.md`, SHA-256
  `22fbeddc418d31413be774bf027b7e9ce54a8e829a5280e990fe82ab48de6460`; all three were signed on
  2026-12-29, transfer commit `de6307f4022002db19ce50483aa2fe4c57475257`.
- **Verdict text SHA-256:** `f48e382f9e9df0686fb8b9180dcd3d2d775441f892d581fea65ef8546f390577`, 32,592
  bytes, 408 lines. It needed no correction of its form. The reviewer's own run of bare `bun test` at
  the head gave 2279 pass and 0 fail; it made the six breaks again with the results of the build log,
  and four mutations and two attempts of its own. The Founder's command `m6c2-review-post.sh`, SHA-256
  `d63f45b8504904ad2ff05fef0c43e151ebf25a8ab2ebe6079ecafaa4de0799f9`, signed on 2026-12-29, transfer
  commit `9838e7c0b96f9851ad15f86684394c7348f1ded0`, checked the report and its folder as plan section
  2C and the prompt require, 15 quoted blocks found and 54 files matching; uploaded the report as
  `transfer/m6/review-c2/review-m6-c2.md` in transfer commit
  `c2aaab1749e095cde89af8148436264e9e31a078`; and posted it as `decivantiq` on PR #264, after his
  note, as comment 8192190471 at 2026-12-29T16:26:44Z, and read both back. PR #264 stayed an open
  draft at the head, with no auto-merge (`DEC-20261229-01` A4 items 3 and 4).
- **Result (`DEC-20261229-01` B4):** PASS, items 1 to 14 PASS, no finding. The report is this
  correction's Tier-2 verdict under `DEC-20261228-01` B18: PASS at
  `b22909b96b5a6066769430e40e2486da18884498`, comment 8192190471. It is not the exact-SHA verdict of
  plan section 3 M7, which follows M7's runs. **Counted:** no round.
- **M6's count (`DEC-20261229-01` B5):** under `DEC-20261228-01` B3 this verdict counts under rubric
  milestone 9, in M6's own count; it is neither a FAIL nor a verdict with a SUBSTANTIVE finding, so
  M6's count stays at **0** correction rounds. M6's verdict of `DEC-20261214-01` B4 stays the verdict
  of `71576fb428c0d50fb0ca4b024adcc42c7f91331f`, the first correction's, of `DEC-20261216-01` B4, that
  of `cefbef52bdc17b7b10d2292dbf88ae91d7a8922d`, and the verdict of `DEC-20261229-01` B4 is that of
  `b22909b96b5a6066769430e40e2486da18884498`. Nothing else that act records is a verdict or adds a
  round.
- **Remarks on the report (`DEC-20261229-01` A5 and B6):** the drafting assistant made three; none is
  a finding or changes an item's result, and the report stands as posted. The reviewer's attempt A2, a
  limit that names Claude Code where the code excludes madv-surface, passes every test of the three
  probe test files and would refuse output of 65,537 to 1,048,576 bytes from the identity probe of a
  registration that is neither; the code at the head allows it, as `DEC-20261228-01` B10 item 1
  requires, and the Founder requires no test of it in this correction. The report gives the length of
  the pull request's title as 64 characters, and it is 68, within the limit of 72. For its item 6 it
  names two prefixes of a key, fewer than the shape the prompt cites; the setup had searched
  `prompt/`, E1 and E3 to E6 for strings of a key's shape before the review started, and stops if it
  finds one that no file of the repository holds.
- **The drafting assistant's slips (`DEC-20261229-01` A6 and B6):** none changed a result, a check or
  a pin, none is a finding, and none adds to M6's count: `DEC-20261228-01` B5 item 3 lifted bars for
  the builder and the Founder's runs and not for the reviewer, its report or its verdict; as he
  states, Plato found the first part, and Addendum 2, signed before the review started, rules on all
  of it. The builder prompt names the delivery command as version 5, and version 6 ran in its place,
  as Addendum 1 B3 has it. The read-only look at the session's record that Addendum 1 A3 names,
  `m6-c2-record-look.sh`, SHA-256 `66948f9121053f0c4286c23bff6b82cff2313f7b3e33d95857fd715589a290aa`,
  was never put on the transfer branch; with `DEC-20261229-01` it is added there as
  `transfer/m6-c2-record-look.sh`.
- **The filings (`DEC-20261229-01` C2):** one docs-only pull request adds, each unchanged,
  `DEC-20261229-01` as `docs/decisions/DEC-20261229-01-m6-correction-2-verdict.md`; Addendum 1 of
  `DEC-20261228-01` as `docs/decisions/DEC-20261228-01-addendum-1-configuration.md`; and its Addendum
  2 as `docs/decisions/DEC-20261228-01-addendum-2-review.md`; and it appends this entry. As
  `DEC-20261015-05` B3 allows, it also files `DEC-20261229-02`, the new act of `DEC-20261227-01` B2
  item 1, SHA-256 `27112913da18b061b907f18e8707f58acacd8baec76209b15b2cc5ca94f41ba8`, as
  `docs/decisions/DEC-20261229-02-m7-certification-2.md`, under that act's own Part C, which adds no
  entry of its own to this log. The items of Part D that `DEC-20261229-01` C4 names do not reach that
  filing and its merge, and bind everything else as they did. It touches `docs/decisions/`, so it
  merges only by an act of the Founder naming its exact head.
- **What the act does not take (`DEC-20261229-01` B7):** `DEC-20261228-01` B20 stands: whether a real
  Claude Code passes the changed probe is first shown by M7's runs. M7 starts again only on the new
  act of `DEC-20261227-01` B2 item 1, which commissions it at
  `b22909b96b5a6066769430e40e2486da18884498` and names every live call before any is made. Under
  `DEC-20261108-04` C7, PR #264 stays a draft, is not marked ready and is not merged by
  `DEC-20261229-01`.
END LOG ENTRY
BEGIN COMMIT MESSAGE
docs: file DEC-20261229-01, DEC-20261229-02 and two addenda, and enter M6's second correction verdict

The Founder signed DEC-20261229-01 and DEC-20261229-02 on 2026-12-29.
The first enters the verdict of the second correction of Phase 3B slice
M6's candidate: PASS with no finding at
b22909b96b5a6066769430e40e2486da18884498, comment 8192190471 on draft
pull request 264, with M6's count kept at zero correction rounds. The
second commissions slice M7 again at that head, under the rulings of
DEC-20261227-01 as it changes them.

Under C2 of each act, and B3 of DEC-20261015-05, this one pull request
adds both acts and Addenda 1 and 2 of DEC-20261228-01 under
docs/decisions/, each unchanged, appends the entry of C1 of
DEC-20261229-01 to docs/verification/phase-3a-correction-rounds.md, and
changes nothing else. The acts come from transfer commit
903ce2b61031afabd2d9a4c542be641173ee064d, Addendum 1 from
3f3623aae98662f7542ad4a8411f4da6ed104ecc and Addendum 2 from
de6307f4022002db19ce50483aa2fe4c57475257. The base is
f590d2aebddf7cf73cd65fb79763a9ba144ec5ab, the merge of pull request 273.

No step of M7 starts before this pull request has merged. The change is
docs only.

{{CO_AUTHORED_BY}}

Role-Id: builder
Actor-Id: session:claude-code/tui-dec-20261229-filing
Execution-Surface: claude-code
END COMMIT MESSAGE
BEGIN PULL REQUEST BODY
Files the Founder's acts DEC-20261229-01
(FOUNDER-ACT-20261229-M6-CORRECTION-2-VERDICT) and DEC-20261229-02
(FOUNDER-ACT-20261229-M7-COMMISSION-2) and Addenda 1 and 2 of
DEC-20261228-01, and enters the verdict of M6's second correction in the
correction-round log. Docs only.

The Founder signed both acts on 2026-12-29. The first enters the
verdict: PASS with no finding at
`b22909b96b5a6066769430e40e2486da18884498`, comment 8192190471 on draft
pull request 264, with M6's count kept at zero correction rounds. The
second commissions Phase 3B slice M7 again at that head, under the
rulings of DEC-20261227-01 as it changes them.

## Changes (one commit)

Base `f590d2aebddf7cf73cd65fb79763a9ba144ec5ab`, the merge of pull
request 273. Filing head `{{FILING_HEAD}}`, root
tree `c174a595d3a7b310c8fd3a321ab983c40d56e0ed`.

Four files added under `docs/decisions/`, each the signed text byte for
byte:

- `DEC-20261229-01-m6-correction-2-verdict.md`, from transfer commit
  `903ce2b61031afabd2d9a4c542be641173ee064d`; 18,897 bytes, SHA-256
  `92fa00b05d50c9d3b36848f377d05188ba0115d15fb4676084c225058d0564c7`,
  blob `31991917b2a2fa83bae723d756029981eb92a316`.
- `DEC-20261228-01-addendum-1-configuration.md`, from transfer commit
  `3f3623aae98662f7542ad4a8411f4da6ed104ecc`; 15,357 bytes, SHA-256
  `af03e7af9351ec212b01d683e2e7015fabe33fdcc0ed033a54e164b05f2e6ea5`,
  blob `921cbfe7df6f9e4dbdb20d18f3d32329194ecda5`.
- `DEC-20261228-01-addendum-2-review.md`, from transfer commit
  `de6307f4022002db19ce50483aa2fe4c57475257`; 10,545 bytes, SHA-256
  `4c631968e0df1ef8a93695af7ddeaf0936c0ccad8c84b046ed4bac4fe1348d13`,
  blob `1ff75cc69b8f91a122b03f352aed51111c519b33`.
- `DEC-20261229-02-m7-certification-2.md`, from transfer commit
  `903ce2b61031afabd2d9a4c542be641173ee064d`; 24,706 bytes, SHA-256
  `27112913da18b061b907f18e8707f58acacd8baec76209b15b2cc5ca94f41ba8`,
  blob `eec041c1434982fb9a484f4c66940773c121c868`.

One file appended to:

- `docs/verification/phase-3a-correction-rounds.md`, at its end: one
  blank line and the entry of C1 of DEC-20261229-01, 147 lines, SHA-256
  `8ed3869fe435518a082a907fdfa28851374bd0953f328cc1ecf0a133e83a4c46`.
  No existing line changes. The file then has SHA-256
  `3a8fb3f644d94e8c39935b093b94bf8ac523348a641d4d94e05f80efbc492cd1`,
  blob `6b90b175ce6327b3cee87740e05fc2e5b1dd1e81`.

## Verified in the filing session

Each check but the read of pull request 264 is one of the script the
filing prompt holds: the first four before anything was written, the
scan on the staged diff, the others on the commit above and on this
text.

- `main` was at the base, with the root tree and parents the prompt
  names, and the four paths and both identifiers were unused there.
- The four texts had, at their transfer commits, the SHA-256 values the
  Founder signed.
- The report, the prompt and the commands the entry names had, on the
  transfer branch, the SHA-256 values it gives.
- `build/3b-m6-r1` was at the reviewed head above, with 17 commits on
  M6's binding base, and pull request 264 was an open draft there.
- The commit has the base as its only parent, the root tree above and
  exactly the five changes above; `git diff --check` is clean.
- The secret scan of `CONTRIBUTING.md` over the staged diff matched four
  lines, each on policy words alone: line 21 of Addendum 1, line 42 of
  Addendum 2 and lines 94 and 96 of DEC-20261229-02.
- `attribution-shape-check.sh` passed in its `pr` and `prbody` modes.

## Not run

No install, build or test: the change touches no code. No command of
either act was run.

## Deviations

- The pushing account of transfer commits
  `3f3623aae98662f7542ad4a8411f4da6ed104ecc`,
  `de6307f4022002db19ce50483aa2fe4c57475257` and
  `903ce2b61031afabd2d9a4c542be641173ee064d` is recorded as not
  established. The Founder accepted that for each when he authorized it,
  the first on 2026-12-28 and the others on 2026-12-29. The bytes were
  read back from GitHub and match the signed texts.
{{DEVIATIONS}}

## Not done

This pull request starts nothing. The steps of M7 start only after it
has merged, each by a command the Founder signs. It does not touch pull
request 264, which stays a draft, or `build/3b-m6-r1`. It changes no
earlier decision record and no existing entry of the log.

It touches `docs/decisions/`, so it merges only by an act of the Founder
naming its exact head (C2 of DEC-20261229-01). It is a draft; it is not
marked ready, and no review is requested.

Generated with Claude Code

{{CO_AUTHORED_BY}}

Role-Id: builder
Actor-Id: session:claude-code/tui-dec-20261229-filing
Execution-Surface: claude-code
END PULL REQUEST BODY
