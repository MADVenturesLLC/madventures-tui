cd ~ && bash -ec '
# Run once. If it stops after it has changed prompt/ or pr/, tell the drafting assistant; do not run it again.
set -u
die() { echo "STOP: $1"; exit 1; }
h256() { shasum -a 256 "$1" | cut -c1-64; }
echo "=== H3 correction: resume message 2 into the builder folder (bash $BASH_VERSION)"
echo "Run this once, with the builder session closed. If it stops after the line CHANGING THE FOLDER, do not run it again; send the whole output to the drafting assistant."
G="env -u GH_TOKEN -u GITHUB_TOKEN gh"; R=MADVenturesLLC/madventures-tui; TB=claude/awesome-cray-vqrzbt
W=/Users/michaeldaley/builds/h3-r1; D=$W/tui; P=$W/prompt; Q=$W/pr; BR=build/3b-h3-r1
HD=65883f2f137efc7eff2ea47bc0cee27975216d80; L487=635c5f4ca85132f611b99550003564e610f5372d50ffa05a63993049970cd68b; EVS=ff933a4b63bf64e02c179fcd105a3255bb6324b824705dcad3a8f174b88144d3
RH=29fe3a207676fd4846779ddc8fe28630e425eeba16cb81cad350af688c5391eb; RF=ff08c014c4b6735fde4315413c177a4e83592d9c890ce7562e75a73d473fe44d; RB=71459c3987337d147dcd7eda9dd6a60ffb243e93695c88fdd052d78b118f1a43; RT=9be4d1dd2f9bb35f67c882abe356212331a9934f900819e52c9948bc5af84cdb
UNUSED="069 107 112 128 140 147 154 161 168 176 192 199 208 234 241 248 263 284 291 298 305 313 331 332 333 334 340 361 403 418 468"
F=builder-prompt-h3-codex-macbook.md; X=3b6589907775c8b8fb8d9b13281171450b77ed4db4d0e00a578e7885aa2fd43f
M1=resume-h3-1-cleanup-wait.md; XM1=285581fa4b594e79b3e8e54ed0b105d5bd62b63c46d7704038730d0422c29c2b
M2=resume-h3-2-copilot-corrections.md; XM2=38b66055228bd5795166c22bfd68a28dd0842bf4d9960118aa0d89a27340f0ad
test -z "${CLAUDECODE:-}" || die "run this in a plain terminal, not inside an agent session"
test "$(uname -sm)" = "Darwin arm64" || die "run this on the MacBook"
case "$XM2" in *[!0-9a-f]*) die "the SHA-256 of the signed resume message in this command is not set";; esac
test ${#XM2} = 64 || die "the SHA-256 of the signed resume message in this command is not set"
for t in gh shasum seq pbcopy pbpaste; do command -v $t >/dev/null || die "$t not found"; done
NM="her"; NM="${NM}mes"; HP="[${NM:0:1}]${NM:1}"; NH=$(ps -axo command= | grep -i -e "$HP" | grep -v -e chrome-devtools-mcp | wc -l | tr -d " ")
echo "processes naming $NM, counts only: $NH"; test "$NH" = 0 || die "stop $NM first: $NH processes name it (this command uses the decivantiq login; DEC-20261129-01 B14)"
test "$($G api user --jq .login)" = decivantiq || die "gh login is not decivantiq"
echo "=== the builder folder as the delivery left it; the working tree is not touched"
export GIT_CONFIG_GLOBAL=/dev/null GIT_CONFIG_NOSYSTEM=1 GIT_OPTIONAL_LOCKS=0
test "$(git -C "$D" rev-parse HEAD)" = "$HD" || die "HEAD is not $HD"
test "$(git -C "$D" branch --show-current)" = "$BR" || die "not on $BR"
NC=$(git -C "$D" status --porcelain --untracked-files=all | wc -l | tr -d " "); test "$NC" = 0 || die "the working tree has $NC changed or new paths (names not printed)"
test -z "$(git -C "$D" stash list)" || die "the clone has a stash"
test "$($G api "repos/$R/git/ref/heads/$BR" --jq .object.sha)" = "$HD" || die "$BR on GitHub is not $HD"
test "$(LC_ALL=C ls -A "$Q" | tr "\n" " ")" = "h3-halt-1-report.md h3-report.md pr-body.md pr-title.txt " || die "pr/ is not exactly the halt report, the final report, the body and the title (hidden files count)"
test "$(h256 "$Q/h3-halt-1-report.md")" = "$RH" || die "pr/h3-halt-1-report.md is not $RH"
test "$(h256 "$Q/h3-report.md")" = "$RF" || die "pr/h3-report.md is not the final report $RF"
test "$(h256 "$Q/pr-body.md")" = "$RB" || die "pr/pr-body.md is not $RB"
test "$(h256 "$Q/pr-title.txt")" = "$RT" || die "pr/pr-title.txt is not $RT"
EXP=""; for n in $(seq -f "%03g" 1 487); do case " $UNUSED " in *" $n "*) ;; *) EXP="$EXP$n- ";; esac; done
test "$(LC_ALL=C ls -A "$W/logs" | cut -c1-4 | tr "\n" " ")" = "$EXP" || die "logs/ is not logs 001 to 487 but the 31 unused numbers, each number once, with nothing else"
test -f "$W/logs/487-delivery-verification.log" && test "$(h256 "$W/logs/487-delivery-verification.log")" = "$L487" || die "log 487 is not 487-delivery-verification.log at $L487"
test "$(LC_ALL=C ls -A "$W/evidence" | tr "\n" " ")" = "SHA256.txt corrected founder-close.json pty-refusal.json rejection-founder.json rejection-interrupt.json " || die "evidence/ is not the four transcripts, corrected/ and SHA256.txt"
test "$(h256 "$W/evidence/SHA256.txt")" = "$EVS" && test "$(grep -c "" "$W/evidence/SHA256.txt")" = 8 || die "evidence/SHA256.txt is not the eight lines at $EVS"
(cd "$W/evidence" && shasum -a 256 -c --status SHA256.txt) || die "evidence/SHA256.txt does not pass"
test "$(LC_ALL=C ls -A "$P" | tr "\n" " ")" = "SHA256.txt $F $M1 " || die "prompt/ is not the prompt, resume message 1 and SHA256.txt (hidden files count)"
(cd "$P" && shasum -a 256 -c --status SHA256.txt) && test "$(grep -c "" "$P/SHA256.txt")" = 2 && test "$(h256 "$P/$F")" = "$X" && test "$(h256 "$P/$M1")" = "$XM1" || die "prompt/ does not match its two-line SHA256.txt, the signed prompt and resume message 1"
echo "HEAD $HD on $BR, here and on GitHub, clean, no stash; pr/ the four files; logs/ 001 to 487 but the 31 unused; evidence/ six entries, SHA256.txt passes; prompt/ the signed prompt and resume message 1"
echo "=== resume message 2, from the transfer branch"
CHG=0; T=$(mktemp -d)
onexit() { rc=$?; rm -rf "$T"; if [ $rc -ne 0 ] && [ $CHG = 1 ]; then echo "STOPPED AFTER CHANGING THE FOLDER: prompt/ or pr/ may be changed; do not run this again; send this whole output to the drafting assistant"; fi; }
trap onexit EXIT
$G api "repos/$R/contents/transfer/$M2?ref=$TB" -H "Accept: application/vnd.github.raw" > "$T/$M2" || die "$M2 is not on $TB"
test "$(h256 "$T/$M2")" = "$XM2" || die "$M2 on $TB is not the signed text $XM2"
echo "$M2 is the signed text $XM2"
echo "=== CHANGING THE FOLDER"; CHG=1
chmod 755 "$P"; chmod u+w "$P/SHA256.txt"
cp "$T/$M2" "$P/"
(cd "$P" && shasum -a 256 "$F" "$M1" "$M2" > SHA256.txt)
chmod 444 "$P"/*; chmod 555 "$P"
(cd "$P" && shasum -a 256 -c --status SHA256.txt) && test "$(grep -c "" "$P/SHA256.txt")" = 3 || die "prompt/ check failed"
test "$(LC_ALL=C ls -A "$P" | tr "\n" " ")" = "SHA256.txt $F $M1 $M2 " || die "prompt/ does not hold the four files"
echo "=== the final report at $HD, renamed unchanged"
mv "$Q/h3-report.md" "$Q/h3-report-1.md"
test "$(h256 "$Q/h3-report-1.md")" = "$RF" && test "$(LC_ALL=C ls -A "$Q" | tr "\n" " ")" = "h3-halt-1-report.md h3-report-1.md pr-body.md pr-title.txt " || die "pr/ is not exactly the four files with the final report renamed"
pbcopy < "$P/$M2"
test "$(pbpaste | shasum -a 256 | cut -c1-64)" = "$XM2" || die "clipboard differs from the resume message"
echo "load now: $(uptime | sed "s/.*load averages*: //")"
CHG=0
echo "RESUME MESSAGE 2 ADDED; prompt/ SHA256.txt $(h256 "$P/SHA256.txt"); pr/h3-report-1.md $RF; HEAD $HD; resume message 2 COPIED"
echo "NEXT: restart $NM if you like; then resume the governed Codex session in $W and paste resume message 2 as your next message"
' || echo STOPPED
