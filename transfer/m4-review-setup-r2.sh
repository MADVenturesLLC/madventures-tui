cd ~ && bash -ec '
set -u
die() { echo "STOP: $1"; exit 1; }
h256() { shasum -a 256 "$1" | cut -c1-64; }
hex64() { case "$1" in ""|*[!0-9a-f]*) return 1;; esac; test ${#1} -eq 64; }
lsa() { LC_ALL=C ls -A "$1" | grep -vx -e .DS_Store || true; }
nof() { test -z "$(find "$1" -mindepth 1 ! -type f ! -type d | head -n 1)"; }
cpx() { cp -R "$1" "$2" && find "$2" -name .DS_Store -type f -exec rm -f {} +; }
echo "=== M4 Tier-2 review (DEC-20261129-01 B17 item 2 and B26): the review folder, version 2 (bash $BASH_VERSION)"
RP=review-prompt-m4-antigravity-r1.md; XRP=7ae17c9f96620f9cd1b6adac6135ee6aa386219df23c88096a3f910a3b268e8f
R=MADVenturesLLC/madventures-tui; G="env -u GH_TOKEN -u GITHUB_TOKEN gh"; N=260; BR=build/3b-m4-r1; TB=claude/awesome-cray-vqrzbt
D=/Users/michaeldaley/builds/review-m4-r1; RPT=/Users/michaeldaley/builds/review-m4-r1.md; KF=/Users/michaeldaley/.secrets/minimax-mplan.key
W=/Users/michaeldaley/builds/m4-r1; E5S=/Users/michaeldaley/builds/m4-record-check/check-20261130T163442Z; E6S=/Users/michaeldaley/builds/m4-founder-break/run-20261130T163442Z; B25M=/Users/michaeldaley/builds/m4-b25-macbook-6ac5b5eb
UH=michaeldaley@michaeldaley-z890-pro-rs-wifi-white; UB=/home/michaeldaley/builds/m4-b25-ubuntu-6ac5b5eb
H=6ac5b5eb8633deb02230935b5190f2f7229b40d8; B=97b8b4c67a4170c942dc1c3db96379783f718773; BP=afa547eba09f7bef7186a4c1b50eb31051520504; TBC=3b5467187fb3bf214fe8f09ba03a68213182a5b0
C10="3dfb6681e998f52cb1c787b75a93afe468cd9ae8 7ec47abee9d517d8ad8537650fbdf356561b850d f6d848c76b2966ef68d8f1cdc447f8ce3b55a897 0f0b38b48d0d0b2515b4453b8f770fdedbd188e3 043aa9cce28b9f504a24f56ef11718d0e0dab6d0 e332d5998ff9d9a0be5deca1ec2007dcbda4fcdc 3ab6aebd975bff7b725a7d8e1d49aa0f666915da 9af24481170c15f13467e7f4a1e9e488ed494777 24288cf4e653c41c18c44f16cdb2f47cff6b0337 6ac5b5eb8633deb02230935b5190f2f7229b40d8"
XPD=0ff4385b07e837c88fef3f7e7ebc1553dc36f5a8785b75ad86e98e9f603bdb49; XPB=af728bcbefd11a3fea1f2bc571cbdd2d42869c164e6c8215cec7b4e02ce19d37; XPT=259376c0ef8b953ebc4ec66642dbf8daf775f82e55b606c403043881138323e4
XR=1831d100695b25fd1909f8a2e54d53e0d556e9d7f39f8f9792687cd16c426de7; HR1=7a9e3a20d2f8d5b006b694f753ecc8cf979c6027fb9835411251781149ebfd62; HR2=4bc39ff7b39465167f1201df79f202f278116099c73c8005a12520cc3af8dc26
XLI=7303d44f6ce9b632e7877f344c0e2cda3e4402db5848e22f52dc73b86b36ea4e; L863=863-final-custody.log; X863=cc1a1713f291422d7fbfaa8ffb5c336c2d4cfd9c6855e47a2267b861ace758a7; XE=2a915cfbb3a3b58cd68acae7b18ff83ca6a5b6e080d2ae0424c99a5546571137
XE3=5553c386ba29b29585adc80aa25ba0cd4e44d8a37b939fd8070261c6e5558a97; XE4=fc611d2500ef4dd3ebb8413889110c223725b454d662fbb6814a5626b6e8a946
XM5=10e3dd0050fd6c628cd07cb99726f4e6c47736ebd5add56cbbf1badb12d3aa67; XCK=6f8c6dff7d78d008e0e50840963e8023bc00fd13596a98fa1af33ac196784e8e; XB4T=11cda3ed68a693eff01682da6cd518b70b11afb1835f60b5bae284b71b98e7db
XSLT=420e4207610eb73ced3cdc3ff45a84315ea0d7bb0a5aa9a0d9e54af20f1331a9; XST=80700c44c33449427c55c2bb794c24bbb260b133fea504c279619a8acaddf746
XM6=6fdd596038fcdcf80a8cc32ba276f34ea7f9f32552add955a69b2a4fbd382dae; XBR=ab35af642a5ccff47eb09da1b6afd603f0546e61165e435a858e2c76f3d40d5f
PRL="m4-halt-1-report.md m4-halt-2-report.md m4-report.md pr-body.md pr-title.txt "
BPL="SHA256.txt builder-prompt-m4-codex-macbook.md resume-m4-1-declined-breaks.md resume-m4-2-close-ordering.md "
EVL="SHA256.txt approval-client.jsonl attestation-deadlines.jsonl authentication-and-attestation.jsonl continuous-identity.jsonl eligibility-and-capability.jsonl governance-controls.jsonl guard-and-local-controls.jsonl health-barrier.jsonl malformed-frames.jsonl paused-writer.jsonl sanitized-export.jsonl "
B25L="001-install.log 002-tsc.log 003-bare-bun-test.log "
E5L="MANIFEST.sha256 b4-count.mjs b4.txt check.txt h2-record-check.mjs selftest-records selftest.txt store-locate.mjs store-locate.txt "
E6P="5b.patch 6.1.patch 6.11.patch 6.12.patch 6.2.patch 6.5.patch 6.7d.patch 6.7e.patch 6.8.patch 6.9a.patch 7.1.patch 7.4.patch 7.6.patch 7.6b.patch 7.7.patch "
E6D="5b 6.1 6.11 6.12 6.2 6.5 6.7d 6.7e 6.8 6.9a 7.1 7.4 7.6 7.6b 7.7 install.log "
E6F="break.diff broken-test.log restore.txt restored-test.log waits.log "
E6O="6.9a 6.11 6.5 6.7d 6.7e 6.8 6.12 5b 6.1 6.2 7.1 7.4 7.6 7.6b 7.7"
CIX="Analyze (actions);Analyze (javascript-typescript);Analyze (python);CodeQL;Verify;Verify (macOS);attribution-shape;code-review;fork-pr-notice;tui-chaos (macOS);tui-chaos (ubuntu-24.04);validate-code-review;"
MAINT="
decisions DEC-20261129-01-m3-records-and-m4.md c5da9b23faed303ae523e7d8e5ddd9132476c9d2488f359bc6a33247fa68f8c4
decisions DEC-20261127-01-m2-records-and-m3.md 78e2bed03efd2e466a224f4186971d06c51e7fb85e0b22f0db0e639cd99a4d97
verification phase-3b-m3-build-log.md 5ec6ecb6ce20312da032c5ce7a1f7f565bacb30643ee3ebf8f1668501050e5cb
verification phase-3b-m3-evidence.md 6bdc7fa2a766a2f6788cccbc092cfdfcd8fda359c7a114fc4af4c5799020e91b
decisions DEC-20261125-01-m1-records-and-m2.md 3a6259589ad33fd82f207560ca81b138516b4ce967e38523ec592b35c4cce3ac
decisions DEC-20261123-01-madv-surface-admission-records-and-m1.md e0f08199567641f47eba567ac0653bfc8f1ed9315b3ddfca8074d535b294cb8e
decisions DEC-20261123-01-addendum-1-environment-values-in-logs.md 5cd930a3f2dbb8f3a85c63cfba5ed95f8088418ee132e89872d57e63fad75666
decisions DEC-20261123-01-addendum-2-pty-echo.md f524cb055c363c57dbcaf25dc037645989d453a942f3ce120c7083735e6cc52c
decisions DEC-20261123-01-addendum-3-first-verdict.md b7ff8171407289c4b4db9be9c76dfa049fdd8b0fe4f80076613f9aa6b48e43f7
decisions DEC-20261108-04-phase-3b-standing-commission.md d373235e424bd7fbe4c1c5b1c5f4954eb1b02165db4e1365d9cfa1533aa93b29
decisions DEC-20261108-04-addendum-1-corrections.md 90e2f541fd0a232390ca0554067a2de8b37f15c933016eafe40ebde2cd2eff17
decisions DEC-20261119-02-managed-settings-branch.md 4149189677cccac7feedc948efdd217e8cdcc7c620cb11062832a718f976e9c7
decisions DEC-20261015-05-phase-3a-process.md 7cecc6c1d08a2a199bc12b1677e77641fd6b9757df2f17351602e58bebd19e43
decisions DEC-20261108-01-phase-3b-approval.md 319ba65b340696d66a655e21f648fed742a9c38bcbb1d876776abc27a27a9738
decisions DEC-20261102-01-phase-3a-carried-items.md 572f0d4ad9d901994f39884c456c67b3449504da192b06b6f6ba975ef1169866
decisions DEC-20261022-01-tasks-24-25-execution-authorization.md 1022b96143b0e5f27c5c3b755657267c111498edd292bea7c264bb2d090df168
decisions DEC-20261015-03-m20-checkpoint-closure.md e4148fde243d15508513fbf22b58584c519d1d842ca7fefb016d266bf6f08f61
decisions DEC-20261020-01-phase-3a-order-and-records.md e5299202a83ad37e11fd619231422b41fc43779308531b62ae6a5cf06ee3c6b7
decisions DEC-20261027-01-m22-execution-authorization.md 86f1374492a833ce87ebdf81293c59e8805c547d8bc29e1aa682b17a769bcd8b
decisions DEC-20261024-01-separation-pin-rule.md fa0d114dbe3a37db38a7538e9a5c33da42755a47250d7ae4069233043c6ac85e
decisions DEC-20261112-02-model-record.md 3151cb9e178e918f0c07f5a4eb9931fa9d529debedf0ad4d91f5999844883da7
decisions DEC-20261108-02-phase-3b-builder-qualification.md 38ec4066f5c9487547befc81e00b80b69126d9140f1e66c0a8dcb35e5fe815ef
decisions DEC-20261108-03-phase-3b-h1.md 10cdc674ce746568c963aa2c5c34c95a69d9960ea469438b044bfb5fe4b9e9de
decisions DEC-20261108-03-addendum-2-codex-harness.md e04b54065b0f0bb465b2d14e14a39f3b31f9cb34a874f6f8210a7d7e74a8c1c1
decisions DEC-20261108-03-addendum-3-image-tool.md f2a0ef1063379902935760d9517b68d532cabf6e24699cdebb789681f78ce15e
decisions DEC-20261108-03-addendum-4-sandbox-halt.md e817470aea6be2c176d4ae75856fd793ef982bd28c9eb793df9c9038a5c1dfbc
decisions DEC-20261108-03-addendum-5-own-work.md e86e94a62c7067e4656114afe1713c1478814ffe446d1ffcc8b788accfc3ff3d
decisions DEC-20261108-03-addendum-6-names-in-text.md 24cef0ed5c968aa80ada586e473526d0f4f0b1de1331eba1d5a35051b1254ac9
decisions DEC-20261108-03-addendum-10-second-verdict.md d90d48718bc4ea6056af6f011f797a78eddcfd14e7111f15f823085c4388bca0
decisions DEC-20261108-03-addendum-11-governed-build.md e2d28cbd12485e9025c928403eb7beead9552ee378b023ddf5bc9e18febe00df
decisions DEC-20261115-01-madv-surface-0.1.1-records.md 5bf1d2353fa44fd4c346ce0207286eaba0726e42fb4314af4c2fb2aa5fe5ccd6
decisions DEC-20261115-02-phase-3b-m0.md 5d8bd4a446d8b3120bddbc34dc11a5fdf83e3a07d9efcd04fbd7b8efdad8d22b
decisions DEC-20261115-02-addendum-3-phase-1-record-check.md 24f76dbb631d6058e81ccff93d3c9fecb11521b5a876c687ec0da1ee0f9e0a23
decisions DEC-20261115-02-addendum-4-key-check-and-clause-1.md 45131b839e0365a83462b3ee297007789ffe11cefc1a545a96784b85a1012bf4
decisions DEC-20261112-03-addendum-2-gate-repeat.md 829248f1e2557ddbcfd33d6456f7056bfce73a008791cb88caa9660a5d979d29
decisions DEC-20261102-02-hardening-builds.md 04342fa77200737b676e51c6523b9813665b3303150309025be40178d9699550
decisions DEC-20261028-01-m22-checkpoint-closure.md 6f8f705fb9ea998a4029a240560c40cafb57ebe569494c53fee52d0d82db7c04
decisions DEC-20261023-01-standing-build-rules.md bafa95f9835c0d14d633ec882234b247ac3ff6841452a28d20332520f41a7ac5
decisions DEC-20261113-01-h2-records-and-merge.md 41e27eafc24a2eef238c080d1374b90fbe22d609f4ef5cbb66e07cccb5b347a5
decisions DEC-20261112-01-h1-records-and-merge.md bc32595bc609e22fdff2712b3fb6e4744840e5f1330a38d3955ce684ea7bea49
decisions DEC-20261114-01-madv-surface-release.md 6bffc2c18927b90f4b5042f312947e5d39853ca53404a58a51b4602eb45652b8
decisions DEC-20261013-03-tests-4-6-ruling.md 249e80e8e76c2168495353128569b63eff7a7d1bd321fc26156b749a4a8a9cf7
decisions DEC-20261104-02-hardening-f-and-task58.md 011fb63332bd6c85bec4f9a9ec8a52e6805230dda690519a7406afcd371528c5
decisions DEC-20261117-01-linux-runtime-after-pr40304.md 252afc6bf85fb92a43e9b33cbbf718103a3c6060bdd04ffab9e2885b43d8c721
superpowers/plans 2026-09-19-phase-3b-live-tui-integration.md a48bf5457bf17cf5d554e541c5bb3609efacf6ad170ad6e56950b829a4269ccc
superpowers/specs 2026-09-19-phase-3b-live-tui-integration-design.md da8f4c8c35f617898368b340d710188686c9dc9faf2b23c4a6b284c1bb4d93fc
superpowers/specs 2026-08-12-phase-3a-runtime-foundation-design.md 472f3179c20f7f41c0e3feb5a65842bf3774cf6df01e8684a3ea86dcd811bce0
superpowers/plans 2026-08-12-phase-3a-runtime-foundation.md 400ae9b9b3bb83cf63a6432f04a11cfd6142e9530bdc80d36a941f7ec85e08e2
decisions DEC-20261031-01-agents-merge-rule.md ec9a92c73db9aeaf5264f64b4446904df62fce147ae7bfafcc829aeab15b8bdd
. AGENTS.md 0879ede2d3b07e137d1f3d5f75c131285277b44e61f1305d3d0d59da64f1dbca
"
TRT="
builder-prompt-m4-codex-macbook.md 2bd27a317100d9b73dbf874657ea0b40d33e2272880a63032e460f3ce41b175c
resume-m4-1-declined-breaks.md 94847e7ca805178e09f6d5b34487f105493098f9a30c401316938147e8ea0acb
resume-m4-2-close-ordering.md f7f03c24aeed1bcdefff6a11fa98dabd45674ab132faeb7fd9ca0eba7e0b1e5f
"
E5T="
h2-record-check.mjs c1834dcc689e94cf57fb123a09a0600225d8e97b428c648f14276136e3dd383f
b4-count.mjs 2dcff5987b35e4a1e7c60e1b9229f32f7ebca58376ea0af0d39ba2b6ef647689
store-locate.mjs e150eeacdb406114d0bd4b4cd9eec4a304852ed2c3af303f959294f46e7e2150
"
NPX=$(( $(echo "$MAINT" | grep -c .) + $(echo "$TRT" | grep -c .) + $(echo "$E5T" | grep -c .) + 2 ))
HNM="her"; HNM="${HNM}mes"; HP="[${HNM:0:1}]${HNM:1}"
hz() { NH=$(ps -axo command= | grep -i -e "$HP" | grep -v -e chrome-devtools-mcp | wc -l | tr -d " ")
  echo "processes naming $HNM, counts only: $NH"; test "$NH" = 0 || die "stop $HNM first: $NH processes name it, and this command reads GitHub as decivantiq (DEC-20261129-01 B14)$1"; }
T=""; P0=""; MADE=""; DONE=""
finish() { rc=$?; if [ -n "$T" ]; then rm -rf "$T"; fi
  if [ -n "$MADE" ] && [ -z "$DONE" ] && [ -d "$P0" ]; then chmod -R u+w "$P0" 2>/dev/null || true; rm -rf "$P0" && echo "the unfinished folder $P0 was removed; nothing is left in its place; you can run this command again" || echo "could not remove $P0; remove it before you run this command again"; fi
  exit $rc; }
trap finish EXIT
test "$(uname -sm)" = "Darwin arm64" || die "run this on the MacBook"
test -z "${CLAUDECODE:-}" || die "run this in a plain terminal, not inside an agent session"
hex64 "$XRP" || die "the review prompt SHA-256 in this command is not set"
for v in XPD XPB XPT XR HR1 HR2 XLI X863 XE XE3 XE4 XM5 XCK XB4T XSLT XST XM6 XBR; do hex64 "${!v}" || die "the SHA-256 $v in this command is not set"; done
test "$NPX" = 58 || die "the lists of texts in this command do not hold the 56 texts the review prompt names"
for t in git perl ssh tar seq gh shasum pbcopy pbpaste sysctl; do command -v $t >/dev/null || die "$t not found"; done
test ! -e "$D" || die "already exists: $D (this command builds it once; nothing was changed)"
test ! -e "$RPT" || die "a report already exists: $RPT"
for s in "$W/logs" "$W/pr" "$W/prompt" "$W/evidence" "$E5S" "$E6S" "$B25M/logs"; do test -d "$s" || die "not found: $s"; done
test -r "$KF" && test "$(tr -d "\n\r" < "$KF" | wc -c | tr -d " ")" -ge 20 || die "the key file is not readable or holds no key"
T=$(mktemp -d)
echo "=== 0. GitHub, read only, as decivantiq: pull request $N, its check runs, its comments and its description"
hz ""
test "$($G api user --jq .login)" = decivantiq || die "gh login is not decivantiq"
PS=$($G api repos/$R/pulls/$N --jq "[.state,(.draft|tostring),.head.ref,.head.sha,.base.ref,.user.login]|join(\" \")") || die "cannot read pull request $N"
test "$PS" = "open true $BR $H main decivantiq" || die "pull request $N is not an open draft by decivantiq from $BR at $H into main: $PS; send this output to the drafting assistant"
$G api "repos/$R/commits/$H/check-runs?per_page=100" --jq "(.total_count|tostring), (.check_runs[]|[.name,.status,(.conclusion // \"none\")]|join(\"|\"))" > "$T/ci" || die "cannot read the check runs at $H"
NCI=$(tail -n +2 "$T/ci" | grep -c "" || true); test "$(head -n 1 "$T/ci")" = "$NCI" || die "the check runs at $H are not all on one page"
CIB=$(tail -n +2 "$T/ci" | grep -v -e "|completed|success\$" -e "^fork-pr-notice|completed|skipped\$" | tr "\n" ";")
test -z "$CIB" || die "a check run at $H is not completed with the result the review prompt states: $CIB; send this output to the drafting assistant"
CIN=$(tail -n +2 "$T/ci" | cut -d"|" -f1 | LC_ALL=C sort -u | tr "\n" ";"); test "$CIN" = "$CIX" || die "the check runs at $H are not those the review prompt names: $CIN"
echo "check runs at $H: $NCI, each completed: $(tail -n +2 "$T/ci" | cut -d"|" -f1,3 | tr "|\n" " ;")"
CM=$($G api "repos/$R/issues/$N/comments?per_page=100" --jq "map(.user.login)|join(\" \")") || die "cannot read the comments of pull request $N"
RV=$($G api "repos/$R/pulls/$N/reviews?per_page=100" --jq length) && RC=$($G api "repos/$R/pulls/$N/comments?per_page=100" --jq length) || die "cannot read the reviews of pull request $N"
test "$CM|$RV|$RC" = "github-actions[bot]|0|0" || die "pull request $N does not hold only the one comment by github-actions that the review prompt names (comments by: ${CM:-none}; reviews $RV; review comments $RC); send this output to the drafting assistant"
$G api repos/$R/pulls/$N --jq .body > "$T/body.raw" || die "cannot read the description of pull request $N"
hz "; one may have started while this command read GitHub"
test "$(h256 "$W/pr/pr-body.md")" = $XPB || die "pr/pr-body.md is not the body your delivery command posted, $XPB"
perl -0777 -pe "s/\r//g; s/\s+\z//" "$T/body.raw" > "$T/desc"; perl -0777 -pe "s/\r//g; s/\s+\z//" "$W/pr/pr-body.md" > "$T/desc.local"
cmp -s "$T/desc" "$T/desc.local" || die "the posted description, carriage returns and trailing whitespace removed, is not pr/pr-body.md treated the same way"
test "$(h256 "$T/desc")" = $XPD || die "the posted description, normalized, is not $XPD"
echo "pull request $N: open draft by decivantiq at $H; one comment, by github-actions; no review; the description as posted equals pr/pr-body.md, both normalized: $XPD, $(grep -c "" "$T/desc") lines"
echo "=== 1. E4 first: your Ubuntu run, from the PC over one plain ssh connection"
echo "ssh asks for the Ubuntu PC password right after you press Enter. The PC closes the connection if no password comes in time, so press Enter only when you are ready to type it."
printf "\a"; read -r -p "Press Enter when ready: " GO < /dev/tty || die "no terminal to read from; nothing was made"
mkdir "$T/E4"
{ ssh "$UH" "cd $UB && tar -cf - logs load-waits.log MANIFEST.sha256" < /dev/null && echo ok > "$T/ssh.ok"; } | tar -xf - -C "$T/E4" && test -f "$T/ssh.ok" || die "the copy from the Ubuntu PC failed (see the ssh message above); nothing was made; you can run this command again"
test "$(lsa "$T/E4" | tr "\n" " ")" = "MANIFEST.sha256 load-waits.log logs " && nof "$T/E4" || die "the Ubuntu copy is not logs/, load-waits.log and MANIFEST.sha256, files and folders only; nothing was made"
test "$(lsa "$T/E4/logs" | tr "\n" " ")" = "$B25L" || die "the Ubuntu logs are not $B25L; nothing was made"
test "$(h256 "$T/E4/MANIFEST.sha256")" = $XE4 || die "the Ubuntu manifest is not $XE4; nothing was made"
(cd "$T/E4/logs" && shasum -a 256 -c --status ../MANIFEST.sha256) || die "the Ubuntu logs do not match their manifest; nothing was made"
echo "fetched: manifest $XE4; logs/ ($(echo $B25L)), load-waits.log"
STAMP=$(date -u +%Y%m%dT%H%M%SZ); P0=$D.partial-$STAMP; test ! -e "$P0" || die "already exists: $P0"
mkdir "$P0"; MADE=1; mkdir "$P0/prompt" "$P0/E1" "$P0/E2" "$P0/E3" "$P0/E4" "$P0/E5" "$P0/E6" "$P0/logs" "$P0/scratch"
export GIT_CONFIG_GLOBAL=/dev/null GIT_CONFIG_NOSYSTEM=1 GIT_TERMINAL_PROMPT=0
echo "=== 2. repo/ at $H (built in $P0, which becomes $D only when every check has passed)"
git clone -q https://github.com/$R.git "$P0/repo" < /dev/null || die "clone failed"
cd "$P0/repo" || die "cannot enter the clone"
test "$(git rev-parse --is-shallow-repository)" = false || die "the clone is not a full clone"
test "$(git rev-parse "origin/$BR")" = $H || die "$BR is not at $H"
git checkout -q --detach $H || die "cannot check out $H"
test "$(git rev-parse HEAD)" = $H || die "HEAD differs"
test "$(git rev-list --reverse $B..$H | tr "\n" " ")" = "$C10 " && test "$(git rev-list --merges --count $B..$H)" = 0 || die "the branch is not the ten commits of the review prompt, without a merge, on $B"
F1=$(git rev-list --reverse $B..$H | head -n 1); test -n "$F1" && test "$(git rev-parse "$F1^@")" = $B || die "the first commit after $B does not have the parent $B alone"
test "$(git rev-parse "$B^1")" = $BP || die "the first parent of $B is not $BP"
git diff --name-only $BP $B > "$T/bd" || die "cannot compare $BP with $B"; test -s "$T/bd" && test -z "$(grep -vE "^docs/(decisions|verification)/" "$T/bd" || true)" || die "$B changes more than docs/decisions/ and docs/verification/ against $BP"
git merge-base --is-ancestor $TBC "origin/$TB" || die "the pinned transfer commit $TBC is not on $TB"
echo "=== 3. the texts of prompt/"
echo "$MAINT" | while read -r dir name x; do test -n "$name" || continue; if [ "$dir" = . ]; then p=$name; else p=docs/$dir/$name; fi; git show "$B:$p" > "$P0/prompt/$name" 2>/dev/null || { echo "MISSING $name"; exit 1; }; test "$(h256 "$P0/prompt/$name")" = "$x" || { echo "DIFFERS $name"; exit 1; }; done || die "a text at the base $B is missing or differs"
echo "$TRT" | while read -r name x; do test -n "$name" || continue; git show "$TBC:transfer/$name" > "$P0/prompt/$name" 2>/dev/null || { echo "MISSING $name"; exit 1; }; test "$(h256 "$P0/prompt/$name")" = "$x" || { echo "DIFFERS $name"; exit 1; }; done || die "a text of $TB at $TBC is missing or differs"
TC=$(git log -1 --format=%H "origin/$TB" -- "transfer/$RP") || die "cannot read the history of $TB"; test -n "$TC" || die "$RP is not on $TB"
git show "$TC:transfer/$RP" > "$P0/prompt/$RP" || die "cannot read $RP at $TC"; test "$(h256 "$P0/prompt/$RP")" = $XRP || die "the review prompt at $TC is not the signed text $XRP"
grep -q -e DRAFT-NOT-SIGNED -e PLACEHOLDER -e "TBD-" "$P0/prompt/$RP" && die "the review prompt still holds a draft mark or a placeholder"
cp "$T/desc" "$P0/prompt/pr-$N-description.md"
git remote remove origin || die "cannot remove the remote"
test -z "$(git remote)" && test -z "$(git for-each-ref refs/remotes)" || die "the clone still has a remote"
test -z "$(git status --porcelain --untracked-files=all)" || die "the clone is not clean"
cd "$P0" || die "cannot enter $P0"
echo "texts: $(ls prompt | wc -l | tr -d " ") in prompt/, each checked against its SHA-256; the review prompt from $TC; repo/ at $(git -C repo rev-parse HEAD), no remote, clean"
echo "=== 4. E1: the builder files"
test "$(lsa "$W/pr" | tr "\n" " ")" = "$PRL" && nof "$W/pr" || die "pr/ is not the five expected files"
test "$(h256 "$W/pr/m4-halt-1-report.md")" = $HR1 && test "$(h256 "$W/pr/m4-halt-2-report.md")" = $HR2 || die "a halt report changed"
test "$(h256 "$W/pr/m4-report.md")" = $XR && test "$(h256 "$W/pr/pr-title.txt")" = $XPT && test "$(h256 "$W/pr/pr-body.md")" = $XPB || die "m4-report.md, pr-title.txt or pr-body.md changed"
test "$(lsa "$W/prompt" | tr "\n" " ")" = "$BPL" && test "$(grep -c "" "$W/prompt/SHA256.txt")" = 3 && (cd "$W/prompt" && shasum -a 256 -c --status SHA256.txt) || die "the builder prompt folder is not its three texts and a SHA256.txt of three lines that pass"
nof "$W/logs" && test "$(lsa "$W/logs" | wc -l | tr -d " ")" = 862 && test "$(lsa "$W/logs" | grep -cvE "^[0-9]{3}-[A-Za-z0-9._-]+\.log\$" || true)" = 0 || die "logs/ is not 862 files named as logs"
test "$(lsa "$W/logs" | cut -c1-4 | tr "\n" " ")" = "$(seq -f "%03g-" 1 863 | grep -v -e "^076-\$" | tr "\n" " ")" && test "$(lsa "$W/logs" | tail -n 1)" = $L863 && test "$(h256 "$W/logs/$L863")" = $X863 || die "logs/ is not logs 001 to 863 but 076, each number once, ending with $L863 $X863"
(cd "$W/logs" && for f in $(lsa .); do echo "$(shasum -a 256 "$f" | cut -c1-64)  $(wc -c < "$f" | tr -d " ")  $f"; done) > "$T/logs-index.txt"
test "$(h256 "$T/logs-index.txt")" = $XLI || die "the logs are not those indexed in transfer/m4/delivery/logs-index.txt, $XLI"
cpx "$W/logs" "$P0/E1/logs" && cpx "$W/pr" "$P0/E1/pr" && cp "$W/prompt/SHA256.txt" "$P0/E1/prompt-SHA256.txt" || die "copy of E1 failed"
(cd "$P0/E1" && find logs pr prompt-SHA256.txt -type f | LC_ALL=C sort | while IFS= read -r f; do shasum -a 256 "$f"; done) > "$P0/E1/builder-files.sha256"
(cd "$P0/E1" && shasum -a 256 -c --status builder-files.sha256) || die "E1 does not match its list"
test "$(grep -c "" "$P0/E1/builder-files.sha256")" = 868 && test "$(cd "$P0/E1" && find . -type f ! -name builder-files.sha256 | wc -l | tr -d " ")" = 868 || die "the E1 list does not hold every builder file"
(cd "$P0/prompt" && shasum -a 256 -c --status ../E1/prompt-SHA256.txt) || die "E1/prompt-SHA256.txt does not pass against the signed texts in prompt/"
echo "E1: 868 files listed: 862 logs as indexed ($XLI), 5 pr files, the prompt list $(h256 "$P0/E1/prompt-SHA256.txt")"
echo "=== 5. E2: the builder transcripts"
test "$(lsa "$W/evidence" | tr "\n" " ")" = "$EVL" && nof "$W/evidence" || die "evidence/ is not the eleven transcripts of B24 and their SHA256.txt"
test "$(h256 "$W/evidence/SHA256.txt")" = $XE || die "the evidence list is not $XE"
cpx "$W/evidence/." "$P0/E2" || die "copy of E2 failed"
(cd "$P0/E2" && shasum -a 256 -c --status SHA256.txt) || die "E2 does not match its SHA256.txt"
test "$(grep -c "" "$P0/E2/SHA256.txt")" = 11 && test "$(cd "$P0/E2" && find . -type f ! -name SHA256.txt | wc -l | tr -d " ")" = 11 || die "E2 is not the eleven listed files"
echo "E2: 11 transcripts, SHA256.txt $XE"
echo "=== 6. E3: your MacBook run"
test "$(h256 "$B25M/MANIFEST.sha256")" = $XE3 && test "$(grep -c "" "$B25M/MANIFEST.sha256")" = 4 || die "the MacBook manifest is not $XE3"
test "$(lsa "$B25M/logs" | tr "\n" " ")" = "$B25L" && nof "$B25M/logs" && test -f "$B25M/load-waits.log" && test ! -L "$B25M/load-waits.log" || die "the MacBook run is not logs/ with $B25L and load-waits.log"
(cd "$B25M/logs" && shasum -a 256 -c --status ../MANIFEST.sha256) || die "the MacBook logs do not match their manifest"
cpx "$B25M/logs" "$P0/E3/logs" && cp "$B25M/load-waits.log" "$B25M/MANIFEST.sha256" "$P0/E3/" || die "copy of E3 failed"
echo "=== 7. E4: your Ubuntu run, fetched in step 1"
cp -R "$T/E4/." "$P0/E4/" || die "copy of E4 failed"
for e in E3 E4; do (cd "$P0/$e/logs" && shasum -a 256 -c --status ../MANIFEST.sha256) || die "$e does not match its manifest"
  for f in "$P0/$e"/logs/*.log; do grep -q "  $(basename "$f")\$" "$P0/$e/MANIFEST.sha256" || die "$(basename "$f") of $e is not listed"; done; done
test "$(h256 "$P0/E3/MANIFEST.sha256")" = $XE3 && test "$(h256 "$P0/E4/MANIFEST.sha256")" = $XE4 || die "a manifest of E3 or E4 differs"
echo "E3: manifest $XE3; E4: manifest $XE4; each holds logs/ ($(echo $B25L)), load-waits.log and MANIFEST.sha256"
echo "=== 8. E5: your check of the session record"
test "$(h256 "$E5S/MANIFEST.sha256")" = $XM5 || die "the check folder is not the one your delivery command made, $XM5"
test "$(lsa "$E5S" | tr "\n" " ")" = "$E5L" && nof "$E5S" || die "the check folder is not the nine entries the review prompt names"
(cd "$E5S" && shasum -a 256 -c --status MANIFEST.sha256) || die "$E5S does not match its manifest"
cpx "$E5S/." "$P0/E5" || die "copy of E5 failed"
(cd "$P0/E5" && shasum -a 256 -c --status MANIFEST.sha256) || die "E5 does not match its manifest"
test "$(grep -c "" "$P0/E5/MANIFEST.sha256")" = "$(cd "$P0/E5" && find . -type f ! -name MANIFEST.sha256 | wc -l | tr -d " ")" || die "E5 holds a file its manifest does not list"
echo "$E5T" | while read -r name x; do test -n "$name" || continue; test "$(h256 "$P0/E5/$name")" = "$x" && cp "$P0/E5/$name" "$P0/prompt/$name" || { echo "DIFFERS $name"; exit 1; }; done || die "E5: a script is not the signed text"
test "$(h256 "$P0/E5/check.txt")" = $XCK && test "$(h256 "$P0/E5/b4.txt")" = $XB4T && test "$(h256 "$P0/E5/store-locate.txt")" = $XSLT && test "$(h256 "$P0/E5/selftest.txt")" = $XST || die "E5: the output of the check, the count, the locator or the self-test differs"
test "$(tail -n 1 "$P0/E5/selftest.txt") $(tail -n 1 "$P0/E5/check.txt") $(tail -n 1 "$P0/E5/b4.txt") $(tail -n 1 "$P0/E5/store-locate.txt")" = "SELFTEST_OK CHECK_OK B4_STOP STORE_ONE" || die "E5 does not end SELFTEST_OK, CHECK_OK, B4_STOP and STORE_ONE"
echo "E5 from $(basename "$E5S"): $(grep -c "" "$P0/E5/MANIFEST.sha256") files in its manifest $XM5; SELFTEST_OK, CHECK_OK, B4_STOP, STORE_ONE"
echo "=== 9. E6: your fifteen breaks at $H"
test "$(h256 "$E6S/MANIFEST.sha256")" = $XM6 && test "$(h256 "$E6S/break-record.txt")" = $XBR || die "the break folder is not the one your delivery command made"
test "$(lsa "$E6S/patches" | tr "\n" " ")" = "$E6P" && nof "$E6S/patches" || die "patches/ is not the fifteen patches"
test "$(lsa "$E6S/logs" | tr "\n" " ")" = "$E6D" && nof "$E6S/logs" || die "logs/ is not install.log and the fifteen break folders"
for LB in $E6O; do test "$(lsa "$E6S/logs/$LB" | tr "\n" " ")" = "$E6F" || die "logs/$LB is not $E6F"; done
(cd "$E6S" && shasum -a 256 -c --status MANIFEST.sha256) || die "$E6S does not match its manifest"
cpx "$E6S/patches" "$P0/E6/patches" && cpx "$E6S/logs" "$P0/E6/logs" && cp "$E6S/MANIFEST.sha256" "$E6S/break-record.txt" "$P0/E6/" || die "copy of E6 failed"
(cd "$P0/E6" && shasum -a 256 -c --status MANIFEST.sha256) || die "E6 does not match its manifest"
test "$(grep -c "" "$P0/E6/MANIFEST.sha256")" = 91 && test "$(cd "$P0/E6" && find . -type f ! -name MANIFEST.sha256 ! -name break-record.txt | wc -l | tr -d " ")" = 91 || die "E6 holds a file its manifest does not list"
test "$(h256 "$P0/E6/break-record.txt")" = $XBR && grep -qF "Head $H," "$P0/E6/break-record.txt" && grep -qxF "Files, MANIFEST.sha256 $XM6:" "$P0/E6/break-record.txt" || die "E6: break-record.txt is not the record of these breaks at $H"
awk "{ if (\$0 ~ /^Break /) l = \$2; else if (\$0 ~ /^  Verdict: /) print l \" \" \$2 }" "$P0/E6/break-record.txt" > "$T/verdicts" || die "E6: cannot read the verdicts of break-record.txt"
test "$(tr "\n" " " < "$T/verdicts")" = "$(for LB in $E6O; do if [ $LB = 7.6 ]; then echo "$LB: BREAK_INCONCLUSIVE:"; else echo "$LB: BREAK_CAUGHT:"; fi; done | tr "\n" " ")" || die "E6: the record does not name fourteen BREAK_CAUGHT and 7.6 BREAK_INCONCLUSIVE, in the order of the breaks"
echo "E6 from $(basename "$E6S"): 91 files in its manifest $XM6; break-record.txt $XBR: fourteen BREAK_CAUGHT, 7.6 BREAK_INCONCLUSIVE"
echo "=== 10. no key in what the reviewer reads"
KEY=$(tr -d "\n\r" < "$KF"); test ${#KEY} -ge 20 || die "the key file does not hold a key"
grep -rlF -f <(printf "%s\n" "$KEY") "$P0/prompt" "$P0/E1" "$P0/E2" "$P0/E3" "$P0/E4" "$P0/E5" "$P0/E6" "$P0/repo" > "$T/hits" 2> "$T/kerr" && KRC=0 || KRC=$?; unset KEY
test $KRC -le 1 || die "the key search failed: $(head -n 2 "$T/kerr" | tr "\n" " ")"
NK=$(grep -c "" "$T/hits" || true); test "$NK" = 0 || die "$NK files hold the key itself; nothing goes to the reviewer"
echo "the key itself is in no file of the folder"
echo "=== 11. prompt/SHA256.txt and the quotes of the review prompt"
(cd "$P0/prompt" && for f in $(LC_ALL=C ls); do shasum -a 256 "$f"; done; for m in ../E1/builder-files.sha256 ../E2/SHA256.txt ../E3/MANIFEST.sha256 ../E4/MANIFEST.sha256 ../E5/MANIFEST.sha256 ../E6/MANIFEST.sha256 ../E6/break-record.txt; do shasum -a 256 "$m"; done) > "$T/SHA256.txt"
cp "$T/SHA256.txt" "$P0/prompt/SHA256.txt"; (cd "$P0/prompt" && shasum -a 256 -c --status SHA256.txt) || die "prompt/SHA256.txt does not check"
NP=$(cd "$P0/prompt" && ls | grep -vx SHA256.txt | wc -l | tr -d " "); test "$NP" = $NPX && test "$(grep -c "" "$P0/prompt/SHA256.txt")" = $((NP+7)) || die "prompt/SHA256.txt does not list every file of prompt/, the six manifests and the break record"
cat > "$T/qc.pl" <<"GEN_m4_QC"
use strict; use warnings;
my ($root, $prompt, $want) = @ARGV;
open(my $fh, "<", $prompt) or die "cannot read the prompt\n"; my @L = <$fh>; close $fh;
my ($ok, $bad, $unsourced) = (0, 0, 0); my @fails;
sub slurp { my $p = shift; open(my $h, "<", $p) or return undef; local $/; my $t = <$h>; close $h; $t .= "\n" if length($t) && substr($t, -1) ne "\n"; return $t; }
for (my $i = 0; $i < @L; $i++) {
  next unless $L[$i] =~ /^\s*```/;
  my $open = $i; my $j = $i + 1;
  $j++ while $j < @L && $L[$j] !~ /^\s*```\s*$/;
  my $content = join("", @L[$open+1 .. $j-1]);
  my $src = ($open > 0 && $L[$open-1] =~ /^Source: (\S+)\s*$/) ? $1 : undef;
  my $where = "prompt line " . ($open + 1);
  $i = $j;
  if (!defined $src) { $unsourced++; push @fails, "$where: fenced block with no Source line"; next; }
  if ($src =~ /\.\./ || $src !~ m{^(E3|E4|E5)/}) { $bad++; push @fails, "$where: source not allowed: $src"; next; }
  my $t = slurp("$root/$src");
  if (!defined $t) { $bad++; push @fails, "$where: no such file $src"; next; }
  if (index("\n" . $t, "\n" . $content) >= 0) { $ok++ } else { $bad++; push @fails, "$where: block not found in $src"; }
}
print "quote check: $ok blocks found as contiguous lines in their sources (of $want expected), $bad not found, $unsourced without a Source line\n";
print "  $_\n" for @fails;
exit(($bad + $unsourced || $ok != $want) ? 1 : 0);
GEN_m4_QC
perl "$T/qc.pl" "$P0" "$P0/prompt/$RP" 5 || die "a quote of the review prompt is not in its source; send this output to the drafting assistant"
echo "=== 12. read-only copies, the folder in place, the prompt on the clipboard"
chmod -R a-w "$P0/prompt" "$P0/E1" "$P0/E2" "$P0/E3" "$P0/E4" "$P0/E5" "$P0/E6"
test ! -e "$D" || die "$D appeared while this command ran"
mv "$P0" "$D" || die "cannot move $P0 to $D"; DONE=1; cd "$D"
(cd prompt && shasum -a 256 -c --status SHA256.txt) && test "$(git -C repo rev-parse HEAD)" = $H && test -z "$(git -C repo status --porcelain --untracked-files=all)" && test -z "$(ls -A logs)$(ls -A scratch)" || die "$D does not check after the move; move it away and run this command again"
pbcopy < "$D/prompt/$RP"
test "$(pbpaste | shasum -a 256 | cut -c1-64)" = "$XRP" || die "the clipboard differs from the review prompt"
echo "REVIEW FOLDER READY: $D (repo at $(git -C "$D/repo" rev-parse HEAD)); prompt/SHA256.txt $(h256 "$D/prompt/SHA256.txt"), $(grep -c "" "$D/prompt/SHA256.txt") lines"
echo "PROMPT_COPIED; load now: $(sysctl -n vm.loadavg); processes naming $HNM: $(ps -axo command= | grep -i -e "$HP" | grep -v -e chrome-devtools-mcp | wc -l | tr -d " ")"
echo "NEXT, in a new terminal tab: cd $D && agy   then choose a Gemini model, start a new conversation and paste the prompt"
' || echo STOPPED
