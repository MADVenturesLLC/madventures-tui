cd ~ && bash -ec '
# Run once, on the MacBook, in a terminal that is not an agent session, after the filing pull request of C2 of
# DEC-20261210-01 has merged. It makes the builder folder of M6 and changes nothing else. If it stops after the
# line MAKING THE FOLDER, send the whole output to the drafting assistant before running anything else.
set -u
die() { echo "STOP: $1"; exit 1; }
h256() { shasum -a 256 "$1" | cut -c1-64; }
echo "=== M6: the builder folder, under DEC-20261210-01 B15 and B20 item 1 (bash $BASH_VERSION)"
ME=/Users/michaeldaley; W=$ME/builds/m6-r1; D=$W/tui; TB=claude/awesome-cray-vqrzbt; BR=build/3b-m6-r1
B=998bf121e7b83aeca6ed9c84618ccc632760dc82; B1=af3099e187e8f87b9e751eade18f8641fd5ffd3c; B2=890785108109294fb51302f39e736abdea27eb21; BT=12b57ae63b707582a7ea75ae7819f9e01fafee80
M=b8e39d52dcf85839332acfc612ebe8e6dcc109e5; M2=fd899d71656f163fecf33f42fc2e334fc314b4eb
SIX=".github/workflows/code-review.yml .github/workflows/verify.yml docs/decisions/DEC-20261201-01-addendum-1-reinstall.md docs/decisions/DEC-20261210-01-addendum-1-job-time-limits.md docs/decisions/DEC-20261210-01-h3-records-and-m6.md docs/verification/phase-3a-correction-rounds.md"
L=$ME/builds/codex-governed; LX=2b2735adbe0716568bcd346281113b3a3043da6c9f6f9cac03405f18d35f7c19
G=$ME/builds/codex-governed-0.167.0; JX=e14fc83739c13c1074b12bd1acce4010c893c7f6fbfc1593b4a31d74cabb57af; NX=030316ecfbb41f4e7946e584b0063ef333b7a36cd312ba349f2f6869e39b62cc
CH=$ME/.codex-governed; CFG=$CH/config.toml; CX=ff6ec0e8d58d89ec66971b253d7db6cfc390908069b19b44257728dab8c9cc66
RD=$ME/.bun/bin; RB=$RD/bun; RX=35d20dd0263e5c950194434b925454fdfa9ba6e4467da960410fa05b08a7a5b5; RV=744846f844374847c902b5e7fd59b4342a51ef99
FEAT="multi_agent multi_agent_v2 image_generation goals browser_use browser_use_external browser_use_full_cdp_access in_app_browser skill_mcp_dependency_install tool_suggest in_app_local_automation daemon_auto_start in_app_updates plugins remote_plugin plugin_discovery_prefetch plugin_sharing apps computer_use hooks memories chronicle"
P1=builder-prompt-m6-codex-macbook.md; X1=e83adc1506ee0ab713a87ac6f1fba63bf4004c675ce81f3c560200611ef3b9f3
MAIN="DEC-20261210-01-h3-records-and-m6.md:a1798c0902d974acbc2ee67e64e2fbf0a93124588f6beffdd2e2ea5f29564873 DEC-20261210-01-addendum-1-job-time-limits.md:0982407ccddd3a5e9e15f0ef65ccfa74754331a317493bab134850b298d00071 DEC-20261201-01-addendum-1-reinstall.md:66388d9a15aa76343266bd9bd37cfb8105935f6a8982ed20863f3c7500804d0f"
ACTS="AGENTS.md:0879ede2d3b07e137d1f3d5f75c131285277b44e61f1305d3d0d59da64f1dbca docs/decisions/DEC-20261013-03-tests-4-6-ruling.md:249e80e8e76c2168495353128569b63eff7a7d1bd321fc26156b749a4a8a9cf7 docs/decisions/DEC-20261016-02-task46-correction.md:863f0b7bff5e7cc662bfc43084120d6fff39af07daa3117521bc85f887b8d3c9 docs/decisions/DEC-20261023-01-standing-build-rules.md:bafa95f9835c0d14d633ec882234b247ac3ff6841452a28d20332520f41a7ac5 docs/decisions/DEC-20261024-01-separation-pin-rule.md:fa0d114dbe3a37db38a7538e9a5c33da42755a47250d7ae4069233043c6ac85e docs/decisions/DEC-20261028-01-m22-checkpoint-closure.md:6f8f705fb9ea998a4029a240560c40cafb57ebe569494c53fee52d0d82db7c04 docs/decisions/DEC-20261102-02-hardening-builds.md:04342fa77200737b676e51c6523b9813665b3303150309025be40178d9699550 docs/decisions/DEC-20261104-02-hardening-f-and-task58.md:011fb63332bd6c85bec4f9a9ec8a52e6805230dda690519a7406afcd371528c5 docs/decisions/DEC-20261108-01-phase-3b-approval.md:319ba65b340696d66a655e21f648fed742a9c38bcbb1d876776abc27a27a9738 docs/decisions/DEC-20261108-02-phase-3b-builder-qualification.md:38ec4066f5c9487547befc81e00b80b69126d9140f1e66c0a8dcb35e5fe815ef docs/decisions/DEC-20261108-03-addendum-10-second-verdict.md:d90d48718bc4ea6056af6f011f797a78eddcfd14e7111f15f823085c4388bca0 docs/decisions/DEC-20261108-03-addendum-11-governed-build.md:e2d28cbd12485e9025c928403eb7beead9552ee378b023ddf5bc9e18febe00df docs/decisions/DEC-20261108-03-addendum-2-codex-harness.md:e04b54065b0f0bb465b2d14e14a39f3b31f9cb34a874f6f8210a7d7e74a8c1c1 docs/decisions/DEC-20261108-03-addendum-3-image-tool.md:f2a0ef1063379902935760d9517b68d532cabf6e24699cdebb789681f78ce15e docs/decisions/DEC-20261108-03-addendum-4-sandbox-halt.md:e817470aea6be2c176d4ae75856fd793ef982bd28c9eb793df9c9038a5c1dfbc docs/decisions/DEC-20261108-03-addendum-5-own-work.md:e86e94a62c7067e4656114afe1713c1478814ffe446d1ffcc8b788accfc3ff3d docs/decisions/DEC-20261108-03-addendum-6-names-in-text.md:24cef0ed5c968aa80ada586e473526d0f4f0b1de1331eba1d5a35051b1254ac9 docs/decisions/DEC-20261108-03-addendum-9-first-verdict.md:2381ba7b2b3778d4548b64120fe8198e3076e3c25fe28ce64965bf1c8fb902a0 docs/decisions/DEC-20261108-03-phase-3b-h1.md:10cdc674ce746568c963aa2c5c34c95a69d9960ea469438b044bfb5fe4b9e9de docs/decisions/DEC-20261108-04-addendum-1-corrections.md:90e2f541fd0a232390ca0554067a2de8b37f15c933016eafe40ebde2cd2eff17 docs/decisions/DEC-20261108-04-phase-3b-standing-commission.md:d373235e424bd7fbe4c1c5b1c5f4954eb1b02165db4e1365d9cfa1533aa93b29 docs/decisions/DEC-20261112-01-h1-records-and-merge.md:bc32595bc609e22fdff2712b3fb6e4744840e5f1330a38d3955ce684ea7bea49 docs/decisions/DEC-20261112-02-model-record.md:3151cb9e178e918f0c07f5a4eb9931fa9d529debedf0ad4d91f5999844883da7 docs/decisions/DEC-20261112-03-addendum-2-gate-repeat.md:829248f1e2557ddbcfd33d6456f7056bfce73a008791cb88caa9660a5d979d29 docs/decisions/DEC-20261113-01-h2-records-and-merge.md:41e27eafc24a2eef238c080d1374b90fbe22d609f4ef5cbb66e07cccb5b347a5 docs/decisions/DEC-20261114-01-madv-surface-release.md:6bffc2c18927b90f4b5042f312947e5d39853ca53404a58a51b4602eb45652b8 docs/decisions/DEC-20261115-02-addendum-3-phase-1-record-check.md:24f76dbb631d6058e81ccff93d3c9fecb11521b5a876c687ec0da1ee0f9e0a23 docs/decisions/DEC-20261115-02-phase-3b-m0.md:5d8bd4a446d8b3120bddbc34dc11a5fdf83e3a07d9efcd04fbd7b8efdad8d22b docs/decisions/DEC-20261123-01-addendum-1-environment-values-in-logs.md:5cd930a3f2dbb8f3a85c63cfba5ed95f8088418ee132e89872d57e63fad75666 docs/decisions/DEC-20261123-01-addendum-3-first-verdict.md:b7ff8171407289c4b4db9be9c76dfa049fdd8b0fe4f80076613f9aa6b48e43f7 docs/decisions/DEC-20261123-01-madv-surface-admission-records-and-m1.md:e0f08199567641f47eba567ac0653bfc8f1ed9315b3ddfca8074d535b294cb8e docs/decisions/DEC-20261125-01-m1-records-and-m2.md:3a6259589ad33fd82f207560ca81b138516b4ce967e38523ec592b35c4cce3ac docs/decisions/DEC-20261127-01-m2-records-and-m3.md:78e2bed03efd2e466a224f4186971d06c51e7fb85e0b22f0db0e639cd99a4d97 docs/decisions/DEC-20261129-01-m3-records-and-m4.md:c5da9b23faed303ae523e7d8e5ddd9132476c9d2488f359bc6a33247fa68f8c4 docs/decisions/DEC-20261201-01-m4-records-and-h3.md:80b79a44aaf9932b9d412e0ea1a6610fb00ea61a7943a5532c5eacc9331c66b4 docs/superpowers/plans/2026-09-19-phase-3b-live-tui-integration.md:a48bf5457bf17cf5d554e541c5bb3609efacf6ad170ad6e56950b829a4269ccc docs/superpowers/specs/2026-08-12-phase-3a-runtime-foundation-design.md:472f3179c20f7f41c0e3feb5a65842bf3774cf6df01e8684a3ea86dcd811bce0 docs/superpowers/specs/2026-09-19-phase-3b-live-tui-integration-design.md:da8f4c8c35f617898368b340d710188686c9dc9faf2b23c4a6b284c1bb4d93fc docs/verification/phase-3b-m4-build-log.md:c50bc6ae33f36a86b0dfefb0942a815a3befc29466414df3cd57c6710b73af24 docs/verification/phase-3b-m4-evidence.md:ddfb4426ab3e99ed68e1fa59f8e25df54c6d94138fcd79e33c430fefe241249f docs/verification/phase-3b-h3-build-log.md:a6d0a542f535e971fb6d7d0dfd2dfd1f3a374faba96b6e7b2bed807137cece28 docs/verification/phase-3b-h3-evidence.md:92c5506fc8a5630eab095591b9fbdc8ae931ce7fd29618c7a94c44fc201691bd"
test -z "${CLAUDECODE:-}${CODEX_SANDBOX:-}${CODEX_SANDBOX_NETWORK_DISABLED:-}" || die "run this in a plain terminal, not inside an agent session"
test "$(uname -sm)" = "Darwin arm64" || die "run this on the MacBook"
for t in git jq shasum pbcopy pbpaste pgrep lsof readlink; do command -v $t >/dev/null || die "$t not found"; done
case "$X1" in *[!0-9a-f]*) die "the SHA-256 of the signed prompt in this command is not set";; esac
test ${#X1} = 64 || die "the SHA-256 of the signed prompt in this command is not set"
test "$(echo $ACTS | wc -w | tr -d " ")" = 42 || die "the list of authority hashes in this command is not the 42 that AUTHORITY names at the base"
test ! -e "$W" && test ! -L "$W" || die "ALREADY EXISTS: $W; nothing was changed; send this output to the drafting assistant"
A="madv-"; A="/Users/michaeldaley/${A}harness"
BUSY=""; for p in $(lsof -a -d cwd -u "$(id -u)" -Fpn 2>/dev/null | awk -v a="$A" "/^p/{p=substr(\$0,2)} /^n/{d=substr(\$0,2); if (d==a || index(d, a \"/\")==1 || index(d, a \"-\")==1) print p}"); do c=$(ps -o ucomm= -p "$p" 2>/dev/null | tr -d " "); case "$c" in ""|zsh|-zsh|bash|-bash|sh|-sh|fish|-fish|login) ;; *) BUSY="$BUSY $c";; esac; done
NC=$(echo $BUSY | wc -w | tr -d " ")
NP=$(pgrep -f "$A" | wc -l | tr -d " ")
echo "programs working in them, idle shells not counted: $NC$BUSY; naming them: $NP"
test "$NC" = 0 && test "$NP" = 0 || die "stop what works in or names the madv-harness folders first"
HNM="her"; HNM="${HNM}mes"; HP="[${HNM:0:1}]${HNM:1}"
NH=$(ps -axo command= | grep -i -e "$HP" | grep -v -e chrome-devtools-mcp | wc -l | tr -d " ")
echo "processes naming $HNM, counts only: $NH, recorded; this command uses no decivantiq credential and does not stop for it (DEC-20261129-01 B14; DEC-20261210-01 B19 and Addendum 2 B5)"
echo "=== the governed environment of DEC-20261201-01 Addendum 1 B5, with the configuration of DEC-20261210-01 Addendum 2 B1 and the link of DEC-20261210-01 B9 item 5"
test "$(h256 "$L")" = "$LX" || die "the launcher is not $LX of Addendum 1 B5"
test "$(h256 "$G/node_modules/@openai/codex/bin/codex.js")" = "$JX" || die "codex.js is not that of Addendum 11 A5"
test "$(h256 "$G/node_modules/@openai/codex-darwin-arm64/vendor/aarch64-apple-darwin/bin/codex")" = "$NX" || die "the governed executable is not that of Addendum 11 A5"
test "$(h256 "$CFG")" = "$CX" || die "the governed configuration is not $CX of DEC-20261210-01 Addendum 2 B1"
V=$("$L" --version 2>&1 | tail -1); echo "launcher: $V"; test "$V" = "codex-cli 0.167.0" || die "the launcher stopped or is not codex-cli 0.167.0"
FL=$(mktemp) || die "cannot make a temporary file"
CODEX_HOME="$CH" "$G/node_modules/.bin/codex" features list > "$FL" 2>/dev/null || { rm -f "$FL"; die "features list failed"; }
for f in $FEAT; do test "$(grep -c -E "^$f +[a-z ]+ +false *$" "$FL")" = 1 || { rm -f "$FL"; die "the feature $f is not false"; }; done; rm -f "$FL"
LS=$(env -u OPENAI_API_KEY -u CODEX_API_KEY CODEX_HOME="$CH" "$G/node_modules/.bin/codex" login status 2>&1 | tail -1)
case "$LS" in *ChatGPT*) echo "governed sign-in: ChatGPT";; *) die "the governed Codex is not signed in with ChatGPT; run $L login first";; esac
NG=$(pgrep -f "$CH/packages/app-server-daemon" | wc -l | tr -d " "); test "$NG" = 0 || die "a governed background server or updater runs ($NG)"
n=0; for SD in "$CH/sessions" "$CH/archived_sessions"; do if [ -d "$SD" ]; then for f in $(find "$SD" -type f -name "rollout-*.jsonl" | LC_ALL=C sort); do c=$(jq -r "select(.type==\"session_meta\") | .payload.cwd // empty" "$f" | head -1); if [ "$c" = "$W" ]; then n=$((n+1)); fi; done; fi; done
test "$n" = 0 || die "a governed session record already names $W"
echo "governed build 0.167.0, launcher $LX, configuration $CX, the $(echo $FEAT | wc -w | tr -d " ") features false, no background server, no session record in $W"
test "$(h256 "$RB")" = "$RX" && test "$("$RB" --version)" = 1.4.2 && test "$("$RB" -e "process.stdout.write(Bun.revision)")" = "$RV" || die "the Bun runtime is not 1.4.2 $RV $RX"
test -L "$RD/bunx" && test "$(readlink "$RD/bunx")" = bun && test "$(cd "$RD" && shasum -a 256 bunx | cut -c1-64)" = "$RX" || die "$RD/bunx is not the link to bun of DEC-20261210-01 B9 item 5"
echo "Bun 1.4.2 $RV $RX, bunx a link to bun; macOS $(sw_vers -productVersion) build $(sw_vers -buildVersion); node $(node --version 2>/dev/null); load: $(uptime | sed "s/.*load averages*: //")"
echo "=== MAKING THE FOLDER"
CHG=1
onexit() { rc=$?; if [ $rc -ne 0 ] && [ $CHG = 1 ]; then echo "STOPPED AFTER MAKING PART OF $W: send this whole output to the drafting assistant before running anything else"; fi; }
trap onexit EXIT
mkdir -p "$W/logs" "$W/pr" "$W/prompt" "$W/evidence"; chmod 700 "$W"
git clone -q https://github.com/MADVenturesLLC/madventures-tui.git "$D"
cd "$D"
case "$(git remote get-url origin)" in https://*) ;; *) die "origin is not https";; esac
git config user.name daley40-lab
git config user.email 293512385+daley40-lab@users.noreply.github.com
git fetch -q origin main "$TB:refs/remotes/origin/$TB" || die "cannot fetch main and $TB from GitHub"
test "$(git rev-parse origin/main)" = "$M" || die "madventures-tui main is $(git rev-parse origin/main), not $M, the merge of the filing pull request"
test "$(git rev-parse "$M^1")" = "$B" && test "$(git rev-parse "$M^2")" = "$M2" || die "the parents of $M are not $B and $M2"
test "$(git rev-parse "$B^1")" = "$B1" && test "$(git rev-parse "$B^2")" = "$B2" && test "$(git rev-parse "$B^{tree}")" = "$BT" || die "$B is not the merge of H3 that DEC-20261210-01 A13 item 7 records"
test "$(git diff --name-only "$B" "$M" | tr "\n" " " | sed "s/ $//")" = "$SIX" || die "main changes more than the six filed paths since $B"
RH=$(git ls-remote --heads origin "refs/heads/$BR") || die "cannot list the branches of origin"; test -z "$RH" || die "$BR already exists on GitHub"
for pair in $ACTS; do p=${pair%%:*}; test "$(git show "$B:$p" 2>/dev/null | shasum -a 256 | cut -c1-64)" = "${pair##*:}" || die "$p at $B differs from the hash the builder prompt names"; done
echo "the $(echo $ACTS | wc -w | tr -d " ") authority files of the builder prompt match at $B, and main does not change them"
git switch -q -c "$BR" "$B"
test "$(git rev-parse HEAD)" = "$B" && test "$(git branch --show-current)" = "$BR" || die "HEAD is not $B on $BR"
test -z "$(git status --porcelain --untracked-files=all)" && test -z "$(git stash list)" || die "the clone is not clean"
test ! -e docs/verification/phase-3b-m6-build-log.md && test ! -e docs/verification/phase-3b-m6-evidence.md || die "the base already has a path M6 creates"
test "$(ls apps/madbridge/src/tui/live | tr "\n" " ")" = "composition.ts line-buffer.ts managed-settings.ts projection.ts retention.ts session-control.ts settings-sources.ts subscribe.ts " || die "apps/madbridge/src/tui/live is not the eight files of the base"
test "$(git show HEAD:packages/supervisor/src/build.ts | shasum -a 256 | cut -c1-64)" = 6008fbf34221558b40698831460c34dd516c1580ce7d9cacc49d298b3c7f7287 || die "build.ts at $B is not the file line 30 of harness-separation pins"
test "$(git show HEAD:apps/madbridge/src/commands/start.ts | shasum -a 256 | cut -c1-64)" = 768083737e6890a3335ada367577e191d0e330386f06a9ed1a63a19afc79fa49 || die "start.ts at $B is not the placeholder of DEC-20261210-01 A15 item 7"
echo "=== the three texts of main and the signed prompt"
for t in $MAIN; do nm=${t%%:*}; git show "origin/main:docs/decisions/$nm" > "$W/prompt/$nm"; test "$(h256 "$W/prompt/$nm")" = "${t##*:}" || die "docs/decisions/$nm at $M is not ${t##*:}"; echo "$nm: ${t##*:}"; done
TC=$(git log -1 --format=%H "origin/$TB" -- "transfer/$P1"); test -n "$TC" || die "transfer/$P1 is not on $TB"
git cat-file -e "$TC:transfer/$P1" 2>/dev/null || die "transfer/$P1 was deleted at $TC"; git show "$TC:transfer/$P1" > "$W/prompt/$P1"; test "$(h256 "$W/prompt/$P1")" = "$X1" || die "transfer/$P1 at $TC is not the signed prompt $X1"
echo "$P1 from $TC: $X1"
(cd "$W/prompt" && shasum -a 256 DEC-20261210-01-h3-records-and-m6.md DEC-20261210-01-addendum-1-job-time-limits.md DEC-20261201-01-addendum-1-reinstall.md "$P1" > SHA256.txt)
chmod 444 "$W/prompt"/*; chmod 555 "$W/prompt"
(cd "$W/prompt" && shasum -a 256 -c --status SHA256.txt) && test "$(grep -c "" "$W/prompt/SHA256.txt")" = 4 && test "$(ls -A "$W/prompt" | wc -l | tr -d " ")" = 5 || die "prompt/SHA256.txt does not pass"
test -z "$(ls -A "$W/logs")" && test -z "$(ls -A "$W/pr")" && test -z "$(ls -A "$W/evidence")" || die "logs, pr or evidence not empty"
pbcopy < "$W/prompt/$P1"
test "$(pbpaste | shasum -a 256 | cut -c1-64)" = "$X1" || die "clipboard differs from the prompt"
CHG=0
echo "SETUP OK: $D on $(git branch --show-current) at $(git rev-parse HEAD) as $(git config user.name); main $(git rev-parse origin/main); prompt SHA256.txt $(h256 "$W/prompt/SHA256.txt"); builder prompt COPIED"
echo "NEXT: cd $W && $L -s workspace-write -a on-request ; type /mcp and confirm it lists no MCP server; then paste the prompt as your first message"
' || echo STOPPED
