STEP: file DEC-20261228-01, the Founder's act that commissions M6's second correction, as C2 of that act names it. Paste this as the first message of a new Claude Code session that the Founder starts on his MacBook, in a terminal tab in which he has run agentgh, so that plain gh acts as daley40-lab, with claude started inside the fresh clone /Users/michaeldaley/madventures-tui-dec-20261228-01-filing, detached at the origin/main commit his clone command recorded.

You are the filing session that C2 of DEC-20261228-01 names, in MADVenturesLLC/madventures-tui. You make one docs-only commit, push one branch and open one draft pull request, and you do nothing else. The work is mechanical: every text you file is fixed below, and the checks are in a script this prompt holds. Follow the steps in their order.

ASSIGNED ROLE AND ATTRIBUTION
Role-Id: builder
Actor-Id: session:claude-code/tui-dec-20261228-01-filing
Execution-Surface: claude-code
These three trailers are already the final paragraph of the commit message and of the pull request body below. B8 of docs/decisions/DEC-20261102-02-hardening-builds.md lets a filing session the Founder names push its branch and open its draft pull request as daley40-lab.

SCOPE
One commit on main at 72ec411b535bde34b141dcfb9c4b79c2dadf63ea, the merge of pull request 272, on the branch docs/dec-20261228-01-filing, with exactly two paths:
1. docs/decisions/DEC-20261228-01-m6-correction-2.md, new, mode 100644: the signed act, byte for byte, from transfer/DEC-20261228-01-m6-correction-2.md at transfer commit c63c87ebb5ab694cc854e4d356e1f7b0559d77d5. It has 51,928 bytes, SHA-256 49384bcadf0f216a30cbd54d5f6a407b34a17c12414735bff7c3f892300945b4 and git blob c02d2bda82f92ea443fdd47c0f8291bcd738a1e5.
2. docs/verification/phase-3a-correction-rounds.md, appended to and otherwise unchanged: one blank line, then the entry of C1 of the act, which is entry.md below, 104 lines, 9,269 bytes, SHA-256 c302471820644d1755221d198dcbc4f4860eb89b08f3a1ea88088990cc69680e.
The commit's root tree is 7fc7d8761c364ca06bd8460da95d016ace541f28. One tree is one set of bytes, so a commit with that tree holds exactly this filing and nothing else.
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
/bin/bash -c 'set -eu; export LC_ALL=C; cd /Users/michaeldaley/madventures-tui-dec-20261228-01-filing; G() { env -i PATH=/opt/homebrew/bin:/usr/bin:/bin HOME=/var/empty GIT_CONFIG_NOSYSTEM=1 GIT_CONFIG_GLOBAL=/dev/null GIT_NO_REPLACE_OBJECTS=1 git -c core.hooksPath=/dev/null -c core.fsmonitor=false "$@"; }; P=transfer/filing-prompt-dec-20261228-01-macbook.md; Q=$(G log -1 --format=%H origin/claude/awesome-cray-vqrzbt -- "$P"); S=$(mktemp -d /tmp/dec-20261228-01-filing.XXXXXX); mkdir "$S/filing-hooks"; G show "$Q:$P" > "$S/prompt.md"; X() { if test "$(sed -n "$1p" "$S/prompt.md")" = "BEGIN $3" && test "$(sed -n "$2p" "$S/prompt.md")" = "END $3" && sed -n "$(($1 + 1)),$(($2 - 1))p" "$S/prompt.md" > "$S/$4" && test "$(/usr/bin/shasum -a 256 < "$S/$4" | cut -c1-64)" = "$5"; then :; else echo "STOP: $4 is not the signed text"; exit 1; fi; }; X 69 168 "FILING-NET" filing-net.sh 1d1471c3fe53a7b727b16105bf785d3c9e423ab7c74e771e9bdf31bd336a0957; X 169 192 "FILING-PRE-PUSH" filing-hooks/pre-push d8cd606fd6a8f765997610f1a6dc96224ceb8296e76e66739a4d5e7dd7ced33e; X 193 323 "FILING-CHECK" filing-check.sh 26f452cf44fdb5472ce5ca553e5514cec54c99ac62e22d053a38aeca0a23511a; X 324 429 "LOG ENTRY" entry.md c302471820644d1755221d198dcbc4f4860eb89b08f3a1ea88088990cc69680e; X 430 457 "COMMIT MESSAGE" commit-message.txt d045a11efc39b77953f90b578d325be4d088791baf3d88c2659199c61365fa57; X 458 542 "PULL REQUEST BODY" pr-body.txt 9062d75984f9cbc6f34f95f8a6bca3fec48a683033b1b8665ec485dcd3c653be; chmod 755 "$S/filing-hooks/pre-push"; echo "FILES READY in $S, from commit $Q"'
2. Run GUARD gh auth status --hostname github.com --active --no-refresh >/dev/null 2>&1 and read only its status, which must be 0. Then run GUARD gh api user --jq .login, which must print daley40-lab.
3. Run GUARD git fetch origin. Then run CHECK before. It must end with FILING CHECK before: OK, 27 checks. It confirms that main is the base above with its tree and parents; that the act, the three texts of its A7 items 2 to 4 and the record check of its item 1 have their signed SHA-256 values; that the act's path and identifier are unused on main; that the log is the one this entry follows; that the filing branch exists nowhere; and that build/3b-m6-r1 is at cefbef52bdc17b7b10d2292dbf88ae91d7a8922d.
4. Run this query, which must exit 0 and show number 264, state OPEN, isDraft true, merged false, headRefName build/3b-m6-r1, headRefOid cefbef52bdc17b7b10d2292dbf88ae91d7a8922d and autoMergeRequest null:
GUARD gh api graphql -f query='query { repository(owner: "MADVenturesLLC", name: "madventures-tui") { pullRequest(number: 264) { number state isDraft merged headRefName headRefOid autoMergeRequest { enabledAt } } } }'
5. Make the change with these commands, each of which must exit 0, and then run CHECK staged, which must end with FILING CHECK staged: OK, 10 checks:
GUARD git switch -c docs/dec-20261228-01-filing
GUARD git show c63c87ebb5ab694cc854e4d356e1f7b0559d77d5:transfer/DEC-20261228-01-m6-correction-2.md > docs/decisions/DEC-20261228-01-m6-correction-2.md
/bin/bash -c '{ echo; cat SCRATCH/entry.md; } >> docs/verification/phase-3a-correction-rounds.md'
GUARD git add docs/decisions/DEC-20261228-01-m6-correction-2.md docs/verification/phase-3a-correction-rounds.md
CHECK staged includes the secret scan CONTRIBUTING.md requires before a commit. It expects one match, line 127 of the act, on the words token and secret as policy; classify it so in your report. Any other match is a stop.
6. With your file tool, write SCRATCH/commit.md: the text of SCRATCH/commit-message.txt, with the line {{CO_AUTHORED_BY}} replaced by the one Co-Authored-By line your tooling gives for a commit, and nothing else changed or added; leave out any other line your tooling would add. Then run GUARD git commit -q -F SCRATCH/commit.md, and then CHECK commit, which must end with FILING CHECK commit: OK, 10 checks, and prints FILING HEAD and the commit's 40-character SHA. If CHECK commit does not print OK, stop; do not amend.
7. Run GUARD git push -u origin docs/dec-20261228-01-filing. If it is refused, stop and report its text; do not retry.
8. With your file tool, write SCRATCH/body.md: the text of SCRATCH/pr-body.txt with three blanks filled and nothing else changed. {{FILING_HEAD}} is the SHA CHECK commit printed. {{CO_AUTHORED_BY}} is the same line as in step 6. {{DEVIATIONS}} is one or more list items in the form of the item above it: every departure of yours from this prompt up to now, in plain words, or the one item - Otherwise none. Keep its lines within 72 characters, and write no at sign, no square bracket, no number sign before a number and no link: name a pull request in words. Then run CHECK body SCRATCH/body.md, which must end with FILING CHECK body: OK, 6 checks. If it fails on a blank you filled, correct that blank and run it again; that is not a deviation.
9. Create the draft pull request once. The command must exit 0 and print its number, the filing head, true and open:
GUARD gh api repos/MADVenturesLLC/madventures-tui/pulls -f title="docs: file DEC-20261228-01 and enter M6's second correction" -F body=@SCRATCH/body.md -f head=docs/dec-20261228-01-filing -f base=main -F draft=true --jq '.number, .head.sha, .draft, .state'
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
5. The one match of the secret scan and its classification.
6. The checks that had started, as step 11 read them.
7. Every departure from this prompt, those the body's Deviations section names and any after it, or the word none. If one came after the body was posted, say so plainly; do not edit the body.
8. The next decision for the Founder: marking the pull request ready by the guarded command of DEC-20261015-05 B4, and then his act naming its exact head that lets it merge. The correction's builder session does not start before that merge.

THE SIX FILES
Step 1 takes these from the signed copy. Do not type or copy them from this message.
BEGIN FILING-NET
#!/bin/bash
# filing-net.sh: the network guard of the DEC-20261228-01 filing session, version 13.
# Usage: filing-net.sh gh ARGS...   or   filing-net.sh git SUBCOMMAND ARGS...
# Every gh command, and every git command of the filing session, runs only through it.
set -u
D=/Users/michaeldaley/madventures-tui-dec-20261228-01-filing
U=https://github.com/MADVenturesLLC/madventures-tui.git
GHB=/opt/homebrew/bin/gh
FM=72ec411b535bde34b141dcfb9c4b79c2dadf63ea
HS=d8cd606fd6a8f765997610f1a6dc96224ceb8296e76e66739a4d5e7dd7ced33e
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
  test "$1" = fetch || test "$P" = " origin docs/dec-20261228-01-filing" || bail "git push may push only docs/dec-20261228-01-filing to origin, as it is; nothing was run" 97
  test "$1" = fetch || { FR=$(git for-each-ref --format='%(refname)%(symref)' refs/heads/docs/dec-20261228-01-filing refs/tags/docs/dec-20261228-01-filing refs/docs/dec-20261228-01-filing refs/remotes/docs/dec-20261228-01-filing 2>/dev/null) && test "$FR" = refs/heads/docs/dec-20261228-01-filing; } || bail "docs/dec-20261228-01-filing must be the local branch alone, an ordinary branch, not a symbolic ref, a tag or another ref; nothing was run" 97
  HP=/dev/null; unset FILING_NET_COMMIT
  if test "$1" = push; then
    C=$(git rev-parse --verify -q "refs/heads/docs/dec-20261228-01-filing^{commit}" 2>/dev/null) && PL=$(git rev-list --parents -n 1 "$C" 2>/dev/null) && test "$PL" = "$C $FM" || bail "the commit of docs/dec-20261228-01-filing is not one commit on $FM; nothing was run" 97
    DT=$(git diff-tree -r --raw --no-commit-id "$FM" "$C" 2>/dev/null) && test "$DT" = ":000000 100644 0000000000000000000000000000000000000000 c02d2bda82f92ea443fdd47c0f8291bcd738a1e5 A"$'\t'"docs/decisions/DEC-20261228-01-m6-correction-2.md"$'\n'":100644 100644 f8ea0b81d5d4155296ca088f78ec415f8a562eff f1bca90631289418536c3f9e1d1fb352ad1a1cc6 M"$'\t'"docs/verification/phase-3a-correction-rounds.md" || bail "the commit of docs/dec-20261228-01-filing does not make exactly the two changes of this filing, docs/decisions/DEC-20261228-01-m6-correction-2.md added with blob c02d2bda82f92ea443fdd47c0f8291bcd738a1e5 and docs/verification/phase-3a-correction-rounds.md changed to blob f1bca90631289418536c3f9e1d1fb352ad1a1cc6; nothing was run" 97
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
# pre-push: the verification hook of the DEC-20261228-01 filing push, version 3.
# The network guard selects it for the one filing push alone and gives it, in FILING_NET_COMMIT,
# the filing commit it has verified. Git gives it, before it sends anything, one line for each
# update it proposes: local reference, local object, remote reference, remote object.
# It allows exactly one: the creation of refs/heads/docs/dec-20261228-01-filing on origin at that
# commit, which is new there, its remote object all zeroes. Anything else stops the push.
R=refs/heads/docs/dec-20261228-01-filing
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
# filing-check.sh: the read-only checks of the DEC-20261228-01 filing session, version 1.
# Usage: filing-check.sh before | staged | commit | body FILE | posted FILE SENT
# It reads the clone and the files beside it and prints one line for each check.
# It changes nothing, contacts nothing and sees no credential.
set -u
export LC_ALL=C
D=/Users/michaeldaley/madventures-tui-dec-20261228-01-filing
M=72ec411b535bde34b141dcfb9c4b79c2dadf63ea
M1=b2cf0ae86acce923d138d771ecd7eeb1ad7cc0de
M2=f936f2c0a6c2c3cda22d858b95314bcc6519a053
MT=c5230edbfb859a35ace2a79af5c0d7d5451f6b84
FT=7fc7d8761c364ca06bd8460da95d016ace541f28
HB=cefbef52bdc17b7b10d2292dbf88ae91d7a8922d
HT=6d2acf7a734978b91fa8a0ff761a337b283eab9f
HF=998bf121e7b83aeca6ed9c84618ccc632760dc82
TB=refs/remotes/origin/claude/awesome-cray-vqrzbt
B=docs/dec-20261228-01-filing
AC=c63c87ebb5ab694cc854e4d356e1f7b0559d77d5
XC=0b32a9616198d0c8546e905bf142fba39369f1cc
AT=transfer/DEC-20261228-01-m6-correction-2.md
AP=docs/decisions/DEC-20261228-01-m6-correction-2.md
LP=docs/verification/phase-3a-correction-rounds.md
AB=c02d2bda82f92ea443fdd47c0f8291bcd738a1e5
LO=f8ea0b81d5d4155296ca088f78ec415f8a562eff
LN=f1bca90631289418536c3f9e1d1fb352ad1a1cc6
Z=0000000000000000000000000000000000000000
ID='daley40-lab <293512385+daley40-lab@users.noreply.github.com>'
TI="docs: file DEC-20261228-01 and enter M6's second correction"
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
  is "main's two parents, pull request 271's merge and pull request 272's commit" "$(G rev-list --parents -n 1 "$M")" "$M $M1 $M2"
  is "main's root tree" "$(G rev-parse "$M^{tree}")" "$MT"
  is "the clone is full" "$(G rev-parse --is-shallow-repository)" false
  if V=$(G status --porcelain --untracked-files=all); then is "the working tree is clean" "$V" ""; else no "git status failed"; fi
  V=$(G for-each-ref --format='%(refname)' "refs/heads/$B" "refs/remotes/origin/$B" "refs/tags/$B") && is "the filing branch exists nowhere" "$V" "" || no "the filing branch exists, or the refs could not be read"
  is "the act: latest transfer commit" "$(last "$AT")" "$AC"
  is "the act: blob" "$(G rev-parse "$AC:$AT")" "$AB"
  is "the act: SHA-256" "$(sha "$AB")" 49384bcadf0f216a30cbd54d5f6a407b34a17c12414735bff7c3f892300945b4
  while read -r H P; do
    is "$P: latest transfer commit" "$(last "transfer/$P")" "$XC"
    is "$P: SHA-256" "$(sha "$XC:transfer/$P")" "$H"
  done <<'LIST'
eaa8672753ed31aa081057609d2dc3ce0ee8d19a2219dcdfdb5e9750666eb247 builder-prompt-m6-c2-codex-macbook.md
8c088fa82601b0c12ec8ea1c7e23c45035a85961f6bb23b1f656a93392694df5 m6-c2-setup.sh
2307ba92ff7e129a1aa3928e10a640b9857f7c9dcfb463a13baee700e1e2e78f m6-deliver-5.sh
LIST
  while read -r H P; do
    is "main holds $P" "$(sha "$M:docs/$P")" "$H"
  done <<'LIST'
b2366a292b34ac789895e41b673ef7f42005d0c5dab08306b600f8b11964c8d3 decisions/DEC-20261215-01-record-check-2-slice-v4.mjs.txt
5b373ea43365b1e868f10834c3bc9b7525f8424c36e785fbca27e4d9d6e9f24d decisions/DEC-20261227-01-m7-certification.md
8d72b1f10ef8131f5318c08a29dd15dda45c0e9616f8bbe3b152d52fb11c630a decisions/DEC-20261215-01-m6-correction.md
2f12580d571d817a474b836addc2bcaaaf14f174f27b95689a9b6b35f9c06c38 verification/phase-3a-correction-rounds.md
LIST
  is "the log's last entry" "$(G cat-file blob "$LO" | /usr/bin/grep -n '^## ' | tail -1)" "3012:## M6 correction verdict PASS (rubric milestone 9, no round, count 0)"
  if V=$(G ls-tree -r --name-only "$M"); then V=$(printf '%s\n' "$V" | /usr/bin/grep -c -F DEC-20261228); is "paths on main that name this act" "$V" 0; else no "main could not be listed"; fi
  G grep -q -F -e DEC-20261228-01 -e FOUNDER-ACT-20261228 "$M" --; is "main names this act nowhere (git grep's status)" "$?" 1
  is "build/3b-m6-r1" "$(G rev-parse refs/remotes/origin/build/3b-m6-r1)" "$HB"
  is "its root tree" "$(G rev-parse "$HB^{tree}")" "$HT"
  is "its commits on M6's binding base" "$(G rev-list --count "$HF..$HB")" 14
  ;;
staged)
  is "the branch" "$(G symbolic-ref HEAD)" "refs/heads/$B"
  is "HEAD is still main" "$(G rev-parse HEAD)" "$M"
  is "the two staged changes, by mode and blob" "$(G diff --cached --raw --no-abbrev --no-renames "$M")" "$(raw)"
  is "nothing else changed" "$(G status --porcelain --untracked-files=all)" "A  $AP
M  $LP"
  is "lines added and removed" "$(G diff --cached --numstat "$M")" "168${TAB}0${TAB}$AP
105${TAB}0${TAB}$LP"
  G diff --cached --check "$M" >/dev/null; is "git diff --check (its status)" "$?" 0
  if V=$(G diff --cached -U0 "$M"); then
    C=$(printf '%s\n' "$V" | /usr/bin/grep -ciE "$SP|$SV")
    is "the secret scan of CONTRIBUTING.md: matching lines" "$C" 1
    is "that line is line 127 of the act, policy words alone" "$(printf '%s\n' "$V" | /usr/bin/grep -iE "$SP|$SV")" "+$(G cat-file blob "$AB" | sed -n 127p)"
    is "lines that match a credential's shape" "$(printf '%s\n' "$V" | /usr/bin/grep -ciE "$SV")" 0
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
## M6 second correction commissioned (rubric milestone 9, no round, count 0)

- **Recorded:** 2026-12-28, under `DEC-20261228-01` B1 to B21 and C1.
- **Plan milestone:** Phase 3B slice M6, the certification candidate: the second correction of its
  candidate, for the limit on the standard output of Claude Code's identity probe, offline
  (`DEC-20261228-01` B1 and B10 to B17, under `DEC-20261108-04` B4 item 4 and C7). **Rubric
  milestone:** 9 (`DEC-20261108-01` B9 item 2), in M6's own count, which stands at zero.
- **Starting head:** `cefbef52bdc17b7b10d2292dbf88ae91d7a8922d` on PR #264 (`build/3b-m6-r1`), M6's
  ten commits and the first correction's four on binding base
  `998bf121e7b83aeca6ed9c84618ccc632760dc82`, with M6's verdict, PASS at
  `71576fb428c0d50fb0ca4b024adcc42c7f91331f`, as comment 7714518725, and the first correction's
  verdict, PASS with no finding at the head, as comment 7757016351 (`DEC-20261228-01` A2 and B4 item
  1). The correction adds commits on that head, makes no candidate commit and does not re-base the
  branch.
- **M7's stop on the Founder's Ubuntu PC (`DEC-20261228-01` A3):** as he states, on 2026-12-28, under
  `DEC-20261227-01`, SHA-256 `5b373ea43365b1e868f10834c3bc9b7525f8424c36e785fbca27e4d9d6e9f24d`, his
  pre-checks and offline tests passed there, and his runs command stopped at Run 1 of that act's B14:
  record `m7-ubuntu-runs-20261228T144652Z`, manifest SHA-256
  `4eb9ab94cb6dd0c63e6e5d4e43e263652da76c45dcdd2978d02fa436d68b3b4c`. `start` ended with status 1
  after 1.3 seconds, wrote `Start failed (start_component_failed): preflight.` and made no session.
  The six calls of that start are marked, so that 16 of the 33 calls of that act's B13 item 4 are
  marked on that PC. His Halt Ruling, SHA-256
  `299e821c24457105b103996d84fc5b99eb771e1327655d0df70e2473c4048136`, halts M7 at
  `cefbef52bdc17b7b10d2292dbf88ae91d7a8922d` on both hosts. No step of `DEC-20261227-01` has been made
  on his MacBook.
- **Its cause, as the Founder reads it (`DEC-20261228-01` A4 and A5):** at the head, `runBoundedProbe`
  of `packages/supervisor/src/attestation.ts` holds each stream of every probe to 65,536 raw bytes
  (line 50) and ends the probe at the first byte beyond them. In the captures of his records command
  of 2026-12-28 on that PC, as he states, Claude Code 2.1.325 wrote 84,437, 91,900 and 92,277 bytes of
  standard output in primitives 9, 10 and 11, of which one `system/commands_changed` event, directly
  after its `system/init` event, is 75,106 to 76,004. So its identity probe passes the limit before
  its reply, and the runner ends it. No record of the run names the probe or its byte counts, so this
  reading rests on the code at the head and on those sizes; whatever stopped that start, the probe
  cannot pass at the head. His replay of the captures through the candidate's own parsers and
  attesters accepted those three, so that, on those captures, nothing but that limit stands between
  Claude Code 2.1.325 and a passing preflight and attestation. A replay of captures is not a live run.
- **The correction commissioned, as work of M6 (`DEC-20261228-01` B1, B2 and B10 to B16):** the
  Founder commissions the second correction of M6's candidate under `DEC-20261108-04` B4 item 4 and
  C7, as `DEC-20261227-01` B2 item 1 and B18 item 4 and `DEC-20261215-01` B8 item 2 and B17 item 4
  leave it to an act of his. It makes one change: the limit on the standard output of Claude Code's
  identity probe becomes 1,048,576 raw bytes, with exactly that many permitted, and the first byte
  beyond them fails the probe as `identity_mismatch`. The limit stays 65,536 raw bytes on that probe's
  standard error and on both streams of Claude Code's auth-readiness probe and of each of
  madv-surface's two probes, and no deadline, interval, parser, input or diagnostic changes. It
  changes `packages/supervisor/src/attestation.ts`; `packages/supervisor/test/attestation.test.ts`, by
  added lines alone, with the tests and breaks of B14; and its build log,
  `docs/verification/phase-3b-m6-correction-2-build-log.md`; and no other path. It is work of M6, the
  certification candidate, and not a slice of its own, and M6's binding base stays
  `998bf121e7b83aeca6ed9c84618ccc632760dc82`. The builder session starts only after this act is on
  `main` and the Founder's setup command has run (B4 item 2). Under `DEC-20261108-04` C7, PR #264
  stays a draft and is not merged in the correction, and M7 does not start again on this act.
- **On the second governed Codex build (`DEC-20261228-01` B5 to B7):** the builder is governed Codex
  0.177.4 on the Founder's MacBook, the second governed build of `DEC-20261213-01`, on the model
  `gpt-6.3-astra`, with the configuration, SHA-256
  `2066eed52bc2d2269050633e2768117fb2f2b98515fd18badb65e6f07139d1cc`, and the launcher
  `/Users/michaeldaley/builds/codex-governed-2`, SHA-256
  `409e6f9021cc05cf123157eb569ad4257d38dd945b665b12968f6ccd9a4cd75b`, that the first correction's
  builder had, started only by its form `-s workspace-write -a on-request`, Actor-Id
  `session:codex/3b-m6-c2`, in `/Users/michaeldaley/builds/m6-c2`, with the git identity
  `daley40-lab`, no MCP server and no GitHub call. If Codex refuses that model or shows a model picker
  when the session starts, the Founder chooses nothing and quits the session, and the correction halts
  for his ruling (B6 item 3). The builder makes no live call and runs no production `start`; the only
  live calls the act authorizes are the messages and turns of that builder session through the second
  build (B5 item 3 and B21). B5 item 3 names the items of Part D of seven earlier acts that do not
  reach this correction, for what it names and nothing else.
- **Counting (`DEC-20261228-01` B3):** the correction adds no round: the limit at the head is the
  limit that `DEC-20261013-01` B3 and `DEC-20261215-01` B14 item 4 required, neither verdict above
  found against it, and raising it is a new Founder ruling made after M6's implementation, which Phase
  3A design section 7.3 does not count. M6's count under rubric milestone 9 stands at **0**. This
  correction's Tier-2 verdict of B18 counts under rubric milestone 9, in M6's own count; a FAIL, or a
  verdict with a SUBSTANTIVE finding, is round 1 of that count, under Phase 3A design sections 7.3 and
  7.6, read per builder under `DEC-20261108-02` B1. The two verdicts above stay the verdicts of the
  heads they name.
- **The texts of `DEC-20261213-01` B12 (`DEC-20261228-01` A7):** signed by the Founder, each as a
  text, before the act, and held on the transfer branch: under its item 1, nothing new, but version 4
  of his record check, `record-check-2-slice.mjs`, SHA-256
  `b2366a292b34ac789895e41b673ef7f42005d0c5dab08306b600f8b11964c8d3`, filed as
  `docs/decisions/DEC-20261215-01-record-check-2-slice-v4.mjs.txt` and used unchanged; under its item
  2, this correction's setup command, `m6-c2-setup.sh`, SHA-256
  `8c088fa82601b0c12ec8ea1c7e23c45035a85961f6bb23b1f656a93392694df5`; under its item 3, its builder
  prompt, `builder-prompt-m6-c2-codex-macbook.md`, SHA-256
  `eaa8672753ed31aa081057609d2dc3ce0ee8d19a2219dcdfdb5e9750666eb247`, whose first section, FIRST, is
  the section that item requires; and under its item 4, version 5 of his M6 delivery command,
  `m6-deliver-5.sh`, SHA-256 `2307ba92ff7e129a1aa3928e10a640b9857f7c9dcfb463a13baee700e1e2e78f`, which
  B9 names. None of the three new texts names the SHA-256 of the act, which names theirs; the setup
  command and version 5 of the delivery command each check the act at `main` against its copy on the
  transfer branch.
- **The clauses amended (`DEC-20261228-01` B11):** as the Founder chose on 2026-12-28 (A6), the first
  sentence of `DEC-20261013-01` B3, as `DEC-20261215-01` B15 item 1 reads it, is read with a limit of
  1,048,576 raw bytes on the standard output of Claude Code's identity probe and of 65,536 raw bytes
  on its standard error, counted as `PLAN-OPEN-2` counts the auth-readiness probe's; "with both output
  limits kept", in the sentence `DEC-20261215-01` B15 item 2 put into that B3, is read with those two
  limits; the words of `DEC-20261115-02` B3 item 5 on "the output limit of every probe" are read with
  that one exception; `DEC-20261014-02` B2 is read with that limit for the identity probe; and the
  words of `DEC-20261215-01` B14 item 4 "the limit of 65,536 bytes on each stream (line 50)" stand for
  what the first correction left unchanged and are read with that limit from this correction's head.
  `PLAN-OPEN-2` is not amended. These take effect in code at this correction's head alone and reach
  `main` only through the merge of M7.
- **The verdict of the correction, and M7 (`DEC-20261228-01` C1, B18 and B20):** the verdict is not
  entered here; the act that records it enters it. The Tier-2 reviewer is a fresh Gemini session in
  Antigravity, reviewer id `antigravity`, that took no part in M6's review or in the first
  correction's, at the exact head the Founder's delivery command pushes. M7 starts again only on the
  new act of `DEC-20261227-01` B2 item 1, which names every live call before any is made. Whether a
  real Claude Code passes the changed probe is first shown by M7's runs.
END LOG ENTRY
BEGIN COMMIT MESSAGE
docs: file DEC-20261228-01 and enter M6's second correction

The Founder signed DEC-20261228-01 on 2026-12-28. It commissions the
second correction of Phase 3B slice M6's candidate, on
build/3b-m6-r1 and draft pull request 264, continuing from
cefbef52bdc17b7b10d2292dbf88ae91d7a8922d, as work of M6 counted in M6's
own count, which stands at zero. The correction raises one limit, that
on the standard output of Claude Code's identity probe, from 65,536 to
1,048,576 raw bytes, after M7's first start on the Founder's Ubuntu PC
stopped in preflight.

Under C2 of the act this one pull request adds the act unchanged as
docs/decisions/DEC-20261228-01-m6-correction-2.md, appends the entry of
its C1 to docs/verification/phase-3a-correction-rounds.md, and changes
nothing else. The act comes from transfer commit
c63c87ebb5ab694cc854e4d356e1f7b0559d77d5. The base is
72ec411b535bde34b141dcfb9c4b79c2dadf63ea, the merge of pull request 272.

The correction's builder session starts only after this pull request has
merged and the Founder's setup command has run. The change is docs only.

{{CO_AUTHORED_BY}}

Role-Id: builder
Actor-Id: session:claude-code/tui-dec-20261228-01-filing
Execution-Surface: claude-code
END COMMIT MESSAGE
BEGIN PULL REQUEST BODY
Files the Founder's act DEC-20261228-01
(FOUNDER-ACT-20261228-M6-CORRECTION-2) and enters it in the
correction-round log. Docs only.

The Founder signed the act on 2026-12-28. It commissions the second
correction of Phase 3B slice M6's candidate, on `build/3b-m6-r1` and
draft pull request 264, continuing from
`cefbef52bdc17b7b10d2292dbf88ae91d7a8922d`, as work of M6 counted in
M6's own count, which stands at zero. The correction raises one limit,
that on the standard output of Claude Code's identity probe, from 65,536
to 1,048,576 raw bytes, after M7's first start on the Founder's Ubuntu
PC stopped in preflight.

## Changes (one commit)

Base `72ec411b535bde34b141dcfb9c4b79c2dadf63ea`, the merge of pull
request 272. Filing head `{{FILING_HEAD}}`, root
tree `7fc7d8761c364ca06bd8460da95d016ace541f28`.

- `docs/decisions/DEC-20261228-01-m6-correction-2.md`, added: the signed
  act, byte for byte, from transfer commit
  `c63c87ebb5ab694cc854e4d356e1f7b0559d77d5`; 51,928 bytes, SHA-256
  `49384bcadf0f216a30cbd54d5f6a407b34a17c12414735bff7c3f892300945b4`,
  blob `c02d2bda82f92ea443fdd47c0f8291bcd738a1e5`.
- `docs/verification/phase-3a-correction-rounds.md`, appended at its
  end: one blank line and the entry of C1 of the act, 104 lines. No
  existing line changes. The file then has SHA-256
  `58e4c31f9d716b647fb624ad5e1a73a104c5bcfed4a7b3db86f533e37bbfe3e7`,
  blob `f1bca90631289418536c3f9e1d1fb352ad1a1cc6`.

## Verified in the filing session

Each check is one of the script the filing prompt holds: the first three
before anything was written, the scan on the staged diff, the others on
the commit above and on this text.

- `main` was at the base, with the root tree and parents the prompt
  names, and the act's path and identifier were unused there.
- The act, and the three texts of its A7 items 2 to 4 at transfer commit
  `0b32a9616198d0c8546e905bf142fba39369f1cc`, had the SHA-256 values the
  act and the Founder's signature give; version 4 of the record check on
  `main` had the value A7 item 1 gives.
- `build/3b-m6-r1` was at the starting head above, with 14 commits on
  M6's binding base, and pull request 264 was an open draft there.
- The commit has the base as its only parent, the root tree above and
  exactly the two changes above; `git diff --check` is clean.
- The secret scan of `CONTRIBUTING.md` over the staged diff matched one
  line, line 127 of the act, on policy words alone.
- `attribution-shape-check.sh` passed in its `pr` and `prbody` modes.

## Not run

No install, build or test: the change touches no code. No command of the
act was run.

## Deviations

- The pushing account of transfer commits
  `0b32a9616198d0c8546e905bf142fba39369f1cc` and
  `c63c87ebb5ab694cc854e4d356e1f7b0559d77d5` is recorded as not
  established. The Founder accepted that for both on 2026-12-28. The
  bytes were read back from GitHub and match the signed texts.
{{DEVIATIONS}}

## Not done

This pull request starts nothing. The correction's builder session
starts only after it has merged and the Founder's setup command has run
(B4 item 2 of the act). It does not touch pull request 264, which stays
a draft, or `build/3b-m6-r1`, and it starts no step of M7. It changes no
earlier decision record and no existing entry of the log.

It touches `docs/decisions/`, so it merges only by an act of the Founder
naming its exact head (C2 of the act). It is a draft; it is not marked
ready, and no review is requested.

Generated with Claude Code

{{CO_AUTHORED_BY}}

Role-Id: builder
Actor-Id: session:claude-code/tui-dec-20261228-01-filing
Execution-Surface: claude-code
END PULL REQUEST BODY
