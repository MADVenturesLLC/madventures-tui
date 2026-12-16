cd ~ && bash -ec '
die() { echo "STOP: $1"; exit 1; }
echo "=== DEC-20261216-01 filing: a fresh full clone of MADVenturesLLC/madventures-tui at origin/main, version 1 (bash $BASH_VERSION)"
D=/Users/michaeldaley/madventures-tui-dec-20261216-01-filing; TB=claude/awesome-cray-vqrzbt
B=bf948c03a9cf58ef26f69535163e7ab42ad3fbfa
AP=transfer/DEC-20261216-01-m6-correction-verdict.md; AC=63acd8a303e54497b9fca2cf5bdfbb7d78a33e0f; AS=f82b39b2351619f6256e422ec41c2f2508c3f2fcd2dcc2d78637c330264d7e4d
PP=transfer/filing-prompt-dec-20261216-01-macbook.md; PS=b9abf75fbb4a51c4101ce75528c0bb756f0f97579444bec5ac2e2514174ea779
test -z "${CLAUDECODE:-}${CODEX_SANDBOX:-}${CODEX_SANDBOX_NETWORK_DISABLED:-}${CODEX_MANAGED_BY_NPM:-}${CODEX_MANAGED_PACKAGE_ROOT:-}${CODEX_THREAD_ID:-}" || die "run this in a plain terminal, not inside an agent session"
test "$(uname -s)" = Darwin || die "run this on the MacBook"
test ! -e "$D" || die "already exists: $D (move it aside to run again)"
export GIT_CONFIG_GLOBAL=/dev/null GIT_CONFIG_NOSYSTEM=1
git clone -q https://github.com/MADVenturesLLC/madventures-tui.git "$D" < /dev/null || die "clone failed"
cd "$D" || die "cannot enter $D"
test "$(git rev-parse --is-shallow-repository)" = false || die "the clone is shallow"
M=$(git rev-parse origin/main) || die "no origin/main"
test "$M" = "$B" || die "origin/main is $M, not $B, the merge of pull request 266 that this filing follows; send this output to the drafting assistant"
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
echo "CLONE READY: $D, detached at origin/main $M, the merge of pull request 266; a full clone with origin/$TB at $(git rev-parse origin/$TB); the act at $AC, SHA-256 $AS; the filing prompt at $Q, SHA-256 $PS; remote $(git remote get-url origin); git identity $(git config user.name)"
echo "NEXT: in a new tab run agentgh; gh api user --jq .login must print daley40-lab; then cd $D and start claude; then paste the filing prompt as its first message"
' || echo STOPPED
