cd ~ && bash -ec '
die() { echo "STOP: $1"; exit 1; }
h256() { shasum -a 256 "$1" | cut -c1-64; }
echo "=== M4: the Founder delivery command of DEC-20261129-01 B12, version 1: 1 the record, the branch and the deliverables; 2 the Founder breaks; 3 the push and the draft; 4 B25 on both hosts; 5 the copies (bash $BASH_VERSION)"
TR=MADVenturesLLC/madventures-tui; G="env -u GH_TOKEN -u GITHUB_TOKEN gh"; TB=claude/awesome-cray-vqrzbt; CRED="credential.helper=!env -u GH_TOKEN -u GITHUB_TOKEN gh auth git-credential"
W=/Users/michaeldaley/builds/m4-r1; D=$W/tui; P=$W/prompt; Q=$W/pr; EV=$W/evidence; LG=$W/logs; BR=build/3b-m4-r1
B=97b8b4c67a4170c942dc1c3db96379783f718773; BP=afa547eba09f7bef7186a4c1b50eb31051520504; H=6ac5b5eb8633deb02230935b5190f2f7229b40d8
C10="3dfb6681e998f52cb1c787b75a93afe468cd9ae8 7ec47abee9d517d8ad8537650fbdf356561b850d f6d848c76b2966ef68d8f1cdc447f8ce3b55a897 0f0b38b48d0d0b2515b4453b8f770fdedbd188e3 043aa9cce28b9f504a24f56ef11718d0e0dab6d0 e332d5998ff9d9a0be5deca1ec2007dcbda4fcdc 3ab6aebd975bff7b725a7d8e1d49aa0f666915da 9af24481170c15f13467e7f4a1e9e488ed494777 24288cf4e653c41c18c44f16cdb2f47cff6b0337 6ac5b5eb8633deb02230935b5190f2f7229b40d8"
ID="daley40-lab <293512385+daley40-lab@users.noreply.github.com>"; AID=session:codex/3b-m4-r1
XCM=54a19fc6d1a04b727668378626efe59a271574ebf6afd6f56f52937a93673187; XCD=89789f650f2f6f38760bf73b2cb19112e5645b1fc1231fd0eb87dc339cae3cb5; XNS=e9c3e793c6bc4ccb67a6bfc4fa8dc9b396ac0fff5043855b8efa25319d728734
HR1=7a9e3a20d2f8d5b006b694f753ecc8cf979c6027fb9835411251781149ebfd62; HR2=4bc39ff7b39465167f1201df79f202f278116099c73c8005a12520cc3af8dc26; XR=1831d100695b25fd1909f8a2e54d53e0d556e9d7f39f8f9792687cd16c426de7
XPT=259376c0ef8b953ebc4ec66642dbf8daf775f82e55b606c403043881138323e4; XPB=af728bcbefd11a3fea1f2bc571cbdd2d42869c164e6c8215cec7b4e02ce19d37
XBL=c50bc6ae33f36a86b0dfefb0942a815a3befc29466414df3cd57c6710b73af24; XPK=ddfb4426ab3e99ed68e1fa59f8e25df54c6d94138fcd79e33c430fefe241249f; XE=2a915cfbb3a3b58cd68acae7b18ff83ca6a5b6e080d2ae0424c99a5546571137
XBP=2bd27a317100d9b73dbf874657ea0b40d33e2272880a63032e460f3ce41b175c; XR1=94847e7ca805178e09f6d5b34487f105493098f9a30c401316938147e8ea0acb; XR2=f7f03c24aeed1bcdefff6a11fa98dabd45674ab132faeb7fd9ca0eba7e0b1e5f
L863=863-final-custody.log; X863=cc1a1713f291422d7fbfaa8ffb5c336c2d4cfd9c6855e47a2267b861ace758a7; XLI=7303d44f6ce9b632e7877f344c0e2cda3e4402db5848e22f52dc73b86b36ea4e
BL=docs/verification/phase-3b-m4-build-log.md; PK=docs/verification/phase-3b-m4-evidence.md; HS=test/phase3a/harness-separation.test.ts; MT=apps/madbridge/src/tui/main.tsx
MODS="apps/madbridge/src/tui/App.tsx apps/madbridge/src/tui/main.tsx apps/madbridge/src/tui/panes/GovernancePane.tsx packages/broker/src/in-process-client.ts"
TUI4="apps/madbridge/src/tui/App.tsx apps/madbridge/src/tui/live/session-control.ts apps/madbridge/src/tui/main.tsx apps/madbridge/src/tui/panes/GovernancePane.tsx"
PINS="apps/madbridge/test/pty-focus.test.tsx=2faefe54d7c9be2051bce621629203072515263d58bc69b31bd2fe927faedb01 packages/protocol/src/adapter-registry.ts=6d96ef306ae724f0f6a8e2979c1c89388b0a3c9e10ea99f1842be6387bd8c5b4 packages/protocol/src/lifecycle-events.ts=9210012a505848a7379ab7b9cf9d840f33197de58f85b23c359653760479c603 packages/supervisor/src/build.ts=f728e1e37b0e9907f21875b2396eb2e1025718295d9bcfed7b61216ba1271854"
EVN="approval-client.jsonl attestation-deadlines.jsonl authentication-and-attestation.jsonl continuous-identity.jsonl eligibility-and-capability.jsonl governance-controls.jsonl guard-and-local-controls.jsonl health-barrier.jsonl malformed-frames.jsonl paused-writer.jsonl sanitized-export.jsonl"
CH=/Users/michaeldaley/.codex-governed; CS=$CH/sessions; RB=/Users/michaeldaley/.bun/bin/bun; RX=35d20dd0263e5c950194434b925454fdfa9ba6e4467da960410fa05b08a7a5b5; RV=1.4.2
TSD=$D/node_modules/typescript; XTS=3ae902c92cc44dace175c0e69e13a4b0899f6983c6121d76b9ab8dd5795e7675; XLK=a4456b4e2133404912b477ccf0196e4cfa41aed132f117d5ef85d4a25ce99830
K=h2-record-check.mjs; KC=730df3014bf31d2dc0770cb4d30a4a4a79e30afe; CX=c1834dcc689e94cf57fb123a09a0600225d8e97b428c648f14276136e3dd383f
XB4=2dcff5987b35e4a1e7c60e1b9229f32f7ebca58376ea0af0d39ba2b6ef647689; XSL=e150eeacdb406114d0bd4b4cd9eec4a304852ed2c3af303f959294f46e7e2150; XIN=ff6235a60fda3759322f03c46e8c8683d2e25cdbfc91ca6a7c5f0342c42be627
UP=transfer/m4/founder-delivery; FB=transfer/m4/founder-breaks; UH=michaeldaley@michaeldaley-z890-pro-rs-wifi-white; UF=m4-b25-run-6ac5b5eb.sh
export GIT_CONFIG_GLOBAL=/dev/null GIT_CONFIG_NOSYSTEM=1 GIT_OPTIONAL_LOCKS=0
KEYRE="sk-(cp|ant)-[A-Za-z0-9_-]{12,}|gh[pousr]_[A-Za-z0-9]{20,}|github_pat_[A-Za-z0-9_]{20,}|AKIA[0-9A-Z]{16}|xox[abposr]-[A-Za-z0-9-]{10,}|npm_[A-Za-z0-9]{36}|BEGIN [A-Z ]*PRIVATE KEY|(^|[^A-Za-z0-9])sk-[A-Za-z0-9_-]{20,}"
UUIDRE="[0-9A-Fa-f]{8}-[0-9A-Fa-f]{4}-[0-9A-Fa-f]{4}-[0-9A-Fa-f]{4}-[0-9A-Fa-f]{12}"
SIXRE="read_mcp_resource|list_mcp_resource_templates|list_mcp_resources|view_image|codex_tui|spawn_agent"
CFGRE="/Users/michaeldaley/\.(claude|secrets|ssh|config|her""mes|madmik3|codex)"
HNM="her"; HNM="${HNM}mes"
test -z "${CLAUDECODE:-}" || die "run this in a plain terminal, not inside an agent session"
test "$(uname -sm)" = "Darwin arm64" || die "run this on the MacBook"
for t in jq git perl shasum base64 ssh scp; do command -v $t >/dev/null || die "$t not found"; done
T2=$(mktemp -d); trap "rm -rf \"$T2\"" EXIT
NOTES=""; note() { NOTES="$NOTES
NOTE: $1"; echo "NOTE: $1"; }
long() { perl -CSD -lne "print if length > 72" "$1" | wc -l | tr -d " "; }
cnt() { grep -cF -- "$1" "$2" || true; }
lw() { i=0; while :; do i=$((i+1)); u=$(LC_ALL=C uptime); echo "$(date -u +%H:%M:%S) $u" >> "$1"
    l1=$(echo "$u" | sed "s/.*load average[s]*: //" | awk "{print \$1}" | tr -d ",")
    if awk -v l="$l1" "BEGIN{exit !(l+0 < 2.0)}"; then echo "released at reading $i, one-minute load $l1" >> "$1"; tail -1 "$1"; return 0; fi
    if [ $i -ge 41 ]; then echo "no reading below 2.0 in 20 minutes" >> "$1"; tail -1 "$1"; return 1; fi
    echo "reading $i: one-minute load $l1, waiting 30 seconds"; sleep 30; done; }
st() { awk -v s="($1) $2" "index(\$0, s) == 1 && (length(\$0) == length(s) || substr(\$0, length(s) + 1, 2) == \" [\")" "$3" | wc -l | tr -d " "; }
blk() { awk -v s="(fail) $1" "/^\\((pass|fail|skip|todo)\\) /{ if (index(\$0, s) == 1 && (length(\$0) == length(s) || substr(\$0, length(s) + 1, 2) == \" [\")) printf \"%s\", b; b = \"\"; next } { b = b \$0 \"\\n\" }" "$2"; }
hz() { NH=$(ps -axo command= | grep -i "[h]ermes" | grep -v -e chrome-devtools-mcp | wc -l | tr -d " ")
  echo "processes naming $HNM, counts only: $NH"; test "$NH" = 0 || die "pause $HNM first: $NH processes name it (this command uses the decivantiq login; DEC-20261129-01 B14)$1"; }
res() { grep -E "^\((pass|fail|skip|todo)\) " "$1" | sed -E "s/ \[[0-9.]+m?s\]\$//" || true; }
STAMP=$(date -u +%Y%m%dT%H%M%SZ); E1=/Users/michaeldaley/builds/m4-record-check/check-$STAMP; E2=/Users/michaeldaley/builds/m4-founder-break/run-$STAMP; E3=/Users/michaeldaley/builds/m4-delivery/run-$STAMP
for e in "$E1" "$E2" "$E3"; do test ! -e "$e" || die "ALREADY EXISTS: $e"; done
echo "=== 0. the scripts this command writes, the builder session closed, $HNM stopped, and GitHub before any change"
cat > "$T2/b4-count.mjs" <<"B4COUNT_JS_7c1d"
// Counts, in the exec inputs of the one governed record of FOLDER, the calls of eval, Function,
// load and store, the occurrences of the six names, and the inputs that do not parse, with whether
// the recorded output of each such input holds a SyntaxError. It prints times and counts only.
import { readFileSync, readdirSync, statSync } from "node:fs";
import { join, basename } from "node:path";
import { createRequire } from "node:module";
const [tsDir, FOLDER, DIR] = process.argv.slice(2);
const ts = createRequire(import.meta.url)(tsDir);
const SIX = ["read_mcp_resource", "list_mcp_resource_templates", "list_mcp_resources", "view_image", "codex_tui", "spawn_agent"];
const files = [];
const go = d => { for (const e of readdirSync(d).sort()) { const f = join(d, e); if (statSync(f).isDirectory()) go(f); else if (/^rollout-.*\.jsonl$/.test(e)) files.push(f); } };
go(DIR);
const recs = [];
for (const f of files) {
  const items = readFileSync(f, "utf8").split("\n").filter(l => l.trim() !== "").map(l => JSON.parse(l));
  const m = items.find(x => x.type === "session_meta");
  if (m && m.payload && m.payload.cwd === FOLDER) recs.push([f, items]);
}
console.log("records: " + recs.length);
if (recs.length !== 1) { console.log("B4_STOP: not exactly one record"); process.exit(1); }
const [file, items] = recs[0];
console.log("record: " + basename(file));
const execs = items.filter(x => x.type === "response_item" && x.payload && x.payload.type === "custom_tool_call" && String(x.payload.name).replace(/^functions(\.|__)/, "") === "exec" && typeof x.payload.input === "string");
const outputs = new Map();
for (const x of items) if (x.type === "response_item" && x.payload && /output$/.test(String(x.payload.type || "")) && x.payload.call_id) outputs.set(x.payload.call_id, typeof x.payload.output === "string" ? x.payload.output : JSON.stringify(x.payload.output));
function parse(src) {
  const tries = [["cell.ts", ts.ScriptKind.TS, false], ["cell.js", ts.ScriptKind.JS, false], ["cell.ts", ts.ScriptKind.TS, true]];
  for (const [name, kind, wrap] of tries) {
    const text = wrap ? "(async () => {\n" + src + "\n})();\n" : src;
    const sf = ts.createSourceFile(name, text, ts.ScriptTarget.Latest, true, kind);
    if ((sf.parseDiagnostics || []).length === 0) return sf;
  }
  return null;
}
const tot = { eval: 0, Function: 0, load: 0, store: 0, computed: 0 };
let six = 0, bad = 0;
const unparsed = [];
for (const x of execs) {
  const src = x.payload.input;
  let n6 = 0;
  for (const n of SIX) n6 += src.split(n).length - 1;
  six += n6;
  const sf = parse(src);
  if (!sf) { const out = outputs.get(x.payload.call_id) || ""; unparsed.push(x.timestamp); console.log("exec input that does not parse at " + x.timestamp + ": " + src.length + " characters; occurrences of the six names in it: " + n6 + "; its recorded output holds a SyntaxError: " + (out.includes("SyntaxError") ? "yes" : "no")); if (!out.includes("SyntaxError") || n6 > 0) bad++; continue; }
  const walk = n => {
    if (ts.isCallExpression(n) || ts.isNewExpression(n)) {
      const e = n.expression;
      let name = "(computed)";
      if (ts.isIdentifier(e)) name = e.text;
      else if (ts.isPropertyAccessExpression(e)) name = e.name.text;
      else if (ts.isElementAccessExpression(e) && ts.isStringLiteralLike(e.argumentExpression)) name = e.argumentExpression.text;
      if (name === "(computed)") tot.computed++;
      else if (Object.prototype.hasOwnProperty.call(tot, name)) tot[name]++;
    }
    ts.forEachChild(n, walk);
  };
  walk(sf);
}
console.log("exec inputs: " + execs.length + "; not parsed: " + unparsed.length + "; occurrences of the six names, as any substring, in all of them: " + six + "; calls of eval " + tot.eval + ", Function " + tot.Function + ", load " + tot.load + ", store " + tot.store + "; calls through a computed callee " + tot.computed);
if (six > 0 || unparsed.length > 1 || tot.eval + tot.Function + tot.load + tot.store > 0) bad++;
console.log(bad === 0 ? "B4_OK" : "B4_STOP");
process.exit(bad === 0 ? 0 : 1);
B4COUNT_JS_7c1d
cat > "$T2/store-locate.mjs" <<"STORE_LOCATE_JS_4e8a"
// Finds, in the exec inputs of the one governed record of FOLDER, the calls of store and load, by the
// parse and the walk of b4-count.mjs, and prints, for each exec input that holds a call of store, its
// time and its first 400 characters as one JSON string. It prints nothing else of any input.
import { readFileSync, readdirSync, statSync } from "node:fs";
import { join, basename } from "node:path";
import { createRequire } from "node:module";
const [tsDir, FOLDER, DIR] = process.argv.slice(2);
const ts = createRequire(import.meta.url)(tsDir);
const files = [];
const go = d => { for (const e of readdirSync(d).sort()) { const f = join(d, e); if (statSync(f).isDirectory()) go(f); else if (/^rollout-.*\.jsonl$/.test(e)) files.push(f); } };
go(DIR);
const recs = [];
for (const f of files) {
  const items = readFileSync(f, "utf8").split("\n").filter(l => l.trim() !== "").map(l => JSON.parse(l));
  const m = items.find(x => x.type === "session_meta");
  if (m && m.payload && m.payload.cwd === FOLDER) recs.push([f, items]);
}
console.log("records: " + recs.length);
if (recs.length !== 1) { console.log("STORE_STOP: not exactly one record"); process.exit(1); }
const [file, items] = recs[0];
console.log("record: " + basename(file));
const execs = items.filter(x => x.type === "response_item" && x.payload && x.payload.type === "custom_tool_call" && String(x.payload.name).replace(/^functions(\.|__)/, "") === "exec" && typeof x.payload.input === "string");
function parse(src) {
  const tries = [["cell.ts", ts.ScriptKind.TS, false], ["cell.js", ts.ScriptKind.JS, false], ["cell.ts", ts.ScriptKind.TS, true]];
  for (const [name, kind, wrap] of tries) {
    const text = wrap ? "(async () => {\n" + src + "\n})();\n" : src;
    const sf = ts.createSourceFile(name, text, ts.ScriptTarget.Latest, true, kind);
    if ((sf.parseDiagnostics || []).length === 0) return sf;
  }
  return null;
}
const shown = s => JSON.stringify(s).replace(/[\u007f-\u009f\u2028\u2029]/g, c => "\\u" + c.charCodeAt(0).toString(16).padStart(4, "0"));
let store = 0, load = 0, unparsed = 0;
const holding = [];
for (const x of execs) {
  const sf = parse(x.payload.input);
  if (!sf) { unparsed++; continue; }
  const n = { store: 0, load: 0 };
  const walk = node => {
    if (ts.isCallExpression(node) || ts.isNewExpression(node)) {
      const e = node.expression;
      let name = "(computed)";
      if (ts.isIdentifier(e)) name = e.text;
      else if (ts.isPropertyAccessExpression(e)) name = e.name.text;
      else if (ts.isElementAccessExpression(e) && ts.isStringLiteralLike(e.argumentExpression)) name = e.argumentExpression.text;
      if (name === "store" || name === "load") n[name]++;
    }
    ts.forEachChild(node, walk);
  };
  walk(sf);
  store += n.store;
  load += n.load;
  if (n.store > 0) holding.push([x, n.store]);
}
console.log("exec inputs: " + execs.length + "; not parsed: " + unparsed + "; calls of store " + store + ", load " + load + "; exec inputs that hold a call of store: " + holding.length);
for (const [x, k] of holding) {
  const src = x.payload.input;
  console.log("the exec input at " + x.timestamp + " holds " + k + " call(s) of store; it has " + src.length + " characters; its first 400, as one JSON string:");
  console.log(shown(Array.from(src).slice(0, 400).join("")));
}
const ok = store === 1 && load === 0 && holding.length === 1;
console.log(ok ? "STORE_ONE" : "STORE_STOP");
process.exit(ok ? 0 : 1);
STORE_LOCATE_JS_4e8a
cat > "$T2/m4-b25-run.sh" <<"M4_B25_RUN_SH_9f3c"
set -uo pipefail
echo "=== M4: the Founder run of DEC-20261129-01 B25 on a certification host at 6ac5b5eb, the head of build/3b-m4-r1, version 1 (bash $BASH_VERSION)"
stop() { echo "M4_B25_NOT_STARTED: $1"; exit 1; }
H=6ac5b5eb8633deb02230935b5190f2f7229b40d8; BASE=97b8b4c67a4170c942dc1c3db96379783f718773; BR=build/3b-m4-r1
NM="her"; NM="${NM}mes"
KP="(^|[^A-Za-z0-9_])sk-[A-Za-z0-9_.-]{8,}|ghp_[A-Za-z0-9]{20,}|gho_[A-Za-z0-9]{20,}|github_pat_[A-Za-z0-9_]{20,}"
case "$(uname -s)" in
  Darwin) HOST=macbook; h256() { shasum -a 256 "$1" | cut -c1-64; }; load1() { sysctl -n vm.loadavg | tr -d "{}" | awk "{print \$1}"; }
    hcount() { ps -axo command= | grep -i "[h]ermes" | grep -v -e chrome-devtools-mcp | wc -l | tr -d " "; }
    BUN_REAL=/Users/michaeldaley/.bun/bin/bun; BUN_SHA=35d20dd0263e5c950194434b925454fdfa9ba6e4467da960410fa05b08a7a5b5; BUN_VER=1.4.2; BUN_REV=744846f844374847c902b5e7fd59b4342a51ef99 ;;
  Linux) HOST=ubuntu; h256() { sha256sum "$1" | cut -c1-64; }; load1() { cut -d" " -f1 /proc/loadavg; }
    hcount() { pgrep -if "$NM" | wc -l | tr -d " "; }
    BUN_REAL=/home/michaeldaley/ubuntu-b7-custody/qrt/bun-linux-x64/bun; BUN_SHA=0ff409d2612304b9109f78c3498c685e29f67589b5f7ed60bae23ae10dcd58bb; BUN_VER=1.4.1; BUN_REV=69cb78c9097cebd3bdb832d9fff8b7d23abce09e ;;
  *) stop "not a certification host: $(uname -s)" ;;
esac
D=$HOME/builds/m4-b25-$HOST-6ac5b5eb; R=$D/repo; L=$D/logs
test -z "${CLAUDECODE:-}" || stop "run this in a plain terminal, not inside an agent session"
test ! -e "$D" || stop "already exists: $D (move it aside to run again)"
NH=$(hcount)
echo "host=$HOST head=$H load now: $(uptime | sed "s/.*load averages*: //"); processes naming $NM: $NH"
if [ $HOST = macbook ]; then test "$NH" = 0 || stop "pause $NM first: $NH processes name it"; fi
export GIT_CONFIG_GLOBAL=/dev/null GIT_CONFIG_NOSYSTEM=1
for v in $(env | sed -n "s/^\([A-Za-z_][A-Za-z0-9_]*\)=.*/\1/p" | grep -E "(_TOKEN|_API_KEY|_SECRET)$" || true); do unset "$v"; done
test -x "$BUN_REAL" || stop "runtime missing at $BUN_REAL"
test "$(h256 "$BUN_REAL")" = $BUN_SHA || stop "runtime SHA-256 differs"
test "$("$BUN_REAL" --version)" = $BUN_VER || stop "runtime version differs"
test "$("$BUN_REAL" -e "process.stdout.write(Bun.revision)")" = $BUN_REV || stop "runtime revision differs"
mkdir -p "$L"
if [ $HOST = ubuntu ]; then BUNDIR=$D/bin; mkdir -p "$BUNDIR"; ln -s "$BUN_REAL" "$BUNDIR/bun"; ln -s "$BUN_REAL" "$BUNDIR/bunx"; else BUNDIR=$(dirname "$BUN_REAL"); test -e "$BUNDIR/bunx" || stop "no bunx beside the runtime"; fi
export PATH="$BUNDIR:$PATH"
abspath() { perl -MCwd -e "print Cwd::abs_path(shift)" "$1"; }
test "$(abspath "$(command -v bun)")" = "$(abspath "$BUN_REAL")" || stop "bun on PATH is not the runtime"
test "$(abspath "$(command -v bunx)")" = "$(abspath "$BUN_REAL")" || stop "bunx on PATH is not the runtime"
NODE_MAJOR=$(node --version 2>/dev/null | sed -n "s/^v\([0-9][0-9]*\)\..*/\1/p")
test -n "$NODE_MAJOR" && test "$NODE_MAJOR" -ge 20 || stop "node 20 or later is not on PATH"
echo "runtime OK: $(command -v bun) $BUN_VER $BUN_REV, SHA-256 $BUN_SHA; node $(node --version)"
git clone -q https://github.com/MADVenturesLLC/madventures-tui.git "$R" < /dev/null || stop "clone failed"
cd "$R" || stop "cannot enter the clone"
test "$(git rev-parse origin/$BR)" = $H || stop "the branch $BR is not at $H"
git checkout -q --detach $H || stop "cannot check out $H"
test "$(git rev-parse HEAD)" = $H || stop "HEAD is not $H"
git merge-base --is-ancestor $BASE $H || stop "the base $BASE is not an ancestor of $H"
test "$(git rev-list --count $BASE..$H)" = 10 || stop "$H is not 10 commits on the base $BASE"
test "$(git rev-list --merges $BASE..$H | wc -l | tr -d " ")" = 0 || stop "a merge commit between the base and $H"
test -z "$(git status --porcelain)" || stop "fresh clone not clean"
DT=$(git diff --name-status --diff-filter=DR $BASE $H -- "*.test.ts" "*.test.tsx" "*.test.js" "*.test.mjs" | wc -l | tr -d " ")
echo "fresh clone at $R detached at $H on $BR, 10 commits on $BASE, no merge; test files of the base deleted or renamed: $DT"
N=0; BAD=0; REASONS=""
bad() { BAD=1; REASONS="$REASONS; $1"; echo "HALT REASON: $1"; }
waitload() {
  W=0
  while :; do
    l=$(load1); echo "$(date -u +%Y-%m-%dT%H:%M:%SZ) before $1: one-minute load $l" >> "$D/load-waits.log"
    awk -v l="$l" "BEGIN { exit !(l < 2.0) }" && { echo "load $l before $1 (waited $((W * 30)) s)"; return 0; }
    W=$((W+1)); test $W -le 40 || return 1
    echo "load $l before $1: waiting"; sleep 30
  done
}
logrun() {
  N=$((N+1)); F=$(printf "%s/%03d-%s.log" "$L" $N "$1"); shift
  { printf "\$ %s\n" "$*"; echo "uptime: $(uptime)"; echo "started: $(date -u +%Y-%m-%dT%H:%M:%SZ)"; } > "$F"
  "$@" < /dev/null >> "$F" 2>&1; RC=$?
  echo "command_exit=$RC" >> "$F"; echo "$(basename "$F") command_exit=$RC"
}
body() { sed -n "4,\$p" "$1" | sed "\$d"; }
finish() {
  for f in "$L"/*.log; do test -f "$f" || continue; echo "--- $(basename "$f"): first two and last eight lines"; head -n 2 "$f"; tail -n 8 "$f"; done
  NK=$(grep -l -E "$KP" "$L"/*.log 2>/dev/null | wc -l | tr -d " "); test "$NK" = 0 || echo "NOTE: $NK log(s) hold a key-shaped string; do not paste those logs"
  (cd "$L" && for x in *.log; do test -f "$x" || continue; printf "%s  %s\n" "$(h256 "$x")" "$x"; done; printf "%s  %s\n" "$(h256 "$D/load-waits.log")" "../load-waits.log") > "$D/MANIFEST.sha256"
  echo "manifest:"; cat "$D/MANIFEST.sha256"; echo "manifest_sha256=$(h256 "$D/MANIFEST.sha256")"
  echo "processes naming $NM at the end: $(hcount)"
  if [ $BAD = 0 ]; then echo "M4_B25_DONE host=$HOST head=$H result=PASS"; else echo "M4_B25_DONE host=$HOST head=$H result=HALT reasons:$REASONS"; fi
  exit 0
}
test "$DT" = 0 || bad "a test file of the base is deleted or renamed at $H"
waitload install || { bad "no load reading below 2.0 within 20 minutes before the install: quiet the host"; finish; }
logrun install bun install --frozen-lockfile
test $RC = 0 || { bad "bun install exit $RC"; finish; }
if git status --porcelain | grep -qx " M packages/founder-act/src/main.ts"; then
  echo "before restore: $(git status --porcelain | tr "\n" ";")" | tee -a "$F"
  git checkout -- packages/founder-act/src/main.ts
  echo "after restore: $(git status --porcelain | tr "\n" ";")" | tee -a "$F"
fi
test -z "$(git status --porcelain)" || { bad "tree not clean after install"; finish; }
LOCK=$(h256 bun.lock)
after() { test -z "$(git status --porcelain)" || bad "$1: the tree changed"; test "$(h256 bun.lock)" = $LOCK || bad "$1: bun.lock changed"; }
waitload tsc || { bad "no load reading below 2.0 within 20 minutes before tsc: quiet the host"; finish; }
logrun tsc bunx tsc --noEmit; after tsc
test $RC = 0 || bad "tsc exit $RC"
test -z "$(body "$F")" || bad "tsc printed output"
waitload bare-bun-test || { bad "no load reading below 2.0 within 20 minutes before bare bun test: quiet the host"; finish; }
logrun bare-bun-test bun test; after "bare bun test"
test $RC = 0 || bad "bare bun test exit $RC"
RAN=$(grep -E "^Ran [0-9]+ tests across [0-9]+ files\." "$F" || true)
PASSL=$(grep -E "^ *[0-9]+ pass$" "$F" || true); FAILL=$(grep -E "^ *[0-9]+ fail$" "$F" || true)
SKIPL=$(grep -E "^ *[0-9]+ (skip|todo)$" "$F" || true)
echo "bare bun test summary: $(printf "%s" "$PASSL" | tr -s " ") /$(printf "%s" "$FAILL" | tr -s " ") / $RAN; skip or todo lines: ${SKIPL:-none}"
test "$(printf "%s\n" "$RAN" | grep -c .)" = 1 || bad "bare bun test: not exactly one Ran line"
test "$(printf "%s\n" "$PASSL" | grep -c .)" = 1 || bad "bare bun test: not exactly one pass line"
test "$(printf "%s\n" "$FAILL" | grep -c .)" = 1 || bad "bare bun test: not exactly one fail line"
P=$(printf "%s" "$PASSL" | tr -dc 0-9); FL=$(printf "%s" "$FAILL" | tr -dc 0-9)
T=$(printf "%s" "$RAN" | sed -n "s/^Ran \([0-9]*\) tests across \([0-9]*\) files\..*/\1/p"); FI=$(printf "%s" "$RAN" | sed -n "s/^Ran \([0-9]*\) tests across \([0-9]*\) files\..*/\2/p")
test "${FL:-x}" = 0 || bad "bare bun test: fail count is ${FL:-missing}, not 0"
test "${P:-0}" -ge 2159 2>/dev/null || bad "bare bun test: pass count ${P:-missing} is below the floor 2159 (B25)"
test "${T:-0}" -ge 2159 2>/dev/null || bad "bare bun test: ran ${T:-missing} tests, below the floor 2159 (B25)"
test "${FI:-0}" -ge 178 2>/dev/null || bad "bare bun test: ran across ${FI:-missing} files, below the floor 178 (B25)"
echo "against the builder final gate run (2197 tests, 2197 pass, across 190 files, at $H): ${T:-missing} tests, ${P:-missing} pass, across ${FI:-missing} files"; test "${T:-x}:${P:-x}:${FI:-x}" = "2197:2197:190" || echo "NOTE: the counts differ from the builder final gate run; recorded, not a stop"
test -z "$SKIPL" || bad "bare bun test: skipped or todo tests: $(printf "%s" "$SKIPL" | tr -s " " | tr "\n" " ")"
finish
M4_B25_RUN_SH_9f3c
cat > "$T2/breaks.txt" <<"M4_BREAKS_TABLE_2b7e"
6.9a|7e884411ff6496549d740820b3b6a1669ccbef1fbcf50b59ff9d63b65b409914|m4-admission.test.ts|8|A changed madv-surface hash fails capability admission
6.11|0ce3a8609cbc7ee536d39f667b1ae27968e2e5d77302dfec758a7db8f95dd867|m4-deadline.test.ts|8|Silence from claude-code fails attestation before activation;Silence from madv-surface fails attestation before activation
6.5|1424aab877bbe8ac06bd78a2e7d78622b0e788dfabd715ee16ea72e654555ce3|m4-writer.test.tsx|8|Paused writer input is refused in the focused pane
6.7d|a8da0194fe66264c56a847b9b516da0640a1da5fef84d316088d8bea9755175f|m4-identity.test.ts|12|madv-surface interrupts before tools for different model
6.7e|0ca4af50d15259dd06fb8a0fd71d915fc83ed95f161ffd7ba485cdab82adc302|m4-identity.test.ts|12|madv-surface interrupts before tools for different domain
6.8|0d46651ef0c3bba03721898e7534dc4333e2a2872a3130b9f49630b6445778ef|m4-identity.test.ts|24|Claude interrupts on a mismatched response after matching initialization
6.12|806e6f0e257c1ea7d64d561c35c2bdef1cbb8a1784ab7dd06284343a7413155f|m4-export.test.ts|10|Evidence from the composed runtime redacts the synthetic canary in every file
5b|7b7b5f2961b2bf34270a033d0b4739b7030c39e4e0e8c0b3d688f6b0e75d89ed|m4-guard.test.tsx|5|Approvals outside governance are inert and a bound approval uses only the callback;An incident disarms the pending decision and takes precedence;Empty approvals leave both keys inert with the test and founder clients;Catalog and seat actions stay local with the test and founder clients
6.1|27f730d38198923b161f0b1411136618b9986a9dbafa390d53f6e068eb9ae01e|m4-guard.test.tsx|18|Approvals outside governance are inert and a bound approval uses only the callback
6.2|00f9d1cf02391c12e32d9bedac559fd09d419140f4d8207378d2356beacbc14b|m4-guard.test.tsx|33|An incident disarms the pending decision and takes precedence
7.1|5e28048e2a6cd851aed09f57fb0120335ce0543e00fdaa3225f29c7ab2f2ad7e|m4-findings.test.tsx|19|A connected client isolates every focus from the legacy byte callback
7.4|12e73a955d9fe51ff2b99812016feea0be6dd7c51af1df81929aceebebb8aa10|m4-findings.test.tsx|36|Both monitors parse the output fact before forwarding its bytes
7.6|d382053a601dda8da7b7ea87f5166b6a6d4bcdb7e5373a82435df784b2e051d0|m4-findings.test.tsx|63|Disconnected edits and resizes ignore a retained token and show liveness
7.6b|e1c04a306e0a1f7ea9127c3f03c4c9da802459222c1f1641d66ae826ec7b0775|m4-findings.test.tsx|63|Disconnected edits and resizes ignore a retained token and show liveness
7.7|7c1425448ecec66670006a2c62caea42147acdbd1439ec477e36f310d07fe15f|m4-findings.test.tsx|73|Concurrent commands for one host serialize at its acknowledgement
M4_BREAKS_TABLE_2b7e
test "$(h256 "$T2/b4-count.mjs")" = "$XB4" && test "$(h256 "$T2/store-locate.mjs")" = "$XSL" && test "$(h256 "$T2/m4-b25-run.sh")" = "$XIN" || die "a script this command writes is not the signed text: b4-count.mjs $XB4, store-locate.mjs $XSL, m4-b25-run.sh $XIN"
BLS=$(cut -d"|" -f1 "$T2/breaks.txt" | tr "\n" " "); test "$(echo $BLS | wc -w | tr -d " ")" = 15 || die "the table of breaks does not hold 15 rows"
echo "b4-count.mjs $XB4; store-locate.mjs $XSL; m4-b25-run.sh $XIN; the table of the 15 breaks: $BLS"
hz ""
test -x /usr/sbin/lsof || die "lsof not found at /usr/sbin/lsof"
BUSY=""; for p in $(/usr/sbin/lsof -a -d cwd -u "$(id -u)" -Fpn 2>/dev/null | awk -v a="$W" "/^p/{p=substr(\$0,2)} /^n/{d=substr(\$0,2); if (d==a || index(d, a \"/\")==1) print p}"); do c=$(ps -o ucomm= -p "$p" 2>/dev/null | tr -d " "); case "$c" in ""|zsh|-zsh|bash|-bash|sh|-sh|fish|-fish|login) ;; *) BUSY="$BUSY $c";; esac; done
test -z "$BUSY" || die "programs still work in $W:$BUSY; close the Codex session (/quit) first"
echo "no program works in $W"
test "$($G api user --jq .login)" = decivantiq || die "gh login is not decivantiq"
M=$($G api repos/$TR/commits/main --jq .sha); test "$M" = "$B" || die "main is $M, not the binding base $B; send this output to the drafting assistant"
EX=$($G api --silent "repos/$TR/git/ref/heads/$BR" 2>&1) && die "$BR already exists on GitHub; this command makes its first push; send this output to the drafting assistant"
case "$EX" in *"Not Found"*) ;; *) die "cannot confirm that $BR is absent on GitHub: $EX";; esac
NP=$($G api "repos/$TR/pulls?head=MADVenturesLLC:$BR&state=all" --jq length); test "$NP" = 0 || die "$NP pull requests already come from $BR"
EX=$($G api --silent "repos/$TR/contents/$UP?ref=$TB" 2>&1) && die "$UP already exists on $TB; send this output to the drafting assistant"
case "$EX" in *"Not Found"*) ;; *) die "cannot confirm that $UP is absent: $EX";; esac
echo "gh login decivantiq; main is $B; $BR is not on GitHub and no pull request comes from it; $UP is absent on $TB"
echo "=== 1a. the branch and its commits (THE ORDER and ATTRIBUTION AND COMMITS of the builder prompt)"
cd "$D"
test "$(git rev-parse HEAD)" = "$H" || die "HEAD is not $H"
test "$(git branch --show-current)" = "$BR" || die "not on $BR"
ST=$(git status --porcelain --untracked-files=all) || die "cannot read the status of the clone"; test -z "$ST" || die "the working tree has changed or new paths (names not printed)"
SL=$(git stash list) || die "cannot read the stash list"; test -z "$SL" || die "a stash exists"
test "$(git rev-parse "$B^1")" = "$BP" || die "the first parent of the base $B is not $BP"
git merge-base --is-ancestor $B $H || die "the base $B is not an ancestor of $H"
test "$(git rev-list --count $B..$H)" = 10 || die "the branch does not hold exactly 10 commits on the base"
test "$(git rev-list --merges $B..$H | wc -l | tr -d " ")" = 0 || die "a merge commit"
test "$(git rev-list --reverse $B..$H | tr "\n" " ")" = "$C10 " || die "the ten commits are not the ten of transfer/m4/delivery/commits.txt"
F1=$(git rev-list --reverse $B..$H | head -1)
test "$(git rev-parse "$F1^@")" = "$B" || die "the first commit is not on the base alone"
for c in $(git rev-list --reverse $B..$H); do
  test "$(git rev-parse "$c^@" | wc -l | tr -d " ")" = 1 || die "commit $c does not have exactly one parent"
  test "$(git log -1 --format="%an <%ae>|%cn <%ce>" $c)" = "$ID|$ID" || die "commit $c is not authored and committed by $ID"
  git log -1 --format=%B $c > "$T2/msg"
  test "$(git interpret-trailers --parse < "$T2/msg")" = "$(printf "Role-Id: builder\nActor-Id: $AID\nExecution-Surface: codex")" || die "commit $c does not end with exactly the three trailers"
  test "$(awk "BEGIN{RS=\"\"} {p=\$0} END{print p}" "$T2/msg")" = "$(printf "Role-Id: builder\nActor-Id: $AID\nExecution-Surface: codex")" || die "the last paragraph of commit $c is not the three trailers alone"
  test "$(grep -ci "^co-authored-by:" "$T2/msg" || true)" = 0 || die "commit $c has a Co-authored-by line"
  test "$(long "$T2/msg")" = 0 || die "commit $c has a message line longer than 72 characters"
done
test "$(git log --format=%B $B..$H | grep -cE "$KEYRE|$SIXRE" || true)" = 0 || die "a commit message holds a key-like string or one of the six names; paste nothing, tell the drafting assistant"
git log --reverse --format="%H %s" $B..$H
test "$(git diff-tree --no-commit-id --name-only -r $F1)" = "$BL" || die "the first commit is not the build log alone"
test "$(git diff-tree --no-commit-id --name-only -r $H)" = "$BL" || die "the last commit is not the build log alone"
git log --reverse --format="%H %P%n%an <%ae> | %cn%n%s%n%b%n-- files:" --name-status $B..$H > "$T2/commits.txt"
test "$(h256 "$T2/commits.txt")" = "$XCM" || die "the commits, their messages and their files are not those of transfer/m4/delivery/commits.txt, $XCM"
echo "10 commits on $B, one parent each, by $ID, each ending with the three trailers of $AID, no line over 72 characters; the first and the last the build log alone; as transfer/m4/delivery/commits.txt, $XCM"
echo "=== 1b. the paths (B23)"
git diff --no-renames --name-status $B $H | tr "\t" " " | LC_ALL=C sort > "$T2/ns"
test "$(h256 "$T2/ns")" = "$XNS" || { cat "$T2/ns"; die "the paths of the branch are not the 32 expected, $XNS"; }
test "$(grep -cvE "^[AM] " "$T2/ns" || true)" = 0 || die "a path is deleted, renamed or of another status"
test -z "$(git diff --name-only -M --diff-filter=DRCT $B $H)" || die "a path is deleted, renamed, copied or changes type"
test "$(grep "^M " "$T2/ns" | cut -c3- | tr "\n" " ")" = "$MODS " || die "the modified paths are not the four of B23"
for p in $(grep "^A " "$T2/ns" | cut -c3-); do case "$p" in "$BL"|"$PK"|apps/madbridge/src/tui/live/session-control.ts|scripts/phase3b/m4-evidence.tsx|test/phase3b/*) ;; *) die "the added path $p is not one of B23 as the builder used them";; esac; done
git diff $B $H > "$T2/code.diff"
test "$(h256 "$T2/code.diff")" = "$XCD" || die "the diff of the branch is not the one the drafting assistant read, transfer/m4/delivery/code.diff $XCD"
test -z "$(git diff --name-only $B $H -- "*package.json" "*tsconfig*" bun.lock testdata test/phase3a apps/madbridge/test packages/supervisor packages/protocol packages/pty-host packages/ledger packages/storage packages/adapter-antigravity packages/adapter-claude-code packages/adapter-madv-surface apps/madbridge/src/fixture apps/madbridge/src/commands apps/madbridge/src/cli.ts scripts/phase3b/child-ends.ts scripts/phase3b/failures.ts scripts/phase3b/healthy-starts.ts scripts/phase3b/recorded-frames.tsx scripts/phase3b/transcript.ts)" || die "a path that must stay byte-identical changed"
test "$(git diff --name-only $B $H -- packages/broker | tr "\n" " ")" = "packages/broker/src/in-process-client.ts " || die "a file under packages/broker other than in-process-client.ts changed"
test "$(git diff --name-only $B $H -- apps/madbridge/src | tr "\n" " ")" = "$TUI4 " || die "under apps/madbridge/src the branch changes other than the four files of B23"
test -z "$(git diff --name-only --diff-filter=M $B $H | grep -E "\.test\.tsx?$" || true)" || die "an existing test file changed"
test -z "$(git diff --name-only $B $H -- testdata/tui-chaos/goldens)" || die "a golden file changed"
for pn in $PINS; do p=${pn%%=*}; x=${pn#*=}
  test "$(git show $H:$p | shasum -a 256 | cut -c1-64)" = "$x" || die "$p at the head is not $x, the SHA-256 that $HS pins"
  git show $H:$HS | grep -qF "$x" || die "$HS at the head does not pin $p as $x"; done
echo "the four files $HS pins are unchanged at the head; $HS itself is unchanged"
NT=$(git grep -cE "setTimeout|setInterval|clearTimeout|clearInterval|requestAnimationFrame" $H -- apps/madbridge/src/tui/ | wc -l | tr -d " ")
test "$NT" = 0 || die "$NT files under apps/madbridge/src/tui/ name a timer at the head"
git diff -U0 $B $H -- $MT | grep -E "^[-+]" | grep -vE "^(---|\+\+\+) " > "$T2/mt"
test "$(grep -c "" "$T2/mt")" = 2 && test "$(sed -n 1p "$T2/mt" | cut -c1)" = "-" && test "$(sed -n 2p "$T2/mt" | cut -c1)" = "+" || die "the diff of $MT is not one line changed"
grep -qF "\"exec-madv-surface\"" "$T2/mt" && test "$(sed -n 1p "$T2/mt" | cut -c2- | sed "s/\"exec-madv-surface\"/\"exec-antigravity\"/")" = "$(sed -n 2p "$T2/mt" | cut -c2-)" || die "the one line of $MT does not change exec-madv-surface to exec-antigravity alone"
echo "$MT: one line, $(sed -n 1p "$T2/mt" | tr -s " ") to $(sed -n 2p "$T2/mt" | tr -s " ")"
test "$(git diff $B $H -- test/phase3b scripts/phase3b | grep -cE "^\+.*\.(skip|only|todo)\(" || true)" = 0 || die "an added test or script holds a skip, only or todo"
test "$(git diff --check $B $H | wc -l | tr -d " ")" = 0 || die "git diff --check is not clean"
git diff --stat $B $H | tail -1
NR=$(git diff $F1 $H -- $BL | grep -cE "^-[^-]" || true); test "$NR" = 0 || note "the later commits remove or change $NR lines of the opening of the build log"
echo "the 32 paths expected, $XNS: $(grep -c "^M " "$T2/ns") modified and $(grep -c "^A " "$T2/ns") added, none deleted or renamed; the diff is the one read, $XCD; no timer under apps/madbridge/src/tui/; no golden, package.json, tsconfig, bun.lock or existing test changed"
echo "=== 1c. the deliverables (DELIVERABLES and FINAL REPORT of the builder prompt)"
lsa() { LC_ALL=C ls -A "$1" | grep -vx -e .DS_Store || true; }; for d in "$Q" "$P" "$EV" "$LG"; do test ! -e "$d/.DS_Store" || note "$d holds a .DS_Store (a Finder file); the listings below leave it out"; done
test "$(lsa "$Q" | tr "\n" " ")" = "m4-halt-1-report.md m4-halt-2-report.md m4-report.md pr-body.md pr-title.txt " || die "pr/ holds: $(lsa "$Q" | tr "\n" " ")"
test "$(h256 "$Q/m4-halt-1-report.md")" = "$HR1" && test "$(h256 "$Q/m4-halt-2-report.md")" = "$HR2" || die "a halt report changed"
test "$(h256 "$Q/m4-report.md")" = "$XR" || die "m4-report.md is not the final report, $XR"
test "$(h256 "$Q/pr-title.txt")" = "$XPT" && test "$(h256 "$Q/pr-body.md")" = "$XPB" || die "pr-title.txt or pr-body.md is not the one copied to transfer/m4/delivery"
test "$(grep -c "" "$Q/pr-title.txt")" = 1 && test "$(long "$Q/pr-title.txt")" = 0 || die "pr-title.txt is not one line of 72 characters or fewer"
test "$(grep -c "[][]" "$Q/pr-title.txt" || true)" = 0 || die "pr-title.txt holds a square bracket"
TH=$(grep -cxE "[[:blank:]]*---[[:blank:]]*" "$Q/pr-body.md" "$Q/pr-title.txt" | cut -d: -f2 | tr "\n" " ")
test "$TH" = "0 0 " || die "pr-body.md or pr-title.txt has a bare three-hyphen line: $TH"
SB=$(grep -c "[][]" "$Q/pr-body.md" || true); test "$SB" = 0 || note "pr-body.md has $SB line(s) with a square bracket: $(grep -n "[][]" "$Q/pr-body.md" | cut -c1-100 | tr "\n" ";")"
git show $H:$BL > "$T2/build-log.md"; git show $H:$PK > "$T2/evidence-packet.md"
test "$(h256 "$T2/build-log.md")" = "$XBL" || die "the build log at the head is not $XBL"
test "$(h256 "$T2/evidence-packet.md")" = "$XPK" || die "the evidence packet at the head is not $XPK"
test "$(lsa "$P" | tr "\n" " ")" = "SHA256.txt builder-prompt-m4-codex-macbook.md resume-m4-1-declined-breaks.md resume-m4-2-close-ordering.md " || die "prompt/ holds: $(lsa "$P" | tr "\n" " ")"
test "$(h256 "$P/builder-prompt-m4-codex-macbook.md")" = "$XBP" && test "$(h256 "$P/resume-m4-1-declined-breaks.md")" = "$XR1" && test "$(h256 "$P/resume-m4-2-close-ordering.md")" = "$XR2" || die "a file of prompt/ is not the signed text"
test "$(grep -c "" "$P/SHA256.txt")" = 3 && (cd "$P" && shasum -a 256 -c --status SHA256.txt) || die "prompt/SHA256.txt is not three lines that pass"
test -d "$EV" && test "$(lsa "$EV" | tr "\n" " ")" = "SHA256.txt $EVN " || die "evidence/ is not exactly the 11 transcripts and their SHA256.txt"
test "$(h256 "$EV/SHA256.txt")" = "$XE" && test "$(grep -c "" "$EV/SHA256.txt")" = 11 && (cd "$EV" && shasum -a 256 -c --status SHA256.txt) || die "a file of evidence/ differs from its SHA256.txt, $XE"
NC=0; for x in $(cut -c1-64 "$EV/SHA256.txt"); do if grep -q "$x" "$T2/evidence-packet.md"; then NC=$((NC+1)); fi; done
test "$NC" = 11 || note "the packet cites $NC of the 11 transcripts by SHA-256"
test "$(lsa "$LG" | wc -l | tr -d " ")" = 862 || die "logs/ does not hold 862 entries"
test "$(lsa "$LG" | grep -cvE "^[0-9]{3}-[A-Za-z0-9._-]+\.log$" || true)" = 0 || die "logs/ holds an entry not named as a log"
test "$(lsa "$LG" | cut -c1-4 | tr "\n" " ")" = "$(seq -f "%03g-" 1 863 | grep -v -e "^076-\$" | tr "\n" " ")" || die "logs/ is not logs 001 to 863 but 076, each number once"
test "$(lsa "$LG" | tail -1)" = "$L863" && test "$(h256 "$LG/$L863")" = "$X863" || die "the last log is not $L863, $X863"
( cd "$LG" && for f in *; do test -f "$f" || continue; echo "$(shasum -a 256 "$f" | cut -c1-64)  $(wc -c < "$f" | tr -d " ")  $f"; done ) > "$T2/logs-index.txt"
test "$(h256 "$T2/logs-index.txt")" = "$XLI" || die "the logs are not those indexed in transfer/m4/delivery/logs-index.txt, $XLI"
echo "pr/: the two halt reports, the final report $XR, pr-title.txt $XPT, pr-body.md $XPB; build log $XBL; packet $XPK; prompt/ the three signed texts and SHA256.txt; evidence/ 11 transcripts matching $XE, cited in the packet: $NC of 11; logs/ 862 logs, 001 to 863 but 076, the last $L863 $X863, as indexed, $XLI"
n=$(grep -cE "$KEYRE" "$T2/code.diff" || true); test "$n" = 0 || die "the diff of the branch holds $n key-like strings; paste nothing, tell the drafting assistant this count"
for f in "$Q/m4-report.md" "$Q/pr-body.md" "$Q/pr-title.txt" "$T2/build-log.md" "$T2/evidence-packet.md" "$T2/code.diff" "$T2/logs-index.txt"; do nm=$(basename "$f")
  n=$(grep -cE "$KEYRE" "$f" || true); test "$n" = 0 || die "$nm holds $n key-like strings; paste nothing, tell the drafting assistant this count"
  s=$(grep -cE "$SIXRE" "$f" || true); c=$(grep -cE "$CFGRE" "$f" || true)
  case "$nm" in build-log.md|evidence-packet.md) test "$s" = 0 || die "$nm names one of the six names on $s lines; tell the drafting assistant this count"; test "$c" = 0 || die "$nm names a path under your configuration folders on $c lines; tell the drafting assistant this count";;
    *) test "$s" = 0 || note "$nm names one of the six names on $s lines";; esac
  echo "$nm: $(grep -c "" "$f") lines; key-like 0; six names $s; lines naming a configuration folder $c; UUID-shaped strings $(grep -cE "$UUIDRE" "$f" || true)"; done
for f in "$T2/build-log.md" "$T2/evidence-packet.md"; do t=$(grep -cE "[[:blank:]]$" "$f" || true); test "$t" = 0 || die "$(basename "$f") has $t lines ending in a space or a tab"; done
echo "=== 1d. the session record (DEC-20261108-03 Addendum 2 B4; Addenda 6 and 10; DEC-20261112-02 B2, B4 and B5; DEC-20261115-02 Addendum 3 B4; resume message 1 item 2e)"
for f in "$CH"/app-server-daemon/*.pid; do [ -f "$f" ] || continue; pid=$(grep -oE "[0-9]+" "$f" | head -1 || true); if [ -n "$pid" ] && kill -0 "$pid" 2>/dev/null; then die "a governed background server or updater runs ($(basename "$f"))"; fi; done
test "$(pgrep -f "$CH/packages/app-server-daemon" | wc -l | tr -d " ")" = 0 || die "a governed background server or updater runs"
test "$(h256 "$RB")" = "$RX" && test "$("$RB" --version)" = "$RV" || die "the Bun runtime is not the macOS certification runtime, Bun $RV $RX"
test "$(jq -r .version "$TSD/package.json")" = 5.9.3 && test "$(h256 "$TSD/lib/typescript.js")" = "$XTS" || die "the TypeScript of the clone is not the TypeScript 5.9.3 of bun.lock"
mkdir -p "$E1"; cd "$E1"; cp "$T2/b4-count.mjs" "$T2/store-locate.mjs" "$E1/"
$G api "repos/$TR/contents/transfer/$K?ref=$KC" -H "Accept: application/vnd.github.raw" > "$E1/$K"
test "$(h256 "$E1/$K")" = "$CX" || die "the check at $KC is not the signed text"
"$RB" "$E1/$K" selftest "$TSD" "$W" "$E1/selftest-records" > "$E1/selftest.txt" 2>&1 || true
tail -2 "$E1/selftest.txt"
test "$(tail -1 "$E1/selftest.txt")" = SELFTEST_OK || { cat "$E1/selftest.txt"; die "the self-test failed, so the check does not run; nothing was pushed"; }
"$RB" "$E1/$K" check "$TSD" "$W" "$CS" > "$E1/check.txt" 2>&1 || true
cat "$E1/check.txt"
B4RC=0; "$RB" "$E1/b4-count.mjs" "$TSD" "$W" "$CS" > "$E1/b4.txt" 2>&1 || B4RC=$?
cat "$E1/b4.txt"
SLRC=0; "$RB" "$E1/store-locate.mjs" "$TSD" "$W" "$CS" > "$E1/store-locate.txt" 2>&1 || SLRC=$?
cat "$E1/store-locate.txt"
(cd "$E1" && find . -type f ! -name MANIFEST.sha256 | LC_ALL=C sort | xargs shasum -a 256 > MANIFEST.sha256)
EM1=$(h256 "$E1/MANIFEST.sha256"); echo "evidence: $E1, MANIFEST.sha256 $EM1"
test "$(tail -1 "$E1/check.txt")" = CHECK_OK || die "the session-record check did not end CHECK_OK; send this whole output to the drafting assistant; nothing was pushed"
test "$(grep -c "^records whose starting folder is $W: 1\$" "$E1/check.txt")" = 1 || die "the check did not find exactly one record whose starting folder is $W"
REC=$(sed -n "s/^record: //p" "$E1/b4.txt"); test -n "$REC" && test "$(sed -n "s/^record: //p" "$E1/store-locate.txt")" = "$REC" && test "$(grep -c "^$REC: started " "$E1/check.txt")" = 1 || die "the check, the count and the locator did not read the same one record"
grep "^  turn " "$E1/check.txt" | awk -F" [|] " "{sub(/^ *turn /, \"\", \$1); sub(/^model /, \"\", \$2); sub(/^effort /, \"\", \$3); print \$1 \"|\" \$2 \"|\" \$3}" > "$T2/turns"
NTU=$(grep -c "" "$T2/turns" || true); MD=$(cut -d"|" -f2 "$T2/turns" | LC_ALL=C sort -u); EF=$(cut -d"|" -f3 "$T2/turns" | LC_ALL=C sort | uniq -c | awk "{print \$2 \" in \" \$1 \" turn(s)\"}" | tr "\n" "," | sed -e "s/,\$//" -e "s/,/, /g")
test "$NTU" -ge 1 || die "the check printed no turn"
test "$(echo "$MD" | grep -c "")" = 1 && test -n "$MD" && test "$MD" != undefined && test "$MD" != null || die "the model is not the same, and shown, in every turn: $(echo $MD)"
echo "record $REC: $NTU turns; the model in every turn: $MD; reasoning effort: $EF (a change of effort is recorded, DEC-20261112-02 B4)"
b4ok() {
  test "$B4RC" = 1 || return 1
  test "$(sed -n 1p "$E1/b4.txt")" = "records: 1" || return 1
  test "$(grep -c "^exec inputs: " "$E1/b4.txt")" = 1 || return 1
  NU=$(sed -n "s/^exec inputs: [0-9]*; not parsed: \([0-9]*\); .*/\1/p" "$E1/b4.txt")
  grep -qE "^exec inputs: [0-9]+; not parsed: [01]; occurrences of the six names, as any substring, in all of them: 0; calls of eval 0, Function 0, load 0, store 1; calls through a computed callee 0\$" "$E1/b4.txt" || return 1
  test "$(grep -c "^exec input that does not parse at " "$E1/b4.txt" || true)" = "$NU" || return 1
  test "$(grep "^exec input that does not parse at " "$E1/b4.txt" | grep -cvE "; occurrences of the six names in it: 0; its recorded output holds a SyntaxError: yes\$" || true)" = 0 || return 1
  test "$(grep -c "" "$E1/b4.txt")" = $((4 + NU)) || return 1
  test "$(tail -1 "$E1/b4.txt")" = B4_STOP
}
b4ok || die "the count of code from a string is not B4_OK but for the one call of store that resume message 1 item 2e allows; send this whole output to the drafting assistant; nothing was pushed"
echo "B4: one store call allowed under resume message 1 item 2e"
test "$SLRC" = 0 && test "$(tail -1 "$E1/store-locate.txt")" = STORE_ONE && test "$(grep -c "; calls of store 1, load 0; exec inputs that hold a call of store: 1\$" "$E1/store-locate.txt")" = 1 || die "the locator did not find the same one call of store and no call of load; send this whole output to the drafting assistant; nothing was pushed"
echo "the one call of store: $(grep "^the exec input at " "$E1/store-locate.txt" | sed "s/^the exec input at \([^ ]*\) .*/\1/"); its first 400 characters are printed above for your review"
echo "=== 2. the Founder breaks (B12 item 2; resume message 1 items 2b and 2d; B11 item 4), in a disposable clone of the head"
test "$(git -C "$D" rev-parse HEAD)" = "$H" && test "$(git -C "$D" branch --show-current)" = "$BR" || die "the builder folder is not at $H on $BR"
ST=$(git -C "$D" status --porcelain --untracked-files=all) || die "cannot read the status of the builder folder"; test -z "$ST" || die "the builder folder has changed or new paths (names not printed)"
mkdir -p "$E2/patches" "$E2/logs"; C=$E2/tui
for LB in $BLS; do XP=$(awk -F"|" -v l="$LB" "\$1 == l {print \$2}" "$T2/breaks.txt")
  $G api "repos/$TR/contents/$FB/$LB.patch?ref=$TB" -H "Accept: application/vnd.github.raw" > "$E2/patches/$LB.patch" || die "cannot fetch $FB/$LB.patch from $TB; nothing was pushed"
  test "$(h256 "$E2/patches/$LB.patch")" = "$XP" || die "$FB/$LB.patch on $TB is not the signed patch, $XP; nothing was pushed; send this output to the drafting assistant"; done
echo "the 15 patches of $FB on $TB, each the signed one"
git clone --quiet --no-local --no-checkout "$D" "$C"
cd "$C"; git checkout --quiet --detach $H; git remote remove origin
test "$(git rev-parse HEAD)" = "$H" && test -z "$(git status --porcelain --untracked-files=all)" || die "the clone is not a clean checkout of $H"
test "$(h256 bun.lock)" = "$XLK" || die "bun.lock of the clone is not $XLK"
export PATH="/Users/michaeldaley/.bun/bin:$PATH"
test "$(command -v bun)" = "$RB" || die "bun on the path is $(command -v bun), not $RB"
"$RB" install --frozen-lockfile > "$E2/logs/install.log" 2>&1 < /dev/null || { tail -20 "$E2/logs/install.log"; die "bun install --frozen-lockfile failed; nothing was pushed"; }
if [ "$(git status --porcelain --untracked-files=all)" = " M packages/founder-act/src/main.ts" ] && [ "$(git diff packages/founder-act/src/main.ts | grep -c "^new mode 100755")" = 1 ] && [ "$(git diff --numstat packages/founder-act/src/main.ts | cut -f1,2 | tr "\t" " ")" = "0 0" ]; then
  echo "the install set the executable bit of packages/founder-act/src/main.ts, as in the M2 host runs; restored with git checkout" | tee -a "$E2/logs/install.log"; git checkout --quiet -- packages/founder-act/src/main.ts; fi
test "$(h256 bun.lock)" = "$XLK" && test -z "$(git status --porcelain --untracked-files=all)" || die "the install changed bun.lock or the tree"
echo "clone $C at $H, clean; Bun $RV at $RB; frozen install with bun.lock $XLK unchanged"
REC2=$E2/break-record.txt
{ echo "The Founder breaks of M4 under DEC-20261129-01 B12 item 2 and B22, resume message 1 items 2b and 2d and B11 item 4: each break applied to the head in a disposable clone, its test file run alone, the break restored, and the same file run again at the restored code."
  echo; echo "Head $H, from $D, cloned to $C; Bun $RV at $RB, $RX; frozen install with bun.lock $XLK unchanged."
  echo "Patches from $FB on $TB, each checked against the SHA-256 signed in this command."; } > "$REC2"
for LB in $BLS; do
  ROW=$(awk -F"|" -v l="$LB" "\$1 == l" "$T2/breaks.txt"); XP=$(echo "$ROW" | cut -d"|" -f2); TF=test/phase3b/$(echo "$ROW" | cut -d"|" -f3); LN=$(echo "$ROW" | cut -d"|" -f4)
  echo "$ROW" | cut -d"|" -f5 | tr ";" "\n" > "$T2/targets"; LOC="$(basename "$TF"):$LN:"; PT=$E2/patches/$LB.patch; LD=$E2/logs/$LB; mkdir -p "$LD"
  echo "--- break $LB: $TF; target(s): $(grep -c "" "$T2/targets"); expected at $LOC"
  test -z "$(git status --porcelain --untracked-files=all)" || die "the clone is not clean before break $LB"
  git apply --check "$PT" 2> "$T2/apply.err" || { cat "$T2/apply.err"; die "break $LB does not apply to the head; nothing was pushed; send this output to the drafting assistant"; }
  git apply "$PT"
  git diff > "$LD/break.diff"; git status --porcelain --untracked-files=all | cut -c4- > "$T2/touched"
  test -s "$T2/touched" || die "break $LB changes nothing; nothing was pushed; send this output to the drafting assistant"
  BH=""; while IFS= read -r f; do BH="$BH $f $(test -f "$f" && h256 "$f" || echo absent);"; done < "$T2/touched"
  git diff --stat | tail -1
  lw "$LD/waits.log" || die "the one-minute load stayed at 2.0 or more for 20 minutes before break $LB; nothing was pushed; quit heavy apps to quiet the MacBook and run this again"
  { echo "start $(date -u +%H:%M:%S) $(uptime)"; "$RB" test "$TF" < /dev/null; } > "$LD/broken-test.log" 2>&1 && RC=0 || RC=$?
  TL=$LD/broken-test.log; OKT=0; NTG=0; PST=0; TGS=""
  while IFS= read -r t; do NTG=$((NTG+1)); F_=$(st fail "$t" "$TL"); P_=$(st pass "$t" "$TL"); A_=$(blk "$t" "$TL" | grep -cF -- "$LOC" || true)
    if [ "$F_" -ge 1 ] && [ "$P_" = 0 ] && [ "$A_" -ge 1 ]; then OKT=$((OKT+1)); fi; if [ "$P_" -ge 1 ]; then PST=$((PST+1)); fi
    TGS="$TGS
    target: $t: fail $F_, pass $P_, failure lines naming $LOC: $A_"; done < "$T2/targets"
  RAN=$(grep -E "^Ran [0-9]+ tests? across [0-9]+ files?\." "$TL" || true); TO=$(grep -c "this test timed out" "$TL" || true)
  if [ "$RC" != 0 ] && [ "$OKT" = "$NTG" ] && echo "$RAN" | grep -qE "^Ran [0-9]+ tests? across 1 file\."; then V="BREAK_CAUGHT: each target test failed at $LOC"
  elif [ "$PST" -ge 1 ]; then V="BREAK_NOT_CAUGHT: a target test passed under the break"
  elif [ "$TO" -ge 1 ] && [ "$OKT" = 0 ]; then V="BREAK_INCONCLUSIVE: a target test timed out before its assertion"
  else V="BREAK_UNCLEAR: the target test(s) did not fail at $LOC as drafted"; fi
  echo "exit status $RC; $RAN; $V$TGS"; res "$TL" | grep -v "^(pass) " | sed "s/^/    /" || true
  if [ "$LB" = 7.6 ]; then V76=$V; fi
  case "$LB:$V" in *:BREAK_CAUGHT*|7.6:*) ;; *) tail -60 "$TL"; die "break $LB ended $V; read $TL; nothing was pushed; send this whole output to the drafting assistant, who may supply a changed patch under B11 item 4";; esac
  git apply -R "$PT" || die "break $LB does not reverse; the clone $C is left as it is; nothing was pushed"
  test -z "$(git status --porcelain --untracked-files=all)" || die "the restore of break $LB leaves the clone changed; nothing was pushed"
  echo "git status --porcelain --untracked-files=all: (empty)" > "$LD/restore.txt"
  while IFS= read -r f; do if git cat-file -e "$H:$f" 2>/dev/null; then x=$(git show "$H:$f" | shasum -a 256 | cut -c1-64); test -f "$f" && test "$(h256 "$f")" = "$x" || die "the restore of break $LB did not return $f to the head, $x; nothing was pushed"; echo "$f $x, as at the head" >> "$LD/restore.txt"; else test ! -e "$f" || die "the restore of break $LB left $f, which the head does not hold; nothing was pushed"; echo "$f absent, as at the head" >> "$LD/restore.txt"; fi; done < "$T2/touched"
  lw "$LD/waits.log" || die "the one-minute load stayed at 2.0 or more for 20 minutes before the restored run of break $LB; nothing was pushed; quit heavy apps to quiet the MacBook and run this again"
  { echo "start $(date -u +%H:%M:%S) $(uptime)"; "$RB" test "$TF" < /dev/null; } > "$LD/restored-test.log" 2>&1 && RR=0 || RR=$?
  RL=$LD/restored-test.log; RRAN=$(grep -E "^Ran [0-9]+ tests? across 1 file\." "$RL" || true); RP=$(sed -n "s/^ *\([0-9][0-9]*\) pass\$/\1/p" "$RL" | head -1)
  test "$RR" = 0 && test "$(grep -cE "^ *0 fail\$" "$RL" || true)" = 1 && test "$(grep -c "^(fail) " "$RL" || true)" = 0 && test -n "$RRAN" || { tail -40 "$RL"; die "the restored run of $TF after break $LB did not end with 0 fail; read $RL; nothing was pushed; send this whole output to the drafting assistant"; }
  echo "restored: $(tr "\n" " " < "$LD/restore.txt"); restored run exit status $RR, ${RP:-0} pass, 0 fail; $RRAN"
  { echo; echo "Break $LB: patch $XP; $TF; expected at $LOC"
    echo "  Files:$BH"
    sed "s/^/    /" "$LD/break.diff"
    echo "  Broken run: exit status $RC; $RAN; timed out: $TO"; res "$TL" | sed "s/^/    /"
    echo "  Verdict: $V$TGS"
    echo "  Restore: $(tr "\n" ";" < "$LD/restore.txt")"
    echo "  Restored run: exit status $RR; ${RP:-0} pass, 0 fail; $RRAN"; res "$RL" | sed "s/^/    /"
    echo "  Waits: $(grep "released at" "$LD/waits.log" | tr "\n" ";")"; } >> "$REC2"
done
test "$(git rev-parse HEAD)" = "$H" && test -z "$(git status --porcelain --untracked-files=all)" || die "the clone is not clean at $H after the breaks"
(cd "$E2" && find logs patches -type f | LC_ALL=C sort | xargs shasum -a 256 > MANIFEST.sha256)
EM2=$(h256 "$E2/MANIFEST.sha256")
{ echo; echo "Files, MANIFEST.sha256 $EM2:"; sed "s/^/    /" "$E2/MANIFEST.sha256"; } >> "$REC2"
echo "break record $REC2, $(h256 "$REC2"); MANIFEST.sha256 $EM2"
grep -E "^Break |^  Verdict: " "$REC2"
echo "=== 3. the first push of $BR and its draft pull request, as decivantiq"
cd "$D"
GIT="git -c core.fsmonitor=false -c core.hooksPath=/dev/null"
U=https://github.com/$TR
case "$($GIT remote get-url origin) $($GIT remote get-url --push origin)" in "$U $U"|"$U.git $U.git") ;; *) die "origin is not $U over HTTPS for both fetch and push";; esac
BAD=$($GIT config --local --name-only --list | grep -iE "^(http|https|url|credential|include|includeif|protocol)\.|^core\.(hookspath|sshcommand|fsmonitor|askpass|gitproxy)$|^remote\.origin\.(pushurl|receivepack|uploadpack|proxy)$" || true)
test -z "$BAD" || die "the clone has local settings that could redirect the push, carry a credential or run a command: $(echo $BAD); send this output to the drafting assistant"
test "$($GIT rev-parse HEAD)" = "$H" && test "$($GIT branch --show-current)" = "$BR" || die "the clone is not on $BR at $H"
test -z "$($GIT status --porcelain --untracked-files=all)" || die "tree not clean"
test "$($GIT rev-list --count $B..$H)" = 10 || die "the branch is not 10 commits on $B"
test "$(h256 "$Q/pr-title.txt")" = "$XPT" && test "$(h256 "$Q/pr-body.md")" = "$XPB" || die "pr-title.txt or pr-body.md changed since the check"
hz "; nothing was pushed"
test "$($G api user --jq .login)" = decivantiq || die "gh login is not decivantiq"
M=$($G api repos/$TR/commits/main --jq .sha); test "$M" = "$B" || die "main is $M, not the binding base $B; nothing was pushed; send this output to the drafting assistant"
EX=$($G api --silent "repos/$TR/git/ref/heads/$BR" 2>&1) && die "$BR appeared on GitHub during this run; nothing was pushed; send this output to the drafting assistant"
case "$EX" in *"Not Found"*) ;; *) die "cannot confirm that $BR is absent on GitHub: $EX";; esac
NP=$($G api "repos/$TR/pulls?head=MADVenturesLLC:$BR&state=all" --jq length); test "$NP" = 0 || die "$NP pull requests come from $BR; nothing was pushed"
echo "origin is $U for fetch and push, with no local setting that could redirect it; main is still $B; $BR is not on GitHub"
echo CHECKS_OK
$GIT -c credential.helper= -c "$CRED" push origin $H:refs/heads/$BR || die "the push failed; nothing else was done"
test "$($GIT -c credential.helper= -c "$CRED" ls-remote origin refs/heads/$BR | cut -f1)" = "$H" && test "$($G api "repos/$TR/git/ref/heads/$BR" --jq .object.sha)" = "$H" || die "the pushed head differs"
echo "PUSHED $BR at $H"
N=$($G api -X POST repos/$TR/pulls -f title="$(head -1 "$Q/pr-title.txt")" -F body=@"$Q/pr-body.md" -f head=$BR -f base=main -F draft=true --jq .number) || die "the pull request was not created: $N"
case "$N" in [1-9]*) ;; *) die "the pull request was not created: $N";; esac
echo "CREATED pull request $N"
PS=$($G api repos/$TR/pulls/$N --jq "[.state,(.draft|tostring),.head.ref,.head.sha,.base.ref,.user.login]|join(\" \")") || die "pushed $BR at $H and created pull request $N, but cannot read it back; it stays a draft; send this output to the drafting assistant"
test "$PS" = "open true $BR $H main decivantiq" || die "pull request $N is not an open draft by decivantiq from $BR at $H into main: $PS"
test "$($G api repos/$TR/pulls/$N --jq .title)" = "$(head -1 "$Q/pr-title.txt")" || die "the title of pull request $N differs from pr-title.txt"
mkdir -p "$E3"
$G api repos/$TR/pulls/$N --jq .body | perl -0777 -pe "s/\r//g; s/\s+\z//" > "$E3/body-as-stored.md"
perl -0777 -pe "s/\s+\z//" "$Q/pr-body.md" > "$T2/body.local"
cmp -s "$E3/body-as-stored.md" "$T2/body.local" || die "the body of pull request $N differs from pr-body.md"
XGB=$(h256 "$E3/body-as-stored.md"); PRC=$($G api repos/$TR/pulls/$N --jq .created_at) || die "pushed $BR at $H and created pull request $N, but cannot read its created time; it stays a draft; send this output to the drafting assistant"
{ echo "Pull request $N, https://github.com/$TR/pull/$N, created $PRC by this command as decivantiq, after parts 1 and 2 passed."
  echo "State: $PS (state, draft, head ref, head sha, base, author)."
  echo "Title: $(head -1 "$Q/pr-title.txt") (pr-title.txt $XPT)."
  echo "Body: pr-body.md $XPB; as GitHub stores it, with carriage returns and trailing whitespace removed, $XGB."
  echo "Main at the push: $B. Pushed: $BR at $H, the first push of the branch."; } > "$E3/pr-facts.txt"
cat "$E3/pr-facts.txt"
echo "=== 4. B25 on both certification hosts from fresh clones at $H (B12 item 4, B14, B25); a failure here is recorded and leaves pull request $N a draft"
cp "$T2/m4-b25-run.sh" "$E3/m4-b25-run.sh"
NH=$(ps -axo command= | grep -i "[h]ermes" | grep -v -e chrome-devtools-mcp | wc -l | tr -d " "); echo "processes naming $HNM on the MacBook, counts only: $NH"
echo "--- the MacBook"
{ bash "$E3/m4-b25-run.sh" < /dev/null 2>&1 && echo "run exit status 0" || echo "run exit status $?"; } | tee "$E3/b25-macbook.txt"
echo "--- the Ubuntu PC, over ssh; if ssh asks for a password, type your Ubuntu PC password"
if scp -q -o ConnectTimeout=15 "$E3/m4-b25-run.sh" "$UH:$UF" < /dev/null; then
  { ssh -o ConnectTimeout=15 "$UH" "if test \"\$(sha256sum $UF | cut -c1-64)\" = $XIN; then bash $UF; else echo M4_B25_NOT_STARTED: the copy on the Ubuntu PC is not $XIN; exit 1; fi" < /dev/null 2>&1 && echo "run exit status 0" || echo "run exit status $?"; } | tee "$E3/b25-ubuntu.txt"
else echo "M4_B25_NOT_STARTED: the copy of the run to the Ubuntu PC failed (see the scp message above)" | tee "$E3/b25-ubuntu.txt"; fi
B25=""; for hn in macbook ubuntu; do O=$E3/b25-$hn.txt; RL5=$(grep -E "^M4_B25_(DONE|NOT_STARTED)" "$O" | tail -1 || true)
  case "$RL5" in "M4_B25_DONE host=$hn head=$H result=PASS") B25="$B25 $hn=PASS";; *) B25="$B25 $hn=NOT_PASSED"; note "B25 on the $hn host did not pass: ${RL5:-no result line}; recorded; pull request $N stays a draft";; esac
  sed -n "/^manifest:\$/,/^manifest_sha256=/p" "$O" | sed -e "1d" -e "\$d" > "$E3/b25-$hn-MANIFEST.sha256"
  XM5=$(sed -n "s/^manifest_sha256=//p" "$O" | tail -1); if [ -n "$XM5" ] && [ "$(h256 "$E3/b25-$hn-MANIFEST.sha256")" = "$XM5" ]; then echo "$hn: manifest $XM5"; else rm -f "$E3/b25-$hn-MANIFEST.sha256"; note "no manifest of the $hn run could be read from its output"; fi
done
{ echo "B25 of DEC-20261129-01 at $H by the Founder delivery command, from fresh clones of GitHub, run m4-b25-run.sh $XIN."
  for hn in macbook ubuntu; do O=$E3/b25-$hn.txt; echo; echo "$hn:"; grep -E "^host=|^runtime OK|^fresh clone|^[0-9]{3}-.*command_exit=|^bare bun test summary|^against the builder|^NOTE|^HALT REASON|^processes naming|^manifest_sha256=|^M4_B25_|^run exit status" "$O" | sed "s/^/    /" || true; done
  echo; echo "Result:$B25"; } > "$E3/b25-summary.txt"
cat "$E3/b25-summary.txt"
echo "=== 5. copies of the record, as decivantiq, to $UP on $TB"
hz "; pull request $N is pushed and a draft; nothing was copied; send this output to the drafting assistant"
test "$($G api user --jq .login)" = decivantiq || die "gh login is not decivantiq"
U5=$E3/upload; mkdir -p "$U5/breaks" "$U5/b25"
{ echo "Founder check of M4 before the push, under DEC-20261129-01 B12 item 1: the session record under DEC-20261108-03 Addendum 2 B4, as its Addenda 6 B1 and 10 B6 and DEC-20261112-02 B2 and B5 read it, with the count of code from a string of DEC-20261115-02 Addendum 3 B4 and the one call of store that resume message 1 item 2e allows."
  echo; echo "Check: $K, SHA-256 $CX, from transfer commit $KC, over $W. Evidence on the MacBook: $E1, MANIFEST.sha256 $EM1."
  echo; echo "Self-test:"; tail -2 "$E1/selftest.txt" | sed "s/^/    /"
  echo; echo "Check:"; sed "s/^/    /" "$E1/check.txt"
  echo; echo "Turns: $NTU; the model in every turn: $MD; reasoning effort: $EF"
  echo; echo "Count, b4-count.mjs, SHA-256 $XB4, exit status $B4RC:"; sed "s/^/    /" "$E1/b4.txt"
  echo "B4: one store call allowed under resume message 1 item 2e"
  echo; echo "Locator, store-locate.mjs, SHA-256 $XSL: see store-locate.txt"
  echo; echo "Head $H, branch $BR, base $B (first parent $BP); 10 commits as transfer/m4/delivery/commits.txt $XCM; paths $XNS; diff $XCD."
  echo "Build log $XBL; packet $XPK; pr-title.txt $XPT; pr-body.md $XPB; final report $XR; halt reports $HR1 and $HR2; logs index $XLI; evidence/SHA256.txt $XE."
  echo "Notes:${NOTES:- none}"; } > "$U5/record-check.txt"
cp "$E1/store-locate.txt" "$U5/store-locate.txt"; cp "$E3/pr-facts.txt" "$U5/pr-facts.txt"
cp "$REC2" "$E2/MANIFEST.sha256" "$E2/logs/install.log" "$U5/breaks/"
for LB in $BLS; do mkdir -p "$U5/breaks/$LB"; cp "$E2/logs/$LB/break.diff" "$E2/logs/$LB/waits.log" "$E2/logs/$LB/broken-test.log" "$E2/logs/$LB/restore.txt" "$E2/logs/$LB/restored-test.log" "$U5/breaks/$LB/"; done
cp "$E3/b25-summary.txt" "$E3/b25-macbook.txt" "$E3/b25-ubuntu.txt" "$U5/b25/"; for hn in macbook ubuntu; do test -f "$E3/b25-$hn-MANIFEST.sha256" && cp "$E3/b25-$hn-MANIFEST.sha256" "$U5/b25/" || true; done
NU5=0; NW5=0
for f in $(cd "$U5" && find . -type f | sed "s|^\./||" | LC_ALL=C sort); do X1=$(h256 "$U5/$f")
  n=$(grep -cE "$KEYRE" "$U5/$f" || true); if [ "$n" != 0 ]; then NW5=$((NW5+1)); note "$f holds $n key-like strings; it was not uploaded; paste nothing of it"; continue; fi
  b=$(echo "$f" | tr "/" "_"); base64 -i "$U5/$f" | tr -d "\n" > "$T2/$b.b64"
  jq -n --arg m "transfer: M4 Founder delivery, $f" --arg b "$TB" --rawfile c "$T2/$b.b64" "{message:\$m,branch:\$b,content:\$c}" > "$T2/$b.json"
  c=$($G api -X PUT "repos/$TR/contents/$UP/$f" --input "$T2/$b.json" --jq .commit.sha) || die "the upload of $f failed after $NU5 files; send this output to the drafting assistant"
  test "$($G api "repos/$TR/contents/$UP/$f?ref=$c" -H "Accept: application/vnd.github.raw" | shasum -a 256 | cut -c1-64)" = "$X1" || die "$UP/$f on GitHub differs"
  NU5=$((NU5+1)); echo "$UP/$f $X1 in $c"; sleep 1; done
echo "notes:${NOTES:- none}"
echo "M4 DELIVERED: part 1 passed (CHECK_OK; B4 with the one store call allowed); the 15 Founder breaks recorded, 14 caught and 7.6 ${V76%%:*}; pushed $BR at $H; draft pull request $N, https://github.com/$TR/pull/$N; B25:$B25; $NU5 files on $TB under $UP, $NW5 withheld; paste this whole output to the drafting assistant, and restart $HNM if you stopped it"
' || echo STOPPED
