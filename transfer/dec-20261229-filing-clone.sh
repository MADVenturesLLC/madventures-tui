cd ~ && bash -ec '
die() { echo "STOP: $1"; exit 1; }
echo "=== DEC-20261229 filing: a fresh, anonymous, full clone of MADVenturesLLC/madventures-tui at origin/main, version 7 (bash $BASH_VERSION)"
D=/Users/michaeldaley/madventures-tui-dec-20261229-filing; TB=claude/awesome-cray-vqrzbt; U=https://github.com/MADVenturesLLC/madventures-tui.git
B=f590d2aebddf7cf73cd65fb79763a9ba144ec5ab
PP=transfer/filing-prompt-dec-20261229-macbook.md; PS=aa3b97aa6510e0f36a545237b56aa61692bd11c664cb56661608d5564cf45ca3
test -z "${CLAUDECODE:-}${CODEX_SANDBOX:-}${CODEX_SANDBOX_NETWORK_DISABLED:-}${CODEX_MANAGED_BY_NPM:-}${CODEX_MANAGED_PACKAGE_ROOT:-}${CODEX_THREAD_ID:-}" || die "run this in a plain terminal, not inside an agent session"
test "$(uname -s)" = Darwin || die "run this on the MacBook"
test ! -e "$D" || die "already exists: $D (move it aside to run again)"
E=$(mktemp -d "${TMPDIR:-/tmp}/dec-20261229-clone.XXXXXX") || die "cannot make an empty home folder"
trap "rm -rf \"\$E\"" EXIT
L=$(ls -A "$E" && echo x) && test "$L" = x || die "cannot establish that the new home folder $E is empty"
G() { env -i HOME="$E" PATH=/opt/homebrew/bin:/usr/bin:/bin LC_ALL=C GIT_CONFIG_NOSYSTEM=1 GIT_CONFIG_GLOBAL=/dev/null GIT_TERMINAL_PROMPT=0 git -c credential.helper= -c credential.interactive=false -c core.askPass= -c http.extraHeader= -c http.followRedirects=false -c core.hooksPath=/dev/null "$@"; }
G clone -q -- "$U" "$D" < /dev/null || die "the anonymous clone failed; no credential was offered and none will be: send this output to the drafting assistant"
cd "$D" || die "cannot enter $D"
V=$(G remote get-url --all origin 2>/dev/null) || die "cannot read the fetch URL of origin"; test "$V" = "$U" || die "origin does not have exactly the one fetch URL $U"
V=$(G remote get-url --push --all origin 2>/dev/null) || die "cannot read the push URL of origin"; test "$V" = "$U" || die "origin does not have exactly the one push URL $U"
V=$(G ls-remote --get-url origin 2>/dev/null) || die "cannot resolve the URL of origin"; test "$V" = "$U" || die "origin resolves to another URL"
if G config --local --name-only --get-regexp "^(credential|url|http|include|includeif|push|hook)[.]|^remote[.]origin[.](pushurl|proxy|vcs|push|mirror|receivepack|uploadpack)\$|^core[.](askpass|sshcommand|hookspath)\$|[:@]" >/dev/null 2>&1; then die "the clone configuration holds a setting this command refuses"; else S=$?; test "$S" -eq 1 || die "git config could not be read (exit $S)"; fi
V=$(G rev-parse --is-shallow-repository) || die "cannot tell whether the clone is shallow"; test "$V" = false || die "the clone is shallow"
M=$(G rev-parse origin/main) || die "no origin/main"
test "$M" = "$B" || die "origin/main is $M, not $B, the merge of pull request 273 that this filing follows; send this output to the drafting assistant"
G rev-parse -q --verify "origin/$TB" >/dev/null || die "the transfer branch $TB is not in the clone"
K() {
  C=$(G log -1 --format=%H "origin/$TB" -- "transfer/$1") || die "the log of $TB could not be read for transfer/$1"
  test "$C" = "$2" || die "the latest commit of $TB touching transfer/$1 is ${C:-none}, not $2"
  H=$(set -o pipefail; G show "$C:transfer/$1" | shasum -a 256 | cut -d" " -f1) || die "reading transfer/$1 at $C failed, so its SHA-256 was not taken"
  test "$H" = "$3" || die "transfer/$1 at $C has SHA-256 $H, not $3"
}
K DEC-20261228-01-addendum-1-configuration.md 3f3623aae98662f7542ad4a8411f4da6ed104ecc af03e7af9351ec212b01d683e2e7015fabe33fdcc0ed033a54e164b05f2e6ea5
K DEC-20261228-01-addendum-2-review.md de6307f4022002db19ce50483aa2fe4c57475257 4c631968e0df1ef8a93695af7ddeaf0936c0ccad8c84b046ed4bac4fe1348d13
K DEC-20261229-01-m6-correction-2-verdict.md 903ce2b61031afabd2d9a4c542be641173ee064d 92fa00b05d50c9d3b36848f377d05188ba0115d15fb4676084c225058d0564c7
K DEC-20261229-02-m7-certification-2.md 903ce2b61031afabd2d9a4c542be641173ee064d 27112913da18b061b907f18e8707f58acacd8baec76209b15b2cc5ca94f41ba8
Q=$(G log -1 --format=%H "origin/$TB" -- "$PP")
test -n "$Q" || die "the signed filing prompt $PP is not on $TB; commit it there first"
H=$(set -o pipefail; G show "$Q:$PP" | shasum -a 256 | cut -d" " -f1) || die "reading $PP at $Q failed, so its SHA-256 was not taken"
test "$H" = "$PS" || die "$PP at $Q has SHA-256 $H, not $PS, the signed prompt this command was made for"
G checkout -q --detach "$M" || die "cannot check out $M"
G config user.name daley40-lab
G config user.email 293512385+daley40-lab@users.noreply.github.com
V=$(G rev-parse HEAD) || die "cannot read the HEAD of the clone"; test "$V" = "$M" || die "the clone is not at $M"
ST=$(G status --porcelain) || die "git status failed in the clone, so its state is not known"
test -z "$ST" || die "the clone is not clean"
L=$(ls -A "$E" && echo x) && test "$L" = x || die "cannot establish that nothing wrote into the empty home folder $E"
echo "CLONE READY: $D, detached at origin/main $M, the merge of pull request 273; a full clone with origin/$TB at $(G rev-parse origin/$TB); the two acts and the two addenda at their transfer commits, each with its signed SHA-256; the filing prompt at $Q, SHA-256 $PS; remote $(G remote get-url origin); git identity $(G config user.name)"
echo "NEXT: in a new tab run agentgh; then cd $D and start claude; then paste the filing prompt as its first message (the session checks its identity through its own guard)"
' || (s=$?; echo STOPPED; exit $s)
