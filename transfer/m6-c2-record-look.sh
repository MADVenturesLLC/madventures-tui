#!/bin/bash
# m6-c2-record-look.sh, version 1: a read-only look at the record of the second M6 correction's builder session, after the
# delivery command, version 5, stopped on the second governed configuration. It decides nothing and is not the delivery check.
# Run once, on the MacBook, in a plain terminal, with the builder session quit:  /bin/bash -p m6-c2-record-look.sh
# It makes one new folder under ~/builds for its output, and changes nothing else. It uses no network, no GitHub login and no
# Codex. It prints names, times, counts, hashes and the values of settings, and no text of a message, a command or an output.
set -u
set -o pipefail
export LC_ALL=C GIT_OPTIONAL_LOCKS=0 GIT_CONFIG_GLOBAL=/dev/null GIT_CONFIG_NOSYSTEM=1
ME=/Users/michaeldaley
W=$ME/builds/m6-c2
D=$W/tui
CH2=$ME/.codex-governed-2
CF2=$CH2/config.toml
CS2=$CH2/sessions
XC=ac2edbdc569ca62519a81c78b3b0f27a0f257099f8e7e2837e63d27152b87be5
XK=b2366a292b34ac789895e41b673ef7f42005d0c5dab08306b600f8b11964c8d3
XB4=2dcff5987b35e4a1e7c60e1b9229f32f7ebca58376ea0af0d39ba2b6ef647689
XTS=3ae902c92cc44dace175c0e69e13a4b0899f6983c6121d76b9ab8dd5795e7675
RB=$ME/.bun/bin/bun
RX=35d20dd0263e5c950194434b925454fdfa9ba6e4467da960410fa05b08a7a5b5
TSD=$D/node_modules/typescript
TB=refs/remotes/origin/claude/awesome-cray-vqrzbt
O=$ME/builds/m6-c2-record-look-$(date -u +%Y%m%dT%H%M%SZ)
die() { echo "STOP: $1. Nothing was changed but the folder $O, if it was made. Send this output to the drafting assistant."; exit 1; }
h() { shasum -a 256 < "$1" | cut -c1-64; }
test -z "${CLAUDECODE:-}${CODEX_SANDBOX:-}${CODEX_THREAD_ID:-}" || die "run this in a plain terminal, not inside an agent session"
test "$(uname -s)" = Darwin || die "run this on the MacBook"
for t in git jq shasum awk perl; do command -v $t >/dev/null || die "$t not found"; done
test "$(h "$CF2")" = "$XC" || die "the second governed configuration is no longer $XC: it is $(h "$CF2")"
test "$(h "$RB")" = "$RX" || die "the Bun runtime is not $RX"
test "$(h "$TSD/lib/typescript.js")" = "$XTS" || die "the TypeScript of the clone is not the pinned one"
mkdir "$O" && mkdir "$O/home" "$O/one" || die "cannot make $O"
git -C "$D" show "$TB:transfer/record-check-2-slice.mjs" > "$O/record-check-2-slice.mjs" && test "$(h "$O/record-check-2-slice.mjs")" = "$XK" || die "the record check in the clone is not version 4, $XK"
git -C "$D" show "$TB:transfer/m6-deliver-5.sh" | awk '/b4-count.mjs" <<"B4COUNT_JS_7c1d"$/ { p = 1; next } /^B4COUNT_JS_7c1d$/ { p = 0 } p' > "$O/b4-count.mjs" && test "$(h "$O/b4-count.mjs")" = "$XB4" || die "the count of code from a string is not the signed text $XB4"
bun() { (cd "$O" && env HOME="$O/home" XDG_CONFIG_HOME="$O/home" BUN_RUNTIME_TRANSPILER_CACHE_PATH=0 "$RB" "$@"); }
echo "=== 1. version 4 of the record check, told to expect the configuration as it stands, $XC"
bun "$O/record-check-2-slice.mjs" check "$TSD" "$W" "$CS2" --cli-version 0.177.4 --codex-home "$CH2" --model gpt-6.3-astra --config-sha256 "$XC" > "$O/check.txt" 2>&1
cat "$O/check.txt"
M=$(sed -n "s|^the builder session record: \(rollout-[^ ,/]*\.jsonl\), started .*|\1|p" "$O/check.txt")
test "$(printf '%s\n' "$M" | grep -c .)" = 1 || M=$(find "$CS2" -type f -name "rollout-*.jsonl" -newer "$W/m6/SHA256.txt" -exec basename {} \;)
test "$(printf '%s\n' "$M" | grep -c .)" = 1 || die "the builder's record could not be named; the check above still stands"
P=$(find "$CS2" -type f -name "$M")
test -f "$P" || die "the builder's record $M was not found"
echo "=== 2. the count of code from a string over $M"
ln -s "$P" "$O/one/$M"
bun "$O/b4-count.mjs" "$TSD" "$W" "$O/one" > "$O/b4.txt" 2>&1
cat "$O/b4.txt"
echo "=== 3. the settings the record names, with the number of items that hold each (names with effort, tier, fast, speed or persist)"
jq -r 'select(.type != "response_item") | . as $i | (paths(scalars) | select(any(.[]; type == "string" and test("effort|tier|fast|speed|persist"; "i")))) as $p | ($i | getpath($p) | tostring) as $v | "\($i.type) \($i.payload.type? // "") \($p | map(tostring) | join(".")) = \(if ($v | test("^[A-Za-z0-9_.-]{1,40}$")) then $v else "(a longer value, not shown)" end)"' "$P" | sed -E 's/\.[0-9]+(\.|$)/.N\1/g' | sort | uniq -c > "$O/settings.txt" || die "the settings could not be read"
if test -s "$O/settings.txt"; then cat "$O/settings.txt"; else echo "none"; fi
echo "items that hold the persistent-mode instruction \"Persistence does not broaden that scope\": $(grep -c -F "Persistence does not broaden that scope" "$P")"
echo "=== 4. the turns, and what came after the final report"
jq -r 'select(.type == "event_msg") | .payload as $p | if ($p.type | test("^(task_started|task_complete|turn_aborted)$")) then "\(.timestamp) \($p.type)" elif $p.type == "item_completed" and ($p.item.type? // "") == "UserMessage" then "\(.timestamp) a message of the Founder" else empty end' "$P" > "$O/turns.txt" || die "the turns could not be read"
cat "$O/turns.txt"
T=$(TZ=UTC git -C "$D" log -1 --format=%cd --date=format-local:%Y-%m-%dT%H:%M:%SZ)
Q=$(perl -MPOSIX=strftime -e 'print strftime("%Y-%m-%dT%H:%M:%SZ", gmtime((stat($ARGV[0]))[9]))' "$W/pr/m6-c2-report.md") || die "the time of the final report could not be read"
echo "head of the clone: $(git -C "$D" rev-parse HEAD), committed $T; changed or new paths: $(git -C "$D" status --porcelain --untracked-files=all | wc -l | tr -d ' ')"
echo "final report file last written $Q, SHA-256 $(h "$W/pr/m6-c2-report.md"); its head line: $(grep -E '^Head: [0-9a-f]{40}$' "$W/pr/m6-c2-report.md" | tr '\n' ' ')"
jq -r --arg q "$Q" 'select(.timestamp > $q) | if .type == "event_msg" then "event \(.payload.type) \(.payload.item.type? // "")" elif .type == "response_item" then "item \(.payload.type) \(.payload.role? // .payload.name? // "")" else .type end' "$P" | sort | uniq -c > "$O/after.txt" || die "the end of the record could not be read"
echo "items of the record after that time, by kind:"
cat "$O/after.txt"
(cd "$O" && shasum -a 256 check.txt b4.txt settings.txt turns.txt after.txt > SHA256.txt)
test "$(h "$CF2")" = "$XC" || die "the second governed configuration changed while this ran"
echo "LOOK DONE: $O, SHA256.txt $(h "$O/SHA256.txt"). Paste this whole output to the drafting assistant."
