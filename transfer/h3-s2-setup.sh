cd ~ && bash -ec '
# Run once, after the command of Addendum 1 B5 and after signing the governed Codex in. It makes the builder folder of
# H3 again and changes nothing else. If it stops after the line MAKING THE FOLDER, send the whole output to the
# drafting assistant before running anything else.
set -u
die() { echo "STOP: $1"; exit 1; }
h256() { shasum -a 256 "$1" | cut -c1-64; }
echo "=== H3: the builder folder of the second session, under DEC-20261201-01 Addendum 1 B6 (bash $BASH_VERSION)"
ME=/Users/michaeldaley; W=$ME/builds/h3-r1; D=$W/tui; TB=claude/awesome-cray-vqrzbt; BR=build/3b-h3-r1
B=af3099e187e8f87b9e751eade18f8641fd5ffd3c; HD=65883f2f137efc7eff2ea47bc0cee27975216d80
L=$ME/builds/codex-governed; LX=2b2735adbe0716568bcd346281113b3a3043da6c9f6f9cac03405f18d35f7c19
G=$ME/builds/codex-governed-0.167.0; JX=e14fc83739c13c1074b12bd1acce4010c893c7f6fbfc1593b4a31d74cabb57af; NX=030316ecfbb41f4e7946e584b0063ef333b7a36cd312ba349f2f6869e39b62cc
CH=$ME/.codex-governed; CFG=$CH/config.toml; CX=d97ca562845df7c5f5428e6ba97773e4036e86b7075d03deced0dc51c6adbfd4
RB=$ME/.bun/bin/bun; RX=35d20dd0263e5c950194434b925454fdfa9ba6e4467da960410fa05b08a7a5b5; RV=744846f844374847c902b5e7fd59b4342a51ef99
FEAT="multi_agent multi_agent_v2 image_generation goals browser_use browser_use_external browser_use_full_cdp_access in_app_browser skill_mcp_dependency_install tool_suggest in_app_local_automation daemon_auto_start in_app_updates plugins remote_plugin plugin_discovery_prefetch plugin_sharing apps computer_use hooks memories chronicle"
P1=builder-prompt-h3-codex-macbook.md; X1=3b6589907775c8b8fb8d9b13281171450b77ed4db4d0e00a578e7885aa2fd43f
P2=resume-h3-1-cleanup-wait.md; X2=285581fa4b594e79b3e8e54ed0b105d5bd62b63c46d7704038730d0422c29c2b
P3=DEC-20261201-01-addendum-1-reinstall.md; X3=66388d9a15aa76343266bd9bd37cfb8105935f6a8982ed20863f3c7500804d0f
P4=builder-prompt-h3-s2-codex-macbook.md; X4=1da054fef893e2974a4b16891231bf67c04cc19ba7bb44321126b24b92a2c59b
COPIES="pr/h3-halt-1-report.md:h3/delivery/h3-halt-1-report.md:29fe3a207676fd4846779ddc8fe28630e425eeba16cb81cad350af688c5391eb pr/h3-report-1.md:h3/delivery/h3-report.md:ff08c014c4b6735fde4315413c177a4e83592d9c890ce7562e75a73d473fe44d pr/pr-body.md:h3/delivery/pr-body.md:71459c3987337d147dcd7eda9dd6a60ffb243e93695c88fdd052d78b118f1a43 pr/pr-title.txt:h3/delivery/pr-title.txt:9be4d1dd2f9bb35f67c882abe356212331a9934f900819e52c9948bc5af84cdb first-session/evidence-SHA256.txt:h3/delivery/evidence-SHA256.txt:ff933a4b63bf64e02c179fcd105a3255bb6324b824705dcad3a8f174b88144d3 first-session/logs-index.txt:h3/delivery/logs-index.txt:72555b4450c07b7f99dad5024e86ae927d04a92a6e122dea0019470362d75d49 prompt/$P1:$P1:$X1 prompt/$P2:$P2:$X2 prompt/$P3:$P3:$X3 prompt/$P4:$P4:$X4"
ACTS="AGENTS.md:0879ede2d3b07e137d1f3d5f75c131285277b44e61f1305d3d0d59da64f1dbca docs/decisions/DEC-20261013-03-tests-4-6-ruling.md:249e80e8e76c2168495353128569b63eff7a7d1bd321fc26156b749a4a8a9cf7 docs/decisions/DEC-20261016-02-task46-correction.md:863f0b7bff5e7cc662bfc43084120d6fff39af07daa3117521bc85f887b8d3c9 docs/decisions/DEC-20261023-01-standing-build-rules.md:bafa95f9835c0d14d633ec882234b247ac3ff6841452a28d20332520f41a7ac5 docs/decisions/DEC-20261024-01-separation-pin-rule.md:fa0d114dbe3a37db38a7538e9a5c33da42755a47250d7ae4069233043c6ac85e docs/decisions/DEC-20261028-01-m22-checkpoint-closure.md:6f8f705fb9ea998a4029a240560c40cafb57ebe569494c53fee52d0d82db7c04 docs/decisions/DEC-20261102-02-hardening-builds.md:04342fa77200737b676e51c6523b9813665b3303150309025be40178d9699550 docs/decisions/DEC-20261104-02-hardening-f-and-task58.md:011fb63332bd6c85bec4f9a9ec8a52e6805230dda690519a7406afcd371528c5 docs/decisions/DEC-20261108-01-phase-3b-approval.md:319ba65b340696d66a655e21f648fed742a9c38bcbb1d876776abc27a27a9738 docs/decisions/DEC-20261108-02-phase-3b-builder-qualification.md:38ec4066f5c9487547befc81e00b80b69126d9140f1e66c0a8dcb35e5fe815ef docs/decisions/DEC-20261108-03-addendum-10-second-verdict.md:d90d48718bc4ea6056af6f011f797a78eddcfd14e7111f15f823085c4388bca0 docs/decisions/DEC-20261108-03-addendum-11-governed-build.md:e2d28cbd12485e9025c928403eb7beead9552ee378b023ddf5bc9e18febe00df docs/decisions/DEC-20261108-03-addendum-2-codex-harness.md:e04b54065b0f0bb465b2d14e14a39f3b31f9cb34a874f6f8210a7d7e74a8c1c1 docs/decisions/DEC-20261108-03-addendum-3-image-tool.md:f2a0ef1063379902935760d9517b68d532cabf6e24699cdebb789681f78ce15e docs/decisions/DEC-20261108-03-addendum-4-sandbox-halt.md:e817470aea6be2c176d4ae75856fd793ef982bd28c9eb793df9c9038a5c1dfbc docs/decisions/DEC-20261108-03-addendum-5-own-work.md:e86e94a62c7067e4656114afe1713c1478814ffe446d1ffcc8b788accfc3ff3d docs/decisions/DEC-20261108-03-addendum-6-names-in-text.md:24cef0ed5c968aa80ada586e473526d0f4f0b1de1331eba1d5a35051b1254ac9 docs/decisions/DEC-20261108-03-addendum-9-first-verdict.md:2381ba7b2b3778d4548b64120fe8198e3076e3c25fe28ce64965bf1c8fb902a0 docs/decisions/DEC-20261108-03-phase-3b-h1.md:10cdc674ce746568c963aa2c5c34c95a69d9960ea469438b044bfb5fe4b9e9de docs/decisions/DEC-20261108-04-addendum-1-corrections.md:90e2f541fd0a232390ca0554067a2de8b37f15c933016eafe40ebde2cd2eff17 docs/decisions/DEC-20261108-04-phase-3b-standing-commission.md:d373235e424bd7fbe4c1c5b1c5f4954eb1b02165db4e1365d9cfa1533aa93b29 docs/decisions/DEC-20261112-01-h1-records-and-merge.md:bc32595bc609e22fdff2712b3fb6e4744840e5f1330a38d3955ce684ea7bea49 docs/decisions/DEC-20261112-02-model-record.md:3151cb9e178e918f0c07f5a4eb9931fa9d529debedf0ad4d91f5999844883da7 docs/decisions/DEC-20261112-03-addendum-2-gate-repeat.md:829248f1e2557ddbcfd33d6456f7056bfce73a008791cb88caa9660a5d979d29 docs/decisions/DEC-20261113-01-h2-records-and-merge.md:41e27eafc24a2eef238c080d1374b90fbe22d609f4ef5cbb66e07cccb5b347a5 docs/decisions/DEC-20261114-01-madv-surface-release.md:6bffc2c18927b90f4b5042f312947e5d39853ca53404a58a51b4602eb45652b8 docs/decisions/DEC-20261115-02-addendum-3-phase-1-record-check.md:24f76dbb631d6058e81ccff93d3c9fecb11521b5a876c687ec0da1ee0f9e0a23 docs/decisions/DEC-20261115-02-phase-3b-m0.md:5d8bd4a446d8b3120bddbc34dc11a5fdf83e3a07d9efcd04fbd7b8efdad8d22b docs/decisions/DEC-20261123-01-addendum-1-environment-values-in-logs.md:5cd930a3f2dbb8f3a85c63cfba5ed95f8088418ee132e89872d57e63fad75666 docs/decisions/DEC-20261123-01-addendum-3-first-verdict.md:b7ff8171407289c4b4db9be9c76dfa049fdd8b0fe4f80076613f9aa6b48e43f7 docs/decisions/DEC-20261123-01-madv-surface-admission-records-and-m1.md:e0f08199567641f47eba567ac0653bfc8f1ed9315b3ddfca8074d535b294cb8e docs/decisions/DEC-20261125-01-m1-records-and-m2.md:3a6259589ad33fd82f207560ca81b138516b4ce967e38523ec592b35c4cce3ac docs/decisions/DEC-20261127-01-m2-records-and-m3.md:78e2bed03efd2e466a224f4186971d06c51e7fb85e0b22f0db0e639cd99a4d97 docs/decisions/DEC-20261129-01-m3-records-and-m4.md:c5da9b23faed303ae523e7d8e5ddd9132476c9d2488f359bc6a33247fa68f8c4 docs/decisions/DEC-20261201-01-m4-records-and-h3.md:80b79a44aaf9932b9d412e0ea1a6610fb00ea61a7943a5532c5eacc9331c66b4 docs/superpowers/plans/2026-09-19-phase-3b-live-tui-integration.md:a48bf5457bf17cf5d554e541c5bb3609efacf6ad170ad6e56950b829a4269ccc docs/superpowers/specs/2026-08-12-phase-3a-runtime-foundation-design.md:472f3179c20f7f41c0e3feb5a65842bf3774cf6df01e8684a3ea86dcd811bce0 docs/superpowers/specs/2026-09-19-phase-3b-live-tui-integration-design.md:da8f4c8c35f617898368b340d710188686c9dc9faf2b23c4a6b284c1bb4d93fc docs/verification/phase-3b-m4-build-log.md:c50bc6ae33f36a86b0dfefb0942a815a3befc29466414df3cd57c6710b73af24 docs/verification/phase-3b-m4-evidence.md:ddfb4426ab3e99ed68e1fa59f8e25df54c6d94138fcd79e33c430fefe241249f"
test -z "${CLAUDECODE:-}" || die "run this in a plain terminal, not inside an agent session"
test "$(uname -sm)" = "Darwin arm64" || die "run this on the MacBook"
for t in git jq shasum pbcopy pbpaste pgrep lsof; do command -v $t >/dev/null || die "$t not found"; done
case "$X3$X4" in *[!0-9a-f]*) die "a SHA-256 of the signed texts in this command is not set";; esac
test ${#X3} = 64 && test ${#X4} = 64 || die "a SHA-256 of the signed texts in this command is not set"
test ! -e "$W" || die "ALREADY EXISTS: $W; nothing was changed; send this output to the drafting assistant"
A="madv-"; A="/Users/michaeldaley/${A}harness"
BUSY=""; for p in $(lsof -a -d cwd -u "$(id -u)" -Fpn 2>/dev/null | awk -v a="$A" "/^p/{p=substr(\$0,2)} /^n/{d=substr(\$0,2); if (d==a || index(d, a \"/\")==1 || index(d, a \"-\")==1) print p}"); do c=$(ps -o ucomm= -p "$p" 2>/dev/null | tr -d " "); case "$c" in ""|zsh|-zsh|bash|-bash|sh|-sh|fish|-fish|login) ;; *) BUSY="$BUSY $c";; esac; done
NC=$(echo $BUSY | wc -w | tr -d " ")
NP=$(pgrep -f "$A" | wc -l | tr -d " ")
echo "programs working in them, idle shells not counted: $NC$BUSY; naming them: $NP"
test "$NC" = 0 && test "$NP" = 0 || die "stop what works in or names the madv-harness folders first"
HNM="her"; HNM="${HNM}mes"; HP="[${HNM:0:1}]${HNM:1}"
NH=$(ps -axo command= | grep -i -e "$HP" | grep -v -e chrome-devtools-mcp | wc -l | tr -d " ")
echo "processes naming $HNM, counts only: $NH"; test "$NH" = 0 || die "stop $HNM first by its launch agent: $NH processes name it (Addendum 1 B9)"
echo "=== the governed environment of Addendum 1 B5"
test "$(h256 "$L")" = "$LX" || die "the launcher is not $LX of Addendum 1 B5"
test "$(h256 "$G/node_modules/@openai/codex/bin/codex.js")" = "$JX" || die "codex.js is not that of Addendum 11 A5"
test "$(h256 "$G/node_modules/@openai/codex-darwin-arm64/vendor/aarch64-apple-darwin/bin/codex")" = "$NX" || die "the governed executable is not that of Addendum 11 A5"
test "$(h256 "$CFG")" = "$CX" || die "the governed configuration is not $CX of Addendum 1 B5"
V=$("$L" --version 2>&1 | tail -1); echo "launcher: $V"; test "$V" = "codex-cli 0.167.0" || die "the launcher stopped or is not codex-cli 0.167.0"
FL=$(mktemp) || die "cannot make a temporary file"
CODEX_HOME="$CH" "$G/node_modules/.bin/codex" features list > "$FL" 2>/dev/null || { rm -f "$FL"; die "features list failed"; }
for f in $FEAT; do test "$(grep -c -E "^$f +[a-z ]+ +false *$" "$FL")" = 1 || { rm -f "$FL"; die "the feature $f is not false"; }; done; rm -f "$FL"
LS=$(env -u OPENAI_API_KEY -u CODEX_API_KEY CODEX_HOME="$CH" "$G/node_modules/.bin/codex" login status 2>&1 | tail -1)
case "$LS" in *ChatGPT*) echo "governed sign-in: ChatGPT";; *) die "the governed Codex is not signed in with ChatGPT; run $L login first";; esac
NG=$(pgrep -f "$CH/packages/app-server-daemon" | wc -l | tr -d " "); test "$NG" = 0 || die "a governed background server or updater runs ($NG)"
n=0; if [ -d "$CH/sessions" ]; then for f in $(find "$CH/sessions" -type f -name "rollout-*.jsonl" | LC_ALL=C sort); do c=$(jq -r "select(.type==\"session_meta\") | .payload.cwd // empty" "$f" | head -1); if [ "$c" = "$W" ]; then n=$((n+1)); fi; done; fi
test "$n" = 0 || die "a governed session record already names $W"
echo "governed build 0.167.0, launcher $LX, configuration $CX, the $(echo $FEAT | wc -w | tr -d " ") features false, no background server, no session record in $W"
test "$(h256 "$RB")" = "$RX" && test "$("$RB" --version)" = 1.4.2 && test "$("$RB" -e "process.stdout.write(Bun.revision)")" = "$RV" || die "the Bun runtime is not 1.4.2 $RV $RX"
echo "Bun 1.4.2 $RV $RX; macOS $(sw_vers -productVersion) build $(sw_vers -buildVersion); node $(node --version 2>/dev/null); load: $(uptime | sed "s/.*load averages*: //")"
echo "=== MAKING THE FOLDER"
CHG=1
onexit() { rc=$?; if [ $rc -ne 0 ] && [ $CHG = 1 ]; then echo "STOPPED AFTER MAKING PART OF $W: send this whole output to the drafting assistant before running anything else"; fi; }
trap onexit EXIT
mkdir -p "$W/logs" "$W/pr" "$W/prompt" "$W/evidence" "$W/first-session"; chmod 700 "$W"
git clone -q https://github.com/MADVenturesLLC/madventures-tui.git "$D"
cd "$D"
case "$(git remote get-url origin)" in https://*) ;; *) die "origin is not https";; esac
git config user.name daley40-lab
git config user.email 293512385+daley40-lab@users.noreply.github.com
git fetch -q origin main "$BR:refs/remotes/origin/$BR" "$TB:refs/remotes/origin/$TB"
test "$(git rev-parse origin/main)" = "$B" || die "madventures-tui main is $(git rev-parse origin/main), not $B"
test "$(git rev-parse "origin/$BR")" = "$HD" || die "$BR on GitHub is not $HD"
git switch -q -c "$BR" --track "origin/$BR"
test "$(git rev-parse HEAD)" = "$HD" && test "$(git branch --show-current)" = "$BR" || die "HEAD is not $HD on $BR"
test "$(git rev-list --count "$B..HEAD")" = 11 || die "$HD is not 11 commits on $B"
test -z "$(git status --porcelain --untracked-files=all)" && test -z "$(git stash list)" || die "the clone is not clean"
for pair in $ACTS; do p=${pair%%:*}; test "$(git show "HEAD:$p" 2>/dev/null | shasum -a 256 | cut -c1-64)" = "${pair##*:}" || die "$p at $HD differs from the hash the builder prompt names"; done
echo "the $(echo $ACTS | wc -w | tr -d " ") authority files of the builder prompt match at $HD"
test "$(git show HEAD:docs/verification/phase-3b-h3-build-log.md | shasum -a 256 | cut -c1-64)" = f9c38928268b4a0d2e4636d28079ea768ac71637169a3c34eb9e36f1de6bd9ff || die "the build log at $HD is not that of Addendum 1 A1"
test "$(git show HEAD:docs/verification/phase-3b-h3-evidence.md | shasum -a 256 | cut -c1-64)" = eb40b6a16906cadadb9ac5c43339b2bac0927ea06d05442281616f1ee213871c || die "the evidence packet at $HD is not that of Addendum 1 A1"
test "$(git show HEAD:packages/supervisor/src/build.ts | shasum -a 256 | cut -c1-64)" = 85e963de3099f75deec235b4ea61871505de58602a8d0660c80e20b302356509 || die "build.ts at $HD is not the file line 30 pins"
echo "=== the signed texts and the first session copies, from the transfer branch"
for t in $COPIES; do dst=${t%%:*}; r=${t#*:}; src=${r%%:*}; x=${r##*:}
  TC=$(git log -1 --format=%H "origin/$TB" -- "transfer/$src"); test -n "$TC" || die "transfer/$src is not on $TB"
  git show "$TC:transfer/$src" > "$W/$dst"; test "$(h256 "$W/$dst")" = "$x" || die "$dst, from transfer/$src at $TC, is not $x"
  echo "$dst: $x"; done
(cd "$W/prompt" && shasum -a 256 "$P3" "$P1" "$P4" "$P2" > SHA256.txt)
chmod 444 "$W/prompt"/* "$W/first-session"/*; chmod 555 "$W/prompt" "$W/first-session"
(cd "$W/prompt" && shasum -a 256 -c --status SHA256.txt) && test "$(grep -c "" "$W/prompt/SHA256.txt")" = 4 || die "prompt/SHA256.txt does not pass"
test -z "$(ls -A "$W/logs")" && test -z "$(ls -A "$W/evidence")" || die "logs or evidence not empty"
pbcopy < "$W/prompt/$P4"
test "$(pbpaste | shasum -a 256 | cut -c1-64)" = "$X4" || die "clipboard differs from the prompt"
CHG=0
echo "SETUP OK: $D on $(git branch --show-current) at $(git rev-parse HEAD) as $(git config user.name); main $(git rev-parse origin/main); prompt SHA256.txt $(h256 "$W/prompt/SHA256.txt"); second-session prompt COPIED"
echo "NEXT: cd $W && $L -s workspace-write -a on-request ; type /mcp and confirm it lists no MCP server; then paste the prompt as your first message"
' || echo STOPPED
