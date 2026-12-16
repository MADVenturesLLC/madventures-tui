cd ~ && bash -ec '
# Read-only: the state of the builder folder of the correction of M6 and of the two governed builds after the builder
# session that stopped at the model notice (the ChatGPT account did not support gpt-6.3-astra; no model was chosen).
# Run it on the MacBook, in a terminal that is not an agent session. It runs neither build and changes nothing: git
# runs without optional locks, and Bun runs with an empty temporary folder as its home and working folder, which is
# removed on exit. It prints names, types, counts, key names, times, SHA-256 values and model names, never a message,
# an argument, an output or a command. Paste its whole output to the drafting assistant.
set -u
die() { echo "STOP: $1"; exit 1; }
h256() { shasum -a 256 "$1" | cut -c1-64; }
cnt() { wc -l | tr -d " "; }
DIFF=""; nb() { DIFF="$DIFF; $1"; echo "NOT AS THE SETUP LEFT IT: $1"; }
ME=/Users/michaeldaley; B=$ME/builds; W=$B/m6-c1; D=$W/tui; BR=build/3b-m6-r1
H=71576fb428c0d50fb0ca4b024adcc42c7f91331f; HT=ebb62b70f6ebfc0c39bd6455df115feaf4837254
XPS=a460d83ce21b6aa3503f46e0665093a02937644776e6bfb2394ede27e474c02a; XMS=8a8e18047d59cdd5cb217d4263c1da480a72874d18abd5ceecdcfb473753cac8
CH1=$ME/.codex-governed; CX1=7c3b7e2a863ec3b423de16251a00d7d41a81bdfa56e1bb56ef88e2ae86ec3a78
L1=$B/codex-governed; LX1=2b2735adbe0716568bcd346281113b3a3043da6c9f6f9cac03405f18d35f7c19; G1=$B/codex-governed-0.167.0
JX1=e14fc83739c13c1074b12bd1acce4010c893c7f6fbfc1593b4a31d74cabb57af; NX1=030316ecfbb41f4e7946e584b0063ef333b7a36cd312ba349f2f6869e39b62cc
CH2=$ME/.codex-governed-2; CX2=2066eed52bc2d2269050633e2768117fb2f2b98515fd18badb65e6f07139d1cc
L2=$B/codex-governed-2; LX2=409e6f9021cc05cf123157eb569ad4257d38dd945b665b12968f6ccd9a4cd75b; G2=$B/codex-governed-0.177.4
JX2=f9b71b1aa583ce0044f5b064997068db96696706e1922eff0dd071e25d9e6004; NX2=6d04966587a2a8e4673cb93d1e2ea42c750b272b30abfa03c69e70a32012dd53; NS2=287628112
PR=$CH2/sessions/2026/12/14/rollout-2026-12-14T16-05-38-01a27660-185d-78e2-a735-5294bb799589.jsonl; XPR=47206d80e6dd2eb4246ab659a67087f23a31a78096d9e4e1ba8097616839a138
K=record-check-2-slice.mjs; XK=b7d8fbf98c6e6347017b89bff99d3ed60e937462435095f56237883e571d2574; XTC=c2638947c539a7f4415a80cf273c517aef5a3b38
GH=https://github.com/MADVenturesLLC/madventures-tui.git; TSD=$B/m6-r1/tui/node_modules/typescript; XTS=3ae902c92cc44dace175c0e69e13a4b0899f6983c6121d76b9ab8dd5795e7675
RB=$ME/.bun/bin/bun; RX=35d20dd0263e5c950194434b925454fdfa9ba6e4467da960410fa05b08a7a5b5; RV=744846f844374847c902b5e7fd59b4342a51ef99
echo "=== M6 correction: the state after the builder start that stopped at the model notice; read-only (bash $BASH_VERSION)"
test -z "${CLAUDECODE:-}${CODEX_SANDBOX:-}${CODEX_SANDBOX_NETWORK_DISABLED:-}${CODEX_HOME:-}${CODEX_THREAD_ID:-}" || die "run this in a plain terminal, not inside an agent session (or unset CODEX_HOME)"
test "$(uname -sm)" = "Darwin arm64" || die "run this on the MacBook"
test "$HOME" = "$ME" || die "the home folder is not $ME"
for t in shasum pgrep find awk sed grep git mktemp jq; do command -v $t >/dev/null || die "$t not found"; done
T=$(mktemp -d); trap "rm -rf \"$T\"" EXIT; mkdir "$T/home" "$T/run"
NEF=""; rb() { (cd "$T/run" && env HOME="$T/home" XDG_CONFIG_HOME="$T/home" BUN_RUNTIME_TRANSPILER_CACHE_PATH=0 "$RB" $NEF "$@"); }
test -f "$RB" && test "$(h256 "$RB")" = "$RX" && test "$(rb --version)" = 1.4.2 && test "$(rb -e "process.stdout.write(Bun.revision)")" = "$RV" || die "the Bun runtime $RB is not 1.4.2 $RV $RX"
if rb --no-env-file -e "0" >/dev/null 2>&1; then NEF=--no-env-file; fi
echo "Bun 1.4.2 $RV, run with an empty temporary folder as its home and working folder${NEF:+, with $NEF}"

echo "=== (a) processes of the two governed builds, counts only"
P2="codex-governed-"; P2="$B/${P2}0.177.4/node_modules/@openai/codex(-darwin-arm64/vendor/|/bin/codex[.]js)"
N1=$(pgrep -f "$G1/" | cnt); N2=$(pgrep -f "$P2" | cnt); NL1=$(pgrep -f "$L1( |\$)" | cnt); NL2=$(pgrep -f "$L2( |\$)" | cnt)
ND1=$(pgrep -f "$CH1/packages/" | cnt); ND2=$(pgrep -f "$CH2/packages/" | cnt)
echo "the 0.167.0 build: $N1; the 0.177.4 build: $N2; the first launcher: $NL1; the second launcher: $NL2; under $CH1/packages: $ND1; under $CH2/packages: $ND2"
test "$N1$N2$NL1$NL2$ND1$ND2" = 000000 || nb "a process of a governed build runs"

echo "=== (b) the configurations, launchers and builds"
for p in "first configuration:$CH1/config.toml:$CX1" "second configuration:$CH2/config.toml:$CX2" "first launcher:$L1:$LX1" "second launcher:$L2:$LX2" \
  "first codex.js:$G1/node_modules/@openai/codex/bin/codex.js:$JX1" "first executable:$G1/node_modules/@openai/codex-darwin-arm64/vendor/aarch64-apple-darwin/bin/codex:$NX1" \
  "second codex.js:$G2/node_modules/@openai/codex/bin/codex.js:$JX2" "second executable:$G2/node_modules/@openai/codex-darwin-arm64/vendor/aarch64-apple-darwin/bin/codex:$NX2"; do
  n=${p%%:*}; r=${p#*:}; f=${r%:*}; x=${r##*:}
  if [ -f "$f" ]; then g=$(h256 "$f"); if [ "$g" = "$x" ]; then echo "$n: $x, unchanged"; else echo "$n: $g"; nb "the $n is $g, not $x"; fi; else nb "the $n $f is missing"; fi
done
X2=$G2/node_modules/@openai/codex-darwin-arm64/vendor/aarch64-apple-darwin/bin/codex
test "$(wc -c < "$X2" 2>/dev/null | tr -d " ")" = "$NS2" || nb "the second executable is not $NS2 bytes"

echo "=== (c) the folder $W"
test -d "$W" && test ! -L "$W" || die "$W is not a folder"
echo "mode of $W: $(ls -ld "$W" | cut -c1-10); entries: $(ls -A "$W" | LC_ALL=C sort | tr "\n" " ")"
test "$(ls -A "$W" | LC_ALL=C sort | tr "\n" " ")" = "logs m6 pr prompt tui " || nb "$W holds other entries than logs, m6, pr, prompt and tui"
find "$W" -path "$D" -prune -o -path "$W/prompt" -prune -o -path "$W/m6" -prune -o ! -type d -print > "$T/extra"
NX=$(grep -c "" "$T/extra" || true); echo "files in $W outside tui, prompt and m6: $NX"; sed "s|^$W/|    |" "$T/extra"
test "$NX" = 0 || nb "$NX file(s) in $W outside tui, prompt and m6"
for x in logs pr; do if [ -d "$W/$x" ]; then n=$(ls -A "$W/$x" | cnt); echo "$x/: $n entries"; test "$n" = 0 || nb "$x/ is not empty"; else nb "$x/ is missing"; fi; done
for x in "prompt:$XPS:16" "m6:$XMS:4"; do n=${x%%:*}; r=${x#*:}; xs=${r%:*}; ne=${r##*:}
  g=$(h256 "$W/$n/SHA256.txt" 2>/dev/null || echo missing); ok=no; (cd "$W/$n" && shasum -a 256 -c --status SHA256.txt) && ok=yes
  ea=$(ls -A "$W/$n" | cnt); echo "$n/SHA256.txt: $g; shasum -c passes: $ok; entries: $ea"
  test "$g" = "$xs" && test "$ok" = yes && test "$ea" = "$ne" || nb "$n/ is not as the setup left it ($xs, $ne entries)"; done
GO="env GIT_OPTIONAL_LOCKS=0 git -C $D"
HB=$($GO branch --show-current 2>/dev/null || echo none); HH=$($GO rev-parse HEAD 2>/dev/null || echo none); HTT=$($GO rev-parse "HEAD^{tree}" 2>/dev/null || echo none)
NS=$($GO status --porcelain --untracked-files=all --ignored 2>/dev/null | cnt); NST=$($GO stash list 2>/dev/null | cnt)
echo "tui: branch $HB at $HH, tree $HTT; status entries, untracked and ignored included: $NS; stashes: $NST"
$GO status --porcelain --untracked-files=all --ignored 2>/dev/null | cut -c1-3 | sort | uniq -c | sed "s/^/    status kinds: /" || true
test "$HB" = "$BR" && test "$HH" = "$H" && test "$HTT" = "$HT" && test "$NS" = 0 && test "$NST" = 0 || nb "tui is not clean on $BR at $H"

echo "=== (d) the session records that name $W"
cat > "$T/run/failcheck.mjs" <<"EOF"
import { readFileSync, readdirSync, lstatSync } from "node:fs";
import { join, basename } from "node:path";
import { createHash } from "node:crypto";
const [mode, ...args] = process.argv.slice(2);
const ok = s => (typeof s === "string" && /^[A-Za-z0-9_.:+-]{1,80}$/.test(s) ? s : s === undefined ? "-" : s === null ? "null" : typeof s === "number" || typeof s === "boolean" ? String(s) : "<other>");
const keys = o => (o && typeof o === "object" && !Array.isArray(o) ? Object.keys(o).sort().map(ok).join(",") : "-");
const tally = m => [...m].map(([k, v]) => v + " " + k).sort().join("; ") || "none";
if (mode === "records") {
  const [W, ...dirs] = args;
  const files = [], bad = [];
  const walk = d => { let es; try { es = readdirSync(d).sort(); } catch { bad.push(d); return; } for (const e of es) { const f = join(d, e); const st = lstatSync(f); if (st.isDirectory()) walk(f); else if (/^rollout-/.test(e)) files.push([f, st.isSymbolicLink()]); } };
  const hits = [];
  for (const d of dirs) {
    let present = true; try { lstatSync(d); } catch { present = false; }
    if (!present) { console.log(d + ": absent"); continue; }
    const before = files.length; walk(d);
    let named = 0, cwd = 0;
    for (const [f, link] of files.slice(before)) {
      let text; try { text = readFileSync(f, "utf8"); } catch { bad.push(f); continue; }
      if (text.includes(W)) named++;
      const items = []; let nj = 0;
      for (const l of text.split("\n")) { if (l.trim() === "") continue; try { items.push(JSON.parse(l)); } catch { nj++; } }
      const at = items.some(x => (x.type === "session_meta" || x.type === "turn_context") && x.payload && typeof x.payload.cwd === "string" && (x.payload.cwd === W || x.payload.cwd.startsWith(W + "/")));
      if (at) { cwd++; hits.push({ f, d, link, text, items, nj }); }
    }
    console.log(d + ": session record files " + (files.length - before) + "; naming " + W + " anywhere: " + named + "; with a session_meta or turn_context whose folder is " + W + " or under it: " + cwd);
  }
  for (const b of bad) console.log("UNREADABLE: " + b);
  console.log("records whose folder is " + W + ": " + hits.length);
  for (const h of hits) {
    const { f, d, link, text, items, nj } = h;
    const meta = items.find(x => x.type === "session_meta"); const mp = (meta && meta.payload) || {};
    console.log("--- " + basename(f) + " under " + d + (link ? " (A LINK)" : ""));
    console.log("relative path: " + f.slice(d.length + 1));
    console.log("SHA-256 " + createHash("sha256").update(readFileSync(f)).digest("hex") + "; lines " + text.split("\n").filter(l => l.trim() !== "").length + "; lines that are not JSON " + nj);
    console.log("started " + ok(mp.timestamp || (meta && meta.timestamp)) + "; last item at " + ok(items.length ? items[items.length - 1].timestamp : undefined) + "; cli_version " + ok(mp.cli_version) + "; originator " + ok(mp.originator) + "; source " + ok(mp.source) + "; model_provider " + ok(mp.model_provider));
    console.log("session_meta fields: " + keys(mp));
    console.log("one line per item: line | type | payload type | role | name | content part types | item type and keys | payload keys");
    items.forEach((x, i) => {
      const p = x && x.payload; const parts = [String(i + 1).padStart(3), ok(x.type), "ptype=" + ok(p && p.type)];
      if (p && p.role !== undefined) parts.push("role=" + ok(p.role));
      if (p && p.name !== undefined) parts.push("name=" + ok(p.name));
      if (p && Array.isArray(p.content)) parts.push("content=[" + p.content.map(c => ok(c && c.type)).join(",") + "]");
      if (p && p.item && typeof p.item === "object" && !Array.isArray(p.item)) { parts.push("item.type=" + ok(p.item.type)); parts.push("item.keys=" + keys(p.item)); }
      parts.push("keys=" + keys(p));
      console.log(parts.join(" | "));
    });
    const types = new Map(), evs = new Map(), its = new Map();
    for (const x of items) { types.set(ok(x.type), (types.get(ok(x.type)) || 0) + 1); const p = x.payload || {};
      if (x.type === "event_msg") evs.set(ok(p.type), (evs.get(ok(p.type)) || 0) + 1);
      if (x.type === "event_msg" && p.type === "item_completed" && p.item) its.set(ok(p.item.type), (its.get(ok(p.item.type)) || 0) + 1); }
    console.log("item types: " + tally(types)); console.log("event types: " + tally(evs)); console.log("item_completed item types: " + tally(its));
    const users = items.filter(x => x.type === "event_msg" && x.payload && x.payload.type === "item_completed" && x.payload.item && x.payload.item.type === "UserMessage").length;
    console.log("user messages (event_msg item_completed of item type UserMessage): " + users + "; event_msg user_message: " + items.filter(x => x.type === "event_msg" && x.payload && x.payload.type === "user_message").length + "; response_item messages of role user: " + items.filter(x => x.type === "response_item" && x.payload && x.payload.type === "message" && x.payload.role === "user").length);
    const calls = items.filter(x => (x.type === "response_item" && x.payload && /call$/.test(String(x.payload.type || ""))) || (x.type === "event_msg" && x.payload && x.payload.type === "item_completed" && x.payload.item && /call|commandexecution/i.test(String(x.payload.item.type || ""))));
    console.log("items that hold a call: " + calls.length + (calls.length ? " (" + tally(calls.reduce((m, x) => { const k = ok(x.payload.type === "item_completed" ? x.payload.item.type : x.payload.type) + " " + ok(x.payload.name); m.set(k, (m.get(k) || 0) + 1); return m; }, new Map())) + ")" : ""));
    const turns = items.filter(x => x.type === "turn_context");
    console.log("turn_context items: " + turns.length + "; models: " + (turns.map(t => ok(t.payload && t.payload.model)).join(", ") || "none"));
    const errs = [];
    const scan = (v, path, depth) => { if (!v || typeof v !== "object" || depth > 8) return; for (const [k, x] of Object.entries(v)) { const pth = path + "." + ok(k); if (/error|fail|unsupported|denied|invalid|refus/i.test(k)) errs.push(pth); if (x && typeof x === "object") scan(x, pth, depth + 1); } };
    items.forEach((x, i) => { const p = x.payload || {}; const t = [x.type, p.type, p.item && p.item.type].filter(Boolean).map(String);
      for (const s of t) if (/error|fail|unsupported|denied|invalid|refus|warn/i.test(s)) errs.push("line " + (i + 1) + ": type " + ok(s) + ", keys " + keys(p) + (p.item ? ", item keys " + keys(p.item) : ""));
      scan(p, "line " + (i + 1) + ": payload", 0); });
    console.log("error, failure or warning types and field names, without their text: " + (errs.length ? errs.length : "none")); for (const e of errs) console.log("    " + e);
    const RULED = { functions: { exec: "custom", wait: "function", request_user_input_async: "function", send_message_to_user_async: "function" }, clock: { sleep: "function" }, collaboration: { followup_task: "function", interrupt_agent: "function", list_agents: "function", send_message: "function", spawn_agent: "function", wait_agent: "function" } };
    const ats = items.map((x, i) => [x, i]).filter(([x]) => x.type === "response_item" && x.payload && x.payload.type === "additional_tools");
    const want = JSON.stringify(Object.keys(RULED).sort().map(ns => [ns, Object.keys(RULED[ns]).sort().map(n => [n, RULED[ns][n]])]));
    const atRes = ats.map(([x, i]) => { const ts = Array.isArray(x.payload.tools) ? x.payload.tools : [];
      const got = JSON.stringify(ts.map(e => [String(e && e.name), (Array.isArray(e && e.tools) ? e.tools : []).map(c => [String(c && c.name), String(c && c.type)]).sort()]).sort((a, b) => (a[0] < b[0] ? -1 : a[0] > b[0] ? 1 : 0)));
      const flat = ts.every(e => e && e.type === "namespace");
      return "line " + (i + 1) + ": " + (got === want && flat ? "exactly the ruled harness" : "NOT the ruled harness (" + ts.map(e => ok(e && e.name) + "[" + (Array.isArray(e && e.tools) ? e.tools.map(c => ok(c && c.name) + ":" + ok(c && c.type)).join(",") : "") + "]").join(" ") + ")"); });
    console.log("response_item additional_tools: " + ats.length + (ats.length ? "; " + atRes.join("; ") : ""));
    const mf = [];
    const mscan = (v, path, depth) => { if (!v || typeof v !== "object" || depth > 10) return; for (const [k, x] of Object.entries(v)) { const pth = path + "." + ok(k); if (/model|reroute|fallback|switch|change/i.test(k)) mf.push(pth + (typeof x === "string" && /^[a-z0-9.-]{1,40}$/.test(x) ? " = " + x : x === null || x === undefined ? " (null)" : typeof x === "object" ? " (an object or list)" : " (a value not shown)")); if (x && typeof x === "object") mscan(x, pth, depth + 1); } };
    items.forEach((x, i) => { mscan(x.payload, "line " + (i + 1) + ": " + ok(x.type) + ".payload", 0); const p = x.payload || {}; for (const ty of [x.type, p.type, p.item && p.item.type]) if (ty && /model|reroute|fallback|switch|change/i.test(String(ty))) mf.push("line " + (i + 1) + ": a type " + ok(String(ty))); });
    console.log("field names and types holding model, reroute, fallback, switch or change: " + mf.length); for (const m of mf) console.log("    " + m);
  }
} else if (mode === "models") {
  const [f, M] = args; const text = readFileSync(f, "utf8"); let j = null; try { j = JSON.parse(text); } catch { j = null; }
  console.log("models_cache.json: SHA-256 " + createHash("sha256").update(readFileSync(f)).digest("hex") + "; " + Buffer.byteLength(text) + " bytes; JSON: " + (j ? "yes" : "no"));
  if (j && typeof j === "object" && !Array.isArray(j)) {
    console.log("top-level fields: " + keys(j));
    for (const [k, v] of Object.entries(j)) if (/fetch|time|updated|etag|version|date/i.test(k)) console.log("  " + ok(k) + ": " + ok(v));
    const ms = Array.isArray(j.models) ? j.models : null;
    if (ms) { console.log("models listed: " + ms.length + "; slugs: " + ms.map(m => ok(m && (m.slug || m.id || m.model))).join(", ")); }
  }
  console.log("occurrences of " + M + " in the file: " + (text.split(M).length - 1));
}
EOF
NC=0
rb "$T/run/failcheck.mjs" records "$W" "$CH1/sessions" "$CH1/archived_sessions" "$CH2/sessions" "$CH2/archived_sessions" > "$T/rec.txt" 2>&1 || NC=$?
cat "$T/rec.txt"; test "$NC" = 0 || nb "the reading of the session records failed (exit $NC)"
NR=$(sed -n "s|^records whose folder is $W: \([0-9]*\)\$|\1|p" "$T/rec.txt")
test "$NR" = 1 && test "$(grep -c "^--- rollout-.* under $CH2/sessions\$" "$T/rec.txt")" = 1 || nb "not exactly one record naming $W, under $CH2/sessions: ${NR:-none}"
grep -q "^items that hold a call: 0\$" "$T/rec.txt" || nb "the record holds a call, or none was read"
! grep -q "^UNREADABLE: " "$T/rec.txt" || nb "a session folder or record could not be read"

echo "=== (e) $CH2/rules"
if [ -f "$PR" ] && [ ! -L "$PR" ] && [ "$(h256 "$PR")" = "$XPR" ]; then echo "the probe record: $XPR, unchanged"; else nb "the probe record $PR is not $XPR"; fi
if [ -e "$CH2/rules" ] || [ -L "$CH2/rules" ]; then
  NRO=$(find "$CH2/rules" ! -type d | cnt); NRU=$(find "$CH2/rules" ! -type d \( -newer "$PR" -o -cnewer "$PR" \) 2>/dev/null | cnt)
  echo "$CH2/rules: files $NRO; written, changed or added since the probe record: $NRU"; find "$CH2/rules" ! -type d | sed "s|^$CH2/rules/|    |"
  test "$NRU" = 0 || nb "$NRU file(s) under $CH2/rules since the probe record"
else echo "$CH2/rules: absent"; fi

echo "=== (f) $CH2/models_cache.json"
if [ -f "$CH2/models_cache.json" ]; then rb "$T/run/failcheck.mjs" models "$CH2/models_cache.json" gpt-6.3-astra 2>&1 || echo "the cache could not be read"; ls -l "$CH2/models_cache.json" | awk "{print \"modified: \" \$6 \" \" \$7 \" \" \$8}"
else echo "$CH2/models_cache.json: absent"; fi

echo "=== (g) the signed record check $K over the failed record alone, as delivery v3 would run it"
FV=""; FREASON=""
FRL=$(grep -c "^--- rollout-.* under $CH2/sessions\$" "$T/rec.txt" || true); FREL=$(sed -n "s|^relative path: ||p" "$T/rec.txt" | head -1)
if [ "$NR" = 1 ] && [ "$FRL" = 1 ] && [ -n "$FREL" ] && [ -f "$CH2/sessions/$FREL" ]; then
  KS=$ME/Downloads/$K; KSRC=""
  if [ -f "$KS" ] && [ ! -L "$KS" ] && [ "$(h256 "$KS")" = "$XK" ]; then cp "$KS" "$T/run/$K"; KSRC=$KS
  elif env GIT_OPTIONAL_LOCKS=0 git -C "$D" cat-file -e "$XTC:transfer/$K" 2>/dev/null; then env GIT_OPTIONAL_LOCKS=0 git -C "$D" show "$XTC:transfer/$K" > "$T/run/$K"; KSRC="transfer/$K at $XTC, read from the objects of $D"
  elif git init -q --bare "$T/fx" && env GIT_TERMINAL_PROMPT=0 git -C "$T/fx" fetch -q --depth 1 "$GH" "$XTC" 2>/dev/null && git -C "$T/fx" show "$XTC:transfer/$K" > "$T/run/$K" 2>/dev/null; then KSRC="transfer/$K at $XTC, fetched from GitHub into the temporary folder"; fi
  if [ -z "$KSRC" ] || [ "$(h256 "$T/run/$K")" != "$XK" ]; then FV=FAILREC_NOT_TRIED; FREASON="the check $K $XK is neither in $KS nor at $XTC of the transfer branch"
  elif ! { [ "$(jq -r .version "$TSD/package.json" 2>/dev/null)" = 5.9.3 ] && [ "$(h256 "$TSD/lib/typescript.js")" = "$XTS" ]; }; then FV=FAILREC_NOT_TRIED; FREASON="$TSD is not the TypeScript 5.9.3 of bun.lock, $XTS"
  else
    echo "the check $K $XK, from $KSRC; TypeScript 5.9.3 $XTS in $TSD"
    HH=$T/home2; mkdir -p "$HH/sessions/$(dirname "$FREL")"; cp "$CH2/config.toml" "$HH/config.toml"; cp "$CH2/sessions/$FREL" "$HH/sessions/$FREL"
    FL="--cli-version 0.177.4 --codex-home $HH --model gpt-6.3-astra --config-sha256 $CX2"
    echo "a temporary home with a copy of $CH2/config.toml and of the failed record alone, at sessions/$FREL; flags: $FL"
    rb "$T/run/$K" selftest "$TSD" "$W" "$T/run/selftest-records" $FL > "$T/st.txt" 2>&1 || true
    grep "NOT AS EXPECTED" "$T/st.txt" || true; tail -2 "$T/st.txt"
    if [ "$(tail -1 "$T/st.txt")" != SELFTEST_OK ] || ! grep -qx "self-test cases: 333; not as expected: 0" "$T/st.txt"; then FV=FAILREC_NOT_TRIED; FREASON="the self-test did not end SELFTEST_OK with 333 cases"
    else
      rb "$T/run/$K" check "$TSD" "$W" "$HH/sessions" $FL > "$T/ck.txt" 2>&1 || true
      cat "$T/ck.txt" | sed "s|$HH|TEMPORARY-HOME|g"
      grep -E "^(STOP REASON|MODEL_STOP): " "$T/ck.txt" | sed "s|$HH|TEMPORARY-HOME|g" > "$T/stops.txt" || true
      NSL=$(grep -c "" "$T/stops.txt" || true); echo "stop lines of the check: $NSL"; sed "s/^/    /" "$T/stops.txt"
      OKS="STOP REASON: SESSION_STOP: 0 records hold a call, not exactly one (DEC-20261215-01 B8)"
      TM=$(grep "^  turn " "$T/ck.txt" | awk -F" [|] " "{print \$2}" | sed "s/^model //" | LC_ALL=C sort -u | tr "\n" " ")
      echo "models of the turns of the failed record, as the check prints them: ${TM:-no turn}"
      FST=$(sed -n "s|^the session rule of DEC-20261215-01 B8: records 1; holding a call: none; holding none: rollout-[^ ]* (started \(.*\))\$|\1|p" "$T/ck.txt")
      FSO=no; echo "$FST" | grep -qE "^[0-9]{4}-[0-9]{2}-[0-9]{2}T[0-9:.]+Z\$" && FSO=yes
      echo "start time of the failed record for the session rule: ${FST:-none}; of the form the session rule compares: $FSO"
      if [ "$NSL" = 1 ] && [ "$(cat "$T/stops.txt")" = "$OKS" ] && [ "$(tail -1 "$T/ck.txt")" = CHECK_STOP ] && grep -qx "records whose starting folder is $W: 1" "$T/ck.txt" && [ "$FSO" = yes ] && { [ -z "$TM" ] || [ "$TM" = "gpt-6.3-astra " ]; }; then FV=FAILREC_COMPATIBLE
      else FV=FAILREC_INCOMPATIBLE; FREASON="stop lines other than the one session-rule line expected for a record with no call alone, a turn naming another model, or a start time the session rule cannot compare: see above"; fi
    fi
  fi
else FV=FAILREC_NOT_TRIED; FREASON="there is not exactly one record naming $W under $CH2/sessions"; fi
case "$FV" in
  FAILREC_COMPATIBLE) echo "FAILREC_COMPATIBLE: delivery v3 will accept this record beside a builder record: the signed record check stops on it alone only by the session rule, which a builder record holding a call satisfies";;
  FAILREC_INCOMPATIBLE) echo "FAILREC_INCOMPATIBLE: a new record check and delivery version would be needed: $FREASON";;
  *) echo "FAILREC_NOT_TRIED: $FREASON";; esac
echo "=== the result"
if [ -z "$DIFF" ]; then echo "FAILCHECK_AS_EXPECTED: no process; configurations, launchers and builds unchanged; $W as the setup left it; one record naming it, under $CH2/sessions, with no call; no rules file since the probe; paste this whole output to the drafting assistant"
else echo "FAILCHECK_DIFFERS:${DIFF#;}; paste this whole output to the drafting assistant"; exit 1; fi
# The verdict of (g) is printed above it, and is not part of this result.
' || echo STOPPED
