cd ~ && bash -ec '
# DRAFT. Run once, on the MacBook, in a terminal that is not an agent session, only after the act that qualifies
# Codex 0.177.4 is signed and after the first run of M6 delivery command has passed its check of the session records. It installs a second governed Codex build beside
# the 0.167.0 build: the build /Users/michaeldaley/builds/codex-governed-0.177.4, its configuration folder
# /Users/michaeldaley/.codex-governed-2, its launcher /Users/michaeldaley/builds/codex-governed-2 and its record
# folder /Users/michaeldaley/builds/governed-install-0.177.4-TIME; npm and Codex also write their own caches. It
# changes nothing else. It reads the 0.167.0 governed build, its launcher and its configuration folder only to
# check, before and after, that their hashes and their file listing are unchanged, and it runs none of them.
# It does not sign in. If it stops after the line MAKING THE SECOND BUILD, send the whole output to the
# drafting assistant before running anything else.
set -u
die() { echo "STOP: $1"; exit 1; }
h256() { shasum -a 256 "$1" | cut -c1-64; }
snap() { find "$1" -type f -exec wc -c {} + 2>/dev/null | awk "{\$1=\$1; print}" | LC_ALL=C sort | shasum -a 256 | cut -c1-64; }
echo "=== the second governed Codex build, 0.177.4, beside the 0.167.0 build, version 2: the 0.167.0 governed configuration is that of DEC-20261210-01 Addendum 5 B1 (bash $BASH_VERSION)"
ME=/Users/michaeldaley; B=$ME/builds
G1=$B/codex-governed-0.167.0; L1=$B/codex-governed; CH1=$ME/.codex-governed
LX1=2b2735adbe0716568bcd346281113b3a3043da6c9f6f9cac03405f18d35f7c19; CX1=7c3b7e2a863ec3b423de16251a00d7d41a81bdfa56e1bb56ef88e2ae86ec3a78
JX1=e14fc83739c13c1074b12bd1acce4010c893c7f6fbfc1593b4a31d74cabb57af; NX1=030316ecfbb41f4e7946e584b0063ef333b7a36cd312ba349f2f6869e39b62cc
X1=$G1/node_modules/@openai/codex-darwin-arm64/vendor/aarch64-apple-darwin/bin/codex
V2=0.177.4; G2=$B/codex-governed-0.177.4; L2=$B/codex-governed-2; CH2=$ME/.codex-governed-2
IA=sha512-lfogbYX9uDPAxBbIsVx1RbkYqwmi3Ir8EtY5O/yc3C2/lw0wFT91gNxh52Pv3jAymVjG67t5xByWEms3IX7rpw==
IB=sha512-3oTLmYi96o82dAFaxdxj0k1csY1Jw4if54aIrYUB1rE5UWNPv/mLzCQW9R4HjsVkuAOn4PUltYc41IJMDBh/9Q==
JX=f9b71b1aa583ce0044f5b064997068db96696706e1922eff0dd071e25d9e6004; NX=6d04966587a2a8e4673cb93d1e2ea42c750b272b30abfa03c69e70a32012dd53; NS=287628112
LX=409e6f9021cc05cf123157eb569ad4257d38dd945b665b12968f6ccd9a4cd75b; CX=2066eed52bc2d2269050633e2768117fb2f2b98515fd18badb65e6f07139d1cc
FEAT2="multi_agent multi_agent_v2 image_generation goals browser_use browser_use_external browser_use_full_cdp_access in_app_browser skill_mcp_dependency_install tool_suggest in_app_local_automation daemon_auto_start in_app_updates plugins remote_plugin plugin_discovery_prefetch plugin_sharing apps computer_use hooks memories chronicle bedrock_setup_wizard gateway_setup_wizard gcp_setup_wizard tui_workspace defer_async_user_messaging defer_goal_tools hide_model_catalog_in_context model_catalog_lookup pets pets_creation"
test -z "${CLAUDECODE:-}${CODEX_SANDBOX:-}${CODEX_SANDBOX_NETWORK_DISABLED:-}${CODEX_MANAGED_BY_NPM:-}${CODEX_MANAGED_PACKAGE_ROOT:-}${CODEX_THREAD_ID:-}" || die "run this in a plain terminal, not inside an agent session"
test "$(uname -sm)" = "Darwin arm64" || die "run this on the MacBook"
test "$HOME" = "$ME" || die "the home folder is not $ME"
for t in npm node shasum jq pgrep find awk; do command -v $t >/dev/null || die "$t not found"; done
test "$(echo $FEAT2 | wc -w | tr -d " ")" = 32 || die "the feature list in this command is not the 32 of FEAT2"
HNM="her"; HNM="${HNM}mes"; HP="[${HNM:0:1}]${HNM:1}"
for t in node npm; do TP=$(command -v $t); TD=$(cd "$(dirname "$TP")" && pwd -P); for d in "$ME/.$HNM" "$ME/.codex" "$CH1" "$G1" "$ME/.local/bin"; do case "$TP/" in "$d"/*) die "$t resolves to $TP, under the barred folder $d";; esac; case "$TD/" in "$d"/*) die "$t resolves to $TD, under the barred folder $d";; esac; done; done
for p in "$G2" "$L2" "$CH2"; do test ! -e "$p" && test ! -L "$p" || die "ALREADY EXISTS: $p; nothing was changed; send this output to the drafting assistant"; done
echo "=== the 0.167.0 governed build, before any change: hashes and a listing only, nothing run"
N1=$(pgrep -f "$G1/" | wc -l | tr -d " "); test "$N1" = 0 || die "a process of the 0.167.0 governed build runs ($N1): quit every governed session first"
ND1=$(pgrep -f "$CH1/packages/" | wc -l | tr -d " "); test "$ND1" = 0 || die "a background server or updater of $CH1 runs ($ND1)"
test -f "$L1" && test -f "$CH1/config.toml" && test -f "$X1" || die "the 0.167.0 governed launcher, configuration or executable is missing"
test "$(h256 "$L1")" = "$LX1" || die "the 0.167.0 governed launcher is not $LX1"
test "$(h256 "$CH1/config.toml")" = "$CX1" || die "the 0.167.0 governed configuration is not $CX1"
test "$(h256 "$G1/node_modules/@openai/codex/bin/codex.js")" = "$JX1" || die "the 0.167.0 codex.js is not $JX1"
test "$(h256 "$X1")" = "$NX1" || die "the 0.167.0 governed executable is not $NX1"
PL1=$(h256 "$G1/package-lock.json"); SG1=$(snap "$G1"); SC1=$(snap "$CH1"); NF1=$(find "$CH1" -type f | wc -l | tr -d " ")
echo "0.167.0: launcher $LX1, configuration $CX1, codex.js $JX1, executable $NX1, lockfile $PL1; build listing $SG1; $CH1: $NF1 files, listing $SC1; no process of the build, no background server"
NH=$(ps -axo command= | grep -i -e "$HP" | grep -v -e chrome-devtools-mcp | wc -l | tr -d " ")
echo "macOS $(sw_vers -productVersion) build $(sw_vers -buildVersion); node $(node --version) at $(command -v node); npm $(npm --version); processes naming $HNM, counts only: $NH, recorded; this command uses no decivantiq credential and does not stop for it"
P2="codex-governed-"; P2="$B/$P2$V2/node_modules/@openai/codex(-darwin-arm64/vendor/|/bin/codex[.]js)"
ND2=$(pgrep -f "$CH2/packages/" | wc -l | tr -d " "); N2=$(pgrep -f "$P2" | wc -l | tr -d " "); test "$ND2" = 0 && test "$N2" = 0 || die "a background server or updater of $CH2, or a process of the second build, runs ($ND2, $N2)"
UTC=$(date -u +%Y%m%dT%H%M%SZ); E=$B/governed-install-$V2-$UTC
test ! -e "$E" || die "ALREADY EXISTS: $E; nothing was changed"
CHG=0
onexit() { rc=$?; if [ $rc -ne 0 ] && [ $CHG = 1 ]; then echo "STOPPED AFTER MAKING PART OF THE SECOND BUILD: do not run this again; send this whole output to the drafting assistant"; fi; }
trap onexit EXIT
echo "=== MAKING THE SECOND BUILD"; CHG=1
mkdir -p "$E" "$G2"
npm install --prefix "$G2" --registry=https://registry.npmjs.org/ --ignore-scripts --no-audit --no-fund --save-exact @openai/codex@$V2 > "$E/npm-install.log" 2>&1 || { tail -5 "$E/npm-install.log"; die "npm install failed"; }
test "$(jq -r ".packages[\"node_modules/@openai/codex\"].integrity" "$G2/package-lock.json")" = "$IA" || die "the lockfile does not record the integrity of @openai/codex@$V2"
test "$(jq -r ".packages[\"node_modules/@openai/codex-darwin-arm64\"].integrity" "$G2/package-lock.json")" = "$IB" || die "the lockfile does not record the integrity of the macOS arm64 package of $V2"
test "$(LC_ALL=C ls -A "$G2/node_modules" | tr "\n" " ")" = ".bin .package-lock.json @openai " || die "the second build holds more than the two packages"
test "$(LC_ALL=C ls -A "$G2/node_modules/@openai" | tr "\n" " ")" = "codex codex-darwin-arm64 " || die "the second build holds more than the two packages"
test "$(h256 "$G2/node_modules/@openai/codex/bin/codex.js")" = "$JX" || die "codex.js is not $JX"
X2=$G2/node_modules/@openai/codex-darwin-arm64/vendor/aarch64-apple-darwin/bin/codex
test "$(h256 "$X2")" = "$NX" && test "$(wc -c < "$X2" | tr -d " ")" = "$NS" || die "the second executable is not $NX of $NS bytes"
echo "second build: @openai/codex@$V2 and its macOS arm64 package, integrities $IA and $IB; codex.js $JX; executable $NX, $NS bytes"
echo "=== the second governed configuration"
mkdir -m 700 "$CH2"
cat > "$CH2/config.toml" <<"CONFIG"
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
CONFIG
chmod 600 "$CH2/config.toml"
test "$(h256 "$CH2/config.toml")" = "$CX" || die "the second governed configuration is not $CX"
test "$(grep -c -E "^\[(mcp_servers|plugins|marketplaces)" "$CH2/config.toml")" = 0 || die "the second governed configuration defines an MCP server or a plugin"
V=$(env -i HOME="$HOME" PATH="$PATH" CODEX_HOME="$CH2" "$G2/node_modules/.bin/codex" --version 2>&1 | tail -1); test "$V" = "codex-cli $V2" || die "the second build prints: $V"
env -i HOME="$HOME" PATH="$PATH" CODEX_HOME="$CH2" "$G2/node_modules/.bin/codex" features list > "$E/features.txt" 2>/dev/null || die "features list failed: the build may reject the configuration"
for f in $FEAT2; do test "$(grep -c -E "^$f +[a-z ]+ +false *$" "$E/features.txt")" = 1 || die "the feature $f is not false"; done
echo "second governed configuration $CX: model gpt-6.3-astra, web_search disabled, ChatGPT sign-in only, sign-in stored in $CH2, approvals reviewer user, no MCP server and no plugin, the 32 features of FEAT2 false, each line shown by the build to take effect"
echo "=== the second launcher"
cat > "$L2" <<"LAUNCHER"
#!/bin/bash
# The second governed Codex launcher, for the governed Codex 0.177.4 build installed side by side with the
# 0.167.0 build. It accepts only the forms the act names: a session started with -s workspace-write -a
# on-request, --version, login and login status. It stops if node resolves into a barred folder. It runs that
# build by full path under env -i, passing only HOME, PATH, USER, LOGNAME, TERM, LANG, SHELL and TMPDIR, as
# they are set, and its own CODEX_HOME, so that no other variable, key, token, URL or NODE_OPTIONS reaches the
# build. It starts nothing unless that build prints codex-cli 0.177.4, no background server or updater of its
# own CODEX_HOME runs, its configuration fixes the model gpt-6.3-astra, and that build shows daemon_auto_start
# and in_app_updates false.
set -u
case "$#:$*" in
  "4:-s workspace-write -a on-request"|"1:--version"|"1:login"|"2:login status") ;;
  *) echo "codex-governed-2: STOP: only -s workspace-write -a on-request, --version, login and login status are allowed"; exit 1;;
esac
ME=/Users/michaeldaley; CH=$ME/.codex-governed-2
B=$ME/builds/codex-governed-0.177.4/node_modules/.bin/codex
NP=$(command -v node) || { echo "codex-governed-2: STOP: node not found"; exit 1; }
ND=$(cd "$(dirname "$NP")" && pwd -P)
H="her"; H="${H}mes"; P1="codex-governed-"
for d in "$ME/.$H" "$ME/.codex" "$ME/.local/bin" "$ME/.codex-governed" "$ME/builds/${P1}0.167.0"; do
  case "$NP/" in "$d"/*) echo "codex-governed-2: STOP: node resolves under a barred folder"; exit 1;; esac
  case "$ND/" in "$d"/*) echo "codex-governed-2: STOP: node resolves under a barred folder"; exit 1;; esac
done
A=(env -i "HOME=$HOME" "PATH=$PATH" "CODEX_HOME=$CH")
[ -n "${USER:-}" ] && A+=("USER=$USER")
[ -n "${LOGNAME:-}" ] && A+=("LOGNAME=$LOGNAME")
[ -n "${TERM:-}" ] && A+=("TERM=$TERM")
[ -n "${LANG:-}" ] && A+=("LANG=$LANG")
[ -n "${SHELL:-}" ] && A+=("SHELL=$SHELL")
[ -n "${TMPDIR:-}" ] && A+=("TMPDIR=$TMPDIR")
V=$("${A[@]}" "$B" --version 2>&1 | tail -1)
[ "$V" = "codex-cli 0.177.4" ] || { echo "codex-governed-2: STOP: the governed build prints: $V"; exit 1; }
N=$(pgrep -f "$CH/packages/" | wc -l | tr -d " ")
[ "$N" = 0 ] || { echo "codex-governed-2: STOP: a background server or updater of $CH runs ($N)"; exit 1; }
M=$(grep -c -x "model = \"gpt-6.3-astra\"" "$CH/config.toml" 2>/dev/null)
[ "$M" = 1 ] || { echo "codex-governed-2: STOP: the configuration does not fix the model gpt-6.3-astra once"; exit 1; }
F=$("${A[@]}" "$B" features list 2>/dev/null | grep -E "^(daemon_auto_start|in_app_updates) " | grep -c -E " false *$")
[ "$F" = 2 ] || { echo "codex-governed-2: STOP: daemon_auto_start and in_app_updates are not both false"; exit 1; }
exec "${A[@]}" "$B" "$@"
LAUNCHER
chmod 755 "$L2"
test "$(h256 "$L2")" = "$LX" || die "the second launcher is not $LX"
V=$("$L2" --version 2>&1 | tail -1); test "$V" = "codex-cli $V2" || die "the second launcher stopped or prints: $V"
ND2=$(pgrep -f "$CH2/packages/" | wc -l | tr -d " "); N2=$(pgrep -f "$P2" | wc -l | tr -d " "); test "$ND2" = 0 && test "$N2" = 0 || die "a background server or updater of $CH2, or a process of the second build, runs ($ND2, $N2)"
V=$("$L2" -c x=y 2>&1 | tail -1); case "$V" in *"STOP: only"*) ;; *) die "the second launcher accepted a form the act does not name";; esac
test "$(h256 "$CH2/config.toml")" = "$CX" || die "the second governed configuration changed after the build first ran: it is not $CX"
echo "launcher $LX prints codex-cli $V2 and refuses other forms; configuration still $CX; no background server or updater of $CH2 and no process of the second build runs"
echo "=== the 0.167.0 governed build, after: unchanged"
N1=$(pgrep -f "$G1/" | wc -l | tr -d " "); ND1=$(pgrep -f "$CH1/packages/" | wc -l | tr -d " ")
test "$N1" = 0 && test "$ND1" = 0 || die "a process of the 0.167.0 governed build or of $CH1 runs ($N1, $ND1)"
test "$(h256 "$L1")" = "$LX1" && test "$(h256 "$CH1/config.toml")" = "$CX1" && test "$(h256 "$G1/node_modules/@openai/codex/bin/codex.js")" = "$JX1" && test "$(h256 "$X1")" = "$NX1" && test "$(h256 "$G1/package-lock.json")" = "$PL1" || die "a hash of the 0.167.0 governed launcher, configuration or build changed"
test "$(snap "$G1")" = "$SG1" && test "$(snap "$CH1")" = "$SC1" || die "the file listing of the 0.167.0 governed build or of $CH1 changed"
echo "0.167.0: launcher, configuration, codex.js, executable and lockfile unchanged; build listing $SG1 and $CH1 listing $SC1 unchanged; no process"
echo "=== the record of this run"
cp "$CH2/config.toml" "$E/config.toml"; cp "$L2" "$E/codex-governed-2"; cp "$G2/package.json" "$G2/package-lock.json" "$E/"
{ echo "macOS $(sw_vers -productVersion) build $(sw_vers -buildVersion)"; echo "node $(node --version) at $(command -v node); npm $(npm --version)"; echo "codex $("$L2" --version 2>&1 | tail -1)"; echo "0.167.0 before and after: launcher $LX1 configuration $CX1 codex.js $JX1 executable $NX1 lockfile $PL1 build listing $SG1 home listing $SC1 home files $NF1"; } > "$E/versions.txt"
(cd "$E" && shasum -a 256 codex-governed-2 config.toml features.txt npm-install.log package-lock.json package.json versions.txt > MANIFEST.sha256)
CHG=0
echo "SECOND GOVERNED BUILD INSTALLED: launcher $LX; configuration $CX; build $G2; record $E, MANIFEST.sha256 $(h256 "$E/MANIFEST.sha256")"
echo "NEXT: sign the second governed Codex in with your ChatGPT subscription, never an API key: $L2 login ; then $L2 login status must say you are logged in with ChatGPT. Then run the probe of B8 of the act, steps 1 to 9, saving the first reply with pbpaste before sending the second message. Paste this whole output to the drafting assistant."
' || echo STOPPED
