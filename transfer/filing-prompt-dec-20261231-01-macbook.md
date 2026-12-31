STEP: file DEC-20261231-01, the Founder's act that commissions M6's third correction, as C1 of that act names it. Paste this as the first message of a new Claude Code session that the Founder starts on his MacBook, in a terminal tab in which he has run agentgh, so that plain gh acts as daley40-lab, with claude started inside the fresh clone /Users/michaeldaley/madventures-tui-dec-20261231-01-filing, detached at the origin/main commit his clone command recorded.

You are the filing session that C1 of DEC-20261231-01 names, in MADVenturesLLC/madventures-tui. You make one docs-only commit, push one branch and open one draft pull request, and you do nothing else. The work is mechanical: every text you file is fixed below, and the checks are in a script this prompt holds. Follow the steps in their order.

ASSIGNED ROLE AND ATTRIBUTION
Role-Id: builder
Actor-Id: session:claude-code/tui-dec-20261231-01-filing
Execution-Surface: claude-code
These three trailers are already the final paragraph of the commit message and of the pull request body below. B8 of docs/decisions/DEC-20261102-02-hardening-builds.md lets a filing session the Founder names push its branch and open its draft pull request as daley40-lab.

SCOPE
One commit on main at 3e7fa811c28f87aa9ae2b7b3f55ee76b36f8580b, the merge of pull request 274, on the branch docs/dec-20261231-01-filing, with exactly two paths:
1. docs/decisions/DEC-20261231-01-m6-correction-3.md, new, mode 100644: the signed act, byte for byte, from transfer/DEC-20261231-01-m6-correction-3.md at transfer commit 007bd04806f46a42031f5252ec45b7551a447d31. It has 33,340 bytes, SHA-256 a307e173cbbff41ad15f01dacccc5670b99c9f0184cc78824afbf720a8f8b51f and git blob 24d2ce290ff6569ce599c4f72de41638ddb73465.
2. docs/verification/phase-3a-correction-rounds.md, appended to and otherwise unchanged: one blank line, then the entry of C1 of the act, which is entry.md below, 106 lines, 9,440 bytes, SHA-256 d7df0d80dcb0b893936c9c8bf7993b01c095e22fb482f75dd7c877ea8c47a75a.
The commit's root tree is 9dc638ab6419072d1805c771dcf0ab52094a772b. One tree is one set of bytes, so a commit with that tree holds exactly this filing and nothing else.
Not in scope, and barred: any other path; an edit of the act or the entry; a push to main, to build/3b-m6-r1 or to claude/awesome-cray-vqrzbt; a forced push; any change to pull request 264 or to any other pull request; marking the new pull request ready, merging it, requesting a review, re-running a job, resolving a thread or posting a comment; any command of the act, its setup command and its delivery command included; any install, build or test; any change of a setting of this host.

HOW YOU WORK
- Read AGENTS.md in full first. It binds you, read with the B8 above.
- GUARD stands for /bin/bash SCRATCH/filing-net.sh and CHECK for /bin/bash SCRATCH/filing-check.sh, where SCRATCH is the folder that step 1 prints; write each path out in full.
- Run every gh command, and every git command but those inside the command of step 1 and inside CHECK, only as GUARD gh ... or GUARD git .... GUARD needs GH_TOKEN exported in this tab and never prints it. It allows gh api and one gh auth status, git fetch from origin, one git push, of this branch at this commit alone, and local git commands. It stops with a line that begins FILING-NET STOP and a status from 90 to 99.
- Three gates. Do not commit before CHECK staged has printed OK. Do not push before CHECK commit has printed OK. Do not create the pull request before CHECK body has printed OK. Read each result before you pass its gate. Apart from these gates and the order of the steps, you may run read-only commands together or in parallel, and that is not a deviation.
- Never pipe the output of a GUARD command into another command, because the pipeline hides its status.
- Read a pull request only with the GraphQL queries below and never with a REST path that holds pulls/ and a number: after such a read gh 2.107.0, run by an agent, writes into its home folder, and GUARD then stops with 94.
- On any 401 from gh after the first command of step 2, run GUARD gh auth status --hostname github.com --active --no-refresh >/dev/null 2>&1 once, report its status and stop. No retry, no other credential, no keyring, no env -u GH_TOKEN. Do not look for how gh gets its credential, list no environment variables, and never print a token.
- Write only the two paths of SCOPE in the clone, and working files only in SCRATCH. Use no MCP server, start no other agent, fetch no web page, run no process listing, and read no earlier session or memory.

STEPS
1. In the clone, run this one command as it stands. It takes the six files of this prompt from its signed copy on the transfer branch, which the clone already holds, and checks each one's SHA-256. It must end with FILES READY and the path of SCRATCH.
/bin/bash -c 'set -eu; export LC_ALL=C; cd /Users/michaeldaley/madventures-tui-dec-20261231-01-filing; G() { env -i PATH=/opt/homebrew/bin:/usr/bin:/bin HOME=/var/empty GIT_CONFIG_NOSYSTEM=1 GIT_CONFIG_GLOBAL=/dev/null GIT_NO_REPLACE_OBJECTS=1 git -c core.hooksPath=/dev/null -c core.fsmonitor=false "$@"; }; P=transfer/filing-prompt-dec-20261231-01-macbook.md; Q=$(G log -1 --format=%H origin/claude/awesome-cray-vqrzbt -- "$P"); S=$(mktemp -d /tmp/dec-20261231-01-filing.XXXXXX); mkdir "$S/filing-hooks"; G show "$Q:$P" > "$S/prompt.md"; X() { if test "$(sed -n "$1p" "$S/prompt.md")" = "BEGIN $3" && test "$(sed -n "$2p" "$S/prompt.md")" = "END $3" && sed -n "$(($1 + 1)),$(($2 - 1))p" "$S/prompt.md" > "$S/$4" && test "$(/usr/bin/shasum -a 256 < "$S/$4" | cut -c1-64)" = "$5"; then :; else echo "STOP: $4 is not the signed text"; exit 1; fi; }; X 69 168 "FILING-NET" filing-net.sh 2a37970ea830a1205a31d4cc1b992a60dc98a3fb78314464936d9e8ea6a93589; X 169 192 "FILING-PRE-PUSH" filing-hooks/pre-push 5ebbcc0c996a04bce7b710f0d1046287124177a0ff59822ecb5a09d605869dd1; X 193 320 "FILING-CHECK" filing-check.sh 2650d75f46fc8cd2e82c04c72d0be21a68a17856e888ae3625e396b2cd00da60; X 321 428 "LOG ENTRY" entry.md d7df0d80dcb0b893936c9c8bf7993b01c095e22fb482f75dd7c877ea8c47a75a; X 429 456 "COMMIT MESSAGE" commit-message.txt 0609718b11bff3e6d3c9192541a2c0d074cd61d196e7029768faf9a4656db692; X 457 540 "PULL REQUEST BODY" pr-body.txt da5f4ddcda3e277b0e550c508d37293dc26c6c5287e522e226308d0daf9b7d2a; chmod 755 "$S/filing-hooks/pre-push"; echo "FILES READY in $S, from commit $Q"'
2. Run GUARD gh auth status --hostname github.com --active --no-refresh >/dev/null 2>&1 and read only its status, which must be 0. Then run GUARD gh api user --jq .login, which must print daley40-lab.
3. Run GUARD git fetch origin. Then run CHECK before. It must end with FILING CHECK before: OK, 27 checks. It confirms that main is the base above with its tree and parents; that the act, the three texts of its A8 and the record check A8 names have their signed SHA-256 values; that the act's path and identifier are unused on main; that the log is the one this entry follows; that the filing branch exists nowhere; and that build/3b-m6-r1 is at b22909b96b5a6066769430e40e2486da18884498.
4. Run this query, which must exit 0 and show number 264, state OPEN, isDraft true, merged false, headRefName build/3b-m6-r1, headRefOid b22909b96b5a6066769430e40e2486da18884498 and autoMergeRequest null:
GUARD gh api graphql -f query='query { repository(owner: "MADVenturesLLC", name: "madventures-tui") { pullRequest(number: 264) { number state isDraft merged headRefName headRefOid autoMergeRequest { enabledAt } } } }'
5. Make the change with these commands, each of which must exit 0, and then run CHECK staged, which must end with FILING CHECK staged: OK, 8 checks:
GUARD git switch -c docs/dec-20261231-01-filing
GUARD git show 007bd04806f46a42031f5252ec45b7551a447d31:transfer/DEC-20261231-01-m6-correction-3.md > docs/decisions/DEC-20261231-01-m6-correction-3.md
/bin/bash -c '{ echo; cat SCRATCH/entry.md; } >> docs/verification/phase-3a-correction-rounds.md'
GUARD git add docs/decisions/DEC-20261231-01-m6-correction-3.md docs/verification/phase-3a-correction-rounds.md
CHECK staged includes the secret scan CONTRIBUTING.md requires before a commit. It expects no match; any match is a stop.
6. With your file tool, write SCRATCH/commit.md: the text of SCRATCH/commit-message.txt, with the line {{CO_AUTHORED_BY}} replaced by the one Co-Authored-By line your tooling gives for a commit, and nothing else changed or added; leave out any other line your tooling would add. Then run GUARD git commit -q -F SCRATCH/commit.md, and then CHECK commit, which must end with FILING CHECK commit: OK, 10 checks, and prints FILING HEAD and the commit's 40-character SHA. If CHECK commit does not print OK, stop; do not amend.
7. Run GUARD git push -u origin docs/dec-20261231-01-filing. If it is refused, stop and report its text; do not retry.
8. With your file tool, write SCRATCH/body.md: the text of SCRATCH/pr-body.txt with three blanks filled and nothing else changed. {{FILING_HEAD}} is the SHA CHECK commit printed. {{CO_AUTHORED_BY}} is the same line as in step 6. {{DEVIATIONS}} is one or more list items in the form of the item above it: every departure of yours from this prompt up to now, in plain words, or the one item - Otherwise none. Keep its lines within 72 characters, and write no at sign, no square bracket, no number sign before a number and no link: name a pull request in words. Then run CHECK body SCRATCH/body.md, which must end with FILING CHECK body: OK, 6 checks. If it fails on a blank you filled, correct that blank and run it again; that is not a deviation.
9. Create the draft pull request once. The command must exit 0 and print its number, the filing head, true and open:
GUARD gh api repos/MADVenturesLLC/madventures-tui/pulls -f title="docs: file DEC-20261231-01 and enter M6's third correction" -F body=@SCRATCH/body.md -f head=docs/dec-20261231-01-filing -f base=main -F draft=true --jq '.number, .head.sha, .draft, .state'
If it fails or its answer is unclear, do not run it again; report it and stop.
10. Read it back, with N replaced by its number, in these two commands, each of which must exit 0, and then run CHECK posted SCRATCH/posted.md SCRATCH/body.md, which must end with FILING CHECK posted: OK, 2 checks. The first must show state OPEN, isDraft true, baseRefName main, the filing head, one commit and two changed files for the new pull request, and pull request 264 as step 4 found it:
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
5. The secret scan's result: no matching line, as CHECK staged read it.
6. The checks that had started, as step 11 read them.
7. Every departure from this prompt, those the body's Deviations section names and any after it, or the word none. If one came after the body was posted, say so plainly; do not edit the body.
8. The next decision for the Founder: marking the pull request ready by the guarded command of DEC-20261015-05 B4, and then his act naming its exact head that lets it merge. The correction's builder session does not start before that merge.

THE SIX FILES
Step 1 takes these from the signed copy. Do not type or copy them from this message.
BEGIN FILING-NET
#!/bin/bash
# filing-net.sh: the network guard of the DEC-20261231-01 filing session, version 15.
# Usage: filing-net.sh gh ARGS...   or   filing-net.sh git SUBCOMMAND ARGS...
# Every gh command, and every git command of the filing session, runs only through it.
set -u
D=/Users/michaeldaley/madventures-tui-dec-20261231-01-filing
U=https://github.com/MADVenturesLLC/madventures-tui.git
GHB=/opt/homebrew/bin/gh
FM=3e7fa811c28f87aa9ae2b7b3f55ee76b36f8580b
HS=5ebbcc0c996a04bce7b710f0d1046287124177a0ff59822ecb5a09d605869dd1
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
  test "$1" = fetch || test "$P" = " origin docs/dec-20261231-01-filing" || bail "git push may push only docs/dec-20261231-01-filing to origin, as it is; nothing was run" 97
  test "$1" = fetch || { FR=$(git for-each-ref --format='%(refname)%(symref)' refs/heads/docs/dec-20261231-01-filing refs/tags/docs/dec-20261231-01-filing refs/docs/dec-20261231-01-filing refs/remotes/docs/dec-20261231-01-filing 2>/dev/null) && test "$FR" = refs/heads/docs/dec-20261231-01-filing; } || bail "docs/dec-20261231-01-filing must be the local branch alone, an ordinary branch, not a symbolic ref, a tag or another ref; nothing was run" 97
  HP=/dev/null; unset FILING_NET_COMMIT
  if test "$1" = push; then
    C=$(git rev-parse --verify -q "refs/heads/docs/dec-20261231-01-filing^{commit}" 2>/dev/null) && PL=$(git rev-list --parents -n 1 "$C" 2>/dev/null) && test "$PL" = "$C $FM" || bail "the commit of docs/dec-20261231-01-filing is not one commit on $FM; nothing was run" 97
    DT=$(git diff-tree -r --raw --no-commit-id "$FM" "$C" 2>/dev/null) && test "$DT" = ":000000 100644 0000000000000000000000000000000000000000 24d2ce290ff6569ce599c4f72de41638ddb73465 A"$'\t'"docs/decisions/DEC-20261231-01-m6-correction-3.md"$'\n'":100644 100644 6b90b175ce6327b3cee87740e05fc2e5b1dd1e81 36abef073b9ce2c9390adf147efefe0b05fdf217 M"$'\t'"docs/verification/phase-3a-correction-rounds.md" || bail "the commit of docs/dec-20261231-01-filing does not make exactly the two changes of this filing, docs/decisions/DEC-20261231-01-m6-correction-3.md added with blob 24d2ce290ff6569ce599c4f72de41638ddb73465 and docs/verification/phase-3a-correction-rounds.md changed to blob 36abef073b9ce2c9390adf147efefe0b05fdf217; nothing was run" 97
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
# pre-push: the verification hook of the DEC-20261231-01 filing push, version 5.
# The network guard selects it for the one filing push alone and gives it, in FILING_NET_COMMIT,
# the filing commit it has verified. Git gives it, before it sends anything, one line for each
# update it proposes: local reference, local object, remote reference, remote object.
# It allows exactly one: the creation of refs/heads/docs/dec-20261231-01-filing on origin at that
# commit, which is new there, its remote object all zeroes. Anything else stops the push.
R=refs/heads/docs/dec-20261231-01-filing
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
# filing-check.sh: the read-only checks of the DEC-20261231-01 filing session, version 3.
# Usage: filing-check.sh before | staged | commit | body FILE | posted FILE SENT
# It reads the clone and the files beside it and prints one line for each check.
# It changes nothing, contacts nothing and sees no credential.
set -u
export LC_ALL=C
D=/Users/michaeldaley/madventures-tui-dec-20261231-01-filing
M=3e7fa811c28f87aa9ae2b7b3f55ee76b36f8580b
M1=f590d2aebddf7cf73cd65fb79763a9ba144ec5ab
M2=351fec048af11dd42fc673f6fb21a2332c561836
MT=c174a595d3a7b310c8fd3a321ab983c40d56e0ed
FT=9dc638ab6419072d1805c771dcf0ab52094a772b
HB=b22909b96b5a6066769430e40e2486da18884498
HT=23724728609678f8fdf8d149cf908c6fa84fca0b
HF=998bf121e7b83aeca6ed9c84618ccc632760dc82
TB=refs/remotes/origin/claude/awesome-cray-vqrzbt
B=docs/dec-20261231-01-filing
AC=007bd04806f46a42031f5252ec45b7551a447d31
XC=007bd04806f46a42031f5252ec45b7551a447d31
AT=transfer/DEC-20261231-01-m6-correction-3.md
AP=docs/decisions/DEC-20261231-01-m6-correction-3.md
LP=docs/verification/phase-3a-correction-rounds.md
AB=24d2ce290ff6569ce599c4f72de41638ddb73465
LO=6b90b175ce6327b3cee87740e05fc2e5b1dd1e81
LN=36abef073b9ce2c9390adf147efefe0b05fdf217
Z=0000000000000000000000000000000000000000
ID='daley40-lab <293512385+daley40-lab@users.noreply.github.com>'
TI="docs: file DEC-20261231-01 and enter M6's third correction"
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
raw() { printf ':000000 100644 %s %s A\t%s\n:100644 100644 %s %s M\t%s' "$Z" "$AB" "$AP" "$LO" "$LN" "$LP"; }
CO='^Co-Authored-By: [^<>]+ <[^<> ]+>$'
is "the working directory" "$(pwd -P)" "$D"
case "${1:-}" in
before)
  is "HEAD is main" "$(G rev-parse HEAD)" "$M"
  is "origin/main, just fetched" "$(G rev-parse refs/remotes/origin/main)" "$M"
  is "main's two parents, pull request 273's merge and pull request 274's commit" "$(G rev-list --parents -n 1 "$M")" "$M $M1 $M2"
  is "main's root tree" "$(G rev-parse "$M^{tree}")" "$MT"
  is "the clone is full" "$(G rev-parse --is-shallow-repository)" false
  if V=$(G status --porcelain --untracked-files=all); then is "the working tree is clean" "$V" ""; else no "git status failed"; fi
  V=$(G for-each-ref --format='%(refname)' "refs/heads/$B" "refs/remotes/origin/$B" "refs/tags/$B") && is "the filing branch exists nowhere" "$V" "" || no "the filing branch exists, or the refs could not be read"
  is "the act: latest transfer commit" "$(last "$AT")" "$AC"
  is "the act: blob" "$(G rev-parse "$AC:$AT")" "$AB"
  is "the act: SHA-256" "$(sha "$AB")" a307e173cbbff41ad15f01dacccc5670b99c9f0184cc78824afbf720a8f8b51f
  while read -r H P; do
    is "$P: latest transfer commit" "$(last "transfer/$P")" "$XC"
    is "$P: SHA-256" "$(sha "$XC:transfer/$P")" "$H"
  done <<'LIST'
403adcb552dee90ebf591e33e4b16c6b3e9ae76e23d5a861ba474699e45a161b builder-prompt-m6-c3-codex-macbook.md
b983dc14ca7a1bbc6a9442568dd810cf389f8317a37870fa135ec611172e14df m6-c3-setup.sh
ed59b016a3fcf5b7ffa4774a851b57040f221df4b6ec17663b61810b80b1daaa m6-deliver-7.sh
LIST
  while read -r H P; do
    is "main holds $P" "$(sha "$M:docs/$P")" "$H"
  done <<'LIST'
b2366a292b34ac789895e41b673ef7f42005d0c5dab08306b600f8b11964c8d3 decisions/DEC-20261215-01-record-check-2-slice-v4.mjs.txt
27112913da18b061b907f18e8707f58acacd8baec76209b15b2cc5ca94f41ba8 decisions/DEC-20261229-02-m7-certification-2.md
49384bcadf0f216a30cbd54d5f6a407b34a17c12414735bff7c3f892300945b4 decisions/DEC-20261228-01-m6-correction-2.md
3a8fb3f644d94e8c39935b093b94bf8ac523348a641d4d94e05f80efbc492cd1 verification/phase-3a-correction-rounds.md
LIST
  is "the log's last entry" "$(G cat-file blob "$LO" | /usr/bin/grep -n '^## ' | tail -1)" "3311:## M6 second correction verdict PASS (rubric milestone 9, no round, count 0)"
  if V=$(G ls-tree -r --name-only "$M"); then V=$(printf '%s\n' "$V" | /usr/bin/grep -c -F DEC-20261231); is "paths on main that name this act" "$V" 0; else no "main could not be listed"; fi
  G grep -q -F -e DEC-20261231-01 -e FOUNDER-ACT-20261231 "$M" --; is "main names this act nowhere (git grep's status)" "$?" 1
  is "build/3b-m6-r1" "$(G rev-parse refs/remotes/origin/build/3b-m6-r1)" "$HB"
  is "its root tree" "$(G rev-parse "$HB^{tree}")" "$HT"
  is "its commits on M6's binding base" "$(G rev-list --count "$HF..$HB")" 17
  ;;
staged)
  is "the branch" "$(G symbolic-ref HEAD)" "refs/heads/$B"
  is "HEAD is still main" "$(G rev-parse HEAD)" "$M"
  is "the two staged changes, by mode and blob" "$(G diff --cached --raw --no-abbrev --no-renames "$M")" "$(raw)"
  is "nothing else changed" "$(G status --porcelain --untracked-files=all)" "A  $AP
M  $LP"
  is "lines added and removed" "$(G diff --cached --numstat "$M")" "206${TAB}0${TAB}$AP
107${TAB}0${TAB}$LP"
  G diff --cached --check "$M" >/dev/null; is "git diff --check (its status)" "$?" 0
  if V=$(G diff --cached -U0 "$M"); then
    is "the secret scan of CONTRIBUTING.md: matching lines" "$(printf '%s\n' "$V" | /usr/bin/grep -ciE "$SP|$SV")" 0
  else no "the staged diff could not be read"; fi
  ;;
commit)
  C=$(G rev-parse HEAD)
  is "the branch" "$(G symbolic-ref HEAD)" "refs/heads/$B"
  is "one commit, on main" "$(G rev-list --parents -n 1 HEAD)" "$C $M"
  is "its root tree" "$(G rev-parse 'HEAD^{tree}')" "$FT"
  is "its two changes, by mode and blob" "$(G diff-tree -r --raw --no-commit-id --no-renames "$M" HEAD)" "$(raw)"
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
## M6 third correction commissioned (rubric milestone 9, no round, count 0)

- **Recorded:** 2026-12-31, under `DEC-20261231-01` B1 to B21 and C1.
- **Plan milestone:** Phase 3B slice M6, the certification candidate: the third correction of its
  candidate, which connects each governed child to its PTY host by three pipes and no terminal and
  prints why a start failed, offline (`DEC-20261231-01` B1 and B10 to B16, under `DEC-20261108-04` B4
  item 4 and C7). **Rubric milestone:** 9 (`DEC-20261108-01` B9 item 2), in M6's own count, which
  stands at zero.
- **Starting head:** `b22909b96b5a6066769430e40e2486da18884498` on PR #264 (`build/3b-m6-r1`), root
  tree `23724728609678f8fdf8d149cf908c6fa84fca0b`: seventeen commits on M6's binding base
  `998bf121e7b83aeca6ed9c84618ccc632760dc82`, the fourteen of `DEC-20261228-01` A2 and the second
  correction's three. It carries three verdicts, each PASS, as comments 7714518725, 7757016351 and
  8192190471 (`DEC-20261231-01` A2 and B4). The correction adds commits on that head and does not
  re-base the branch, and the candidate commit stays `fb08c6fce2516fd2a96bf9f15b894fcda1d8bfe9` (its
  B1).
- **M7's stop on the Founder's Ubuntu PC (`DEC-20261231-01` A3):** as he states, in M7's second
  attempt, which `DEC-20261229-02`, SHA-256
  `27112913da18b061b907f18e8707f58acacd8baec76209b15b2cc5ca94f41ba8`, commissioned, every step up to
  the capability records passed there at that head, and Run 1, started on 2026-12-30 at 21:52:24 UTC,
  did not pass: `start` ended with status 1 and wrote
  `Start failed (start_component_failed): reattest.` Its record is `m7-ubuntu-runs-20261230T215224Z`,
  manifest SHA-256 `f286408b759060f5bde00ff59785a54d46d129e77e4888d455e930d95e7ddbff`. His command
  `m7-ubuntu-stdin-check-r1.py`, SHA-256
  `3d40650a5a5b05e9686a10d4b3939098e547b37c8dc0f02f829ff0fa40b065c3`, then passed there with no live
  call: record `m7-ubuntu-stdin-check-20261230T231143Z`, manifest SHA-256
  `b202409717ddbb3c3205594c3534c9bb918e5f52dac8c917b0c32849ee36d939`. His Halt Ruling of 2026-12-31,
  SHA-256 `85b0d63d7a1dc07f44d8f0fd9651a4e573a4220d17399f9d1a05e224c5470cf3`, halts M7 at that head on
  both hosts. No run was made on his MacBook.
- **Its cause (`DEC-20261231-01` A4 and A5):** at the head, `spawnGoverned` in
  `packages/pty-host/src/terminal.ts` (lines 53 to 86) makes one `Bun.Terminal` and gives it to the
  child as its input, its output and its errors, and the registry starts Claude Code with `--print`
  and with `stream-json` on its input and its output. Claude Code 2.1.325 refuses a terminal there and
  exits 1; the attester reads the line it writes as `attestation_malformed`, and the build stops at
  `reattest`. The Founder's check showed the refusal on the host. madv-surface takes a terminal and a
  pipe alike. The test stand-ins hid it: they took a terminal on their input as the sign of a live
  session, where the real program refuses one. A second defect is in the same place: a terminal passes
  at most 4,095 bytes of one line on Linux and drops the rest, so that a longer prompt typed in the
  TUI, which goes to the child as one line of JSON, would arrive cut. On macOS the documented limit is
  1,024 bytes, and nobody has tested it there.
- **The correction commissioned, as work of M6 (`DEC-20261231-01` B1, B2 and B10 to B15):** the
  Founder commissions the third correction of M6's candidate under `DEC-20261108-04` B4 item 4 and C7,
  as `DEC-20261229-02` B2 item 1 and `DEC-20261227-01` B18 item 4 leave it to an act of his. It has
  two deliverables. The first is the pipes: the child's input, output and errors are each a pipe, and
  no terminal is made; the child still leads its own session and process group; every byte of the
  input arrives, in order, whatever the length of a line; the bytes of both streams go to the one
  reader; the session's output ends only when both streams have ended, for which the host waits at
  most the 3,000 ms it has now, and if another process still holds a stream open then, it publishes
  neither `drained` nor `exited` and ends with a status other than 0; and a resize is accepted and
  acknowledged and has no effect on the child. The second is the printed cause: when the live session
  cannot be composed, `start` prints after the component what it knows, from closed lists alone, and
  no exit status changes. B14 has twelve tests, which must catch eleven breaks. The correction changes
  `packages/pty-host/src/terminal.ts`, and `packages/pty-host/src/main.ts` in `makeSessionCloser` and
  the comments on it alone, for the first; `apps/madbridge/src/tui/live/composition.ts` and
  `apps/madbridge/src/commands/start.ts` for the second; nine test helpers, five existing test files
  in the lines B15 item 5 gives and two new test files; and its build log,
  `docs/verification/phase-3b-m6-correction-3-build-log.md`; and no other path. It is work of M6, the
  certification candidate, and not a slice of its own. The builder session starts only after the pull
  request that files the act has merged (C1). PR #264 stays a draft and is not merged in the
  correction, and M7 does not start again on this act (B1).
- **The builder and its model (`DEC-20261231-01` A8, B4 to B6 and B20):** the builder is governed
  Codex 0.177.4 on the Founder's MacBook, the second governed build of `DEC-20261213-01`, on the model
  `gpt-6.3-astra`, with the configuration SHA-256
  `2066eed52bc2d2269050633e2768117fb2f2b98515fd18badb65e6f07139d1cc`, on the terms of
  `DEC-20261228-01` B5 and B6, Actor-Id `session:codex/3b-m6-c3`, in
  `/Users/michaeldaley/builds/m6-c3`. The Founder changes no setting inside Codex before or during the
  session, its effort and its speed among them (B5). In the build nothing runs `start` in a way that
  reaches `runPurePreflight`, and nothing launches or probes a real surface's executable; the trial of
  B17 is no part of the build (B6). The Founder signed three texts before the act, which the transfer
  branch holds: the setup command `m6-c3-setup.sh`, SHA-256
  `b983dc14ca7a1bbc6a9442568dd810cf389f8317a37870fa135ec611172e14df`; the builder prompt
  `builder-prompt-m6-c3-codex-macbook.md`, SHA-256
  `403adcb552dee90ebf591e33e4b16c6b3e9ae76e23d5a861ba474699e45a161b`; and version 7 of his M6 delivery
  command, `m6-deliver-7.sh`, SHA-256
  `ed59b016a3fcf5b7ffa4774a851b57040f221df4b6ec17663b61810b80b1daaa`. Version 4 of his record check,
  SHA-256 `b2366a292b34ac789895e41b673ef7f42005d0c5dab08306b600f8b11964c8d3`, is used unchanged. B20
  names the items of earlier acts that do not reach this correction, for what it names and nothing
  else.
- **Counting (`DEC-20261231-01` B3):** the correction adds no round: the terminal is what Phase 3A
  design section 3.6 required, none of the three verdicts above found against it, and replacing it is
  a new Founder ruling made after M6's implementation, which that design's section 7.3 does not count.
  M6's count under rubric milestone 9 stands at **0**. This correction's Tier-2 verdict counts under
  rubric milestone 9, in M6's own count; a FAIL, or a verdict with a SUBSTANTIVE finding, is round 1
  of that count.
- **The clauses amended (`DEC-20261231-01` B11):** as the Founder chose on 2026-12-31 (A7), for Claude
  Code and madv-surface, the two surfaces the registry starts non-interactively with `stream-json` on
  their input and output, Phase 3A design section 2.1 step 6 and section 3.3 item 6 are read with
  three new pipes and a new session and process group in place of a new PTY; "resize the PTY" in
  section 3.1 is read as to accept and acknowledge a resize, which has no effect on a child on pipes;
  and "No pipe-based fallback is allowed." in section 3.6 and "or a pipe fallback is not an
  implementation choice" in section 9.7 are read so that the three pipes of B10 are the approved
  design and no other pipe-based design is allowed. The host starts every child in that one way. For a
  surface that needs a terminal, sections 3.6 and 9.7 stand as written, and this host does not start
  one until an act of his rules on it. `DEC-20261123-01` Addendum 2 B1 to B3 and `DEC-20261103-01` B6
  item 3 are read as B11 items 3 and 4 say, because a child on pipes has no echo and reports no
  resize. The process group, the lifeline, the termination ladder, the deadlines of section 9.8 and
  the spike's record do not change. The design's own text is not edited in this correction. These
  readings take effect in code at this correction's head and reach `main` with the merge of M7.
- **The verdict, the offline trial and M7 (`DEC-20261231-01` B8, B17 and B19):** the verdict is not
  entered here; the act that records it follows and enters it. The Tier-2 reviewer is a fresh Gemini
  session in Antigravity, reviewer id `antigravity`, that took no part in the reviews of the three
  verdicts above. M7 does not start again before one guarded command of the Founder's has started the
  real Claude Code 2.1.325 through the candidate's own PTY host at this correction's head, with no
  login and no live call, and has passed on his Ubuntu PC, and on his MacBook too if B17 item 3 can be
  shown there. A failure of that trial returns to him; it is not a verdict and adds no round.
  Everything for M7's next act stays with that act, how the 32 calls marked on his Ubuntu PC count
  among it. An answer of a real model through the pipes is first shown by M7's runs.
END LOG ENTRY
BEGIN COMMIT MESSAGE
docs: file DEC-20261231-01 and enter M6's third correction

The Founder signed DEC-20261231-01 on 2026-12-31. It commissions the
third correction of Phase 3B slice M6's candidate, on build/3b-m6-r1 and
draft pull request 264, continuing from
b22909b96b5a6066769430e40e2486da18884498, as work of M6 counted in M6's
own count, which stands at zero. The correction connects each governed
child to its PTY host by three pipes and no terminal, and makes start
print why it failed, after M7's second attempt stopped at re-attestation
on the Founder's Ubuntu PC.

Under C1 of the act this one pull request adds the act unchanged as
docs/decisions/DEC-20261231-01-m6-correction-3.md, appends one entry to
docs/verification/phase-3a-correction-rounds.md, and changes nothing
else. The act comes from transfer commit
007bd04806f46a42031f5252ec45b7551a447d31. The base is
3e7fa811c28f87aa9ae2b7b3f55ee76b36f8580b, the merge of pull request 274.

The correction's builder session starts only after this pull request has
merged and the Founder's setup command has run. The change is docs only.

{{CO_AUTHORED_BY}}

Role-Id: builder
Actor-Id: session:claude-code/tui-dec-20261231-01-filing
Execution-Surface: claude-code
END COMMIT MESSAGE
BEGIN PULL REQUEST BODY
Files the Founder's act DEC-20261231-01
(FOUNDER-ACT-20261231-M6-CORRECTION-3) and enters it in the
correction-round log. Docs only.

The Founder signed the act on 2026-12-31. It commissions the third
correction of Phase 3B slice M6's candidate, on `build/3b-m6-r1` and
draft pull request 264, continuing from
`b22909b96b5a6066769430e40e2486da18884498`, as work of M6 counted in
M6's own count, which stands at zero. The correction connects each
governed child to its PTY host by three pipes and no terminal, and makes
`start` print why it failed, after M7's second attempt stopped at
re-attestation on the Founder's Ubuntu PC.

## Changes (one commit)

Base `3e7fa811c28f87aa9ae2b7b3f55ee76b36f8580b`, the merge of pull
request 274. Filing head `{{FILING_HEAD}}`, root
tree `9dc638ab6419072d1805c771dcf0ab52094a772b`.

- `docs/decisions/DEC-20261231-01-m6-correction-3.md`, added: the signed
  act, byte for byte, from transfer commit
  `007bd04806f46a42031f5252ec45b7551a447d31`; 33,340 bytes, SHA-256
  `a307e173cbbff41ad15f01dacccc5670b99c9f0184cc78824afbf720a8f8b51f`,
  blob `24d2ce290ff6569ce599c4f72de41638ddb73465`.
- `docs/verification/phase-3a-correction-rounds.md`, appended at its
  end: one blank line and the entry of C1 of the act, 106 lines. No
  existing line changes. The file then has SHA-256
  `62c8be9213a43d0f9745055114a9d5a756871d3cdbdb6c0af78539d7cd22fad1`,
  blob `36abef073b9ce2c9390adf147efefe0b05fdf217`.

## Verified in the filing session

Each check is one of the script the filing prompt holds: the first three
before anything was written, the scan on the staged diff, the others on
the commit above and on this text.

- `main` was at the base, with the root tree and parents the prompt
  names, and the act's path and identifier were unused there.
- The act and the three texts of its A8, all four at transfer commit
  `007bd04806f46a42031f5252ec45b7551a447d31`, had the SHA-256 values the
  act and the Founder's signature give; version 4 of the record check on
  `main` had the value A8 gives.
- `build/3b-m6-r1` was at the starting head above, with 17 commits on
  M6's binding base, and pull request 264 was an open draft there.
- The commit has the base as its only parent, the root tree above and
  exactly the two changes above; `git diff --check` is clean.
- The secret scan of `CONTRIBUTING.md` over the staged diff matched no
  line.
- `attribution-shape-check.sh` passed in its `pr` and `prbody` modes.

## Not run

No install, build or test: the change touches no code. No command of the
act was run.

## Deviations

- The pushing account of transfer commit
  `007bd04806f46a42031f5252ec45b7551a447d31` is recorded as not
  established. The Founder accepted that on 2026-12-31. The bytes were
  read back from GitHub and match the signed texts.
{{DEVIATIONS}}

## Not done

This pull request starts nothing. The correction's builder session
starts only after it has merged and the Founder's setup command has run
(C1 and B4 of the act). It does not touch pull request 264, which stays
a draft, or `build/3b-m6-r1`, and it starts no step of M7. It changes no
earlier decision record and no existing entry of the log.

It touches `docs/decisions/`, so it merges only by an act of the Founder
naming its exact head (C1 of the act). It is a draft; it is not marked
ready, and no review is requested.

Generated with Claude Code

{{CO_AUTHORED_BY}}

Role-Id: builder
Actor-Id: session:claude-code/tui-dec-20261231-01-filing
Execution-Surface: claude-code
END PULL REQUEST BODY
