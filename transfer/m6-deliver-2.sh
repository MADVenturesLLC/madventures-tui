cd ~ && bash -ec '
set -u
die() { echo "STOP: $1"; exit 1; }
h256() { shasum -a 256 "$1" | cut -c1-64; }
echo "=== M6: the Founder delivery command of DEC-20261210-01 B17, version 2 of its Addendum 5 B2: 1 the records, the governed configuration, the branch and the deliverables; 2 the Founder breaks, none in M6; 3 the first push and the draft pull request; 4 B31 on both hosts; 5 the copies (bash $BASH_VERSION)"
TR=MADVenturesLLC/madventures-tui; G="env -u GH_TOKEN -u GITHUB_TOKEN gh"; TB=claude/awesome-cray-vqrzbt; CRED="credential.helper=!env -u GH_TOKEN -u GITHUB_TOKEN gh auth git-credential"
W=/Users/michaeldaley/builds/m6-r1; D=$W/tui; P=$W/prompt; Q=$W/pr; EV=$W/evidence; LG=$W/logs; BR=build/3b-m6-r1
B=998bf121e7b83aeca6ed9c84618ccc632760dc82; BP=af3099e187e8f87b9e751eade18f8641fd5ffd3c; XM=b8e39d52dcf85839332acfc612ebe8e6dcc109e5; H=71576fb428c0d50fb0ca4b024adcc42c7f91331f
C10="4695d61c447ec64e278909dd4ba78fbc5f96649f ec243635dc7bbb28e57114c97e9abaa650f7277a 5834978e82295eb4cb1359abbaab2b3356ef13ff 36010ac6bb46c16fe07f36d31f30945e8c034a88 095abeb95427c3061763b39537314e3935016c03 bb677d16afcd1a54065af43f17c884f17ddbaa0b 1022986a0cd9035b2c7cbcaff5076116770de9cb fb08c6fce2516fd2a96bf9f15b894fcda1d8bfe9 769e86d3b66e3b939f7036d8c00a53c755448957 71576fb428c0d50fb0ca4b024adcc42c7f91331f"
ID="daley40-lab <293512385+daley40-lab@users.noreply.github.com>"; AID=session:codex/3b-m6-r1
XCM=c96bb12d4132630bdacc831b68de72b6361548fb3c023997126a59b41c0bb0fc; XCD=fddc3fb4314bac8f102c9a0e2815a4fc9b9b65aa749f0d55c67979582d63146d; XNS=2830b2f6e95f7f1cdb1273cd69bb189ba1c794ca924a5e8b8ad789be14516331
XR=e30b7e66b276048dc375913bfd628d4647258a1da776473ce0dc40d960053f45; HR1=3c98ae82d4b40dfe45086108152f8987542d0ddfe4b70b9b55d5199ff4bd3d59; HR2=b599371448d1342460c39df174502751fc978283f76a1de6a64e431c40929873
HR3=b04c4cc125622629b9ece3096ab8649d071e4b3bb58e1799f6d5345549e0f80e; HR4=0137db10134e617ed6b90418f614e921c9c68614626b8d9496776e5e5f0c1b9d
XPT=a0f43d71fead45d675672bb8985a9459610c5ca12b5a7370a29a923b385da47d; XPB=82b7a6ceafb3d8a51c1689369182a438d4dbcc534507e74e673eab3b0a5c93c1
XBL=40ec83c6c590777a59a5d02414f917095d624a0d96b931a310af30e5e4a6316b; XPK=6346f7709ea408722a8d26d865a2cfece5b98e09f42875136b840ea7d6b931e7; XE=2348cf8ee09409c81f1ef93c48b694a5369cf755785c3846d0477aee5766119f
XBP=e83adc1506ee0ab713a87ac6f1fba63bf4004c675ce81f3c560200611ef3b9f3; XAD=66388d9a15aa76343266bd9bd37cfb8105935f6a8982ed20863f3c7500804d0f; XJT=0982407ccddd3a5e9e15f0ef65ccfa74754331a317493bab134850b298d00071
XAC=a1798c0902d974acbc2ee67e64e2fbf0a93124588f6beffdd2e2ea5f29564873; XHF=72e5bb1c3a2133b81eea4997864ddf422f9b3caba30cffc4d0a8fd563e5d5236; XPS=4bea96d0249bcc76bdbb02d39495e0ecd8ab57a6b11221bd51ef1e0f45360642
LL=523-final-delivery-digests.log; XLL=a718cd22e81d1ca10734d7502464b55043063f3d370ccf533b3728a7b88c1e09; XLI=96ed2f8b138bbd0ffc21cec9f971c0f3a238cbef4f0b7035317547634b101101
LGX="027|064|071|078|083|086|087|088|089|090|091|092|093|094|095|096|097|098|099|100|101|102|103|104|105|106|107|108|109|110|111|112|113|114|115|116|117|118|119|120|121|122|123|124|125|126|127|128|129|161|164|167|170|173|176|179|182|185|188|191|194|197|200|203|206|209|237|265|268|272|281|287|294|301|308|314|320|326|332|354|355|356|359|369|381|384|390|402|408|414|420|426|435|457|463|471|511"
BL=docs/verification/phase-3b-m6-build-log.md; PK=docs/verification/phase-3b-m6-evidence.md; HS=test/phase3a/harness-separation.test.ts; EP=test/phase3a/evidence-pipeline.test.ts
CLI=apps/madbridge/src/cli.ts; CO=apps/madbridge/src/tui/live/composition.ts; BT=packages/supervisor/src/build.ts; HF=apps/madbridge/src/commands/host-facts.ts; SR=apps/madbridge/src/commands/start.ts
MODS="$CLI $SR $CO apps/madbridge/test/cli-gate.test.ts apps/madbridge/test/cli.test.ts $BT test/phase3a/architecture-phase3a.test.ts $EP $HS test/phase3b/m4-findings.test.tsx test/phase3b/malformed-host.test.ts test/phase3b/malformed-observation.ts"
MT7="apps/madbridge/test/cli-gate.test.ts apps/madbridge/test/cli.test.ts test/phase3a/architecture-phase3a.test.ts $EP $HS test/phase3b/m4-findings.test.tsx test/phase3b/malformed-host.test.ts"
GATE="$SR $HF $CLI apps/madbridge/test/cli-gate.test.ts apps/madbridge/test/cli.test.ts test/phase3a/architecture-phase3a.test.ts test/phase3b/m4-findings.test.tsx"
XBT0=6008fbf34221558b40698831460c34dd516c1580ce7d9cacc49d298b3c7f7287; XBT=210ba11211e152c6de15ba6210e3a39a464e1e2166072fa6f697de18b989854f
PINS="apps/madbridge/test/pty-focus.test.tsx=2faefe54d7c9be2051bce621629203072515263d58bc69b31bd2fe927faedb01 packages/protocol/src/adapter-registry.ts=6d96ef306ae724f0f6a8e2979c1c89388b0a3c9e10ea99f1842be6387bd8c5b4 packages/protocol/src/lifecycle-events.ts=9210012a505848a7379ab7b9cf9d840f33197de58f85b23c359653760479c603 $BT=$XBT"
EVN="SHA256.txt close-active-drains.json terminator-iterator-close.json terminator-stream-rejection.json"
CH=/Users/michaeldaley/.codex-governed; CS=$CH/sessions; CF=$CH/config.toml; XCF=7c3b7e2a863ec3b423de16251a00d7d41a81bdfa56e1bb56ef88e2ae86ec3a78; CH2=/Users/michaeldaley/.codex-governed-2
RB=/Users/michaeldaley/.bun/bin/bun; RX=35d20dd0263e5c950194434b925454fdfa9ba6e4467da960410fa05b08a7a5b5; RV=1.4.2
TSD=$D/node_modules/typescript; XTS=3ae902c92cc44dace175c0e69e13a4b0899f6983c6121d76b9ab8dd5795e7675; XLK=a4456b4e2133404912b477ccf0196e4cfa41aed132f117d5ef85d4a25ce99830
K=h2-record-check.mjs; KC=730df3014bf31d2dc0770cb4d30a4a4a79e30afe; CX=c1834dcc689e94cf57fb123a09a0600225d8e97b428c648f14276136e3dd383f
XB4=2dcff5987b35e4a1e7c60e1b9229f32f7ebca58376ea0af0d39ba2b6ef647689; XMK=99baaf481ec7132d048c2cb186517da5a1217352a7dca6c371fa73676c08a4ff; XIN=d0c2bc9beb8b5b45bc912fa2d1f65f98e83ccafe5d5092e670de33fe0cbcc07d
UH=michaeldaley@michaeldaley-z890-pro-rs-wifi-white; UF=m6-b31-run-71576fb.sh
NOPUSH="nothing was pushed; send this output to the drafting assistant"; EMPTY="comments ; reviews ; review comments "
export GIT_CONFIG_GLOBAL=/dev/null GIT_CONFIG_NOSYSTEM=1 GIT_OPTIONAL_LOCKS=0
KEYRE="sk-(cp|ant)-[A-Za-z0-9_-]{12,}|gh[pousr]_[A-Za-z0-9]{20,}|github_pat_[A-Za-z0-9_]{20,}|AKIA[0-9A-Z]{16}|xox[abposr]-[A-Za-z0-9-]{10,}|npm_[A-Za-z0-9]{36}|BEGIN [A-Z ]*PRIVATE KEY|(^|[^A-Za-z0-9])sk-[A-Za-z0-9_-]{20,}"
UUIDRE="[0-9A-Fa-f]{8}-[0-9A-Fa-f]{4}-[0-9A-Fa-f]{4}-[0-9A-Fa-f]{4}-[0-9A-Fa-f]{12}"
SIXRE="read_mcp_resource|list_mcp_resource_templates|list_mcp_resources|view_image|codex_tui|spawn_agent"
CFGRE="/Users/michaeldaley/\.(claude|secrets|ssh|config|her""mes|madmik3|codex)"
HNM="her"; HNM="${HNM}mes"
test -z "${CLAUDECODE:-}${CODEX_SANDBOX:-}" || die "run this in a plain terminal, not inside an agent session"
test "$(uname -sm)" = "Darwin arm64" || die "run this on the MacBook"
for t in jq git perl shasum base64 ssh caffeinate diff comm; do command -v $t >/dev/null || die "$t not found"; done
T2=$(mktemp -d); trap "rm -rf \"$T2\"" EXIT
caffeinate -i -w $$ >/dev/null 2>&1 &
NOTES=""; note() { NOTES="$NOTES
NOTE: $1"; echo "NOTE: $1"; }
long() { perl -CSD -lne "print if length > 72" "$1" | wc -l | tr -d " "; }
hz() { NH=$(ps -axo command= | grep -i "[h]ermes" | grep -v -e chrome-devtools-mcp | wc -l | tr -d " ")
  echo "processes naming $HNM, counts only: $NH"; test "$NH" = 0 || die "stop $HNM first, by its launch agent, or, if its launch agent is not loaded, quit its app, so that no process names it: $NH processes name it (this command uses the decivantiq login; DEC-20261210-01 B19 and Addendum 2 B5; DEC-20261201-01 Addendum 1 B9)$1"; }
rbr() { if X=$($G api "repos/$TR/git/ref/heads/$BR" --jq .object.sha 2> "$T2/rbr.err"); then echo "$X"; elif grep -q "Not Found" "$T2/rbr.err"; then echo absent; else return 1; fi; }
prl() { $G api "repos/$TR/pulls?head=MADVenturesLLC:$BR&state=all" --jq "[.[].number|tostring]|join(\" \")"; }
prs() { $G api repos/$TR/pulls/$1 --jq "[.state,(.draft|tostring),.head.ref,.head.sha,.base.ref,.user.login]|join(\" \")"; }
ids() { $G api "$1?per_page=100" --jq "[.[].id|tostring]|join(\" \")"; }
cmts() { a=$(ids repos/$TR/issues/$1/comments) && b=$(ids repos/$TR/pulls/$1/reviews) && c=$(ids repos/$TR/pulls/$1/comments) && echo "comments $a; reviews $b; review comments $c"; }
cn() { echo $C10 | cut -d" " -f$1; }
fl() { git diff-tree --no-commit-id --name-only -r "$1" | tr "\n" " "; }
who() { for x in $C10; do if [ -n "$(git diff-tree --no-commit-id --name-only -r $x -- "$@")" ]; then printf "%s " $x; fi; done; }
one() { git diff -U0 $1 $2 -- $3 | grep -E "^(@@|[-+])" | grep -vE "^(--- a/|\+\+\+ b/)" > "$T2/one" || true
  test "$(grep -c "" "$T2/one")" = 3 && test "$(sed -n 1p "$T2/one" | cut -d" " -f1-4)" = "@@ -$4 +$4 @@" && test "$(sed -n 2p "$T2/one" | cut -c1)" = "-" && test "$(sed -n 3p "$T2/one" | cut -c1)" = "+"; }
STAMP=$(date -u +%Y%m%dT%H%M%SZ); UP=transfer/m6/founder-delivery/run-$STAMP; E1=/Users/michaeldaley/builds/m6-record-check/check-$STAMP; E3=/Users/michaeldaley/builds/m6-delivery/run-$STAMP
for e in "$E1" "$E3"; do test ! -e "$e" || die "ALREADY EXISTS: $e"; done
echo "=== 0. the scripts and the text this command writes, the builder session closed, $HNM stopped, and GitHub before any change"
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
cat > "$T2/m6-b31-run.sh" <<"M6_B31_RUN_SH_3e8b"
set -uo pipefail
echo "=== M6: the Founder run of DEC-20261210-01 B31 on a certification host at 71576fb, the head of build/3b-m6-r1: the frozen install, bunx tsc --noEmit and bare bun test, as B31 requires; nothing here runs start (B27) (bash $BASH_VERSION)"
stop() { echo "M6_B31_NOT_STARTED: $1"; exit 1; }
H=71576fb428c0d50fb0ca4b024adcc42c7f91331f; BASE=998bf121e7b83aeca6ed9c84618ccc632760dc82; BR=build/3b-m6-r1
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
D=$HOME/builds/m6-b31-$HOST-71576fb; R=$D/repo; L=$D/logs
test -z "${CLAUDECODE:-}${CODEX_SANDBOX:-}" || stop "run this in a plain terminal, not inside an agent session"
test ! -e "$D" || stop "already exists: $D (move it aside to run again)"
NH=$(hcount)
echo "host=$HOST head=$H load now: $(uptime | sed "s/.*load averages*: //"); processes naming $NM: $NH"
if [ $HOST = macbook ]; then test "$NH" = 0 || stop "stop $NM first, by its launch agent, or quit its app if the launch agent is not loaded: $NH processes name it"; fi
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
  if [ $BAD = 0 ]; then echo "M6_B31_DONE host=$HOST head=$H result=PASS"; else echo "M6_B31_DONE host=$HOST head=$H result=HALT reasons:$REASONS"; fi
  exit 0
}
test "$DT" = 0 || bad "a test file of the base is deleted or renamed at $H"
waitload install || { bad "no load reading below 2.0 within 20 minutes before the install: quiet the host"; finish; }
LOCK0=$(h256 bun.lock)
logrun install bun install --frozen-lockfile
test $RC = 0 || { bad "bun install exit $RC"; finish; }
if git status --porcelain | grep -qx " M packages/founder-act/src/main.ts"; then
  echo "before restore: $(git status --porcelain | tr "\n" ";")" | tee -a "$F"
  git checkout -- packages/founder-act/src/main.ts
  echo "after restore: $(git status --porcelain | tr "\n" ";")" | tee -a "$F"
fi
test -z "$(git status --porcelain)" || { bad "tree not clean after install"; finish; }
LOCK=$(h256 bun.lock); test "$LOCK" = "$LOCK0" || { bad "the frozen install changed bun.lock"; finish; }
echo "bun.lock $LOCK, unchanged by the frozen install"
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
test "${P:-0}" -ge 2226 2>/dev/null || bad "bare bun test: pass count ${P:-missing} is below the floor 2226 (B31)"
test "${T:-0}" -ge 2226 2>/dev/null || bad "bare bun test: ran ${T:-missing} tests, below the floor 2226 (B31)"
test "${FI:-0}" -ge 198 2>/dev/null || bad "bare bun test: ran across ${FI:-missing} files, below the floor 198 (B31)"
echo "against the builder gate run of B31 (2264 tests, 2264 pass, across 204 files, at $H): ${T:-missing} tests, ${P:-missing} pass, across ${FI:-missing} files"; test "${T:-x}:${P:-x}:${FI:-x}" = "2264:2264:204" || echo "NOTE: the counts differ from the builder gate run of B31; recorded, not a stop"
test -z "$SKIPL" || bad "bare bun test: skipped or todo tests: $(printf "%s" "$SKIPL" | tr -s " " | tr "\n" " ")"
finish
M6_B31_RUN_SH_3e8b
cat > "$T2/m6-cfg-mask.pl" <<"M6_CFG_MASK_PL_6a1f"
# Masks a TOML text read on standard input, for DEC-20261210-01 Addendum 2 B4, by an allow-list that parses nothing
# beyond one line. A word is token, key, secret or password, in any case. A line is shown in clear only if it is one of:
# a blank line; a comment line of printable ASCII that holds no word; a table header [name] of bare names (letters,
# digits, _ and -, joined by dots) with no comment; or a key line of a bare name (the same characters), an equals sign
# and one value: true, false, an integer, or a double-quoted string of letters, digits, blanks and . _ : / @ + -.
# A header whose name holds a word is shown, and masks every comment and the value of every key line after it, until
# the next header. A key line whose name holds a word has its value masked; a comment that holds a word is masked.
# Any other line, and every line after it, is replaced by one line: <masked: everything after this point>.
use strict; use warnings;
binmode(STDIN); binmode(STDOUT);
my $words = qr/token|key|secret|password/i;
my $bare = qr/[A-Za-z0-9_-]+(?:\.[A-Za-z0-9_-]+)*/;
my $value = qr/(?:true|false|[+-]?[0-9]+|"[A-Za-z0-9 ._:\/\@+-]*")/;
my $table = 0;
while (my $l = <STDIN>) {
  my $nl = ($l =~ s/\n\z//) ? "\n" : "";
  if ($l =~ /^[ \t]*\z/) { print "$l$nl"; next; }
  if ($l =~ /^[ \t]*#[\x20-\x7e]*\z/) { print(($table || $l =~ $words) ? "# <masked comment>$nl" : "$l$nl"); next; }
  if ($l =~ /^\[($bare)\]\z/) { $table = ($1 =~ $words) ? 1 : 0; print "$l$nl"; next; }
  if ($l =~ /^($bare)([ \t]*=[ \t]*)$value\z/) {
    my ($k, $eq) = ($1, $2);
    print(($table || $k =~ $words) ? "$k$eq<masked>$nl" : "$l$nl"); next;
  }
  print "<masked: everything after this point>\n"; last;
}
M6_CFG_MASK_PL_6a1f
cat > "$T2/governed-config.toml" <<"M6_GOVERNED_CONFIG_TOML_2c9d"
# The governed configuration: DEC-20261103-01 B3; DEC-20261108-03 Addendum 2 A3 and B1, Addendum 10 B5 item 1,
# Addendum 11 B2; DEC-20261201-01 Addendum 1. No MCP server and no plugin is defined here.
web_search = "disabled"
forced_login_method = "chatgpt"
approvals_reviewer = "user"
model = "gpt-6.2-sol"
model_reasoning_effort = "high"

[features]
multi_agent = false
multi_agent_v2 = false
image_generation = false
goals = false
browser_use = false
browser_use_external = false
browser_use_full_cdp_access = false
in_app_browser = false
skill_mcp_dependency_install = false
tool_suggest = false
in_app_local_automation = false
daemon_auto_start = false
in_app_updates = false
plugins = false
remote_plugin = false
plugin_discovery_prefetch = false
plugin_sharing = false
apps = false
computer_use = false
hooks = false
memories = false
chronicle = false

[tui]
screen_reader_detection_done = true
M6_GOVERNED_CONFIG_TOML_2c9d
test "$(h256 "$T2/b4-count.mjs")" = "$XB4" && test "$(h256 "$T2/m6-b31-run.sh")" = "$XIN" && test "$(h256 "$T2/m6-cfg-mask.pl")" = "$XMK" && test "$(h256 "$T2/governed-config.toml")" = "$XCF" || die "a script or text this command writes is not the signed text: b4-count.mjs $XB4, m6-b31-run.sh $XIN, m6-cfg-mask.pl $XMK, the governed configuration of Addendum 5 B1 $XCF"
echo "b4-count.mjs $XB4; m6-b31-run.sh $XIN; m6-cfg-mask.pl $XMK; the text of DEC-20261210-01 Addendum 5 B1, $XCF"
hz ""
test -x /usr/sbin/lsof || die "lsof not found at /usr/sbin/lsof"
BUSY=""; for p in $(/usr/sbin/lsof -a -d cwd -u "$(id -u)" -Fpn 2>/dev/null | awk -v a="$W" "/^p/{p=substr(\$0,2)} /^n/{d=substr(\$0,2); if (d==a || index(d, a \"/\")==1) print p}"); do c=$(ps -o ucomm= -p "$p" 2>/dev/null | tr -d " "); case "$c" in ""|zsh|-zsh|bash|-bash|sh|-sh|fish|-fish|login) ;; *) BUSY="$BUSY $c";; esac; done
test -z "$BUSY" || die "programs still work in $W:$BUSY; close the Codex session (/quit) first"
echo "no program works in $W"
test "$($G api user --jq .login)" = decivantiq || die "gh login is not decivantiq"
M=$($G api repos/$TR/commits/main --jq .sha) || die "cannot read main on GitHub"; test "$M" = "$XM" || die "main is $M, not $XM, the main the drafting assistant read; send this output to the drafting assistant"
RH0=$(rbr) || die "cannot read $BR on GitHub; send this output to the drafting assistant"
NP0=$(prl) || die "cannot read the pull requests from $BR; send this output to the drafting assistant"
case "$RH0" in
  absent) test -z "$NP0" || die "$BR is not on GitHub, but pull requests come from it: $NP0; send this output to the drafting assistant";;
  "$H") case "$NP0" in
      "") note "$BR is already at $H on GitHub, pushed by an earlier run of this command, and no pull request comes from it; this run does not push again and opens the draft";;
      *" "*) die "$BR is at $H on GitHub and more than one pull request comes from it: $NP0; send this output to the drafting assistant";;
      *) PS0=$(prs "$NP0") || die "cannot read pull request $NP0"; test "$PS0" = "open true $BR $H main decivantiq" || die "pull request $NP0 from $BR is not an open draft by decivantiq at $H into main: $PS0; send this output to the drafting assistant"
        note "$BR is already at $H on GitHub and pull request $NP0, an open draft at that head, comes from it, made by an earlier run of this command; this run checks again, does not push again, and replaces its title and body only if they differ from pr-title.txt and pr-body.md";;
    esac;;
  *) die "$BR is on GitHub at $RH0, not $H; this command makes the first push of the branch; send this output to the drafting assistant";;
esac
EX=$($G api --silent "repos/$TR/contents/$UP?ref=$TB" 2>&1) && die "$UP already exists on $TB; send this output to the drafting assistant"
case "$EX" in *"Not Found"*) ;; *) die "cannot confirm that $UP is absent: $EX";; esac
echo "gh login decivantiq; main is $XM; $BR on GitHub: $RH0; pull requests from it: ${NP0:-none}; $UP is absent on $TB"
echo "=== 1a. the branch and its commits (DEC-20261210-01 B17 item 1 and B26; ATTRIBUTION AND COMMITS of the builder prompt)"
cd "$D"
test "$(git rev-parse HEAD)" = "$H" || die "HEAD is not $H"
test "$(git branch --show-current)" = "$BR" || die "not on $BR"
ST=$(git status --porcelain --untracked-files=all) || die "cannot read the status of the clone"; test -z "$ST" || die "the working tree has changed or new paths (names not printed)"
SL=$(git stash list) || die "cannot read the stash list"; test -z "$SL" || die "a stash exists"
test "$(git rev-parse "$B^1")" = "$BP" || die "the first parent of the base $B is not $BP"
git merge-base --is-ancestor $B $H || die "the base $B is not an ancestor of $H"
test "$(git rev-list --count $B..$H)" = 10 || die "the branch does not hold exactly 10 commits on the base"
test "$(git rev-list --merges $B..$H | wc -l | tr -d " ")" = 0 || die "a merge commit"
test "$(git rev-list --reverse $B..$H | tr "\n" " ")" = "$C10 " || die "the ten commits are not those of transfer/m6/final/commits.txt"
F1=$(cn 1)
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
git --no-pager log --reverse --format="%H %s" $B..$H
git log --reverse --format="%H %P%n%s%n%b%n-- files:" --name-status $B..$H > "$T2/commits.txt"
test "$(h256 "$T2/commits.txt")" = "$XCM" || die "the ten commits, their messages and their files are not those of transfer/m6/final/commits.txt, $XCM"
test "$(fl $(cn 1))" = "$BL " && test "$(fl $(cn 10))" = "$BL " && test "$(who $BL)" = "$(cn 1) $(cn 10) " || die "the first and the last commit are not the build log alone, or another commit changes the build log (B26)"
test "$(who $PK)" = "$(cn 6) " || die "the evidence packet is not made by the sixth commit, R5, alone (B26)"
test "$(fl $(cn 7))" = "test/phase3b/m6-findings.test.ts " || die "the seventh commit, the correction of R4, does not change test/phase3b/m6-findings.test.ts alone (B16; DEC-20261129-01 B11 item 1)"
test "$(who $GATE)" = "$(cn 8) " || die "the commits that change start.ts, host-facts.ts, cli.ts or a test that asserts the gate are not the candidate commit, the eighth, alone (B26; DEC-20261212-01 B4)"
test "$(fl $(cn 9))" = "$EP " && test "$(who $EP)" = "$(cn 9) " || die "the ninth commit, after the candidate, is not $EP alone, or another commit changes it (Addendum 4 B1)"
test "$(who test/phase3b/malformed-host.test.ts test/phase3b/malformed-observation.ts)" = "$(cn 3) " || die "the two files of Addendum 3 B1 are not changed by the commit of B22, the third, alone"
test "$(who $BT)" = "$(cn 3) $(cn 4) " && test "$(who $HS)" = "$(cn 3) $(cn 4) " || die "the commits that change build.ts, and those that change $HS, are not R2 and R3, the third and the fourth (B26)"
echo "10 commits on $B, one parent each, by $ID, each ending with the three trailers of $AID, no line over 72 characters, as transfer/m6/final/commits.txt, $XCM; in the order of B26 and Addenda 3 and 4: the first and the last the build log alone; the packet by R5 alone; the correction of R4 its test file alone; the candidate the only commit that changes start.ts, host-facts.ts, cli.ts or a gate test; the guard of Addendum 4 its file alone, after the candidate; the files of Addendum 3 by R2 alone; build.ts and $HS by R2 and R3 alone"
echo "=== 1b. the paths (DEC-20261210-01 B29, B16 and B26; Addendum 3 B1; Addendum 4 B1; DEC-20261212-01 B4)"
git diff --no-renames --name-status $B $H | tr "\t" " " | LC_ALL=C sort > "$T2/ns"
test "$(h256 "$T2/ns")" = "$XNS" || { cat "$T2/ns"; die "the paths of the branch are not the 30 expected, $XNS"; }
test "$(grep -cvE "^[AM] " "$T2/ns" || true)" = 0 || die "a path is deleted, renamed or of another status"
test -z "$(git diff --name-only -M --diff-filter=DRCT $B $H)" || die "a path is deleted, renamed, copied or changes type"
test "$(grep "^M " "$T2/ns" | cut -c3- | tr "\n" " ")" = "$MODS " || die "the modified paths are not the twelve that B29, Addendum 3 B1 and Addendum 4 B1 allow"
NTL=0; for p in $(grep "^A " "$T2/ns" | cut -c3-); do case "$p" in "$BL"|"$PK"|"$HF"|test/phase3b/*|apps/madbridge/test/*|packages/broker/test/*|packages/supervisor/test/*|scripts/phase3b/*) ;; apps/madbridge/src/tui/live/*) NTL=$((NTL+1));; *) die "the added path $p is not one that B29 items 3 to 5 and DEC-20261212-01 B4 allow";; esac; done
test "$NTL" -le 1 || die "the branch adds $NTL files under apps/madbridge/src/tui/live/, not at most one (B29 item 3)"
git -c core.abbrev=7 diff $B $H > "$T2/code.diff"
test "$(h256 "$T2/code.diff")" = "$XCD" || die "the diff of the branch is not the one the drafting assistant read, transfer/m6/final/code.diff $XCD"
test -z "$(git diff --name-only $B $H -- "*package.json" "*tsconfig*" bun.lock .github testdata packages/broker/src packages/pty-host packages/ledger packages/storage packages/protocol packages/adapter-antigravity packages/adapter-claude-code/src packages/adapter-madv-surface/src apps/madbridge/src/fixture test/phase3a/runtime-harness.ts)" || die "a path that B29 keeps unchanged changed"
test "$(git show $H:bun.lock | shasum -a 256 | cut -c1-64)" = "$XLK" || die "bun.lock at the head is not $XLK"
test "$(git diff --name-only $B $H -- packages/supervisor/src | tr "\n" " ")" = "$BT " || die "a file under packages/supervisor/src other than build.ts changed"
test "$(git diff --name-only --diff-filter=M $B $H -- apps/madbridge/src | tr "\n" " ")" = "$CLI $SR $CO " || die "under apps/madbridge/src the branch changes an existing file other than cli.ts, commands/start.ts and tui/live/composition.ts"
test "$(git diff --name-only $B $H -- apps/madbridge/src/commands | tr "\n" " ")" = "$HF $SR " || die "under apps/madbridge/src/commands the branch changes or adds a file other than start.ts and host-facts.ts"
test "$(git diff --name-only $B $H -- test/phase3a | tr "\n" " ")" = "test/phase3a/architecture-phase3a.test.ts $EP $HS " || die "under test/phase3a the branch changes a file other than architecture-phase3a.test.ts, evidence-pipeline.test.ts and harness-separation.test.ts"
test "$(git diff --name-only --diff-filter=M $B $H -- test/phase3b scripts/phase3b | tr "\n" " ")" = "test/phase3b/m4-findings.test.tsx test/phase3b/malformed-host.test.ts test/phase3b/malformed-observation.ts " || die "an existing helper, test or evidence script under test/phase3b or scripts/phase3b other than m4-findings.test.tsx and the two files of Addendum 3 B1 changed"
test "$(git diff --name-only --diff-filter=M $B $H | grep -E "\.test\.tsx?$" | tr "\n" " ")" = "$MT7 " || die "the existing test files changed are not the seven that B29 item 3, Addendum 3 B1 and Addendum 4 B1 allow"
one $B $H $CLI 59 || die "the diff of $CLI is not one line changed, its line 59 (B25 item 2, B29 item 3)"
one $B $H $EP 935 || die "the diff of $EP is not one line changed, its line 935 (Addendum 4 B1)"
test "$(sed -n 3p "$T2/one" | cut -c2-)" = "$(sed -n 2p "$T2/one" | cut -c2- | sed "s|\[\"packages/storage/src/capability-store.ts\"|[\"apps/madbridge/src/commands/start.ts\", \"packages/storage/src/capability-store.ts\"|")" || die "line 935 of $EP does not add start.ts to the expected list alone (Addendum 4 B1)"
one $B $H $HS 30 || die "the diff of $HS is not one line changed, its line 30 (B26)"
grep -qF "$XBT0" "$T2/one" && test "$(sed -n 2p "$T2/one" | cut -c2- | sed "s/$XBT0/$XBT/")" = "$(sed -n 3p "$T2/one" | cut -c2-)" || die "the one line of $HS does not change the SHA-256 of build.ts from $XBT0 to $XBT alone (B26)"
for x in $(cn 3) $(cn 4); do one $x^ $x $HS 30 || die "commit $x does not change $HS on its line 30 alone (B26)"
  y=$(git show $x:$BT | shasum -a 256 | cut -c1-64); git show $x:$HS | sed -n 30p | grep -qF "$y" || die "line 30 of $HS at commit $x does not pin build.ts as $y, its SHA-256 at that commit (B26; DEC-20261024-01 B1 and B2)"; done
for pn in $PINS; do p=${pn%%=*}; x=${pn#*=}
  test "$(git show $H:$p | shasum -a 256 | cut -c1-64)" = "$x" || die "$p at the head is not $x, the SHA-256 that $HS pins"
  git show $H:$HS | grep -qF "$x" || die "$HS at the head does not pin $p as $x"; done
echo "$CLI: one line changed, line 59; $EP: one line changed, line 935, start.ts added to the expected callers; $HS: one line changed, line 30, the SHA-256 of build.ts from $XBT0 to $XBT, and at R2 and R3 each its line 30 alone, pinning build.ts as that commit holds it; the four files $HS pins have their pinned SHA-256 at the head"
GS=0; git grep -cE "setTimeout|setInterval|clearTimeout|clearInterval|requestAnimationFrame" $H -- apps/madbridge/src/tui/ > "$T2/timers" || GS=$?
test "$GS" -le 1 || die "cannot search the files under apps/madbridge/src/tui/ at the head for a timer (git grep exit $GS); nothing was pushed; send this output to the drafting assistant"
NT=$(grep -c "" "$T2/timers" || true); test "$NT" = 0 || die "$NT files under apps/madbridge/src/tui/ name a timer at the head"
imps() { git show "$1:$CO" | awk "/^import /{f=1} f{print} f && /;/{f=0}"; }
imps $B | LC_ALL=C sort -u > "$T2/imp0"; imps $H | LC_ALL=C sort -u > "$T2/imp1"
NI=$(LC_ALL=C comm -13 "$T2/imp0" "$T2/imp1" | grep -c "" || true); test "$NI" = 0 || die "$CO at the head has $NI import line(s) that it does not have at the base (B16: it gains no import)"
test "$(git show $H:$CO | grep -cE "import\(|require\(" || true)" -le "$(git show $B:$CO | grep -cE "import\(|require\(" || true)" || die "$CO at the head has more dynamic imports or requires than at the base (B16)"
test "$(git diff $B $H -- test apps/madbridge/test packages/broker/test packages/supervisor/test scripts/phase3b | grep -cE "^\+.*\.(skip|only|todo)\(" || true)" = 0 || die "an added or changed test or script holds a skip, only or todo"
test "$(git diff --check $B $H | wc -l | tr -d " ")" = 0 || die "git diff --check is not clean"
git diff --stat $B $H | tail -1
NR=$(git diff $F1 $H -- $BL | grep -cE "^-[^-]" || true); test "$NR" = 0 || note "the later commits remove or change $NR lines of the opening of the build log"
echo "the 30 paths expected, $XNS: $(grep -c "^M " "$T2/ns") modified and $(grep -c "^A " "$T2/ns") added, none deleted or renamed; the diff is the one read, $XCD; no timer under apps/madbridge/src/tui/ and no import gained by composition.ts; no golden, package.json, tsconfig or workflow changed; bun.lock $XLK; no existing test but the seven allowed"
echo "=== 1c. the deliverables (DEC-20261210-01 B30 and B31; DELIVERABLES and FINAL REPORT of the builder prompt; resume messages 1 to 4)"
lsa() { LC_ALL=C ls -A "$1" | grep -vx -e .DS_Store || true; }; for d in "$Q" "$P" "$EV" "$LG"; do test ! -e "$d/.DS_Store" || note "$d holds a .DS_Store (a Finder file); the listings below leave it out"; done
test "$(lsa "$Q" | tr "\n" " ")" = "m6-halt-1-report.md m6-halt-2-report.md m6-halt-3-report.md m6-halt-4-report.md m6-report.md pr-body.md pr-title.txt " || die "pr/ holds: $(lsa "$Q" | tr "\n" " ")"
test "$(h256 "$Q/m6-halt-1-report.md")" = "$HR1" && test "$(h256 "$Q/m6-halt-2-report.md")" = "$HR2" && test "$(h256 "$Q/m6-halt-3-report.md")" = "$HR3" && test "$(h256 "$Q/m6-halt-4-report.md")" = "$HR4" || die "a halt report of pr/ is not the one the builder reported"
test "$(h256 "$Q/m6-report.md")" = "$XR" || die "m6-report.md is not the final report, $XR"
test "$(h256 "$Q/pr-title.txt")" = "$XPT" && test "$(h256 "$Q/pr-body.md")" = "$XPB" || die "pr-title.txt or pr-body.md is not the one copied to transfer/m6/final"
test "$(grep -c "" "$Q/pr-title.txt")" = 1 && test "$(long "$Q/pr-title.txt")" = 0 || die "pr-title.txt is not one line of 72 characters or fewer"
test "$(grep -c "[][]" "$Q/pr-title.txt" || true)" = 0 || die "pr-title.txt holds a square bracket"
TH=$(grep -cxE "[[:blank:]]*---[[:blank:]]*" "$Q/pr-body.md" "$Q/pr-title.txt" | cut -d: -f2 | tr "\n" " ")
test "$TH" = "0 0 " || die "pr-body.md or pr-title.txt has a bare three-hyphen line: $TH"
SB=$(grep -c "[][]" "$Q/pr-body.md" || true); test "$SB" = 0 || note "pr-body.md has $SB line(s) with a square bracket, at lines: $(grep -n "[][]" "$Q/pr-body.md" | cut -d: -f1 | tr "\n" " ")"
git show $H:$BL > "$T2/build-log.md"; git show $H:$PK > "$T2/evidence-packet.md"
test "$(h256 "$T2/build-log.md")" = "$XBL" || die "the build log at the head is not $XBL"
test "$(h256 "$T2/evidence-packet.md")" = "$XPK" || die "the evidence packet at the head is not $XPK"
test "$(lsa "$P" | tr "\n" " ")" = "DEC-20261201-01-addendum-1-reinstall.md DEC-20261210-01-addendum-1-job-time-limits.md DEC-20261210-01-h3-records-and-m6.md DEC-20261212-01-host-facts-branch.md SHA256.txt builder-prompt-m6-codex-macbook.md " || die "prompt/ holds: $(lsa "$P" | tr "\n" " ")"
test "$(h256 "$P/builder-prompt-m6-codex-macbook.md")" = "$XBP" && test "$(h256 "$P/DEC-20261201-01-addendum-1-reinstall.md")" = "$XAD" && test "$(h256 "$P/DEC-20261210-01-addendum-1-job-time-limits.md")" = "$XJT" && test "$(h256 "$P/DEC-20261210-01-h3-records-and-m6.md")" = "$XAC" && test "$(h256 "$P/DEC-20261212-01-host-facts-branch.md")" = "$XHF" || die "a file of prompt/ is not the signed text"
test "$(h256 "$P/SHA256.txt")" = "$XPS" && test "$(grep -c "" "$P/SHA256.txt")" = 5 && (cd "$P" && shasum -a 256 -c --status SHA256.txt) || die "prompt/SHA256.txt is not $XPS, five lines that pass"
PM=$(ls -ld "$P" | cut -c1-10); for f in $(lsa "$P"); do PM="$PM $(ls -l "$P/$f" | cut -c1-10)"; done
test "$PM" = "dr-xr-xr-x -r--r--r-- -r--r--r-- -r--r--r-- -r--r--r-- -r--r--r-- -r--r--r--" || note "the modes of prompt/ and its six files are $PM, not 555 and 444 as the setup left them; recorded, not a stop"
test -d "$EV" && test ! -L "$EV" || die "evidence/ is not a folder"
test "$(cd "$EV" && find . -type f ! -name .DS_Store | sed "s|^\./||" | LC_ALL=C sort | tr "\n" " ")" = "$EVN " || die "evidence/ does not hold exactly four files, SHA256.txt and the three transcripts it names"
test -z "$(cd "$EV" && find . -mindepth 1 ! -type f ! -name .DS_Store)" || die "evidence/ holds an entry that is not a file"
test "$(h256 "$EV/SHA256.txt")" = "$XE" && test "$(grep -c "" "$EV/SHA256.txt")" = 3 && (cd "$EV" && shasum -a 256 -c --status SHA256.txt) || die "a file of evidence/ differs from its SHA256.txt, $XE"
NC=0; for x in $(cut -c1-64 "$EV/SHA256.txt"); do if grep -q "$x" "$T2/evidence-packet.md"; then NC=$((NC+1)); fi; done
test "$NC" = 3 || note "the packet cites $NC of the 3 SHA-256 of the transcripts of evidence/ it should (B30)"
test "$(lsa "$LG" | wc -l | tr -d " ")" = 426 || die "logs/ does not hold 426 entries"
test "$(lsa "$LG" | grep -cvE "^[0-9]{3}-[A-Za-z0-9._-]+\.log$" || true)" = 0 || die "logs/ holds an entry not named as a log"
test "$(lsa "$LG" | cut -c1-4 | tr "\n" " ")" = "$(seq -f "%03g-" 1 523 | grep -vxE "($LGX)-" | tr "\n" " ")" || die "logs/ is not logs 001 to 523 but the 97 numbers missing from transfer/m6/final/logs-index.txt, each number once"
test "$(lsa "$LG" | tail -1)" = "$LL" && test "$(h256 "$LG/$LL")" = "$XLL" || die "the last log is not $LL, $XLL"
( cd "$LG" && for f in *; do test -f "$f" || continue; echo "$(shasum -a 256 "$f" | cut -c1-64)  $(wc -c < "$f" | tr -d " ")  $f"; done ) > "$T2/logs-index.txt"
test "$(h256 "$T2/logs-index.txt")" = "$XLI" || die "the logs are not those indexed in transfer/m6/final/logs-index.txt, $XLI"
echo "pr/: the four halt reports, the final report $XR, pr-title.txt $XPT, pr-body.md $XPB; build log $XBL; packet $XPK; prompt/ the five signed texts and SHA256.txt $XPS; evidence/ the three transcripts matching $XE, of which the packet cites $NC; logs/ 426 logs, 001 to 523 but 97, the last $LL $XLL, as indexed, $XLI"
n=$(grep -cE "$KEYRE" "$T2/code.diff" || true); test "$n" = 0 || die "the diff of the branch holds $n key-like strings; paste nothing, tell the drafting assistant this count"
for f in "$Q/m6-report.md" "$Q/pr-body.md" "$Q/pr-title.txt" "$T2/build-log.md" "$T2/evidence-packet.md" "$T2/code.diff" "$T2/logs-index.txt"; do nm=$(basename "$f")
  n=$(grep -cE "$KEYRE" "$f" || true); test "$n" = 0 || die "$nm holds $n key-like strings; paste nothing, tell the drafting assistant this count"
  s=$(grep -cE "$SIXRE" "$f" || true); c=$(grep -cE "$CFGRE" "$f" || true)
  case "$nm" in build-log.md|evidence-packet.md) test "$s" = 0 || die "$nm names one of the six names on $s lines; tell the drafting assistant this count"; test "$c" = 0 || die "$nm names a path under your configuration folders on $c lines; tell the drafting assistant this count";;
    *) test "$s" = 0 || note "$nm names one of the six names on $s lines";; esac
  echo "$nm: $(grep -c "" "$f") lines; key-like 0; six names $s; lines naming a configuration folder $c; UUID-shaped strings $(grep -cE "$UUIDRE" "$f" || true)"; done
for f in "$T2/build-log.md" "$T2/evidence-packet.md"; do t=$(grep -cE "[[:blank:]]$" "$f" || true); test "$t" = 0 || die "$(basename "$f") has $t lines ending in a space or a tab"; done
echo "=== 1d. the governed configuration (DEC-20261210-01 Addendum 2 B4; Addendum 5 B1 and B2)"
mkdir -p "$E1"
test -f "$CF" && test -r "$CF" || die "$CF is not a file this command can read; nothing was pushed; the next step is yours, as Addendum 2 B4 says: send this output to the drafting assistant"
XG=$(h256 "$CF"); CFLINE="the governed configuration $CF: SHA-256 $XG, $(grep -c "" "$CF" || true) lines, $(wc -c < "$CF" | tr -d " ") bytes, mode $(ls -lL "$CF" | cut -c1-10)"
echo "$CFLINE" | tee "$E1/governed-config.txt"
if [ "$XG" != "$XCF" ]; then
  mkdir "$T2/cfg"; perl "$T2/m6-cfg-mask.pl" < "$T2/governed-config.toml" > "$T2/cfg/text-of-B1.masked" && perl "$T2/m6-cfg-mask.pl" < "$CF" > "$T2/cfg/config.toml.masked" || die "the governed configuration is not $XCF, and this command cannot mask it to show how it differs; nothing was pushed; the next step is yours, as Addendum 2 B4 says: send this output to the drafting assistant"
  DS=0; (cd "$T2/cfg" && diff -u text-of-B1.masked config.toml.masked > masked.diff) || DS=$?
  test "$DS" -le 1 || die "the governed configuration is not $XCF, and this command could not compare it with the text of Addendum 5 B1 (diff exit $DS); nothing was pushed; the next step is yours, as Addendum 2 B4 says: send this output to the drafting assistant"
  NK=$(grep -cE "$KEYRE" "$T2/cfg/masked.diff" || true)
  if [ "$NK" != 0 ]; then echo "the masked diff holds $NK key-shaped strings, so it is withheld" | tee -a "$E1/governed-config.txt"; die "the governed configuration is not $XCF, the configuration of DEC-20261210-01 Addendum 5 B1, and the diff that shows how it differs was withheld because it held $NK key-shaped strings; paste nothing of the file; nothing was pushed; the next step is yours, as Addendum 2 B4 says: send this output to the drafting assistant"
  elif [ ! -s "$T2/cfg/masked.diff" ]; then echo "the masked texts are the same: the file differs from the text of B1 only in a masked value" | tee -a "$E1/governed-config.txt"
  else echo "how it differs from the text of Addendum 5 B1, masked on both sides by m6-cfg-mask.pl: a line is shown in clear only if it is blank, a plain comment, a bare table header or a bare key with a simple value; every value of a key or table that names token, key, secret or password, in any case, is masked, and everything after the first line of any other form is one masked line, so the lines of B1 after that point show as removed:"; cat "$T2/cfg/masked.diff"; cp "$T2/cfg/masked.diff" "$E1/governed-config.masked.diff"; fi
  die "the governed configuration is not $XCF, the configuration of DEC-20261210-01 Addendum 5 B1; nothing was pushed; the next step is yours, as Addendum 2 B4 says: send this output to the drafting assistant"
fi
echo "the governed configuration is $XCF, as Addendum 5 B1 makes it"
test ! -e "$CH2" || note "$CH2 exists, the home of the second governed build of DEC-20261213-01, which its B6 lets be made only after this part passes; this command does not read it"
echo "=== 1e. the session records (DEC-20261210-01 B17 item 1 and B20 item 1; DEC-20261108-03 Addendum 2 B4; Addenda 6 and 10; DEC-20261112-02 B2, B4 and B5; DEC-20261115-02 Addendum 3 B4)"
for f in "$CH"/app-server-daemon/*.pid; do [ -f "$f" ] || continue; pid=$(grep -oE "[0-9]+" "$f" | head -1 || true); if [ -n "$pid" ] && kill -0 "$pid" 2>/dev/null; then die "a governed background server or updater runs ($(basename "$f"))"; fi; done
test "$(pgrep -f "$CH/packages/app-server-daemon" | wc -l | tr -d " ")" = 0 || die "a governed background server or updater runs"
test "$(h256 "$RB")" = "$RX" && test "$("$RB" --version)" = "$RV" || die "the Bun runtime is not the macOS certification runtime, Bun $RV $RX"
test "$(jq -r .version "$TSD/package.json")" = 5.9.3 && test "$(h256 "$TSD/lib/typescript.js")" = "$XTS" || die "the TypeScript of the clone is not the TypeScript 5.9.3 of bun.lock"
cd "$E1"; cp "$T2/b4-count.mjs" "$E1/"
hz "; nothing was pushed"
$G api "repos/$TR/contents/transfer/$K?ref=$KC" -H "Accept: application/vnd.github.raw" > "$E1/$K" || die "cannot fetch transfer/$K at $KC; nothing was pushed"
test "$(h256 "$E1/$K")" = "$CX" || die "the check at $KC is not the signed text"
"$RB" "$E1/$K" selftest "$TSD" "$W" "$E1/selftest-records" > "$E1/selftest.txt" 2>&1 || true
tail -2 "$E1/selftest.txt"
test "$(tail -1 "$E1/selftest.txt")" = SELFTEST_OK || { cat "$E1/selftest.txt"; die "the self-test failed, so the check does not run; nothing was pushed"; }
"$RB" "$E1/$K" check "$TSD" "$W" "$CS" > "$E1/check.txt" 2>&1 || true
cat "$E1/check.txt"
test "$(tail -1 "$E1/check.txt")" = CHECK_OK || die "the session-record check did not end CHECK_OK; send this whole output to the drafting assistant; nothing was pushed"
NRW=$(sed -n "s|^records whose starting folder is $W: \([0-9][0-9]*\)\$|\1|p" "$E1/check.txt")
case "$NRW" in 1|2|3) ;; *) die "the check found ${NRW:-no} records whose starting folder is $W, not 1, 2 or 3 (the build session and up to two stops on the draft); send this whole output to the drafting assistant; nothing was pushed";; esac
awk "/^rollout-[^ ]*[.]jsonl: started / {n++; nm[n] = \$1; sub(/:\$/, \"\", nm[n]); sa[n] = \$3; sub(/,\$/, \"\", sa[n]); tu[n] = 0; next} n && /^  user messages: / {us[n] = \$3} n && /^  turn / {tu[n]++} n && /^  top-level calls: / {s = \$0; sub(/^  top-level calls: /, \"\", s); tl[n] = s} n && /^  exec calls: / {s = \$0; sub(/^  exec calls: /, \"\", s); sub(/;.*/, \"\", s); ex[n] = s} n && /^  calls inside exec, by called name: / {s = \$0; sub(/^  calls inside exec, by called name: /, \"\", s); ci[n] = s} END {for (i = 1; i <= n; i++) print nm[i] \"|\" sa[i] \"|\" us[i] \"|\" tu[i] \"|\" ex[i] \"|\" tl[i] \"|\" ci[i]}" "$E1/check.txt" > "$T2/recs"
test "$(grep -c "" "$T2/recs")" = "$NRW" || die "the command read $(grep -c "" "$T2/recs") records from the check, not $NRW; send this whole output to the drafting assistant; nothing was pushed"
NMR=$(awk -F"|" "\$5 ~ /^[0-9]+\$/ && \$5 + 0 >= 1" "$T2/recs" | grep -c "" || true)
test "$NMR" = 1 || die "$NMR records of $W hold exec calls, not exactly one, the build session; send this whole output to the drafting assistant; nothing was pushed"
MAIN=$(awk -F"|" "\$5 ~ /^[0-9]+\$/ && \$5 + 0 >= 1 {print \$1}" "$T2/recs"); MST=$(awk -F"|" "\$5 ~ /^[0-9]+\$/ && \$5 + 0 >= 1 {print \$2}" "$T2/recs")
ND=0; : > "$T2/recsum"; while IFS="|" read -r rn rs ru rt rx rl rc; do
  echo "$rs" | grep -qE "^[0-9]{4}-[0-9]{2}-[0-9]{2}T[0-9]{2}:[0-9]{2}:[0-9]{2}" || die "the check printed no start time the command can read for $rn: $rs; send this whole output to the drafting assistant; nothing was pushed"
  test "$rt" -ge 1 || die "the check printed no turn for $rn; send this whole output to the drafting assistant; nothing was pushed"
  if [ "$rn" = "$MAIN" ]; then echo "record $rn: started $rs; user messages $ru; turns $rt; top-level calls: $rl; exec calls $rx; the main record, the build session" | tee -a "$T2/recsum"; continue; fi
  ND=$((ND+1))
  test "$rl" = none && test "$rx" = 0 && test "$rc" = none || die "the record $rn is not a stop on the draft, a session with no call: top-level calls $rl, exec calls $rx, calls inside exec $rc; send this whole output to the drafting assistant; nothing was pushed"
  awk -v a="$rs" -v b="$MST" "BEGIN {exit !(substr(a, 1, 19) \"\" < substr(b, 1, 19) \"\")}" || die "the record $rn, a stop on the draft, did not start before the main record $MAIN: $rs, $MST; send this whole output to the drafting assistant; nothing was pushed"
  echo "record $rn: started $rs; user messages $ru; turns $rt; top-level calls: $rl; exec calls $rx; a stop on the draft, before the build session" | tee -a "$T2/recsum"
done < "$T2/recs"
echo "records whose starting folder is $W: $NRW; the main record $MAIN, started $MST, and $ND stop(s) on the draft (user messages are printed for information; the governed records hold none)"
test "$ND" = 0 || note "the check found $ND stop(s) on the draft among the records of $W, where the drafting assistant knows of none; recorded, not a stop"
grep "^  turn " "$E1/check.txt" | awk -F" [|] " "{sub(/^ *turn /, \"\", \$1); sub(/^model /, \"\", \$2); sub(/^effort /, \"\", \$3); print \$1 \"|\" \$2 \"|\" \$3}" > "$T2/turns"
NTU=$(grep -c "" "$T2/turns" || true); test "$NTU" -ge 1 || die "the check printed no turn"
NBM=$(awk -F"|" "\$2 == \"\" || \$2 == \"undefined\" || \$2 == \"null\"" "$T2/turns" | grep -c "" || true)
test "$NBM" = 0 || die "$NBM turn(s) of the records of $W name no model; send this whole output to the drafting assistant; nothing was pushed"
MD=$(cut -d"|" -f2 "$T2/turns" | LC_ALL=C sort | uniq -c | awk "{print \$2 \" in \" \$1 \" turn(s)\"}" | tr "\n" "," | sed -e "s/,\$//" -e "s/,/, /g")
EF=$(cut -d"|" -f3 "$T2/turns" | LC_ALL=C sort | uniq -c | awk "{print \$2 \" in \" \$1 \" turn(s)\"}" | tr "\n" "," | sed -e "s/,\$//" -e "s/,/, /g")
test "$(cut -d"|" -f2 "$T2/turns" | LC_ALL=C sort -u | grep -c "")" = 1 || note "the model changes between the turns of the records of $W: $MD; recorded, not a stop (DEC-20261210-01 B20 item 1)"
echo "the $NTU turns of the $NRW records: model: $MD; reasoning effort: $EF (a change of model or effort is recorded, DEC-20261210-01 B20 item 1, DEC-20261112-02 B4)"
NA=$( (find -L "$CH/archived_sessions" -type f -name "rollout-*.jsonl" 2>/dev/null || true) | while IFS= read -r f; do head -1 "$f" | grep "\"type\": *\"session_meta\"" | grep -q "\"cwd\": *\"$W\"" && echo x; done | grep -c x || true)
test "$NA" = 0 || die "$NA archived session record(s) under $CH/archived_sessions started in $W, which the check does not read; nothing was pushed; send this output to the drafting assistant"
MP=$(find -L "$CS" -type f -name "$MAIN" 2>/dev/null || true); test -n "$MP" && test "$(echo "$MP" | grep -c "")" = 1 || die "cannot find the one file $MAIN under $CS; nothing was pushed"
mkdir "$E1/main-record"; ln -s "$MP" "$E1/main-record/$MAIN"
B4RC=0; "$RB" "$E1/b4-count.mjs" "$TSD" "$W" "$E1/main-record" > "$E1/b4.txt" 2>&1 || B4RC=$?
cat "$E1/b4.txt"
(cd "$E1" && find . -type f ! -name MANIFEST.sha256 | LC_ALL=C sort | xargs shasum -a 256 > MANIFEST.sha256)
EM1=$(h256 "$E1/MANIFEST.sha256"); echo "evidence: $E1, MANIFEST.sha256 $EM1"
b4ok() {
  test "$B4RC" = 0 || return 1
  test "$(sed -n 1p "$E1/b4.txt")" = "records: 1" || return 1
  test "$(sed -n 2p "$E1/b4.txt")" = "record: $MAIN" || return 1
  test "$(grep -c "^exec inputs: " "$E1/b4.txt")" = 1 || return 1
  NU=$(sed -n "s/^exec inputs: [0-9]*; not parsed: \([0-9]*\); .*/\1/p" "$E1/b4.txt")
  grep -qE "^exec inputs: [0-9]+; not parsed: [01]; occurrences of the six names, as any substring, in all of them: 0; calls of eval 0, Function 0, load 0, store 0; calls through a computed callee 0\$" "$E1/b4.txt" || return 1
  test "$(grep -c "^exec input that does not parse at " "$E1/b4.txt" || true)" = "$NU" || return 1
  test "$(grep "^exec input that does not parse at " "$E1/b4.txt" | grep -cvE "; occurrences of the six names in it: 0; its recorded output holds a SyntaxError: yes\$" || true)" = 0 || return 1
  test "$(grep -c "" "$E1/b4.txt")" = $((4 + NU)) || return 1
  test "$(tail -1 "$E1/b4.txt")" = B4_OK
}
b4ok || die "the count of code from a string over the main record $MAIN is not B4_OK with no call through a computed callee (DEC-20261115-02 Addendum 3 B4); send this whole output to the drafting assistant; nothing was pushed"
echo "B4_OK over the main record $MAIN alone: no call of eval, Function, load or store, no call through a computed callee and no six name; exec inputs not parsed: $NU"
echo "=== 2. the Founder breaks (DEC-20261210-01 B17 item 2 and B16)"
sed -n 525p "$Q/m6-report.md" | grep -qF "No breaks were declined." || die "line 525 of the final report does not say that no break was declined; nothing was pushed; send this output to the drafting assistant"
echo "no break falls to you in M6: the final report pr/m6-report.md, $XR, says at its line 525 \"No breaks were declined.\" and lists none; no clone is made and no patch is fetched"
echo "=== 3. the first push of $BR and its draft pull request, as decivantiq (DEC-20261210-01 B17 item 3 and B32)"
cd "$D"
GIT="git -c core.fsmonitor=false -c core.hooksPath=/dev/null"
U=https://github.com/$TR
case "$($GIT remote get-url origin) $($GIT remote get-url --push origin)" in "$U $U"|"$U.git $U.git") ;; *) die "origin is not $U over HTTPS for both fetch and push";; esac
BAD=$($GIT config --local --name-only --list | grep -iE "^(http|https|url|credential|include|includeif|protocol)\.|^core\.(hookspath|sshcommand|fsmonitor|askpass|gitproxy)$|^remote\.origin\.(pushurl|receivepack|uploadpack|proxy|mirror|push|tagopt)$|^push\." || true)
test -z "$BAD" || die "the clone has local settings that could redirect the push, carry a credential or run a command: $(echo $BAD); send this output to the drafting assistant"
test "$($GIT rev-parse HEAD)" = "$H" && test "$($GIT branch --show-current)" = "$BR" || die "the clone is not on $BR at $H"
test -z "$($GIT status --porcelain --untracked-files=all)" || die "tree not clean"
test "$($GIT rev-list --count $B..$H)" = 10 || die "the branch is not 10 commits on $B"
test "$(h256 "$Q/pr-title.txt")" = "$XPT" && test "$(h256 "$Q/pr-body.md")" = "$XPB" || die "pr-title.txt or pr-body.md changed since the check"
hz "; nothing was pushed"
test "$($G api user --jq .login)" = decivantiq || die "gh login is not decivantiq"
M=$($G api repos/$TR/commits/main --jq .sha) || die "cannot read main on GitHub; $NOPUSH"; test "$M" = "$XM" || die "main is $M, not $XM, the main the drafting assistant read; $NOPUSH"
RH=$(rbr) || die "cannot read $BR on GitHub; $NOPUSH"
NP=$(prl) || die "cannot read the pull requests from $BR; $NOPUSH"
test "$RH|$NP" = "$RH0|$NP0" || die "$BR or the pull requests from it changed during this run: $BR $RH, pull requests \"$NP\"; at the start $RH0, \"$NP0\"; $NOPUSH"
N=""; if [ -n "$NP" ]; then N=$NP
  PS0=$(prs $N) || die "cannot read pull request $N; $NOPUSH"; test "$PS0" = "open true $BR $H main decivantiq" || die "pull request $N is not an open draft by decivantiq from $BR at $H into main: $PS0; $NOPUSH"
  AM=$($G api repos/$TR/pulls/$N --jq ".auto_merge==null") || die "cannot read the auto-merge setting of pull request $N; $NOPUSH"; test "$AM" = true || die "auto-merge is set on pull request $N; $NOPUSH"
  CM1=$(cmts $N) || die "cannot read the comments and reviews of pull request $N; $NOPUSH"; fi
mkdir -p "$E3" || die "cannot make $E3; $NOPUSH"
echo "origin is $U for fetch and push, with no local setting that could redirect it; main is still $XM; $BR on GitHub: $RH; pull request from it: ${N:-none}"
echo CHECKS_OK
if [ "$RH" = absent ]; then
  $GIT -c credential.helper= -c "$CRED" push origin $H:refs/heads/$BR || die "the push failed; nothing else was done; send this output to the drafting assistant"
  PUSHED="pushed by this run, the first push of the branch"
else PUSHED="already at $H on GitHub before this run, pushed by an earlier run of this command; not pushed again"; fi
test "$($GIT -c credential.helper= -c "$CRED" ls-remote origin refs/heads/$BR | cut -f1)" = "$H" && test "$($G api "repos/$TR/git/ref/heads/$BR" --jq .object.sha)" = "$H" || die "the head of $BR on GitHub is not $H; no pull request was opened or changed by this run; send this output to the drafting assistant"
echo "PUSHED: $BR at $H, $PUSHED"
if [ -z "$N" ]; then
  $G api -X POST repos/$TR/pulls -f title="$(head -1 "$Q/pr-title.txt")" -F body=@"$Q/pr-body.md" -f head=$BR -f base=main -F draft=true --jq .number > "$T2/post.out" 2> "$T2/post.err" || die "$BR is at $H on GitHub, but the draft pull request was not opened: $(head -c 200 "$T2/post.err"); run this command again: it then finds $BR at $H and does not push again; send this output to the drafting assistant"
  N=$(cat "$T2/post.out"); case "$N" in ""|*[!0-9]*) die "$BR is at $H on GitHub, but opening the draft pull request answered: $(head -c 200 "$T2/post.out"); send this output to the drafting assistant";; esac
  OPENED="opened by this run"; CM1="none, the pull request is new"; echo "OPENED draft pull request $N"
else OPENED="opened by an earlier run of this command"; fi
i=0; while :; do PS=$(prs $N) || PS=unreadable; test "$PS" = "open true $BR $H main decivantiq" && break
  i=$((i+1)); test $i -lt 20 || die "$BR is at $H, but pull request $N does not show an open draft from $BR at $H into main after a minute: $PS; it stays a draft; send this output to the drafting assistant"; sleep 3; done
$G api repos/$TR/pulls/$N --jq .title > "$E3/title-before.txt" && $G api repos/$TR/pulls/$N --jq .body > "$T2/body-before.raw" || die "cannot read the title and body of pull request $N; it stays a draft; send this output to the drafting assistant"
perl -0777 -pe "s/\r//g; s/\s+\z//" "$T2/body-before.raw" > "$E3/body-before.md" && perl -0777 -pe "s/\s+\z//" "$Q/pr-body.md" > "$T2/body.local" || die "cannot compare the body of pull request $N with pr-body.md; it stays a draft; send this output to the drafting assistant"
UPD="Title and body as this run opened it."
if [ "$OPENED" != "opened by this run" ]; then
  if [ "$(cat "$E3/title-before.txt")" = "$(head -1 "$Q/pr-title.txt")" ] && cmp -s "$E3/body-before.md" "$T2/body.local"; then UPD="Title and body were already those of pr-title.txt and pr-body.md; this run did not change them."
  else
    $G api -X PATCH repos/$TR/pulls/$N -f title="$(head -1 "$Q/pr-title.txt")" -F body=@"$Q/pr-body.md" --jq .number > "$T2/patch.out" || die "$BR is at $H, but the title and body of pull request $N were not replaced; it stays a draft; run this command again: it then finds $BR at $H and does not push again; send this output to the drafting assistant"
    test "$(cat "$T2/patch.out")" = "$N" || die "the update of pull request $N answered: $(head -c 200 "$T2/patch.out"); it stays a draft; send this output to the drafting assistant"
    UPD="Title and body replaced by this run with pr-title.txt and pr-body.md; before: title $(cat "$E3/title-before.txt"), body as GitHub stored it $(h256 "$E3/body-before.md")."; echo "UPDATED the title and body of pull request $N"; fi; fi
PS=$(prs $N) || die "cannot read pull request $N back; it stays a draft; send this output to the drafting assistant"
test "$PS" = "open true $BR $H main decivantiq" || die "pull request $N is not an open draft by decivantiq from $BR at $H into main: $PS; this command marks nothing ready for review; send this output to the drafting assistant"
test "$($G api repos/$TR/pulls/$N --jq .title)" = "$(head -1 "$Q/pr-title.txt")" || die "the title of pull request $N differs from pr-title.txt; it stays a draft; send this output to the drafting assistant"
$G api repos/$TR/pulls/$N --jq .body > "$T2/body.raw" || die "cannot read the body of pull request $N; it stays a draft; send this output to the drafting assistant"
perl -0777 -pe "s/\r//g; s/\s+\z//" "$T2/body.raw" > "$E3/body-as-stored.md" || die "cannot compare the body of pull request $N with pr-body.md; it stays a draft; send this output to the drafting assistant"
cmp -s "$E3/body-as-stored.md" "$T2/body.local" || die "the body of pull request $N differs from pr-body.md; it stays a draft; send this output to the drafting assistant"
AM=$($G api repos/$TR/pulls/$N --jq ".auto_merge==null") || die "cannot read the auto-merge setting of pull request $N; it stays a draft; send this output to the drafting assistant"; test "$AM" = true || die "auto-merge is set on pull request $N; it stays a draft; this command marks nothing ready for review; send this output to the drafting assistant"
CM2=$(cmts $N) || CM2=unread; if [ "$CM2" = unread ]; then note "cannot read the comments and reviews of pull request $N; recorded, not a stop"; elif [ "$CM2" != "$EMPTY" ]; then note "pull request $N holds: $CM2; recorded, not a stop"; fi
XGB=$(h256 "$E3/body-as-stored.md"); PRC=$($G api repos/$TR/pulls/$N --jq .created_at) || PRC=unread; PRU=$($G api repos/$TR/pulls/$N --jq .updated_at) || PRU=unread
{ echo "Pull request $N, https://github.com/$TR/pull/$N, $OPENED as decivantiq, by the delivery command of DEC-20261210-01 B17, after parts 1 and 2 passed; created on GitHub $PRC; last updated $PRU."
  echo "Main at the push: $XM; the base of the branch: $B. $BR at $H: $PUSHED."
  echo "State: $PS (state, draft, head ref, head sha, base, author); auto-merge not set."
  echo "Title: $(head -1 "$Q/pr-title.txt") (pr-title.txt $XPT). Body: pr-body.md $XPB; as GitHub stores it, with carriage returns and trailing whitespace removed, $XGB. $UPD"
  echo "Comments and reviews before this run changed anything: $CM1."
  if [ "$CM2" = "$EMPTY" ]; then echo "Comments and reviews at the end of part 3: none."; else echo "Comments and reviews at the end of part 3: $CM2."; fi; } > "$E3/pr-facts.txt"
cat "$E3/pr-facts.txt"
echo "PULL REQUEST: $N, https://github.com/$TR/pull/$N, an open draft at $H"
echo "=== 4. B31 on both certification hosts from fresh clones at $H (DEC-20261210-01 B17 item 4, B31 and B27); a failure here is recorded and leaves pull request $N a draft"
cp "$T2/m6-b31-run.sh" "$E3/m6-b31-run.sh" || die "cannot copy the B31 run into $E3; pull request $N is pushed and a draft; send this output to the drafting assistant"
NH=$(ps -axo command= | grep -i "[h]ermes" | grep -v -e chrome-devtools-mcp | wc -l | tr -d " "); echo "processes naming $HNM on the MacBook, counts only: $NH"
MOS=$(sw_vers -productVersion 2>/dev/null) && MOB=$(sw_vers -buildVersion 2>/dev/null) || { MOS=unread; MOB=unread; }; echo "the MacBook runs macOS $MOS, build $MOB (DEC-20261201-01 Addendum 1 B8)"
echo "--- the MacBook"
{ bash "$E3/m6-b31-run.sh" < /dev/null 2>&1 && echo "run exit status 0" || echo "run exit status $?"; } | tee "$E3/b31-macbook.txt"
echo "--- the Ubuntu PC, over one ssh connection from this MacBook"
echo "ssh asks for the Ubuntu PC password right after you press Enter. The PC closes the connection if no password comes in time, so press Enter only when you are ready to type it."
printf "\a"; if read -r -p "Press Enter when ready: " GO < /dev/tty; then
  { ssh "$UH" "cat > $UF && if test \"\$(sha256sum $UF | cut -c1-64)\" = $XIN; then bash $UF < /dev/null; else echo M6_B31_NOT_STARTED: the copy on the Ubuntu PC is not $XIN; exit 1; fi" < "$E3/m6-b31-run.sh" 2>&1 && echo "run exit status 0" || echo "run exit status $?"; } | tee "$E3/b31-ubuntu.txt"
  grep -qE "^=== M6: the Founder run of DEC-20261210-01 B31 |^M6_B31_NOT_STARTED" "$E3/b31-ubuntu.txt" || echo "M6_B31_NOT_STARTED: the run did not start on the Ubuntu PC (see the ssh message above)" | tee -a "$E3/b31-ubuntu.txt"
else echo "M6_B31_NOT_STARTED: no terminal to read Enter from, so ssh was not called" | tee "$E3/b31-ubuntu.txt"; fi
B31=""; for hn in macbook ubuntu; do O=$E3/b31-$hn.txt; RL5=$(grep -E "^M6_B31_(DONE|NOT_STARTED)" "$O" | tail -1 || true)
  case "$RL5" in "M6_B31_DONE host=$hn head=$H result=PASS") B31="$B31 $hn=PASS";; *) B31="$B31 $hn=NOT_PASSED"; note "B31 on the $hn host did not pass: ${RL5:-no result line}; recorded; pull request $N stays a draft";; esac
  sed -n "/^manifest:\$/,/^manifest_sha256=/p" "$O" | sed -e "1d" -e "\$d" > "$E3/b31-$hn-MANIFEST.sha256"
  XM5=$(sed -n "s/^manifest_sha256=//p" "$O" | tail -1); if [ -n "$XM5" ] && [ "$(h256 "$E3/b31-$hn-MANIFEST.sha256")" = "$XM5" ]; then echo "$hn: manifest $XM5"; else rm -f "$E3/b31-$hn-MANIFEST.sha256"; note "no manifest of the $hn run could be read from its output"; fi
done
{ echo "B31 of DEC-20261210-01 at $H by the Founder delivery command, from fresh clones of GitHub, run m6-b31-run.sh $XIN: the frozen install, bunx tsc --noEmit and bare bun test; floors 2226 pass, 2226 tests, 198 files, 0 fail; the builder gate run 2264 tests, 2264 pass, across 204 files."
  echo "The MacBook runs macOS $MOS, build $MOB; the Node.js version of each host is on its runtime OK line (DEC-20261201-01 Addendum 1 B8)."
  for hn in macbook ubuntu; do O=$E3/b31-$hn.txt; echo; echo "$hn:"; grep -E "^host=|^runtime OK|^fresh clone|^bun.lock |^[0-9]{3}-.*command_exit=|^bare bun test summary|^against the builder|^NOTE|^HALT REASON|^processes naming|^manifest_sha256=|^M6_B31_|^run exit status" "$O" | sed "s/^/    /" || true; done
  echo; echo "Result:$B31"; } > "$E3/b31-summary.txt"
cat "$E3/b31-summary.txt"
echo "=== 5. copies of the record, as decivantiq, to $UP on $TB (DEC-20261210-01 B17 item 5)"
hz "; pull request $N is pushed and a draft; nothing was copied; B31 has run, so do not run this command again; send this output to the drafting assistant"
P5="pull request $N is pushed and a draft; B31 has run, so do not run this command again; send this output to the drafting assistant"
test "$($G api user --jq .login)" = decivantiq || die "gh login is not decivantiq; nothing was copied; $P5"
U5=$E3/upload; mkdir -p "$U5/b31" || die "cannot make $U5; nothing was copied; $P5"
{ echo "Founder check of M6 before the push, under DEC-20261210-01 B17 item 1: the governed configuration under Addendum 2 B4, and the session records of $W, under DEC-20261108-03 Addendum 2 B4, as its Addenda 6 B1 and 10 B6 and DEC-20261112-02 B2 and B5 read it, with the count of code from a string of DEC-20261115-02 Addendum 3 B4 over the main record."
  echo; echo "Governed configuration: $CFLINE; the configuration of Addendum 5 B1, $XCF."
  echo; echo "Check: $K, SHA-256 $CX, from transfer commit $KC, over $W. Evidence on the MacBook: $E1, MANIFEST.sha256 $EM1."
  echo; echo "Self-test:"; tail -2 "$E1/selftest.txt" | sed "s/^/    /"
  echo; echo "Check:"; sed "s/^/    /" "$E1/check.txt"
  echo; echo "Records whose starting folder is $W: $NRW; the main record $MAIN, started $MST; stops on the draft: $ND"; sed "s/^/    /" "$T2/recsum"
  echo; echo "Turns: $NTU; model: $MD; reasoning effort: $EF"
  echo; echo "Count, b4-count.mjs, SHA-256 $XB4, over a folder that holds only a link to the main record, exit status $B4RC:"; sed "s/^/    /" "$E1/b4.txt"
  echo "B4_OK, with no call through a computed callee"
  echo; echo "Head $H, branch $BR, base $B (first parent $BP), main $XM; 10 commits as transfer/m6/final/commits.txt $XCM; paths $XNS; diff $XCD."
  echo "Build log $XBL; packet $XPK; pr-title.txt $XPT; pr-body.md $XPB; final report $XR; halt reports $HR1, $HR2, $HR3, $HR4; logs index $XLI; evidence/SHA256.txt $XE; prompt/SHA256.txt $XPS."
  echo "Breaks: none fell to the Founder (the final report, line 525: No breaks were declined.)."
  echo "Notes:${NOTES:- none}"; } > "$U5/record-check.txt"
CPX="cannot gather the copies in $U5; nothing was copied; $P5"
cp "$E1/governed-config.txt" "$U5/governed-config.txt" || die "$CPX"
cp "$E3/pr-facts.txt" "$U5/pr-facts.txt" || die "$CPX"
cp "$E3/b31-summary.txt" "$E3/b31-macbook.txt" "$E3/b31-ubuntu.txt" "$U5/b31/" || die "$CPX"; for hn in macbook ubuntu; do test -f "$E3/b31-$hn-MANIFEST.sha256" && cp "$E3/b31-$hn-MANIFEST.sha256" "$U5/b31/" || true; done
gethash() { BS=$($G api "repos/$TR/contents/$UP/$1?ref=$2" --jq .sha < /dev/null) || { echo unreadable; return 0; }
  $G api "repos/$TR/git/blobs/$BS" --jq .content < /dev/null | perl -MMIME::Base64 -0777 -ne "print decode_base64(\$_)" | shasum -a 256 | cut -c1-64; }
NU5=0; NW5=0
for f in $(cd "$U5" && find . -type f | sed "s|^\./||" | LC_ALL=C sort); do X1=$(h256 "$U5/$f")
  n=$(grep -cE "$KEYRE" "$U5/$f" || true); if [ "$n" != 0 ]; then NW5=$((NW5+1)); note "$f holds $n key-like strings; it was not uploaded; paste nothing of it"; continue; fi
  b=$(echo "$f" | tr "/" "_"); base64 -i "$U5/$f" | tr -d "\n" > "$T2/$b.b64"
  test -s "$T2/$b.b64" || test ! -s "$U5/$f" || die "cannot encode $f after $NU5 files; $P5"
  jq -n --arg m "transfer: M6 Founder delivery, $f" --arg b "$TB" --rawfile c "$T2/$b.b64" "{message:\$m,branch:\$b,content:\$c}" > "$T2/$b.json" || die "cannot build the upload of $f after $NU5 files; $P5"
  c=$($G api -X PUT "repos/$TR/contents/$UP/$f" --input "$T2/$b.json" --jq .commit.sha < /dev/null) || die "the upload of $f failed after $NU5 files; $P5"
  test "$(gethash "$f" "$c")" = "$X1" || die "$UP/$f on GitHub differs, or cannot be read back, after $NU5 files; $P5"
  NU5=$((NU5+1)); echo "$UP/$f $X1 in $c"; sleep 1; done
echo "notes:${NOTES:- none}"
BNP=$(echo $B31 | tr " " "\n" | sed -n "s/=NOT_PASSED\$//p" | tr "\n" " " | sed "s/ \$//")
if [ -n "$BNP" ]; then RES="M6 DELIVERED, B31 NOT PASSED on $BNP; the pull request stays a draft"; else RES="M6 DELIVERED, B31 PASSED on both hosts"; fi
echo "$RES: part 1 passed (the governed configuration $XCF; CHECK_OK over $NRW records of $W, the main record and $ND stop(s) on the draft; B4_OK over the main record); no break fell to you; $BR at $H, $PUSHED; draft pull request $N, $OPENED, https://github.com/$TR/pull/$N; B31:$B31; $NU5 files on $TB under $UP, $NW5 withheld; paste this whole output to the drafting assistant, and start $HNM again by its launch agent, or its app, if you stopped it"
' || echo STOPPED
