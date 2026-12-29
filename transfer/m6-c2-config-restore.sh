#!/bin/bash
# m6-c2-config-restore.sh, version 1: puts the second governed configuration back to the text of DEC-20261213-01 B2, under
# DEC-20261228-01 Addendum 1 B5, after version 6 of the M6 delivery command has delivered with B17 passed on both hosts.
# Run once, on the MacBook, in a plain terminal:  /bin/bash -p m6-c2-config-restore.sh
# It removes the two lines of A2 from one file and keeps a copy of the file as the builder ran in it. It runs no Codex, uses
# no network and no login, and changes nothing else.
set -u
set -o pipefail
export LC_ALL=C
ME=/Users/michaeldaley
CH2=$ME/.codex-governed-2
CF2=$CH2/config.toml
RAN=ac2edbdc569ca62519a81c78b3b0f27a0f257099f8e7e2837e63d27152b87be5
B2=2066eed52bc2d2269050633e2768117fb2f2b98515fd18badb65e6f07139d1cc
H=b22909b96b5a6066769430e40e2486da18884498
O=$ME/builds/m6-c2-config-record
DONE="The file was not changed."
die() { echo "STOP: $1. $DONE Send this output to the drafting assistant."; exit 1; }
h() { shasum -a 256 < "$1" | cut -c1-64; }
test -z "${CLAUDECODE:-}${CODEX_SANDBOX:-}${CODEX_THREAD_ID:-}" || die "run this in a plain terminal, not inside an agent session"
test "$(uname -s)" = Darwin || die "run this on the MacBook"
for t in shasum grep pgrep mv cp; do command -v $t >/dev/null || die "$t not found"; done
test -f "$CF2" && test ! -L "$CF2" || die "$CF2 is not a plain file"
X=$(h "$CF2")
if test "$X" = "$B2"; then echo "ALREADY RESTORED: $CF2 is $B2; nothing was changed."; exit 0; fi
test "$X" = "$RAN" || die "the second governed configuration is $X, neither $RAN nor $B2"
S=$(grep -lxF "Result: macbook=PASS ubuntu=PASS" "$ME"/builds/m6-c2-delivery/run-*/b17-summary.txt 2>/dev/null | while IFS= read -r f; do head -1 "$f" | grep -qF "at $H by the Founder delivery command, version 6," && echo "$f"; done)
test -n "$S" || die "no record of version 6 of the delivery command shows B17 passed on both hosts at $H"
N=$(pgrep -f "$ME/builds/codex-governed-0.177.4/node_modules/@openai/codex(-darwin-arm64/vendor/|/bin/codex[.]js)" | wc -l | tr -d ' ')
M=$(pgrep -f "$CH2/packages/" | wc -l | tr -d ' ')
test "$N$M" = 00 || die "a process of the second governed build runs ($N, $M): quit it first"
test ! -e "$O" || die "$O already exists"
mkdir -m 700 "$O" && cp "$CF2" "$O/config-the-builder-ran-in.toml" && test "$(h "$O/config-the-builder-ran-in.toml")" = "$RAN" || die "the copy of the file could not be made in $O"
grep -vxF -e 'model_reasoning_effort = "persistent"' -e 'service_tier = "fast"' "$CF2" > "$O/config-of-B2.toml"
test "$(h "$O/config-of-B2.toml")" = "$B2" || die "the text without the two lines is not $B2"
chmod 600 "$O/config-of-B2.toml" || die "the mode of the new file could not be set"
test "$(h "$CF2")" = "$RAN" || die "the file changed while this ran"
DONE="The file may have been replaced: its state is not established."
mv "$O/config-of-B2.toml" "$CF2" || die "the file could not be replaced"
test "$(h "$CF2")" = "$B2" && test ! -L "$CF2" || die "the file is not $B2 after the replacement"
echo "RESTORED: $CF2 is $B2, the text of DEC-20261213-01 B2, $(wc -l < "$CF2" | tr -d ' ') lines, mode $(ls -l "$CF2" | cut -c1-10)."
echo "The file the builder ran in is kept as $O/config-the-builder-ran-in.toml, $RAN. No Codex was run. Paste this output to the drafting assistant."
