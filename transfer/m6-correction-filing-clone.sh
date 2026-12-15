cd ~ && bash -ec '
die() { echo "STOP: $1"; exit 1; }
echo "=== DEC-20261215-01 filing: a fresh full clone of MADVenturesLLC/madventures-tui at origin/main, version 1 (bash $BASH_VERSION)"
D=/Users/michaeldaley/madventures-tui-dec-20261215-01-filing; TB=claude/awesome-cray-vqrzbt
B=5ccd02b4c1f3bcff39eecf35263da691fa033dd1
AP=transfer/DEC-20261215-01-m6-correction.md; AC=2ea6b4a68af30cc501baf9fe63bbaa51bbdba4e3; AS=8d72b1f10ef8131f5318c08a29dd15dda45c0e9616f8bbe3b152d52fb11c630a
PP=transfer/filing-prompt-dec-20261215-01-macbook.md; PS=c6df833d1f940b2196e04548d88b6f00638d2cec0082f2047740ac0f77da1f11
test -z "${CLAUDECODE:-}${CODEX_SANDBOX:-}${CODEX_SANDBOX_NETWORK_DISABLED:-}${CODEX_MANAGED_BY_NPM:-}${CODEX_MANAGED_PACKAGE_ROOT:-}${CODEX_THREAD_ID:-}" || die "run this in a plain terminal, not inside an agent session"
test "$(uname -s)" = Darwin || die "run this on the MacBook"
test ! -e "$D" || die "already exists: $D (move it aside to run again)"
export GIT_CONFIG_GLOBAL=/dev/null GIT_CONFIG_NOSYSTEM=1
git clone -q https://github.com/MADVenturesLLC/madventures-tui.git "$D" < /dev/null || die "clone failed"
cd "$D" || die "cannot enter $D"
test "$(git rev-parse --is-shallow-repository)" = false || die "the clone is shallow"
M=$(git rev-parse origin/main) || die "no origin/main"
test "$M" = "$B" || die "origin/main is $M, not $B, the merge of pull request 265 that this filing follows; send this output to the drafting assistant"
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
echo "CLONE READY: $D, detached at origin/main $M, the merge of pull request 265; a full clone with origin/$TB at $(git rev-parse origin/$TB); the act at $AC, SHA-256 $AS; the filing prompt at $Q, SHA-256 $PS; remote $(git remote get-url origin); git identity $(git config user.name)"
echo "NEXT: in a new tab run agentgh; gh api user --jq .login must print daley40-lab; then cd $D and start claude; then paste the filing prompt as its first message"
' || echo STOPPED
