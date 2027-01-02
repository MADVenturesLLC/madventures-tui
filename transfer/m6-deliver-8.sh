cd ~ && bash -ec '
set -u
die() { echo "STOP: $1"; exit 1; }
h256() { shasum -a 256 "$1" | cut -c1-64; }
echo "=== third M6 correction: the Founder delivery command of M6, version 8, which DEC-20261231-01 Addendum 1 B6 puts in the place of version 7; a clause of DEC-20261228-01, and a clause number given alone, which is one of that act, is as DEC-20261231-01 B4 reads it: 0 before anything; 1 the records of the correction, the configurations, the branch and the deliverables; 2 the Founder breaks; 3 the fast-forward push and the update of the draft pull request; 4 the gates of B17 on both certification hosts; 5 the copies of the record (bash $BASH_VERSION)"
TR=MADVenturesLLC/madventures-tui; G="env -u GH_TOKEN -u GITHUB_TOKEN gh"; TB=claude/awesome-cray-vqrzbt; CRED="credential.helper=!env -u GH_TOKEN -u GITHUB_TOKEN gh auth git-credential"
W=/Users/michaeldaley/builds/m6-c3; W1=/Users/michaeldaley/builds/m6-c1; W2=/Users/michaeldaley/builds/m6-c2; D=$W/tui; P=$W/prompt; Q=$W/pr; EV=$W/evidence; LG=$W/logs; BR=build/3b-m6-r1; PRN=264; CMV=7714518725; CMV1=7757016351; CMV2=8192190471
B=998bf121e7b83aeca6ed9c84618ccc632760dc82; BP=af3099e187e8f87b9e751eade18f8641fd5ffd3c; H0=b22909b96b5a6066769430e40e2486da18884498
C17="4695d61c447ec64e278909dd4ba78fbc5f96649f ec243635dc7bbb28e57114c97e9abaa650f7277a 5834978e82295eb4cb1359abbaab2b3356ef13ff 36010ac6bb46c16fe07f36d31f30945e8c034a88 095abeb95427c3061763b39537314e3935016c03 bb677d16afcd1a54065af43f17c884f17ddbaa0b 1022986a0cd9035b2c7cbcaff5076116770de9cb fb08c6fce2516fd2a96bf9f15b894fcda1d8bfe9 769e86d3b66e3b939f7036d8c00a53c755448957 71576fb428c0d50fb0ca4b024adcc42c7f91331f 427dc509b48679d90eb2062d1aaaedf2e6336359 d57b543058e29d98a19bec1715e9f0746c29bf34 94ff1145f930a4935bda58277c167b487ca45670 cefbef52bdc17b7b10d2292dbf88ae91d7a8922d 461fe63de0db63c2a6fdd3a64475d9afbbea95a8 1da14cd842320e2e1b51ad2c62e41e97720431f5 b22909b96b5a6066769430e40e2486da18884498"
ID="daley40-lab <293512385+daley40-lab@users.noreply.github.com>"; AID=session:codex/3b-m6-c3
BL=docs/verification/phase-3b-m6-correction-3-build-log.md; PS=packages/pty-host/src; TS=$PS/terminal.ts; MA=$PS/main.ts; CO=apps/madbridge/src/tui/live/composition.ts; SC=apps/madbridge/src/commands/start.ts; NT1=packages/pty-host/test/child-streams.test.ts; NT2=test/phase3b/m6-correction-3.test.ts
HELPERS="test/phase3a/fixture-adapters.ts test/phase3b/stand-in.ts test/phase3b/end-stand-in.ts test/phase3b/m4-stand-in.ts test/phase3b/transport-stand-in.ts test/phase3b/unbridged-stand-in.ts test/phase3b/scenarios.ts test/phase3b/m2-offline.ts test/phase3b/transport.ts"
XTESTS="packages/pty-host/test/main-guard.test.ts test/phase3b/pty-input-echo.test.ts test/phase3a/environment-equality.test.ts test/phase3b/dispatch.test.ts test/phase3a/harness-lifecycle.test.ts"
HS=test/phase3a/harness-separation.test.ts; BT=packages/supervisor/src/build.ts; XBT=210ba11211e152c6de15ba6210e3a39a464e1e2166072fa6f697de18b989854f; XLK=a4456b4e2133404912b477ccf0196e4cfa41aed132f117d5ef85d4a25ce99830
FR=$Q/m6-c3-report.md; ACTN=DEC-20261231-01-m6-correction-3.md; ACTP=docs/decisions/$ACTN; ACTT=transfer/$ACTN; BPF=builder-prompt-m6-c3-codex-macbook.md
CH=/Users/michaeldaley/.codex-governed; CF1=$CH/config.toml; XCF1=7c3b7e2a863ec3b423de16251a00d7d41a81bdfa56e1bb56ef88e2ae86ec3a78
L1=/Users/michaeldaley/builds/codex-governed; LX1=2b2735adbe0716568bcd346281113b3a3043da6c9f6f9cac03405f18d35f7c19; G1=/Users/michaeldaley/builds/codex-governed-0.167.0
JX1=e14fc83739c13c1074b12bd1acce4010c893c7f6fbfc1593b4a31d74cabb57af; NX1=030316ecfbb41f4e7946e584b0063ef333b7a36cd312ba349f2f6869e39b62cc
CH2=/Users/michaeldaley/.codex-governed-2; CS2=$CH2/sessions; CF2=$CH2/config.toml; XCF2=2066eed52bc2d2269050633e2768117fb2f2b98515fd18badb65e6f07139d1cc
PRB=rollout-2026-12-14T16-05-38-01a27660-185d-78e2-a735-5294bb799589.jsonl; XPRB=47206d80e6dd2eb4246ab659a67087f23a31a78096d9e4e1ba8097616839a138
RF1=rollout-2026-12-15T00-18-01-01a27822-e1c8-7f21-80a7-4c2ee1b2948a.jsonl; XRF1=2a1ea906587c6bf3a1fe54c2a2ae6de6e652c66813190ca24237437c92178408; RF2=rollout-2026-12-15T10-27-49-01a27a51-290f-7a83-a06d-e249bf1fa0a9.jsonl; TRF2=2026-12-15T15:27:49.027Z
RF3=rollout-2026-12-28T17-18-58-01a2bebc-40cb-7050-a170-73ea91da2d14.jsonl; TRF3=2026-12-28T22:18:58.127Z
L2=/Users/michaeldaley/builds/codex-governed-2; LX2=409e6f9021cc05cf123157eb569ad4257d38dd945b665b12968f6ccd9a4cd75b; G2=/Users/michaeldaley/builds/codex-governed-0.177.4
JX2=f9b71b1aa583ce0044f5b064997068db96696706e1922eff0dd071e25d9e6004; NX2=6d04966587a2a8e4673cb93d1e2ea42c750b272b30abfa03c69e70a32012dd53; NS2=287628112
RB=/Users/michaeldaley/.bun/bin/bun; RX=35d20dd0263e5c950194434b925454fdfa9ba6e4467da960410fa05b08a7a5b5; RV=1.4.2
TSD=$D/node_modules/typescript; XTS=3ae902c92cc44dace175c0e69e13a4b0899f6983c6121d76b9ab8dd5795e7675
K=record-check-2-slice.mjs; XK=b2366a292b34ac789895e41b673ef7f42005d0c5dab08306b600f8b11964c8d3; XB4=2dcff5987b35e4a1e7c60e1b9229f32f7ebca58376ea0af0d39ba2b6ef647689; XMK=99baaf481ec7132d048c2cb186517da5a1217352a7dca6c371fa73676c08a4ff; XIN=f48318b87ad5ad9c54c34339dda75389abbe6885c2dcc0e83731b51138286837
FL="--cli-version 0.177.4 --codex-home $CH2 --model gpt-6.3-astra --config-sha256 $XCF2"
UH=michaeldaley@michaeldaley-z890-pro-rs-wifi-white; UF=m6c3-b17-run.sh
NOPUSH="nothing was pushed; send this output to the drafting assistant"
export GIT_CONFIG_GLOBAL=/dev/null GIT_CONFIG_NOSYSTEM=1 GIT_OPTIONAL_LOCKS=0
KEYRE="sk-(cp|ant)-[A-Za-z0-9_-]{12,}|gh[pousr]_[A-Za-z0-9]{20,}|github_pat_[A-Za-z0-9_]{20,}|AKIA[0-9A-Z]{16}|xox[abposr]-[A-Za-z0-9-]{10,}|npm_[A-Za-z0-9]{36}|BEGIN [A-Z ]*PRIVATE KEY|(^|[^A-Za-z0-9])sk-[A-Za-z0-9_-]{20,}"
UUIDRE="[0-9A-Fa-f]{8}-[0-9A-Fa-f]{4}-[0-9A-Fa-f]{4}-[0-9A-Fa-f]{4}-[0-9A-Fa-f]{12}"
SIXRE="read_mcp_resource|list_mcp_resource_templates|list_mcp_resources|view_image|codex_tui|spawn_agent"
CFGRE="/Users/michaeldaley/\.(claude|secrets|ssh|config|her""mes|madmik3|codex)"
HNM="her"; HNM="${HNM}mes"
test -z "${CLAUDECODE:-}${CODEX_SANDBOX:-}${CODEX_SANDBOX_NETWORK_DISABLED:-}${CODEX_THREAD_ID:-}" || die "run this in a plain terminal, not inside an agent session"
test "$(uname -sm)" = "Darwin arm64" || die "run this on the MacBook"
for t in jq git perl shasum base64 ssh caffeinate diff comm pgrep; do command -v $t >/dev/null || die "$t not found"; done
T2=$(mktemp -d); trap "rm -rf \"$T2\"" EXIT
caffeinate -i -w $$ >/dev/null 2>&1 &
NOTES=""; note() { NOTES="$NOTES
NOTE: $1"; echo "NOTE: $1"; }
long() { perl -CSD -lne "print if length > 72" "$1" | wc -l | tr -d " "; }
hz() { NH=$(ps -axo command= | grep -i "[h]ermes" | grep -v -e chrome-devtools-mcp | wc -l | tr -d " ")
  echo "processes naming $HNM, counts only: $NH"; test "$NH" = 0 || die "stop $HNM first, by its launch agent, or, if its launch agent is not loaded, quit its app, so that no process names it: $NH processes name it (this command uses the decivantiq login; DEC-20261228-01 B8; DEC-20261129-01 B14; DEC-20261201-01 Addendum 1 B9)$1"; }
lw() { i=0; while :; do i=$((i+1)); u=$(LC_ALL=C uptime); echo "$(date -u +%H:%M:%S) $u" >> "$1"
    l1=$(echo "$u" | sed "s/.*load average[s]*: //" | awk "{print \$1}" | tr -d ",")
    if awk -v l="$l1" "BEGIN{exit !(l+0 < 2.0)}"; then echo "released at reading $i, one-minute load $l1" >> "$1"; tail -1 "$1"; return 0; fi
    if [ $i -ge 41 ]; then echo "no reading below 2.0 in 20 minutes" >> "$1"; tail -1 "$1"; return 1; fi
    echo "reading $i: one-minute load $l1, waiting 30 seconds"; sleep 30; done; }
st() { awk -v s="($1) $2" "index(\$0, s) == 1 && (length(\$0) == length(s) || substr(\$0, length(s) + 1, 2) == \" [\")" "$3" | wc -l | tr -d " "; }
blk() { awk -v s="(fail) $1" "/^\\((pass|fail|skip|todo)\\) /{ if (index(\$0, s) == 1 && (length(\$0) == length(s) || substr(\$0, length(s) + 1, 2) == \" [\")) printf \"%s\", b; b = \"\"; next } { b = b \$0 \"\\n\" }" "$2"; }
res() { grep -E "^\((pass|fail|skip|todo)\) " "$1" | sed -E "s/ \[[0-9.]+m?s\]\$//" || true; }
rbr() { $G api "repos/$TR/git/ref/heads/$BR" --jq .object.sha; }
prl() { $G api "repos/$TR/pulls?head=MADVenturesLLC:$BR&state=all" --jq "[.[].number|tostring]|join(\" \")"; }
prs() { $G api repos/$TR/pulls/$PRN --jq "[.state,(.draft|tostring),.head.ref,.head.sha,.base.ref,.user.login]|join(\" \")"; }
ids() { $G api "$1?per_page=100" --jq "[.[].id|tostring]|join(\" \")"; }
cmts() { a=$(ids repos/$TR/issues/$PRN/comments) && b=$(ids repos/$TR/pulls/$PRN/reviews) && c=$(ids repos/$TR/pulls/$PRN/comments) && echo "comments $a; reviews $b; review comments $c"; }
raw() { $G api "repos/$TR/contents/$1?ref=$2" -H "Accept: application/vnd.github.raw"; }
fl() { git diff-tree --no-commit-id --name-only -r "$1" | tr "\n" " "; }
who() { for x in $CN; do if [ -n "$(git diff-tree --no-commit-id --name-only -r $x -- "$@")" ]; then printf "%s " $x; fi; done; }
one() { git diff -U0 $1 $2 -- $3 | grep -E "^(@@|[-+])" | grep -vE "^(--- a/|\+\+\+ b/)" > "$T2/one" || true
  test "$(grep -c "" "$T2/one")" = 3 && test "$(sed -n 1p "$T2/one" | cut -d" " -f1-4)" = "@@ -$4 +$4 @@" && test "$(sed -n 2p "$T2/one" | cut -c1)" = "-" && test "$(sed -n 3p "$T2/one" | cut -c1)" = "+"; }
# The hunks of a file between the starting head and the head, each as "start count" of the starting head, must lie
# within the line ranges given ("a-b c-d"); an insertion after line a lies within a range that holds a or a+1.
inr() { git diff -U0 $H0 $H -- "$1" | sed -n "s/^@@ -\([0-9][0-9]*\)\(,\([0-9][0-9]*\)\)\{0,1\} .*/\1 \3/p" > "$T2/hunks"; test -s "$T2/hunks" || return 1
  awk -v r="$2" "BEGIN { n = split(r, R, \" \") } { a = \$1 + 0; c = (\$2 == \"\") ? 1 : \$2 + 0; ok = 0; for (i = 1; i <= n; i++) { split(R[i], x, \"-\"); if (c == 0) { if (a + 1 >= x[1] + 0 && a <= x[2] + 0) ok = 1 } else if (a >= x[1] + 0 && a + c - 1 <= x[2] + 0) ok = 1 } if (!ok) { print \"    a hunk at line \" a \", \" c \" line(s), outside \" r; bad = 1 } } END { exit bad }" "$T2/hunks"; }
STAMP=$(date -u +%Y%m%dT%H%M%SZ); UP=transfer/m6/founder-delivery-8/run-$STAMP; E1=/Users/michaeldaley/builds/m6-c3-record-check/check-$STAMP; E2=/Users/michaeldaley/builds/m6-c3-founder-breaks/run-$STAMP; E3=/Users/michaeldaley/builds/m6-c3-delivery/run-$STAMP
for e in "$E1" "$E2" "$E3"; do test ! -e "$e" || die "ALREADY EXISTS: $e"; done
echo "=== 0. the scripts and texts this command writes, the builder session closed, $HNM stopped, the act at main, and GitHub before any change"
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
cat > "$T2/governed-config-2.toml" <<"GOVERNED_CONFIG_2_TOML_9b3a"
# The second governed configuration, for the governed Codex 0.177.4 build installed side by side with the
# 0.167.0 build. It keeps every setting of the 0.167.0 governed configuration, fixes the model, stores the
# sign-in in this folder alone, and turns off ten more features. No MCP server and no plugin is defined here.
model = "gpt-6.3-astra"
web_search = "disabled"
forced_login_method = "chatgpt"
approvals_reviewer = "user"
cli_auth_credentials_store = "file"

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
bedrock_setup_wizard = false
gateway_setup_wizard = false
gcp_setup_wizard = false
tui_workspace = false
defer_async_user_messaging = false
defer_goal_tools = false
hide_model_catalog_in_context = false
model_catalog_lookup = false
pets = false
pets_creation = false

[tui]
screen_reader_detection_done = true
GOVERNED_CONFIG_2_TOML_9b3a
cat > "$T2/$UF" <<"M6C3_B17_RUN_SH_5d2e"
set -uo pipefail
H=${1:-}
echo "=== third M6 correction: the Founder run of DEC-20261228-01 B17, as DEC-20261231-01 B4 reads it, on a certification host at $H, the head of build/3b-m6-r1 that the correction delivers: the frozen install, bunx tsc --noEmit and bare bun test, as B17 requires; nothing here runs start (B13) (bash $BASH_VERSION)"
stop() { echo "M6C3_B17_NOT_STARTED: $1"; exit 1; }
case "$H" in *[!0-9a-f]*|"") stop "the head given is not a commit SHA";; esac; test ${#H} = 40 || stop "the head given is not 40 hexadecimal digits"
H0=b22909b96b5a6066769430e40e2486da18884498; BASE=998bf121e7b83aeca6ed9c84618ccc632760dc82; BR=build/3b-m6-r1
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
D=$HOME/builds/m6c3-b17-$HOST-$(echo $H | cut -c1-7); R=$D/repo; L=$D/logs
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
git merge-base --is-ancestor $H0 $H || stop "the starting head $H0 is not an ancestor of $H"
NC=$(git rev-list --count $H0..$H); test "$(git rev-list --count $BASE..$H0)" = 17 && test "$NC" -ge 4 || stop "$H is not at least 4 commits on the starting head $H0, itself 17 commits on the base $BASE"
test "$(git rev-list --merges $BASE..$H | wc -l | tr -d " ")" = 0 || stop "a merge commit between the base and $H"
test -z "$(git status --porcelain)" || stop "fresh clone not clean"
DT=$(git diff --name-status --diff-filter=DR $H0 $H -- "*.test.ts" "*.test.tsx" "*.test.js" "*.test.mjs" | wc -l | tr -d " ")
echo "fresh clone at $R detached at $H on $BR, $NC commits on the starting head $H0, no merge; test files of the starting head deleted or renamed: $DT"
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
  if [ $BAD = 0 ]; then echo "M6C3_B17_DONE host=$HOST head=$H result=PASS"; else echo "M6C3_B17_DONE host=$HOST head=$H result=HALT reasons:$REASONS"; fi
  exit 0
}
test "$DT" = 0 || bad "a test file of the starting head is deleted or renamed at $H"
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
test "${P:-0}" -ge 2279 2>/dev/null || bad "bare bun test: pass count ${P:-missing} is below the floor 2279 (B17)"
test "${T:-0}" -ge 2279 2>/dev/null || bad "bare bun test: ran ${T:-missing} tests, below the floor 2279 (B17)"
test "${FI:-0}" -ge 206 2>/dev/null || bad "bare bun test: ran across ${FI:-missing} files, below the floor 206 (B17)"
echo "against the floor of B17, the count at the starting head on both hosts (2279 pass, 0 fail, across 206 files): ${T:-missing} tests, ${P:-missing} pass, across ${FI:-missing} files; the baseline of the builder at the starting head is in its build log"
test -z "$SKIPL" || bad "bare bun test: skipped or todo tests: $(printf "%s" "$SKIPL" | tr -s " " | tr "\n" " ")"
finish
M6C3_B17_RUN_SH_5d2e
test "$(h256 "$T2/b4-count.mjs")" = "$XB4" && test "$(h256 "$T2/m6-cfg-mask.pl")" = "$XMK" && test "$(h256 "$T2/governed-config-2.toml")" = "$XCF2" && test "$(h256 "$T2/$UF")" = "$XIN" || die "a script or text this command writes is not the signed text: b4-count.mjs $XB4, m6-cfg-mask.pl $XMK, the second governed configuration of DEC-20261213-01 B2 $XCF2, $UF $XIN"
echo "b4-count.mjs $XB4; m6-cfg-mask.pl $XMK; the text of DEC-20261213-01 B2, $XCF2; $UF $XIN"
hz ""
test -x /usr/sbin/lsof || die "lsof not found at /usr/sbin/lsof"
BUSY=""; for p in $(/usr/sbin/lsof -a -d cwd -u "$(id -u)" -Fpn 2>/dev/null | awk -v a="$W" "/^p/{p=substr(\$0,2)} /^n/{d=substr(\$0,2); if (d==a || index(d, a \"/\")==1) print p}"); do c=$(ps -o ucomm= -p "$p" 2>/dev/null | tr -d " "); case "$c" in ""|zsh|-zsh|bash|-bash|sh|-sh|fish|-fish|login) ;; *) BUSY="$BUSY $c";; esac; done
test -z "$BUSY" || die "programs still work in $W:$BUSY; quit the Codex session (/quit) first"
P2="codex-governed-"; P2="/Users/michaeldaley/builds/$P2""0.177.4/node_modules/@openai/codex(-darwin-arm64/vendor/|/bin/codex[.]js)"; P1="codex-governed-"; P1="/Users/michaeldaley/builds/$P1""0.167.0/"
NX=$(pgrep -f "$P2" | wc -l | tr -d " "); NX0=$(pgrep -f "$P1" | wc -l | tr -d " "); ND=$(pgrep -f "$CH2/packages/" | wc -l | tr -d " "); ND0=$(pgrep -f "$CH/packages/" | wc -l | tr -d " ")
NPF=0; for f in "$CH"/app-server-daemon/*.pid "$CH2"/app-server-daemon/*.pid; do [ -f "$f" ] || continue; pid=$(grep -oE "[0-9]+" "$f" | head -1 || true); if [ -n "$pid" ] && kill -0 "$pid" 2>/dev/null; then NPF=$((NPF+1)); fi; done
test "$NX$NX0$ND$ND0$NPF" = 00000 || die "a process of either governed build, or a background server or updater of either configuration folder, runs (counts: second build $NX, first build $NX0, under $CH2/packages $ND, under $CH/packages $ND0, live pid files $NPF); quit the builder session first"
echo "no program works in $W; no process of either governed build and no background server or updater of either configuration folder runs"
test -f "$FR" && test ! -L "$FR" || die "the final report $FR is missing or is a link"
NHD=$(grep -cxE "Head: [0-9a-f]{40}" "$FR" || true); test "$NHD" = 1 || die "the final report $FR holds $NHD lines of the form Head: SHA, not one; this command takes the head from that line (DEC-20261228-01 B9)"
H=$(grep -xE "Head: [0-9a-f]{40}" "$FR" | cut -c7-); test "$H" != "$H0" || die "the head the final report names is the starting head $H0"
echo "the head of the correction, from the final report $FR, $(h256 "$FR"): $H"
test "$($G api user --jq .login)" = decivantiq || die "gh login is not decivantiq"
raw "transfer/$K" "$TB" > "$T2/$K" || die "cannot read transfer/$K on $TB"; test "$(h256 "$T2/$K")" = "$XK" || die "transfer/$K on $TB is not version 4 of the record check, of DEC-20261231-01 A8, $XK"
echo "version 4 of the record check, DEC-20261231-01 A8, used unchanged, transfer/$K on $TB: $XK, the signed text"
M=$($G api repos/$TR/commits/main --jq .sha) || die "cannot read main on GitHub"
MS=$($G api "repos/$TR/compare/$B...$M" --jq .status) || die "cannot compare main with the base $B"; case "$MS" in ahead|identical) ;; *) die "main $M does not hold the base $B (compare: $MS)";; esac
raw "$ACTP" "$M" > "$T2/act-main.md" || die "cannot read $ACTP at main $M"; raw "$ACTT" "$TB" > "$T2/act-transfer.md" || die "cannot read $ACTT on $TB"
cmp -s "$T2/act-main.md" "$T2/act-transfer.md" || die "$ACTP at main is not byte-equal to $ACTT on $TB"
grep -q "^Actor-Id: founder\$" "$T2/act-main.md" && ! grep -q -e "DRAFT FOR SIGNATURE" -e "^Not signed" "$T2/act-main.md" || die "$ACTP at main is not signed or still reads as a draft"
ADDN=transfer/DEC-20261231-01-addendum-1-halt-1.md; XAD=fb417cc9a4e0b8ff4322c7c66206bdd1e64921d214165a744fb930a4d2ba4a5b
raw "$ADDN" "$TB" > "$T2/addendum-1.md" || die "cannot read $ADDN on $TB"; test "$(h256 "$T2/addendum-1.md")" = "$XAD" || die "$ADDN on $TB is not DEC-20261231-01 Addendum 1, $XAD"
echo "DEC-20261231-01 Addendum 1, your ruling on halt 1, $ADDN on $TB: $XAD, the signed text"
XACT=$(h256 "$T2/act-main.md"); echo "main $M holds the base $B; $ACTP at main equals its copy on $TB: SHA-256 $XACT; compare it with the act you signed"
RH0=$(rbr) || die "cannot read $BR on GitHub; $NOPUSH"
case "$RH0" in "$H0") ;; "$H") note "$BR is already at $H on GitHub, pushed by an earlier run of this command; this run checks again, does not push, and goes on";; *) die "$BR on GitHub is at $RH0, neither the starting head $H0 nor the head $H; $NOPUSH";; esac
NP0=$(prl) || die "cannot read the pull requests from $BR"; test "$NP0" = "$PRN" || die "the pull requests from $BR are \"$NP0\", not $PRN alone; $NOPUSH"
PS0=$(prs) || die "cannot read pull request $PRN"; test "$PS0" = "open true $BR $RH0 main decivantiq" || die "pull request $PRN is not an open draft by decivantiq from $BR at $RH0 into main: $PS0; $NOPUSH"
AM=$($G api repos/$TR/pulls/$PRN --jq ".auto_merge==null") || die "cannot read the auto-merge setting of pull request $PRN"; test "$AM" = true || die "auto-merge is set on pull request $PRN; $NOPUSH"
CM0=$(cmts) || die "cannot read the comments, reviews and review comments of pull request $PRN"
for v in $CMV $CMV1 $CMV2; do echo "$CM0" | grep -qw "$v" || die "the comments of pull request $PRN do not include $v, one of the three verdicts of DEC-20261231-01 A2: $CM0; $NOPUSH"; done
EX=$($G api --silent "repos/$TR/contents/$UP?ref=$TB" 2>&1) && die "$UP already exists on $TB; send this output to the drafting assistant"
case "$EX" in *"Not Found"*) ;; *) die "cannot confirm that $UP is absent: $EX";; esac
echo "gh login decivantiq; $BR on GitHub at $RH0; pull request $PRN, an open draft by decivantiq at that head into main with no auto-merge, the only pull request from it; $CM0; $UP is absent on $TB"
echo "=== 1a. the branch and its commits (DEC-20261231-01 B4 and B9)"
cd "$D"
test "$(git rev-parse HEAD)" = "$H" || die "HEAD of the clone is not $H, the head of the final report"
test "$(git branch --show-current)" = "$BR" || die "the clone is not on $BR"
ST=$(git status --porcelain --untracked-files=all) || die "cannot read the status of the clone"; test -z "$ST" || die "the working tree has changed or new paths (names not printed)"
SL=$(git stash list) || die "cannot read the stash list"; test -z "$SL" || die "a stash exists"
test "$(git rev-parse "$B^1")" = "$BP" || die "the first parent of the base $B is not $BP"
test "$(git rev-list --reverse $B..$H0 | tr "\n" " ")" = "$C17 " || die "the seventeen commits on $B are not those of DEC-20261231-01 A2, ending at $H0"
git merge-base --is-ancestor $H0 $H || die "$H does not descend from the starting head $H0, so the push would not be a fast-forward"
test "$(git rev-list --merges $B..$H | wc -l | tr -d " ")" = 0 || die "a merge commit"
CN=$(git rev-list --reverse $H0..$H | tr "\n" " " | sed "s/ \$//"); NC=$(echo $CN | wc -w | tr -d " ")
test "$NC" -ge 4 || die "the correction holds $NC commits, fewer than four: the opening of the build log, the pipes, the printed cause and the closing of the build log (DEC-20261231-01 B9)"
LOGONLY=""; for c in $CN; do if [ "$(fl $c)" = "$BL " ]; then LOGONLY="$LOGONLY $c"; fi; done
for c in $CN; do
  test "$(git rev-parse "$c^@" | wc -l | tr -d " ")" = 1 || die "commit $c does not have exactly one parent"
  test "$(git log -1 --format="%an <%ae>|%cn <%ce>" $c)" = "$ID|$ID" || die "commit $c is not authored and committed by $ID"
  git log -1 --format=%B $c > "$T2/msg"
  test "$(git interpret-trailers --parse < "$T2/msg")" = "$(printf "Role-Id: builder\nActor-Id: $AID\nExecution-Surface: codex")" || die "commit $c does not end with exactly the three trailers of $AID"
  test "$(awk "BEGIN{RS=\"\"} {p=\$0} END{print p}" "$T2/msg")" = "$(printf "Role-Id: builder\nActor-Id: $AID\nExecution-Surface: codex")" || die "the last paragraph of commit $c is not the three trailers alone"
  test "$(grep -ci "^co-authored-by:" "$T2/msg" || true)" = 0 || die "commit $c has a Co-authored-by line"
  test "$(long "$T2/msg")" = 0 || die "commit $c has a message line longer than 72 characters"
done
test "$(git log --format=%B $H0..$H | grep -cE "$KEYRE|$SIXRE" || true)" = 0 || die "a commit message of the correction holds a key-like string or one of the six names; paste nothing, tell the drafting assistant"
git --no-pager log --reverse --format="%H %s" $H0..$H
F1=$(echo $CN | cut -d" " -f1); F2=$(echo $CN | cut -d" " -f2); FN=$(echo $CN | cut -d" " -f$NC)
for c in $(who $BL); do test "$(fl $c)" = "$BL " || die "commit $c changes the build log and other paths: the build log is changed only by commits that change nothing else (B12)"; done
case " $LOGONLY " in *" $F1 "*) ;; *) die "the first commit of the correction, $F1, is not the build log alone (B12)";; esac
case " $LOGONLY " in *" $FN "*) ;; *) die "the last commit of the correction, $FN, is not the build log alone (B12)";; esac
for f in $TS $MA $NT1; do echo " $(fl $F2)" | grep -qF " $f " || die "the second commit of the correction, $F2, does not change $f: it holds the pipes with their tests (DEC-20261231-01 B9)"; done
test "$(echo $(who $PS $HELPERS $XTESTS $NT1 $NT2) | cut -d" " -f1)" = "$F2" || die "a commit before the second changes the PTY host, a test or a helper (DEC-20261231-01 B9)"
test -z "$(git diff-tree --no-commit-id --name-only -r $F2 -- $CO $SC)" || die "the second commit of the correction, $F2, changes $CO or $SC, which come in a later commit of their own (DEC-20261231-01 B9)"
FC=$(echo $(who $CO $SC) | cut -d" " -f1); test -n "$FC" || die "no commit of the correction changes $CO or $SC: the printed cause is missing (DEC-20261231-01 B9)"
for f in $CO $SC; do echo " $(fl $FC)" | grep -qF " $f " || die "commit $FC, the first that changes the printed cause, does not change $f (DEC-20261231-01 B9 and B12)"; done
test -z "$(git diff-tree --no-commit-id --name-only -r $FC -- $PS)" || die "commit $FC changes the printed cause and the PTY host together (DEC-20261231-01 B9)"
test -z "$(who $BT)" || die "a commit of the correction changes $BT (DEC-20261231-01 B12 item 4 and B15)"
for c in $CN; do test -n "$(fl $c)" || die "commit $c changes no file"; done
NLO=$(echo $LOGONLY | wc -w | tr -d " ")
NFX=$((NC - NLO - 2))
echo "$NC commits on $H0, one parent each, by $ID, each ending with the three trailers of $AID, no line over 72 characters; $NLO the build log alone, the first and the last among them, and no other commit touches the build log; the second, $F2, holds the pipes and $FC the printed cause; $NFX further correction commit(s) of those two files; none changes $BT"
echo "=== 1b. the paths (DEC-20261231-01 B10, B12, B14 and B15)"
git diff --no-renames --name-status $H0 $H | tr "\t" " " | LC_ALL=C sort > "$T2/ns"
test -z "$(git diff --name-only -M --diff-filter=DRCT $H0 $H)" && test "$(grep -cvE "^[AM] " "$T2/ns" || true)" = 0 || die "a path is deleted, renamed, copied, changes type or has another status"
OUT=""; while read -r k p; do case "$k" in A) case " $BL $NT1 $NT2 " in *" $p "*) ;; *) OUT="$OUT $k:$p";; esac;; M) case " $TS $MA $CO $SC $HELPERS $XTESTS " in *" $p "*) ;; *) OUT="$OUT $k:$p";; esac;; esac; done < "$T2/ns"
test -z "$OUT" || { sed "s/^/    /" "$T2/ns"; die "paths outside DEC-20261231-01 B15 change:$OUT"; }
for p in "A $BL" "A $NT1" "A $NT2" "M $TS" "M $MA" "M $CO" "M $SC"; do grep -qxF "$p" "$T2/ns" || die "$p is missing from the paths of the correction (DEC-20261231-01 B15)"; done
rng() { if grep -qxF "M $1" "$T2/ns"; then inr "$1" "$2" || die "the diff of $1 has a hunk outside lines $2 of the starting head (DEC-20261231-01 B15, and for main.ts its Addendum 1 B1)"; else note "$1 does not change, though DEC-20261231-01 B15 names it; recorded, not a stop"; fi; }
rng packages/pty-host/src/main.ts "133-140 251-259 436-458 479-487 709-724"
rng packages/pty-host/test/main-guard.test.ts "309-309 335-335"
rng test/phase3b/pty-input-echo.test.ts "41-41 47-47"
rng test/phase3a/environment-equality.test.ts "18-18"
rng test/phase3b/dispatch.test.ts "14-14"
rng test/phase3a/harness-lifecycle.test.ts "25-26 83-96 183-190"
for p in $HELPERS; do grep -qxF "M $p" "$T2/ns" || note "$p does not change, though DEC-20261231-01 B15 names it; recorded, not a stop"; done
NTA=0; for f in $NT1 $NT2; do n=$(git show $H:$f | grep -cE "^[[:space:]]*(test|it)[(]" || true); NTA=$((NTA + n)); done
test "$NTA" -ge 13 || note "the two new test files hold $NTA line(s) that begin a test, fewer than thirteen; DEC-20261231-01 B14 has twelve rows and its Addendum 1 B3 two more; read the diff below; recorded, not a stop"
test "$(git show $H:$BT | shasum -a 256 | cut -c1-64)" = "$XBT" && test -z "$(git diff --name-only $H0 $H -- $BT $HS)" || die "$BT or $HS changed, or $BT at the head is not $XBT, the SHA-256 that $HS pins"
test "$(git show $H:bun.lock | shasum -a 256 | cut -c1-64)" = "$XLK" || die "bun.lock at the head is not $XLK"
test "$(git diff $H0 $H | grep -cE "^\+.*\.(skip|only|todo)\(" || true)" = 0 || die "an added or changed line holds a skip, only or todo"
test "$(git diff --check $H0 $H | wc -l | tr -d " ")" = 0 || die "git diff --check is not clean"
git -c core.abbrev=7 diff $H0 $H > "$T2/code.diff"; XCD=$(h256 "$T2/code.diff")
git --no-pager diff --stat $H0 $H | tail -1
echo "the paths of the correction, $(h256 "$T2/ns"): $(grep -c "^M " "$T2/ns") modified and $(grep -c "^A " "$T2/ns") added, none deleted or renamed; the new test files hold $NTA line(s) that begin a test; $BT and $HS unchanged; bun.lock $XLK; the diff $XCD"
echo "--- the diff of the four production files, for you to read (DEC-20261231-01 B10 and B12; its Addendum 1 B1 and B2):"; git --no-pager -c core.abbrev=7 diff $H0 $H -- $TS $MA $CO $SC
echo "--- the diff of the existing tests and helpers, for you to read (DEC-20261231-01 B15 items 4 and 5):"; git --no-pager -c core.abbrev=7 diff $H0 $H -- $HELPERS $XTESTS
echo "--- the new tests, for you to read (DEC-20261231-01 B14; its Addendum 1 B3):"; git --no-pager -c core.abbrev=7 diff $H0 $H -- $NT1 $NT2
echo "=== 1c. the deliverables (DEC-20261228-01 B16; the final report and the files of the pull request)"
lsa() { LC_ALL=C ls -A "$1" | grep -vx -e .DS_Store || true; }; for d in "$Q" "$P" "$LG"; do test -d "$d" && test ! -L "$d" || die "$d is not a folder"; test ! -e "$d/.DS_Store" || note "$d holds a .DS_Store (a Finder file); the listings below leave it out"; done
for f in $(lsa "$Q"); do case "$f" in m6-c3-report.md|pr-title.txt|pr-body.md|declined-breaks.txt|breaks) ;; m6-c3-halt-[0-9]*-report.md) ;; *) die "pr/ holds $f, which is not a file of the final report, a halt report, the pull request or the declined breaks";; esac; done
for f in pr-title.txt pr-body.md declined-breaks.txt; do test -f "$Q/$f" && test ! -L "$Q/$f" || die "pr/$f is missing or is not a plain file"; done
XPT=$(h256 "$Q/pr-title.txt"); XPB=$(h256 "$Q/pr-body.md"); XR=$(h256 "$FR")
test "$(grep -c "" "$Q/pr-title.txt")" = 1 && test "$(long "$Q/pr-title.txt")" = 0 || die "pr-title.txt is not one line of 72 characters or fewer"
test "$(grep -c "[][]" "$Q/pr-title.txt" || true)" = 0 || die "pr-title.txt holds a square bracket"
TH=$(grep -cxE "[[:blank:]]*---[[:blank:]]*" "$Q/pr-body.md" "$Q/pr-title.txt" | cut -d: -f2 | tr "\n" " "); test "$TH" = "0 0 " || die "pr-body.md or pr-title.txt has a bare three-hyphen line: $TH"
grep -qF "$H" "$Q/pr-body.md" || note "pr-body.md does not name the head $H"
git show $H:$BL > "$T2/build-log.md"; XBL=$(h256 "$T2/build-log.md")
grep -qF "$XAD" "$T2/build-log.md" || note "the build log does not name DEC-20261231-01 Addendum 1 by its SHA-256 $XAD, as its B5 requires; recorded, not a stop"
NHR=0; for f in $(lsa "$Q" | grep -E "^m6-c3-halt-[0-9]+-report\.md\$" || true); do NHR=$((NHR+1)); echo "halt report $f: $(h256 "$Q/$f")"; done
test "$(lsa "$P" | grep -cx "$BPF")" = 1 && test "$(lsa "$P" | grep -cx SHA256.txt)" = 1 && test "$(lsa "$P" | grep -cx "$ACTN")" = 1 || die "prompt/ does not hold $BPF, $ACTN and SHA256.txt"
(cd "$P" && shasum -a 256 -c --status SHA256.txt) && test "$(grep -c "" "$P/SHA256.txt")" = "$(lsa "$P" | grep -cvx SHA256.txt)" || die "prompt/SHA256.txt does not name and pass every file of prompt/"
cmp -s "$P/$ACTN" "$T2/act-main.md" || die "the act in prompt/ is not the act at main"
XBP=$(h256 "$P/$BPF"); XPS=$(h256 "$P/SHA256.txt")
NEV=0; if [ -e "$EV" ]; then NEV=$(lsa "$EV" | grep -c "" || true); fi; test "$NEV" = 0 || note "evidence/ holds $NEV entries; the correction adds no evidence packet (B16); recorded, not a stop"
test "$(lsa "$LG" | grep -cvE "^[0-9]{3}-[A-Za-z0-9._-]+\.log$" || true)" = 0 || die "logs/ holds an entry not named as a log"
NLG=$(lsa "$LG" | grep -c "" || true); test "$NLG" -ge 1 || die "logs/ is empty"
test "$(lsa "$LG" | cut -c1-3 | LC_ALL=C sort | uniq -d | grep -c "" || true)" = 0 || die "two logs of logs/ share a number"
( cd "$LG" && for f in *; do test -f "$f" || continue; echo "$(shasum -a 256 "$f" | cut -c1-64)  $(wc -c < "$f" | tr -d " ")  $f"; done ) > "$T2/logs-index.txt"; XLI=$(h256 "$T2/logs-index.txt")
echo "pr/: the final report $XR, pr-title.txt $XPT, pr-body.md $XPB, $NHR halt report(s); build log $XBL; prompt/ $BPF $XBP and the act, SHA256.txt $XPS passing; logs/ $NLG logs, the first $(lsa "$LG" | head -1), the last $(lsa "$LG" | tail -1), indexed $XLI"
for f in "$FR" "$Q/pr-body.md" "$Q/pr-title.txt" "$T2/build-log.md" "$T2/code.diff" "$T2/logs-index.txt"; do nm=$(basename "$f")
  n=$(grep -cE "$KEYRE" "$f" || true); test "$n" = 0 || die "$nm holds $n key-like strings; paste nothing, tell the drafting assistant this count"
  s=$(grep -cE "$SIXRE" "$f" || true); c=$(grep -cE "$CFGRE" "$f" || true)
  case "$nm" in build-log.md|code.diff) test "$s" = 0 || die "$nm names one of the six names on $s lines; tell the drafting assistant this count"; test "$c" = 0 || die "$nm names a path under your configuration folders on $c lines; tell the drafting assistant this count";;
    *) test "$s" = 0 || note "$nm names one of the six names on $s lines";; esac
  echo "$nm: $(grep -c "" "$f") lines; key-like 0; six names $s; lines naming a configuration folder $c; UUID-shaped strings $(grep -cE "$UUIDRE" "$f" || true)"; done
t=$(grep -cE "[[:blank:]]$" "$T2/build-log.md" || true); test "$t" = 0 || die "the build log has $t lines ending in a space or a tab"
echo "=== 1d. the configurations, the builds and the other session records (DEC-20261228-01 B5 to B7)"
mkdir -p "$E1"
test -f "$CF2" && test ! -L "$CF2" && test -r "$CF2" || die "$CF2 is not a plain file this command can read; $NOPUSH"
XG=$(h256 "$CF2"); CFLINE="the second governed configuration $CF2: SHA-256 $XG, $(grep -c "" "$CF2" || true) lines, $(wc -c < "$CF2" | tr -d " ") bytes, mode $(ls -lL "$CF2" | cut -c1-10)"
echo "$CFLINE" | tee "$E1/governed-config.txt"
if [ "$XG" != "$XCF2" ]; then
  mkdir "$T2/cfg"; perl "$T2/m6-cfg-mask.pl" < "$T2/governed-config-2.toml" > "$T2/cfg/text-of-B2.masked" && perl "$T2/m6-cfg-mask.pl" < "$CF2" > "$T2/cfg/config.toml.masked" || die "the second governed configuration is not $XCF2, and this command cannot mask it to show how it differs; $NOPUSH"
  DS=0; (cd "$T2/cfg" && diff -u text-of-B2.masked config.toml.masked > masked.diff) || DS=$?
  test "$DS" -le 1 || die "the second governed configuration is not $XCF2, and this command could not compare it with the text of DEC-20261213-01 B2 (diff exit $DS); $NOPUSH"
  NK=$(grep -cE "$KEYRE" "$T2/cfg/masked.diff" || true)
  if [ "$NK" != 0 ]; then echo "the masked diff holds $NK key-shaped strings, so it is withheld" | tee -a "$E1/governed-config.txt"
  elif [ ! -s "$T2/cfg/masked.diff" ]; then echo "the masked texts are the same: the file differs from the text of B2 only in a masked value" | tee -a "$E1/governed-config.txt"
  else echo "how it differs from the text of DEC-20261213-01 B2, masked on both sides by m6-cfg-mask.pl (a line is shown in clear only if it is blank, a plain comment, a bare table header or a bare key with a simple value):"; cat "$T2/cfg/masked.diff"; cp "$T2/cfg/masked.diff" "$E1/governed-config.masked.diff"; fi
  die "the second governed configuration is not $XCF2, the configuration of DEC-20261213-01 B2: a change of it, on which you rule (DEC-20261215-01 B5 item 5, as DEC-20261228-01 B5 item 2 applies it); $NOPUSH"
fi
test -f "$CF1" && test "$(h256 "$CF1")" = "$XCF1" || die "the first governed configuration $CF1 is not $XCF1 (DEC-20261228-01 Part D); $NOPUSH"
for p in "$L1:$LX1" "$G1/node_modules/@openai/codex/bin/codex.js:$JX1" "$G1/node_modules/@openai/codex-darwin-arm64/vendor/aarch64-apple-darwin/bin/codex:$NX1" "$L2:$LX2" "$G2/node_modules/@openai/codex/bin/codex.js:$JX2" "$G2/node_modules/@openai/codex-darwin-arm64/vendor/aarch64-apple-darwin/bin/codex:$NX2"; do f=${p%:*}; x=${p##*:}
  test -f "$f" && test "$(h256 "$f")" = "$x" || die "$f is missing or is not $x (DEC-20261228-01 B6 and Part D); $NOPUSH"; done
test "$(wc -c < "$G2/node_modules/@openai/codex-darwin-arm64/vendor/aarch64-apple-darwin/bin/codex" | tr -d " ")" = "$NS2" || die "the executable of the second build is not $NS2 bytes; $NOPUSH"
NW1=$( (grep -rlF -- "$W" "$CH/sessions" "$CH/archived_sessions" 2>/dev/null || true) | grep -c "" || true)
test "$NW1" = 0 || die "$NW1 file(s) under $CH/sessions or $CH/archived_sessions name $W: a session of the correction may have run on the first build (DEC-20261228-01 B7 and Part D); $NOPUSH"
NA2=$( (grep -rlF -- "$W" "$CH2/archived_sessions" 2>/dev/null || true) | grep -c "" || true)
test "$NA2" = 0 || die "$NA2 archived session record(s) under $CH2/archived_sessions name $W, which the check does not read (B7); $NOPUSH"
find "$CS2" -name "rollout-*" ! -type d > "$T2/cs2" || die "cannot list the session records under $CS2; $NOPUSH"
NO2=0; NP2=0; NR1=0; NR2=0; NR3=0; XRF2=none; XRF3=none; while IFS= read -r f; do b=$(basename "$f")
  if [ "$b" = "$PRB" ] && [ -f "$f" ] && [ ! -L "$f" ] && [ "$(h256 "$f")" = "$XPRB" ]; then NP2=$((NP2+1)); continue; fi
  c=$(jq -r -s "map(select(.type == \"session_meta\"))[0].payload.cwd // \"none\"" "$f" 2>/dev/null) || c="(a record jq cannot read)"
  t=$(jq -r -s "map(select(.type == \"session_meta\"))[0] | (.payload.timestamp // .timestamp // \"none\")" "$f" 2>/dev/null) || t=unread
  if [ "$b" = "$RF1" ] && [ -f "$f" ] && [ ! -L "$f" ] && [ "$c" = "$W1" ] && [ "$(h256 "$f")" = "$XRF1" ]; then NR1=$((NR1+1)); continue; fi
  if [ "$b" = "$RF2" ] && [ -f "$f" ] && [ ! -L "$f" ] && [ "$c" = "$W1" ] && [ "$t" = "$TRF2" ]; then NR2=$((NR2+1)); XRF2=$(h256 "$f"); continue; fi
  if [ "$b" = "$RF3" ] && [ -f "$f" ] && [ ! -L "$f" ] && [ "$c" = "$W2" ] && [ "$t" = "$TRF3" ]; then NR3=$((NR3+1)); XRF3=$(h256 "$f"); continue; fi
  test "$c" = "$W" || { NO2=$((NO2+1)); echo "a session record under $CS2 that is not the probe record, not one of the two records of the first correction, not the record of the second and not a record starting in $W: $b"; }
done < "$T2/cs2"
test "$NO2" = 0 || die "$NO2 session record(s) under $CS2 that DEC-20261228-01 B7 does not name: the second build ran another session, or a named record changed; $NOPUSH"
test "$NP2" = 1 || die "the probe record $PRB, SHA-256 $XPRB, of DEC-20261228-01 B7 is not under $CS2 once, unchanged and as a plain file; $NOPUSH"
test "$NR3" = 1 || die "the record of the second correction, $RF3, is not under $CS2 once, as DEC-20261231-01 B4 names it (count $NR3); $NOPUSH"
test "$NR1$NR2" = 11 || die "the two records of the first correction, $RF1 and $RF2, are not each under $CS2 once, as DEC-20261228-01 B7 names them (counts $NR1, $NR2); $NOPUSH"
PRP=$(grep "/$PRB\$" "$T2/cs2" | head -1); RU=$CH2/rules; NRO=0; NRU=0
if [ -e "$RU" ] || [ -L "$RU" ]; then test -d "$RU" && test ! -L "$RU" || die "$RU is not a plain folder; $NOPUSH"
  find "$RU" ! -type d > "$T2/rules-all" && find "$RU" ! -type d \( -newer "$PRP" -o -cnewer "$PRP" \) > "$T2/rules-new" || die "cannot read $RU; $NOPUSH"
  NRO=$(grep -c "" "$T2/rules-all" || true); NRU=$(grep -c "" "$T2/rules-new" || true); fi
echo "files under $RU: $NRO; of them written, changed or added since the probe record (by modification or change time): $NRU"
test "$NRU" = 0 || { sed "s|^|    |" "$T2/rules-new"; die "$NRU file(s) under $RU written, changed or added since the probe record: an approval that remembers a choice adds an approval source (DEC-20261228-01 B19 and B21); $NOPUSH"; }
echo "the first governed configuration is still $XCF1; the first launcher $LX1, codex.js $JX1 and executable $NX1 unchanged; the second launcher $LX2, codex.js $JX2 and executable $NX2, $NS2 bytes; no file under $CH/sessions or archived_sessions, and no archived record under $CH2, names $W; every session record under $CS2 is the probe record $XPRB, one of the two of the first correction ($RF1 $XRF1; $RF2, now $XRF2) or starts in $W (B7)"
echo "=== 1e. the session records of the correction (DEC-20261228-01 B7 and B9, by DEC-20261215-01 B8 and B9; DEC-20261213-01 B9; its Addendum 2 B3 and B5; DEC-20261108-03 Addendum 2 B4)"
test "$(h256 "$RB")" = "$RX" && test "$("$RB" --version)" = "$RV" || die "the Bun runtime is not the macOS certification runtime, Bun $RV $RX"
test "$(jq -r .version "$TSD/package.json")" = 5.9.3 && test "$(h256 "$TSD/lib/typescript.js")" = "$XTS" || die "the TypeScript of the clone is not the TypeScript 5.9.3 of bun.lock"
cd "$E1"; cp "$T2/$K" "$T2/b4-count.mjs" "$E1/"
mkdir -p "$T2/bunhome"; NEF=""; rbx() { (cd "$E1" && env HOME="$T2/bunhome" XDG_CONFIG_HOME="$T2/bunhome" BUN_RUNTIME_TRANSPILER_CACHE_PATH=0 "$RB" $NEF "$@"); }
if rbx --no-env-file -e "0" >/dev/null 2>&1; then NEF=--no-env-file; fi
echo "Bun runs the check with $T2/bunhome as its home and configuration folder, no transpiler cache${NEF:+ and $NEF}, in $E1"
rbx "$E1/$K" selftest "$TSD" "$W" "$E1/selftest-records" $FL > "$E1/selftest.txt" 2>&1 || true
tail -2 "$E1/selftest.txt"
test "$(tail -1 "$E1/selftest.txt")" = SELFTEST_OK || { cat "$E1/selftest.txt"; die "the self-test failed, so the check does not run; $NOPUSH"; }
rbx "$E1/$K" check "$TSD" "$W" "$CS2" $FL > "$E1/check.txt" 2>&1 || true
cat "$E1/check.txt"
test "$(tail -1 "$E1/check.txt")" = CHECK_OK || die "the check of the session records did not end CHECK_OK; send this whole output to the drafting assistant; nothing was pushed"
NRW=$(sed -n "s|^records whose starting folder is $W: \([0-9][0-9]*\)\$|\1|p" "$E1/check.txt")
case "$NRW" in 1|2|3) ;; *) die "the check found ${NRW:-no} records whose starting folder is $W, not 1, 2 or 3 (B7); $NOPUSH";; esac
MAIN=$(sed -n "s|^the builder session record: \(rollout-[^ ,/]*\.jsonl\), started .*|\1|p" "$E1/check.txt"); test "$(echo "$MAIN" | grep -c .)" = 1 || die "the check named no one builder session record (B7); $NOPUSH"
test "$NRW" = 1 || note "$NRW records start in $W, $((NRW-1)) of them holding no call: rule on each in the act that records the verdict (DEC-20261228-01 B6 item 3 and B7)"
grep "^the session rule of DEC-20261215-01 B8: " "$E1/check.txt" > "$T2/rule" || die "the check printed no line of the session rule; $NOPUSH"
grep "^  turn " "$E1/check.txt" | awk -F" [|] " "{sub(/^ *turn /, \"\", \$1); sub(/^model /, \"\", \$2); sub(/^effort /, \"\", \$3); print \$1 \"|\" \$2 \"|\" \$3}" > "$T2/turns"
NTU=$(grep -c "" "$T2/turns" || true); test "$NTU" -ge 1 || die "the check printed no turn; $NOPUSH"
test "$(cut -d"|" -f2 "$T2/turns" | LC_ALL=C sort -u | tr "\n" " ")" = "gpt-6.3-astra " || die "a turn names a model other than gpt-6.3-astra (DEC-20261228-01 B6); $NOPUSH"
EF=$(cut -d"|" -f3 "$T2/turns" | LC_ALL=C sort | uniq -c | awk "{c=\$1; \$1=\"\"; sub(/^ /, \"\"); print \$0 \" in \" c \" turn(s)\"}" | tr "\n" "," | sed -e "s/,\$//" -e "s/,/, /g")
NUM=$(grep "^  user messages (" "$E1/check.txt" | sed -n "s/.*): \([0-9][0-9]*\); not counted.*/\1/p" | tr "\n" " ")
echo "records whose starting folder is $W: $NRW; the builder session record $MAIN; $(cat "$T2/rule" | sed "s/^the session rule of DEC-20261215-01 B8: //")"
echo "the $NTU turns: model gpt-6.3-astra in every turn; effort: $EF (no effort recorded is neither a stop nor a deviation, DEC-20261213-01 Addendum 2 B3); messages of yours, by record: $NUM"
MP=$(find -L "$CS2" -type f -name "$MAIN" 2>/dev/null || true); test -n "$MP" && test "$(echo "$MP" | grep -c "")" = 1 && test ! -L "$MP" || die "cannot find the one plain file $MAIN under $CS2; $NOPUSH"
mkdir "$E1/main-record"; ln -s "$MP" "$E1/main-record/$MAIN"
B4RC=0; rbx "$E1/b4-count.mjs" "$TSD" "$W" "$E1/main-record" > "$E1/b4.txt" 2>&1 || B4RC=$?
cat "$E1/b4.txt"
(cd "$E1" && find . -type f ! -name MANIFEST.sha256 ! -path "./selftest-records/*" | LC_ALL=C sort | xargs shasum -a 256 > MANIFEST.sha256)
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
b4ok || die "the count of code from a string over the builder session record $MAIN is not B4_OK with no call through a computed callee (DEC-20261115-02 Addendum 3 B4); send this whole output to the drafting assistant; nothing was pushed"
echo "B4_OK over the builder session record $MAIN alone: no call of eval, Function, load or store, no call through a computed callee and no six name; exec inputs not parsed: $NU"
echo "=== 2. the Founder breaks (DEC-20261228-01 B8 and B9), in a disposable clone of the head"
sed "s/[[:space:]]*\$//" "$Q/declined-breaks.txt" | grep -v "^\$" > "$T2/breaks.txt" || true
NBK=0; if [ "$(cat "$T2/breaks.txt")" = none ]; then echo "pr/declined-breaks.txt says none: no break falls to you; no clone is made"
else
  NBK=$(grep -c "" "$T2/breaks.txt" || true); test "$NBK" -ge 1 || die "pr/declined-breaks.txt is empty; it must say none or list each declined break; $NOPUSH"
  test "$(grep -cvE "^[A-Za-z0-9._-]+[|][A-Za-z0-9._-]+[.]patch[|][A-Za-z0-9._/-]+[.]test[.]tsx?[|][^|]+[|][A-Za-z0-9._/-]+:[0-9]+\$" "$T2/breaks.txt" || true)" = 0 || die "a line of pr/declined-breaks.txt is not of the form LABEL|LABEL.patch|TEST FILE|FULL TEST NAME|FILE:LINE; $NOPUSH"
  test "$(awk -F"|" "\$2 != \$1 \".patch\"" "$T2/breaks.txt" | grep -c "" || true)" = 0 || die "a line of pr/declined-breaks.txt names a patch other than LABEL.patch; $NOPUSH"
  test "$(LC_ALL=C sort -u "$T2/breaks.txt" | grep -c "")" = "$NBK" || die "pr/declined-breaks.txt holds a line twice; $NOPUSH"
  test "$(git -C "$D" rev-parse HEAD)" = "$H" && test -z "$(git -C "$D" status --porcelain --untracked-files=all)" || die "the builder folder is not clean at $H"
  mkdir -p "$E2/patches" "$E2/logs"; C=$E2/tui; REC2=$E2/break-record.txt
  while IFS="|" read -r LB PF TF TN AS; do test -f "$Q/breaks/$PF" && test ! -L "$Q/breaks/$PF" || die "the patch pr/breaks/$PF of break $LB is missing or is a link; $NOPUSH"
    cp "$Q/breaks/$PF" "$E2/patches/$LB.patch"; n=$(grep -cE "$KEYRE" "$E2/patches/$LB.patch" || true); test "$n" = 0 || die "the patch of break $LB holds a key-like string; $NOPUSH"; done < "$T2/breaks.txt"
  git clone --quiet --no-local --no-checkout "$D" "$C"
  cd "$C"; git checkout --quiet --detach $H; git remote remove origin
  test "$(git rev-parse HEAD)" = "$H" && test -z "$(git status --porcelain --untracked-files=all)" || die "the disposable clone is not a clean checkout of $H"
  export PATH="/Users/michaeldaley/.bun/bin:$PATH"; test "$(command -v bun)" = "$RB" || die "bun on the path is $(command -v bun), not $RB"
  "$RB" install --frozen-lockfile > "$E2/logs/install.log" 2>&1 < /dev/null || { tail -20 "$E2/logs/install.log"; die "bun install --frozen-lockfile failed in the disposable clone; $NOPUSH"; }
  if [ "$(git status --porcelain --untracked-files=all)" = " M packages/founder-act/src/main.ts" ] && [ "$(git diff --numstat packages/founder-act/src/main.ts | cut -f1,2 | tr "\t" " ")" = "0 0" ]; then git checkout --quiet -- packages/founder-act/src/main.ts; echo "the install set the executable bit of packages/founder-act/src/main.ts; restored" >> "$E2/logs/install.log"; fi
  test "$(h256 bun.lock)" = "$XLK" && test -z "$(git status --porcelain --untracked-files=all)" || die "the install changed bun.lock or the tree of the disposable clone"
  { echo "The Founder breaks of the third correction of M6 under DEC-20261228-01 B8 and B9: each break the builder declined, as pr/declined-breaks.txt lists it, applied to the head in a disposable clone, its test file run alone, the break restored, and the same file run again at the restored code."
    echo; echo "Head $H, from $D, cloned to $C; Bun $RV at $RB; frozen install with bun.lock $XLK unchanged."; } > "$REC2"
  NRW2=0; while IFS="|" read -r LB PF TF TN AS; do NRW2=$((NRW2+1)); PT=$E2/patches/$LB.patch; LD=$E2/logs/$NRW2-$LB; mkdir -p "$LD"; LOC="$(basename "${AS%:*}"):${AS##*:}:"
    echo "--- break $LB: patch $(h256 "$PT"); $TF; target: $TN; expected at $LOC"; echo "the patch, for you to read:"; cat "$PT"
    test -z "$(git status --porcelain --untracked-files=all)" || die "the clone is not clean before break $LB"
    git cat-file -e "$H:$TF" 2>/dev/null || die "the test file $TF of break $LB is not at the head; $NOPUSH"
    git apply --check "$PT" 2> "$T2/apply.err" || { cat "$T2/apply.err"; die "break $LB does not apply to the head; $NOPUSH"; }
    git apply "$PT"; git status --porcelain --untracked-files=all | cut -c4- > "$T2/touched"
    test -s "$T2/touched" || die "break $LB changes nothing; $NOPUSH"
    lw "$LD/waits.log" || die "the one-minute load stayed at 2.0 or more for 20 minutes before break $LB; $NOPUSH"
    { echo "start $(date -u +%H:%M:%S) $(uptime)"; "$RB" test "$TF" < /dev/null; } > "$LD/broken-test.log" 2>&1 && RC=0 || RC=$?
    TL=$LD/broken-test.log; F_=$(st fail "$TN" "$TL"); P_=$(st pass "$TN" "$TL"); A_=$(blk "$TN" "$TL" | grep -cF -- "$LOC" || true)
    RAN=$(grep -E "^Ran [0-9]+ tests? across [0-9]+ files?\." "$TL" || true)
    if [ "$RC" != 0 ] && [ "$F_" -ge 1 ] && [ "$P_" = 0 ] && [ "$A_" -ge 1 ] && echo "$RAN" | grep -qE "^Ran [0-9]+ tests? across 1 file\."; then V="BREAK_CAUGHT: the target test failed at $LOC"
    elif [ "$P_" -ge 1 ]; then V="BREAK_NOT_CAUGHT: the target test passed under the break"
    else V="BREAK_UNCLEAR: the target test did not fail at $LOC (fail $F_, pass $P_, failure lines naming it $A_)"; fi
    echo "exit status $RC; $RAN; $V"; res "$TL" | grep -v "^(pass) " | sed "s/^/    /" || true
    case "$V" in BREAK_CAUGHT*) ;; *) tail -60 "$TL"; die "break $LB ended $V; read $TL; nothing was pushed; send this whole output to the drafting assistant";; esac
    git apply -R "$PT" || die "break $LB does not reverse; the clone $C is left as it is; $NOPUSH"
    test -z "$(git status --porcelain --untracked-files=all)" || die "the restore of break $LB leaves the clone changed; $NOPUSH"
    lw "$LD/waits.log" || die "the one-minute load stayed at 2.0 or more for 20 minutes before the restored run of break $LB; $NOPUSH"
    { echo "start $(date -u +%H:%M:%S) $(uptime)"; "$RB" test "$TF" < /dev/null; } > "$LD/restored-test.log" 2>&1 && RR=0 || RR=$?
    RL=$LD/restored-test.log; RRAN=$(grep -E "^Ran [0-9]+ tests? across 1 file\." "$RL" || true)
    test "$RR" = 0 && test "$(grep -cE "^ *0 fail\$" "$RL" || true)" = 1 && test "$(grep -c "^(fail) " "$RL" || true)" = 0 && test -n "$RRAN" || { tail -40 "$RL"; die "the restored run of $TF after break $LB did not end with 0 fail; read $RL; $NOPUSH"; }
    echo "restored; restored run exit status $RR, 0 fail; $RRAN"
    { echo; echo "Break $LB: patch $(h256 "$PT") (pr/breaks/$PF); $TF; target $TN; expected at $LOC"; sed "s/^/    /" "$PT"
      echo "  Broken run: exit status $RC; $RAN"; res "$TL" | sed "s/^/    /"; echo "  Verdict: $V"
      echo "  Restored run: exit status $RR; 0 fail; $RRAN"; } >> "$REC2"
  done < "$T2/breaks.txt"
  test "$(git rev-parse HEAD)" = "$H" && test -z "$(git status --porcelain --untracked-files=all)" || die "the disposable clone is not clean at $H after the breaks"
  (cd "$E2" && find logs patches -type f | LC_ALL=C sort | xargs shasum -a 256 > MANIFEST.sha256); EM2=$(h256 "$E2/MANIFEST.sha256")
  echo "break record $REC2, $(h256 "$REC2"); MANIFEST.sha256 $EM2"; grep -E "^Break |^  Verdict: " "$REC2"
fi
echo "=== 3. the fast-forward push of $BR from $H0 to $H and the update of draft pull request $PRN, as decivantiq (DEC-20261228-01 B9 and B18)"
cd "$D"
GIT="git -c core.fsmonitor=false -c core.hooksPath=/dev/null"
U=https://github.com/$TR
case "$($GIT remote get-url origin) $($GIT remote get-url --push origin)" in "$U $U"|"$U.git $U.git") ;; *) die "origin is not $U over HTTPS for both fetch and push";; esac
BAD=$($GIT config --local --name-only --list | grep -iE "^(http|https|url|credential|include|includeif|protocol)\.|^core\.(hookspath|sshcommand|fsmonitor|askpass|gitproxy)$|^remote\.origin\.(pushurl|receivepack|uploadpack|proxy|mirror|push|tagopt)$|^push\." || true)
test -z "$BAD" || die "the clone has local settings that could redirect the push, carry a credential or run a command: $(echo $BAD); send this output to the drafting assistant"
test "$($GIT rev-parse HEAD)" = "$H" && test "$($GIT branch --show-current)" = "$BR" || die "the clone is not on $BR at $H"
test -z "$($GIT status --porcelain --untracked-files=all)" || die "tree not clean"
test "$(h256 "$Q/pr-title.txt")" = "$XPT" && test "$(h256 "$Q/pr-body.md")" = "$XPB" && test "$(h256 "$FR")" = "$XR" || die "the final report, pr-title.txt or pr-body.md changed since the check"
hz "; nothing was pushed"
test "$($G api user --jq .login)" = decivantiq || die "gh login is not decivantiq"
M3=$($G api repos/$TR/commits/main --jq .sha) || die "cannot read main on GitHub; $NOPUSH"; test "$M3" = "$M" || note "main moved during this run, from $M to $M3; recorded, not a stop"
RH=$(rbr) || die "cannot read $BR on GitHub; $NOPUSH"
test "$RH" = "$RH0" || die "$BR on GitHub moved during this run, from $RH0 to $RH; $NOPUSH"
NP=$(prl) || die "cannot read the pull requests from $BR; $NOPUSH"; test "$NP" = "$PRN" || die "the pull requests from $BR are \"$NP\", not $PRN alone; $NOPUSH"
PS1=$(prs) || die "cannot read pull request $PRN; $NOPUSH"; test "$PS1" = "open true $BR $RH main decivantiq" || die "pull request $PRN is not an open draft by decivantiq from $BR at $RH into main: $PS1; $NOPUSH"
AM=$($G api repos/$TR/pulls/$PRN --jq ".auto_merge==null") || die "cannot read the auto-merge setting of pull request $PRN; $NOPUSH"; test "$AM" = true || die "auto-merge is set on pull request $PRN; $NOPUSH"
CM1=$(cmts) || die "cannot read the comments and reviews of pull request $PRN; $NOPUSH"; for v in $CMV $CMV1 $CMV2; do echo "$CM1" | grep -qw "$v" || die "the comments of pull request $PRN no longer include $v; $NOPUSH"; done
test "$CM1" = "$CM0" || note "the comments or reviews of pull request $PRN changed during this run: $CM1; recorded, not a stop"
$GIT merge-base --is-ancestor "$RH" "$H" || die "$RH, the head of $BR on GitHub, is not an ancestor of $H, so the push would not be a fast-forward; $NOPUSH"
mkdir -p "$E3" || die "cannot make $E3; $NOPUSH"
$G api repos/$TR/pulls/$PRN --jq .title > "$E3/title-before.txt" && $G api repos/$TR/pulls/$PRN --jq .body > "$T2/body-before.raw" || die "cannot read the title and body of pull request $PRN; $NOPUSH"
perl -0777 -pe "s/\r//g; s/\s+\z//" "$T2/body-before.raw" > "$E3/body-before.md" || die "cannot keep the body of pull request $PRN as it was; $NOPUSH"
echo "origin is $U for fetch and push, with no local setting that could redirect it; main $M3; $BR at $RH on GitHub, an ancestor of $H; pull request $PRN an open draft at $RH with no auto-merge"
echo CHECKS_OK
if [ "$RH" = "$H0" ]; then
  $GIT -c credential.helper= -c "$CRED" push origin "$H:refs/heads/$BR" || die "the push failed; nothing else was done; send this output to the drafting assistant"
  PUSHED="pushed from $H0 by this run, a fast-forward"
else PUSHED="already at $H on GitHub before this run, pushed by an earlier run of this command; not pushed again"; fi
test "$($GIT -c credential.helper= -c "$CRED" ls-remote origin refs/heads/$BR | cut -f1)" = "$H" && test "$(rbr)" = "$H" || die "the head of $BR on GitHub is not $H; send this output to the drafting assistant"
echo "PUSHED: $BR at $H, $PUSHED"
i=0; while :; do PS=$(prs) || PS=unreadable; test "$PS" = "open true $BR $H main decivantiq" && break
  i=$((i+1)); test $i -lt 20 || die "$BR is at $H, but pull request $PRN does not show an open draft from $BR at $H into main after a minute: $PS; it stays a draft; send this output to the drafting assistant"; sleep 3; done
perl -0777 -pe "s/\s+\z//" "$Q/pr-body.md" > "$T2/body.local" || die "cannot read pr-body.md; pull request $PRN stays a draft; send this output to the drafting assistant"
if [ "$(cat "$E3/title-before.txt")" = "$(head -1 "$Q/pr-title.txt")" ] && cmp -s "$E3/body-before.md" "$T2/body.local"; then UPD="Title and body were already those of pr-title.txt and pr-body.md; this run did not change them."
else
  $G api -X PATCH repos/$TR/pulls/$PRN -f title="$(head -1 "$Q/pr-title.txt")" -F body=@"$Q/pr-body.md" --jq .number > "$T2/patch.out" || die "$BR is at $H, but the title and body of pull request $PRN were not replaced; it stays a draft; run this command again: it then finds $BR at $H and does not push again; send this output to the drafting assistant"
  test "$(cat "$T2/patch.out")" = "$PRN" || die "the update of pull request $PRN answered: $(head -c 200 "$T2/patch.out"); it stays a draft; send this output to the drafting assistant"
  UPD="Title and body replaced by this run with pr-title.txt and pr-body.md; before: title $(cat "$E3/title-before.txt"), body as GitHub stored it $(h256 "$E3/body-before.md")."; echo "UPDATED the title and body of pull request $PRN"; fi
PS=$(prs) || die "cannot read pull request $PRN back; it stays a draft; send this output to the drafting assistant"
test "$PS" = "open true $BR $H main decivantiq" || die "pull request $PRN is not an open draft by decivantiq from $BR at $H into main: $PS; this command marks nothing ready for review; send this output to the drafting assistant"
test "$($G api repos/$TR/pulls/$PRN --jq .title)" = "$(head -1 "$Q/pr-title.txt")" || die "the title of pull request $PRN differs from pr-title.txt; it stays a draft; send this output to the drafting assistant"
$G api repos/$TR/pulls/$PRN --jq .body > "$T2/body.raw" || die "cannot read the body of pull request $PRN; it stays a draft; send this output to the drafting assistant"
perl -0777 -pe "s/\r//g; s/\s+\z//" "$T2/body.raw" > "$E3/body-as-stored.md" || die "cannot compare the body of pull request $PRN with pr-body.md; it stays a draft; send this output to the drafting assistant"
cmp -s "$E3/body-as-stored.md" "$T2/body.local" || die "the body of pull request $PRN differs from pr-body.md; it stays a draft; send this output to the drafting assistant"
AM=$($G api repos/$TR/pulls/$PRN --jq ".auto_merge==null") || die "cannot read the auto-merge setting of pull request $PRN; it stays a draft; send this output to the drafting assistant"; test "$AM" = true || die "auto-merge is set on pull request $PRN; it stays a draft; this command marks nothing ready for review; send this output to the drafting assistant"
CM2=$(cmts) || CM2=unread; if [ "$CM2" = unread ]; then note "cannot read the comments and reviews of pull request $PRN after the update; recorded, not a stop"; elif [ "$CM2" != "$CM1" ]; then note "after the update, pull request $PRN holds: $CM2; recorded, not a stop"; fi
for v in $CMV $CMV1 $CMV2; do case "$CM2" in *"$v"*|unread) ;; *) note "after the update, the comments of pull request $PRN do not include $v; recorded; this command changes no comment";; esac; done
XGB=$(h256 "$E3/body-as-stored.md"); XGB0=$(h256 "$E3/body-before.md"); PRU=$($G api repos/$TR/pulls/$PRN --jq .updated_at) || PRU=unread
{ echo "Pull request $PRN, https://github.com/$TR/pull/$PRN, opened by the delivery command of M6 and moved for the first correction by its version 4; updated by version 6 for the second correction and now by version 8 of that command, which DEC-20261231-01 Addendum 1 B6 names, as decivantiq, after parts 1 and 2 passed; last updated on GitHub $PRU."
  echo "Before: $PS1 (state, draft, head ref, head sha, base, author); title: $(cat "$E3/title-before.txt"); body as GitHub stored it, with carriage returns and trailing whitespace removed, $XGB0."
  echo "Comments, reviews and review comments at the start: $CM0; just before the push step: $CM1; after the update: $CM2. This command changes none of them."
  echo "Main at the push: $M3. $BR at $H: $PUSHED."
  echo "After: $PS; auto-merge not set. Title: $(head -1 "$Q/pr-title.txt") (pr-title.txt $XPT). Body: pr-body.md $XPB; as GitHub stores it, with carriage returns and trailing whitespace removed, $XGB. $UPD"; } > "$E3/pr-facts.txt"
cat "$E3/pr-facts.txt"
echo "PULL REQUEST: $PRN, https://github.com/$TR/pull/$PRN, an open draft at $H"
echo "=== 4. the gates of B17 on both certification hosts from fresh clones at $H (DEC-20261228-01 B9, B13 and B17); a failure here is recorded and leaves pull request $PRN a draft"
cp "$T2/$UF" "$E3/$UF" || die "cannot copy the run of B17 into $E3; pull request $PRN is pushed and a draft; send this output to the drafting assistant"
NH=$(ps -axo command= | grep -i "[h]ermes" | grep -v -e chrome-devtools-mcp | wc -l | tr -d " "); echo "processes naming $HNM on the MacBook, counts only: $NH"
MOS=$(sw_vers -productVersion 2>/dev/null) && MOB=$(sw_vers -buildVersion 2>/dev/null) || { MOS=unread; MOB=unread; }; echo "the MacBook runs macOS $MOS, build $MOB"
echo "--- the MacBook"
{ bash "$E3/$UF" "$H" < /dev/null 2>&1 && echo "run exit status 0" || echo "run exit status $?"; } | tee "$E3/b17-macbook.txt"
echo "--- the Ubuntu PC, over one ssh connection from this MacBook"
echo "ssh asks for the Ubuntu PC password right after you press Enter. The PC closes the connection if no password comes in time, so press Enter only when you are ready to type it."
printf "\a"; if read -r -p "Press Enter when ready: " GO < /dev/tty; then
  { ssh "$UH" "cat > $UF && if test \"\$(sha256sum $UF | cut -c1-64)\" = $XIN; then bash $UF $H < /dev/null; else echo M6C3_B17_NOT_STARTED: the copy on the Ubuntu PC is not $XIN; exit 1; fi" < "$E3/$UF" 2>&1 && echo "run exit status 0" || echo "run exit status $?"; } | tee "$E3/b17-ubuntu.txt"
  grep -qE "^=== third M6 correction: the Founder run of DEC-20261228-01 B17, |^M6C3_B17_NOT_STARTED" "$E3/b17-ubuntu.txt" || echo "M6C3_B17_NOT_STARTED: the run did not start on the Ubuntu PC (see the ssh message above)" | tee -a "$E3/b17-ubuntu.txt"
else echo "M6C3_B17_NOT_STARTED: no terminal to read Enter from, so ssh was not called" | tee "$E3/b17-ubuntu.txt"; fi
B17=""; for hn in macbook ubuntu; do O=$E3/b17-$hn.txt; RL5=$(grep -E "^M6C3_B17_(DONE|NOT_STARTED)" "$O" | tail -1 || true)
  case "$RL5" in "M6C3_B17_DONE host=$hn head=$H result=PASS") B17="$B17 $hn=PASS";; *) B17="$B17 $hn=NOT_PASSED"; note "B17 on the $hn host did not pass: ${RL5:-no result line}; recorded; pull request $PRN stays a draft";; esac
  sed -n "/^manifest:\$/,/^manifest_sha256=/p" "$O" | sed -e "1d" -e "\$d" > "$E3/b17-$hn-MANIFEST.sha256"
  XM5=$(sed -n "s/^manifest_sha256=//p" "$O" | tail -1); if [ -n "$XM5" ] && [ "$(h256 "$E3/b17-$hn-MANIFEST.sha256")" = "$XM5" ]; then echo "$hn: manifest $XM5"; else rm -f "$E3/b17-$hn-MANIFEST.sha256"; note "no manifest of the $hn run could be read from its output"; fi
done
{ echo "B17 of DEC-20261228-01 at $H by the Founder delivery command, version 8, from fresh clones of GitHub, run $UF $XIN: the frozen install, bunx tsc --noEmit and bare bun test; floors 2279 pass, 2279 tests, 206 files, 0 fail."
  echo "The MacBook runs macOS $MOS, build $MOB; the Node.js version of each host is on its runtime OK line."
  for hn in macbook ubuntu; do O=$E3/b17-$hn.txt; echo; echo "$hn:"; grep -E "^host=|^runtime OK|^fresh clone|^bun.lock |^[0-9]{3}-.*command_exit=|^bare bun test summary|^against the floor|^NOTE|^HALT REASON|^processes naming|^manifest_sha256=|^M6C3_B17_|^run exit status" "$O" | sed "s/^/    /" || true; done
  echo; echo "Result:$B17"; } > "$E3/b17-summary.txt"
cat "$E3/b17-summary.txt"
echo "=== 5. copies of the record, as decivantiq, to $UP on $TB (DEC-20261228-01 B9)"
hz "; pull request $PRN is pushed and a draft; nothing was copied; B17 has run, so do not run this command again; send this output to the drafting assistant"
P5="pull request $PRN is pushed and a draft; B17 has run, so do not run this command again; send this output to the drafting assistant"
test "$($G api user --jq .login)" = decivantiq || die "gh login is not decivantiq; nothing was copied; $P5"
CRS=$($G api "repos/$TR/commits/$H/check-runs?per_page=100" --jq "[.check_runs[]|.name + \"=\" + .status + \"/\" + (.conclusion // \"none\")]|join(\"; \")" 2>/dev/null) || CRS=unread
echo "check runs at $H on GitHub now: ${CRS:-none yet}; Verify and Verify (macOS) must pass at this head (B17): read them on pull request $PRN when they finish"
U5=$E3/upload; mkdir -p "$U5/b17" || die "cannot make $U5; nothing was copied; $P5"
{ echo "Founder check of the third correction of M6 before the push, under DEC-20261228-01 B9: the session records of $W under DEC-20261108-03 Addendum 2 B4, as DEC-20261213-01 B9 reads it for the second build, with the rulings of DEC-20261215-01 B8 and B9 and its Addendum 1 (a start refused before any model output), and the count of code from a string of DEC-20261115-02 Addendum 3 B4 over the builder session record."
  echo; echo "The act at main: $ACTP, SHA-256 $XACT, equal to $ACTT on $TB; main $M. Its Addendum 1: $ADDN on $TB, SHA-256 $XAD."
  echo; echo "Second governed configuration: $CFLINE; the configuration of DEC-20261213-01 B2, $XCF2. First governed configuration: $XCF1."
  echo; echo "Check: $K, SHA-256 $XK, from transfer/$K on $TB, with the flags $FL. Evidence on the MacBook: $E1, MANIFEST.sha256 $EM1."
  echo; echo "Self-test:"; tail -2 "$E1/selftest.txt" | sed "s/^/    /"
  echo; echo "Check:"; sed "s/^/    /" "$E1/check.txt"
  echo; echo "Records whose starting folder is $W: $NRW; the builder session record $MAIN."
  echo; echo "Turns: $NTU; model gpt-6.3-astra in every turn; effort: $EF"
  echo; echo "Count, b4-count.mjs, SHA-256 $XB4, over a folder that holds only a link to the builder session record, exit status $B4RC:"; sed "s/^/    /" "$E1/b4.txt"
  echo; echo "Head $H, from the final report $XR; starting head $H0; branch $BR; base $B (first parent $BP); $NC commits of the correction; paths $(h256 "$T2/ns"); diff $XCD."
  echo "Build log $XBL; pr-title.txt $XPT; pr-body.md $XPB; builder prompt $XBP; prompt/SHA256.txt $XPS; logs index $XLI ($NLG logs)."
  if [ "$NBK" = 0 ]; then echo "Breaks: none fell to the Founder (pr/declined-breaks.txt: none)."; else echo "Breaks: $NBK, each caught and restored; record $E2/break-record.txt."; fi
  echo "Notes:${NOTES:- none}"; } > "$U5/record-check.txt"
CPX="cannot gather the copies in $U5; nothing was copied; $P5"
cp "$E1/governed-config.txt" "$U5/governed-config.txt" && cp "$E3/pr-facts.txt" "$U5/pr-facts.txt" && cp "$E3/b17-summary.txt" "$E3/b17-macbook.txt" "$E3/b17-ubuntu.txt" "$U5/b17/" || die "$CPX"
for hn in macbook ubuntu; do test -f "$E3/b17-$hn-MANIFEST.sha256" && cp "$E3/b17-$hn-MANIFEST.sha256" "$U5/b17/" || true; done
if [ "$NBK" != 0 ]; then cp "$E2/break-record.txt" "$U5/break-record.txt" || die "$CPX"; fi
gethash() { BS=$($G api "repos/$TR/contents/$UP/$1?ref=$2" --jq .sha < /dev/null) || { echo unreadable; return 0; }
  $G api "repos/$TR/git/blobs/$BS" --jq .content < /dev/null | perl -MMIME::Base64 -0777 -ne "print decode_base64(\$_)" | shasum -a 256 | cut -c1-64; }
NU5=0; NW5=0
for f in $(cd "$U5" && find . -type f | sed "s|^\./||" | LC_ALL=C sort); do X1=$(h256 "$U5/$f")
  n=$(grep -cE "$KEYRE" "$U5/$f" || true); if [ "$n" != 0 ]; then NW5=$((NW5+1)); note "$f holds $n key-like strings; it was not uploaded; paste nothing of it"; continue; fi
  b=$(echo "$f" | tr "/" "_"); base64 -i "$U5/$f" | tr -d "\n" > "$T2/$b.b64"
  test -s "$T2/$b.b64" || test ! -s "$U5/$f" || die "cannot encode $f after $NU5 files; $P5"
  jq -n --arg m "transfer: third M6 correction Founder delivery, $f" --arg b "$TB" --rawfile c "$T2/$b.b64" "{message:\$m,branch:\$b,content:\$c}" > "$T2/$b.json" || die "cannot build the upload of $f after $NU5 files; $P5"
  c=$($G api -X PUT "repos/$TR/contents/$UP/$f" --input "$T2/$b.json" --jq .commit.sha < /dev/null) || die "the upload of $f failed after $NU5 files; $P5"
  test "$(gethash "$f" "$c")" = "$X1" || die "$UP/$f on GitHub differs, or cannot be read back, after $NU5 files; $P5"
  NU5=$((NU5+1)); echo "$UP/$f $X1 in $c"; sleep 1; done
echo "notes:${NOTES:- none}"
BNP=$(echo $B17 | tr " " "\n" | sed -n "s/=NOT_PASSED\$//p" | tr "\n" " " | sed "s/ \$//")
if [ -n "$BNP" ]; then RES="THIRD M6 CORRECTION DELIVERED, B17 NOT PASSED on $BNP; the pull request stays a draft"; else RES="THIRD M6 CORRECTION DELIVERED, B17 PASSED on both hosts"; fi
echo "$RES: part 1 passed (the act at main $XACT; its Addendum 1 $XAD; the configurations $XCF2 and $XCF1; CHECK_OK over $NRW records of $W, the builder session record $MAIN; B4_OK); breaks that fell to you: $NBK; $BR at $H, $PUSHED; draft pull request $PRN updated, https://github.com/$TR/pull/$PRN; B17:$B17; check runs: ${CRS:-none yet}; $NU5 files on $TB under $UP, $NW5 withheld; paste this whole output to the drafting assistant, and start $HNM again by its launch agent, or its app, if you stopped it"
' || echo STOPPED
