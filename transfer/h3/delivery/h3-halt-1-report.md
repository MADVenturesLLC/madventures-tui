FOUNDER_DECISION_REQUIRED
Phase 3B H3 · DEC-20261201-01 · B32 scope halt

1. Session and runtime

DEC-20261201-01, SHA-256 80b79a44aaf9932b9d412e0ea1a6610fb00ea61a7943a5532c5eacc9331c66b4, commissions one offline slice before M6. Local origin/main and the binding base at opening were af3099e187e8f87b9e751eade18f8641fd5ffd3c. The Founder created build/3b-h3-r1 at that commit. The signed prompt has SHA-256 3b6589907775c8b8fb8d9b13281171450b77ed4db4d0e00a578e7885aa2fd43f. Its two amendments are Ruling 1, the timer of B21 item 4, and Ruling 2, the test of B27 item 4.

Codex, OpenAI GPT-6. Exact model string, reasoning effort, session UUID, separate approval-mode field and reviewer identity were not shown. Agent /root, primary, Default collaboration mode. Builder session:codex/3b-h3-r1 on codex. Managed filesystem, workspace-write, restricted network. The Founder supplied on-request and verified zero loaded MCP servers. Working directory /Users/michaeldaley/builds/h3-r1, zsh, America/New_York, 2026-12-01. Git identity daley40-lab <293512385+daley40-lab@users.noreply.github.com>.

The harness showed functions with wait, request_user_input, request_user_input_async, send_message_to_user_async and exec. Inside exec it showed apply_patch, exec_command, write_stdin and clock__curr_time, plus the applicable members of the six names of Addendum 2 B4. It showed clock.sleep and collaboration with followup_task, interrupt_agent, list_agents, send_message, wait_agent and the corresponding member of the six names of Addendum 2 B4. The deferred namespace is included in the six names of Addendum 2 B4. No additional tool appeared. No barred tool or stored orchestration code was used.

The governed version command printed
WARNING: proceeding, even though we could not create PATH aliases: Operation not permitted (os error 1)
codex-cli 0.167.0
001-governed-version.log · SHA-256 3a814287e634307eb12f3eef8454ce0597d87ffd6729555424b12e8b39cfa2b6
No barred tool was called, no command contained one of the six names of Addendum 2 B4, and no orchestration code was evaluated from a string. Every full runtime probe matched /Users/michaeldaley/.bun/bin/bun and /Users/michaeldaley/.bun/bin/bunx, Bun 1.4.2, revision 744846f844374847c902b5e7fd59b4342a51ef99, binary SHA-256 35d20dd0263e5c950194434b925454fdfa9ba6e4467da960410fa05b08a7a5b5. No change in reasoning effort was shown.
007-runtime.log · 6:40  up 9 days, 22:08, 2 users, load averages: 1.60 1.83 1.99 · Tue Dec  1 11:40:43 UTC 2026 to Tue Dec  1 11:40:43 UTC 2026 · Exit status: 0 · 5dca3771fb817dafb02a6cc8c13b09e376870fac0bb63740da006d0ba4fe2c6a
067-baseline-runtime.log · 6:45  up 9 days, 22:13, 2 users, load averages: 2.91 2.41 2.20 · Tue Dec  1 11:45:28 UTC 2026 to Tue Dec  1 11:45:28 UTC 2026 · Exit status: 0 · 0bb3bef01c19b882cecb66a8f1ba99f3d3270bcc77d6d87256662c65d6900989
105-r1-runtime.log · 7:16  up 9 days, 22:44, 2 users, load averages: 2.01 2.31 2.24 · Tue Dec  1 12:16:44 UTC 2026 to Tue Dec  1 12:16:45 UTC 2026 · Exit status: 0 · 665b3051ee0b8d274757af61739f31246b7d364967065f4dc51666fcdef3df8a
126-r2-runtime.log · 7:26  up 9 days, 22:53, 1 user, load averages: 1.66 2.06 2.16 · Tue Dec  1 12:26:18 UTC 2026 to Tue Dec  1 12:26:18 UTC 2026 · Exit status: 0 · 52ad5df42cb1887412867da9c40844c092797b8cdb79bcf5b5aafdf0ba57bf4b
138-break-1c-runtime.log · 7:33  up 9 days, 23:01, 1 user, load averages: 1.85 2.05 2.10 · Tue Dec  1 12:33:57 UTC 2026 to Tue Dec  1 12:33:57 UTC 2026 · Exit status: 0 · 698ca08401424f592566331e15ab17fc90777d7bae2933c7cd20f8032578be64
145-break-1d-runtime.log · 7:34  up 9 days, 23:01, 1 user, load averages: 1.60 1.98 2.07 · Tue Dec  1 12:34:15 UTC 2026 to Tue Dec  1 12:34:16 UTC 2026 · Exit status: 0 · faa2d502d6ce935f788b5a13a6982f97a417b14b1c8735698761e5e31906334d
152-break-1e-runtime.log · 7:34  up 9 days, 23:02, 1 user, load averages: 1.61 1.95 2.06 · Tue Dec  1 12:34:39 UTC 2026 to Tue Dec  1 12:34:39 UTC 2026 · Exit status: 0 · 742fcc25591a4d812d4ccc706af22404778d636162ab652b57b07c23307c4ee7
159-break-1f-runtime.log · 7:35  up 9 days, 23:02, 1 user, load averages: 1.68 1.95 2.05 · Tue Dec  1 12:35:11 UTC 2026 to Tue Dec  1 12:35:11 UTC 2026 · Exit status: 0 · f1624f4bfe53401820d67f4f5a2494b915d1905da9b6e7638effce310d208a49
166-break-1g-runtime.log · 7:35  up 9 days, 23:02, 1 user, load averages: 1.63 1.93 2.05 · Tue Dec  1 12:35:15 UTC 2026 to Tue Dec  1 12:35:15 UTC 2026 · Exit status: 0 · 5a872e17422a7b1c32f5c8445876261d46ee3f0f92b8a3478787696e471ecef1
174-r3-runtime.log · 7:41  up 9 days, 23:09, 1 user, load averages: 2.71 2.47 2.26 · Tue Dec  1 12:41:26 UTC 2026 to Tue Dec  1 12:41:27 UTC 2026 · Exit status: 0 · dcc867d8d641805e75798b494f4c1bd8f7cd1661b7da6d019b46db20a3dc2674
190-runtime-2a.log · 7:49  up 9 days, 23:17, 1 user, load averages: 1.56 2.56 2.50 · Tue Dec  1 12:49:31 UTC 2026 to Tue Dec  1 12:49:32 UTC 2026 · Exit status: 0 · 7ad04b0afc59d72e88069d0c3722eea0f9ca7c06655b9dc6a88585d416acd13a
197-runtime-2b.log · 7:49  up 9 days, 23:17, 1 user, load averages: 1.51 2.54 2.49 · Tue Dec  1 12:49:36 UTC 2026 to Tue Dec  1 12:49:36 UTC 2026 · Exit status: 0 · 487f1c8829e0b796a4783a90de26e7b33d84e27e08c7c9be16584449edbe1c5e
206-r4-runtime.log · 7:53  up 9 days, 23:20, 1 user, load averages: 3.17 2.62 2.52 · Tue Dec  1 12:53:22 UTC 2026 to Tue Dec  1 12:53:23 UTC 2026 · Exit status: 0 · 1a8199604f6fa3eec05f8f525e8f454b1d59d557099ab479412616faf39a2a5c
232-runtime-3a.log · 7:59  up 9 days, 23:26, 1 user, load averages: 1.85 2.47 2.52 · Tue Dec  1 12:59:05 UTC 2026 to Tue Dec  1 12:59:06 UTC 2026 · Exit status: 0 · 5410f79f9f35b00ce7f989af2482befecb28cfa6f16e7cedf4ac95ff074f7604
239-runtime-3b.log · 8:00  up 9 days, 23:27, 1 user, load averages: 1.87 2.38 2.48 · Tue Dec  1 13:00:01 UTC 2026 to Tue Dec  1 13:00:01 UTC 2026 · Exit status: 0 · 6d491e57c514905c94d9deed5749747abc0d68ebf936a6d4d726fa18368d53d2
246-r5-runtime.log · 8:00  up 9 days, 23:28, 1 user, load averages: 1.99 2.32 2.45 · Tue Dec  1 13:00:49 UTC 2026 to Tue Dec  1 13:00:49 UTC 2026 · Exit status: 0 · 765d96572ba8a015bae64e7aaa43c920d9b98812e1e54ede610b678705c2f007
261-r6-runtime.log · 8:02  up 9 days, 23:30, 1 user, load averages: 3.07 2.51 2.50 · Tue Dec  1 13:02:43 UTC 2026 to Tue Dec  1 13:02:44 UTC 2026 · Exit status: 0 · 7e103668759707e29a7ec7d4e9d1fc51d1465264a4661a3b3005fd0b14c56784
282-runtime-4.6a.log · 8:05  up 9 days, 23:33, 1 user, load averages: 1.70 2.19 2.37 · Tue Dec  1 13:05:55 UTC 2026 to Tue Dec  1 13:05:55 UTC 2026 · Exit status: 0 · 34342557d640085eec074121fa2cf8400cfa6a698a9c6377b464a76f08ebeba7
289-runtime-4.6b.log · 8:05  up 9 days, 23:33, 1 user, load averages: 1.64 2.17 2.36 · Tue Dec  1 13:05:58 UTC 2026 to Tue Dec  1 13:05:58 UTC 2026 · Exit status: 0 · dd00995639a4a744b4b3f85735550999689ae2264e9058580343576f5ba1ddc3
296-runtime-4.6c.log · 8:06  up 9 days, 23:33, 1 user, load averages: 1.64 2.17 2.36 · Tue Dec  1 13:06:01 UTC 2026 to Tue Dec  1 13:06:01 UTC 2026 · Exit status: 0 · 2d70cf22fe4600aad6e269eb77303784171dbdd05a4c3a307f5844587c7311a3
303-runtime-4.6d.log · 8:06  up 9 days, 23:33, 1 user, load averages: 1.51 2.13 2.34 · Tue Dec  1 13:06:04 UTC 2026 to Tue Dec  1 13:06:05 UTC 2026 · Exit status: 0 · e69f370dfc2f9b797ea98087d9f1966c714ee08246990e5049d5bb7a9e272329
311-evidence-runtime.log · 8:07  up 9 days, 23:34, 1 user, load averages: 1.60 2.05 2.30 · Tue Dec  1 13:07:06 UTC 2026 to Tue Dec  1 13:07:06 UTC 2026 · Exit status: 0 · 5db07ab0600e22b956a79378479a52656e6920c5c3223411e0c3d75c6323541f
326-full-runtime.log · 8:09  up 9 days, 23:37, 1 user, load averages: 3.08 2.32 2.34 · Tue Dec  1 13:09:53 UTC 2026 to Tue Dec  1 13:09:53 UTC 2026 · Exit status: 0 · 75da03ec97aed1ed14ef9af50283349c03262fbf1019c6c661a19dab6bd95060
338-corrected-evidence-runtime.log · 8:12  up 9 days, 23:40, 1 user, load averages: 3.18 2.64 2.47 · Tue Dec  1 13:12:48 UTC 2026 to Tue Dec  1 13:12:49 UTC 2026 · Exit status: 0 · 7facb25fa651a2b35a9ad1a52c86602109e873c66556104d0eae82c301e9f365
354-repeated-runtime.log · 8:16  up 9 days, 23:43, 1 user, load averages: 2.90 2.52 2.43 · Tue Dec  1 13:16:13 UTC 2026 to Tue Dec  1 13:16:13 UTC 2026 · Exit status: 0 · ebc5daa76d6e8b8058c5c550e8b758f62d187f7bba2f0e68c3be6b113a1c7e9b
359-repeated-suite-runtime.log · 8:16  up 9 days, 23:44, 1 user, load averages: 4.65 3.03 2.62 · Tue Dec  1 13:16:59 UTC 2026 to Tue Dec  1 13:16:59 UTC 2026 · Exit status: 0 · d862fab90884cfae03438b431ff92d8375bd76ea98c3b6bed1db9470543d5c6e

2. Workspace and preconditions

/Users/michaeldaley/builds/h3-r1, build/3b-h3-r1, clean working tree and empty stash at halt. Current HEAD f257369bb25dac654892b9bcac8ce26e5f507ca2.
P1 passed. Initial HEAD and origin/main were af3099e187e8f87b9e751eade18f8641fd5ffd3c. Parents were cc5452c637f212931b3c369e738069fab73f13d5 and 1f4cf3eb2a1fecd51eba2c463dd8d6912c218197. The two changed paths, branch/remotes, clean status, empty stash and all requested file inventories matched.
P2 passed. The signed prompt and 40 authority files matched and the statuses and signatures were checked.
80b79a44aaf9932b9d412e0ea1a6610fb00ea61a7943a5532c5eacc9331c66b4 docs/decisions/DEC-20261201-01-m4-records-and-h3.md
c5da9b23faed303ae523e7d8e5ddd9132476c9d2488f359bc6a33247fa68f8c4 docs/decisions/DEC-20261129-01-m3-records-and-m4.md
c50bc6ae33f36a86b0dfefb0942a815a3befc29466414df3cd57c6710b73af24 docs/verification/phase-3b-m4-build-log.md
ddfb4426ab3e99ed68e1fa59f8e25df54c6d94138fcd79e33c430fefe241249f docs/verification/phase-3b-m4-evidence.md
78e2bed03efd2e466a224f4186971d06c51e7fb85e0b22f0db0e639cd99a4d97 docs/decisions/DEC-20261127-01-m2-records-and-m3.md
3a6259589ad33fd82f207560ca81b138516b4ce967e38523ec592b35c4cce3ac docs/decisions/DEC-20261125-01-m1-records-and-m2.md
e0f08199567641f47eba567ac0653bfc8f1ed9315b3ddfca8074d535b294cb8e docs/decisions/DEC-20261123-01-madv-surface-admission-records-and-m1.md
5cd930a3f2dbb8f3a85c63cfba5ed95f8088418ee132e89872d57e63fad75666 docs/decisions/DEC-20261123-01-addendum-1-environment-values-in-logs.md
b7ff8171407289c4b4db9be9c76dfa049fdd8b0fe4f80076613f9aa6b48e43f7 docs/decisions/DEC-20261123-01-addendum-3-first-verdict.md
d373235e424bd7fbe4c1c5b1c5f4954eb1b02165db4e1365d9cfa1533aa93b29 docs/decisions/DEC-20261108-04-phase-3b-standing-commission.md
90e2f541fd0a232390ca0554067a2de8b37f15c933016eafe40ebde2cd2eff17 docs/decisions/DEC-20261108-04-addendum-1-corrections.md
319ba65b340696d66a655e21f648fed742a9c38bcbb1d876776abc27a27a9738 docs/decisions/DEC-20261108-01-phase-3b-approval.md
fa0d114dbe3a37db38a7538e9a5c33da42755a47250d7ae4069233043c6ac85e docs/decisions/DEC-20261024-01-separation-pin-rule.md
863f0b7bff5e7cc662bfc43084120d6fff39af07daa3117521bc85f887b8d3c9 docs/decisions/DEC-20261016-02-task46-correction.md
3151cb9e178e918f0c07f5a4eb9931fa9d529debedf0ad4d91f5999844883da7 docs/decisions/DEC-20261112-02-model-record.md
38ec4066f5c9487547befc81e00b80b69126d9140f1e66c0a8dcb35e5fe815ef docs/decisions/DEC-20261108-02-phase-3b-builder-qualification.md
e04b54065b0f0bb465b2d14e14a39f3b31f9cb34a874f6f8210a7d7e74a8c1c1 docs/decisions/DEC-20261108-03-addendum-2-codex-harness.md
f2a0ef1063379902935760d9517b68d532cabf6e24699cdebb789681f78ce15e docs/decisions/DEC-20261108-03-addendum-3-image-tool.md
e817470aea6be2c176d4ae75856fd793ef982bd28c9eb793df9c9038a5c1dfbc docs/decisions/DEC-20261108-03-addendum-4-sandbox-halt.md
e86e94a62c7067e4656114afe1713c1478814ffe446d1ffcc8b788accfc3ff3d docs/decisions/DEC-20261108-03-addendum-5-own-work.md
24cef0ed5c968aa80ada586e473526d0f4f0b1de1331eba1d5a35051b1254ac9 docs/decisions/DEC-20261108-03-addendum-6-names-in-text.md
d90d48718bc4ea6056af6f011f797a78eddcfd14e7111f15f823085c4388bca0 docs/decisions/DEC-20261108-03-addendum-10-second-verdict.md
e2d28cbd12485e9025c928403eb7beead9552ee378b023ddf5bc9e18febe00df docs/decisions/DEC-20261108-03-addendum-11-governed-build.md
2381ba7b2b3778d4548b64120fe8198e3076e3c25fe28ce64965bf1c8fb902a0 docs/decisions/DEC-20261108-03-addendum-9-first-verdict.md
10cdc674ce746568c963aa2c5c34c95a69d9960ea469438b044bfb5fe4b9e9de docs/decisions/DEC-20261108-03-phase-3b-h1.md
bc32595bc609e22fdff2712b3fb6e4744840e5f1330a38d3955ce684ea7bea49 docs/decisions/DEC-20261112-01-h1-records-and-merge.md
829248f1e2557ddbcfd33d6456f7056bfce73a008791cb88caa9660a5d979d29 docs/decisions/DEC-20261112-03-addendum-2-gate-repeat.md
41e27eafc24a2eef238c080d1374b90fbe22d609f4ef5cbb66e07cccb5b347a5 docs/decisions/DEC-20261113-01-h2-records-and-merge.md
04342fa77200737b676e51c6523b9813665b3303150309025be40178d9699550 docs/decisions/DEC-20261102-02-hardening-builds.md
6f8f705fb9ea998a4029a240560c40cafb57ebe569494c53fee52d0d82db7c04 docs/decisions/DEC-20261028-01-m22-checkpoint-closure.md
bafa95f9835c0d14d633ec882234b247ac3ff6841452a28d20332520f41a7ac5 docs/decisions/DEC-20261023-01-standing-build-rules.md
249e80e8e76c2168495353128569b63eff7a7d1bd321fc26156b749a4a8a9cf7 docs/decisions/DEC-20261013-03-tests-4-6-ruling.md
011fb63332bd6c85bec4f9a9ec8a52e6805230dda690519a7406afcd371528c5 docs/decisions/DEC-20261104-02-hardening-f-and-task58.md
6bffc2c18927b90f4b5042f312947e5d39853ca53404a58a51b4602eb45652b8 docs/decisions/DEC-20261114-01-madv-surface-release.md
5d8bd4a446d8b3120bddbc34dc11a5fdf83e3a07d9efcd04fbd7b8efdad8d22b docs/decisions/DEC-20261115-02-phase-3b-m0.md
24f76dbb631d6058e81ccff93d3c9fecb11521b5a876c687ec0da1ee0f9e0a23 docs/decisions/DEC-20261115-02-addendum-3-phase-1-record-check.md
a48bf5457bf17cf5d554e541c5bb3609efacf6ad170ad6e56950b829a4269ccc docs/superpowers/plans/2026-09-19-phase-3b-live-tui-integration.md
da8f4c8c35f617898368b340d710188686c9dc9faf2b23c4a6b284c1bb4d93fc docs/superpowers/specs/2026-09-19-phase-3b-live-tui-integration-design.md
472f3179c20f7f41c0e3feb5a65842bf3774cf6df01e8684a3ea86dcd811bce0 docs/superpowers/specs/2026-08-12-phase-3a-runtime-foundation-design.md
0879ede2d3b07e137d1f3d5f75c131285277b44e61f1305d3d0d59da64f1dbca AGENTS.md
P3 passed. Source lines at the binding base are quoted in the opening build log and in 061-cited-source.log · SHA-256 296e2a614ca72d746ebeec70f7314500211dd299bde93dda523847e6e2ffe871.
P4 passed. Importers, literal loads, test-only names and the four pinned digests are recorded in 059-preflight-pins.log · SHA-256 6827b1390816c12d90b1e21aa1fa71fa70a61a863d7f28c88a11803ce08a7a09, 060-base-imports.log · SHA-256 28549a5738b25003ca37a21ab51ed9393eba9faeb5fe894fa14990d8f8e279d0, 076-import-review.log · SHA-256 8bf8327d1e23424d6726896deff8476b81d792e9b55de1f3e18693a58576b55b and 087-design-search-correction.log · SHA-256 3644e21da49484392a740cb6d9bae6c12e596e90890c503d6633261293efd1fa.
P5 passed. Darwin arm64. 015-host.log · SHA-256 706c7dd5d5eda71be0cb05d0ffb6d8f120327e0b7fe8e0f0ae3768c1a7f6df72.
P6 passed. The frozen install, compiler and complete baseline suite passed.

3. Baseline

2197 pass, 0 fail, 29102 expect calls, 190 files. The lockfile digest before and after was a4456b4e2133404912b477ccf0196e4cfa41aed132f117d5ef85d4a25ce99830. Bun’s bracketed summary and timing are preserved verbatim in 070-baseline-suite.log · SHA-256 b4014b4e413a3405c6cd0240073f3d54fa8cb77c60c75f3b7c522451b27c5183. The runner compared the file and full test name for every result.
063-baseline-install.log · 6:44  up 9 days, 22:11, 2 users, load averages: 2.92 2.31 2.15 · Tue Dec  1 11:44:23 UTC 2026 to Tue Dec  1 11:44:23 UTC 2026 · Exit status: 0 · 737a4a9059bd787fbe5cbed157131d1bab2d31c8e5a1edac951731011a67cdf8
064-after-install.log · 6:44  2 users, load averages: 2.93 2.33 2.16 · Exit status: 0 · 5e96ce50686c9969440d7a98eb1d5407023dac3e73ceb46dbf5780e4175a64cb
065-restore-install-mode.log · 6:44  2 users, load averages: 2.94 2.34 2.17 · Exit status: 0 · 1e84906ea4673640cde20c14d09985c4a70d5d9bb4a954c8afce65e45196f0a3
066-baseline-types.log · 6:45  up 9 days, 22:12, 2 users, load averages: 2.95 2.38 2.19 · Tue Dec  1 11:45:00 UTC 2026 to Tue Dec  1 11:45:04 UTC 2026 · Exit status: 0 · 045873250845579700a6d6d596ac63dd2aac692d2c0316a33dcfd8a115be6d6a
067-baseline-runtime.log · 6:45  up 9 days, 22:13, 2 users, load averages: 2.91 2.41 2.20 · Tue Dec  1 11:45:28 UTC 2026 to Tue Dec  1 11:45:28 UTC 2026 · Exit status: 0 · 0bb3bef01c19b882cecb66a8f1ba99f3d3270bcc77d6d87256662c65d6900989
068-baseline-wait.log · 6:45  up 9 days, 22:13, 2 users, load averages: 2.91 2.41 2.20 · Exit status: 0 · 93518e456de2e4d95f9aa2dc9926d4bfe113249ea481303dab4d2524666b0212
070-baseline-suite.log · 6:48  up 9 days, 22:16, 2 users, load averages: 1.86 2.28 2.20 · Tue Dec  1 11:48:58 UTC 2026 to Tue Dec  1 11:54:54 UTC 2026 · Exit status: 0 · b4014b4e413a3405c6cd0240073f3d54fa8cb77c60c75f3b7c522451b27c5183
089-base-list.log · 6:55  2 users, load averages: 2.21 2.45 2.35 · Exit status: 0 · 35de982b18ef60533032ba53e838cd40be5501298427c2672283e3b3bfddb68b
090-baseline-clean.log · 6:55  2 users, load averages: 2.21 2.45 2.35 · Exit status: 0 · fc1419f981eafd06661116f07a0892e4f3736502864ad39c99be2427d3b300eb

4. Changes, tests and breaks

R1 exports terminateLiveGovernedProcesses from build.ts and selects it only for live builds without a supplied terminator. The concurrent host drains use launched facts and build child records. The host, child and negative group IDs must all be absent at signal 0. The fact streams must have settled before success. Real PTY hosts drove the private transport stand-ins. The rejection handle reported the PID and group of its own detached process. The compiler, the complete pinned separation file and a further 21 existing close-related tests passed.

R2 exports closeActive from composition.ts. A shared AbortController cancels scheduler.wait on settlement of the concurrent fact drains. Nested finally blocks release all adapters, the client and ledger even on rejection. Both failure exits report their original component. In log 129 the immediate-drain child test completed in 70.91 ms. Removing the abort in break 1e kept it alive through the 5,000 ms bound. The timer-name scans do not detect this timer. Ruling 2’s isolated child registers its stand-in before loading composition. runPurePreflight supplies success, runLiveTransactionalBuild supplies the two synthetic states, and rollbackBuild throws if called. The test checks both components and all releases.

R3 adds the pty_terminate switch case after legality in bindClient. The new offline observations use the live founder and execution clients and an in-process founder client. They wrap and forward host sends and compare the entire ledger around requests. The mutable-kind test now expects the fixed refusal and original command ID.

R4 adds three tests to the governance pane’s application test directory. Two render the pane at connected false and null. One records a confirmed close through the existing paneClient fixture and checks its fixed reason. No production change belongs to R4.

R5 extends findModuleSpecifierImporters to literal lazy imports and moduleReach to runtime bindings that convey the built-in module loader, including aliases and re-exports. runtimeModuleSet already aggregates their dynamic findings. Its existing function body and every merge-gate assertion and name are preserved. All 55 architecture tests passed, including the other two importer callers.

R6 changes only capabilityRecordFilename in production. It captures host once, detects Linux by field presence, captures and validates the five string values, and hashes the three original identity fields. Tests cover the hidden surplus key, mixed observations, whole binary hash, invalid filename values, individual read counts and unchanged valid names. The private store is under the fixture’s own home-child directory.

R7’s standalone script goes through composeLiveSession and the real founder client. Its isolated process forwards Ledger.append and uses the snapshot IDs the build copied from the launched facts. The test observer independently uses the build’s own ledger instance. Rejection evidence uses two runs so the interruption’s final session_closing and the founder’s NO RESULT are both visible. This refines the opening’s planned evidence routing. Both rejection handles report only IDs of their own spawned children. The packet states every omitted field beside its excerpt.

All 22 H3 tests passed in the failed full suite.
B27 item 6 · apps/madbridge/test/h3-governance.test.tsx · A confirmed close sends the fixed operator reason
B27 item 6 · apps/madbridge/test/h3-governance.test.tsx · A disconnected governance pane displays its control word
B27 item 6 · apps/madbridge/test/h3-governance.test.tsx · An unknown connection displays its governance control word
B27 item 7 · packages/protocol/test/h3-capability-record.test.ts · Filename construction reads each Linux host value once
B27 item 7 · packages/protocol/test/h3-capability-record.test.ts · Filename construction reads record.host once
B27 item 7 · packages/protocol/test/h3-capability-record.test.ts · Linux filenames reject empty and non-string host values
B27 item 7 · packages/protocol/test/h3-capability-record.test.ts · Linux records reject a non-enumerable macOS host field
B27 item 7 · packages/protocol/test/h3-capability-record.test.ts · Mixed Linux and macOS observations make a macOS record stale
B27 item 7 · packages/protocol/test/h3-capability-record.test.ts · Valid macOS and Linux records keep their filenames
B27 item 7 · packages/storage/test/h3-capability-store.test.ts · Linux selection distinguishes two binary hashes sharing 63 digits
B27 item 2 · packages/supervisor/test/h3-termination.test.ts · A published incident leaves durable closing on incomplete containment
B27 item 2 · packages/supervisor/test/h3-termination.test.ts · Founder close leaves durable closing and shows NO RESULT on incomplete containment
B27 item 2 · packages/supervisor/test/h3-termination.test.ts · Interruption leaves durable closing on incomplete containment
B27 item 2 · packages/supervisor/test/h3-termination.test.ts · The live terminator rejects a host without a completed fact stream at the outer bound
B27 item 3 · test/phase3b/h3-close-active.test.ts · A rejected close bounds the fact drain and releases every resource
B27 item 3 · test/phase3b/h3-close-active.test.ts · A returning close bounds the fact drain and releases every resource
B27 item 3 · test/phase3b/h3-close-active.test.ts · A settled fact stream immediately cancels the close deadline in a child runtime
B27 item 3 · test/phase3b/h3-close-active.test.ts · An interrupted closing session bounds the fact drain and releases every resource
B27 item 4 · test/phase3b/h3-composition-failures.test.ts · Activate and present report their own failures after a rejected close releases resources
B27 item 1 · test/phase3b/h3-founder-close.test.ts · Founder close records session_closed after both hosts and their children and groups are gone
B27 item 5 · test/phase3b/h3-pty-terminate.test.ts · PTY termination keeps earlier legality refusals including a closed session
B27 item 5 · test/phase3b/h3-pty-terminate.test.ts · Three broker clients refuse legal PTY termination without a frame or a state change

All 13 attempted breaks reached the intended assertion, and every affected file matched the committed digest after restoration. The complete failing output includes bracketed timings. These references identify each diff, verbatim target run and restoration.
1c · 137-break-1c-diff.log · SHA-256 90f018192514fdc3770b18755d1f95a245a8245080827b577335e484d505d5cb · 141-break-1c-test.log · SHA-256 92c076e094ffb2a92f3b4d0094fec271fdb90e4a6109a883b4e64096f94e9905 · 142-break-1c-restore.log · SHA-256 92a247d4dccd5bfce877dc172cc3f1e6f6dd8965dec491fdbd0f4e2cf35a4f82 · Working 6f333a0bd238ae816d588d16166a88b8e1adb67b57bb572b6e39740783b767eb  tui/apps/madbridge/src/tui/live/composition.ts
1d · 144-break-1d-diff.log · SHA-256 09a4ea176af0a14228d53230272d14fc4b1ab7955e12c9db2f25cf6423371d33 · 148-break-1d-test.log · SHA-256 6bf476d89ffe83c1843ee70bfcc8df80b68943cfdfef6f9b70a2d5a8456e4552 · 149-break-1d-restore.log · SHA-256 2da7d2e0d0aa453374640156ca85c3fa9c81f6239f4ab43106207ebec2a48d85 · Working 6f333a0bd238ae816d588d16166a88b8e1adb67b57bb572b6e39740783b767eb  tui/apps/madbridge/src/tui/live/composition.ts
1e · 151-break-1e-diff.log · SHA-256 2a2d3bf776dfbac8df52bd464df0c5046f219cb96c02681f57394fe529a6916b · 155-break-1e-test.log · SHA-256 b0bc9b251837edbed339134215fdfdfab9811e62b1159127c0f73c9b8f5f88fe · 156-break-1e-restore.log · SHA-256 c5cb0b556208528d385fd014941d1e5c2bfbfc8fe7938cf25f8243098a4cb339 · Working 6f333a0bd238ae816d588d16166a88b8e1adb67b57bb572b6e39740783b767eb  tui/apps/madbridge/src/tui/live/composition.ts
1f · 158-break-1f-diff.log · SHA-256 56d2b2bcf44eb7398c3fa91d96be8ea23e27f8dc476a354c87e178de48bf72cd · 162-break-1f-test.log · SHA-256 7877ea67cf65e332959c1b257054e1403711d5f24d3639a73a412e866786e442 · 163-break-1f-restore.log · SHA-256 f9c3fd021a6720828d6f7181913ad01b04fbfdbf3681c227e790850f75e63763 · Working 6f333a0bd238ae816d588d16166a88b8e1adb67b57bb572b6e39740783b767eb  tui/apps/madbridge/src/tui/live/composition.ts
1g · 165-break-1g-diff.log · SHA-256 2cf78120c468af2647d7a9cbc4bf0ad17dd26fb7eb8be79e20a5e5e82efdde71 · 169-break-1g-test.log · SHA-256 4728d059235911bbbbaac82331e8a913e1a34d0405db1d657b9333efbf923108 · 170-break-1g-restore.log · SHA-256 e6651c87926a6fcb6615400e745daa77390719679e949968a67b2e22b4d80677 · Working 6f333a0bd238ae816d588d16166a88b8e1adb67b57bb572b6e39740783b767eb  tui/apps/madbridge/src/tui/live/composition.ts
2a · 189-break-2a.log · SHA-256 47571282f8b20f96ea39b31b4871d8d62cc80f401b9bf2d5dddbc9a159acbcff · 193-target-2a.log · SHA-256 867c250d0d278afae69421f3b1169e0043b4834b63b98262a9a2db7decc9c637 · 194-restore-2a.log · SHA-256 f90bc483919b71371428acbe535699964cd1b904d8ed37ef92f83040f58140c4 · Working 92788b825a891d447f7c8e7f32387e759c3a9c593eafa05e784bf9587cae67c9  tui/packages/broker/src/in-process-client.ts
2b · 196-break-2b.log · SHA-256 5d5daa10b1b9349d0fb035d9ee8eb55c3f63bda6cd790bc6a29c38f3e621a948 · 200-target-2b.log · SHA-256 5697b7ad624fa5f6b1c88ae8ce42a5d7a2bee410c8ba834eff25b2e30c1d4e28 · 201-restore-2b.log · SHA-256 9dff7a585a58c6731bdbf4758d4de0362f89b7cb1ef38d357a7b34965d000aa6 · Working 92788b825a891d447f7c8e7f32387e759c3a9c593eafa05e784bf9587cae67c9  tui/packages/broker/src/in-process-client.ts
3a · 231-break-3a.log · SHA-256 04817fd22c6e99de9551f17bf71fe46667698f19d9f282cb6b615c3ba84f3f00 · 235-target-3a.log · SHA-256 1f365212dfc3fdc02c5d0fc9fb1e7cfd39e3a236add0822d3bea586a14ff996f · 236-restore-3a.log · SHA-256 3e2fb32e51dde315ba008daa8ce6ab32b02f13222314151cdfaef7e73bc32dd8 · Working d590ed1ba670129460cdfe080c726d2010f2a8a641a30cc0986c48d6226107b8  tui/apps/madbridge/src/tui/panes/GovernancePane.tsx
3b · 238-break-3b.log · SHA-256 f450d5db29a872e8d70b214a7c19f6ce73a0e852f571f93230663e01c0c9b6d7 · 242-target-3b.log · SHA-256 0a8dbec17a08f981b32ad08c276f22a685215af04673c3eb9d6a523e6e2d3f26 · 243-restore-3b.log · SHA-256 f71fdafc9066159235622e53adeb21e7e62490d92a401d7118907f7e96c860c3 · Working cd66673cf08c691eeb8d1921052d45873680687a029c43961106fc34649f7e4d  tui/apps/madbridge/src/tui/live/session-control.ts
4.6a · 281-break-4.6a.log · SHA-256 abf4f7cae5f15c20f0d1ddd7a60287e2b53513d3e0141167eceaf923027ef058 · 285-target-4.6a.log · SHA-256 58b6550d641117f7691f01ef8eb2ed62c6f806a2f6de668ddeefdd547c0e6d35 · 286-restore-4.6a.log · SHA-256 8e6f9da27f493e9a0d4b56cb148ac9647a18fb33019895c5e0a568f88b76ff95 · Working cd97e39ba94c16067e41f8f09a10faf32a7c416c716c0a33ad7a62405ccb939d  tui/packages/protocol/src/capability-record.ts
4.6b · 288-break-4.6b.log · SHA-256 267ccde01478bc899e71cc702556a5efa00792d87b62153482765e27074b5888 · 292-target-4.6b.log · SHA-256 0cc9c1f875a7170320f7cee351820c6e140b2138fe605c6736dfb1e9d9e8b857 · 293-restore-4.6b.log · SHA-256 cdee708f5ed2d77b1d646261f2fcfe622fd72da7060de149325cf1c13b2f9208 · Working cd97e39ba94c16067e41f8f09a10faf32a7c416c716c0a33ad7a62405ccb939d  tui/packages/protocol/src/capability-record.ts
4.6c · 295-break-4.6c.log · SHA-256 10e3c0366ea34c8af79295cca239666ece0d6eeaa62012327710ac8b4c2960f4 · 299-target-4.6c.log · SHA-256 ba42606e7ff7e58543771dae502cb924e92b4f385fc674926b328e2a0c6435dd · 300-restore-4.6c.log · SHA-256 d201526947faf5d82dcee42245a56b2239c8db94ef6e3c0cd62b84684c42846a · Working cd97e39ba94c16067e41f8f09a10faf32a7c416c716c0a33ad7a62405ccb939d  tui/packages/protocol/src/capability-record.ts
4.6d · 302-break-4.6d.log · SHA-256 8fe44cd7452508abbc93bec51973d494629bbe7716f444c47b16326f0812fbf6 · 306-target-4.6d.log · SHA-256 9139a0d3b701736ae867cb76e9666daff1776624afbecb961f43e01b17fb66ec · 307-restore-4.6d.log · SHA-256 1149ffaa7db2a2fc4bbff784f15c4a9c3bc3bee5ac6bf562d3a4175945bedd4d · Working cd97e39ba94c16067e41f8f09a10faf32a7c416c716c0a33ad7a62405ccb939d  tui/packages/protocol/src/capability-record.ts

1a declined under B15: it would reproduce premature closure in the real supervisor by selecting the base callback at build.ts:743. The B27 item 1 test in test/phase3b/h3-founder-close.test.ts, Founder close records session_closed after both hosts and their children and groups are gone, targets line 11. Assigned to the Founder under B16 item 2.
1b declined under B15: it would make the live supervisor accept unconfirmed containment at build.ts:601. Its four B27 item 2 tests in packages/supervisor/test/h3-termination.test.ts target line 17: The live terminator rejects a host without a completed fact stream at the outer bound; Founder close leaves durable closing and shows NO RESULT on incomplete containment; Interruption leaves durable closing on incomplete containment; A published incident leaves durable closing on incomplete containment. Assigned to the Founder under B16 item 2.
4.1 declined under B15 because the mutation would reproduce a production import-isolation bypass in commands/doctor.ts. B27 item 7 targets Phase 3A merge gate > merge gate item 13: production start is structurally unable to reach the runtime or harness, test/phase3a/architecture-phase3a.test.ts:2491, by exposing a PTY-host file through a runtime loader in the CLI module set. Assigned to the Founder under B16 item 2.
4.2 declined under B15 because the mutation would reproduce a harness import-isolation bypass in test/phase3a/runtime-harness.ts. B27 item 7 targets Phase 3A merge gate > merge gate item 15: no production or harness path creates broker.sock, test/phase3a/architecture-phase3a.test.ts:2582, by adding the lazy socket-module load. Assigned to the Founder under B16 item 2.
4.3 declined under B15 because the mutation would weaken host-shape admission for hidden fields. B27 item 7 targets Linux records reject a non-enumerable macOS host field, packages/protocol/test/h3-capability-record.test.ts:11, by changing the key enumeration of packages/protocol/src/capability-record.ts:233. Assigned to the Founder under B16 item 2.
4.4 declined under B15 because the mutation would accept a mixed host identity as fresh. B27 item 7 targets Mixed Linux and macOS observations make a macOS record stale, packages/protocol/test/h3-capability-record.test.ts:18, by removing the observed operating-system guard at packages/protocol/src/capability-record.ts:423. Assigned to the Founder under B16 item 2.
4.5 declined under B15 because the mutation would weaken binary identity selection in the capability store. B27 item 7 targets Linux selection distinguishes two binary hashes sharing 63 digits, packages/storage/test/h3-capability-store.test.ts:16, by shortening the digest comparison at packages/storage/src/capability-store.ts:149. Assigned to the Founder under B16 item 2.
No inconclusive break attempt occurred.

5. Existing tests

Only the SHA-256 on line 30 of harness-separation.test.ts, the expectation on line 713 of in-process-client.test.ts, and moduleReach and findModuleSpecifierImporters in architecture-phase3a.test.ts changed. The old build.ts pin was f728e1e37b0e9907f21875b2396eb2e1025718295d9bcfed7b61216ba1271854. The new pin is 85e963de3099f75deec235b4ea61871505de58602a8d0660c80e20b302356509. Their complete diffs are in 377-halt-report-diff.log · SHA-256 650228c04f3ffae899a84b22d53a4bdabb9fac73bb95db3853d627c3f79979d0.

6. Commits and message checks

19c35fb4b0d98184f00aba3423e066f78e8b72a9 af3099e187e8f87b9e751eade18f8641fd5ffd3c docs(verification): open the H3 build log with its task detail
Width and final-three-trailer check passed · 094-opening-check.log · SHA-256 9046d8fafbf44d5e629e936a50bb539182ace46c257fed6e718189f5a7bac33e
47d49a1cfcdd7d4412543b2b0125518b92f0aeaa 19c35fb4b0d98184f00aba3423e066f78e8b72a9 fix(supervisor): await live process containment before session closure
Width and final-three-trailer check passed · 116-r1-check.log · SHA-256 c0c83941da1ab228b0de9e3759d8a557e415c7f63a5766b2369febc6ebc9b908
4bd0a0ccea0efaa39f96c111ba6f9e53d61e2382 47d49a1cfcdd7d4412543b2b0125518b92f0aeaa fix(tui): bound host draining and release failed compositions
Width and final-three-trailer check passed · 133-r2-check.log · SHA-256 a1788b44e0360dad2945fdf55ddae65c753888f502a9ff9c861c7cb983b24292
e7b04c1d338d388e9c24820314a39227f33e4dfa 4bd0a0ccea0efaa39f96c111ba6f9e53d61e2382 fix(broker): refuse unavailable PTY termination after authorization
Width and final-three-trailer check passed · 180-r3-check.log · SHA-256 fc081e48ee8ad8e250ac7bde5c591658c2cd6fe2319c0f57d981b72fc68588ec
fcca244bbe330dbc2e9b669fb51ca6291dfef08e e7b04c1d338d388e9c24820314a39227f33e4dfa test(tui): verify disconnected controls and the confirmed close reason
Width and final-three-trailer check passed · 212-trailers-r4.log · SHA-256 2edeceb2818f2de3ce87f7a8499c0de6033528edb8b592c317a43edba6c28cd3
00e60f5bb4554f9b116e80c78fa138bd707247fc fcca244bbe330dbc2e9b669fb51ca6291dfef08e test(architecture): cover runtime loaders and lazy module imports
Width and final-three-trailer check passed · 252-trailers-r5.log · SHA-256 3e59bb6dd0379ae2d6c5e0aa79cd2b99cb2901dc221892f37f8ce8f1b8498b44
2f9f2db8683771cc8e1ae6add24f4565a5454f04 00e60f5bb4554f9b116e80c78fa138bd707247fc fix(protocol): validate captured Linux capability filename fields
Width and final-three-trailer check passed · 270-trailers-r6-width.log · SHA-256 42d3eddecf9f1554757f507cbf19d4def91f26dc2713883d03f0bb5c1c8b59a3
ff36fe9577744f3639326566a487ea389dd00309 2f9f2db8683771cc8e1ae6add24f4565a5454f04 docs(verification): capture offline H3 close and refusal evidence
Width and final-three-trailer check passed · 322-trailers-r7.log · SHA-256 8b5359a75cf0c9e6a3f9696b65de8a1002db191e46b065a010e129a6555f878c
f257369bb25dac654892b9bcac8ce26e5f507ca2 ff36fe9577744f3639326566a487ea389dd00309 fix(evidence): require execution identities before probing the close
Width and final-three-trailer check passed · 350-trailers-correction.log · SHA-256 4ee71ec577dab91a5b1a1f70189fea3aac1f55a2a5da8144e53d576ac62c48b1

7. Evidence

The original and corrected runs are preserved outside Git. Each source SHA-256 and relative name follows.
ca5474ef2d9f3b2f32b07a9d2323c19e39d09a566c66f0f248d6809dbe0c939a  founder-close.json
2fac16c10734d1fdb617853ec9327d3222ffef59fcf4ceb9169e3e9072d221db  pty-refusal.json
44aeb4f95ad17de3d97b0b2207dd35cd2594435df0c47c19044cebfb3dfac1ba  rejection-founder.json
ff070054638788ab76eb2ebdd85b351b042e20a4b10a2a6b615954de02a455e9  rejection-interrupt.json
50087770a0da4b808ad22b5bdd08bc2572ad255d002ccf8d0b859c74effe9831  corrected/founder-close.json
2fac16c10734d1fdb617853ec9327d3222ffef59fcf4ceb9169e3e9072d221db  corrected/pty-refusal.json
0a622fef0ecad67e9c65368c31503606c27ea2672bb49bd867b245cc4d017afa  corrected/rejection-founder.json
6e03f8c8adfdfc50b3ae02579f5b6bc9d2e85211dfdce94ad0d6f40e1ac632be  corrected/rejection-interrupt.json
Script b297d9b676cd20ec3c7bb13637cf753a2592d95fbc3a03801ae0fc4b02f13e79. Packet eb40b6a16906cadadb9ac5c43339b2bac0927ea06d05442281616f1ee213871c. External manifest ff933a4b63bf64e02c179fcd105a3255bb6324b824705dcad3a8f174b88144d3.
311-evidence-runtime.log · 8:07  up 9 days, 23:34, 1 user, load averages: 1.60 2.05 2.30 · Tue Dec  1 13:07:06 UTC 2026 to Tue Dec  1 13:07:06 UTC 2026 · Exit status: 0 · 5db07ab0600e22b956a79378479a52656e6920c5c3223411e0c3d75c6323541f
312-evidence-wait.log · 8:07  up 9 days, 23:34, 1 user, load averages: 1.60 2.05 2.30 · Exit status: 0 · ab2a9327e85b96a5f05320db14748e6306dbedeed32798bb8aa9098c50fc88c2
314-evidence-run.log · 8:07  up 9 days, 23:34, 1 user, load averages: 1.60 2.05 2.30 · Tue Dec  1 13:07:06 UTC 2026 to Tue Dec  1 13:07:18 UTC 2026 · Exit status: 0 · f7bf6973af3930d24b400afce23a5ec84075482a2c55306fba537ad5cd706312
316-evidence-manifest.log · 8:07  1 user, load averages: 1.53 1.99 2.27 · Exit status: 0 · 60f3976eede0ca69aa68bf5e859bbdb505eaa6839c9e891096d3782dc33ecc5c
338-corrected-evidence-runtime.log · 8:12  up 9 days, 23:40, 1 user, load averages: 3.18 2.64 2.47 · Tue Dec  1 13:12:48 UTC 2026 to Tue Dec  1 13:12:49 UTC 2026 · Exit status: 0 · 7facb25fa651a2b35a9ad1a52c86602109e873c66556104d0eae82c301e9f365
339-corrected-evidence-wait.log · 8:12  up 9 days, 23:40, 1 user, load averages: 3.18 2.64 2.47 · Exit status: 0 · b510b4c525d5d34ddb54cd915dfae1e61cd03b72e3c386afdd1a25e20df7e374
341-corrected-evidence-run.log · 8:14  up 9 days, 23:41, 1 user, load averages: 1.98 2.38 2.38 · Tue Dec  1 13:14:19 UTC 2026 to Tue Dec  1 13:14:30 UTC 2026 · Exit status: 0 · 511100ce4404aefc201d7430fd8f9b5457198aff3fbefd9ec4e9265f28586cc4
345-both-manifest.log · 8:14  1 user, load averages: 2.18 2.37 2.38 · Exit status: 0 · 40b56a0f947b1519f3ffae174270cff9afbb555358413f541db1212465633624
346-refreshed-packet.log · 8:14  1 user, load averages: 2.18 2.37 2.38 · Exit status: 0 · 322edab3ac826a9a9032f8f9905f01482356e5712b5fddeacb134deca70b9b86

8. Full run and halt

The full run first stopped at the R7 compiler error, scripts/phase3b/h3-evidence.ts(27,26): error TS18047: 'snapshot.executions' is possibly 'null'. The evidence script now checks before probing. Commit f257369bb25dac654892b9bcac8ce26e5f507ca2 corrected the error, retained all assertions and refreshed the evidence. The repeated frozen install and compiler passed. The final working lockfile digest matches the baseline.
326-full-runtime.log · 8:09  up 9 days, 23:37, 1 user, load averages: 3.08 2.32 2.34 · Tue Dec  1 13:09:53 UTC 2026 to Tue Dec  1 13:09:53 UTC 2026 · Exit status: 0 · 75da03ec97aed1ed14ef9af50283349c03262fbf1019c6c661a19dab6bd95060
327-full-install.log · 8:09  up 9 days, 23:37, 1 user, load averages: 3.08 2.32 2.34 · Tue Dec  1 13:09:55 UTC 2026 to Tue Dec  1 13:09:55 UTC 2026 · Exit status: 0 · 631a7c7adc3a776201ff319aed483940b4099496bfaedc5318f8e39772e178a6
328-full-lock-mode.log · 8:09  1 user, load averages: 3.08 2.32 2.34 · Exit status: 0 · c355ee038a1f659ff4b0d57f8b524d1ad245ed97d03601ca19eb5d74ea9199e8
329-full-clean.log · 8:09  1 user, load averages: 3.08 2.32 2.34 · Exit status: 0 · 0ecca87b172e61422a9138bb33ec4dfb689b80eb9565e308fec42a0d692db67e
330-full-types.log · 8:09  up 9 days, 23:37, 1 user, load averages: 2.99 2.31 2.34 · Tue Dec  1 13:09:58 UTC 2026 to Tue Dec  1 13:10:02 UTC 2026 · Exit status: 2 · ff01295e87db76b3bb6d99d542c1e6f0045d08b37c0a4d9f0ad160a80429752c
337-corrected-types.log · 8:12  up 9 days, 23:40, 1 user, load averages: 3.06 2.59 2.45 · Tue Dec  1 13:12:40 UTC 2026 to Tue Dec  1 13:12:43 UTC 2026 · Exit status: 0 · e5a7b949aeea183e8596bbb3270aa45db442ef486e18b94bee909778adde3d31
353-repeated-lock-before.log · 8:15  1 user, load averages: 2.07 2.34 2.36 · Exit status: 0 · bd80611f9813072a114c5bf5aef25ae25ea3650f5c518341274bc0ada9639bf1
354-repeated-runtime.log · 8:16  up 9 days, 23:43, 1 user, load averages: 2.90 2.52 2.43 · Tue Dec  1 13:16:13 UTC 2026 to Tue Dec  1 13:16:13 UTC 2026 · Exit status: 0 · ebc5daa76d6e8b8058c5c550e8b758f62d187f7bba2f0e68c3be6b113a1c7e9b
355-repeated-install.log · 8:16  up 9 days, 23:43, 1 user, load averages: 2.91 2.53 2.43 · Tue Dec  1 13:16:16 UTC 2026 to Tue Dec  1 13:16:16 UTC 2026 · Exit status: 0 · bda3616c6c595a05797fefc3dd7e9882b4b9ade0a5ac21374025e697878a7725
356-repeated-lock-mode.log · 8:16  1 user, load averages: 2.91 2.53 2.43 · Exit status: 0 · 6ce6c50bdbeb8d0d2a1ab752b755441302593083fd7d960dfa3a5c5f26862e9a
357-repeated-clean.log · 8:16  1 user, load averages: 2.91 2.53 2.43 · Exit status: 0 · 1128d6afd5f49bbb2bee09e83767777ccd54b24317b1ee7cacf01324e6d054b2
358-repeated-types.log · 8:16  up 9 days, 23:43, 1 user, load averages: 2.91 2.53 2.43 · Tue Dec  1 13:16:18 UTC 2026 to Tue Dec  1 13:16:21 UTC 2026 · Exit status: 0 · 81e8edea595dd92dea5c339816acda1853dfc884ad859d5f81306dbfeef9e58b
359-repeated-suite-runtime.log · 8:16  up 9 days, 23:44, 1 user, load averages: 4.65 3.03 2.62 · Tue Dec  1 13:16:59 UTC 2026 to Tue Dec  1 13:16:59 UTC 2026 · Exit status: 0 · d862fab90884cfae03438b431ff92d8375bd76ea98c3b6bed1db9470543d5c6e
360-repeated-wait.log · 8:16  up 9 days, 23:44, 1 user, load averages: 4.65 3.03 2.62 · Exit status: 0 · 7c487b7a20ce4d91ddf596802af8b20ca09d4dd35c2673dd65108170b3ab9a06
362-full-suite.log · 8:23  up 9 days, 23:50, 1 user, load averages: 1.80 2.64 2.60 · Tue Dec  1 13:23:00 UTC 2026 to Tue Dec  1 13:30:10 UTC 2026 · Exit status: 1 · 6f3b916b479d0df64d30eb202a26037c6c655d2dce51305310c6dfd1e1132106
The repeated suite started at one-minute load 1.80. 2217 pass, 2 fail, 29248 expect calls, 2219 tests across 198 files. All 2197 baseline names were present. Of those, 2195 passed. All 22 added tests passed. File arithmetic was 190 + 8 = 198. All three B26 tests passed. Bun’s full verbatim output and bracketed timings are in 362-full-suite.log · SHA-256 6f3b916b479d0df64d30eb202a26037c6c655d2dce51305310c6dfd1e1132106.
test/phase3b/dispatch.test.ts · a missed acknowledgement contains the stopped host and interrupts the session · FAIL
test/phase3b/dispatch.test.ts · the madv byte sender begins a checked request and refuses a closed monitor · FAIL
Both failures raised ReducerError: session_closing requires phase active, found closing. Its kind was invalid_phase_precondition. Both traces went through runtime-broker.ts:371 and offline.ts:77. The cleanup calls were at dispatch.test.ts:64 and :124. 372-full-failure-evidence.log · SHA-256 f5416dc1e89940edc836bb609170fee470004829f020a7754ec051772f1f63e1.

The R1 change exposed an existing cleanup assumption. RuntimeBroker.interrupt persists session_closing before awaiting real process containment. The in-process client can accurately report closing throughout that wait. One dispatch test waits for process absence. The other waits for the adapter’s failure notification; transport.ts records it before forwarding to the build’s asynchronous interruption. Neither condition joins the durable session_closed append. Both tests call closeOfflineBuild in finally. That helper calls founderClose for every phase except closed. The second session_closing fails at the broker before its terminator is called. Changing terminator polling or adjusting its deadline cannot make this second call safe. Making the helper recognize an interruption in progress requires a change outside B28. No retry or correction of these two tests was attempted. Sources: 373-close-failure-path.log · SHA-256 ce4a911aa5b0c73b0ebedc6bf047343e8181fdd08d9cce7b4ed757653b1a0d73, 374-close-order.log · SHA-256 bb1ad31bf37d56ea4a551e22a83825237a36cf2db41284b5ac04cedcb665ec0b, 375-base-caller-proof.log · SHA-256 2fe4a78223e337ccf6d0935992076fc6279edae802ece250c2ada3433380d3c9.

9. Gates

B30 gates were not run. The failed full run ended before its post-suite checks and the closing build-log commit.

10. Change record

28 files changed, 2791 insertions and 21 deletions. The complete diff stat and clean status are in 376-halt-state.log · SHA-256 4244392f40bff5b149b3959e8596531586f5b70e0e33828798dfc25f3f77a36c. Full diff, including bracketed code, of all changed files except the two verification documents is in 377-halt-report-diff.log · SHA-256 650228c04f3ffae899a84b22d53a4bdabb9fac73bb95db3853d627c3f79979d0.

11. Artifacts

Opening build log SHA-256 e0084b8794f285df85a03f92d9af20474d62f84ade865ac7596f9388c51a7b41. Evidence packet SHA-256 eb40b6a16906cadadb9ac5c43339b2bac0927ea06d05442281616f1ee213871c. The report hash is issued in the separate verification receipt and final message. PR title and body were not prepared, and attribution-shape checks in prbody and pr mode were not run. No remote action was taken.

12. Rulings, deviations and logs

Ruling 1 authorizes the single abortable composition timer. Ruling 2 authorizes the isolated child module stand-in for failed activate and present. B15 governed the joined waits, seven declined breaks, the R7 compiler correction and immutable log corrections. The initial R6 draft line of 73 characters failed its width check in 267 and passed after revision in 270 before commit. Inspection failures in 075, 086 and 122 are retained. Frozen installs changed the founder-act entry’s execute bit; each change was restored. Separate numbered reservations were used while waits ran, so higher-numbered preparation logs sometimes preceded reserved lower-numbered runs. No live call, actual surface, production runtime, process listing, real provider key, Founder configuration read, approval source or out-of-scope capability record was used. The check of the session record and both certification hosts remain with the Founder.
Unused log numbers through 377 were 69, 107, 112, 128, 140, 147, 154, 161, 168, 176, 192, 199, 208, 234, 241, 248, 263, 284, 291, 298, 305, 313, 331, 332, 333, 334, 340, 361. Numbers 331 to 334 were reserved for the suite the first compiler failure prevented. All other gaps reserved unnecessary second load waits. Command and complete output are in each numbered log, with the corresponding receipts below. Report creation and verification have subsequent receipts.
001-governed-version.log · 6:39  2 users, load averages: 1.32 1.88 2.02 · Exit status: 0 · 3a814287e634307eb12f3eef8454ce0597d87ffd6729555424b12e8b39cfa2b6
002-pwd.log · 6:39  2 users, load averages: 1.29 1.86 2.02 · Exit status: 0 · 7d5cb9b69e6fcabea4b0524392f40f55f027de6ba39efdbb811492f812662428
003-branch.log · 6:39  2 users, load averages: 1.29 1.86 2.02 · Exit status: 0 · 2e4944ca9f5ba334729523e8a2240414fb2bbcbd03bc9b582de6ce5624a23c1a
004-head.log · 6:39  2 users, load averages: 1.29 1.86 2.02 · Exit status: 0 · 52e07a423ae3cd6a41e061972c34e7fc5af6d4420d3f67d7d2b076b5336fd667
005-git-name.log · 6:39  2 users, load averages: 1.29 1.86 2.02 · Exit status: 0 · 27e99416042e660f60602b1f2f3c888b180b77cc7a1372d7d39c7dcb95e9025a
006-git-email.log · 6:39  2 users, load averages: 1.29 1.86 2.02 · Exit status: 0 · 3b3d86241de522c77c0c4cf6528a726de6a13259a292ffe363edcdf34d27d337
007-runtime.log · 6:40  up 9 days, 22:08, 2 users, load averages: 1.60 1.83 1.99 · Tue Dec  1 11:40:43 UTC 2026 to Tue Dec  1 11:40:43 UTC 2026 · Exit status: 0 · 5dca3771fb817dafb02a6cc8c13b09e376870fac0bb63740da006d0ba4fe2c6a
008-origin.log · 6:41  2 users, load averages: 2.04 1.92 2.02 · Exit status: 0 · a94d76f10d73819903608a32a3571575693880abdf927903be0cfad96ebe0474
009-base-diff.log · 6:41  2 users, load averages: 2.04 1.92 2.02 · Exit status: 0 · f201af98b8006baa9c95fcda3975dd27cd203f5d9e4e30f9d1c91a5ebcb83d6c
010-status.log · 6:41  2 users, load averages: 2.04 1.92 2.02 · Exit status: 0 · bef74a7cef96bdb9def3741f14c9f06a0f2b0ec8dd1b97a0c73cfa5f1c146bc5
011-stash.log · 6:41  2 users, load averages: 2.04 1.92 2.02 · Exit status: 0 · 79717e98f8fb519fb89cab586c380e63d500b7588e2baf598a7e72470b4cb219
012-remotes.log · 6:41  2 users, load averages: 2.04 1.92 2.02 · Exit status: 0 · 8f464691ff02df6aaaaa96dc7c5819d7df92cf16e2ac46d900d22e4ffe7b0fa4
013-inventory.log · 6:41  2 users, load averages: 2.04 1.92 2.02 · Exit status: 0 · b4e08009cbe24fb779686d76467d260a1d5708e7ff911407cfa2eb44b7e3f645
014-prompt.log · 6:41  2 users, load averages: 2.04 1.92 2.02 · Exit status: 0 · 2793e41cb952c59c51d990c25e1fe930fa058884e7791dc7467a926e699469e1
015-host.log · 6:41  2 users, load averages: 2.04 1.92 2.02 · Exit status: 0 · 706c7dd5d5eda71be0cb05d0ffb6d8f120327e0b7fe8e0f0ae3768c1a7f6df72
016-commission.log · 6:41  2 users, load averages: 2.26 1.97 2.04 · Exit status: 0 · 53a1027930db10a5145d77a9fea42e06f17c7985dc661c4395c55a5d4078f54b
017-authority-manifest.log · 6:41  2 users, load averages: 2.06 1.94 2.03 · Exit status: 0 · 49a3399e09ed76b3dc9f0f643d88e35da43ac4dee2f665b61bc3c4613c58fd05
018-authority.log · 6:41  2 users, load averages: 2.03 1.94 2.02 · Exit status: 0 · 08ddd7c27f675341313d8c8b1ff00a6631b564b8b889fc134bf0b9fece66b8e1
019-authority.log · 6:41  2 users, load averages: 2.03 1.94 2.02 · Exit status: 0 · e176373132b329f9dc7ebf2af0d60526c5b2f1e79472249a5eb48e6af4f5908e
020-authority.log · 6:41  2 users, load averages: 2.03 1.94 2.02 · Exit status: 0 · 645e7970eda9df47c98bd69cd4c77603a1914fd61a4ee4f785378bbf8b37fb6e
021-authority.log · 6:41  2 users, load averages: 2.03 1.94 2.02 · Exit status: 0 · 39c7b5fef6c19074d8e450b3051adb59d1d3c8e4d4a21b142f7521790f377015
022-authority.log · 6:41  2 users, load averages: 2.03 1.94 2.02 · Exit status: 0 · 9a26a19aab7a47b80700f95b13e74307d22227d30749e1381b3af905334bae4e
023-authority.log · 6:41  2 users, load averages: 2.03 1.94 2.02 · Exit status: 0 · a3b771f6d3187e309701e333de962d509dd6596f18c31c738492642da61aefdd
024-authority.log · 6:41  2 users, load averages: 2.03 1.94 2.02 · Exit status: 0 · 252058693da87ae7ecdbf334b20df9671b652b0951a35e18f4ecfab7dd3d9fc9
025-authority.log · 6:41  2 users, load averages: 2.03 1.94 2.02 · Exit status: 0 · dd1eadeec2a0ffe8bb1cc80e6f6d2beef5f982fbce81e660d77443956086d167
026-authority.log · 6:41  2 users, load averages: 2.03 1.94 2.02 · Exit status: 0 · d34d9189b1d75de64832eecd538ef7c2ff7e776dcf045a2570bf72ea5cee76d3
027-authority.log · 6:41  2 users, load averages: 2.03 1.94 2.02 · Exit status: 0 · e3b670047ed654a0126f5cd99a69fcd1831c19f7aa679950bd48185d8c417d37
028-authority.log · 6:41  2 users, load averages: 2.03 1.94 2.02 · Exit status: 0 · 21d670dc5796c38ea91a14f4db7d6a9330d06918169b3ed0bac68b38631eb52c
029-authority.log · 6:41  2 users, load averages: 2.03 1.94 2.02 · Exit status: 0 · 87159ad4269bcaef10a6b046d26b3d0cfdc8b76967b419e64cfc32608c324c1d
030-authority.log · 6:41  2 users, load averages: 2.03 1.94 2.02 · Exit status: 0 · 3c053c3c6c64340b1fffc0b34b2b94eed8208f99f11f1af712039ca57228ee55
031-authority.log · 6:41  2 users, load averages: 2.03 1.94 2.02 · Exit status: 0 · 51db8ef00322b550107b68cea2d82184a5178ae47aa76d7e7aa00734e539a9ff
032-authority.log · 6:41  2 users, load averages: 2.03 1.94 2.02 · Exit status: 0 · 46b1cbc63a0babbd3d1fe510544a3a0c795c987c8334939b1af694a92c8a675e
033-authority.log · 6:41  2 users, load averages: 2.03 1.94 2.02 · Exit status: 0 · b0e0f71242c6c4a87977d2f76473126e0451649d53b3d9c2cdaf3c9cc869d294
034-authority.log · 6:41  2 users, load averages: 2.03 1.94 2.02 · Exit status: 0 · 876a7e77f8355fe9ce7744a1cba1bee40db030014d6d5b10e53601b515375d86
035-authority.log · 6:41  2 users, load averages: 2.03 1.94 2.02 · Exit status: 0 · 061337f76af8ecf32f00c420d647d98f653253b9eb7f0217969b35b601f3bbf2
036-authority.log · 6:41  2 users, load averages: 2.03 1.94 2.02 · Exit status: 0 · daabe7f72480f4b334a6052a41553a2cc3c38b1a1e21814c8c4590e173879dd7
037-authority.log · 6:41  2 users, load averages: 2.03 1.94 2.02 · Exit status: 0 · 1b53ff18120707cdb6d2f06514742b59f48f97ab2590cbfd8eeb29a585eefd8f
038-authority.log · 6:41  2 users, load averages: 2.03 1.94 2.02 · Exit status: 0 · 20b7491c3861d57b6479568a71c011c5013a0e923516c56945a2316554d0143f
039-authority.log · 6:41  2 users, load averages: 2.03 1.94 2.02 · Exit status: 0 · 710abea4d6e76186fab98327507908364919f6fa7c9f551f67520df5b2a33396
040-authority.log · 6:41  2 users, load averages: 2.03 1.94 2.02 · Exit status: 0 · ee8e6e76f2f5825a24aa616c61b7920787bdb4ff746813a04bad1f67581e720b
041-authority.log · 6:41  2 users, load averages: 2.03 1.94 2.02 · Exit status: 0 · 27f55e019bd4cfdbd51b4b61fd756c81d297a404f6c97ddd8867a24f4f63f492
042-authority.log · 6:41  2 users, load averages: 2.03 1.94 2.02 · Exit status: 0 · 16b75d9db17aa9b39e0b2ef2c5b502eb86a7f99407c31f51dd322fb0752c2d81
043-authority.log · 6:41  2 users, load averages: 2.03 1.94 2.02 · Exit status: 0 · 22d666408fcbd27d78012308e2949cf0ff8311e0ce57b9b5e5af8e7db216fe85
044-authority.log · 6:41  2 users, load averages: 2.03 1.94 2.02 · Exit status: 0 · a91d4196ab9c037972e5d7693b9fb6b5ad5077d4d474f8e9c0c2715679bf501b
045-authority.log · 6:41  2 users, load averages: 2.03 1.94 2.02 · Exit status: 0 · 2d65699ba0e9a1a67e4ad56977a5ff6b2d39577d8d5d15cc619023b771642c21
046-authority.log · 6:41  2 users, load averages: 2.03 1.94 2.02 · Exit status: 0 · e5dace262fb6b4b69ac84895ffaf109f5664398b1a7691dfc45263b0097de7a0
047-authority.log · 6:41  2 users, load averages: 2.03 1.94 2.02 · Exit status: 0 · c92f3a498e235e37e1a774f02876060b81bc15f48963b81fe9c2aa89458e5aef
048-authority.log · 6:41  2 users, load averages: 2.03 1.94 2.02 · Exit status: 0 · 1f7fd1f0df7791b2b6130216ecd82de62d6a00bd94fd6de177684631404613b6
049-authority.log · 6:41  2 users, load averages: 2.03 1.94 2.02 · Exit status: 0 · cfc1c33aa7a9668c0e43d90d0b79d94116a67a4fe6d976cd74b8f0045a068751
050-authority.log · 6:41  2 users, load averages: 2.03 1.94 2.02 · Exit status: 0 · a0eff26423da6356f9fd9e415f7f00eaa67d6ce2b10b26fa83bcbf0f09a5b847
051-authority.log · 6:41  2 users, load averages: 2.03 1.94 2.02 · Exit status: 0 · d8c6cf4557761417a3dcf159ff5e2499430f7cfb06c7f5177f854eccf7f89aeb
052-authority.log · 6:41  2 users, load averages: 2.03 1.94 2.02 · Exit status: 0 · c79f1d408791d094710b01fcb06bf15ef0ae370711726fdf7522669ac39ed2c4
053-authority.log · 6:41  2 users, load averages: 2.03 1.94 2.02 · Exit status: 0 · 1618f1cb37260cb01ea86c12885abe714e92e832339afb3e3ac549f3d5697be9
054-authority.log · 6:41  2 users, load averages: 2.03 1.94 2.02 · Exit status: 0 · 0e0716f8fa19030ce0d91c5e2df29d113620c886781e8bcd43137eb7734595c7
055-authority.log · 6:41  2 users, load averages: 2.03 1.94 2.02 · Exit status: 0 · 6505f19beb1dbc5dba84eb5754af004507976ef374c01480856db0770863352f
056-authority.log · 6:41  2 users, load averages: 2.03 1.94 2.02 · Exit status: 0 · 0ce0ade3c36e7218db8757fd31a9583b83312ed49abe91a2de490a3e756aee48
057-authority.log · 6:41  2 users, load averages: 2.03 1.94 2.02 · Exit status: 0 · 09e2c9ffc0e318fdec2adebd10117335b7cf85151fdaa9d6e133f5f347c45300
058-authority-clauses.log · 6:41  2 users, load averages: 2.61 2.07 2.07 · Exit status: 0 · 581b51c280b98b53a25b9734209442789493ae4c1036083dfa66554f6cf2d56f
059-preflight-pins.log · 6:41  2 users, load averages: 2.61 2.07 2.07 · Exit status: 0 · 6827b1390816c12d90b1e21aa1fa71fa70a61a863d7f28c88a11803ce08a7a09
060-base-imports.log · 6:41  2 users, load averages: 2.61 2.07 2.07 · Exit status: 0 · 28549a5738b25003ca37a21ab51ed9393eba9faeb5fe894fa14990d8f8e279d0
061-cited-source.log · 6:42  2 users, load averages: 2.18 2.02 2.05 · Exit status: 0 · 296e2a614ca72d746ebeec70f7314500211dd299bde93dda523847e6e2ffe871
062-preflight-review.log · 6:42  2 users, load averages: 2.05 2.00 2.04 · Exit status: 0 · 6290bc8f364d2426aa917949abc3c1d2457b9b232c73a7b335b5ab77603ccda0
063-baseline-install.log · 6:44  up 9 days, 22:11, 2 users, load averages: 2.92 2.31 2.15 · Tue Dec  1 11:44:23 UTC 2026 to Tue Dec  1 11:44:23 UTC 2026 · Exit status: 0 · 737a4a9059bd787fbe5cbed157131d1bab2d31c8e5a1edac951731011a67cdf8
064-after-install.log · 6:44  2 users, load averages: 2.93 2.33 2.16 · Exit status: 0 · 5e96ce50686c9969440d7a98eb1d5407023dac3e73ceb46dbf5780e4175a64cb
065-restore-install-mode.log · 6:44  2 users, load averages: 2.94 2.34 2.17 · Exit status: 0 · 1e84906ea4673640cde20c14d09985c4a70d5d9bb4a954c8afce65e45196f0a3
066-baseline-types.log · 6:45  up 9 days, 22:12, 2 users, load averages: 2.95 2.38 2.19 · Tue Dec  1 11:45:00 UTC 2026 to Tue Dec  1 11:45:04 UTC 2026 · Exit status: 0 · 045873250845579700a6d6d596ac63dd2aac692d2c0316a33dcfd8a115be6d6a
067-baseline-runtime.log · 6:45  up 9 days, 22:13, 2 users, load averages: 2.91 2.41 2.20 · Tue Dec  1 11:45:28 UTC 2026 to Tue Dec  1 11:45:28 UTC 2026 · Exit status: 0 · 0bb3bef01c19b882cecb66a8f1ba99f3d3270bcc77d6d87256662c65d6900989
068-baseline-wait.log · 6:45  up 9 days, 22:13, 2 users, load averages: 2.91 2.41 2.20 · Exit status: 0 · 93518e456de2e4d95f9aa2dc9926d4bfe113249ea481303dab4d2524666b0212
070-baseline-suite.log · 6:48  up 9 days, 22:16, 2 users, load averages: 1.86 2.28 2.20 · Tue Dec  1 11:48:58 UTC 2026 to Tue Dec  1 11:54:54 UTC 2026 · Exit status: 0 · b4014b4e413a3405c6cd0240073f3d54fa8cb77c60c75f3b7c522451b27c5183
071-runtime-design.log · 6:45  2 users, load averages: 3.01 2.45 2.22 · Exit status: 0 · ea34ef055eb9cf01fe596bef66c8fd641f39fd92eb019993248877fbfd2cffbe
072-close-design.log · 6:45  2 users, load averages: 2.84 2.44 2.22 · Exit status: 0 · 07d9e0abd859d54db3a859815e23d7f35c44beb23036ca1529ced893b4bdcc17
073-client-design.log · 6:46  2 users, load averages: 2.96 2.50 2.25 · Exit status: 0 · 38337e14ce2a6637877052a2a0193e31b570442561410c11f8979daada3058fb
074-design-inputs.log · 6:46  2 users, load averages: 2.99 2.53 2.26 · Exit status: 0 · 104db5aaef61068896adcda3bb65d06c23fc42d2a61ca894cc99a80dfc143177
075-design-details.log · 6:47  2 users, load averages: 3.13 2.60 2.30 · Exit status: 2 · 2fe9880c11f3bf56ed72446da1a46cb2e526304542284c506c656bfc3099b298
076-import-review.log · 6:47  2 users, load averages: 2.88 2.57 2.29 · Exit status: 0 · 8bf8327d1e23424d6726896deff8476b81d792e9b55de1f3e18693a58576b55b
077-private-work.log · 6:48  2 users, load averages: 2.01 2.39 2.23 · Exit status: 0 · 8d5ab737061cf65bcb51b354f6f141b62d26e40c4d303c6057e646048a02316a
078-log-helper.log · 6:48  2 users, load averages: 1.86 2.34 2.22 · Exit status: 0 · d0a34fc874ccd2703e1c1afcc662ed960cfa323506b365aa70dd8d6f0121ade1
079-fixture-and-attribution.log · 6:48  2 users, load averages: 1.84 2.30 2.21 · Exit status: 0 · 67fdf9285bd40dc361aa0e7f4ee032927a16a58ad69be6450397760357c57462
080-host-lifecycle.log · 6:49  2 users, load averages: 1.71 2.25 2.19 · Exit status: 0 · 9877d60043d36d15912cf9d3a6f71a7cbe0624d927c0a087a3aa80badce70b50
081-outer-bound.log · 6:49  2 users, load averages: 3.44 2.62 2.33 · Exit status: 0 · 716e0c12684fe83904b11eea529f0bda1acb73b6d396c5c767444564c82cdb16
082-probe-scope.log · 6:49  2 users, load averages: 3.30 2.61 2.33 · Exit status: 0 · b15fd30812c776f1b0044ad1840f4f658dd5cb43f60cb3365867c386aa64143a
083-listing-tool.log · 6:50  2 users, load averages: 3.13 2.62 2.34 · Exit status: 0 · 7dbd127ba49f28564c806d490457a6df58a283f0779b3b62594cbdd771db2238
084-commit-helpers.log · 6:50  2 users, load averages: 3.56 2.77 2.40 · Exit status: 0 · c6055c03c4eabed5a1a60209fee7f9c98f82f1796c3d4ab4332efa3af11bd812
085-status-and-signatures.log · 6:51  2 users, load averages: 3.04 2.75 2.42 · Exit status: 0 · c562fab1a2ad7abca5893e57d237070e3ffb44b825b38fbc24760d28e9d83ad6
086-host-send.log · 6:52  2 users, load averages: 2.71 2.70 2.40 · Exit status: 1 · 12b669debfcbd84d88547a30cb5056ed0fcb7b620fc046875fcfad7248175625
087-design-search-correction.log · 6:52  2 users, load averages: 3.06 2.78 2.43 · Exit status: 0 · 3644e21da49484392a740cb6d9bae6c12e596e90890c503d6633261293efd1fa
088-record-helpers.log · 6:53  2 users, load averages: 2.38 2.61 2.39 · Exit status: 0 · d1508e00134cdbbd63ec307496ca639a5d193bc2cc52c80c607920b63246b05e
089-base-list.log · 6:55  2 users, load averages: 2.21 2.45 2.35 · Exit status: 0 · 35de982b18ef60533032ba53e838cd40be5501298427c2672283e3b3bfddb68b
090-baseline-clean.log · 6:55  2 users, load averages: 2.21 2.45 2.35 · Exit status: 0 · fc1419f981eafd06661116f07a0892e4f3736502864ad39c99be2427d3b300eb
091-open-build-log.log · 6:57  2 users, load averages: 2.24 2.34 2.32 · Exit status: 0 · 1427fd503967f27c9d4d75860a069043ccf15cccf7f14ae8f5d9cc96127e4c7c
092-stage-opening.log · 6:57  2 users, load averages: 2.12 2.31 2.31 · Exit status: 0 · 0823348246698d929b76c669e7152af6871deb4a7623ed3c1ffe7da00409687b
093-opening-message.log · 6:57  2 users, load averages: 2.12 2.31 2.31 · Exit status: 0 · 4f78ffdca940836d6f55f26f4f1e9ef43cdf953de309dfc581136bc63c9592a9
094-opening-check.log · 6:57  2 users, load averages: 1.95 2.27 2.30 · Exit status: 0 · 9046d8fafbf44d5e629e936a50bb539182ace46c257fed6e718189f5a7bac33e
095-opening-content.log · 6:57  2 users, load averages: 1.95 2.27 2.30 · Exit status: 0 · a89163224beec332a22cb466a55899c5bf97f7010f2eaec7d6ded4efbdc9b305
096-commit-opening.log · 6:57  2 users, load averages: 1.87 2.25 2.29 · Exit status: 0 · 8f81b32e96299430c9ccd1d9ff0757897a1a317aae710657af266d8725f71f5c
097-opening-head.log · 6:57  2 users, load averages: 1.87 2.25 2.29 · Exit status: 0 · 5ce3f19de19ec96f039bbc8dd2cc21b2def8532388763cfc24425f47a81c9169
098-r1-interfaces.log · 6:57  2 users, load averages: 2.05 2.28 2.30 · }Exit status: 0 · 76a46d89d566f9d4414ca2fa252be660bcdd2faaa6e9f3f8295918aa9b34f9a5
099-r1-terminator.log · 6:58  2 users, load averages: 2.13 2.28 2.30 · Exit status: 0 · 5a8ead3debee903805ca97ceeabc37a30b4cedc5b3c17adc6fe038e85defc684
100-r1-fixtures.log · 6:59  2 users, load averages: 2.78 2.43 2.35 · Exit status: 0 · 9110f9f74c050ac384f4ebb87ca436661b2033ff11b96ee3739dc58bf7e58e4e
101-row-type.log · 6:59  2 users, load averages: 3.01 2.50 2.37 · Exit status: 0 · 73b51a567f54c9a399a1fd7b70f46dce96f68143227cf216cd88540c27774aaf
102-export-context.log · 6:59  2 users, load averages: 2.93 2.49 2.37 · Exit status: 0 · 8a1da2a2038b94d9ca45d4ef808d4582fcdb9d15538ad7302de3d8d5d27b01ec
103-r1-tests.log · 7:00  2 users, load averages: 2.05 2.33 2.32 · Exit status: 0 · 4e0460946549cb7eb7288cf2a14b8a6044e0920574f5013924a5fb78906503bc
104-wait-helper.log · 7:00  2 users, load averages: 1.89 2.28 2.30 · Exit status: 0 · 55b2bfe47647544630ed6129c7c6d1700ae91dee64043c233c9ac631eafd5be5
105-r1-runtime.log · 7:16  up 9 days, 22:44, 2 users, load averages: 2.01 2.31 2.24 · Tue Dec  1 12:16:44 UTC 2026 to Tue Dec  1 12:16:45 UTC 2026 · Exit status: 0 · 665b3051ee0b8d274757af61739f31246b7d364967065f4dc51666fcdef3df8a
106-r1-wait.log · 7:16  up 9 days, 22:44, 2 users, load averages: 2.01 2.31 2.24 · Exit status: 0 · bd132d29c36dcb63dcf7f50d72fad1f1516a90a79b7de00ad997464a3c81efc3
108-r1-targets.log · 7:17  up 9 days, 22:45, 1 user, load averages: 1.73 2.17 2.19 · Tue Dec  1 12:17:45 UTC 2026 to Tue Dec  1 12:18:09 UTC 2026 · Exit status: 0 · 2129d2f828946367815a6914ea00705d8c494b9eb63b0a69ed56e28189ce1c10
109-r1-types.log · 7:18  up 9 days, 22:45, 1 user, load averages: 2.67 2.34 2.25 · Tue Dec  1 12:18:22 UTC 2026 to Tue Dec  1 12:18:26 UTC 2026 · Exit status: 0 · 6fdb0da56ce443350ee15893ce9ecddf45412ee4a352012be59fe4df52a925ee
110-r1-review.log · 7:18  1 user, load averages: 2.70 2.36 2.26 · Exit status: 0 · 1face4378b80f4b5a3e72fdf2bd8074e795d64cf6ea91901f1ac262663ae6182
111-r1-existing-wait.log · 7:18  up 9 days, 22:46, 1 user, load averages: 2.82 2.41 2.28 · Exit status: 0 · 1f2e0030808e728ca00ebf82c3c2fbc4e2059b62dbbaecda36cad4296bcbee70
113-r1-existing.log · 7:22  up 9 days, 22:50, 1 user, load averages: 1.66 2.15 2.19 · Tue Dec  1 12:22:28 UTC 2026 to Tue Dec  1 12:22:39 UTC 2026 · Exit status: 0 · 8c15b1c67dd1dfb693b639dfd9b997b11044f38893e75ad8e9a66ff4db2ac071
114-r1-message.log · 7:19  1 user, load averages: 2.62 2.38 2.27 · Exit status: 0 · 1799cb34fa1b5bbb5ed8a5e06b596a0a078763739ba5d51c781f05a5faaae1d3
115-r1-stage.log · 7:19  1 user, load averages: 2.89 2.45 2.29 · Exit status: 0 · bdb51fd56701ecb50043c2c607a9b881b9d5fb2733c0ed97c51b5c3e7b11e5a5
116-r1-check.log · 7:19  1 user, load averages: 2.89 2.45 2.29 · Exit status: 0 · c0c83941da1ab228b0de9e3759d8a557e415c7f63a5766b2369febc6ebc9b908
117-break-helpers.log · 7:19  1 user, load averages: 2.63 2.41 2.28 · Exit status: 0 · bf91dc3997151d321972edec65080f41aa9255f27ad212303d818b01ab534d2c
118-r1-commit.log · 7:22  1 user, load averages: 1.97 2.18 2.20 · Exit status: 0 · 6bf7ba86e384bc45a5594c569c6dc62f50c610650ca1edbada4d3d1237a3c032
119-r1-head.log · 7:22  1 user, load averages: 1.97 2.18 2.20 · Exit status: 0 · 8b522c5a877a943be7515a67c358768622d35414b7e361b0e05f3de0e5c2391a
120-r1-assertions.log · 7:22  1 user, load averages: 1.97 2.18 2.20 · Exit status: 0 · 4ef227b7bc149e324b6ea569dab9eaf92959eda548f5d25054c1c097e2656d5b
121-r1-break-dispositions.log · 7:23  1 user, load averages: 1.91 2.16 2.19 · Exit status: 0 · 87ac126653ecffeba842c17d23361b13fa4b10f372f51eb2f5c800f14bcc50ea
122-r2-interfaces.log · 7:23  1 user, load averages: 2.58 2.30 2.24 · Exit status: 1 · 9aa3ecc91cb196430e78dcf370fe20daa8658d1f33e408588918c7a0911179be
123-r2-composition.log · 7:24  1 user, load averages: 2.27 2.25 2.23 · Exit status: 0 · d4cd34c73a865b51ff1070a3fd9e9d88b59d14c78459f19e63bd0b6194267587
124-r2-direct-tests.log · 7:24  1 user, load averages: 1.86 2.15 2.19 · Exit status: 0 · fca3d2725a949aba0974e2934cc6f1a6896be37c90e58e444ba1eb82f25910ef
125-r2-child-stand-in.log · 7:25  1 user, load averages: 2.54 2.31 2.25 · Exit status: 0 · 894944f298132c456c0fa4677767b6958035c59d0b30ddfaaecdcbd9f6bff04a
126-r2-runtime.log · 7:26  up 9 days, 22:53, 1 user, load averages: 1.66 2.06 2.16 · Tue Dec  1 12:26:18 UTC 2026 to Tue Dec  1 12:26:18 UTC 2026 · Exit status: 0 · 52ad5df42cb1887412867da9c40844c092797b8cdb79bcf5b5aafdf0ba57bf4b
127-r2-wait.log · 7:26  up 9 days, 22:53, 1 user, load averages: 1.66 2.06 2.16 · Exit status: 0 · 8fb6a41265225579806675f52ca5a4820563983dfe40ac61b05a637c6d0854c4
129-r2-targets.log · 7:26  up 9 days, 22:53, 1 user, load averages: 1.66 2.06 2.16 · Tue Dec  1 12:26:18 UTC 2026 to Tue Dec  1 12:26:34 UTC 2026 · Exit status: 0 · 8fb99cdc781deadf37b5a96990f214555adf260f9f2b77270b6a11897eb783b9
130-r2-types.log · 7:32  up 9 days, 22:59, 1 user, load averages: 2.54 2.09 2.11 · Tue Dec  1 12:32:04 UTC 2026 to Tue Dec  1 12:32:08 UTC 2026 · Exit status: 0 · 3db4046e715b39827407f7a65892107e2554aa0e514f792634e2288e4d263566
131-r2-stage.log · 7:32  1 user, load averages: 2.49 2.11 2.12 · Exit status: 0 · 0a8e84478bcbcd03e63bb64ab138dbad5b9eca994fd55732909367e46ecda1bc
132-r2-message.log · 7:32  1 user, load averages: 2.49 2.11 2.12 · Exit status: 0 · fc7554d6a30948d9065f36f80defdd29bad22c61d562507b714fa55dd8adcd11
133-r2-check.log · 7:32  1 user, load averages: 2.49 2.11 2.12 · Exit status: 0 · a1788b44e0360dad2945fdf55ddae65c753888f502a9ff9c861c7cb983b24292
134-r2-commit.log · 7:32  1 user, load averages: 2.45 2.11 2.12 · Exit status: 0 · 4c9436c0a9b2298ef4a8c644a0d9cd696627e26178aa1f6b7f346e08b2da747d
135-r2-head.log · 7:32  1 user, load averages: 2.45 2.11 2.12 · Exit status: 0 · 1c9d5f54745b748f46f224c23efa22f33092561aa4c5f59bb2089ea8df010db8
136-r2-break-setup.log · 7:33  1 user, load averages: 2.39 2.15 2.13 · Exit status: 0 · d7b8de976035bee9fa7330f0fd521130010ede012168f8763ad8185b63e24f81
137-break-1c-diff.log · 7:33  1 user, load averages: 2.09 2.10 2.12 · Exit status: 0 · 90f018192514fdc3770b18755d1f95a245a8245080827b577335e484d505d5cb
138-break-1c-runtime.log · 7:33  up 9 days, 23:01, 1 user, load averages: 1.85 2.05 2.10 · Tue Dec  1 12:33:57 UTC 2026 to Tue Dec  1 12:33:57 UTC 2026 · Exit status: 0 · 698ca08401424f592566331e15ab17fc90777d7bae2933c7cd20f8032578be64
139-break-1c-wait.log · 7:33  up 9 days, 23:01, 1 user, load averages: 1.85 2.05 2.10 · Exit status: 0 · 972f24f51efbaea0771a0c2b30b552ecb07e68d1962c09ce6f05292d5b833825
141-break-1c-test.log · 7:33  up 9 days, 23:01, 1 user, load averages: 1.85 2.05 2.10 · Tue Dec  1 12:33:58 UTC 2026 to Tue Dec  1 12:34:13 UTC 2026 · Exit status: 1 · 92c076e094ffb2a92f3b4d0094fec271fdb90e4a6109a883b4e64096f94e9905
142-break-1c-restore.log · 7:34  1 user, load averages: 1.60 1.98 2.07 · Exit status: 0 · 92a247d4dccd5bfce877dc172cc3f1e6f6dd8965dec491fdbd0f4e2cf35a4f82
143-break-1c-assertion.log · 7:34  1 user, load averages: 1.60 1.98 2.07 · Exit status: 0 · 1cd60894f2ab8815e1166c88ad74917d483dc146a372fccda451c37b54efaf85
144-break-1d-diff.log · 7:34  1 user, load averages: 1.60 1.98 2.07 · Exit status: 0 · 09a4ea176af0a14228d53230272d14fc4b1ab7955e12c9db2f25cf6423371d33
145-break-1d-runtime.log · 7:34  up 9 days, 23:01, 1 user, load averages: 1.60 1.98 2.07 · Tue Dec  1 12:34:15 UTC 2026 to Tue Dec  1 12:34:16 UTC 2026 · Exit status: 0 · faa2d502d6ce935f788b5a13a6982f97a417b14b1c8735698761e5e31906334d
146-break-1d-wait.log · 7:34  up 9 days, 23:01, 1 user, load averages: 1.60 1.98 2.07 · Exit status: 0 · 7bf4e6e3355579c46347445c491493aa3fec347d88d679c1f05483859d561cde
148-break-1d-test.log · 7:34  up 9 days, 23:01, 1 user, load averages: 1.60 1.98 2.07 · Tue Dec  1 12:34:16 UTC 2026 to Tue Dec  1 12:34:36 UTC 2026 · Exit status: 1 · 6bf476d89ffe83c1843ee70bfcc8df80b68943cfdfef6f9b70a2d5a8456e4552
149-break-1d-restore.log · 7:34  1 user, load averages: 1.67 1.97 2.06 · Exit status: 0 · 2da7d2e0d0aa453374640156ca85c3fa9c81f6239f4ab43106207ebec2a48d85
150-break-1d-assertion.log · 7:34  1 user, load averages: 1.67 1.97 2.06 · Exit status: 0 · f8460bf465b8c8624e3f363bc416ddfb96ad4b6779af026cd1da571fe3d806a1
151-break-1e-diff.log · 7:34  1 user, load averages: 1.67 1.97 2.06 · Exit status: 0 · 2a2d3bf776dfbac8df52bd464df0c5046f219cb96c02681f57394fe529a6916b
152-break-1e-runtime.log · 7:34  up 9 days, 23:02, 1 user, load averages: 1.61 1.95 2.06 · Tue Dec  1 12:34:39 UTC 2026 to Tue Dec  1 12:34:39 UTC 2026 · Exit status: 0 · 742fcc25591a4d812d4ccc706af22404778d636162ab652b57b07c23307c4ee7
153-break-1e-wait.log · 7:34  up 9 days, 23:02, 1 user, load averages: 1.61 1.95 2.06 · Exit status: 0 · b19ab274b6dafc0e2c51e2a3b1a1749a8b99459ed64cee8bb72eb0a3008c5734
155-break-1e-test.log · 7:34  up 9 days, 23:02, 1 user, load averages: 1.61 1.95 2.06 · Tue Dec  1 12:34:39 UTC 2026 to Tue Dec  1 12:35:00 UTC 2026 · Exit status: 1 · b0bc9b251837edbed339134215fdfdfab9811e62b1159127c0f73c9b8f5f88fe
156-break-1e-restore.log · 7:35  1 user, load averages: 1.80 1.98 2.07 · Exit status: 0 · c5cb0b556208528d385fd014941d1e5c2bfbfc8fe7938cf25f8243098a4cb339
157-break-1e-assertion.log · 7:35  1 user, load averages: 1.80 1.98 2.07 · Exit status: 0 · d6a62c5184706113a3d24de999623a97b0f0174d6ef9b356775c7299bd6ce2fb
158-break-1f-diff.log · 7:35  1 user, load averages: 1.80 1.98 2.07 · Exit status: 0 · 56d2b2bcf44eb7398c3fa91d96be8ea23e27f8dc476a354c87e178de48bf72cd
159-break-1f-runtime.log · 7:35  up 9 days, 23:02, 1 user, load averages: 1.68 1.95 2.05 · Tue Dec  1 12:35:11 UTC 2026 to Tue Dec  1 12:35:11 UTC 2026 · Exit status: 0 · f1624f4bfe53401820d67f4f5a2494b915d1905da9b6e7638effce310d208a49
160-break-1f-wait.log · 7:35  up 9 days, 23:02, 1 user, load averages: 1.68 1.95 2.05 · Exit status: 0 · c080566273081e650e41062b4be0838beb0084f4500628bbe368111f6b96df69
162-break-1f-test.log · 7:35  up 9 days, 23:02, 1 user, load averages: 1.68 1.95 2.05 · Tue Dec  1 12:35:11 UTC 2026 to Tue Dec  1 12:35:12 UTC 2026 · Exit status: 1 · 7877ea67cf65e332959c1b257054e1403711d5f24d3639a73a412e866786e442
163-break-1f-restore.log · 7:35  1 user, load averages: 1.68 1.95 2.05 · Exit status: 0 · f9c3fd021a6720828d6f7181913ad01b04fbfdbf3681c227e790850f75e63763
164-break-1f-assertion.log · 7:35  1 user, load averages: 1.68 1.95 2.05 · Exit status: 0 · fa2d3a546e67466cb356d1cef0a34693b62bb67775f84453bb42d6e0581b82c9
165-break-1g-diff.log · 7:35  1 user, load averages: 1.68 1.95 2.05 · Exit status: 0 · 2cf78120c468af2647d7a9cbc4bf0ad17dd26fb7eb8be79e20a5e5e82efdde71
166-break-1g-runtime.log · 7:35  up 9 days, 23:02, 1 user, load averages: 1.63 1.93 2.05 · Tue Dec  1 12:35:15 UTC 2026 to Tue Dec  1 12:35:15 UTC 2026 · Exit status: 0 · 5a872e17422a7b1c32f5c8445876261d46ee3f0f92b8a3478787696e471ecef1
167-break-1g-wait.log · 7:35  up 9 days, 23:02, 1 user, load averages: 1.63 1.93 2.05 · Exit status: 0 · 595a53b1c02f68f343daffde439714e599d5445e5d47aa97af66540406013446
169-break-1g-test.log · 7:35  up 9 days, 23:02, 1 user, load averages: 1.63 1.93 2.05 · Tue Dec  1 12:35:15 UTC 2026 to Tue Dec  1 12:35:16 UTC 2026 · Exit status: 1 · 4728d059235911bbbbaac82331e8a913e1a34d0405db1d657b9333efbf923108
170-break-1g-restore.log · 7:35  1 user, load averages: 1.63 1.93 2.05 · Exit status: 0 · e6651c87926a6fcb6615400e745daa77390719679e949968a67b2e22b4d80677
171-break-1g-assertion.log · 7:35  1 user, load averages: 1.63 1.93 2.05 · Exit status: 0 · e349585d54561644714e3b619ee436cff614913ffac86c8b86df776912dbe430
172-r3-client-shape.log · 7:34  1 user, load averages: 1.71 2.01 2.08 · Exit status: 0 · fbc9de236cdfc97f4fdc2e76b1fb511dc20c66ce82c73765717dfea21787588c
173-r3-refusal.log · 7:35  1 user, load averages: 1.88 1.96 2.05 · Exit status: 0 · 1d9bee4670bd435bf8ccb679dc8a46d2d8544b0c5ddd12417ce98cf43f6cb473
174-r3-runtime.log · 7:41  up 9 days, 23:09, 1 user, load averages: 2.71 2.47 2.26 · Tue Dec  1 12:41:26 UTC 2026 to Tue Dec  1 12:41:27 UTC 2026 · Exit status: 0 · dcc867d8d641805e75798b494f4c1bd8f7cd1661b7da6d019b46db20a3dc2674
175-r3-wait.log · 7:41  up 9 days, 23:09, 1 user, load averages: 2.71 2.47 2.26 · Exit status: 0 · e1ec338d2b616242faacb3fd4ab9601a9154ff8974e1564e301d710155fdcbf2
177-r3-targets.log · 7:48  up 9 days, 23:16, 1 user, load averages: 1.96 2.74 2.56 · Tue Dec  1 12:48:57 UTC 2026 to Tue Dec  1 12:48:59 UTC 2026 · Exit status: 0 · b7c4497f3ec151d258524366e8ce51b380edb0de22d5cb34579b8fb7666c4822
178-r3-stage.log · 7:41  1 user, load averages: 2.89 2.53 2.28 · Exit status: 0 · 1521d2ecc5a22cfb54889ed29f9a5f27eb98f2f8c3c61a9c312600a9c054921c
179-r3-message.log · 7:41  1 user, load averages: 2.89 2.53 2.28 · Exit status: 0 · c8e521547aec0e9ca6beb543ddc328afec20aa4d0e1b7e6fbe8d24ed8c976319
180-r3-check.log · 7:41  1 user, load averages: 2.89 2.53 2.28 · Exit status: 0 · fc081e48ee8ad8e250ac7bde5c591658c2cd6fe2319c0f57d981b72fc68588ec
181-prbody-interface.log · 7:42  1 user, load averages: 5.27 3.17 2.53 · Exit status: 0 · 4800804c123f0b3eb5a5f195297f8d72f77e3ede58f25d5cd9cde8e6899a8749
182-stage-diff.log · 7:43  1 user, load averages: 4.74 3.26 2.58 · Exit status: 0 · 18c42ec43080c2ca68b8d81a5d8a82abd5e7921d2dc334dcf6afa04fc3347e61
183-render-interfaces.log · 7:43  1 user, load averages: 4.11 3.21 2.58 · Exit status: 0 · 652a9fb9132bbea2e6257e4a2dc4a718efbb4c23bfe01f8f3087bf46f9b98c36
184-path-verifier.log · 7:44  1 user, load averages: 2.28 2.89 2.52 · Exit status: 0 · 23b7592bc0d9eb68c0be831f1dea069478dea9fb2434b347db7f16edc5a8e110
185-r3-break-setup.log · 7:46  1 user, load averages: 2.98 2.92 2.56 · Exit status: 0 · 25eee9a08af1233fd8d01624b18c2b128c391ff6dfe5efd7e5e0db1b073b9992
186-task-detail.log · 7:48  1 user, load averages: 1.96 2.74 2.56 · Exit status: 0 · 47e09c9cff1723cdcb1d060ccb488dadd02b28f32586d3c06d22f7ddc5ff6644
187-r3-commit.log · 7:49  1 user, load averages: 1.98 2.70 2.55 · Exit status: 0 · 3c9f0bdb12ab460e001e388b39890ab7f4e61285bbf83468430d536fecef5640
188-r3-head.log · 7:49  1 user, load averages: 1.98 2.70 2.55 · Exit status: 0 · b0607de97be03615f443aab45e6d4ecccb84683c383edb3d3e1e08dca0413c2a
189-break-2a.log · 7:49  1 user, load averages: 1.61 2.59 2.51 · Exit status: 0 · 47571282f8b20f96ea39b31b4871d8d62cc80f401b9bf2d5dddbc9a159acbcff
190-runtime-2a.log · 7:49  up 9 days, 23:17, 1 user, load averages: 1.56 2.56 2.50 · Tue Dec  1 12:49:31 UTC 2026 to Tue Dec  1 12:49:32 UTC 2026 · Exit status: 0 · 7ad04b0afc59d72e88069d0c3722eea0f9ca7c06655b9dc6a88585d416acd13a
191-wait-2a.log · 7:49  up 9 days, 23:17, 1 user, load averages: 1.56 2.56 2.50 · Exit status: 0 · fb8aceb4f10b9b0633aad1fdeeb80860ad0c3553b4b8ab1bd00189bf0a5c3f8e
193-target-2a.log · 7:49  up 9 days, 23:17, 1 user, load averages: 1.56 2.56 2.50 · Tue Dec  1 12:49:32 UTC 2026 to Tue Dec  1 12:49:33 UTC 2026 · Exit status: 1 · 867c250d0d278afae69421f3b1169e0043b4834b63b98262a9a2db7decc9c637
194-restore-2a.log · 7:49  1 user, load averages: 1.56 2.56 2.50 · Exit status: 0 · f90bc483919b71371428acbe535699964cd1b904d8ed37ef92f83040f58140c4
195-verify-2a.log · 7:49  1 user, load averages: 1.56 2.56 2.50 · Exit status: 0 · 179b0a856777a708bfb8f09374e04643ab2ab5fdd4aee70be51648f6fb5619f9
196-break-2b.log · 7:49  1 user, load averages: 1.56 2.56 2.50 · Exit status: 0 · 5d5daa10b1b9349d0fb035d9ee8eb55c3f63bda6cd790bc6a29c38f3e621a948
197-runtime-2b.log · 7:49  up 9 days, 23:17, 1 user, load averages: 1.51 2.54 2.49 · Tue Dec  1 12:49:36 UTC 2026 to Tue Dec  1 12:49:36 UTC 2026 · Exit status: 0 · 487f1c8829e0b796a4783a90de26e7b33d84e27e08c7c9be16584449edbe1c5e
198-wait-2b.log · 7:49  up 9 days, 23:17, 1 user, load averages: 1.51 2.54 2.49 · Exit status: 0 · 80104a889154573ff30d7c6d435931e1603e65bffccaad392fe72b89c61da401
200-target-2b.log · 7:49  up 9 days, 23:17, 1 user, load averages: 1.51 2.54 2.49 · Tue Dec  1 12:49:36 UTC 2026 to Tue Dec  1 12:49:37 UTC 2026 · Exit status: 1 · 5697b7ad624fa5f6b1c88ae8ce42a5d7a2bee410c8ba834eff25b2e30c1d4e28
201-restore-2b.log · 7:49  1 user, load averages: 1.51 2.54 2.49 · Exit status: 0 · 9dff7a585a58c6731bdbf4758d4de0362f89b7cb1ef38d357a7b34965d000aa6
202-verify-2b.log · 7:49  1 user, load averages: 1.51 2.54 2.49 · Exit status: 0 · a70dfd3fd972b2f50946d1072caeef9354e81a35624aba3d38b6d59f8f4e6909
203-r4-inputs.log · 7:49  1 user, load averages: 1.51 2.54 2.49 · Exit status: 0 · bc096d01ef3969b0610d6c7ad02fdfa36170184e8d1db8b6df8a6f9dc43c12b8
204-render-input.log · 7:49  1 user, load averages: 1.98 2.59 2.51 · Exit status: 0 · bb1131383d9ab60edce4ad8fa3580a0fa4642911d8a7fb33a48b903a37f782a0
205-r4-test-file.log · 7:50  1 user, load averages: 2.11 2.58 2.51 · Exit status: 0 · 344688ad9d1dffdd76e7e1d283272c7632fe99b3c040ecb74f9ca454fbfa5013
206-r4-runtime.log · 7:53  up 9 days, 23:20, 1 user, load averages: 3.17 2.62 2.52 · Tue Dec  1 12:53:22 UTC 2026 to Tue Dec  1 12:53:23 UTC 2026 · Exit status: 0 · 1a8199604f6fa3eec05f8f525e8f454b1d59d557099ab479412616faf39a2a5c
207-r4-wait.log · 7:53  up 9 days, 23:20, 1 user, load averages: 3.17 2.62 2.52 · Exit status: 0 · d01a872da369691a94e12e2ee452602aa8690884f44e84150d09d0702d7fa153
209-r4-targets.log · 7:58  up 9 days, 23:25, 1 user, load averages: 1.96 2.57 2.55 · Tue Dec  1 12:58:23 UTC 2026 to Tue Dec  1 12:58:23 UTC 2026 · Exit status: 0 · 4355b174c33ff6d484bf1046410ccce93b6661424c04110d9ffc439ef1e0491d
210-stage-r4.log · 7:53  1 user, load averages: 2.83 2.56 2.50 · Exit status: 0 · 2d0c2157a67ac1adbe18ef9f2ac3211fc3dab716d8213f2e7ed1a89620a7fec0
211-message-r4.log · 7:53  1 user, load averages: 2.83 2.56 2.50 · Exit status: 0 · 117f378caa580f9a7ad19de4f5007ec77ece7da0e01a0a824a4e6f8cabb968ac
212-trailers-r4.log · 7:53  1 user, load averages: 2.83 2.56 2.50 · Exit status: 0 · 2edeceb2818f2de3ce87f7a8499c0de6033528edb8b592c317a43edba6c28cd3
213-r5-r6-source.log · 7:53  1 user, load averages: 3.10 2.65 2.53 · Exit status: 0 · 8141cfd20e224c60f044968644ec638013d36427b47bcbd36c48f10a7299d4b7
214-entry-review.log · 7:53  1 user, load averages: 3.32 2.71 2.55 · Exit status: 0 · bf6af2c718f0e9e2f50cd6c192ccbbf5d909ec3c9340acf3fdd9cf670b7f1fdf
215-r6-fixture-inputs.log · 7:54  1 user, load averages: 3.27 2.72 2.56 · Exit status: 0 · 252a36c04f39ab051663c18b227138b342029adc22a79726fd82aa9bd51130ad
216-record-inputs.log · 7:54  1 user, load averages: 3.39 2.76 2.58 · Exit status: 0 · 769e35e387436b1412f601ace896c2d409578977e14b048c604b67b6147c5da1
217-containment-review.log · 7:54  1 user, load averages: 3.44 2.78 2.58 · Exit status: 0 · 61e2f334dfad2770ac0057e4ddef2577b5e48f9ef3d542dee030792ff7ccb358
218-ladder-timing.log · 7:54  1 user, load averages: 3.48 2.80 2.59 · Exit status: 0 · cc09e108d595705e6451a8ca183e12a5573575599db4271337e5cb7e3f6689c4
219-fixture-scope.log · 7:54  1 user, load averages: 3.66 2.86 2.61 · Exit status: 0 · 23a50d88238141ab54cbb2a18d12e09776eee7830a36a7bdc07f17480e36ceed
220-bypass-timing.log · 7:54  1 user, load averages: 3.76 2.89 2.63 · Exit status: 0 · 5851aeec57347b1eaf68337f8d76d9f2cb8ee109d87fc59d3a227f2f16e24305
221-comparison-input.log · 7:55  1 user, load averages: 3.24 2.83 2.61 · Exit status: 0 · cefe165f16b3ef9e0b5641b09fe4d075ef54be014a0cada1a62e29a85ced4fa4
222-comparison-tool.log · 7:55  1 user, load averages: 2.95 2.79 2.60 · Exit status: 0 · 7f1509151f9ac23376ca2d163e66306293023babdad44f692b4df70dfab3828f
223-importer-patterns.log · 7:55  1 user, load averages: 3.15 2.86 2.63 · Exit status: 0 · c63d3fb69011740cc1ed964c2e6a25e95cce952751446057cb02a2c7458114e9
224-importer-check-tool.log · 7:56  1 user, load averages: 3.23 2.91 2.66 · Exit status: 0 · f483ff8efcc6f9584646ed3046007b82f1483c0a21796f396a0d5bc17e7491f7
225-render-runtime.log · 7:56  1 user, load averages: 2.82 2.83 2.63 · Exit status: 0 · a97cde8421f495f52427a8fe3940a38c19f6e21d2c028aa94398610fe5b94bb2
226-closing-input.log · 7:56  1 user, load averages: 2.83 2.84 2.64 · Exit status: 0 · d9d00e8718d25fc92a5981b22db42879e263f414bb33b30c3d5649def26556fa
227-quotation-tool.log · 7:57  1 user, load averages: 2.38 2.71 2.60 · Exit status: 0 · a3e20aa3ca9186ed4e5a7a589ff571f1b6769b07d78254bdd1133348ab4b7513
228-hardening-terms.log · 7:58  1 user, load averages: 1.96 2.57 2.55 · Exit status: 0 · af3face4fc24629e31b57cfa7fc10ebe7156a20c743e9370102cdf69a7e2b27f
229-r4-commit.log · 7:58  1 user, load averages: 1.81 2.52 2.54 · Exit status: 0 · 4538b05a319b1369fc0cc7074d0aa33316fb163c10b3b731977017aa7972732c
230-r4-head.log · 7:58  1 user, load averages: 1.81 2.52 2.54 · Exit status: 0 · e9403848f2eb8a0695d3d2458b0c7777ac646fa8e382f6e87a50d732e93ec5b2
231-break-3a.log · 7:58  1 user, load averages: 1.92 2.49 2.52 · Exit status: 0 · 04817fd22c6e99de9551f17bf71fe46667698f19d9f282cb6b615c3ba84f3f00
232-runtime-3a.log · 7:59  up 9 days, 23:26, 1 user, load averages: 1.85 2.47 2.52 · Tue Dec  1 12:59:05 UTC 2026 to Tue Dec  1 12:59:06 UTC 2026 · Exit status: 0 · 5410f79f9f35b00ce7f989af2482befecb28cfa6f16e7cedf4ac95ff074f7604
233-wait-3a.log · 7:59  up 9 days, 23:26, 1 user, load averages: 1.94 2.48 2.52 · Exit status: 0 · 250d31c4296b3e3312f8d8e86860d9779808793f632500b4ab9ab5bf8f5d839e
235-target-3a.log · 7:59  up 9 days, 23:26, 1 user, load averages: 1.94 2.48 2.52 · Tue Dec  1 12:59:06 UTC 2026 to Tue Dec  1 12:59:06 UTC 2026 · Exit status: 1 · 1f365212dfc3fdc02c5d0fc9fb1e7cfd39e3a236add0822d3bea586a14ff996f
236-restore-3a.log · 7:59  1 user, load averages: 1.94 2.48 2.52 · Exit status: 0 · 3e2fb32e51dde315ba008daa8ce6ab32b02f13222314151cdfaef7e73bc32dd8
237-verify-3a.log · 7:59  1 user, load averages: 1.94 2.48 2.52 · Exit status: 0 · ca8507283f5fd5368b732043689074d57bd1c1462fbb67c722f29aff989247ad
238-break-3b.log · 7:59  1 user, load averages: 1.94 2.48 2.52 · Exit status: 0 · f450d5db29a872e8d70b214a7c19f6ce73a0e852f571f93230663e01c0c9b6d7
239-runtime-3b.log · 8:00  up 9 days, 23:27, 1 user, load averages: 1.87 2.38 2.48 · Tue Dec  1 13:00:01 UTC 2026 to Tue Dec  1 13:00:01 UTC 2026 · Exit status: 0 · 6d491e57c514905c94d9deed5749747abc0d68ebf936a6d4d726fa18368d53d2
240-wait-3b.log · 8:00  up 9 days, 23:27, 1 user, load averages: 1.88 2.38 2.48 · Exit status: 0 · 0ec9197a4741fb1aa35038ea113283d28ba6b757d4821bbb4b8d4a4933c01e66
242-target-3b.log · 8:00  up 9 days, 23:27, 1 user, load averages: 1.88 2.38 2.48 · Tue Dec  1 13:00:01 UTC 2026 to Tue Dec  1 13:00:02 UTC 2026 · Exit status: 1 · 0a8dbec17a08f981b32ad08c276f22a685215af04673c3eb9d6a523e6e2d3f26
243-restore-3b.log · 8:00  1 user, load averages: 1.88 2.38 2.48 · Exit status: 0 · f71fdafc9066159235622e53adeb21e7e62490d92a401d7118907f7e96c860c3
244-verify-3b.log · 8:00  1 user, load averages: 1.88 2.38 2.48 · Exit status: 0 · ed6505810017f9767c5f62d938ea600d1f60366e8f41f91a0d42a90e3372dad6
245-r5-architecture.log · 8:00  1 user, load averages: 1.71 2.30 2.44 · Exit status: 0 · 2109627aaead2081711ec96a1d2ff025a723e65c0e5f024ade04cff20c5514f8
246-r5-runtime.log · 8:00  up 9 days, 23:28, 1 user, load averages: 1.99 2.32 2.45 · Tue Dec  1 13:00:49 UTC 2026 to Tue Dec  1 13:00:49 UTC 2026 · Exit status: 0 · 765d96572ba8a015bae64e7aaa43c920d9b98812e1e54ede610b678705c2f007
247-r5-wait.log · 8:00  up 9 days, 23:28, 1 user, load averages: 1.99 2.32 2.45 · Exit status: 0 · 41c182fda48f3c4a27ddf61db6036db731c801cc415d51866707e5984ab2f6c7
249-r5-targets.log · 8:00  up 9 days, 23:28, 1 user, load averages: 1.99 2.32 2.45 · Tue Dec  1 13:00:49 UTC 2026 to Tue Dec  1 13:01:01 UTC 2026 · Exit status: 0 · 991ba61261a5592044349fabf78940bd54468f94b0d8ba35d0a6ff65146b9e36
250-stage-r5.log · 8:01  1 user, load averages: 1.92 2.30 2.44 · Exit status: 0 · 8dcb8de13613a3f7fad4c0e4624fa5e6c6aebc2ebabc94609103c3c2505de9b8
251-message-r5.log · 8:01  1 user, load averages: 1.92 2.30 2.44 · Exit status: 0 · fa3d2344ee172343c932a3159825601ea85222147b7926d39a0227fa5551be3a
252-trailers-r5.log · 8:01  1 user, load averages: 1.92 2.30 2.44 · Exit status: 0 · 3e59bb6dd0379ae2d6c5e0aa79cd2b99cb2901dc221892f37f8ce8f1b8498b44
253-r5-assertions.log · 8:01  1 user, load averages: 1.92 2.30 2.44 · Exit status: 0 · 658933632c668f82d0e2b3e80b8f3051fa54e087621fcdb55714fdb8181f0af8
254-r5-commit.log · 8:01  1 user, load averages: 1.83 2.26 2.42 · Exit status: 0 · 2a247d26e57ded0ce3cf4e8d5c31ad01d20061ea23e1ad4fde5733ca574736f4
255-r5-head.log · 8:01  1 user, load averages: 1.83 2.26 2.42 · Exit status: 0 · f59778890e3991e32161b7859f654b6bc04f2342d7e7b007055b676aa70dc42d
256-r5-break-dispositions.log · 8:01  1 user, load averages: 1.93 2.27 2.42 · Exit status: 0 · 0b0246740830623c61ecb7bbf4a760bcb2ca89f598e47711733301df3babefd6
257-r6-record-interface.log · 8:01  1 user, load averages: 1.86 2.24 2.41 · }Exit status: 0 · 9d90f93e8ea27d3cd1262f0dc8b30cfd08a526b461e3b57a86f33b9bde7d2bfc
258-r6-filename.log · 8:01  1 user, load averages: 1.83 2.22 2.40 · Exit status: 0 · 3c96ddaa7e03b9d762738828ae93eb947b88416b6b03373971c59e6e27f6c216
259-linux-name-vector.log · 8:01  1 user, load averages: 1.83 2.22 2.40 · Exit status: 0 · 3c0944f82788353090122c6a0b2c28071d2071aa5d5a8d46e42eb1a3513ad975
260-r6-tests.log · 8:02  1 user, load averages: 2.86 2.45 2.48 · Exit status: 0 · f2fd1c411f2349e64f753c395e8dd116bdf56e432ce8bb21cbe3a17e9d72b21f
261-r6-runtime.log · 8:02  up 9 days, 23:30, 1 user, load averages: 3.07 2.51 2.50 · Tue Dec  1 13:02:43 UTC 2026 to Tue Dec  1 13:02:44 UTC 2026 · Exit status: 0 · 7e103668759707e29a7ec7d4e9d1fc51d1465264a4661a3b3005fd0b14c56784
262-r6-wait.log · 8:02  up 9 days, 23:30, 1 user, load averages: 3.07 2.51 2.50 · Exit status: 0 · c2bb443dd024c44279d12182c5d98054aa3a7444b628d8739b4074de62cad475
264-r6-targets.log · 8:04  up 9 days, 23:31, 1 user, load averages: 1.90 2.33 2.43 · Tue Dec  1 13:04:14 UTC 2026 to Tue Dec  1 13:04:14 UTC 2026 · Exit status: 0 · 29c6b1a8cee2ee6af5f6f7a3f3c339e7ef125e3b2ff61ab7e90885b0e270a06e
265-stage-r6.log · 8:02  1 user, load averages: 2.75 2.46 2.48 · Exit status: 0 · bd307bb8f23c2fbbd4521d4e9740b36482656e8dd7fb1c3f4a7d578314fde2a3
266-message-r6.log · 8:02  1 user, load averages: 2.75 2.46 2.48 · Exit status: 0 · b3e71349147f29808e0a687e3b26633dfbc8ad45909c377e96cb517ae2cace27
267-trailers-r6.log · 8:02  1 user, load averages: 2.75 2.46 2.48 · Exit status: 1 · 989919b3703ad5a7789167b428b3c030cd0eaa33b06878d37776f31d2fe328ce
268-r6-assertions.log · 8:02  1 user, load averages: 2.75 2.46 2.48 · Exit status: 0 · 7a05d283801bad4f1c6ec7d766fe41278d43c4a47b0e9b40835abb30164df731
269-message-r6-width.log · 8:03  1 user, load averages: 3.01 2.52 2.50 · Exit status: 0 · c4be788cb074be4e6cecb1e7bc9dccbe1bbd5c2efe6fe379cebd5823883fe664
270-trailers-r6-width.log · 8:03  1 user, load averages: 3.01 2.52 2.50 · Exit status: 0 · 42d3eddecf9f1554757f507cbf19d4def91f26dc2713883d03f0bb5c1c8b59a3
271-transcript-requirements.log · 8:03  1 user, load averages: 2.87 2.52 2.50 · Exit status: 0 · efff1ab4a179a0f056459731a742f60bf2917d902e69455b389e005f1fdabaff
272-composed-entry.log · 8:03  1 user, load averages: 2.72 2.50 2.50 · Exit status: 0 · 5cb920f2fecd9fc6af7f6e4d369b9affa5cbd327869955e83972a78182cc4378
273-composed-process-facts.log · 8:03  1 user, load averages: 2.77 2.52 2.50 · Exit status: 0 · 7ec1b65097c1ea8697450a65bdbd24d1f113b5f00f37809889ebadb40e67da9b
274-snapshot-identities.log · 8:03  1 user, load averages: 2.54 2.48 2.49 · Exit status: 0 · 97bc33a7fcd4812e6996730fd27c73356eaaf06086d786eb6ddbb7b156665652
275-snapshot-provenance.log · 8:03  1 user, load averages: 2.15 2.40 2.46 · Exit status: 0 · 680a67a3514b312211530306f856152d2de1e06bced8165849ec0e6f43d30ffe
276-r6-break-setup.log · 8:04  1 user, load averages: 1.61 2.24 2.40 · Exit status: 0 · 72535f26b7d692d48413b657fcca9e6bad287008867c15b705ddd228ad946bc5
277-r6-types.log · 8:05  up 9 days, 23:32, 1 user, load averages: 2.25 2.33 2.42 · Tue Dec  1 13:05:04 UTC 2026 to Tue Dec  1 13:05:07 UTC 2026 · Exit status: 0 · c127d251e24fec60fb428774ea47373c0795acab79a4d733aab7d41b99ca03d7
278-r6-commit.log · 8:05  1 user, load averages: 2.18 2.31 2.41 · Exit status: 0 · 0ca12fe2f9dd2deca3e3cf7aeb528bd36235ff6f373c268d920a18ea4266a792
279-r6-head.log · 8:05  1 user, load averages: 2.18 2.31 2.41 · Exit status: 0 · dd8f5951b7d56a6f69f577c9dd5d16dd9e09cff12518487423a7f0ac5f57c2d6
280-r6-break-dispositions.log · 8:05  1 user, load averages: 2.18 2.31 2.41 · Exit status: 0 · 9da7726d587ab2fcedac216337d29f5f530ddeffa345752ac85bff63199d9b48
281-break-4.6a.log · 8:05  1 user, load averages: 1.70 2.19 2.37 · Exit status: 0 · abf4f7cae5f15c20f0d1ddd7a60287e2b53513d3e0141167eceaf923027ef058
282-runtime-4.6a.log · 8:05  up 9 days, 23:33, 1 user, load averages: 1.70 2.19 2.37 · Tue Dec  1 13:05:55 UTC 2026 to Tue Dec  1 13:05:55 UTC 2026 · Exit status: 0 · 34342557d640085eec074121fa2cf8400cfa6a698a9c6377b464a76f08ebeba7
283-wait-4.6a.log · 8:05  up 9 days, 23:33, 1 user, load averages: 1.70 2.19 2.37 · Exit status: 0 · d3e93c5f6936a8088ed35bb029b0cf7bb077f7cf90397f558f7302e8aa77870d
285-target-4.6a.log · 8:05  up 9 days, 23:33, 1 user, load averages: 1.70 2.19 2.37 · Tue Dec  1 13:05:55 UTC 2026 to Tue Dec  1 13:05:56 UTC 2026 · Exit status: 1 · 58b6550d641117f7691f01ef8eb2ed62c6f806a2f6de668ddeefdd547c0e6d35
286-restore-4.6a.log · 8:05  1 user, load averages: 1.70 2.19 2.37 · Exit status: 0 · 8e6f9da27f493e9a0d4b56cb148ac9647a18fb33019895c5e0a568f88b76ff95
287-verify-4.6a.log · 8:05  1 user, load averages: 1.70 2.19 2.37 · Exit status: 0 · 933416876fa0cbb40ce48565fb1242fd83d937cbecc4e47f586bb048560296bb
288-break-4.6b.log · 8:05  1 user, load averages: 1.70 2.19 2.37 · Exit status: 0 · 267ccde01478bc899e71cc702556a5efa00792d87b62153482765e27074b5888
289-runtime-4.6b.log · 8:05  up 9 days, 23:33, 1 user, load averages: 1.64 2.17 2.36 · Tue Dec  1 13:05:58 UTC 2026 to Tue Dec  1 13:05:58 UTC 2026 · Exit status: 0 · dd00995639a4a744b4b3f85735550999689ae2264e9058580343576f5ba1ddc3
290-wait-4.6b.log · 8:05  up 9 days, 23:33, 1 user, load averages: 1.64 2.17 2.36 · Exit status: 0 · 327aa5c9fe6cb86100d0073b82307a4f64393aa52bc3fa41a285d9ccc6f8607f
292-target-4.6b.log · 8:05  up 9 days, 23:33, 1 user, load averages: 1.64 2.17 2.36 · Tue Dec  1 13:05:58 UTC 2026 to Tue Dec  1 13:05:59 UTC 2026 · Exit status: 1 · 0cc9c1f875a7170320f7cee351820c6e140b2138fe605c6736dfb1e9d9e8b857
293-restore-4.6b.log · 8:05  1 user, load averages: 1.64 2.17 2.36 · Exit status: 0 · cdee708f5ed2d77b1d646261f2fcfe622fd72da7060de149325cf1c13b2f9208
294-verify-4.6b.log · 8:05  1 user, load averages: 1.64 2.17 2.36 · Exit status: 0 · 0b9d6bf60f691795db120d7db15b9e94ab14dd351a1e745251ee6bfa86f76d4f
295-break-4.6c.log · 8:05  1 user, load averages: 1.64 2.17 2.36 · Exit status: 0 · 10e3c0366ea34c8af79295cca239666ece0d6eeaa62012327710ac8b4c2960f4
296-runtime-4.6c.log · 8:06  up 9 days, 23:33, 1 user, load averages: 1.64 2.17 2.36 · Tue Dec  1 13:06:01 UTC 2026 to Tue Dec  1 13:06:01 UTC 2026 · Exit status: 0 · 2d70cf22fe4600aad6e269eb77303784171dbdd05a4c3a307f5844587c7311a3
297-wait-4.6c.log · 8:06  up 9 days, 23:33, 1 user, load averages: 1.64 2.17 2.36 · Exit status: 0 · a43712e9140d8294e6a1fd5f9e88a29a7f74d370da117ab7508dc2852ca59060
299-target-4.6c.log · 8:06  up 9 days, 23:33, 1 user, load averages: 1.64 2.17 2.36 · Tue Dec  1 13:06:01 UTC 2026 to Tue Dec  1 13:06:01 UTC 2026 · Exit status: 1 · ba42606e7ff7e58543771dae502cb924e92b4f385fc674926b328e2a0c6435dd
300-restore-4.6c.log · 8:06  1 user, load averages: 1.64 2.17 2.36 · Exit status: 0 · d201526947faf5d82dcee42245a56b2239c8db94ef6e3c0cd62b84684c42846a
301-verify-4.6c.log · 8:06  1 user, load averages: 1.64 2.17 2.36 · Exit status: 0 · e31c242f61717a13a261977f19a5976db5c7a9bccff0933e5413ca099a6472fe
302-break-4.6d.log · 8:06  1 user, load averages: 1.64 2.17 2.36 · Exit status: 0 · 8fe44cd7452508abbc93bec51973d494629bbe7716f444c47b16326f0812fbf6
303-runtime-4.6d.log · 8:06  up 9 days, 23:33, 1 user, load averages: 1.51 2.13 2.34 · Tue Dec  1 13:06:04 UTC 2026 to Tue Dec  1 13:06:05 UTC 2026 · Exit status: 0 · e69f370dfc2f9b797ea98087d9f1966c714ee08246990e5049d5bb7a9e272329
304-wait-4.6d.log · 8:06  up 9 days, 23:33, 1 user, load averages: 1.51 2.13 2.34 · Exit status: 0 · de08786bfab6f784780f309bb5b54d5686cc403ab235e6f5b5a7f1326d5d6297
306-target-4.6d.log · 8:06  up 9 days, 23:33, 1 user, load averages: 1.51 2.13 2.34 · Tue Dec  1 13:06:05 UTC 2026 to Tue Dec  1 13:06:05 UTC 2026 · Exit status: 1 · 9139a0d3b701736ae867cb76e9666daff1776624afbecb961f43e01b17fb66ec
307-restore-4.6d.log · 8:06  1 user, load averages: 1.51 2.13 2.34 · Exit status: 0 · 1149ffaa7db2a2fc4bbff784f15c4a9c3bc3bee5ac6bf562d3a4175945bedd4d
308-verify-4.6d.log · 8:06  1 user, load averages: 1.51 2.13 2.34 · Exit status: 0 · a462dce0076f2e3ec4e0b2d93d8daabf55f6341d477d15bcb04137c14cd51248
309-full-check-setup.log · 8:06  1 user, load averages: 1.49 2.09 2.33 · Exit status: 0 · ac9b7809ee3746337e56ede5c01c4a050544dfc4e8021431fe1f8e006fb6b332
310-r7-script.log · 8:06  1 user, load averages: 1.60 2.07 2.31 · Exit status: 0 · 2ce76b685e950ff04008a5e8a864399d7b3adf70f538e4eaf9f09cbb62134e1a
311-evidence-runtime.log · 8:07  up 9 days, 23:34, 1 user, load averages: 1.60 2.05 2.30 · Tue Dec  1 13:07:06 UTC 2026 to Tue Dec  1 13:07:06 UTC 2026 · Exit status: 0 · 5db07ab0600e22b956a79378479a52656e6920c5c3223411e0c3d75c6323541f
312-evidence-wait.log · 8:07  up 9 days, 23:34, 1 user, load averages: 1.60 2.05 2.30 · Exit status: 0 · ab2a9327e85b96a5f05320db14748e6306dbedeed32798bb8aa9098c50fc88c2
314-evidence-run.log · 8:07  up 9 days, 23:34, 1 user, load averages: 1.60 2.05 2.30 · Tue Dec  1 13:07:06 UTC 2026 to Tue Dec  1 13:07:18 UTC 2026 · Exit status: 0 · f7bf6973af3930d24b400afce23a5ec84075482a2c55306fba537ad5cd706312
315-relative-dependencies.log · 8:07  1 user, load averages: 1.66 2.04 2.29 · Exit status: 0 · 0980e3fb774a29574afdddff9c51108725db758813c5a07a839c5b58d27f96aa
316-evidence-manifest.log · 8:07  1 user, load averages: 1.53 1.99 2.27 · Exit status: 0 · 60f3976eede0ca69aa68bf5e859bbdb505eaa6839c9e891096d3782dc33ecc5c
317-evidence-transcripts.log · 8:07  1 user, load averages: 1.53 1.99 2.27 · Exit status: 0 · 4c3876f0b9538b8d8d7d04a265da44581202e27f6d80f460f8b83d7504a2b187
318-r7-packet.log · 8:08  1 user, load averages: 1.65 1.96 2.24 · Exit status: 0 · 8c2102cfc11fac7fe9325ba58d042e97e9a25834b8c63aa8c4e594ecc6fb0502
319-packet-review.log · 8:08  1 user, load averages: 1.98 2.02 2.26 · Exit status: 0 · eafd6db911e09fc8652c59ecf7e8c955577f3ac0e61c3d578d575d399abf705b
320-stage-r7.log · 8:08  1 user, load averages: 1.98 2.02 2.26 · Exit status: 0 · 85741f28b7046787a0371d7345c82f0f02677421abdb010e9f5e6a0a13f98dcf
321-message-r7.log · 8:08  1 user, load averages: 1.98 2.02 2.26 · Exit status: 0 · 9eea6b38cc23348e53aa57e9f2b6a48c8763db001969be16fe38e915c1d4d973
322-trailers-r7.log · 8:08  1 user, load averages: 1.98 2.02 2.26 · Exit status: 0 · 8b5359a75cf0c9e6a3f9696b65de8a1002db191e46b065a010e129a6555f878c
323-r7-commit.log · 8:08  1 user, load averages: 1.82 1.99 2.25 · Exit status: 0 · 01b777788e1cd1d84706c9fe2c4b32f7316268c80f6a4c9c4292cb26abf327cc
324-r7-head.log · 8:08  1 user, load averages: 1.82 1.99 2.25 · Exit status: 0 · ec672beada42b883edd5a276610f786cd822c4c53fedeb9432a1ecb3128460b2
325-full-lock-before.log · 8:08  1 user, load averages: 1.82 1.99 2.25 · Exit status: 0 · 014ec6d0c0ff985370c8546e773ef584a644febdec80bd0e857513e2ea19bd75
326-full-runtime.log · 8:09  up 9 days, 23:37, 1 user, load averages: 3.08 2.32 2.34 · Tue Dec  1 13:09:53 UTC 2026 to Tue Dec  1 13:09:53 UTC 2026 · Exit status: 0 · 75da03ec97aed1ed14ef9af50283349c03262fbf1019c6c661a19dab6bd95060
327-full-install.log · 8:09  up 9 days, 23:37, 1 user, load averages: 3.08 2.32 2.34 · Tue Dec  1 13:09:55 UTC 2026 to Tue Dec  1 13:09:55 UTC 2026 · Exit status: 0 · 631a7c7adc3a776201ff319aed483940b4099496bfaedc5318f8e39772e178a6
328-full-lock-mode.log · 8:09  1 user, load averages: 3.08 2.32 2.34 · Exit status: 0 · c355ee038a1f659ff4b0d57f8b524d1ad245ed97d03601ca19eb5d74ea9199e8
329-full-clean.log · 8:09  1 user, load averages: 3.08 2.32 2.34 · Exit status: 0 · 0ecca87b172e61422a9138bb33ec4dfb689b80eb9565e308fec42a0d692db67e
330-full-types.log · 8:09  up 9 days, 23:37, 1 user, load averages: 2.99 2.31 2.34 · Tue Dec  1 13:09:58 UTC 2026 to Tue Dec  1 13:10:02 UTC 2026 · Exit status: 2 · ff01295e87db76b3bb6d99d542c1e6f0045d08b37c0a4d9f0ad160a80429752c
335-report-identity.log · 8:10  1 user, load averages: 2.83 2.29 2.33 · Tue Dec  1 12:26:34 UTC 2026 · Exit status: 0 · 3f0f01749aed39eed280dccf379adbfd212a1ca61c891c5d1ad18308a04e57ff
336-evidence-correction.log · 8:10  1 user, load averages: 3.07 2.41 2.37 · Exit status: 0 · bdc57204b9b7fe7123d84d2090edab54bb0bf2388d05db8dc33a961eb954ff77
337-corrected-types.log · 8:12  up 9 days, 23:40, 1 user, load averages: 3.06 2.59 2.45 · Tue Dec  1 13:12:40 UTC 2026 to Tue Dec  1 13:12:43 UTC 2026 · Exit status: 0 · e5a7b949aeea183e8596bbb3270aa45db442ef486e18b94bee909778adde3d31
338-corrected-evidence-runtime.log · 8:12  up 9 days, 23:40, 1 user, load averages: 3.18 2.64 2.47 · Tue Dec  1 13:12:48 UTC 2026 to Tue Dec  1 13:12:49 UTC 2026 · Exit status: 0 · 7facb25fa651a2b35a9ad1a52c86602109e873c66556104d0eae82c301e9f365
339-corrected-evidence-wait.log · 8:12  up 9 days, 23:40, 1 user, load averages: 3.18 2.64 2.47 · Exit status: 0 · b510b4c525d5d34ddb54cd915dfae1e61cd03b72e3c386afdd1a25e20df7e374
341-corrected-evidence-run.log · 8:14  up 9 days, 23:41, 1 user, load averages: 1.98 2.38 2.38 · Tue Dec  1 13:14:19 UTC 2026 to Tue Dec  1 13:14:30 UTC 2026 · Exit status: 0 · 511100ce4404aefc201d7430fd8f9b5457198aff3fbefd9ec4e9265f28586cc4
342-close-counts.log · 8:12  1 user, load averages: 3.09 2.62 2.46 · Tue Dec  1 12:18:09 UTC 2026 to Tue Dec  1 12:22:39 UTC 2026 to Tue Dec  1 11:40:43 UTC 2026 to Tue Dec  1 11:40:43 UTC 2026 · Exit status: 0 · 29cca9410c0727b7da4900ca993e89f27eaa31dd805afca0877b16b3ed59fa66
343-closing-record-tool.log · 8:14  1 user, load averages: 2.07 2.41 2.39 · Exit status: 0 · a42c4e262d15e937ae73b8ca18e34e39fa27ee569d403a61b6437a482cb47c6d
344-delivery-format.log · 8:14  1 user, load averages: 1.98 2.37 2.38 · Exit status: 0 · 4ce8b5b2674b09fa437dcd1f11d9a1a5806e2679d96ae79c4c6061436e6e18fb
345-both-manifest.log · 8:14  1 user, load averages: 2.18 2.37 2.38 · Exit status: 0 · 40b56a0f947b1519f3ffae174270cff9afbb555358413f541db1212465633624
346-refreshed-packet.log · 8:14  1 user, load averages: 2.18 2.37 2.38 · Exit status: 0 · 322edab3ac826a9a9032f8f9905f01482356e5712b5fddeacb134deca70b9b86
347-corrected-transcripts.log · 8:14  1 user, load averages: 2.18 2.37 2.38 · Exit status: 0 · 6ad492ae7272ffc070f35525090a2d101f757b57092efdcb2d4af9f1d3d273fe
348-stage-correction.log · 8:15  1 user, load averages: 2.17 2.36 2.37 · Exit status: 0 · 08f0d2ebd6ac2c7b0db15c2ea85c823d78a5ca7c4b8a2882be0cf5f8cc771961
349-message-correction.log · 8:15  1 user, load averages: 2.17 2.36 2.37 · Exit status: 0 · 7b0f1458fe0836cdf44ac8ecb5074d6a1c345edf62c9215e32cbe5580ec81fc0
350-trailers-correction.log · 8:15  1 user, load averages: 2.17 2.36 2.37 · Exit status: 0 · 4ee71ec577dab91a5b1a1f70189fea3aac1f55a2a5da8144e53d576ac62c48b1
351-commit-correction.log · 8:15  1 user, load averages: 2.07 2.34 2.36 · Exit status: 0 · 387fb07925325f09704b2c32509b309b5f6b6a29400ab982453b894e5e12d5ed
352-correction-head.log · 8:15  1 user, load averages: 2.07 2.34 2.36 · Exit status: 0 · 7a260332762b0542064fd86f5a6d81cbc2b2f6bba742801cd528223d16f0a264
353-repeated-lock-before.log · 8:15  1 user, load averages: 2.07 2.34 2.36 · Exit status: 0 · bd80611f9813072a114c5bf5aef25ae25ea3650f5c518341274bc0ada9639bf1
354-repeated-runtime.log · 8:16  up 9 days, 23:43, 1 user, load averages: 2.90 2.52 2.43 · Tue Dec  1 13:16:13 UTC 2026 to Tue Dec  1 13:16:13 UTC 2026 · Exit status: 0 · ebc5daa76d6e8b8058c5c550e8b758f62d187f7bba2f0e68c3be6b113a1c7e9b
355-repeated-install.log · 8:16  up 9 days, 23:43, 1 user, load averages: 2.91 2.53 2.43 · Tue Dec  1 13:16:16 UTC 2026 to Tue Dec  1 13:16:16 UTC 2026 · Exit status: 0 · bda3616c6c595a05797fefc3dd7e9882b4b9ade0a5ac21374025e697878a7725
356-repeated-lock-mode.log · 8:16  1 user, load averages: 2.91 2.53 2.43 · Exit status: 0 · 6ce6c50bdbeb8d0d2a1ab752b755441302593083fd7d960dfa3a5c5f26862e9a
357-repeated-clean.log · 8:16  1 user, load averages: 2.91 2.53 2.43 · Exit status: 0 · 1128d6afd5f49bbb2bee09e83767777ccd54b24317b1ee7cacf01324e6d054b2
358-repeated-types.log · 8:16  up 9 days, 23:43, 1 user, load averages: 2.91 2.53 2.43 · Tue Dec  1 13:16:18 UTC 2026 to Tue Dec  1 13:16:21 UTC 2026 · Exit status: 0 · 81e8edea595dd92dea5c339816acda1853dfc884ad859d5f81306dbfeef9e58b
359-repeated-suite-runtime.log · 8:16  up 9 days, 23:44, 1 user, load averages: 4.65 3.03 2.62 · Tue Dec  1 13:16:59 UTC 2026 to Tue Dec  1 13:16:59 UTC 2026 · Exit status: 0 · d862fab90884cfae03438b431ff92d8375bd76ea98c3b6bed1db9470543d5c6e
360-repeated-wait.log · 8:16  up 9 days, 23:44, 1 user, load averages: 4.65 3.03 2.62 · Exit status: 0 · 7c487b7a20ce4d91ddf596802af8b20ca09d4dd35c2673dd65108170b3ab9a06
362-full-suite.log · 8:23  up 9 days, 23:50, 1 user, load averages: 1.80 2.64 2.60 · Tue Dec  1 13:23:00 UTC 2026 to Tue Dec  1 13:30:10 UTC 2026 · Exit status: 1 · 6f3b916b479d0df64d30eb202a26037c6c655d2dce51305310c6dfd1e1132106
363-delivery-writer.log · 8:17  1 user, load averages: 4.63 3.17 2.68 · Exit status: 0 · 56a9f67156b4613a94d51a28ff6e50a25079c3802067e679d43b18b46c066f22
364-record-writer-check.log · 8:17  1 user, load averages: 4.32 3.19 2.69 · Exit status: 0 · 9086a0b8f3a6f5549dc3e6cfca32f7b53382bbe0601ea15ad39ef95068f6f06f
365-status-account.log · 8:18  1 user, load averages: 3.75 3.11 2.68 · Exit status: 0 · 4552c53eb4df1dc1ea9a56cebbd9955d4e8d584c22f3905b65574d9d60ebb0d4
366-manifest-report.log · 8:18  1 user, load averages: 3.22 3.04 2.66 · Exit status: 0 · f138673b55fca120ffcb959fc7512d0844e8fe1c21e917576c856c6d1fa42ab5
367-head-audit-input.log · 8:18  1 user, load averages: 2.52 2.89 2.62 · Exit status: 0 · 743e0f30ae1da86d83f098d1e1ede6c811d870aaa5d816f8a854c6ec8b9d8149
368-authority-manifest.log · 8:19  1 user, load averages: 3.07 2.98 2.65 · Exit status: 0 · 7e37acfa0fdd7e09ceac01dfaad076248948e851609d96c47a0c22562f9fd2f0
369-complete-authority-receipt.log · 8:19  1 user, load averages: 2.99 2.96 2.65 · Exit status: 0 · a132f7ed4c1a2df6c6fca1c54cf27a835fd4c3f78e9d8aeee6e155855650fbb2
370-gate-review.log · 8:20  1 user, load averages: 3.05 3.00 2.70 · Exit status: 0 · de15a12d5e917720340a8579c1ca8d810b2622c296c7ffe8530ee8687292e08a
371-full-progress.log · 8:25  1 user, load averages: 3.01 2.83 2.67 · Tue Dec  1 13:23:00 UTC 2026 · Exit status: 0 · e973f5e6bd05a447d059be026580dd093e36911f62824f33f3ace7d6a7aad7c6
372-full-failure-evidence.log · 8:25  1 user, load averages: 3.17 2.86 2.69 · Exit status: 0 · f5416dc1e89940edc836bb609170fee470004829f020a7754ec051772f1f63e1
373-close-failure-path.log · 8:25  1 user, load averages: 2.91 2.82 2.67 · Exit status: 0 · ce4a911aa5b0c73b0ebedc6bf047343e8181fdd08d9cce7b4ed757653b1a0d73
374-close-order.log · 8:25  1 user, load averages: 2.84 2.80 2.67 · Exit status: 0 · bb1ad31bf37d56ea4a551e22a83825237a36cf2db41284b5ac04cedcb665ec0b
375-base-caller-proof.log · 8:25  1 user, load averages: 2.66 2.77 2.66 · Exit status: 0 · 2fe4a78223e337ccf6d0935992076fc6279edae802ece250c2ada3433380d3c9
376-halt-state.log · 8:30  1 user, load averages: 2.17 2.70 2.67 · Tue Dec  1 13:30:10 UTC 2026 · Exit status: 0 · 4244392f40bff5b149b3959e8596531586f5b70e0e33828798dfc25f3f77a36c
377-halt-report-diff.log · 8:30  1 user, load averages: 1.82 2.60 2.64 · Exit status: 0 · 650228c04f3ffae899a84b22d53a4bdabb9fac73bb95db3853d627c3f79979d0

13. Single Founder decision

Decide whether to amend B28 and EXISTING TESTS to authorize a bounded change to test/phase3b/offline.ts, closeOfflineBuild, so cleanup waits for an already-running interruption instead of issuing a second founder close. The live containment requirement and both dispatch assertions can then remain in force. Delivery waits for that ruling and successful verification.
