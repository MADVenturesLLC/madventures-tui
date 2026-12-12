cd ~ && bash -ec '
# Run once, on the MacBook, in a terminal that is not an agent session, after the signed DEC-20261212-01 and resume message 1
# of M6 are on the transfer branch and before you resume the halted builder session. It adds the act to prompt/ and copies the
# resume message to the clipboard, and changes nothing else. If it stops after the line CHANGING PROMPT, do not run it again;
# send the whole output to the drafting assistant.
set -u
die() { echo "STOP: $1"; exit 1; }
h256() { shasum -a 256 "$1" | cut -c1-64; }
echo "=== M6 halt 1: DEC-20261212-01 into prompt/ and resume message 1 to the clipboard (bash $BASH_VERSION)"
ME=/Users/michaeldaley; W=$ME/builds/m6-r1; D=$W/tui; P=$W/prompt; Q=$W/pr; BR=build/3b-m6-r1; TB=claude/awesome-cray-vqrzbt
URL=https://github.com/MADVenturesLLC/madventures-tui.git
B=998bf121e7b83aeca6ed9c84618ccc632760dc82; M=b8e39d52dcf85839332acfc612ebe8e6dcc109e5; HD=ec243635dc7bbb28e57114c97e9abaa650f7277a
RS=3c98ae82d4b40dfe45086108152f8987542d0ddfe4b70b9b55d5199ff4bd3d59; LG=0395559602cc8ebf8c327897ed87ec6561c618d3843b1da47d06beb649321429
UNUSED="027 064 071 078 083 086 087 088 089 090 091 092 093 094 095 096 097 098 099 100 101 102 103 104 105 106 107 108 109 110 111 112 113 114 115 116 117 118 119 120 121 122 123 124 125 126 127 128 129"
A=DEC-20261212-01-host-facts-branch.md; XA=72e5bb1c3a2133b81eea4997864ddf422f9b3caba30cffc4d0a8fd563e5d5236
M1=resume-m6-1-host-facts.md; XM1=72ebf53afda8cd2577ab8c2d6f7769af5fe43a4e4825eb59247b75d58748ca1f
F=builder-prompt-m6-codex-macbook.md; SX=b9d20aea9bd1b9cf6e2e427b506c9b3e1a8d6793c527189a6559f598d1c703a8
PL="DEC-20261201-01-addendum-1-reinstall.md DEC-20261210-01-addendum-1-job-time-limits.md DEC-20261210-01-h3-records-and-m6.md SHA256.txt $F "
test -z "${CLAUDECODE:-}${CODEX_SANDBOX:-}${CODEX_SANDBOX_NETWORK_DISABLED:-}" || die "run this in a plain terminal, not inside an agent session"
test -t 0 || die "run this in a plain terminal, not inside an agent session: its input is not a terminal"
test "$(uname -sm)" = "Darwin arm64" || die "run this on the MacBook"
for t in git shasum seq mktemp pbcopy pbpaste; do command -v $t >/dev/null || die "$t not found"; done
for x in "$XA" "$XM1" "$SX" "$LG"; do case "$x" in *[!0-9a-f]*) die "a SHA-256 in this command is not set";; esac; test ${#x} = 64 || die "a SHA-256 in this command is not set"; done
HNM="her"; HNM="${HNM}mes"; HP="[${HNM:0:1}]${HNM:1}"
NH=$(ps -axo command= | grep -i -e "$HP" | grep -v -e chrome-devtools-mcp | wc -l | tr -d " ")
echo "processes naming $HNM, counts only: $NH, recorded; this command uses no decivantiq credential and does not stop for it (DEC-20261129-01 B14)"
echo "=== the builder folder as the halt left it; nothing is changed before the line CHANGING PROMPT"
export GIT_OPTIONAL_LOCKS=0
GL="env GIT_CONFIG_GLOBAL=/dev/null GIT_CONFIG_NOSYSTEM=1 git"
test -d "$W" && test ! -L "$W" && test -d "$D/.git" || die "$W is not the builder folder with its clone"
test "$($GL -C "$D" rev-parse HEAD)" = "$HD" || die "HEAD of the clone is not $HD: the session has moved since its halt"
test "$($GL -C "$D" branch --show-current)" = "$BR" || die "the clone is not on $BR"
test "$($GL -C "$D" rev-parse origin/main)" = "$M" || die "origin/main of the clone is not $M"
$GL -C "$D" merge-base --is-ancestor "$B" "$HD" || die "$B is not an ancestor of $HD"
ST=$($GL -C "$D" status --porcelain --untracked-files=all) || die "git status failed in the clone"
test -z "$ST" || die "the working tree has $(echo "$ST" | wc -l | tr -d " ") changed or new paths (names not printed)"
SL=$($GL -C "$D" stash list) || die "git stash list failed in the clone"
test -z "$SL" || die "the clone has a stash"
test "$(LC_ALL=C ls -A "$Q" | tr "\n" " ")" = "m6-report.md " || die "pr/ is not exactly the halt report m6-report.md (hidden files count)"
test "$(h256 "$Q/m6-report.md")" = "$RS" || die "pr/m6-report.md is not the halt report $RS"
EXP=""; for n in $(seq -f "%03g" 1 141); do case " $UNUSED " in *" $n "*) ;; *) EXP="$EXP$n- ";; esac; done
test "$(LC_ALL=C ls -A "$W/logs" | cut -c1-4 | tr "\n" " ")" = "$EXP" || die "logs/ is not logs 001 to 141 but the 49 unused numbers, each number once, with nothing else (hidden files such as .DS_Store count)"
test "$(cd "$W/logs" && for f in $(LC_ALL=C ls -A); do echo "$(h256 "$f")  $f"; done | shasum -a 256 | cut -c1-64)" = "$LG" || die "a log differs from the index my upload command made at the halt"
test -d "$W/evidence" && test ! -L "$W/evidence" && test -z "$(ls -A "$W/evidence")" || die "evidence/ is not an empty folder (hidden files count)"
test ! -e "$P/$A" && test ! -L "$P/$A" || die "ALREADY IN prompt/: $A; nothing was changed; do not run this again"
test "$(LC_ALL=C ls -A "$P" | tr "\n" " ")" = "$PL" || die "prompt/ is not the four texts of the setup and SHA256.txt (hidden files count)"
test "$(h256 "$P/SHA256.txt")" = "$SX" || die "prompt/SHA256.txt is not the one the setup wrote"
(cd "$P" && shasum -a 256 -c --status SHA256.txt) || die "prompt/SHA256.txt does not pass"
test "$(ls -ld "$P" | cut -c1-10)" = "dr-xr-xr-x" || die "prompt/ is not mode 555"
for f in $PL; do test "$(ls -l "$P/$f" | cut -c1-10)" = "-r--r--r--" || die "prompt/$f is not mode 444"; done
echo "HEAD $HD on $BR, origin/main $M, clean, no stash; pr/ the halt report; logs/ 001 to 141 but the 49 unused, as indexed; evidence/ empty; prompt/ the four texts of the setup, SHA256.txt passes, modes 555 and 444"
echo "=== the act and resume message 1, from the transfer branch, into a temporary folder"
CHG=0; T=$(mktemp -d) || die "cannot make a temporary folder"
onexit() { rc=$?; rm -rf "$T"; if [ $rc -ne 0 ] && [ $CHG = 1 ]; then echo "STOPPED AFTER CHANGING PROMPT: prompt/ may be changed; do not run this again; send this whole output to the drafting assistant"; fi; if [ $rc -ne 0 ] && [ $CHG = 2 ]; then echo "STOPPED AT THE CLIPBOARD ONLY: prompt/ is complete and verified, with $A at $XA; only the copy of resume message 1 to the clipboard failed; do not run this again; copy transfer/$M1 from the transfer branch by hand, check its SHA-256 is $XM1, and paste it"; fi; }
trap onexit EXIT
env -u GH_TOKEN -u GITHUB_TOKEN -u GIT_CONFIG_PARAMETERS -u GIT_CONFIG_COUNT -u GIT_ASKPASS -u SSH_ASKPASS GIT_CONFIG_GLOBAL=/dev/null GIT_CONFIG_NOSYSTEM=1 GIT_TERMINAL_PROMPT=0 git -c credential.helper= clone -q --bare --single-branch --no-tags -b "$TB" "$URL" "$T/r" || die "cannot read $TB from GitHub"
for pair in "$A:$XA" "$M1:$XM1"; do nm=${pair%%:*}; x=${pair##*:}
  TC=$($GL -C "$T/r" log -1 --format=%H "$TB" -- "transfer/$nm"); test -n "$TC" || die "transfer/$nm is not on $TB"
  $GL -C "$T/r" cat-file -e "$TC:transfer/$nm" 2>/dev/null || die "transfer/$nm was deleted at $TC"
  $GL -C "$T/r" show "$TC:transfer/$nm" > "$T/$nm"
  test "$(h256 "$T/$nm")" = "$x" || die "transfer/$nm at $TC is not the signed text $x"
  echo "$nm from $TC: $x"
done
echo "=== CHANGING PROMPT"; CHG=1
chmod 755 "$P"; chmod 644 "$P/SHA256.txt"
cp "$T/$A" "$P/$A"
(cd "$P" && shasum -a 256 "$A" >> SHA256.txt)
chmod 444 "$P/$A" "$P/SHA256.txt"; chmod 555 "$P"
(cd "$P" && shasum -a 256 -c --status SHA256.txt) && test "$(grep -c "" "$P/SHA256.txt")" = 5 || die "prompt/SHA256.txt does not pass with five lines"
test "$(head -4 "$P/SHA256.txt" | shasum -a 256 | cut -c1-64)" = "$SX" && test "$(tail -1 "$P/SHA256.txt")" = "$XA  $A" || die "prompt/SHA256.txt is not the four lines of the setup and the line of the act"
test "$(h256 "$P/$A")" = "$XA" || die "prompt/$A is not $XA"
test "$(LC_ALL=C ls -A "$P" | tr "\n" " ")" = "DEC-20261201-01-addendum-1-reinstall.md DEC-20261210-01-addendum-1-job-time-limits.md DEC-20261210-01-h3-records-and-m6.md $A SHA256.txt $F " || die "prompt/ does not hold exactly the six entries"
test "$(ls -ld "$P" | cut -c1-10)" = "dr-xr-xr-x" || die "prompt/ is not mode 555 again"
for f in $PL $A; do test "$(ls -l "$P/$f" | cut -c1-10)" = "-r--r--r--" || die "prompt/$f is not mode 444 again"; done
test "$($GL -C "$D" rev-parse HEAD)" = "$HD" || die "HEAD of the clone changed while this ran"
ST=$($GL -C "$D" status --porcelain --untracked-files=all) || die "git status failed in the clone"
test -z "$ST" || die "the working tree of the clone changed while this ran"
echo "prompt/ is complete and verified"; CHG=2
pbcopy < "$T/$M1"
test "$(pbpaste | shasum -a 256 | cut -c1-64)" = "$XM1" || die "the clipboard differs from resume message 1"
echo "load now: $(uptime | sed "s/.*load averages*: //")"
CHG=0
echo "ADDED OK: prompt/$A $XA; prompt/SHA256.txt $(h256 "$P/SHA256.txt"), five lines pass; HEAD $HD unchanged; resume message 1 $XM1 COPIED"
echo "NEXT: resume the halted governed Codex session in $W and paste resume message 1 as your next message"
' || echo STOPPED
