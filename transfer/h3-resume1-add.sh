cd ~ && bash -ec '
# Run once. If it stops after it has changed prompt/ or pr/, tell the drafting assistant; do not run it again.
set -u
die() { echo "STOP: $1"; exit 1; }
h256() { shasum -a 256 "$1" | cut -c1-64; }
echo "=== H3 halt 1: resume message 1 into the builder folder (bash $BASH_VERSION)"
echo "Run this once. If it stops after the line CHANGING THE FOLDER, do not run it again; send the whole output to the drafting assistant."
G="env -u GH_TOKEN -u GITHUB_TOKEN gh"; R=MADVenturesLLC/madventures-tui; TB=claude/awesome-cray-vqrzbt
W=/Users/michaeldaley/builds/h3-r1; D=$W/tui; P=$W/prompt; Q=$W/pr; BR=build/3b-h3-r1
HD=f257369bb25dac654892b9bcac8ce26e5f507ca2; RS=29fe3a207676fd4846779ddc8fe28630e425eeba16cb81cad350af688c5391eb; L379=3648675a2e1d4dca8298467145a4a65852810fce0165d5a16209dab5383f0ba8
UNUSED="069 107 112 128 140 147 154 161 168 176 192 199 208 234 241 248 263 284 291 298 305 313 331 332 333 334 340 361"
F=builder-prompt-h3-codex-macbook.md; X=3b6589907775c8b8fb8d9b13281171450b77ed4db4d0e00a578e7885aa2fd43f
M1=resume-h3-1-cleanup-wait.md; XM1=285581fa4b594e79b3e8e54ed0b105d5bd62b63c46d7704038730d0422c29c2b
test -z "${CLAUDECODE:-}" || die "run this in a plain terminal, not inside an agent session"
test "$(uname -sm)" = "Darwin arm64" || die "run this on the MacBook"
case "$XM1" in *[!0-9a-f]*) die "the SHA-256 of the signed resume message in this command is not set";; esac
test ${#XM1} = 64 || die "the SHA-256 of the signed resume message in this command is not set"
for t in gh shasum seq pbcopy pbpaste; do command -v $t >/dev/null || die "$t not found"; done
NM="her"; NM="${NM}mes"; NH=$(ps -axo command= | grep -i "[h]ermes" | grep -v -e chrome-devtools-mcp | wc -l | tr -d " ")
echo "processes naming $NM, counts only: $NH"; test "$NH" = 0 || die "stop $NM first: $NH processes name it (this command uses the decivantiq login; DEC-20261129-01 B14)"
test "$($G api user --jq .login)" = decivantiq || die "gh login is not decivantiq"
echo "=== the builder folder as the halt left it; the working tree is not touched"
export GIT_CONFIG_GLOBAL=/dev/null GIT_CONFIG_NOSYSTEM=1 GIT_OPTIONAL_LOCKS=0
test "$(git -C "$D" rev-parse HEAD)" = "$HD" || die "HEAD is not $HD"
test "$(git -C "$D" branch --show-current)" = "$BR" || die "not on $BR"
NC=$(git -C "$D" status --porcelain --untracked-files=all | wc -l | tr -d " "); test "$NC" = 0 || die "the working tree has $NC changed or new paths (names not printed)"
test -z "$(git -C "$D" stash list)" || die "the clone has a stash"
test "$(LC_ALL=C ls -A "$Q" | tr "\n" " ")" = "h3-report.md " || die "pr/ is not exactly the halt report (hidden files count)"
test "$(h256 "$Q/h3-report.md")" = "$RS" || die "pr/h3-report.md is not the halt report $RS"
EXP=""; for n in $(seq -f "%03g" 1 379); do case " $UNUSED " in *" $n "*) ;; *) EXP="$EXP$n- ";; esac; done
test "$(LC_ALL=C ls -A "$W/logs" | cut -c1-4 | tr "\n" " ")" = "$EXP" || die "logs/ is not logs 001 to 379 but the 28 unused numbers, each number once, with nothing else"
test -f "$W/logs/379-halt-verification.log" && test "$(h256 "$W/logs/379-halt-verification.log")" = "$L379" || die "log 379 is not 379-halt-verification.log at $L379"
test "$(ls -A "$W/evidence" | wc -l | tr -d " ")" = 6 && test -f "$W/evidence/SHA256.txt" || die "evidence/ is not the six entries of the R7 run with its SHA256.txt"
(cd "$W/evidence" && shasum -a 256 -c --status SHA256.txt) || die "evidence/SHA256.txt does not pass"
test "$(LC_ALL=C ls -A "$P" | tr "\n" " ")" = "SHA256.txt $F " || die "prompt/ is not the prompt and SHA256.txt (hidden files count)"
(cd "$P" && shasum -a 256 -c --status SHA256.txt) && test "$(grep -c "" "$P/SHA256.txt")" = 1 && test "$(h256 "$P/$F")" = "$X" || die "prompt/ does not match its one-line SHA256.txt and the signed prompt"
echo "HEAD $HD on $BR, clean, no stash; pr/ the halt report; logs/ 001 to 379 but the 28 unused; evidence/ six entries, SHA256.txt passes; prompt/ the signed prompt"
echo "=== resume message 1, from the transfer branch"
CHG=0; T=$(mktemp -d)
onexit() { rc=$?; rm -rf "$T"; if [ $rc -ne 0 ] && [ $CHG = 1 ]; then echo "STOPPED AFTER CHANGING THE FOLDER: prompt/ or pr/ may be changed; do not run this again; send this whole output to the drafting assistant"; fi; }
trap onexit EXIT
$G api "repos/$R/contents/transfer/$M1?ref=$TB" -H "Accept: application/vnd.github.raw" > "$T/$M1" || die "$M1 is not on $TB"
test "$(h256 "$T/$M1")" = "$XM1" || die "$M1 on $TB is not the signed text $XM1"
echo "$M1 is the signed text $XM1"
echo "=== CHANGING THE FOLDER"; CHG=1
chmod 755 "$P"; chmod u+w "$P/SHA256.txt"
cp "$T/$M1" "$P/"
(cd "$P" && shasum -a 256 "$F" "$M1" > SHA256.txt)
chmod 444 "$P"/*; chmod 555 "$P"
(cd "$P" && shasum -a 256 -c --status SHA256.txt) && test "$(grep -c "" "$P/SHA256.txt")" = 2 || die "prompt/ check failed"
test "$(LC_ALL=C ls -A "$P" | tr "\n" " ")" = "SHA256.txt $F $M1 " || die "prompt/ does not hold the three files"
echo "=== the halt report, renamed unchanged"
mv "$Q/h3-report.md" "$Q/h3-halt-1-report.md"
test "$(h256 "$Q/h3-halt-1-report.md")" = "$RS" && test "$(LC_ALL=C ls -A "$Q" | tr "\n" " ")" = "h3-halt-1-report.md " || die "pr/ is not exactly the renamed halt report"
pbcopy < "$P/$M1"
test "$(pbpaste | shasum -a 256 | cut -c1-64)" = "$XM1" || die "clipboard differs from the resume message"
echo "load now: $(uptime | sed "s/.*load averages*: //")"
CHG=0
echo "RESUME MESSAGE 1 ADDED; prompt/ SHA256.txt $(h256 "$P/SHA256.txt"); pr/h3-halt-1-report.md $RS; HEAD $HD; resume message 1 COPIED"
echo "NEXT: restart $NM if you like; then resume the halted governed Codex session in $W and paste resume message 1 as your next message"
' || echo STOPPED
