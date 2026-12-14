cd ~ && bash -ec '
die() { echo "STOP: $1"; exit 1; }
echo "=== DEC-20261214-01 filing: a fresh full clone of MADVenturesLLC/madventures-tui at origin/main, version 1 (bash $BASH_VERSION)"
D=/Users/michaeldaley/madventures-tui-dec-20261214-01-filing; B=b8e39d52dcf85839332acfc612ebe8e6dcc109e5; TB=claude/awesome-cray-vqrzbt
AP=transfer/DEC-20261214-01-m6-records.md; AC=9fc5663199d8f3f0c28c490a902ca913976b3c62; AS=f2ce021892f8abfb7f547ca18cff495dffe11a6f01e8f69f9c0a7762a8aeb43c
PP=transfer/filing-prompt-dec-20261214-01-macbook.md; PS=ca45f134d7cda80f0e3fbe106b958b614d8546994876e5a2b74000e142e8177f
test -z "${CLAUDECODE:-}" || die "run this in a plain terminal, not inside an agent session"
test "$(uname -s)" = Darwin || die "run this on the MacBook"
test ! -e "$D" || die "already exists: $D (move it aside to run again)"
export GIT_CONFIG_GLOBAL=/dev/null GIT_CONFIG_NOSYSTEM=1
git clone -q https://github.com/MADVenturesLLC/madventures-tui.git "$D" < /dev/null || die "clone failed"
cd "$D" || die "cannot enter $D"
test "$(git rev-parse --is-shallow-repository)" = false || die "the clone is shallow"
M=$(git rev-parse origin/main) || die "no origin/main"
test "$M" = "$B" || die "origin/main is $M, not $B, the merge of pull request 263 the act was drafted at; send this output to the drafting assistant"
git rev-parse -q --verify "origin/$TB" >/dev/null || die "the transfer branch $TB is not in the clone"
C=$(git log -1 --format=%H "origin/$TB" -- "$AP")
test "$C" = "$AC" || die "the latest commit of $TB touching $AP is ${C:-none}, not $AC"
H=$(git show "$C:$AP" | shasum -a 256 | cut -d" " -f1)
test "$H" = "$AS" || die "$AP at $C has SHA-256 $H, not $AS"
Q=$(git log -1 --format=%H "origin/$TB" -- "$PP")
test -n "$Q" || die "the signed filing prompt $PP is not on $TB; commit it there first"
H=$(git show "$Q:$PP" | shasum -a 256 | cut -d" " -f1)
test "$H" = "$PS" || die "$PP at $Q has SHA-256 $H, not $PS, the signed prompt this command was made for"
git checkout -q --detach "$M" || die "cannot check out $M"
git config user.name daley40-lab
git config user.email 293512385+daley40-lab@users.noreply.github.com
test "$(git rev-parse HEAD)" = "$M" && test -z "$(git status --porcelain)" || die "the clone is not at $M and clean"
echo "CLONE READY: $D, detached at origin/main $M; a full clone with origin/$TB at $(git rev-parse origin/$TB); the act at $AC, SHA-256 $AS; the filing prompt at $Q, SHA-256 $PS; remote $(git remote get-url origin); git identity $(git config user.name)"
echo "NEXT: in a new terminal tab, cd $D and start Claude Code there with your agent launch command; then paste the filing prompt as its first message"
' || echo STOPPED
