cd ~ && bash -ec '
set -u
die() { echo "STOP: $1"; exit 1; }
h256() { shasum -a 256 "$1" | cut -c1-64; }
hex64() { case "$1" in ""|*[!0-9a-f]*) return 1;; esac; test ${#1} -eq 64; }
lsa() { LC_ALL=C ls -A "$1" | grep -vx -e .DS_Store || true; }
nof() { test -z "$(find "$1" -mindepth 1 ! -type f ! -type d | head -n 1)"; }
cpx() { cp -R "$1" "$2" && find "$2" -name .DS_Store -type f -exec rm -f {} +; }
nrm() { perl -0777 -pe "s/\r//g; s/\s+\z//" "$1"; }
echo "=== M6 correction, Tier-2 review at the head (DEC-20261215-01 B23): the review folder of the Tier-2 review of pull request 264 at the head of the correction of M6 (bash $BASH_VERSION)"
RP=review-prompt-m6-c1-antigravity-r1.md; XRP=f5bdd2113fc03c5b647f5b85a74090855897c51a21a5b369e2fefcd871f3bf0a
R=MADVenturesLLC/madventures-tui; G="env -u GH_TOKEN -u GITHUB_TOKEN gh"; N=264; BR=build/3b-m6-r1; TB=claude/awesome-cray-vqrzbt
D=/Users/michaeldaley/builds/review-m6-c1; RPT=/Users/michaeldaley/builds/review-m6-c1.md; KF=/Users/michaeldaley/.secrets/minimax-mplan.key
W=/Users/michaeldaley/builds/m6-c1; E5S=/Users/michaeldaley/builds/m6-c1-record-check/check-20261215T192446Z; B22M=/Users/michaeldaley/builds/m6c-b22-macbook-cefbef5
MREC=rollout-2026-12-15T10-27-49-01a27a51-290f-7a83-a06d-e249bf1fa0a9.jsonl
UH=michaeldaley@michaeldaley-z890-pro-rs-wifi-white; UB=/home/michaeldaley/builds/m6c-b22-ubuntu-cefbef5
H=cefbef52bdc17b7b10d2292dbf88ae91d7a8922d; H0=71576fb428c0d50fb0ca4b024adcc42c7f91331f; B=998bf121e7b83aeca6ed9c84618ccc632760dc82; BP=af3099e187e8f87b9e751eade18f8641fd5ffd3c; B2=890785108109294fb51302f39e736abdea27eb21; BT=12b57ae63b707582a7ea75ae7819f9e01fafee80
XM=bf948c03a9cf58ef26f69535163e7ab42ad3fbfa; XM1=5ccd02b4c1f3bcff39eecf35263da691fa033dd1; XM2=15158122b93abe2a40898d036a700179515c4eda; XM0=b8e39d52dcf85839332acfc612ebe8e6dcc109e5; TBC=33ba6b34e14229007f893e0ea22326921a2e209a
C14="4695d61c447ec64e278909dd4ba78fbc5f96649f ec243635dc7bbb28e57114c97e9abaa650f7277a 5834978e82295eb4cb1359abbaab2b3356ef13ff 36010ac6bb46c16fe07f36d31f30945e8c034a88 095abeb95427c3061763b39537314e3935016c03 bb677d16afcd1a54065af43f17c884f17ddbaa0b 1022986a0cd9035b2c7cbcaff5076116770de9cb fb08c6fce2516fd2a96bf9f15b894fcda1d8bfe9 769e86d3b66e3b939f7036d8c00a53c755448957 71576fb428c0d50fb0ca4b024adcc42c7f91331f 427dc509b48679d90eb2062d1aaaedf2e6336359 d57b543058e29d98a19bec1715e9f0746c29bf34 94ff1145f930a4935bda58277c167b487ca45670 cefbef52bdc17b7b10d2292dbf88ae91d7a8922d"
MLX=".github/workflows/code-review.yml .github/workflows/verify.yml docs/decisions/DEC-20261201-01-addendum-1-reinstall.md docs/decisions/DEC-20261210-01-addendum-1-job-time-limits.md docs/decisions/DEC-20261210-01-addendum-2-governed-configuration.md docs/decisions/DEC-20261210-01-addendum-3-closing-after-failed-stream.md docs/decisions/DEC-20261210-01-addendum-4-record-reader-and-rollback-race.md docs/decisions/DEC-20261210-01-addendum-5-model-in-the-configuration.md docs/decisions/DEC-20261210-01-h3-records-and-m6.md docs/decisions/DEC-20261212-01-host-facts-branch.md docs/decisions/DEC-20261213-01-addendum-1-first-configuration.md docs/decisions/DEC-20261213-01-addendum-2-probe-findings.md docs/decisions/DEC-20261213-01-governed-codex-0.177.4.md docs/decisions/DEC-20261213-01-probe-check-2-v3.sh.txt docs/decisions/DEC-20261213-01-record-check-2-slice.mjs.txt docs/decisions/DEC-20261213-01-record-check-2-v3.mjs.txt docs/decisions/DEC-20261214-01-m6-records.md docs/decisions/DEC-20261215-01-m6-correction.md docs/superpowers/specs/2026-08-12-phase-3a-runtime-foundation-design.md docs/verification/phase-3a-correction-rounds.md "
TCK="c2638947c539a7f4415a80cf273c517aef5a3b38:builder-prompt-m6-c1-codex-macbook.md c2638947c539a7f4415a80cf273c517aef5a3b38:m6-c1-setup.sh c2638947c539a7f4415a80cf273c517aef5a3b38:m6-deliver-3.sh 334994ef089e2299865ecc70ee52a205f36ab353:record-check-2-slice.mjs 334994ef089e2299865ecc70ee52a205f36ab353:m6-deliver-4.sh f5f9b8fce7ef0b7ea4db083a06c3a14b8636dac5:DEC-20261215-01-addendum-1-model-refused.md"
XPD=a4a7ea5a4d8becbe22c32cdca0253cdd764f3de302778e03ef68ac58f060913d; XPB=c04080466973371a6c94fc3bfde91ada0f15bdb51db874dd5a326ae09434aa16; XPT=0dee2309d95c108fb34256470f8d3796030ae4498e27c70d64b292aa932d2bff
XR=fa85c38e0d64306c4d6c99dfe6c42acd56cb3201ba11aadfa4e50ca2a7eae7f3; XDB=fcf33dfbe13c2354bf0e1b063f9fb422747a46cee00b7420bceff2b81457b345; HR1=37f9f7485f4420c81c9b1fe221135eb2fc7bfbd4aabcc2611321d557208e251a
HR2=43609afc1f4cfcc80e4e313342dcdfccd46e44a9ce359fa25f116de6d7ceb132; HR3=5f4dd802b2d1ec4a2b87f53f987bae9821e8d7c315f8c3a01c270418405b720c; HR4=3506e901f61d10760b8075f0e34f5e95e1e7c967a9bd4ba4be36ae13f13809f6
XPS=a460d83ce21b6aa3503f46e0665093a02937644776e6bfb2394ede27e474c02a; XMS=8a8e18047d59cdd5cb217d4263c1da480a72874d18abd5ceecdcfb473753cac8; XBL=d95b96cb5d3952f9de058908a2dd13f88037206a4ae2014c0ef0bc70768ea3dc; BLP=docs/verification/phase-3b-m6-correction-build-log.md
XLI=a71ba670773137e3db741fe8be9ebfded95e19f6f15c27bc56bcf15ffeff591d
NLG=220; NLM=222; LGX="092|097"; NRG=195
XE3=43e80139159409f8b0ff744be1d97ca43d66c2dd9afeb3ae6e67c895567a6f75; XE4=4b33071fc399a51d2c006d4e19edea72da285a17cd3e9a0076366319764c3a46; B22L="001-install.log 002-tsc.log 003-bare-bun-test.log "
XM5=be3c1e27b0ca7a7b6aa2839d6a86c0c676cabc09d046b4d713677b9f3a649b0b; XCK=1448fec92621c370d77e2b8f5b474ff506a7973997552bb3247b08bb1173b6c3; XB4T=f2ef2ee61c124a427039506922c76f6a90f1059dfe3a59abff8f743c93dfcf36
XST=ddb3bda7738661b8efd0203fc30786f18523ea13a4a430aa6c1be95bffb88d01; XGC=02be562f69b93c6133af97d09bccf6b120a590608b157194093a0339e84da4b1; XK=b2366a292b34ac789895e41b673ef7f42005d0c5dab08306b600f8b11964c8d3
E5L="MANIFEST.sha256 b4-count.mjs b4.txt check.txt governed-config.txt main-record record-check-2-slice.mjs selftest-records selftest.txt "; NE5=6
XE6=a96fc73b8d9f12c06f2006d574e4eda5458b11c2b8ff0ad4e846024f005fccc4; E6P="transfer/m6/founder-delivery-4/run-20261215T192446Z"; NE6=8
NCX=14; CIX="Analyze (actions);Analyze (javascript-typescript);Analyze (python);CodeQL;Verify;Verify (macOS);attribution-shape;code-review;fork-pr-notice;tui-chaos (macOS);tui-chaos (ubuntu-24.04);validate-code-review;"
CMX="7700621105 github-actions[bot];7714518725 decivantiq"; RVX=""; RCX=""; BOT=7700621105; CMV=7714518725
CPF="
pr-264-comment-7700621105.md 4862827ae841be82254e524a22b1c9318be9e517258c37f496f3064fb5c137a7
"
XCV=85fc0dcfa8fd3f36d9fcb27754869c91cbc0c6c4923680b4e49c80754b01ac99
PRL="declined-breaks.txt m6-c1-halt-1-report.md m6-c1-halt-2-report.md m6-c1-halt-3-report.md m6-c1-halt-4-report.md m6-c1-report.md pr-body.md pr-title.txt "
BPL="DEC-20261201-01-addendum-1-reinstall.md DEC-20261210-01-addendum-1-job-time-limits.md DEC-20261210-01-addendum-2-governed-configuration.md DEC-20261210-01-addendum-3-closing-after-failed-stream.md DEC-20261210-01-addendum-4-record-reader-and-rollback-race.md DEC-20261210-01-addendum-5-model-in-the-configuration.md DEC-20261210-01-h3-records-and-m6.md DEC-20261212-01-host-facts-branch.md DEC-20261213-01-addendum-1-first-configuration.md DEC-20261213-01-addendum-2-probe-findings.md DEC-20261213-01-governed-codex-0.177.4.md DEC-20261214-01-m6-records.md DEC-20261215-01-m6-correction.md SHA256.txt builder-prompt-m6-c1-codex-macbook.md review-m6-r1-correction-1.md "
M6L="SHA256.txt m6-report.md pr-body.md pr-title.txt "
MAINT="
decisions DEC-20261201-01-m4-records-and-h3.md 80b79a44aaf9932b9d412e0ea1a6610fb00ea61a7943a5532c5eacc9331c66b4
decisions DEC-20261129-01-m3-records-and-m4.md c5da9b23faed303ae523e7d8e5ddd9132476c9d2488f359bc6a33247fa68f8c4
verification phase-3b-m4-build-log.md c50bc6ae33f36a86b0dfefb0942a815a3befc29466414df3cd57c6710b73af24
verification phase-3b-m4-evidence.md ddfb4426ab3e99ed68e1fa59f8e25df54c6d94138fcd79e33c430fefe241249f
decisions DEC-20261127-01-m2-records-and-m3.md 78e2bed03efd2e466a224f4186971d06c51e7fb85e0b22f0db0e639cd99a4d97
decisions DEC-20261125-01-m1-records-and-m2.md 3a6259589ad33fd82f207560ca81b138516b4ce967e38523ec592b35c4cce3ac
decisions DEC-20261123-01-madv-surface-admission-records-and-m1.md e0f08199567641f47eba567ac0653bfc8f1ed9315b3ddfca8074d535b294cb8e
decisions DEC-20261123-01-addendum-1-environment-values-in-logs.md 5cd930a3f2dbb8f3a85c63cfba5ed95f8088418ee132e89872d57e63fad75666
decisions DEC-20261123-01-addendum-3-first-verdict.md b7ff8171407289c4b4db9be9c76dfa049fdd8b0fe4f80076613f9aa6b48e43f7
decisions DEC-20261108-04-phase-3b-standing-commission.md d373235e424bd7fbe4c1c5b1c5f4954eb1b02165db4e1365d9cfa1533aa93b29
decisions DEC-20261108-04-addendum-1-corrections.md 90e2f541fd0a232390ca0554067a2de8b37f15c933016eafe40ebde2cd2eff17
decisions DEC-20261015-05-phase-3a-process.md 7cecc6c1d08a2a199bc12b1677e77641fd6b9757df2f17351602e58bebd19e43
decisions DEC-20261108-01-phase-3b-approval.md 319ba65b340696d66a655e21f648fed742a9c38bcbb1d876776abc27a27a9738
decisions DEC-20261015-03-m20-checkpoint-closure.md e4148fde243d15508513fbf22b58584c519d1d842ca7fefb016d266bf6f08f61
decisions DEC-20261020-01-phase-3a-order-and-records.md e5299202a83ad37e11fd619231422b41fc43779308531b62ae6a5cf06ee3c6b7
decisions DEC-20261027-01-m22-execution-authorization.md 86f1374492a833ce87ebdf81293c59e8805c547d8bc29e1aa682b17a769bcd8b
decisions DEC-20261024-01-separation-pin-rule.md fa0d114dbe3a37db38a7538e9a5c33da42755a47250d7ae4069233043c6ac85e
decisions DEC-20261016-02-task46-correction.md 863f0b7bff5e7cc662bfc43084120d6fff39af07daa3117521bc85f887b8d3c9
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
decisions DEC-20261108-03-addendum-9-first-verdict.md 2381ba7b2b3778d4548b64120fe8198e3076e3c25fe28ce64965bf1c8fb902a0
decisions DEC-20261112-01-h1-records-and-merge.md bc32595bc609e22fdff2712b3fb6e4744840e5f1330a38d3955ce684ea7bea49
decisions DEC-20261112-03-addendum-2-gate-repeat.md 829248f1e2557ddbcfd33d6456f7056bfce73a008791cb88caa9660a5d979d29
decisions DEC-20261113-01-h2-records-and-merge.md 41e27eafc24a2eef238c080d1374b90fbe22d609f4ef5cbb66e07cccb5b347a5
decisions DEC-20261115-01-madv-surface-0.1.1-records.md 5bf1d2353fa44fd4c346ce0207286eaba0726e42fb4314af4c2fb2aa5fe5ccd6
decisions DEC-20261115-02-phase-3b-m0.md 5d8bd4a446d8b3120bddbc34dc11a5fdf83e3a07d9efcd04fbd7b8efdad8d22b
decisions DEC-20261115-02-addendum-3-phase-1-record-check.md 24f76dbb631d6058e81ccff93d3c9fecb11521b5a876c687ec0da1ee0f9e0a23
decisions DEC-20261115-02-addendum-4-key-check-and-clause-1.md 45131b839e0365a83462b3ee297007789ffe11cefc1a545a96784b85a1012bf4
decisions DEC-20261102-02-hardening-builds.md 04342fa77200737b676e51c6523b9813665b3303150309025be40178d9699550
decisions DEC-20261028-01-m22-checkpoint-closure.md 6f8f705fb9ea998a4029a240560c40cafb57ebe569494c53fee52d0d82db7c04
decisions DEC-20261023-01-standing-build-rules.md bafa95f9835c0d14d633ec882234b247ac3ff6841452a28d20332520f41a7ac5
decisions DEC-20261114-01-madv-surface-release.md 6bffc2c18927b90f4b5042f312947e5d39853ca53404a58a51b4602eb45652b8
decisions DEC-20261013-03-tests-4-6-ruling.md 249e80e8e76c2168495353128569b63eff7a7d1bd321fc26156b749a4a8a9cf7
decisions DEC-20261104-02-hardening-f-and-task58.md 011fb63332bd6c85bec4f9a9ec8a52e6805230dda690519a7406afcd371528c5
decisions DEC-20261117-01-linux-runtime-after-pr40304.md 252afc6bf85fb92a43e9b33cbbf718103a3c6060bdd04ffab9e2885b43d8c721
superpowers/plans 2026-09-19-phase-3b-live-tui-integration.md a48bf5457bf17cf5d554e541c5bb3609efacf6ad170ad6e56950b829a4269ccc
superpowers/specs 2026-09-19-phase-3b-live-tui-integration-design.md da8f4c8c35f617898368b340d710188686c9dc9faf2b23c4a6b284c1bb4d93fc
superpowers/specs 2026-08-12-phase-3a-runtime-foundation-design.md 80a7a829c725468de42614376615af9f6c8cd76204f362af247dec86a8e9045c
superpowers/plans 2026-08-12-phase-3a-runtime-foundation.md 400ae9b9b3bb83cf63a6432f04a11cfd6142e9530bdc80d36a941f7ec85e08e2
. AGENTS.md 0879ede2d3b07e137d1f3d5f75c131285277b44e61f1305d3d0d59da64f1dbca
decisions DEC-20261031-01-agents-merge-rule.md ec9a92c73db9aeaf5264f64b4446904df62fce147ae7bfafcc829aeab15b8bdd
decisions DEC-20261210-01-h3-records-and-m6.md a1798c0902d974acbc2ee67e64e2fbf0a93124588f6beffdd2e2ea5f29564873
decisions DEC-20261210-01-addendum-1-job-time-limits.md 0982407ccddd3a5e9e15f0ef65ccfa74754331a317493bab134850b298d00071
decisions DEC-20261201-01-addendum-1-reinstall.md 66388d9a15aa76343266bd9bd37cfb8105935f6a8982ed20863f3c7500804d0f
verification phase-3b-h3-build-log.md a6d0a542f535e971fb6d7d0dfd2dfd1f3a374faba96b6e7b2bed807137cece28
verification phase-3b-h3-evidence.md 92c5506fc8a5630eab095591b9fbdc8ae931ce7fd29618c7a94c44fc201691bd
decisions DEC-20261215-01-m6-correction.md 8d72b1f10ef8131f5318c08a29dd15dda45c0e9616f8bbe3b152d52fb11c630a
decisions DEC-20261214-01-m6-records.md f2ce021892f8abfb7f547ca18cff495dffe11a6f01e8f69f9c0a7762a8aeb43c
decisions DEC-20261213-01-governed-codex-0.177.4.md b3d16b636e4fa051dc6319cbd92628f64f6f9b746c35acf5f41f40cd3bc0c5df
decisions DEC-20261213-01-addendum-1-first-configuration.md d1cf9e44b2f18f61369d1344245e19eecb8bf515bae815077f04a61aa0e5bfca
decisions DEC-20261213-01-addendum-2-probe-findings.md ee47d33c89192e61e7fffd00a38752873b0074966dcb1f75d767e3788d36d48a
decisions DEC-20261213-01-record-check-2-slice.mjs.txt b7d8fbf98c6e6347017b89bff99d3ed60e937462435095f56237883e571d2574
decisions DEC-20261212-01-host-facts-branch.md 72e5bb1c3a2133b81eea4997864ddf422f9b3caba30cffc4d0a8fd563e5d5236
decisions DEC-20261210-01-addendum-2-governed-configuration.md 826c527540e7682ce257491ab90579b88cb8240d247f1221b43300a3b278fbbd
decisions DEC-20261210-01-addendum-3-closing-after-failed-stream.md c03f650ab551c8146179d41d4cb13dc94716096b13aecf331ccc8f0a65ae5151
decisions DEC-20261210-01-addendum-4-record-reader-and-rollback-race.md ae43e5da5d5429f2f7cbae6997ec8891c03a4738c210c6c9f5e5d181d4a50f8e
decisions DEC-20261210-01-addendum-5-model-in-the-configuration.md 6c9f6151dec155ba6d13e017bb078c81a4fc2f66a1723ab55377c439b30ce6e9
decisions DEC-20261013-01-task45-execution-authorization.md fd6d9ad9cc014f2bead775929e3d133583113283b41b669099c18e17eba25d1d
decisions DEC-20261014-02-task45-async-preflight.md 2f84abda77be4e15143a09c47e0b75f0a4693b856937f3a8079e39ff34425927
decisions DEC-20261013-05-claude-code-2-1-296.md 314b3fc57e7f6d8ff2ebf281429760a7461729c01d3aa2e0e4465b513795431e
decisions PLAN-OPEN-2-environment-allowlists.md b60676aa47b216c36d9080c884650943cdac93dd12109d2864ebcf0eb6887d8c
"
TRT="
DEC-20261215-01-addendum-1-model-refused.md 2039ca7f11259d0f983809848ed2eb969bcbab815033d0c8f005a33a484387a7
builder-prompt-m6-c1-codex-macbook.md b2f4bb4b224689f3a693ea490a7cdd6c08e30ccc4fda022ffe8ddb48393a86a7
m6-c1-setup.sh e5aee71be5835636cb23bcd6b36121b76e9be7f851a3889998c73f9be8df6ea8
record-check-2-slice.mjs b2366a292b34ac789895e41b673ef7f42005d0c5dab08306b600f8b11964c8d3
m6-deliver-4.sh 991ba4432ac10806f1b4cff64b0f26bb35dda3171763df2f26506be6f57066b3
m6-deliver-3.sh 1e275bc5a02731e19a6f97da05b8e84d37923bee46de131a1097e7eaf5fd0f25
m6/review/review-m6-r1-correction-1.md 60f07cf8ba13794b401f935f6517113616c4a019971347a0e4a4d6ac4cd058c1
builder-prompt-m6-codex-macbook.md e83adc1506ee0ab713a87ac6f1fba63bf4004c675ce81f3c560200611ef3b9f3
pr262-copilot-note-3.md a3c3bd247ae421a86589b9da7b6a3888d5e27e2079a2aa606bfbe235bcb22035
builder-prompt-h3-codex-macbook.md 3b6589907775c8b8fb8d9b13281171450b77ed4db4d0e00a578e7885aa2fd43f
builder-prompt-h3-s2-codex-macbook.md 1da054fef893e2974a4b16891231bf67c04cc19ba7bb44321126b24b92a2c59b
"
E5T="
b4-count.mjs 2dcff5987b35e4a1e7c60e1b9229f32f7ebca58376ea0af0d39ba2b6ef647689
"
NPX=$(( $(echo "$MAINT" | grep -c .) + $(echo "$TRT" | grep -c .) + $(echo "$E5T" | grep -c .) + $(echo "$CPF" | grep -c .) + 2 ))
HNM="her"; HNM="${HNM}mes"; HP="[${HNM:0:1}]${HNM:1}"
hz() { NH=$(ps -axo command= | grep -i -e "$HP" | grep -v -e chrome-devtools-mcp | wc -l | tr -d " ")
  echo "processes naming $HNM, counts only: $NH"; test "$NH" = 0 || die "stop $HNM first, by its launch agent, or, if its launch agent is not loaded, quit its app, so that no process names it: $NH processes name it, and this command reads GitHub as decivantiq (DEC-20261215-01 B13; DEC-20261129-01 B14; DEC-20261201-01 Addendum 1 B9)$1"; }
T=""; P0=""; MADE=""; DONE=""
finish() { rc=$?; if [ -n "$T" ]; then rm -rf "$T"; fi
  if [ -n "$MADE" ] && [ -z "$DONE" ] && [ -d "$P0" ]; then chmod -R u+w "$P0" 2>/dev/null || true; rm -rf "$P0" && echo "the unfinished folder $P0 was removed; nothing is left in its place; you can run this command again" || echo "could not remove $P0; remove it before you run this command again"
  elif [ "$rc" != 0 ] && [ -n "$DONE" ]; then echo "$D is in place"
  elif [ "$rc" != 0 ]; then echo "nothing was made; you can run this command again"; fi
  exit $rc; }
trap finish EXIT
test "$(uname -sm)" = "Darwin arm64" || die "run this on the MacBook"
test -z "${CLAUDECODE:-}${CODEX_SANDBOX:-}${CODEX_SANDBOX_NETWORK_DISABLED:-}${CODEX_THREAD_ID:-}" || die "run this in a plain terminal, not inside an agent session"
hex64 "$XRP" || die "the review prompt SHA-256 in this command is not set"
for v in XPD XPB XPT XR XDB HR1 HR2 HR3 HR4 XPS XMS XBL XLI XE3 XE4 XM5 XCK XB4T XST XGC XK XE6 XCV; do hex64 "${!v}" || die "the SHA-256 $v in this command is not set"; done
test "$NPX" = 84 || die "the lists of texts in this command do not hold the 84 files of prompt/ but SHA256.txt: the 81 texts the review prompt names, the comment, the description and the review prompt"
for t in git perl ssh tar seq gh shasum pbcopy pbpaste sysctl; do command -v $t >/dev/null || die "$t not found"; done
test ! -e "$D" || die "already exists: $D (this command builds it once; nothing was changed)"
test ! -e "$RPT" || die "a report already exists: $RPT"
for s in "$W/logs" "$W/pr" "$W/prompt" "$W/m6" "$E5S" "$B22M/logs"; do test -d "$s" || die "not found: $s"; done
KD=${KF%/*}; KSKIP=""; if test ! -e "$KF" && test ! -L "$KF"; then if test ! -e "$KD" || { test -d "$KD" && test -x "$KD"; }; then KSKIP=1; echo "no key file at $KF; the key search of step 10 is skipped (recorded)"; else die "the folder of the key file is present but cannot be searched, so an absent key file cannot be told from a hidden one"; fi; else test -r "$KF" && test "$(tr -d "\n\r" < "$KF" | wc -c | tr -d " ")" -ge 20 || die "the key file is not readable or holds no key"; fi
T=$(mktemp -d)
echo "=== 0. GitHub, read only, as decivantiq: pull request $N, its check runs, its comments, reviews and review comments, and its description"
hz ""
test "$($G api user --jq .login)" = decivantiq || die "gh login is not decivantiq"
PS=$($G api repos/$R/pulls/$N --jq "[.state,(.draft|tostring),.head.ref,.head.sha,.base.ref,.user.login,(.auto_merge|tostring)]|join(\" \")") || die "cannot read pull request $N"
test "$PS" = "open true $BR $H main decivantiq null" || die "pull request $N is not an open draft by decivantiq from $BR at $H into main with auto-merge not set: $PS; send this output to the drafting assistant"
test "$(h256 "$W/pr/pr-title.txt")" = $XPT || die "pr/pr-title.txt is not the title your delivery command posted, $XPT"
PT=$($G api repos/$R/pulls/$N --jq .title) || die "cannot read the title of pull request $N"; test "$PT" = "$(head -n 1 "$W/pr/pr-title.txt")" || die "the title of pull request $N is not pr/pr-title.txt"
$G api "repos/$R/commits/$H/check-runs?per_page=100" --jq "(.total_count|tostring), (.check_runs[]|[.name,.status,(.conclusion // \"none\"),(.id|tostring),(.app.slug // \"none\")]|join(\"|\"))" > "$T/ci" || die "cannot read the check runs at $H"
NCI=$(tail -n +2 "$T/ci" | grep -c "" || true); test "$(head -n 1 "$T/ci")" = "$NCI" || die "the check runs at $H are not all on one page"
tail -n +2 "$T/ci" | grep -v -e "[|]cursor\$" > "$T/cin" || true; tail -n +2 "$T/ci" | grep -e "[|]cursor\$" > "$T/cur" || true; NCU=$(grep -c "" "$T/cur" || true); NCO=$(grep -c "" "$T/cin" || true)
CIB=$(grep -vE -e "[|]completed[|]success[|][0-9]+[|][^|]+\$" -e "^fork-pr-notice[|]completed[|]skipped[|][0-9]+[|][^|]+\$" "$T/cin" | tr "\n" ";")
test -z "$CIB" || die "the check runs at $H are not each completed with success, but fork-pr-notice skipped, as the review prompt states: $CIB; send this output to the drafting assistant"
test "$NCO" = "$NCX" || die "the check runs at $H other than those of the GitHub app cursor are $NCO, not the $NCX the review prompt states; send this output to the drafting assistant"
CIN=$(cut -d"|" -f1 "$T/cin" | LC_ALL=C sort -u | tr "\n" ";"); test "$CIN" = "$CIX" || die "the check runs at $H are not those the review prompt names: $CIN"
echo "check runs at $H: $NCO, each completed: $(cut -d"|" -f1,3 "$T/cin" | tr "|\n" " ;")"
if [ "$NCU" != 0 ]; then echo "besides them, $NCU check run(s) of the GitHub app cursor, which are not a check, review or gate (DEC-20261112-01 B7), for information: $(cut -d"|" -f1,3 "$T/cur" | tr "|\n" " ;")"; fi
CM=$($G api "repos/$R/issues/$N/comments?per_page=100" --jq "map((.id|tostring)+\" \"+.user.login)|join(\";\")") || die "cannot read the comments of pull request $N"
RV=$($G api "repos/$R/pulls/$N/reviews?per_page=100" --jq "map((.id|tostring)+\" \"+.user.login+\" \"+.state+\" \"+.commit_id)|join(\";\")") && RC=$($G api "repos/$R/pulls/$N/comments?per_page=100" --jq "map(.id|tostring)|join(\" \")") || die "cannot read the reviews of pull request $N"
test "$CM" = "$CMX" && test "$RV" = "$RVX" && test "$RC" = "$RCX" || die "pull request $N does not hold exactly the two comments the review prompt names and no review or review comment (comments: ${CM:-none}; reviews: ${RV:-none}; review comments: ${RC:-none}); send this output to the drafting assistant"
mkdir "$T/cp"
$G api "repos/$R/issues/comments/$BOT" --jq "([.id,.user.login,.created_at]|map(tostring)|join(\" \")), .body" > "$T/cp/pr-$N-comment-$BOT.md" || die "cannot read comment $BOT"
CUP=$($G api "repos/$R/issues/comments/$BOT" --jq .updated_at) || die "cannot read comment $BOT"; echo "comment $BOT last updated at $CUP, for information (the code-review workflow updates it when it runs again)"
echo "$CPF" | while read -r name x; do test -n "$name" || continue; test "$(h256 "$T/cp/$name")" = "$x" || { echo "DIFFERS $name"; exit 1; }; done || die "comment $BOT is not as the review prompt was drafted on; send this output to the drafting assistant"
$G api "repos/$R/issues/comments/$CMV" --jq "([.id,.user.login,.created_at]|map(tostring)|join(\" \")), .body" > "$T/cv.md" || die "cannot read comment $CMV"
test "$(h256 "$T/cv.md")" = $XCV || die "comment $CMV, the post of the verdict of M6, is not as the review prompt was drafted on; send this output to the drafting assistant"
$G api repos/$R/pulls/$N --jq .body > "$T/body.raw" || die "cannot read the description of pull request $N"
hz "; one may have started while this command read GitHub"
test "$(h256 "$W/pr/pr-body.md")" = $XPB || die "pr/pr-body.md is not the body your delivery command posted, $XPB"
nrm "$T/body.raw" > "$T/desc"; nrm "$W/pr/pr-body.md" > "$T/desc.local"
cmp -s "$T/desc" "$T/desc.local" || die "the posted description, carriage returns and trailing whitespace removed, is not pr/pr-body.md treated the same way"
test "$(h256 "$T/desc")" = $XPD || die "the posted description, normalized, is not $XPD"
echo "pull request $N: open draft by decivantiq at $H, auto-merge not set, titled as pr/pr-title.txt; comments $BOT and $CMV as drafted on, no review, no review comment; the description as posted equals pr/pr-body.md, both normalized: $XPD, $(grep -c "" "$T/desc") lines"
echo "=== 1. E4 first: your Ubuntu run, from the PC over one plain ssh connection"
echo "ssh asks for the Ubuntu PC password right after you press Enter. The PC closes the connection if no password comes in time, so press Enter only when you are ready to type it."
printf "\a"; read -r -p "Press Enter when ready: " GO < /dev/tty || die "no terminal to read from; nothing was made"
mkdir "$T/E4"
{ ssh "$UH" "cd $UB && tar -cf - logs load-waits.log MANIFEST.sha256" < /dev/null && echo ok > "$T/ssh.ok"; } | tar -xf - -C "$T/E4" && test -f "$T/ssh.ok" || die "the copy from the Ubuntu PC failed (see the ssh message above); nothing was made; you can run this command again"
test "$(lsa "$T/E4" | tr "\n" " ")" = "MANIFEST.sha256 load-waits.log logs " && nof "$T/E4" || die "the Ubuntu copy is not logs/, load-waits.log and MANIFEST.sha256, files and folders only; nothing was made"
test "$(lsa "$T/E4/logs" | tr "\n" " ")" = "$B22L" || die "the Ubuntu logs are not $B22L; nothing was made"
test "$(h256 "$T/E4/MANIFEST.sha256")" = $XE4 || die "the Ubuntu manifest is not $XE4; nothing was made"
(cd "$T/E4/logs" && shasum -a 256 -c --status ../MANIFEST.sha256) || die "the Ubuntu logs do not match their manifest; nothing was made"
echo "fetched: manifest $XE4; logs/ ($(echo $B22L)), load-waits.log"
STAMP=$(date -u +%Y%m%dT%H%M%SZ); P0=$D.partial-$STAMP; test ! -e "$P0" || die "already exists: $P0"
mkdir "$P0"; MADE=1; mkdir "$P0/prompt" "$P0/E1" "$P0/E3" "$P0/E4" "$P0/E5" "$P0/E6" "$P0/logs" "$P0/scratch"
export GIT_CONFIG_GLOBAL=/dev/null GIT_CONFIG_NOSYSTEM=1 GIT_TERMINAL_PROMPT=0
echo "=== 2. repo/ at $H (built in $P0, which becomes $D only when every check has passed)"
git clone -q https://github.com/$R.git "$P0/repo" < /dev/null || die "clone failed"
cd "$P0/repo" || die "cannot enter the clone"
test "$(git rev-parse --is-shallow-repository)" = false || die "the clone is not a full clone"
test "$(git rev-parse "origin/$BR")" = $H || die "$BR is not at $H"
git checkout -q --detach $H || die "cannot check out $H"
test "$(git rev-parse HEAD)" = $H || die "HEAD differs"
test "$(git rev-list --reverse $B..$H | tr "\n" " ")" = "$C14 " && test "$(git rev-list --merges --count $B..$H)" = 0 || die "the branch is not the fourteen commits of the review prompt, the ten of M6 ending at $H0 and the four of the correction, without a merge, on $B"
F1=$(git rev-list --reverse $B..$H | head -n 1); test -n "$F1" && test "$(git rev-parse "$F1^@")" = $B || die "the first commit after $B does not have the parent $B alone"
test "$(git rev-parse "$B^1") $(git rev-parse "$B^2") $(git rev-parse "$B^{tree}") $(git rev-parse "$B2^{tree}")" = "$BP $B2 $BT $BT" || die "the base $B is not the merge of $B2 on $BP with the tree $BT"
git merge-base --is-ancestor $XM origin/main && test "$(git rev-parse "$XM^1") $(git rev-parse "$XM^2") $(git rev-parse "$XM1^1")" = "$XM1 $XM2 $XM0" || die "main does not hold $XM, the merge of $XM2 on $XM1, itself on $XM0"
test "$(git diff --name-only $B $XM | tr "\n" " ")" = "$MLX" || die "$XM differs from $B in other paths than the twenty the review prompt names"
test "$(git show "$H:$BLP" | shasum -a 256 | cut -c1-64)" = $XBL || die "the build log at $H is not $XBL"
git merge-base --is-ancestor $TBC "origin/$TB" || die "the pinned transfer commit $TBC is not on $TB"
for t in $TCK; do c=${t%%:*}; git merge-base --is-ancestor $c "origin/$TB" || die "the transfer commit $c is not on $TB"; done
echo "=== 3. the texts of prompt/, and E6 from $TB at $TBC"
echo "$MAINT" | while read -r dir name x; do test -n "$name" || continue; if [ "$dir" = . ]; then p=$name; else p=docs/$dir/$name; fi; git show "$XM:$p" > "$P0/prompt/$name" 2>/dev/null || { echo "MISSING $name"; exit 1; }; test "$(h256 "$P0/prompt/$name")" = "$x" || { echo "DIFFERS $name"; exit 1; }; done || die "a text on main at $XM is missing or differs"
echo "$TRT" | while read -r p x; do test -n "$p" || continue; git show "$TBC:transfer/$p" > "$P0/prompt/${p##*/}" 2>/dev/null || { echo "MISSING $p"; exit 1; }; test "$(h256 "$P0/prompt/${p##*/}")" = "$x" || { echo "DIFFERS $p"; exit 1; }; done || die "a text of $TB at $TBC is missing or differs"
for t in $TCK; do c=${t%%:*}; p=${t#*:}; git show "$c:transfer/$p" > "$T/tck" 2>/dev/null && cmp -s "$T/tck" "$P0/prompt/$p" || die "transfer/$p at the transfer commit $c is not the text the review prompt names"; done
TC=$(git log -1 --format=%H "origin/$TB" -- "transfer/$RP") || die "cannot read the history of $TB"; test -n "$TC" || die "$RP is not on $TB"
git show "$TC:transfer/$RP" > "$P0/prompt/$RP" || die "cannot read $RP at $TC"; test "$(h256 "$P0/prompt/$RP")" = $XRP || die "the review prompt at $TC is not the signed text $XRP"
grep -q -e DRAFT-NOT-SIGNED -e PLACEHOLDER -e "TBD-" "$P0/prompt/$RP" && die "the review prompt still holds a draft mark or a placeholder"
cp "$T/desc" "$P0/prompt/pr-$N-description.md"
echo "$CPF" | while read -r name x; do test -n "$name" || continue; cp "$T/cp/$name" "$P0/prompt/$name" || exit 1; done || die "cannot copy comment $BOT"
git ls-tree -r --name-only $TBC -- $E6P > "$T/e6list" || die "cannot list the record of the delivery on $TB at $TBC"; test "$(grep -c "" "$T/e6list")" = $NE6 || die "the record of the delivery on $TB at $TBC is not the $NE6 files of E6"
cat "$T/e6list" | while IFS= read -r p; do f=${p#transfer/m6/}; mkdir -p "$P0/E6/$(dirname "$f")" && git show "$TBC:$p" > "$P0/E6/$f" || { echo "MISSING $p"; exit 1; }; done || die "cannot copy the record of the delivery from $TB at $TBC"
git remote remove origin || die "cannot remove the remote"
test -z "$(git remote)" && test -z "$(git for-each-ref refs/remotes)" || die "the clone still has a remote"
test -z "$(git status --porcelain --untracked-files=all)" || die "the clone is not clean"
cd "$P0" || die "cannot enter $P0"
echo "texts: $(ls prompt | wc -l | tr -d " ") in prompt/, each checked against its SHA-256, and those of $TCK checked at their commits; the review prompt from $TC; repo/ at $(git -C repo rev-parse HEAD), no remote, clean; the build log $XBL"
echo "=== 4. E1: the builder files"
WL=$(lsa "$W" | tr "\n" " "); case "$WL" in "logs m6 pr prompt tui ") ;; "evidence logs m6 pr prompt tui ") test -d "$W/evidence" && test ! -L "$W/evidence" && test -z "$(lsa "$W/evidence")" || die "evidence/ of $W is not an empty folder; the correction adds no evidence (DEC-20261215-01 B21); send this output to the drafting assistant"; echo "evidence/ of $W is an empty folder; not copied (recorded)";; *) die "$W holds $WL, not logs, m6, pr, prompt and tui; send this output to the drafting assistant";; esac
test "$(lsa "$W/pr" | tr "\n" " ")" = "$PRL" && nof "$W/pr" || die "pr/ is not the eight expected files"
test "$(h256 "$W/pr/m6-c1-halt-1-report.md")" = $HR1 && test "$(h256 "$W/pr/m6-c1-halt-2-report.md")" = $HR2 && test "$(h256 "$W/pr/m6-c1-halt-3-report.md")" = $HR3 && test "$(h256 "$W/pr/m6-c1-halt-4-report.md")" = $HR4 || die "a halt report of pr/ changed"
test "$(h256 "$W/pr/m6-c1-report.md")" = $XR && test "$(h256 "$W/pr/pr-title.txt")" = $XPT && test "$(h256 "$W/pr/pr-body.md")" = $XPB && test "$(h256 "$W/pr/declined-breaks.txt")" = $XDB || die "m6-c1-report.md, pr-title.txt, pr-body.md or declined-breaks.txt changed"
test "$(lsa "$W/prompt" | tr "\n" " ")" = "$BPL" && nof "$W/prompt" && test "$(h256 "$W/prompt/SHA256.txt")" = $XPS && test "$(grep -c "" "$W/prompt/SHA256.txt")" = 15 && (cd "$W/prompt" && shasum -a 256 -c --status SHA256.txt) || die "the builder prompt folder is not its fifteen texts and the SHA256.txt $XPS of fifteen lines that pass"
test "$(lsa "$W/m6" | tr "\n" " ")" = "$M6L" && nof "$W/m6" && test "$(h256 "$W/m6/SHA256.txt")" = $XMS && test "$(grep -c "" "$W/m6/SHA256.txt")" = 3 && (cd "$W/m6" && shasum -a 256 -c --status SHA256.txt) || die "m6/ is not its three texts and the SHA256.txt $XMS of three lines that pass"
nof "$W/logs" && test "$(lsa "$W/logs" | wc -l | tr -d " ")" = $NLG && test "$(lsa "$W/logs" | grep -cvE "^[0-9]{3}-[A-Za-z0-9._-]+\.log\$" || true)" = 0 || die "logs/ is not $NLG files named as logs"
test "$(lsa "$W/logs" | cut -c1-4 | tr "\n" " ")" = "$(seq -f "%03g-" 1 $NLM | grep -vxE "($LGX)-" | tr "\n" " ")" || die "logs/ is not logs 001 to $NLM but 092 and 097, each number once"
(cd "$W/logs" && for f in $(lsa .); do echo "$(shasum -a 256 "$f" | cut -c1-64)  $(wc -c < "$f" | tr -d " ")  $f"; done) > "$T/logs-index.txt"
test "$(h256 "$T/logs-index.txt")" = $XLI || die "the logs are not those your delivery command indexed, $XLI"
grep -E "^[0-9a-f]{64}  logs/[0-9]{3}-[A-Za-z0-9._-]+\.log\$" "$P0/repo/$BLP" | LC_ALL=C sort -u > "$T/reg-bl" || die "the build log at $H holds no register of logs"
test "$(grep -c "" "$T/reg-bl")" = $NRG || die "the register of the build log at $H does not name $NRG logs"
{ cat "$T/reg-bl"; grep -E "^[0-9a-f]{64}  logs/[0-9]{3}-[A-Za-z0-9._-]+\.log\$" "$W/pr/m6-c1-report.md" || true; } | LC_ALL=C sort -u > "$T/reg"
test -z "$(cut -c67- "$T/reg" | LC_ALL=C sort | uniq -d)" || die "the build log and the final report give one log two SHA-256 values; send this output to the drafting assistant"
(cd "$W" && shasum -a 256 -c "$T/reg" > "$T/regout" 2>&1) || { grep -v -e ": OK\$" "$T/regout" | head -n 50; die "a log that the register of the build log at $H or the final report names is missing from logs/ or differs from the SHA-256 it gives; send this output to the drafting assistant"; }
cpx "$W/logs" "$P0/E1/logs" && cpx "$W/pr" "$P0/E1/pr" && cpx "$W/m6" "$P0/E1/m6" && cp "$W/prompt/SHA256.txt" "$P0/E1/prompt-SHA256.txt" || die "copy of E1 failed"
(cd "$P0/E1" && find logs pr m6 prompt-SHA256.txt -type f | LC_ALL=C sort | while IFS= read -r f; do shasum -a 256 "$f"; done) > "$P0/E1/builder-files.sha256"
(cd "$P0/E1" && shasum -a 256 -c --status builder-files.sha256) || die "E1 does not match its list"
test "$(grep -c "" "$P0/E1/builder-files.sha256")" = $((NLG+13)) && test "$(cd "$P0/E1" && find . -type f ! -name builder-files.sha256 | wc -l | tr -d " ")" = $((NLG+13)) || die "the E1 list does not hold every builder file"
(cd "$P0/prompt" && shasum -a 256 -c --status ../E1/prompt-SHA256.txt) || die "E1/prompt-SHA256.txt does not pass against the signed texts in prompt/"
echo "E1: $((NLG+13)) files listed: $NLG logs as indexed ($XLI), $(grep -c "" "$T/reg") of them as the register of the build log and the final report give them, 8 pr files, m6/ $XMS, the prompt list $XPS"
echo "=== 5. E2: none; the reviewer gets no session record, as for M6 and H3, and this command reads nothing in the folder of the second governed configuration"
echo "=== 6. E3: your MacBook run"
test "$(h256 "$B22M/MANIFEST.sha256")" = $XE3 && test "$(grep -c "" "$B22M/MANIFEST.sha256")" = 4 || die "the MacBook manifest is not $XE3"
test "$(lsa "$B22M/logs" | tr "\n" " ")" = "$B22L" && nof "$B22M/logs" && test -f "$B22M/load-waits.log" && test ! -L "$B22M/load-waits.log" || die "the MacBook run is not logs/ with $B22L and load-waits.log"
(cd "$B22M/logs" && shasum -a 256 -c --status ../MANIFEST.sha256) || die "the MacBook logs do not match their manifest"
cpx "$B22M/logs" "$P0/E3/logs" && cp "$B22M/load-waits.log" "$B22M/MANIFEST.sha256" "$P0/E3/" || die "copy of E3 failed"
echo "=== 7. E4: your Ubuntu run, fetched in step 1"
cp -R "$T/E4/." "$P0/E4/" || die "copy of E4 failed"
for e in E3 E4; do (cd "$P0/$e/logs" && shasum -a 256 -c --status ../MANIFEST.sha256) || die "$e does not match its manifest"
  for f in "$P0/$e"/logs/*.log; do grep -q "  $(basename "$f")\$" "$P0/$e/MANIFEST.sha256" || die "$(basename "$f") of $e is not listed"; done; done
test "$(h256 "$P0/E3/MANIFEST.sha256")" = $XE3 && test "$(h256 "$P0/E4/MANIFEST.sha256")" = $XE4 || die "a manifest of E3 or E4 differs"
echo "E3: manifest $XE3; E4: manifest $XE4; each holds logs/ ($(echo $B22L)), load-waits.log and MANIFEST.sha256"
echo "=== 8. E5: your check of the session records, without main-record/ and selftest-records/"
test "$(h256 "$E5S/MANIFEST.sha256")" = $XM5 || die "the check folder is not the one your delivery command made, $XM5"
test "$(lsa "$E5S" | tr "\n" " ")" = "$E5L" || die "the check folder is not the nine entries your delivery command made"
test "$(lsa "$E5S/main-record")" = "$MREC" && test -L "$E5S/main-record/$MREC" || die "main-record/ does not hold only the link to the record of the builder session"
test -d "$E5S/selftest-records" && test ! -L "$E5S/selftest-records" || die "selftest-records/ of the check folder is not a folder"
for e in $E5L; do case $e in main-record|selftest-records) ;; *) test -f "$E5S/$e" && test ! -L "$E5S/$e" || die "$e of the check folder is not a plain file";; esac; done
(cd "$E5S" && shasum -a 256 -c --status MANIFEST.sha256) || die "$E5S does not match its manifest"
for e in $E5L; do case $e in main-record|selftest-records) ;; *) cp "$E5S/$e" "$P0/E5/$e" || die "copy of E5 failed";; esac; done
(cd "$P0/E5" && shasum -a 256 -c --status MANIFEST.sha256) || die "E5 does not match its manifest"
test "$(grep -c "" "$P0/E5/MANIFEST.sha256")" = $NE5 && test "$(cd "$P0/E5" && find . -type f ! -name MANIFEST.sha256 | wc -l | tr -d " ")" = $NE5 && test -z "$(find "$P0/E5" -mindepth 1 ! -type f)" || die "E5 holds a file its manifest does not list, a folder or a link"
echo "$E5T" | while read -r name x; do test -n "$name" || continue; test "$(h256 "$P0/E5/$name")" = "$x" && cp "$P0/E5/$name" "$P0/prompt/$name" || { echo "DIFFERS $name"; exit 1; }; done || die "E5: a script is not the signed text"
test "$(h256 "$P0/E5/record-check-2-slice.mjs")" = $XK && cmp -s "$P0/E5/record-check-2-slice.mjs" "$P0/prompt/record-check-2-slice.mjs" || die "E5: the record check is not version 4, $XK"
test "$(h256 "$P0/E5/check.txt")" = $XCK && test "$(h256 "$P0/E5/b4.txt")" = $XB4T && test "$(h256 "$P0/E5/selftest.txt")" = $XST && test "$(h256 "$P0/E5/governed-config.txt")" = $XGC || die "E5: the output of the check, the count, the self-test or the line on the configuration differs"
test "$(tail -n 1 "$P0/E5/selftest.txt") $(tail -n 1 "$P0/E5/check.txt") $(tail -n 1 "$P0/E5/b4.txt")" = "SELFTEST_OK CHECK_OK B4_OK" || die "E5 does not end SELFTEST_OK, CHECK_OK and B4_OK"
echo "E5 from $(basename "$E5S"): $NE5 files in its manifest $XM5; SELFTEST_OK, CHECK_OK, B4_OK; main-record/ and selftest-records/ left out"
echo "=== 9. E6: the record of your delivery on $TB at $TBC, copied in step 3"
test "$(cd "$P0/E6" && find . -type f | wc -l | tr -d " ")" = $NE6 && test -z "$(find "$P0/E6" -mindepth 1 ! -type f ! -type d)" || die "E6 is not the $NE6 files of the record, files and folders only"
test "$(lsa "$P0/E6" | tr "\n" " ")" = "founder-delivery-4 " || die "E6 is not founder-delivery-4/"
(cd "$P0/E6" && find founder-delivery-4 -type f | LC_ALL=C sort | while IFS= read -r f; do shasum -a 256 "$f"; done) > "$T/e6.sha256"
test "$(h256 "$T/e6.sha256")" = $XE6 || die "the record of your delivery on $TB at $TBC is not the one the review prompt was drafted on, $XE6"
cp "$T/e6.sha256" "$P0/E6/SHA256.txt"; (cd "$P0/E6" && shasum -a 256 -c --status SHA256.txt) || die "E6 does not match its SHA256.txt"
echo "E6: $NE6 files of $TB at $TBC under founder-delivery-4/, listed in E6/SHA256.txt $XE6"
echo "=== 10. no key in what the reviewer reads"
if [ -n "$KSKIP" ]; then echo "no key file at $KF; the key search of step 10 is skipped (recorded)"; else
KEY=$(tr -d "\n\r" < "$KF"); test ${#KEY} -ge 20 || die "the key file does not hold a key"
grep -rlF -f <(printf "%s\n" "$KEY") "$P0/prompt" "$P0/E1" "$P0/E3" "$P0/E4" "$P0/E5" "$P0/E6" "$P0/repo" > "$T/hits" 2> "$T/kerr" && KRC=0 || KRC=$?; unset KEY
test $KRC -le 1 || die "the key search failed: $(head -n 2 "$T/kerr" | tr "\n" " ")"
NK=$(grep -c "" "$T/hits" || true); test "$NK" = 0 || die "$NK files hold the key itself; nothing goes to the reviewer"
echo "the key itself is in no file of the folder"; fi
echo "=== 11. prompt/SHA256.txt and the quotes of the review prompt"
(cd "$P0/prompt" && for f in $(LC_ALL=C ls); do shasum -a 256 "$f"; done; for m in ../E1/builder-files.sha256 ../E3/MANIFEST.sha256 ../E4/MANIFEST.sha256 ../E5/MANIFEST.sha256 ../E6/SHA256.txt; do shasum -a 256 "$m"; done) > "$T/SHA256.txt"
cp "$T/SHA256.txt" "$P0/prompt/SHA256.txt"; (cd "$P0/prompt" && shasum -a 256 -c --status SHA256.txt) || die "prompt/SHA256.txt does not check"
NP=$(cd "$P0/prompt" && ls | grep -vx SHA256.txt | wc -l | tr -d " "); test "$NP" = $NPX && test "$(grep -c "" "$P0/prompt/SHA256.txt")" = $((NP+5)) || die "prompt/SHA256.txt does not list every file of prompt/, the three manifests and the two lists"
cat > "$T/qc.pl" <<"GEN_m6_QC"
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
GEN_m6_QC
perl "$T/qc.pl" "$P0" "$P0/prompt/$RP" 4 || die "a quote of the review prompt is not in its source; send this output to the drafting assistant"
echo "=== 12. read-only copies, the folder in place, the prompt on the clipboard"
chmod -R a-w "$P0/prompt" "$P0/E1" "$P0/E3" "$P0/E4" "$P0/E5" "$P0/E6"
test ! -e "$D" || die "$D appeared while this command ran"
mv "$P0" "$D" || die "cannot move $P0 to $D"; DONE=1; cd "$D"
(cd prompt && shasum -a 256 -c --status SHA256.txt) && test "$(git -C repo rev-parse HEAD)" = $H && test -z "$(git -C repo status --porcelain --untracked-files=all)" && test -z "$(ls -A logs)$(ls -A scratch)" || die "$D does not check after the move; move it away and run this command again"
pbcopy < "$D/prompt/$RP" || die "the clipboard could not be set; $D is complete and in place; copy prompt/$RP by hand"
test "$(pbpaste | shasum -a 256 | cut -c1-64)" = "$XRP" || die "the clipboard differs from the review prompt; $D is complete and in place; copy prompt/$RP by hand"
echo "REVIEW FOLDER READY: $D (repo at $(git -C "$D/repo" rev-parse HEAD)); prompt/SHA256.txt $(h256 "$D/prompt/SHA256.txt"), $(grep -c "" "$D/prompt/SHA256.txt") lines"
echo "PROMPT_COPIED; load now: $(sysctl -n vm.loadavg); processes naming $HNM: $(ps -axo command= | grep -i -e "$HP" | grep -v -e chrome-devtools-mcp | wc -l | tr -d " ")"
echo "NEXT, in a new terminal tab: cd $D && agy   then choose a Gemini model, start a new conversation and paste the prompt"
' || echo STOPPED
