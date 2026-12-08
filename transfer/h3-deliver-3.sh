cd ~ && bash -ec '
set -u
die() { echo "STOP: $1"; exit 1; }
h256() { shasum -a 256 "$1" | cut -c1-64; }
echo "=== H3: the Founder delivery command of DEC-20261201-01 B16, version 3, run again at the head of the second session, as B16 and Addendum 1 B7 say: 1 the records, the branch and the deliverables; 2 the Founder breaks; 3 the push and the update of draft pull request 262; 4 B30 on both hosts; 5 the copies (bash $BASH_VERSION)"
TR=MADVenturesLLC/madventures-tui; G="env -u GH_TOKEN -u GITHUB_TOKEN gh"; TB=claude/awesome-cray-vqrzbt; CRED="credential.helper=!env -u GH_TOKEN -u GITHUB_TOKEN gh auth git-credential"
W=/Users/michaeldaley/builds/h3-r1; D=$W/tui; P=$W/prompt; Q=$W/pr; EV=$W/evidence; LG=$W/logs; FS=$W/first-session; BR=build/3b-h3-r1
B=af3099e187e8f87b9e751eade18f8641fd5ffd3c; BP=cc5452c637f212931b3c369e738069fab73f13d5; H1=65883f2f137efc7eff2ea47bc0cee27975216d80; H=890785108109294fb51302f39e736abdea27eb21; PRN=262
C15="19c35fb4b0d98184f00aba3423e066f78e8b72a9 47d49a1cfcdd7d4412543b2b0125518b92f0aeaa 4bd0a0ccea0efaa39f96c111ba6f9e53d61e2382 e7b04c1d338d388e9c24820314a39227f33e4dfa fcca244bbe330dbc2e9b669fb51ca6291dfef08e 00e60f5bb4554f9b116e80c78fa138bd707247fc 2f9f2db8683771cc8e1ae6add24f4565a5454f04 ff36fe9577744f3639326566a487ea389dd00309 f257369bb25dac654892b9bcac8ce26e5f507ca2 d81ed2eba02140a012fb7598b1e7a8cf3f223200 65883f2f137efc7eff2ea47bc0cee27975216d80 b6cf05934c09340159c6f84ccb426d0986b1c384 20561e8031e7e5ca05debed7303783b30c6a03cd 40e73d58b0f563404f121350e070e00c248015cc 890785108109294fb51302f39e736abdea27eb21"
ID="daley40-lab <293512385+daley40-lab@users.noreply.github.com>"; AID=session:codex/3b-h3-r1
XCM=b71bcda3243f448120d75c61e2dda351dd10f79f7053a225791db76c76044d32; XCD=1078705cbf16719860296efbb12db9b523d697cae7482b73dbfbe5855da5f873; XCM2=46f5425e07b3da2999f843524b42c3c67b9b64e561813b392e399a2256ae770c; XCD2=9d9d3978ad2093fc7a843dc1dba902f77eaaa98a797867581fa6f8ac8fd4a102
XNS=ab8b2441912eb9f710ed44f3a24be914833f74b59597522bbcad4d9d6520839a; XNS2=2cee034859047c27e567e09cc0ecd3704fcd1acf22c37e6d9abac78e25f90674
HR1=29fe3a207676fd4846779ddc8fe28630e425eeba16cb81cad350af688c5391eb; XR1=ff08c014c4b6735fde4315413c177a4e83592d9c890ce7562e75a73d473fe44d; XR=e0c43dfe634f00bc38f7678a3fe1ff7e81856d7d56b2292c6d8e2f624cf3913a
XPT=18578a8f7574fb2e534a52863e7add0d486036f81bd29388f1962ea9275e9ea5; XPB=54aae7cb660c7739594386374a153f9d42ce78176ab08c573a70369b97441a62
XBL=a6d0a542f535e971fb6d7d0dfd2dfd1f3a374faba96b6e7b2bed807137cece28; XPK=92c5506fc8a5630eab095591b9fbdc8ae931ce7fd29618c7a94c44fc201691bd; XE=8e672107afce276d40cfd0c2efa71021e8e7261c632b135afc034b0367a46d62
XFE=ff933a4b63bf64e02c179fcd105a3255bb6324b824705dcad3a8f174b88144d3; XFL=72555b4450c07b7f99dad5024e86ae927d04a92a6e122dea0019470362d75d49
XBP=3b6589907775c8b8fb8d9b13281171450b77ed4db4d0e00a578e7885aa2fd43f; XRM=285581fa4b594e79b3e8e54ed0b105d5bd62b63c46d7704038730d0422c29c2b
XAD=66388d9a15aa76343266bd9bd37cfb8105935f6a8982ed20863f3c7500804d0f; XS2=1da054fef893e2974a4b16891231bf67c04cc19ba7bb44321126b24b92a2c59b; XPS=f86cbec075613723904dc5c351d8eacbe149d73288c2cc60d6bd12cfd5d9047e
LL=717-final-verification.log; XLL=7145b58327c21eab2653febea8b82e662a2c150ed898538bac8a08468db28115; XLI=c68e7527aa7cadd41be4d59843fc8807e16bf5417285b349c3f0e4ac20276f1f
LGX="536|557|571|580|588|596|606|613|619|625|631|637|643|649|656|671|705"
BL=docs/verification/phase-3b-h3-build-log.md; PK=docs/verification/phase-3b-h3-evidence.md; HS=test/phase3a/harness-separation.test.ts; IC=packages/broker/test/in-process-client.test.ts; OF=test/phase3b/offline.ts
MODS="apps/madbridge/src/tui/live/composition.ts packages/broker/src/in-process-client.ts packages/broker/test/in-process-client.test.ts packages/protocol/src/capability-record.ts packages/supervisor/src/build.ts test/phase3a/architecture-phase3a.test.ts test/phase3a/harness-separation.test.ts test/phase3b/offline.ts"
MT3="packages/broker/test/in-process-client.test.ts test/phase3a/architecture-phase3a.test.ts test/phase3a/harness-separation.test.ts"
XBT0=f728e1e37b0e9907f21875b2396eb2e1025718295d9bcfed7b61216ba1271854; XBT=6008fbf34221558b40698831460c34dd516c1580ce7d9cacc49d298b3c7f7287
PINS="apps/madbridge/test/pty-focus.test.tsx=2faefe54d7c9be2051bce621629203072515263d58bc69b31bd2fe927faedb01 packages/protocol/src/adapter-registry.ts=6d96ef306ae724f0f6a8e2979c1c89388b0a3c9e10ea99f1842be6387bd8c5b4 packages/protocol/src/lifecycle-events.ts=9210012a505848a7379ab7b9cf9d840f33197de58f85b23c359653760479c603 packages/supervisor/src/build.ts=$XBT"
EVN="SHA256.txt corrected-2/founder-close.json corrected-2/pty-refusal.json corrected-2/rejection-founder.json corrected-2/rejection-interrupt.json"
CH=/Users/michaeldaley/.codex-governed; CS=$CH/sessions; RB=/Users/michaeldaley/.bun/bin/bun; RX=35d20dd0263e5c950194434b925454fdfa9ba6e4467da960410fa05b08a7a5b5; RV=1.4.2
TSD=$D/node_modules/typescript; XTS=3ae902c92cc44dace175c0e69e13a4b0899f6983c6121d76b9ab8dd5795e7675; XLK=a4456b4e2133404912b477ccf0196e4cfa41aed132f117d5ef85d4a25ce99830
K=h2-record-check.mjs; KC=730df3014bf31d2dc0770cb4d30a4a4a79e30afe; CX=c1834dcc689e94cf57fb123a09a0600225d8e97b428c648f14276136e3dd383f
XB4=2dcff5987b35e4a1e7c60e1b9229f32f7ebca58376ea0af0d39ba2b6ef647689; XIN=d31cc9d9c95e9cb9b42a14c1451ddd900211fc9b5f6c92b973116454a46b9b71
FB=transfer/h3/founder-breaks; FB2=transfer/h3/founder-breaks-2; UH=michaeldaley@michaeldaley-z890-pro-rs-wifi-white; UF=h3-b30-run-890785.sh
CMX="comments 7333000444 7335707659 7498689011; reviews 6145199039; review comments 4765109171 4765109238 4765109315 4765109352"; NOPUSH="nothing was pushed; send this output to the drafting assistant"
export GIT_CONFIG_GLOBAL=/dev/null GIT_CONFIG_NOSYSTEM=1 GIT_OPTIONAL_LOCKS=0
KEYRE="sk-(cp|ant)-[A-Za-z0-9_-]{12,}|gh[pousr]_[A-Za-z0-9]{20,}|github_pat_[A-Za-z0-9_]{20,}|AKIA[0-9A-Z]{16}|xox[abposr]-[A-Za-z0-9-]{10,}|npm_[A-Za-z0-9]{36}|BEGIN [A-Z ]*PRIVATE KEY|(^|[^A-Za-z0-9])sk-[A-Za-z0-9_-]{20,}"
UUIDRE="[0-9A-Fa-f]{8}-[0-9A-Fa-f]{4}-[0-9A-Fa-f]{4}-[0-9A-Fa-f]{4}-[0-9A-Fa-f]{12}"
SIXRE="read_mcp_resource|list_mcp_resource_templates|list_mcp_resources|view_image|codex_tui|spawn_agent"
CFGRE="/Users/michaeldaley/\.(claude|secrets|ssh|config|her""mes|madmik3|codex)"
HNM="her"; HNM="${HNM}mes"
test -z "${CLAUDECODE:-}" || die "run this in a plain terminal, not inside an agent session"
test "$(uname -sm)" = "Darwin arm64" || die "run this on the MacBook"
for t in jq git perl shasum base64 ssh caffeinate; do command -v $t >/dev/null || die "$t not found"; done
T2=$(mktemp -d); trap "rm -rf \"$T2\"" EXIT
caffeinate -i -w $$ >/dev/null 2>&1 &
NOTES=""; note() { NOTES="$NOTES
NOTE: $1"; echo "NOTE: $1"; }
long() { perl -CSD -lne "print if length > 72" "$1" | wc -l | tr -d " "; }
lw() { i=0; while :; do i=$((i+1)); u=$(LC_ALL=C uptime); echo "$(date -u +%H:%M:%S) $u" >> "$1"
    l1=$(echo "$u" | sed "s/.*load average[s]*: //" | awk "{print \$1}" | tr -d ",")
    if awk -v l="$l1" "BEGIN{exit !(l+0 < 2.0)}"; then echo "released at reading $i, one-minute load $l1" >> "$1"; tail -1 "$1"; return 0; fi
    if [ $i -ge 41 ]; then echo "no reading below 2.0 in 20 minutes" >> "$1"; tail -1 "$1"; return 1; fi
    echo "reading $i: one-minute load $l1, waiting 30 seconds"; sleep 30; done; }
st() { awk -v s="($1) $2" "index(\$0, s) == 1 && (length(\$0) == length(s) || substr(\$0, length(s) + 1, 2) == \" [\")" "$3" | wc -l | tr -d " "; }
blk() { awk -v s="(fail) $1" "/^\\((pass|fail|skip|todo)\\) /{ if (index(\$0, s) == 1 && (length(\$0) == length(s) || substr(\$0, length(s) + 1, 2) == \" [\")) printf \"%s\", b; b = \"\"; next } { b = b \$0 \"\\n\" }" "$2"; }
hz() { NH=$(ps -axo command= | grep -i "[h]ermes" | grep -v -e chrome-devtools-mcp | wc -l | tr -d " ")
  echo "processes naming $HNM, counts only: $NH"; test "$NH" = 0 || die "stop $HNM first, by its launch agent: $NH processes name it (this command uses the decivantiq login; DEC-20261201-01 B18, Addendum 1 B9)$1"; }
prs() { $G api repos/$TR/pulls/$PRN --jq "[.state,(.draft|tostring),.head.ref,.head.sha,.base.ref,.user.login]|join(\" \")"; }
ids() { $G api "$1?per_page=100" --jq "[.[].id|tostring]|join(\" \")"; }
cmts() { a=$(ids repos/$TR/issues/$PRN/comments) && b=$(ids repos/$TR/pulls/$PRN/reviews) && c=$(ids repos/$TR/pulls/$PRN/comments) && echo "comments $a; reviews $b; review comments $c"; }
res() { grep -E "^\((pass|fail|skip|todo)\) " "$1" | sed -E "s/ \[[0-9.]+m?s\]\$//" || true; }
STAMP=$(date -u +%Y%m%dT%H%M%SZ); UP=transfer/h3/founder-delivery-2/run-$STAMP; E1=/Users/michaeldaley/builds/h3-record-check/check-$STAMP; E2=/Users/michaeldaley/builds/h3-founder-break/run-$STAMP; E3=/Users/michaeldaley/builds/h3-delivery/run-$STAMP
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
cat > "$T2/h3-b30-run.sh" <<"H3_B30_RUN_SH_5d2a"
set -uo pipefail
echo "=== H3: the Founder run of DEC-20261201-01 B30 on a certification host at 890785, the head of build/3b-h3-r1 after the second session, version 2 (bash $BASH_VERSION)"
stop() { echo "H3_B30_NOT_STARTED: $1"; exit 1; }
H=890785108109294fb51302f39e736abdea27eb21; BASE=af3099e187e8f87b9e751eade18f8641fd5ffd3c; BR=build/3b-h3-r1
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
D=$HOME/builds/h3-b30-$HOST-890785; R=$D/repo; L=$D/logs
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
test "$(git rev-list --count $BASE..$H)" = 15 || stop "$H is not 15 commits on the base $BASE"
test "$(git rev-list --merges $BASE..$H | wc -l | tr -d " ")" = 0 || stop "a merge commit between the base and $H"
test -z "$(git status --porcelain)" || stop "fresh clone not clean"
DT=$(git diff --name-status --diff-filter=DR $BASE $H -- "*.test.ts" "*.test.tsx" "*.test.js" "*.test.mjs" | wc -l | tr -d " ")
echo "fresh clone at $R detached at $H on $BR, 15 commits on $BASE, no merge; test files of the base deleted or renamed: $DT"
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
  if [ $BAD = 0 ]; then echo "H3_B30_DONE host=$HOST head=$H result=PASS"; else echo "H3_B30_DONE host=$HOST head=$H result=HALT reasons:$REASONS"; fi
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
test "${P:-0}" -ge 2197 2>/dev/null || bad "bare bun test: pass count ${P:-missing} is below the floor 2197 (B30)"
test "${T:-0}" -ge 2197 2>/dev/null || bad "bare bun test: ran ${T:-missing} tests, below the floor 2197 (B30)"
test "${FI:-0}" -ge 190 2>/dev/null || bad "bare bun test: ran across ${FI:-missing} files, below the floor 190 (B30)"
echo "against the builder gate run of B30 (2226 tests, 2226 pass, across 198 files, at $H): ${T:-missing} tests, ${P:-missing} pass, across ${FI:-missing} files"; test "${T:-x}:${P:-x}:${FI:-x}" = "2226:2226:198" || echo "NOTE: the counts differ from the builder gate run of B30; recorded, not a stop"
test -z "$SKIPL" || bad "bare bun test: skipped or todo tests: $(printf "%s" "$SKIPL" | tr -s " " | tr "\n" " ")"
finish
H3_B30_RUN_SH_5d2a
cat > "$T2/breaks.txt" <<"H3_BREAKS_TABLE_8c4f"
1a|f4f239197258ed935554e21d6cdf5fe89a1a15a33b82c1083b563ea8879510ff|test/phase3b/h3-founder-close.test.ts|11|Founder close records session_closed after both hosts and their children and groups are gone
1b|e0ac91a5502f20410d908d5929c5cf0f07c89f5b582cb8d609149e476e4d4732|packages/supervisor/test/h3-termination.test.ts|19|The live terminator rejects a host without a completed fact stream at the outer bound;Founder close leaves durable closing and shows NO RESULT on incomplete containment;Interruption leaves durable closing on incomplete containment;A published incident leaves durable closing on incomplete containment
4.1|db1db46b4006bf664b179eb042e79a24f09ed37e175a1b8fdba25e436bd5e28a|test/phase3a/architecture-phase3a.test.ts|2491|Phase 3A merge gate > merge gate item 13: production start is structurally unable to reach the runtime or harness
4.2|7607d31ee08b903e57ad4997843b63df02d4581a8ef25ac0ce11ac91c4405c1e|test/phase3a/architecture-phase3a.test.ts|2582|Phase 3A merge gate > merge gate item 15: no production or harness path creates broker.sock
4.3|c066805a0330693cbf78827dad99adc24cebceebe3d7d5498f8644325c25806a|packages/protocol/test/h3-capability-record.test.ts|11|Linux records reject a non-enumerable macOS host field
4.4|9f38f0a5f426c14e62d06ee2069fa96d93d640da0001e4477984a03a753bbde2|packages/protocol/test/h3-capability-record.test.ts|18|Mixed Linux and macOS observations make a macOS record stale
4.5|d68742e5639c1cfeb724d8be92671305dc54c315e9cf9a1bd867ad49e2e0d198|packages/storage/test/h3-capability-store.test.ts|16|Linux selection distinguishes two binary hashes sharing 63 digits
H3_BREAKS_TABLE_8c4f
test "$(h256 "$T2/b4-count.mjs")" = "$XB4" && test "$(h256 "$T2/h3-b30-run.sh")" = "$XIN" || die "a script this command writes is not the signed text: b4-count.mjs $XB4, h3-b30-run.sh $XIN"
BLS=$(cut -d"|" -f1 "$T2/breaks.txt" | tr "\n" " "); test "$(echo $BLS | wc -w | tr -d " ")" = 7 || die "the table of breaks does not hold 7 rows"
echo "b4-count.mjs $XB4; h3-b30-run.sh $XIN; the table of the 7 breaks: $BLS"
hz ""
test -x /usr/sbin/lsof || die "lsof not found at /usr/sbin/lsof"
BUSY=""; for p in $(/usr/sbin/lsof -a -d cwd -u "$(id -u)" -Fpn 2>/dev/null | awk -v a="$W" "/^p/{p=substr(\$0,2)} /^n/{d=substr(\$0,2); if (d==a || index(d, a \"/\")==1) print p}"); do c=$(ps -o ucomm= -p "$p" 2>/dev/null | tr -d " "); case "$c" in ""|zsh|-zsh|bash|-bash|sh|-sh|fish|-fish|login) ;; *) BUSY="$BUSY $c";; esac; done
test -z "$BUSY" || die "programs still work in $W:$BUSY; close the Codex session (/quit) first"
echo "no program works in $W"
test "$($G api user --jq .login)" = decivantiq || die "gh login is not decivantiq"
M=$($G api repos/$TR/commits/main --jq .sha); test "$M" = "$B" || die "main is $M, not the binding base $B; send this output to the drafting assistant"
RH=$($G api "repos/$TR/git/ref/heads/$BR" --jq .object.sha) || die "cannot read $BR on GitHub; send this output to the drafting assistant"
case "$RH" in "$H1") ;; "$H") note "$BR is already at $H on GitHub, pushed by an earlier run of this command; this run checks again, does not push, and goes on";; *) die "$BR on GitHub is at $RH, neither $H1, the head of the first delivery, nor $H; send this output to the drafting assistant";; esac
NP=$($G api "repos/$TR/pulls?head=MADVenturesLLC:$BR&state=all" --jq "[.[].number|tostring]|join(\" \")") || die "cannot read the pull requests from $BR"
test "$NP" = "$PRN" || die "the pull requests from $BR are \"$NP\", not $PRN alone; send this output to the drafting assistant"
PS0=$(prs) || die "cannot read pull request $PRN"; test "$PS0" = "open true $BR $RH main decivantiq" || die "pull request $PRN is not an open draft by decivantiq from $BR at $RH into main: $PS0; send this output to the drafting assistant"
CM0=$(cmts) || die "cannot read the comments and reviews of pull request $PRN"; test "$CM0" = "$CMX" || note "pull request $PRN holds other comments or reviews than the drafting assistant read: $CM0; recorded, not a stop; send it to the drafting assistant"
EX=$($G api --silent "repos/$TR/contents/$UP?ref=$TB" 2>&1) && die "$UP already exists on $TB; send this output to the drafting assistant"
case "$EX" in *"Not Found"*) ;; *) die "cannot confirm that $UP is absent: $EX";; esac
echo "gh login decivantiq; main is $B; $BR is at $RH on GitHub, and pull request $PRN, an open draft at that head, is the only pull request from it; $UP is absent on $TB"
echo "=== 1a. the branch and its commits (THE ORDER and ATTRIBUTION AND COMMITS of the builder prompt; resume message 1 item 2b; items 4 and 6e of the second-session prompt)"
cd "$D"
test "$(git rev-parse HEAD)" = "$H" || die "HEAD is not $H"
test "$(git branch --show-current)" = "$BR" || die "not on $BR"
ST=$(git status --porcelain --untracked-files=all) || die "cannot read the status of the clone"; test -z "$ST" || die "the working tree has changed or new paths (names not printed)"
SL=$(git stash list) || die "cannot read the stash list"; test -z "$SL" || die "a stash exists"
test "$(git rev-parse "$B^1")" = "$BP" || die "the first parent of the base $B is not $BP"
git merge-base --is-ancestor $B $H || die "the base $B is not an ancestor of $H"
git merge-base --is-ancestor $H1 $H || die "$H1, the head of the first delivery, is not an ancestor of $H"
test "$(git rev-list --count $B..$H)" = 15 && test "$(git rev-list --count $H1..$H)" = 4 || die "the branch does not hold exactly 15 commits on the base, 4 of them after $H1"
test "$(git rev-list --merges $B..$H | wc -l | tr -d " ")" = 0 || die "a merge commit"
test "$(git rev-list --reverse $B..$H | tr "\n" " ")" = "$C15 " || die "the fifteen commits are not the eleven of transfer/h3/delivery/commits.txt and the four of transfer/h3/delivery-2/commits.txt"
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
git --no-pager log --reverse --format="%H %s" $B..$H
test "$(git diff-tree --no-commit-id --name-only -r $F1)" = "$BL" || die "the first commit is not the build log alone"
test "$(git diff-tree --no-commit-id --name-only -r $H1)" = "$BL" && test "$(git diff-tree --no-commit-id --name-only -r $H)" = "$BL" || die "the last commit of each session is not the build log alone"
CC=$(echo $C15 | cut -d" " -f14); test "$(git diff-tree --no-commit-id --name-only -r $CC)" = "$PK" || die "commit C, $CC, is not the evidence packet alone (second-session prompt item 4c)"
git log --reverse --format="%H %P%n%an <%ae> | %cn <%ce>%n%s%n%b%n-- files:" --name-status $B..$H1 > "$T2/commits.txt"
git log --reverse --format="%H %P%n%an <%ae> | %cn <%ce>%n%s%n%b%n-- files:" --name-status $H1..$H > "$T2/commits-2.txt"
test "$(h256 "$T2/commits.txt")" = "$XCM" || die "the eleven commits of the first session, their messages and their files are not those of transfer/h3/delivery/commits.txt, $XCM"
test "$(h256 "$T2/commits-2.txt")" = "$XCM2" || die "the four commits of the second session, their messages and their files are not those of transfer/h3/delivery-2/commits.txt, $XCM2"
echo "15 commits on $B, one parent each, by $ID, each ending with the three trailers of $AID, no line over 72 characters; the first, the eleventh ($H1) and the last the build log alone; commit C the packet alone; as transfer/h3/delivery/commits.txt, $XCM, and transfer/h3/delivery-2/commits.txt, $XCM2"
echo "=== 1b. the paths (B28, as resume message 1 item 2a amends it; item 2e of the second-session prompt)"
git diff --no-renames --name-status $B $H | tr "\t" " " | LC_ALL=C sort > "$T2/ns"
test "$(h256 "$T2/ns")" = "$XNS" || { cat "$T2/ns"; die "the paths of the branch are not the 32 expected, $XNS"; }
git diff --no-renames --name-status $H1 $H | tr "\t" " " | LC_ALL=C sort > "$T2/ns2"
test "$(h256 "$T2/ns2")" = "$XNS2" || { cat "$T2/ns2"; die "the paths the second session changed are not the 11 of its corrections, $XNS2 (second-session prompt item 2e)"; }
test "$(grep -cvE "^[AM] " "$T2/ns" || true)" = 0 || die "a path is deleted, renamed or of another status"
test -z "$(git diff --name-only -M --diff-filter=DRCT $B $H)" || die "a path is deleted, renamed, copied or changes type"
test "$(grep "^M " "$T2/ns" | cut -c3- | tr "\n" " ")" = "$MODS " || die "the modified paths are not the seven of B28 and test/phase3b/offline.ts of resume message 1 item 2a"
for p in $(grep "^A " "$T2/ns" | cut -c3-); do case "$p" in "$BL"|"$PK"|test/phase3b/*|apps/madbridge/test/*|packages/broker/test/*|packages/supervisor/test/*|packages/protocol/test/*|packages/storage/test/*|scripts/phase3b/*) ;; *) die "the added path $p is not one that B28 items 3 to 5 allow";; esac; done
git -c core.abbrev=7 diff $B $H1 > "$T2/code-1.diff"; git -c core.abbrev=7 diff $H1 $H > "$T2/code-2.diff"; git -c core.abbrev=7 diff $B $H > "$T2/code.diff"
test "$(h256 "$T2/code-1.diff")" = "$XCD" && test "$(h256 "$T2/code-2.diff")" = "$XCD2" || die "the diff of the branch is not the one the drafting assistant read, transfer/h3/delivery/code.diff $XCD to $H1 and transfer/h3/delivery-2/code.diff $XCD2 after it"
test -z "$(git diff --name-only $B $H -- "*package.json" "*tsconfig*" bun.lock testdata packages/pty-host packages/ledger packages/adapter-antigravity packages/storage/src packages/adapter-claude-code/src packages/adapter-madv-surface/src apps/madbridge/src/cli.ts apps/madbridge/src/commands apps/madbridge/src/fixture)" || die "a path that B28 keeps byte-identical changed"
test "$(git diff --name-only $B $H -- packages/broker/src | tr "\n" " ")" = "packages/broker/src/in-process-client.ts " || die "a file under packages/broker/src other than in-process-client.ts changed"
test "$(git diff --name-only $B $H -- packages/supervisor/src | tr "\n" " ")" = "packages/supervisor/src/build.ts " || die "a file under packages/supervisor/src other than build.ts changed"
test "$(git diff --name-only --diff-filter=M $B $H -- packages/protocol | tr "\n" " ")" = "packages/protocol/src/capability-record.ts " || die "an existing file under packages/protocol other than capability-record.ts changed"
test "$(git diff --name-only $B $H -- apps/madbridge/src | tr "\n" " ")" = "apps/madbridge/src/tui/live/composition.ts " || die "under apps/madbridge/src the branch changes a file other than tui/live/composition.ts"
test "$(git diff --name-only $B $H -- test/phase3a | tr "\n" " ")" = "test/phase3a/architecture-phase3a.test.ts $HS " || die "under test/phase3a the branch changes a file other than architecture-phase3a.test.ts and harness-separation.test.ts"
test "$(git diff --name-only --diff-filter=M $B $H -- test/phase3b scripts/phase3b | tr "\n" " ")" = "$OF " || die "an existing helper, test or evidence script under test/phase3b or scripts/phase3b other than offline.ts changed"
test "$(git diff --name-only --diff-filter=M $B $H | grep -E "\.test\.tsx?$" | tr "\n" " ")" = "$MT3 " || die "the existing test files changed are not the three of B28"
test -z "$(git diff --name-only $B $H -- testdata/tui-chaos/goldens)" || die "a golden file changed"
git diff -U0 $B $H -- $IC | grep -E "^(@@|[-+])" | grep -vE "^(--- a/|\+\+\+ b/)" > "$T2/ic"
test "$(grep -c "" "$T2/ic")" = 3 && test "$(sed -n 1p "$T2/ic" | cut -c1-15)" = "@@ -713 +713 @@" && test "$(sed -n 2p "$T2/ic" | cut -c1)" = "-" && test "$(sed -n 3p "$T2/ic" | cut -c1)" = "+" || die "the diff of $IC is not one line changed, its line 713 (B22 item 2)"
git diff -U0 $B $H -- $HS | grep -E "^(@@|[-+])" | grep -vE "^(--- a/|\+\+\+ b/)" > "$T2/hs"
test "$(grep -c "" "$T2/hs")" = 3 && test "$(sed -n 1p "$T2/hs" | cut -c1-13)" = "@@ -30 +30 @@" && test "$(sed -n 2p "$T2/hs" | cut -c1)" = "-" && test "$(sed -n 3p "$T2/hs" | cut -c1)" = "+" || die "the diff of $HS is not one line changed, its line 30 (B21 item 6)"
grep -qF "$XBT0" "$T2/hs" && test "$(sed -n 2p "$T2/hs" | cut -c2- | sed "s/$XBT0/$XBT/")" = "$(sed -n 3p "$T2/hs" | cut -c2-)" || die "the one line of $HS does not change the SHA-256 of build.ts from $XBT0 to $XBT alone (B21 item 6)"
git diff -U0 $B $H -- $OF | grep -E "^(@@|[-+])" | grep -vE "^(--- a/|\+\+\+ b/)" > "$T2/of"
test "$(grep -c "^@@" "$T2/of")" = 1 && grep -qE "^@@ -77 \+77(,[0-9]+)? @@" "$T2/of" && test "$(grep -c "^-" "$T2/of")" = 1 || die "the diff of $OF is not a change of its line 77 alone (resume message 1 item 2a)"
echo "$IC: one line changed, line 713; $HS: one line changed, line 30, the SHA-256 of build.ts from $XBT0 to $XBT; $OF: its line 77 replaced by $(grep -c "^+" "$T2/of") lines"
for pn in $PINS; do p=${pn%%=*}; x=${pn#*=}
  test "$(git show $H:$p | shasum -a 256 | cut -c1-64)" = "$x" || die "$p at the head is not $x, the SHA-256 that $HS pins"
  git show $H:$HS | grep -qF "$x" || die "$HS at the head does not pin $p as $x"; done
for c in $(git rev-list --reverse $H1..$H); do x=$(git show $c:packages/supervisor/src/build.ts | shasum -a 256 | cut -c1-64); git show $c:$HS | sed -n 30p | grep -qF "$x" || die "line 30 of $HS at commit $c does not pin build.ts as $x (B21 item 6)"; done
echo "the four files $HS pins have their pinned SHA-256 at the head, and $HS names each; at each of the four commits after $H1, its line 30 pins build.ts as that commit holds it"
NT=$(git grep -cE "setTimeout|setInterval|clearTimeout|clearInterval|requestAnimationFrame" $H -- apps/madbridge/src/tui/ | wc -l | tr -d " ")
test "$NT" = 0 || die "$NT files under apps/madbridge/src/tui/ name a timer at the head"
test "$(git diff $B $H -- test apps/madbridge/test packages/broker/test packages/supervisor/test packages/protocol/test packages/storage/test scripts/phase3b | grep -cE "^\+.*\.(skip|only|todo)\(" || true)" = 0 || die "an added or changed test or script holds a skip, only or todo"
test "$(git diff --check $B $H | wc -l | tr -d " ")" = 0 || die "git diff --check is not clean"
git diff --stat $B $H | tail -1
NR=$(git diff $F1 $H -- $BL | grep -cE "^-[^-]" || true); test "$NR" = 0 || note "the later commits remove or change $NR lines of the opening of the build log"
echo "the 32 paths expected, $XNS: $(grep -c "^M " "$T2/ns") modified and $(grep -c "^A " "$T2/ns") added, none deleted or renamed; the second session changed the 11 of $XNS2; the diffs are those read, $XCD and $XCD2; no timer under apps/madbridge/src/tui/; no golden, package.json, tsconfig or bun.lock changed, and no existing test but the three of B28"
echo "=== 1c. the deliverables (DELIVERABLES and FINAL REPORT of the builder prompt; resume message 1 items 3 to 5; items 3, 4c, 4g and 6 of the second-session prompt)"
lsa() { LC_ALL=C ls -A "$1" | grep -vx -e .DS_Store || true; }; for d in "$Q" "$P" "$FS" "$EV" "$EV/corrected-2" "$LG"; do test ! -e "$d/.DS_Store" || note "$d holds a .DS_Store (a Finder file); the listings below leave it out"; done
test "$(lsa "$Q" | tr "\n" " ")" = "h3-halt-1-report.md h3-report-1.md h3-report.md pr-body.md pr-title.txt " || die "pr/ holds: $(lsa "$Q" | tr "\n" " ")"
test "$(h256 "$Q/h3-halt-1-report.md")" = "$HR1" && test "$(h256 "$Q/h3-report-1.md")" = "$XR1" || die "the halt report or the final report of the first session changed"
test "$(h256 "$Q/h3-report.md")" = "$XR" || die "h3-report.md is not the final report of the second session, $XR"
test "$(h256 "$Q/pr-title.txt")" = "$XPT" && test "$(h256 "$Q/pr-body.md")" = "$XPB" || die "pr-title.txt or pr-body.md is not the one copied to transfer/h3/delivery-2"
test "$(grep -c "" "$Q/pr-title.txt")" = 1 && test "$(long "$Q/pr-title.txt")" = 0 || die "pr-title.txt is not one line of 72 characters or fewer"
test "$(grep -c "[][]" "$Q/pr-title.txt" || true)" = 0 || die "pr-title.txt holds a square bracket"
TH=$(grep -cxE "[[:blank:]]*---[[:blank:]]*" "$Q/pr-body.md" "$Q/pr-title.txt" | cut -d: -f2 | tr "\n" " ")
test "$TH" = "0 0 " || die "pr-body.md or pr-title.txt has a bare three-hyphen line: $TH"
SB=$(grep -c "[][]" "$Q/pr-body.md" || true); test "$SB" = 0 || note "pr-body.md has $SB line(s) with a square bracket, at lines: $(grep -n "[][]" "$Q/pr-body.md" | cut -d: -f1 | tr "\n" " ")"
git show $H:$BL > "$T2/build-log.md"; git show $H:$PK > "$T2/evidence-packet.md"
test "$(h256 "$T2/build-log.md")" = "$XBL" || die "the build log at the head is not $XBL"
test "$(h256 "$T2/evidence-packet.md")" = "$XPK" || die "the evidence packet at the head is not $XPK"
test "$(lsa "$P" | tr "\n" " ")" = "DEC-20261201-01-addendum-1-reinstall.md SHA256.txt builder-prompt-h3-codex-macbook.md builder-prompt-h3-s2-codex-macbook.md resume-h3-1-cleanup-wait.md " || die "prompt/ holds: $(lsa "$P" | tr "\n" " ")"
test "$(h256 "$P/DEC-20261201-01-addendum-1-reinstall.md")" = "$XAD" && test "$(h256 "$P/builder-prompt-h3-codex-macbook.md")" = "$XBP" && test "$(h256 "$P/builder-prompt-h3-s2-codex-macbook.md")" = "$XS2" && test "$(h256 "$P/resume-h3-1-cleanup-wait.md")" = "$XRM" || die "a file of prompt/ is not the signed text"
test "$(h256 "$P/SHA256.txt")" = "$XPS" && test "$(grep -c "" "$P/SHA256.txt")" = 4 && (cd "$P" && shasum -a 256 -c --status SHA256.txt) || die "prompt/SHA256.txt is not $XPS, four lines that pass"
test "$(lsa "$FS" | tr "\n" " ")" = "evidence-SHA256.txt logs-index.txt " && test "$(h256 "$FS/evidence-SHA256.txt")" = "$XFE" && test "$(h256 "$FS/logs-index.txt")" = "$XFL" || die "first-session/ is not the two files of the first session, $XFE and $XFL"
test -d "$EV" && test ! -L "$EV" && test -d "$EV/corrected-2" && test ! -L "$EV/corrected-2" || die "evidence/ or evidence/corrected-2/ is not a folder"
test "$(cd "$EV" && find . -type f ! -name .DS_Store | sed "s|^\./||" | LC_ALL=C sort | tr "\n" " ")" = "$EVN " || die "evidence/ does not hold exactly five files, SHA256.txt and the four transcripts in corrected-2/ it names"
test "$(cd "$EV" && find . -mindepth 1 ! -type f ! -name .DS_Store | tr "\n" " ")" = "./corrected-2 " || die "evidence/ holds an entry that is neither a file nor the folder corrected-2/"
test "$(h256 "$EV/SHA256.txt")" = "$XE" && test "$(grep -c "" "$EV/SHA256.txt")" = 4 && (cd "$EV" && shasum -a 256 -c --status SHA256.txt) || die "a file of evidence/ differs from its SHA256.txt, $XE"
NC=0; for x in $(cut -c1-64 "$EV/SHA256.txt") $XE $XFE; do if grep -q "$x" "$T2/evidence-packet.md"; then NC=$((NC+1)); fi; done
test "$NC" = 6 || note "the packet cites $NC of the 6 SHA-256 it should: the four transcripts, evidence/SHA256.txt and first-session/evidence-SHA256.txt"
test "$(lsa "$LG" | wc -l | tr -d " ")" = 213 || die "logs/ does not hold 213 entries"
test "$(lsa "$LG" | grep -cvE "^[0-9]{3}-[A-Za-z0-9._-]+\.log$" || true)" = 0 || die "logs/ holds an entry not named as a log"
test "$(lsa "$LG" | cut -c1-4 | tr "\n" " ")" = "$(seq -f "%03g-" 488 717 | grep -vxE "($LGX)-" | tr "\n" " ")" || die "logs/ is not logs 488 to 717 but the 17 numbers missing from transfer/h3/delivery-2/logs-index.txt, each number once"
test "$(lsa "$LG" | tail -1)" = "$LL" && test "$(h256 "$LG/$LL")" = "$XLL" || die "the last log is not $LL, $XLL"
( cd "$LG" && for f in *; do test -f "$f" || continue; echo "$(shasum -a 256 "$f" | cut -c1-64)  $(wc -c < "$f" | tr -d " ")  $f"; done ) > "$T2/logs-index.txt"
test "$(h256 "$T2/logs-index.txt")" = "$XLI" || die "the logs are not those indexed in transfer/h3/delivery-2/logs-index.txt, $XLI"
echo "pr/: the halt report $HR1, the first final report $XR1, the final report $XR, pr-title.txt $XPT, pr-body.md $XPB; build log $XBL; packet $XPK; prompt/ the four signed texts and SHA256.txt $XPS; first-session/ $XFE and $XFL; evidence/ the four transcripts of corrected-2/ matching $XE; the packet cites $NC of the 6 SHA-256; logs/ 213 logs, 488 to 717 but 17, the last $LL $XLL, as indexed, $XLI"
n=$(grep -cE "$KEYRE" "$T2/code.diff" || true); test "$n" = 0 || die "the diff of the branch holds $n key-like strings; paste nothing, tell the drafting assistant this count"
for f in "$Q/h3-report.md" "$Q/pr-body.md" "$Q/pr-title.txt" "$T2/build-log.md" "$T2/evidence-packet.md" "$T2/code.diff" "$T2/logs-index.txt"; do nm=$(basename "$f")
  n=$(grep -cE "$KEYRE" "$f" || true); test "$n" = 0 || die "$nm holds $n key-like strings; paste nothing, tell the drafting assistant this count"
  s=$(grep -cE "$SIXRE" "$f" || true); c=$(grep -cE "$CFGRE" "$f" || true)
  case "$nm" in build-log.md|evidence-packet.md) test "$s" = 0 || die "$nm names one of the six names on $s lines; tell the drafting assistant this count"; test "$c" = 0 || die "$nm names a path under your configuration folders on $c lines; tell the drafting assistant this count";;
    *) test "$s" = 0 || note "$nm names one of the six names on $s lines";; esac
  echo "$nm: $(grep -c "" "$f") lines; key-like 0; six names $s; lines naming a configuration folder $c; UUID-shaped strings $(grep -cE "$UUIDRE" "$f" || true)"; done
for f in "$T2/build-log.md" "$T2/evidence-packet.md"; do t=$(grep -cE "[[:blank:]]$" "$f" || true); test "$t" = 0 || die "$(basename "$f") has $t lines ending in a space or a tab"; done
echo "=== 1d. the session records (DEC-20261201-01 B16 item 1, as its Addendum 1 B7 reads it; DEC-20261108-03 Addendum 2 B4; Addenda 6 and 10; DEC-20261112-02 B2, B4 and B5; DEC-20261115-02 Addendum 3 B4)"
for f in "$CH"/app-server-daemon/*.pid; do [ -f "$f" ] || continue; pid=$(grep -oE "[0-9]+" "$f" | head -1 || true); if [ -n "$pid" ] && kill -0 "$pid" 2>/dev/null; then die "a governed background server or updater runs ($(basename "$f"))"; fi; done
test "$(pgrep -f "$CH/packages/app-server-daemon" | wc -l | tr -d " ")" = 0 || die "a governed background server or updater runs"
test "$(h256 "$RB")" = "$RX" && test "$("$RB" --version)" = "$RV" || die "the Bun runtime is not the macOS certification runtime, Bun $RV $RX"
test "$(jq -r .version "$TSD/package.json")" = 5.9.3 && test "$(h256 "$TSD/lib/typescript.js")" = "$XTS" || die "the TypeScript of the clone is not the TypeScript 5.9.3 of bun.lock"
mkdir -p "$E1"; cd "$E1"; cp "$T2/b4-count.mjs" "$E1/"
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
test "$ND" = 0 || note "the check found $ND stop(s) on the draft among the records of $W, where the drafting assistant knows of none in the second session; recorded, not a stop"
grep "^  turn " "$E1/check.txt" | awk -F" [|] " "{sub(/^ *turn /, \"\", \$1); sub(/^model /, \"\", \$2); sub(/^effort /, \"\", \$3); print \$1 \"|\" \$2 \"|\" \$3}" > "$T2/turns"
NTU=$(grep -c "" "$T2/turns" || true); MD=$(cut -d"|" -f2 "$T2/turns" | LC_ALL=C sort -u); EF=$(cut -d"|" -f3 "$T2/turns" | LC_ALL=C sort | uniq -c | awk "{print \$2 \" in \" \$1 \" turn(s)\"}" | tr "\n" "," | sed -e "s/,\$//" -e "s/,/, /g")
test "$NTU" -ge 1 || die "the check printed no turn"
test "$(echo "$MD" | grep -c "")" = 1 && test -n "$MD" && test "$MD" != undefined && test "$MD" != null || die "the model is not the same, and shown, in every turn of every record: $(echo $MD); send this whole output to the drafting assistant; nothing was pushed"
echo "the $NTU turns of the $NRW records: the model in every turn: $MD; reasoning effort: $EF (a change of effort is recorded, DEC-20261112-02 B4)"
NA=$( (find -L "$CH/archived_sessions" -type f -name "rollout-*.jsonl" 2>/dev/null || true) | while IFS= read -r f; do head -1 "$f" | grep "\"type\": *\"session_meta\"" | grep -q "\"cwd\": *\"$W\"" && echo x; done | grep -c x || true)
test "$NA" = 0 || die "$NA archived session record(s) under $CH/archived_sessions started in $W, which the check does not read (Addendum 1 B7); nothing was pushed; send this output to the drafting assistant"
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
echo "=== 2. the Founder breaks (DEC-20261201-01 B16 item 2, B15 and B27; resume message 1 item 1; second-session prompt item 4b), in a disposable clone of the head"
test "$(git -C "$D" rev-parse HEAD)" = "$H" && test "$(git -C "$D" branch --show-current)" = "$BR" || die "the builder folder is not at $H on $BR"
ST=$(git -C "$D" status --porcelain --untracked-files=all) || die "cannot read the status of the builder folder"; test -z "$ST" || die "the builder folder has changed or new paths (names not printed)"
mkdir -p "$E2/patches" "$E2/logs"; C=$E2/tui
hz "; nothing was pushed"
for LB in $BLS; do XP=$(awk -F"|" -v l="$LB" "\$1 == l {print \$2}" "$T2/breaks.txt"); case "$LB" in 1a|1b) FD=$FB2;; *) FD=$FB;; esac
  $G api "repos/$TR/contents/$FD/$LB.patch?ref=$TB" -H "Accept: application/vnd.github.raw" > "$E2/patches/$LB.patch" || die "cannot fetch $FD/$LB.patch from $TB; nothing was pushed"
  test "$(h256 "$E2/patches/$LB.patch")" = "$XP" || die "$FD/$LB.patch on $TB is not the signed patch, $XP; nothing was pushed; send this output to the drafting assistant"; done
echo "the 7 patches on $TB, 1a and 1b of $FB2 and the other five of $FB, each the signed one"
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
{ echo "The Founder breaks of H3 under DEC-20261201-01 B16 item 2, B15 and B27: the seven breaks the first session declined under B15, which resume message 1 item 1 lists, 1a and 1b written again for the corrected code as the second session restated them under item 4b of its prompt, each applied to the head in a disposable clone, its test file run alone, the break restored, and the same file run again at the restored code."
  echo; echo "Head $H, from $D, cloned to $C; Bun $RV at $RB, $RX; frozen install with bun.lock $XLK unchanged."
  echo "Patches 1a and 1b from $FB2, the other five from $FB, on $TB, each checked against the SHA-256 signed in this command."; } > "$REC2"
for LB in $BLS; do
  ROW=$(awk -F"|" -v l="$LB" "\$1 == l" "$T2/breaks.txt"); XP=$(echo "$ROW" | cut -d"|" -f2); TF=$(echo "$ROW" | cut -d"|" -f3); LN=$(echo "$ROW" | cut -d"|" -f4)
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
  case "$V" in BREAK_CAUGHT*) ;; *) tail -60 "$TL"; die "break $LB ended $V; read $TL; nothing was pushed; send this whole output to the drafting assistant, who may supply a changed patch under DEC-20261129-01 B11 item 4 as B15 applies it";; esac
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
echo "=== 3. the push of $BR from $H1 to $H and the update of draft pull request $PRN, as decivantiq (B16 item 3, B31; Addendum 1 B7)"
cd "$D"; N=$PRN
GIT="git -c core.fsmonitor=false -c core.hooksPath=/dev/null"
U=https://github.com/$TR
case "$($GIT remote get-url origin) $($GIT remote get-url --push origin)" in "$U $U"|"$U.git $U.git") ;; *) die "origin is not $U over HTTPS for both fetch and push";; esac
BAD=$($GIT config --local --name-only --list | grep -iE "^(http|https|url|credential|include|includeif|protocol)\.|^core\.(hookspath|sshcommand|fsmonitor|askpass|gitproxy)$|^remote\.origin\.(pushurl|receivepack|uploadpack|proxy|mirror|push|tagopt)$|^push\." || true)
test -z "$BAD" || die "the clone has local settings that could redirect the push, carry a credential or run a command: $(echo $BAD); send this output to the drafting assistant"
test "$($GIT rev-parse HEAD)" = "$H" && test "$($GIT branch --show-current)" = "$BR" || die "the clone is not on $BR at $H"
test -z "$($GIT status --porcelain --untracked-files=all)" || die "tree not clean"
test "$($GIT rev-list --count $B..$H)" = 15 && $GIT merge-base --is-ancestor $H1 $H || die "the branch is not 15 commits on $B with $H1 among them"
test "$(h256 "$Q/pr-title.txt")" = "$XPT" && test "$(h256 "$Q/pr-body.md")" = "$XPB" || die "pr-title.txt or pr-body.md changed since the check"
hz "; nothing was pushed"
test "$($G api user --jq .login)" = decivantiq || die "gh login is not decivantiq"
M=$($G api repos/$TR/commits/main --jq .sha) || die "cannot read main on GitHub; $NOPUSH"; test "$M" = "$B" || die "main is $M, not the binding base $B; $NOPUSH"
RH=$($G api "repos/$TR/git/ref/heads/$BR" --jq .object.sha) || die "cannot read $BR on GitHub; $NOPUSH"
case "$RH" in "$H1"|"$H") ;; *) die "$BR on GitHub is at $RH, neither $H1 nor $H; $NOPUSH";; esac
NP=$($G api "repos/$TR/pulls?head=MADVenturesLLC:$BR&state=all" --jq "[.[].number|tostring]|join(\" \")") || die "cannot read the pull requests from $BR; $NOPUSH"; test "$NP" = "$PRN" || die "the pull requests from $BR are \"$NP\", not $PRN alone; $NOPUSH"
PS0=$(prs) || die "cannot read pull request $PRN; $NOPUSH"; test "$PS0" = "open true $BR $RH main decivantiq" || die "pull request $PRN is not an open draft by decivantiq from $BR at $RH into main: $PS0; $NOPUSH"
CM1=$(cmts) || die "cannot read the comments and reviews of pull request $PRN; $NOPUSH"; test "$CM1" = "$CM0" || note "the comments or reviews of pull request $PRN changed during this run: $CM1; recorded, not a stop"
mkdir -p "$E3" || die "cannot make $E3; $NOPUSH"
$G api repos/$TR/pulls/$PRN --jq .title > "$E3/title-before.txt" && $G api repos/$TR/pulls/$PRN --jq .body > "$T2/body-before.raw" || die "cannot read the title and body of pull request $PRN; $NOPUSH"
perl -0777 -pe "s/\r//g; s/\s+\z//" "$T2/body-before.raw" > "$E3/body-before.md" || die "cannot keep the body of pull request $PRN as it was; $NOPUSH"
echo "origin is $U for fetch and push, with no local setting that could redirect it; main is still $B; $BR is at $RH on GitHub; pull request $PRN is an open draft at $RH"
AM=$($G api repos/$TR/pulls/$PRN --jq ".auto_merge==null") || die "cannot read the auto-merge setting of pull request $PRN; $NOPUSH"; test "$AM" = true || die "auto-merge is set on pull request $PRN; $NOPUSH"
echo CHECKS_OK
if [ "$RH" = "$H1" ]; then
  $GIT -c credential.helper= -c "$CRED" push origin $H:refs/heads/$BR || die "the push failed; nothing else was done; send this output to the drafting assistant"
  PUSHED="pushed from $H1 by this run, a fast-forward"
else PUSHED="already at $H on GitHub before this run, pushed by an earlier run of this command; not pushed again"; fi
test "$($GIT -c credential.helper= -c "$CRED" ls-remote origin refs/heads/$BR | cut -f1)" = "$H" && test "$($G api "repos/$TR/git/ref/heads/$BR" --jq .object.sha)" = "$H" || die "the head of $BR on GitHub is not $H; send this output to the drafting assistant"
echo "PUSHED: $BR at $H, $PUSHED"
i=0; while :; do PS=$(prs) || PS=unreadable; test "$PS" = "open true $BR $H main decivantiq" && break
  i=$((i+1)); test $i -lt 20 || die "$BR is at $H, but pull request $PRN does not show an open draft from $BR at $H into main after a minute: $PS; it stays a draft; send this output to the drafting assistant"; sleep 3; done
$G api -X PATCH repos/$TR/pulls/$PRN -f title="$(head -1 "$Q/pr-title.txt")" -F body=@"$Q/pr-body.md" --jq .number > "$T2/patch.out" || die "$BR is at $H, but the title and body of pull request $PRN were not replaced; it stays a draft; run this command again: it then finds $BR at $H and does not push again; send this output to the drafting assistant"
test "$(cat "$T2/patch.out")" = "$PRN" || die "the update of pull request $PRN answered: $(head -c 200 "$T2/patch.out"); it stays a draft; send this output to the drafting assistant"
echo "UPDATED the title and body of pull request $PRN"
PS=$(prs) || die "cannot read pull request $PRN back; it stays a draft; send this output to the drafting assistant"
test "$PS" = "open true $BR $H main decivantiq" || die "pull request $PRN is not an open draft by decivantiq from $BR at $H into main: $PS; this command marks nothing ready for review; send this output to the drafting assistant"
test "$($G api repos/$TR/pulls/$PRN --jq .title)" = "$(head -1 "$Q/pr-title.txt")" || die "the title of pull request $PRN differs from pr-title.txt; it stays a draft; send this output to the drafting assistant"
$G api repos/$TR/pulls/$PRN --jq .body > "$T2/body.raw" || die "cannot read the body of pull request $PRN; it stays a draft; send this output to the drafting assistant"
perl -0777 -pe "s/\r//g; s/\s+\z//" "$T2/body.raw" > "$E3/body-as-stored.md" && perl -0777 -pe "s/\s+\z//" "$Q/pr-body.md" > "$T2/body.local" || die "cannot compare the body of pull request $PRN with pr-body.md; it stays a draft; send this output to the drafting assistant"
cmp -s "$E3/body-as-stored.md" "$T2/body.local" || die "the body of pull request $PRN differs from pr-body.md; it stays a draft; send this output to the drafting assistant"
CM2=$(cmts) || CM2=unread; if [ "$CM2" = unread ]; then note "cannot read the comments and reviews of pull request $PRN after the update; recorded, not a stop"; elif [ "$CM2" != "$CM1" ]; then note "after the update, pull request $PRN holds: $CM2; recorded, not a stop"; fi
XGB=$(h256 "$E3/body-as-stored.md"); XGB0=$(h256 "$E3/body-before.md"); PRU=$($G api repos/$TR/pulls/$PRN --jq .updated_at) || PRU=unread
{ echo "Pull request $PRN, https://github.com/$TR/pull/$PRN, opened by the delivery command of B16 at $H1; updated by this command, version 3, as decivantiq, after parts 1 and 2 passed; last updated on GitHub $PRU."
  echo "Before: $PS0 (state, draft, head ref, head sha, base, author); title: $(cat "$E3/title-before.txt"); body as GitHub stored it, with carriage returns and trailing whitespace removed, $XGB0."
  echo "Comments and reviews, read in part 3 just before the push step: $CM1."
  echo "Comments and reviews after the update: $CM2."
  echo "Main at the push: $B. $BR at $H: $PUSHED."
  echo "After: $PS. Title: $(head -1 "$Q/pr-title.txt") (pr-title.txt $XPT). Body: pr-body.md $XPB; as GitHub stores it, with carriage returns and trailing whitespace removed, $XGB."; } > "$E3/pr-facts.txt"
cat "$E3/pr-facts.txt"
echo "=== 4. B30 on both certification hosts from fresh clones at $H (B16 item 4, B18, B30); a failure here is recorded and leaves pull request $N a draft"
cp "$T2/h3-b30-run.sh" "$E3/h3-b30-run.sh" || die "cannot copy the B30 run into $E3; pull request $N is pushed and a draft; send this output to the drafting assistant"
NH=$(ps -axo command= | grep -i "[h]ermes" | grep -v -e chrome-devtools-mcp | wc -l | tr -d " "); echo "processes naming $HNM on the MacBook, counts only: $NH"
MOS=$(sw_vers -productVersion 2>/dev/null) && MOB=$(sw_vers -buildVersion 2>/dev/null) || { MOS=unread; MOB=unread; }; echo "the MacBook runs macOS $MOS, build $MOB (Addendum 1 B8)"
echo "--- the MacBook"
{ bash "$E3/h3-b30-run.sh" < /dev/null 2>&1 && echo "run exit status 0" || echo "run exit status $?"; } | tee "$E3/b30-macbook.txt"
echo "--- the Ubuntu PC, over one ssh connection from this MacBook"
echo "ssh asks for the Ubuntu PC password right after you press Enter. The PC closes the connection if no password comes in time, so press Enter only when you are ready to type it."
printf "\a"; if read -r -p "Press Enter when ready: " GO < /dev/tty; then
  { ssh "$UH" "cat > $UF && if test \"\$(sha256sum $UF | cut -c1-64)\" = $XIN; then bash $UF < /dev/null; else echo H3_B30_NOT_STARTED: the copy on the Ubuntu PC is not $XIN; exit 1; fi" < "$E3/h3-b30-run.sh" 2>&1 && echo "run exit status 0" || echo "run exit status $?"; } | tee "$E3/b30-ubuntu.txt"
  grep -qE "^=== H3: the Founder run of DEC-20261201-01 B30 |^H3_B30_NOT_STARTED" "$E3/b30-ubuntu.txt" || echo "H3_B30_NOT_STARTED: the run did not start on the Ubuntu PC (see the ssh message above)" | tee -a "$E3/b30-ubuntu.txt"
else echo "H3_B30_NOT_STARTED: no terminal to read Enter from, so ssh was not called" | tee "$E3/b30-ubuntu.txt"; fi
B30=""; for hn in macbook ubuntu; do O=$E3/b30-$hn.txt; RL5=$(grep -E "^H3_B30_(DONE|NOT_STARTED)" "$O" | tail -1 || true)
  case "$RL5" in "H3_B30_DONE host=$hn head=$H result=PASS") B30="$B30 $hn=PASS";; *) B30="$B30 $hn=NOT_PASSED"; note "B30 on the $hn host did not pass: ${RL5:-no result line}; recorded; pull request $N stays a draft";; esac
  sed -n "/^manifest:\$/,/^manifest_sha256=/p" "$O" | sed -e "1d" -e "\$d" > "$E3/b30-$hn-MANIFEST.sha256"
  XM5=$(sed -n "s/^manifest_sha256=//p" "$O" | tail -1); if [ -n "$XM5" ] && [ "$(h256 "$E3/b30-$hn-MANIFEST.sha256")" = "$XM5" ]; then echo "$hn: manifest $XM5"; else rm -f "$E3/b30-$hn-MANIFEST.sha256"; note "no manifest of the $hn run could be read from its output"; fi
done
{ echo "B30 of DEC-20261201-01 at $H by the Founder delivery command, from fresh clones of GitHub, run h3-b30-run.sh $XIN."
  echo "The MacBook runs macOS $MOS, build $MOB; the Node.js version of each host is on its runtime OK line (Addendum 1 B8)."
  for hn in macbook ubuntu; do O=$E3/b30-$hn.txt; echo; echo "$hn:"; grep -E "^host=|^runtime OK|^fresh clone|^[0-9]{3}-.*command_exit=|^bare bun test summary|^against the builder|^NOTE|^HALT REASON|^processes naming|^manifest_sha256=|^H3_B30_|^run exit status" "$O" | sed "s/^/    /" || true; done
  echo; echo "Result:$B30"; } > "$E3/b30-summary.txt"
cat "$E3/b30-summary.txt"
echo "=== 5. copies of the record, as decivantiq, to $UP on $TB (B16 item 5)"
hz "; pull request $N is pushed and a draft; nothing was copied; B30 has run, so do not run this command again; send this output to the drafting assistant"
P5="pull request $N is pushed and a draft; B30 has run, so do not run this command again; send this output to the drafting assistant"
test "$($G api user --jq .login)" = decivantiq || die "gh login is not decivantiq; nothing was copied; $P5"
U5=$E3/upload; mkdir -p "$U5/breaks" "$U5/b30" || die "cannot make $U5; pull request $N is pushed and a draft; nothing was copied; B30 has run, so do not run this command again; send this output to the drafting assistant"
{ echo "Founder check of H3 before the push, under DEC-20261201-01 B16 item 1 as its Addendum 1 B7 reads it: the session records of $W in the rebuilt governed configuration, of the second session (the record of the first stands as transfer/h3/founder-delivery/record-check.txt, 8e712ba3deff3dcc7780ad1a652c02badef4fa0235784771a4387770c321bb86), under DEC-20261108-03 Addendum 2 B4, as its Addenda 6 B1 and 10 B6 and DEC-20261112-02 B2 and B5 read it, with the count of code from a string of DEC-20261115-02 Addendum 3 B4 over the main record."
  echo; echo "Check: $K, SHA-256 $CX, from transfer commit $KC, over $W. Evidence on the MacBook: $E1, MANIFEST.sha256 $EM1."
  echo; echo "Self-test:"; tail -2 "$E1/selftest.txt" | sed "s/^/    /"
  echo; echo "Check:"; sed "s/^/    /" "$E1/check.txt"
  echo; echo "Records whose starting folder is $W: $NRW; the main record $MAIN, started $MST; stops on the draft: $ND"; sed "s/^/    /" "$T2/recsum"
  echo; echo "Turns: $NTU; the model in every turn: $MD; reasoning effort: $EF"
  echo; echo "Count, b4-count.mjs, SHA-256 $XB4, over a folder that holds only a link to the main record, exit status $B4RC:"; sed "s/^/    /" "$E1/b4.txt"
  echo "B4_OK, with no call through a computed callee"
  echo; echo "Head $H, branch $BR, base $B (first parent $BP); 15 commits, 11 to $H1 as transfer/h3/delivery/commits.txt $XCM and 4 after it as transfer/h3/delivery-2/commits.txt $XCM2; paths $XNS, those changed after $H1 $XNS2; diffs $XCD to $H1 and $XCD2 after it."
  echo "Build log $XBL; packet $XPK; pr-title.txt $XPT; pr-body.md $XPB; final report $XR, the first $XR1; halt report $HR1; logs index $XLI; evidence/SHA256.txt $XE; first-session/ $XFE and $XFL; prompt/SHA256.txt $XPS."
  echo "Notes:${NOTES:- none}"; } > "$U5/record-check.txt"
CPX="cannot gather the copies in $U5; pull request $N is pushed and a draft; nothing was copied; B30 has run, so do not run this command again; send this output to the drafting assistant"
cp "$E3/pr-facts.txt" "$U5/pr-facts.txt" || die "$CPX"
cp "$REC2" "$E2/MANIFEST.sha256" "$E2/logs/install.log" "$U5/breaks/" || die "$CPX"
for LB in $BLS; do mkdir -p "$U5/breaks/$LB" && cp "$E2/logs/$LB/break.diff" "$E2/logs/$LB/waits.log" "$E2/logs/$LB/broken-test.log" "$E2/logs/$LB/restore.txt" "$E2/logs/$LB/restored-test.log" "$U5/breaks/$LB/" || die "$CPX"; done
cp "$E3/b30-summary.txt" "$E3/b30-macbook.txt" "$E3/b30-ubuntu.txt" "$U5/b30/" || die "$CPX"; for hn in macbook ubuntu; do test -f "$E3/b30-$hn-MANIFEST.sha256" && cp "$E3/b30-$hn-MANIFEST.sha256" "$U5/b30/" || true; done
gethash() { BS=$($G api "repos/$TR/contents/$UP/$1?ref=$2" --jq .sha < /dev/null) || { echo unreadable; return 0; }
  $G api "repos/$TR/git/blobs/$BS" --jq .content < /dev/null | perl -MMIME::Base64 -0777 -ne "print decode_base64(\$_)" | shasum -a 256 | cut -c1-64; }
NU5=0; NW5=0
for f in $(cd "$U5" && find . -type f | sed "s|^\./||" | LC_ALL=C sort); do X1=$(h256 "$U5/$f")
  n=$(grep -cE "$KEYRE" "$U5/$f" || true); if [ "$n" != 0 ]; then NW5=$((NW5+1)); note "$f holds $n key-like strings; it was not uploaded; paste nothing of it"; continue; fi
  b=$(echo "$f" | tr "/" "_"); base64 -i "$U5/$f" | tr -d "\n" > "$T2/$b.b64"
  test -s "$T2/$b.b64" || test ! -s "$U5/$f" || die "cannot encode $f after $NU5 files; $P5"
  jq -n --arg m "transfer: H3 Founder delivery, $f" --arg b "$TB" --rawfile c "$T2/$b.b64" "{message:\$m,branch:\$b,content:\$c}" > "$T2/$b.json" || die "cannot build the upload of $f after $NU5 files; $P5"
  c=$($G api -X PUT "repos/$TR/contents/$UP/$f" --input "$T2/$b.json" --jq .commit.sha < /dev/null) || die "the upload of $f failed after $NU5 files; $P5"
  test "$(gethash "$f" "$c")" = "$X1" || die "$UP/$f on GitHub differs, or cannot be read back, after $NU5 files; $P5"
  NU5=$((NU5+1)); echo "$UP/$f $X1 in $c"; sleep 1; done
echo "notes:${NOTES:- none}"
echo "H3 DELIVERED, version 3: part 1 passed (CHECK_OK over $NRW records of $W, the main record and $ND stop(s) on the draft; B4_OK over the main record); the 7 Founder breaks caught; $BR at $H, $PUSHED; draft pull request $N updated, https://github.com/$TR/pull/$N; B30:$B30; $NU5 files on $TB under $UP, $NW5 withheld; paste this whole output to the drafting assistant, and start $HNM again by its launch agent if you stopped it"
' || echo STOPPED
