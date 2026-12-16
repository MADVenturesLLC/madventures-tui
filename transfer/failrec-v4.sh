cd ~ && bash -ec '
# Read-only: step (g) of the failed-start check again, with version 4 of the record check (DEC-20261215-01 Addendum 1),
# over the failed record alone. Save the check from the drafting assistant in /Users/michaeldaley/Downloads first; a
# browser may name it record-check-2-slice (1).mjs, which is found by its SHA-256. It runs neither build and changes
# nothing; Bun runs with an empty temporary folder as its home and working folder, which is removed on exit. It prints
# names, types, counts, times and SHA-256 values as the check prints them, never a message. Paste its whole output to
# the drafting assistant.
set -u
die() { echo "STOP: $1"; exit 1; }
h256() { shasum -a 256 "$1" | cut -c1-64; }
cnt() { wc -l | tr -d " "; }
ME=/Users/michaeldaley; B=$ME/builds; W=$B/m6-c1; CH2=$ME/.codex-governed-2; CX2=2066eed52bc2d2269050633e2768117fb2f2b98515fd18badb65e6f07139d1cc
G1=$B/codex-governed-0.167.0; G2=$B/codex-governed-0.177.4; L1=$B/codex-governed; L2=$B/codex-governed-2
K=record-check-2-slice.mjs; XK=b2366a292b34ac789895e41b673ef7f42005d0c5dab08306b600f8b11964c8d3; NCASES=366
FREL=2026/12/15/rollout-2026-12-15T00-18-01-01a27822-e1c8-7f21-80a7-4c2ee1b2948a.jsonl; XF=2a1ea906587c6bf3a1fe54c2a2ae6de6e652c66813190ca24237437c92178408
RB=$ME/.bun/bin/bun; RX=35d20dd0263e5c950194434b925454fdfa9ba6e4467da960410fa05b08a7a5b5; RV=744846f844374847c902b5e7fd59b4342a51ef99
TSD=$B/m6-r1/tui/node_modules/typescript; XTS=3ae902c92cc44dace175c0e69e13a4b0899f6983c6121d76b9ab8dd5795e7675
echo "=== the failed record under version 4 of the record check, $XK (DEC-20261215-01 Addendum 1); read-only (bash $BASH_VERSION)"
test -z "${CLAUDECODE:-}${CODEX_SANDBOX:-}${CODEX_SANDBOX_NETWORK_DISABLED:-}${CODEX_HOME:-}${CODEX_THREAD_ID:-}" || die "run this in a plain terminal, not inside an agent session (or unset CODEX_HOME)"
test "$(uname -sm)" = "Darwin arm64" || die "run this on the MacBook"
test "$HOME" = "$ME" || die "the home folder is not $ME"
for t in shasum pgrep find awk sed grep jq mktemp; do command -v $t >/dev/null || die "$t not found"; done
T=$(mktemp -d); trap "rm -rf \"$T\"" EXIT; mkdir "$T/home" "$T/run"
N1=$(pgrep -f "$G1/" | cnt); N2=$(pgrep -f "$G2/" | cnt); NL1=$(pgrep -f "$L1( |\$)" | cnt); NL2=$(pgrep -f "$L2( |\$)" | cnt)
echo "processes of the 0.167.0 build: $N1; of the 0.177.4 build: $N2; of the first launcher: $NL1; of the second launcher: $NL2"
test "$N1$N2$NL1$NL2" = 0000 || die "a process of a governed build runs: quit every governed session first"
KS=""; for f in "$ME/Downloads/record-check-2-slice"*.mjs; do if [ -f "$f" ] && [ ! -L "$f" ] && [ "$(h256 "$f")" = "$XK" ]; then KS=$f; break; fi; done
test -n "$KS" || die "no file $ME/Downloads/record-check-2-slice*.mjs has SHA-256 $XK: save version 4 of the check there first"
cp "$KS" "$T/run/$K"; test "$(h256 "$T/run/$K")" = "$XK" || die "the copy of the check is not $XK"
FR=$CH2/sessions/$FREL; test -f "$FR" && test ! -L "$FR" && test "$(h256 "$FR")" = "$XF" || die "the failed record $FR is missing, a link, or not $XF"
test "$(h256 "$CH2/config.toml")" = "$CX2" || die "the second configuration is not $CX2"
NEF=""; rb() { (cd "$T/run" && env HOME="$T/home" XDG_CONFIG_HOME="$T/home" BUN_RUNTIME_TRANSPILER_CACHE_PATH=0 "$RB" $NEF "$@"); }
test -f "$RB" && test "$(h256 "$RB")" = "$RX" && test "$(rb --version)" = 1.4.2 && test "$(rb -e "process.stdout.write(Bun.revision)")" = "$RV" || die "the Bun runtime $RB is not 1.4.2 $RV $RX"
if rb --no-env-file -e "0" >/dev/null 2>&1; then NEF=--no-env-file; fi
test "$(jq -r .version "$TSD/package.json" 2>/dev/null)" = 5.9.3 && test "$(h256 "$TSD/lib/typescript.js")" = "$XTS" || die "$TSD is not the TypeScript 5.9.3 of bun.lock, $XTS"
HH=$T/home2; mkdir -p "$HH/sessions/$(dirname "$FREL")"; cp "$CH2/config.toml" "$HH/config.toml"; cp "$FR" "$HH/sessions/$FREL"
FL="--cli-version 0.177.4 --codex-home $HH --model gpt-6.3-astra --config-sha256 $CX2"
echo "the check $KS: $XK; the failed record $FREL: $XF; Bun 1.4.2 $RV, run with an empty temporary folder as its home and working folder${NEF:+, with $NEF}; TypeScript 5.9.3 $XTS"
echo "a temporary home with a copy of $CH2/config.toml and of the failed record alone; the flags of delivery v4 with that home: --cli-version 0.177.4 --codex-home TEMPORARY-HOME --model gpt-6.3-astra --config-sha256 $CX2"
echo "=== the self-test"
rb "$T/run/$K" selftest "$TSD" "$W" "$T/run/selftest-records" $FL > "$T/st.txt" 2>&1 || true
grep "NOT AS EXPECTED" "$T/st.txt" || true; tail -2 "$T/st.txt"
test "$(tail -1 "$T/st.txt")" = SELFTEST_OK && grep -qx "self-test cases: $NCASES; not as expected: 0" "$T/st.txt" || die "the self-test did not end SELFTEST_OK with $NCASES cases; send this output to the drafting assistant"
echo "=== the check over the failed record alone"
rb "$T/run/$K" check "$TSD" "$W" "$HH/sessions" $FL > "$T/ck.txt" 2>&1 || true
sed "s|$HH|TEMPORARY-HOME|g" "$T/ck.txt"
grep -E "^(STOP REASON|MODEL_STOP): " "$T/ck.txt" > "$T/stops.txt" || true
NSL=$(grep -c "" "$T/stops.txt" || true)
OKS="STOP REASON: SESSION_STOP: 0 records hold a call, not exactly one (DEC-20261215-01 B8)"
TM=$(grep "^  turn " "$T/ck.txt" | awk -F" [|] " "{print \$2}" | sed "s/^model //" | LC_ALL=C sort -u | tr "\n" " ")
NRF=$(grep -c "^  a start refused before any model output: $(basename "$FREL"), started .* (DEC-20261215-01 Addendum 1)\$" "$T/ck.txt" || true)
FST=$(sed -n "s|^the session rule of DEC-20261215-01 B8: records 1; holding a call: none; holding none: rollout-[^ ]* (started \(.*\))\$|\1|p" "$T/ck.txt")
FSO=no; echo "$FST" | grep -qE "^[0-9]{4}-[0-9]{2}-[0-9]{2}T[0-9:.]+Z\$" && FSO=yes
echo "=== the result"
echo "stop lines: $NSL"; sed "s/^/    /" "$T/stops.txt"
echo "printed as a start refused before any model output: $NRF; models of its turns: ${TM:-no turn}; start time for the session rule: ${FST:-none}, of the form it compares: $FSO"
test "$(h256 "$FR")" = "$XF" || die "the failed record changed while this command ran"
if [ "$NSL" = 1 ] && [ "$(cat "$T/stops.txt")" = "$OKS" ] && [ "$(tail -1 "$T/ck.txt")" = CHECK_STOP ] && grep -qx "records whose starting folder is $W: 1" "$T/ck.txt" && [ "$NRF" = 1 ] && [ "$FSO" = yes ] && { [ -z "$TM" ] || [ "$TM" = "gpt-6.3-astra " ]; }; then
  echo "FAILREC_COMPATIBLE: delivery v4 will accept this record beside a builder record: version 4 of the record check reads it as a start refused before any model output, and stops on it alone only by the session rule, which a builder record holding a call satisfies"
else echo "FAILREC_INCOMPATIBLE: stop lines other than the one session-rule line, a record not read as a start refused before any model output, a turn naming another model, or a start time the session rule cannot compare: see above; send this output to the drafting assistant"; exit 1; fi
' || echo STOPPED
