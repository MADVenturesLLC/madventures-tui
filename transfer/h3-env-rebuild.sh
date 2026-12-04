cd ~ && bash -ec '
# Run once. It makes the governed Codex build, its configuration, its launcher, the Bun runtime and its record folder
# /Users/michaeldaley/builds/governed-rebuild-TIME; npm and Codex also write their own caches; it changes nothing else. If it stops after the line MAKING THE ENVIRONMENT, send the whole output to the drafting assistant.
set -u
die() { echo "STOP: $1"; exit 1; }
h256() { shasum -a 256 "$1" | cut -c1-64; }
echo "=== H3: the governed environment rebuilt under DEC-20261201-01 Addendum 1 (bash $BASH_VERSION)"
ME=/Users/michaeldaley; B=$ME/builds; G=$B/codex-governed-0.167.0; L=$B/codex-governed; CH=$ME/.codex-governed; RB=$ME/.bun/bin/bun
IA=sha512-1FSQgbTIKAdTub5Ln6z36NT4eXDmBRkinfigzycbgn9yLZdJ3UdkQZqr0N7jnl8/D1xxT/Pz3Fl2l7S2dmRaFA==
IB=sha512-7YtMDZX/jbWH9+fCVQg7BVsov8WvBzu4iuedXJEDlUdZxaTrYX2bEQwHIn3p0gxgSMfm30HGK9+bZm1aGSZaHw==
JX=e14fc83739c13c1074b12bd1acce4010c893c7f6fbfc1593b4a31d74cabb57af; NX=030316ecfbb41f4e7946e584b0063ef333b7a36cd312ba349f2f6869e39b62cc; NS=270815376
BZ=90987a3a16d7db556d886ac3d551e7b6d3edf0a1cf43acaed622e8676be1d12f; RX=35d20dd0263e5c950194434b925454fdfa9ba6e4467da960410fa05b08a7a5b5; RS=61884464; RV=744846f844374847c902b5e7fd59b4342a51ef99
LX=2b2735adbe0716568bcd346281113b3a3043da6c9f6f9cac03405f18d35f7c19; CX=d97ca562845df7c5f5428e6ba97773e4036e86b7075d03deced0dc51c6adbfd4
FEAT="multi_agent multi_agent_v2 image_generation goals browser_use browser_use_external browser_use_full_cdp_access in_app_browser skill_mcp_dependency_install tool_suggest in_app_local_automation daemon_auto_start in_app_updates plugins remote_plugin plugin_discovery_prefetch plugin_sharing apps computer_use hooks memories chronicle"
test -z "${CLAUDECODE:-}" || die "run this in a plain terminal, not inside an agent session"
test "$(uname -sm)" = "Darwin arm64" || die "run this on the MacBook"
test "$HOME" = "$ME" || die "the home folder is not $ME"
for t in curl unzip npm node shasum jq pgrep; do command -v $t >/dev/null || die "$t not found"; done
for p in "$G" "$L" "$CH" "$RB"; do test ! -e "$p" || die "ALREADY EXISTS: $p; nothing was changed; send this output to the drafting assistant"; done
HNM="her"; HNM="${HNM}mes"; HP="[${HNM:0:1}]${HNM:1}"
echo "macOS $(sw_vers -productVersion) build $(sw_vers -buildVersion); node $(node --version); npm $(npm --version); processes naming $HNM, counts only: $(ps -axo command= | grep -i -e "$HP" | grep -v -e chrome-devtools-mcp | wc -l | tr -d " ")"
NG=$(pgrep -f "$CH/packages/app-server-daemon" | wc -l | tr -d " "); test "$NG" = 0 || die "a governed background server or updater runs ($NG)"
UTC=$(date -u +%Y%m%dT%H%M%SZ); E=$B/governed-rebuild-$UTC; T=$(mktemp -d)
CHG=0
onexit() { rc=$?; rm -rf "$T"; if [ $rc -ne 0 ] && [ $CHG = 1 ]; then echo "STOPPED AFTER MAKING PART OF THE ENVIRONMENT: do not run this again; send this whole output to the drafting assistant"; fi; }
trap onexit EXIT
echo "=== the Bun 1.4.2 release, before any change"
curl -fsSL -o "$T/bun.zip" https://github.com/oven-sh/bun/releases/download/bun-v1.4.2/bun-darwin-aarch64.zip || die "cannot download the Bun 1.4.2 release"
test "$(h256 "$T/bun.zip")" = "$BZ" || die "the Bun 1.4.2 release archive is not $BZ"
(cd "$T" && unzip -q bun.zip) || die "cannot unpack the Bun release"
test "$(h256 "$T/bun-darwin-aarch64/bun")" = "$RX" && test "$(wc -c < "$T/bun-darwin-aarch64/bun" | tr -d " ")" = "$RS" || die "the Bun binary is not $RX of $RS bytes"
echo "Bun 1.4.2 release: archive $BZ, binary $RX, $RS bytes"
echo "=== MAKING THE ENVIRONMENT"; CHG=1
mkdir -p "$E" "$ME/.bun/bin"
cp "$T/bun-darwin-aarch64/bun" "$RB"; chmod 755 "$RB"
test "$(h256 "$RB")" = "$RX" || die "$RB is not $RX"
test "$("$RB" --version)" = 1.4.2 || die "$RB does not print 1.4.2"
test "$("$RB" -e "process.stdout.write(Bun.revision)")" = "$RV" || die "$RB is not revision $RV"
echo "Bun: $RB 1.4.2, revision $RV, SHA-256 $RX"
echo "=== the governed build (Addendum 11 B1)"
mkdir -p "$G"
npm install --prefix "$G" --registry=https://registry.npmjs.org/ --ignore-scripts --no-audit --no-fund --save-exact @openai/codex@0.167.0 > "$E/npm-install.log" 2>&1 || { tail -5 "$E/npm-install.log"; die "npm install failed"; }
test "$(jq -r ".packages[\"node_modules/@openai/codex\"].integrity" "$G/package-lock.json")" = "$IA" || die "the lockfile does not record the integrity of @openai/codex@0.167.0 of Addendum 11 A5"
test "$(jq -r ".packages[\"node_modules/@openai/codex-darwin-arm64\"].integrity" "$G/package-lock.json")" = "$IB" || die "the lockfile does not record the integrity of the macOS arm64 package of Addendum 11 A5"
test "$(LC_ALL=C ls -A "$G/node_modules" | tr "\n" " ")" = ".bin .package-lock.json @openai " || die "the governed build holds more than the two packages"
test "$(LC_ALL=C ls -A "$G/node_modules/@openai" | tr "\n" " ")" = "codex codex-darwin-arm64 " || die "the governed build holds more than the two packages"
test "$(h256 "$G/node_modules/@openai/codex/bin/codex.js")" = "$JX" || die "codex.js is not $JX"
X=$G/node_modules/@openai/codex-darwin-arm64/vendor/aarch64-apple-darwin/bin/codex
test "$(h256 "$X")" = "$NX" && test "$(wc -c < "$X" | tr -d " ")" = "$NS" || die "the governed executable is not $NX of $NS bytes"
echo "governed build: @openai/codex@0.167.0 and its macOS arm64 package, integrities of A5; codex.js $JX; executable $NX, $NS bytes"
echo "=== the governed configuration"
mkdir -m 700 "$CH"
cat > "$CH/config.toml" <<"CONFIG"
# The governed configuration: DEC-20261103-01 B3; DEC-20261108-03 Addendum 2 A3 and B1, Addendum 10 B5 item 1,
# Addendum 11 B2; DEC-20261201-01 Addendum 1. No MCP server and no plugin is defined here.
web_search = "disabled"
forced_login_method = "chatgpt"
approvals_reviewer = "user"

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
CONFIG
chmod 600 "$CH/config.toml"
test "$(h256 "$CH/config.toml")" = "$CX" || die "the governed configuration is not $CX"
V=$(CODEX_HOME="$CH" "$G/node_modules/.bin/codex" --version 2>&1 | tail -1); test "$V" = "codex-cli 0.167.0" || die "the governed build prints: $V"
CODEX_HOME="$CH" "$G/node_modules/.bin/codex" features list > "$E/features.txt" 2>/dev/null || die "features list failed"
for f in $FEAT; do test "$(grep -c -E "^$f +[a-z ]+ +false *$" "$E/features.txt")" = 1 || die "the feature $f is not false"; done
test "$(grep -c "^\[mcp_servers" "$CH/config.toml")" = 0 || die "the governed configuration defines an MCP server"
echo "governed configuration $CX: web_search disabled, ChatGPT sign-in only, approvals reviewer user, no MCP server, the $(echo $FEAT | wc -w | tr -d " ") features false"
echo "=== the launcher (Addendum 10 B5 item 3, Addendum 11 B3)"
cat > "$L" <<"LAUNCHER"
#!/bin/bash
# The governed Codex launcher: DEC-20261103-01 B3; DEC-20261108-03 Addendum 10 B5 item 3 and Addendum 11 B3;
# DEC-20261201-01 Addendum 1. It runs the governed build by full path, with CODEX_HOME set and with no key or
# token variable in its environment, and starts nothing unless that build prints codex-cli 0.167.0, no governed
# background server or updater runs, and the governed configuration shows daemon_auto_start and in_app_updates
# false.
set -u
export CODEX_HOME=/Users/michaeldaley/.codex-governed
unset GH_TOKEN GITHUB_TOKEN OPENAI_API_KEY CODEX_API_KEY ANTHROPIC_API_KEY
B=/Users/michaeldaley/builds/codex-governed-0.167.0/node_modules/.bin/codex
V=$("$B" --version 2>&1 | tail -1)
[ "$V" = "codex-cli 0.167.0" ] || { echo "codex-governed: STOP: the governed build prints: $V"; exit 1; }
N=$(pgrep -f "$CODEX_HOME/packages/app-server-daemon" | wc -l | tr -d " ")
[ "$N" = 0 ] || { echo "codex-governed: STOP: a governed background server or updater runs ($N)"; exit 1; }
F=$("$B" features list 2>/dev/null | grep -E "^(daemon_auto_start|in_app_updates) " | grep -c -E " false *$")
[ "$F" = 2 ] || { echo "codex-governed: STOP: daemon_auto_start and in_app_updates are not both false"; exit 1; }
exec "$B" "$@"
LAUNCHER
chmod 755 "$L"
test "$(h256 "$L")" = "$LX" || die "the launcher is not $LX"
V=$("$L" --version 2>&1 | tail -1); test "$V" = "codex-cli 0.167.0" || die "the launcher stopped or prints: $V"
NG=$(pgrep -f "$CH/packages/app-server-daemon" | wc -l | tr -d " "); test "$NG" = 0 || die "a governed background server or updater runs ($NG)"
echo "launcher $LX prints codex-cli 0.167.0; no governed background server or updater runs"
echo "=== the record of this run"
cp "$CH/config.toml" "$E/config.toml"; cp "$L" "$E/codex-governed"; cp "$G/package.json" "$G/package-lock.json" "$E/"
{ echo "macOS $(sw_vers -productVersion) build $(sw_vers -buildVersion)"; echo "node $(node --version) at $(command -v node); npm $(npm --version)"; echo "bun $RB $("$RB" --version) $("$RB" -e "process.stdout.write(Bun.revision)") $RX"; echo "codex $("$L" --version 2>&1 | tail -1)"; } > "$E/versions.txt"
(cd "$E" && shasum -a 256 codex-governed config.toml features.txt npm-install.log package-lock.json package.json versions.txt > MANIFEST.sha256)
CHG=0
echo "GOVERNED ENVIRONMENT REBUILT: launcher $LX; configuration $CX; Bun $RX; record $E, MANIFEST.sha256 $(h256 "$E/MANIFEST.sha256")"
echo "NEXT: sign the governed Codex in with your ChatGPT subscription, never an API key: $L login ; then $L login status must say you are logged in. Paste this whole output to the drafting assistant."
' || echo STOPPED
