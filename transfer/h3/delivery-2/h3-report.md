H3 second builder session final report

This report supersedes pr/h3-report-1.md for head 890785108109294fb51302f39e736abdea27eb21 on build/3b-h3-r1.

1. Identity and runtime

Codex, OpenAI GPT-6. Exact model identifier, reasoning effort, separate approval-mode field, reviewer field and session UUID were not shown. Primary root agent, Default collaboration mode. Git identity daley40-lab, 293512385+daley40-lab@users.noreply.github.com. workspace-write sandbox with restricted network. The Founder supplied on-request approval, answers approvals in person and confirmed no loaded MCP server. The governed CLI warning and version follow.

WARNING: proceeding, even though we could not create PATH aliases: Operation not permitted (os error 1)
codex-cli 0.167.0

The harness showed functions with exec, wait, request_user_input, request_user_input_async and send_message_to_user_async. The shown nested tools included exec_command, apply_patch, write_stdin and clock__curr_time. It also showed clock.sleep and collaboration with followup_task, interrupt_agent, list_agents, send_message and wait_agent. The remaining shown tools and the deferred namespace are the six names of Addendum 2 B4. No barred tool, deferred tool or collaboration operation was called. No command contained one of the six names. There was no orchestration from stored code or string evaluation. The Bun.revision expression was the prescribed runtime probe.

The pinned runtime was Bun 1.4.2, revision 744846f844374847c902b5e7fd59b4342a51ef99, SHA-256 35d20dd0263e5c950194434b925454fdfa9ba6e4467da960410fa05b08a7a5b5, at /Users/michaeldaley/.bun/bin/bun, with bunx at /Users/michaeldaley/.bun/bin/bunx, symlink target bun. Log 494 stopped before Bun because bunx resolved to /opt/homebrew/bin/bunx. Log 495 compared abbreviated bun --revision output to the full hash and used the pinned Bun without escalation. Log 497 corrected both issues using the prescribed probe with Founder approval. Later Bun runs were escalated with per-command approval. Every successful full revision probe matched.

488-governed-version.log SHA-256 87ed8ef01a353f5cb1b62038d7afd96c38724c584398f85d0ee0ace244f81313
489-pwd.log SHA-256 d18d252027db1312c3c85de44e7cff238eccbcb024d143874c6c6635e024d412
490-branch.log SHA-256 a62e54430d5f228f9d1a733c6a185731b17e2229f31c07bb3336f83c3b07605b
491-head.log SHA-256 4e284fe8d1cd7d7173ba31e0f81d3cb093bfcb6e72178e7593a547445a1e2922
492-git-name.log SHA-256 720c4ecfc6695a656f0ab15d4714eb3cf8b8f4b2b56b4c48ad6ff79ec873f380
493-git-email.log SHA-256 7cc1fbfb0b99b6693fba581612ce3c104dd518705f4dfc8eccc09ed56a2f067f
494-runtime.log SHA-256 34a9776f9d31088d63c6efe2bf17327534b16f0919fef87132f9c1385720fb58
495-runtime.log SHA-256 07831d56556a9bbdd7df718a4021988800eb6a2e2a3abe545c1e06715c291f61
496-runtime-rule.log SHA-256 4c0abd03bf2a5cd944062b5c2b1ee9ce8f9864ad97a16720b37a43ccddded235
497-runtime-corrected.log SHA-256 92bab0b61a5a019c28fc863cd8cb4d13fbc356dc2161bc0d303f64a05e6d997b
534-baseline-suite-runtime.log SHA-256 0b06a8f4cad1f6c4a7f59793f9c436add45e4923e7461cf276cbe35bb0d56c9b
555-correction-a-runtime.log SHA-256 7a8204a75457ebc34eed9b20a5b3616efe2a1cd811bf8c6fa26510fc72f3888f
569-break-5a-runtime.log SHA-256 b867cf64b076332048e6709a12b75a32a2495aaa15bdff2286f89b6717345b60
578-break-5b-runtime.log SHA-256 e1ec4799dfb963d4430dfdf4ab9853db292f6d9a3fe7ff067fa307309bfdb4d7
586-break-5c-runtime.log SHA-256 2b4edefed55e79908b265da27e073d30fcd4aae7d71980132e3cfc624aeb3c18
594-correction-b-runtime.log SHA-256 fdbffc49c6a8d333a822010a729d6ab50fd4b9308210438d901f229d345b2a8f
604-break-5d-runtime.log SHA-256 2e874f8c8868a3b5ed34f5fe9b3f1ac7bbac8cf8860deb0cd7b205eafa112cb4
611-break-5e-runtime.log SHA-256 4a9d4547debfa2a81d02188468d86d274d381a0c8e9559f30f147862ad287bf0
617-break-5f-runtime.log SHA-256 e561bca97447983f97aa2267a2afb395a9e96e08657ab9c7b98d9f7d1d8a605c
623-break-1c-runtime.log SHA-256 c44b4d78f5ef2ed665e08d982f8712af21de03106a0928843e003d73c1780814
629-break-1d-runtime.log SHA-256 0ea7790f4105cf3040203e720c830e78b5fb49a4c50ad02c6c06f1215cd8aed4
635-break-1e-runtime.log SHA-256 6928eb4d09b4465b96fa19e8d6b7556aed8b00b95ec0378ddb873ed0838a29c5
641-break-1f-runtime.log SHA-256 64dfb9102ae64bd20b042790bc8fa9ae892c1ce9976bb0db0fa745ed6c032460
647-break-1g-runtime.log SHA-256 16d1b0107c912443a73cdbb1beb2df62ee48e54fe07b73cde25fa41e5f958f3b
654-evidence-runtime.log SHA-256 6064f1b5256c9b9ebefb21b3b87c35f867d86c30c03429aee8dfa11a39994667
664-full-runtime.log SHA-256 75379553d51ad302d75d172156aca9bf5d73170e5860cccb032b418aa00aff1f
669-full-suite-runtime.log SHA-256 459fa0fc3d67862f5d2d805f1e0a64f6c60d5b50e6edce86fd4a7c3f5848eef3
698-gate-runtime.log SHA-256 0f0a336cbb3fdc140dac4e376b63b0becd51e3b9c677d370b3c7ed3efb30c589
703-gate-suite-runtime.log SHA-256 b92de67d406c5bd984d717524202ec049514ac471018775ea20fb6f5bacb35a8

2. Workspace and preconditions

Working directory /Users/michaeldaley/builds/h3-r1. Branch build/3b-h3-r1. origin/main and binding base af3099e187e8f87b9e751eade18f8641fd5ffd3c. HEAD and origin/build/3b-h3-r1 at opening were 65883f2f137efc7eff2ea47bc0cee27975216d80. Eleven commits separated the base and starting head. Status and stash were empty. Darwin arm64, macOS 27.2.1 build 26B131, Node.js v26.14.0. HEAD authority hashes and issued signatures were checked. The original pin, first-session artifacts, inventories and all four prompt checksum lines matched.

498-prompt-hashes.log SHA-256 17b350d370e132d7328ac86c3ce756662c80ea0e5d47e1efbcee71dd8b6428f8
499-prompt-list.log SHA-256 07a7e8334ef55cd51db57d889b16aabb93c778408572f93852e7c75cd5275821
500-origin-main.log SHA-256 f703028a6ab22fce2138a02c84877effafef6d27c2881ceb84f9fed2260806ac
501-head.log SHA-256 3b32f8359d64c0289381adfa0f5b7fa64d427d5f1812777e188ffd8c0d2f057d
502-origin-branch.log SHA-256 208ae324accd35795beda11d67f621bb6a310862be85057ff2784fa3117e61e9
503-commit-count.log SHA-256 54292eed161b64a9ab544126da5bdfef72539df9b5b88805d247527e721cc9f6
504-worktree.log SHA-256 f2b8adb2c2c02e9e0821dff5b6293a27103c273ba5c7ec828689297cba74f19d
505-stash.log SHA-256 05c94aa386a0e61ca95d759028e7ea6b72dc803f54d4f0ccf79b5853e4805c14
506-build-log-hash.log SHA-256 97b8f8a7fec57348dc37f4daab3cc15a3074c39ea2e499bded21a5ed7591b5b9
507-packet-hash.log SHA-256 c157a85ae27e2b1fc421eca7230c0f4717e5e5aa9dbc2ee6face1b254b187166
508-build-hash.log SHA-256 9cf63e9c52f22b070a3c0f0f9e4624b2fd4204d7e83b5a7344ddb985ba0f587a
509-build-pin.log SHA-256 3695b5e363df415eb1ae50cbb0f23a98aeac5fdce79567310ac78ca6d9f858ac
510-pr-list.log SHA-256 35b94403b0d21691dc437ea53bc2945900937147503a8059981944b833b26d32
511-pr-hashes.log SHA-256 38c2e922277bbef95b98a1ec30b5a23e4b3d9c233a16c4975b0095ddaecc5280
512-first-session-list.log SHA-256 24496a9dd65849ef6a072095a04dc306bec0c0923a38ad562fd5693319d4a543
513-first-session-hashes.log SHA-256 fa37946adb4efe9b0d4e921dafa8557b5a1f922d1673786bc5069334f4dd9ac6
514-logs-list.log SHA-256 a9408bc764b68c7ffecfc71ec6a61d46c6a51ea00c5cd428060cfd46fa2a2218
515-evidence-list.log SHA-256 20f44e92ad887f80b96a84c24e9c91c416e156da0e35d6871f4df0f1c517670a
516-platform.log SHA-256 9db431d4f0ed50a9b46979ac43a6badf52afd61fcd537b96aac9b3c11b90e625
517-macos-version.log SHA-256 647f05bccac8c9ecc6c318b55c10ee0f00e6acfad3d5c770ce0bb73f645091c0
518-macos-build.log SHA-256 83579c08d0438fb2b765d10f29adf10e081dc3334473e65e6a283ddbf2bc29f9
519-node-version.log SHA-256 0ecb4f62ef3eb13fd986c732bf0c66d86355d940b0009c42c1eab6831549e5f6
540-authority-list.log SHA-256 404a464e0116955c12bc1ab7772d41f463b056193368bfdf62611c29aeef18c3
541-authority-checks.log SHA-256 c410760265bc27883126708c6c9b94663fcd0e2ae2cae73af86ec2c249628ad6
543-authority-signatures.log SHA-256 451abbbf1f245e9c7b61a5641baa40d6a4c5a891d6937a75cfd206da2ea653be
544-authority-documents.log SHA-256 39b91d845c255362b06b9d070af3d6cededa3461e67ac2b65afbc0df28de8e4d
66388d9a15aa76343266bd9bd37cfb8105935f6a8982ed20863f3c7500804d0f  prompt/DEC-20261201-01-addendum-1-reinstall.md
3b6589907775c8b8fb8d9b13281171450b77ed4db4d0e00a578e7885aa2fd43f  prompt/builder-prompt-h3-codex-macbook.md
1da054fef893e2974a4b16891231bf67c04cc19ba7bb44321126b24b92a2c59b  prompt/builder-prompt-h3-s2-codex-macbook.md
285581fa4b594e79b3e8e54ed0b105d5bd62b63c46d7704038730d0422c29c2b  prompt/resume-h3-1-cleanup-wait.md
ff933a4b63bf64e02c179fcd105a3255bb6324b824705dcad3a8f174b88144d3  first-session/evidence-SHA256.txt
72555b4450c07b7f99dad5024e86ae927d04a92a6e122dea0019470362d75d49  first-session/logs-index.txt
ff08c014c4b6735fde4315413c177a4e83592d9c890ce7562e75a73d473fe44d  pr/h3-report-1.md
29fe3a207676fd4846779ddc8fe28630e425eeba16cb81cad350af688c5391eb  pr/h3-halt-1-report.md
f9c38928268b4a0d2e4636d28079ea768ac71637169a3c34eb9e36f1de6bd9ff  tui/docs/verification/phase-3b-h3-build-log.md
eb40b6a16906cadadb9ac5c43339b2bac0927ea06d05442281616f1ee213871c  tui/docs/verification/phase-3b-h3-evidence.md
85e963de3099f75deec235b4ea61871505de58602a8d0660c80e20b302356509  tui/packages/supervisor/src/build.ts
29fe3a207676fd4846779ddc8fe28630e425eeba16cb81cad350af688c5391eb  pr/h3-halt-1-report.md
ff08c014c4b6735fde4315413c177a4e83592d9c890ce7562e75a73d473fe44d  pr/h3-report-1.md
71459c3987337d147dcd7eda9dd6a60ffb243e93695c88fdd052d78b118f1a43  pr/pr-body.md
9be4d1dd2f9bb35f67c882abe356212331a9934f900819e52c9948bc5af84cdb  pr/pr-title.txt

3. Baseline and derived lists

Frozen install passed. TypeScript emitted no diagnostics. bun.lock was a4456b4e2133404912b477ccf0196e4cfa41aed132f117d5ef85d4a25ce99830 before and after the install. The install-induced executable bit was restored and the worktree was clean. The baseline suite began at 1.78 one-minute load and ran 2,219 tests across 198 files in 397.91 seconds, with zero failures, skips or todos. The starting list took every file and full name from the baseline result lines. Subtracting the 22 uniquely identified tests in eight files from the first-session report left 2,197 passing tests across 190 files.

- 521-baseline-install-wait.log · Read one-minute load every 30 seconds for up to 20 minutes · 18:49  7 users, load averages: 5.66 3.23 2.56 · Exit status: 0 · SHA-256 b2f95adc55ec2d36d8c4b99dac14af5ea16c158009c9aee8d6f3967e08291b85
- 522-baseline-lock-before.log · shasum -a 256 tui/bun.lock · 18:49  7 users, load averages: 5.45 3.23 2.56 · Exit status: 0 · SHA-256 87953b301fd30ce13d241260d3aceb06cad229c1d2d75b0feee5a9c1d1b53989
- 528-baseline-install.log · cd tui; verify pinned Bun paths and digest; bun install --frozen-lockfile · 20:09  up 1 day, 23:06, 7 users, load averages: 1.80 1.73 1.67 · Tue Dec  8 01:09:51 UTC 2026 to Tue Dec  8 01:09:54 UTC 2026 · Exit status: 0 · SHA-256 2de869ec58d192aeacd4f2ba3654d807ea367a6db02b21f21e60eea9fddd3816
- 529-baseline-lock-after.log · shasum -a 256 tui/bun.lock · 20:10  7 users, load averages: 1.91 1.76 1.68 · Exit status: 0 · SHA-256 356eb5af5433272f38a23b846aaa2da72e4090e35a6eca6bdd549d3f17553a95
- 530-baseline-install-status.log · git -C tui status --porcelain --untracked-files=all · 20:10  7 users, load averages: 1.91 1.76 1.68 · Exit status: 0 · SHA-256 d9d452b8db8b28c89e47db8abc4a71dc2390cbf1342949b671ea8386d992c9ae
- 531-install-mode-change.log · git -C tui diff --summary -- packages/founder-act/src/main.ts · 20:10  7 users, load averages: 2.80 1.95 1.75 · Exit status: 0 · SHA-256 e4f4863b3141ec4c690fbdd4f1f22a477e47dd59c592a355ea4a306a1eb5cbaa
- 532-install-mode-restored.log · chmod a-x tui/packages/founder-act/src/main.ts && git -C tui status --porcelain --untracked-files=all · 20:10  7 users, load averages: 2.97 2.00 1.77 · Exit status: 0 · SHA-256 9cec9f94d8a7ae90701375f176985d8a480aa56ba1563545a074f79c57f3ec4c
- 533-baseline-tsc.log · cd tui; verify pinned Bun paths and digest; bunx tsc --noEmit · 20:14  up 1 day, 23:11, 7 users, load averages: 1.79 1.95 1.80 · Tue Dec  8 01:14:51 UTC 2026 to Tue Dec  8 01:14:55 UTC 2026 · Exit status: 0 · SHA-256 be83e41b9e81b85c5e6459e616d722070f972a86d7e9b377359a465891f73d55
- 534-baseline-suite-runtime.log · Verify pinned Bun, then run bun --version and bun -e 'process.stdout.write(Bun.revision)' · 20:15  up 1 day, 23:12, 7 users, load averages: 2.15 2.03 1.84 · Tue Dec  8 01:15:31 UTC 2026 to Tue Dec  8 01:15:32 UTC 2026 · Exit status: 0 · SHA-256 0b06a8f4cad1f6c4a7f59793f9c436add45e4923e7461cf276cbe35bb0d56c9b
- 535-baseline-suite-wait.log · Read one-minute load every 30 seconds for up to 20 minutes · 20:29  up 1 day, 23:26, 7 users, load averages: 2.26 1.99 1.91 · Exit status: 0 · SHA-256 92867956e43bf9b1a4840eafa3c4f18ff81a43cc900fbe727e42ea553fd1ae6b
- 537-baseline-suite.log · cd tui; verify pinned Bun paths and digest; bun test · 20:29  up 1 day, 23:26, 7 users, load averages: 1.78 1.90 1.88 · Tue Dec  8 01:29:58 UTC 2026 to Tue Dec  8 01:36:36 UTC 2026 · Exit status: 0 · SHA-256 6724f08a5974dd60e3fd5e2888a617356defbb4f47734b6e5a9c713393f0db26
- 550-starting-test-list.log · List file, full test name and result from log 537 · 20:36  7 users, load averages: 3.57 3.39 2.62 · Exit status: 0 · SHA-256 d33575bfa7cdf2c66a69db563847507e73b67932647c76c65e5ecddd50f31e67
- 551-base-test-list.log · Subtract the 22 tests listed in pr/h3-report-1.md from the starting list · 20:36  7 users, load averages: 3.48 3.37 2.62 · Exit status: 0 · SHA-256 379efb8fe37b194278c23adc5fa73dcce097b3367c6cff9209c29ec9bf1e9b52
 2219 pass
 0 fail
 29283 expect() calls

4. Work, tests and breaks

The first session delivered R1 live containment, R2 bounded drain and activate/present failure handling, R3 legal PTY termination refusal, R4 governance control tests, R5 runtime-loader and lazy-import isolation, R6 capability-record and filename hardening, and R7 offline evidence. This correction round revisited R1, R2 and the packet for R7.

Copilot review 6145199039 produced four threads. Correction A answers 4765109352 and 4765109315. Each host proceeds through its containment attempts even if one throws. All hosts settle before the terminator rejects. An incomplete host preserves the original error message, and recorded errors on an otherwise contained host travel in AggregateError. Signal-zero PID probes require greater than zero and group probes require greater than one. Item 2f permits each invalid launched identity in its own stand-in case only. All owned positive PIDs and valid groups came from the processes that the tests spawned.

Correction B answers 4765109171. The fact drain and the snapshot wait for an in-flight interruption share one 5,000 ms deadline and one controller. Snapshot reads are paced every 10 ms and release follows closed or expiry. The stalled test ceiling was 6,500 ms and the independent child limit was 2,500 ms. The verified child test took 74.79 ms under Bun 1.4.2 and exited zero with an empty standard error stream. The Founder’s response to 4765109238 preserves B21 item 5 for the two close rejection catches. Correction C refreshed the packet using the unmodified R7 script.

New full test names, file and B27 coverage follow. The supervisor tests cover item 2 and the composition tests cover item 3.

Added test/phase3b/h3-close-active.test.ts An in-flight interruption appends session_closed before closeActive releases the ledger
Added packages/supervisor/test/h3-termination.test.ts The terminator resolves without probing launched child PID 0
Added packages/supervisor/test/h3-termination.test.ts The terminator resolves without probing launched child process group 0
Added packages/supervisor/test/h3-termination.test.ts The terminator resolves without probing launched child process group 1
Added test/phase3b/h3-close-active.test.ts A stalled interruption rejects within the close bound and releases every resource
Added test/phase3b/h3-close-active.test.ts An interruption that reaches closed immediately cancels the deadline in a child runtime
Added packages/supervisor/test/h3-termination.test.ts A throwing escalation still closes and kills both hosts before the terminator rejects

558-correction-a-tests.log SHA-256 88b089f86ce02f0ae519ef49fc21a7283c2a02b25e697932892d29f498f1d2f3
597-correction-b-tests.log SHA-256 12933f30c056d06cd17094e27f71d007fc1ce15cb856e0194f192b1ffcf41be1
- 5a
572-break-5a-test.log SHA-256 a9f11d94c9694818c16cc3da419d41cb33433647b07d96fa0b63b02a2553761b
      at <anonymous> (/Users/michaeldaley/builds/h3-r1/tui/packages/supervisor/test/h3-termination.test.ts:52:25)
(fail) A throwing escalation still closes and kills both hosts before the terminator rejects
575-break-5a-restored.log SHA-256 c2dd7146017b3357de93f4ded9992fc361623c350b1c6a887d256f69b02ca56e
6008fbf34221558b40698831460c34dd516c1580ce7d9cacc49d298b3c7f7287  tui/packages/supervisor/src/build.ts

- 5b
581-break-5b-test.log SHA-256 678cc6524878cb31abc87e6e3b4d98ae0b0d15586cd4832ac0d2e8ea6f8c29fb
      at <anonymous> (/Users/michaeldaley/builds/h3-r1/tui/packages/supervisor/test/h3-termination.test.ts:52:25)
(fail) A throwing escalation still closes and kills both hosts before the terminator rejects
584-break-5b-restored.log SHA-256 324e93c31f2d6a567a273682435c323c33fe9e68807046f2c87a9ccd02ab5530
6008fbf34221558b40698831460c34dd516c1580ce7d9cacc49d298b3c7f7287  tui/packages/supervisor/src/build.ts

- 5c
589-break-5c-test.log SHA-256 76af48d278dd439390b4c55adc4bad7f4784c814f0d5ed43ce5978fa65cd8df7
      at <anonymous> (/Users/michaeldaley/builds/h3-r1/tui/packages/supervisor/test/h3-termination.test.ts:73:99)
(fail) The terminator resolves without probing launched child process group 0
      at <anonymous> (/Users/michaeldaley/builds/h3-r1/tui/packages/supervisor/test/h3-termination.test.ts:73:99)
(fail) The terminator resolves without probing launched child process group 1
      at <anonymous> (/Users/michaeldaley/builds/h3-r1/tui/packages/supervisor/test/h3-termination.test.ts:73:99)
(fail) The terminator resolves without probing launched child PID 0
590-break-5c-restored.log SHA-256 0562629f13d639736bc071397f2780568b95afbd75875c0ad7685d6a4bf6a287
6008fbf34221558b40698831460c34dd516c1580ce7d9cacc49d298b3c7f7287  tui/packages/supervisor/src/build.ts

- 5d
607-break-5d-test.log SHA-256 6bb6c86128e511d5076f03e7d73dd7d8e149c5ad2bfb78a6ed04bcd87e84229a
      at <anonymous> (/Users/michaeldaley/builds/h3-r1/tui/test/phase3b/h3-close-active.test.ts:38:29)
(fail) An in-flight interruption appends session_closed before closeActive releases the ledger
      at <anonymous> (/Users/michaeldaley/builds/h3-r1/tui/test/phase3b/h3-close-active.test.ts:47:31)
(fail) A stalled interruption rejects within the close bound and releases every resource
609-break-5d-restored.log SHA-256 d864900ccf62b8991989bc7e6f7e1b9d5fc8e9bf59d9edb409f2789e673f6dd9
0858bdf2387749d22a5645beb71912a07e09614ccb1aef8fc0093a1da87bf04c  tui/apps/madbridge/src/tui/live/composition.ts

- 5e
614-break-5e-test.log SHA-256 7918df8867dc0e27c8c7ca646a4414985136adce99b69d6cd23a6244592a6228
      at <anonymous> (/Users/michaeldaley/builds/h3-r1/tui/test/phase3b/h3-close-active.test.ts:45:35)
(fail) A stalled interruption rejects within the close bound and releases every resource
615-break-5e-restored.log SHA-256 43f9f9d6e8318d4471240c2bb688d98885bb7310bbf42294be74db5a306d49fe
0858bdf2387749d22a5645beb71912a07e09614ccb1aef8fc0093a1da87bf04c  tui/apps/madbridge/src/tui/live/composition.ts

- 5f
620-break-5f-test.log SHA-256 a4f74912972e3d4f987f58509afc5723b4fb069fa5ae7239ec3fbc4278e88867
      at <anonymous> (/Users/michaeldaley/builds/h3-r1/tui/test/phase3b/h3-close-active.test.ts:53:25)
(fail) An interruption that reaches closed immediately cancels the deadline in a child runtime
621-break-5f-restored.log SHA-256 dd62ce044e782751dd306680e8a69a9825532e6340327105d5d87838956fcba8
0858bdf2387749d22a5645beb71912a07e09614ccb1aef8fc0093a1da87bf04c  tui/apps/madbridge/src/tui/live/composition.ts

- 1c
626-break-1c-test.log SHA-256 f5af71d54f7a5aeaba3b3407941566b8be22f068eafa5af14ee448f3bbef7be5
      at <anonymous> (/Users/michaeldaley/builds/h3-r1/tui/test/phase3b/h3-close-active.test.ts:20:34)
(fail) A returning close bounds the fact drain and releases every resource
      at <anonymous> (/Users/michaeldaley/builds/h3-r1/tui/test/phase3b/h3-close-active.test.ts:20:34)
(fail) A rejected close bounds the fact drain and releases every resource
      at <anonymous> (/Users/michaeldaley/builds/h3-r1/tui/test/phase3b/h3-close-active.test.ts:20:34)
(fail) An interrupted closing session bounds the fact drain and releases every resource
      at <anonymous> (/Users/michaeldaley/builds/h3-r1/tui/test/phase3b/h3-close-active.test.ts:48:29)
(fail) A stalled interruption rejects within the close bound and releases every resource
627-break-1c-restored.log SHA-256 97ffb94beb6b969aceecf6c48dced58672f865aeca3c8a6f9284dc0d6e98b4ca
0858bdf2387749d22a5645beb71912a07e09614ccb1aef8fc0093a1da87bf04c  tui/apps/madbridge/src/tui/live/composition.ts

- 1d
632-break-1d-test.log SHA-256 06fe5ad9d482b601858d35b06ad24f75f7f892e5226384bcdf4d71eddc99de3b
      at <anonymous> (/Users/michaeldaley/builds/h3-r1/tui/test/phase3b/h3-close-active.test.ts:14:37)
(fail) A returning close bounds the fact drain and releases every resource
      at <anonymous> (/Users/michaeldaley/builds/h3-r1/tui/test/phase3b/h3-close-active.test.ts:14:37)
(fail) A rejected close bounds the fact drain and releases every resource
      at <anonymous> (/Users/michaeldaley/builds/h3-r1/tui/test/phase3b/h3-close-active.test.ts:14:37)
(fail) An interrupted closing session bounds the fact drain and releases every resource
633-break-1d-restored.log SHA-256 8fbed966a6102e6a58f49a9e0a0228d799f27814c021cbd5e660a88b2da67111
0858bdf2387749d22a5645beb71912a07e09614ccb1aef8fc0093a1da87bf04c  tui/apps/madbridge/src/tui/live/composition.ts

- 1e
638-break-1e-test.log SHA-256 3f781f94eda27aa9d46676bc4c0718dd81f196447522c6ff626a6f3568cc104c
      at <anonymous> (/Users/michaeldaley/builds/h3-r1/tui/test/phase3b/h3-close-active.test.ts:27:25)
(fail) A settled fact stream immediately cancels the close deadline in a child runtime
      at <anonymous> (/Users/michaeldaley/builds/h3-r1/tui/test/phase3b/h3-close-active.test.ts:53:25)
(fail) An interruption that reaches closed immediately cancels the deadline in a child runtime
639-break-1e-restored.log SHA-256 52c98b4b6e9e9882fe2f2ac0eaeec305685ac0626c71d616961fd3ae3c1b5174
0858bdf2387749d22a5645beb71912a07e09614ccb1aef8fc0093a1da87bf04c  tui/apps/madbridge/src/tui/live/composition.ts

- 1f
644-break-1f-test.log SHA-256 852c15d27711469fa7fc78ded3ee867348db2a4a060d2ae01588ba17ff35e9af
      at <anonymous> (/Users/michaeldaley/builds/h3-r1/tui/test/phase3b/h3-composition-failures.test.ts:14:31)
(fail) Activate and present report their own failures after a rejected close releases resources
645-break-1f-restored.log SHA-256 77040b75fccdc2f1dc7699a432b60f5ceb9c8dc878a504a2eed79e1de7a3896a
0858bdf2387749d22a5645beb71912a07e09614ccb1aef8fc0093a1da87bf04c  tui/apps/madbridge/src/tui/live/composition.ts

- 1g
650-break-1g-test.log SHA-256 3aaf334405a30c46f175ae7f3f7a65dfcfc041637836585230dfa3dd80d192cb
      at <anonymous> (/Users/michaeldaley/builds/h3-r1/tui/test/phase3b/h3-composition-failures.test.ts:14:31)
(fail) Activate and present report their own failures after a rejected close releases resources
651-break-1g-restored.log SHA-256 15bc61d692ab4fca7c01d28183fb4aa69338c1f5716cbcdaf8bea7d2a49af348
0858bdf2387749d22a5645beb71912a07e09614ccb1aef8fc0093a1da87bf04c  tui/apps/madbridge/src/tui/live/composition.ts

Assigned 1a replaces the corrected live terminator selection with the existing fallback at build.ts line 766. It targets Founder close records session_closed after both hosts and their children and groups are gone at test/phase3b/h3-founder-close.test.ts line 11. Assigned 1b replaces throw incomplete after bypass at build.ts line 619 with return. It targets the four existing rejection tests at packages/supervisor/test/h3-termination.test.ts line 19. Their full names are The live terminator rejects a host without a completed fact stream at the outer bound, Founder close leaves durable closing and shows NO RESULT on incomplete containment, Interruption leaves durable closing on incomplete containment, and A published incident leaves durable closing on incomplete containment. The other first-session declined breaks were 4.1, 4.2, 4.3, 4.4 and 4.5. The Founder ran all seven for the first-session head. There were no additional declines or inconclusive break test runs.

5. Existing test changes

The binding-base test changes are packages/broker/test/in-process-client.test.ts under B22 item 2, test/phase3a/architecture-phase3a.test.ts under B24, and the build.ts pin in test/phase3a/harness-separation.test.ts under B21 item 6. The first-session amendment authorizes the close decision alone in test/phase3b/offline.ts. The original-line assertions and the two H3 test extensions are recorded as full diffs at the receipts below. The second-session digest pin changed from 85e963de3099f75deec235b4ea61871505de58602a8d0660c80e20b302356509 to 6008fbf34221558b40698831460c34dd516c1580ce7d9cacc49d298b3c7f7287 at line 30, with its pinned computed call preserved.

685-full-existing-path-diffs.log SHA-256 7f39a6aa7f2d83359d57f80d82613f1ad0c4fa665bc819053589a5ed285ac673
688-second-session-diff.log SHA-256 2a473cf984782e03d94898ccdb12595fb69caccb0183d1f46c7dd7b287c4f815

6. Commits in order, with SHA, parents and subject

19c35fb4b0d98184f00aba3423e066f78e8b72a9 af3099e187e8f87b9e751eade18f8641fd5ffd3c docs(verification): open the H3 build log with its task detail
47d49a1cfcdd7d4412543b2b0125518b92f0aeaa 19c35fb4b0d98184f00aba3423e066f78e8b72a9 fix(supervisor): await live process containment before session closure
4bd0a0ccea0efaa39f96c111ba6f9e53d61e2382 47d49a1cfcdd7d4412543b2b0125518b92f0aeaa fix(tui): bound host draining and release failed compositions
e7b04c1d338d388e9c24820314a39227f33e4dfa 4bd0a0ccea0efaa39f96c111ba6f9e53d61e2382 fix(broker): refuse unavailable PTY termination after authorization
fcca244bbe330dbc2e9b669fb51ca6291dfef08e e7b04c1d338d388e9c24820314a39227f33e4dfa test(tui): verify disconnected controls and the confirmed close reason
00e60f5bb4554f9b116e80c78fa138bd707247fc fcca244bbe330dbc2e9b669fb51ca6291dfef08e test(architecture): cover runtime loaders and lazy module imports
2f9f2db8683771cc8e1ae6add24f4565a5454f04 00e60f5bb4554f9b116e80c78fa138bd707247fc fix(protocol): validate captured Linux capability filename fields
ff36fe9577744f3639326566a487ea389dd00309 2f9f2db8683771cc8e1ae6add24f4565a5454f04 docs(verification): capture offline H3 close and refusal evidence
f257369bb25dac654892b9bcac8ce26e5f507ca2 ff36fe9577744f3639326566a487ea389dd00309 fix(evidence): require execution identities before probing the close
d81ed2eba02140a012fb7598b1e7a8cf3f223200 f257369bb25dac654892b9bcac8ce26e5f507ca2 fix(test): wait for an interruption already closing the offline build
65883f2f137efc7eff2ea47bc0cee27975216d80 d81ed2eba02140a012fb7598b1e7a8cf3f223200 docs(verification): record H3
b6cf05934c09340159c6f84ccb426d0986b1c384 65883f2f137efc7eff2ea47bc0cee27975216d80 fix(supervisor): complete containment for every live host
20561e8031e7e5ca05debed7303783b30c6a03cd b6cf05934c09340159c6f84ccb426d0986b1c384 fix(madbridge): await in-flight close before releasing resources
40e73d58b0f563404f121350e070e00c248015cc 20561e8031e7e5ca05debed7303783b30c6a03cd docs(verification): refresh H3 evidence after close corrections
890785108109294fb51302f39e736abdea27eb21 40e73d58b0f563404f121350e070e00c248015cc docs(verification): record H3 second-session corrections

The second-session message checks found maximum widths 67, 64, 63 and 62 respectively, and exactly the three required final trailers in each message.
561-correction-a-message-check.log SHA-256 6438c51bfd73111643ebef62a74c1329a6c8a06578f84329a5706fff104a7f0f
599-correction-b-message-check.log SHA-256 152d8d63bb611866cb34cd1f9310de60128186ed7b0b36f166326a2973e06183
662-correction-c-message-check.log SHA-256 c343a7722078ac8b00cbeb6c530d06669424a8c8541066968cbbffe218a8455f
692-build-log-message-check.log SHA-256 5e48bb0dab9cddaae657f9b22d69791f568d7c0a675d71a1bd3ac0dbb232bfa0
697-build-log-commit.log SHA-256 1911cc9d3d70b1d509ebd29ee2f551f3caf4395abe10ef878c236d764e8ab335

7. Evidence

The unchanged scripts/phase3b/h3-evidence.ts ran offline at correction B. All four corrected-2 transcripts checked against the current manifest. The first-session manifest and index survive the loss of the original transcripts and logs in the reinstall.
e32ea343f50519cfd8248720acbaddf11218049b0f37a26ab394cbb29fec872e  corrected-2/founder-close.json
c5535559e2c7494f47880e0b4f0c62883ba26fc93bc5a3cc6542a82b5459da6d  corrected-2/rejection-founder.json
629429828a8d56161b287a7bbd055fa6c713a4a9d6e31b3c08f1cf0f91a8ac75  corrected-2/rejection-interrupt.json
2fac16c10734d1fdb617853ec9327d3222ffef59fcf4ceb9169e3e9072d221db  corrected-2/pty-refusal.json
- 654-evidence-runtime.log · h3_pinned_paths; bun --version; bun -e 'process.stdout.write(Bun.revision)' · 21:54  up 2 days, 50 mins, 7 users, load averages: 1.33 1.55 2.16 · Tue Dec  8 02:54:00 UTC 2026 to Tue Dec  8 02:54:00 UTC 2026 · Exit status: 0 · SHA-256 6064f1b5256c9b9ebefb21b3b87c35f867d86c30c03429aee8dfa11a39994667
- 655-evidence-wait.log · Read one-minute load with uptime every 30 seconds for up to 20 minutes · 21:54  up 2 days, 50 mins, 7 users, load averages: 1.33 1.55 2.16 · Exit status: 0 · SHA-256 670753c21c3e39692e6c16a485237efdce8a21c4d88c2f46a9a918b774e7657f
- 657-evidence-run.log · h3_pinned_paths; cd tui; bun run scripts/phase3b/h3-evidence.ts /Users/michaeldaley/builds/h3-r1/evidence/corrected-2 · 21:54  up 2 days, 50 mins, 7 users, load averages: 1.33 1.55 2.16 · Tue Dec  8 02:54:00 UTC 2026 to Tue Dec  8 02:54:11 UTC 2026 · Exit status: 0 · SHA-256 cb45207f51f53491234df7c2d219e9f4f60160c1eb4316850bb1a2794ee9427e
- 659-evidence-manifest.log · Write evidence/SHA256.txt over the four corrected-2 transcripts and verify it · 21:54  7 users, load averages: 1.83 1.64 2.18 · Exit status: 0 · SHA-256 97792372b7746950ce75705125f3e41159e08bcabd1df2c80e77c561b20eb4d1
8e672107afce276d40cfd0c2efa71021e8e7261c632b135afc034b0367a46d62  evidence/SHA256.txt
ff933a4b63bf64e02c179fcd105a3255bb6324b824705dcad3a8f174b88144d3  first-session/evidence-SHA256.txt
92c5506fc8a5630eab095591b9fbdc8ae931ce7fd29618c7a94c44fc201691bd  tui/docs/verification/phase-3b-h3-evidence.md

8. Full run

The once-only full run at correction C served corrections A, B and C. The install was frozen, the lock digest and worktree matched after the documented mode reset, and TypeScript emitted no diagnostics. Bare bun test started at load 1.37 and ran 2,226 tests across 198 files in 388.73 seconds. Zero skips and todos. The comparison preserved all 2,197 base tests and all 2,219 starting tests under their original files and names. There are seven added tests in two existing files. The binding-base checks preserved the authorized modified paths and allowlisted additions. The logs hold the per-file diffs and importer lists, including the sole isolated module stand-in reference and the empty TUI timer-name scan.

664-full-runtime.log SHA-256 75379553d51ad302d75d172156aca9bf5d73170e5860cccb032b418aa00aff1f
665-full-lock-before.log SHA-256 0ff00903696a3d92af60125a60316281087aa99005dbfcf36a4833f6baf39bf4
666-full-install.log SHA-256 6ea4127dc6b8d6eae49d89ac61830d1e7ea298dba3b4c16f8c55b841ed6c5fca
667-full-lock-after.log SHA-256 4588b3aff1e45f262236305d4c363ba461bfb3d5dc0cb9f2c7deb0ccf4da8c1e
668-full-tsc.log SHA-256 70d34c3cea12dbf5c7f3dbe2db140293de65b10e0cbd0c18a75f4b0d0da1ec1d
669-full-suite-runtime.log SHA-256 459fa0fc3d67862f5d2d805f1e0a64f6c60d5b50e6edce86fd4a7c3f5848eef3
670-full-suite-wait.log SHA-256 01044b9091901d24d0fa5a82ef098dd3f2611cc29674f3d756c875c892eb5e32
672-full-suite.log SHA-256 ad50a5651e64d31f299b1176f78c1e2a8d55c341a3ff800ae46262835509a088
680-full-test-list.log SHA-256 c510000c022909539b145c81551f6407d93b7111c94e5ba2520fc79d450f09a5
681-full-test-comparison.log SHA-256 e7647311c53ccdfeff25ac0f4ced868ffbdddcc92eae9d2f6f951cc26a4dcc9c
682-full-diff-check.log SHA-256 8ed09013f3cf2f15c996b9dac2cd5405287b4eed331650c332e3bf0316d96ff0
683-full-paths.log SHA-256 8d224198790ca8e723d8a2f94a8f5821a76f481b23de61589695fc4516313845
685-full-existing-path-diffs.log SHA-256 7f39a6aa7f2d83359d57f80d82613f1ad0c4fa665bc819053589a5ed285ac673
686-full-importers.log SHA-256 c7396143bec2f1708fe50c95508399ac2022aa3caf4e04823f3ca00313f427e9
687-full-status.log SHA-256 8ebc34e889a8f997a14d19b4b6425d8c638b662fd669f1b7ab8b4cbfc2905e86
690-full-boundary-assertions.log SHA-256 c276a63ac59e5b32aab143ff25874cd9ae3972975ad7f3b4b83200d3982423ea
 2226 pass
 0 fail
 29301 expect() calls

9. Gates at the closing head

The B30 runtime, frozen install, lock and clean status, TypeScript and bare suite checks passed. The lock digest was unchanged. The compiler emitted no diagnostics. The suite and full run list comparison found identical passing results and no skipped or todo tests.

- 698-gate-runtime.log · h3_pinned_paths; bun --version; bun -e 'process.stdout.write(Bun.revision)' · 22:06  up 2 days,  1:02, 7 users, load averages: 2.83 2.55 2.22 · Tue Dec  8 03:06:05 UTC 2026 to Tue Dec  8 03:06:05 UTC 2026 · Exit status: 0 · SHA-256 0f0a336cbb3fdc140dac4e376b63b0becd51e3b9c677d370b3c7ed3efb30c589
- 699-gate-lock-before.log · Verify closing head, clean status and bun.lock before the gate install · 22:06  7 users, load averages: 2.83 2.55 2.22 · Exit status: 0 · SHA-256 c525a796ab1d9d93e4c4aab0b44c63894a4e3d8b2b0846243569607fc10756cd
- 700-gate-install.log · h3_pinned_paths; cd tui; bun install --frozen-lockfile · 22:06  up 2 days,  1:02, 7 users, load averages: 2.83 2.55 2.22 · Tue Dec  8 03:06:06 UTC 2026 to Tue Dec  8 03:06:06 UTC 2026 · Exit status: 0 · SHA-256 2b1fc22112120dc74c5e49a3a162d5ee788b73daafd0d594257a151e31e13ddf
- 701-gate-lock-after.log · Verify gate lock digest and clean worktree; restore the documented install mode change if present · 22:06  7 users, load averages: 2.83 2.55 2.22 · Exit status: 0 · SHA-256 e528738415b07bb07058909b9d126626c2b5fa5e6dbcb9888e90645addc11924
- 702-gate-tsc.log · h3_pinned_paths; cd tui; bunx tsc --noEmit · 22:06  up 2 days,  1:02, 7 users, load averages: 2.93 2.57 2.23 · Tue Dec  8 03:06:08 UTC 2026 to Tue Dec  8 03:06:10 UTC 2026 · Exit status: 0 · SHA-256 88ce32f79f435a7e4ccd8b46e9b2389f92dc41463de6715ab9275fe280f6d7eb
- 703-gate-suite-runtime.log · h3_pinned_paths; bun --version; bun -e 'process.stdout.write(Bun.revision)' · 22:06  up 2 days,  1:03, 7 users, load averages: 2.78 2.56 2.24 · Tue Dec  8 03:06:22 UTC 2026 to Tue Dec  8 03:06:22 UTC 2026 · Exit status: 0 · SHA-256 b92de67d406c5bd984d717524202ec049514ac471018775ea20fb6f5bacb35a8
- 704-gate-suite-wait.log · Read one-minute load with uptime every 30 seconds for up to 20 minutes · 22:06  up 2 days,  1:03, 7 users, load averages: 2.78 2.56 2.24 · Exit status: 0 · SHA-256 451ca18c92bf62fc9e7a62b31bd1cf9582ad434e92c0b9e9d488af6645c43755
- 706-gate-suite.log · h3_pinned_paths; cd tui; bun test · 22:07  up 2 days,  1:04, 7 users, load averages: 1.49 2.24 2.14 · Tue Dec  8 03:07:22 UTC 2026 to Tue Dec  8 03:13:47 UTC 2026 · Exit status: 0 · SHA-256 5500842a126b216803236fa02c61972c9e3c7b5603c38aef3fd6cb0ac89d531f
- 707-gate-test-list.log · List gate file, full test name and result from log 706 · 22:13  7 users, load averages: 1.46 1.78 1.95 · Exit status: 0 · SHA-256 c465e9c821ccd0e3b5967b95af242319ad027b9356de002f37e55d4c45496470
- 708-gate-comparison.log · Compare gate results with the binding base, starting head and full-run lists · 22:13  7 users, load averages: 1.46 1.78 1.95 · Exit status: 0 · SHA-256 3aa29560fdf2c6b28abf8c84d4e448265111e46a7b47989feb48bb629aa412b4
 2226 pass
 0 fail
 29272 expect() calls
Ran 2226 tests across 198 files. in 384.24 seconds

10. Binding-base diff stat and full implementation diffs

 apps/madbridge/src/tui/live/composition.ts         |   46 +-
 apps/madbridge/test/h3-governance.test.tsx         |   48 +
 docs/verification/phase-3b-h3-build-log.md         | 5330 ++++++++++++++++++++
 docs/verification/phase-3b-h3-evidence.md          |   95 +
 packages/broker/src/in-process-client.ts           |    2 +
 packages/broker/test/in-process-client.test.ts     |    2 +-
 packages/protocol/src/capability-record.ts         |   12 +-
 .../protocol/test/h3-capability-record.test.ts     |   60 +
 packages/storage/test/h3-capability-store.test.ts  |   19 +
 packages/supervisor/src/build.ts                   |   67 +
 packages/supervisor/test/h3-termination.test.ts    |   77 +
 scripts/phase3b/h3-evidence.ts                     |   83 +
 test/phase3a/architecture-phase3a.test.ts          |   31 +-
 test/phase3a/harness-separation.test.ts            |    2 +-
 test/phase3b/h3-broker.ts                          |   37 +
 test/phase3b/h3-capability.ts                      |   24 +
 test/phase3b/h3-close-active.test.ts               |   57 +
 test/phase3b/h3-close-active.ts                    |   92 +
 test/phase3b/h3-close-observation.ts               |   69 +
 test/phase3b/h3-composition-child.ts               |   49 +
 test/phase3b/h3-composition-failures.test.ts       |   17 +
 test/phase3b/h3-containment.ts                     |   56 +
 test/phase3b/h3-drain-child.ts                     |    3 +
 test/phase3b/h3-fixture.ts                         |   20 +
 test/phase3b/h3-founder-close.test.ts              |   21 +
 test/phase3b/h3-interrupted-close-child.ts         |    3 +
 test/phase3b/h3-interrupted-close.ts               |   88 +
 test/phase3b/h3-process.ts                         |    5 +
 test/phase3b/h3-pty-observation.ts                 |   39 +
 test/phase3b/h3-pty-terminate.test.ts              |   32 +
 test/phase3b/h3-rejection.ts                       |   72 +
 test/phase3b/offline.ts                            |   12 +-
 32 files changed, 6548 insertions(+), 22 deletions(-)
689-full-implementation-diff.log SHA-256 46cddf17b94c33c6eaf6642ca6d6243448b39b9e67faf93fc2456e659f2981d6
The cited log contains the full diff for every implementation file, with the build log and packet excluded as directed.

11. Artifact digests and attribution

a6d0a542f535e971fb6d7d0dfd2dfd1f3a374faba96b6e7b2bed807137cece28  tui/docs/verification/phase-3b-h3-build-log.md
92c5506fc8a5630eab095591b9fbdc8ae931ce7fd29618c7a94c44fc201691bd  tui/docs/verification/phase-3b-h3-evidence.md
18578a8f7574fb2e534a52863e7add0d486036f81bd29388f1962ea9275e9ea5  pr/pr-title.txt
54aae7cb660c7739594386374a153f9d42ce78176ab08c573a70369b97441a62  pr/pr-body.md
714-prbody-attribution.log SHA-256 664c46c626dd30ea6a132dab3343b1a980007b52042d020b634f3a07299c4144
715-branch-attribution.log SHA-256 e890a6fe0194f6210704d470990fb83205955b7ec15fced39a6b3fce35407d4c
Both attribution-shape checks passed. The completed report digest is in the final verification receipt and the builder’s final response.

12. Log numbers, rulings and deviations

Numbering started at 488. The closing log accounts for all pre-closing logs and reserved second waits. The gate logs begin at 698. The gate-list and comparison numbers 707 and 708 were reserved before the preparation receipt 709. The remaining logs record artifact assembly and verification.

Ruling 1 keeps one 5,000 ms outer deadline. Item 2c amends that ruling, R2, B21 item 4 and B27 item 3 for interrupted and closing at entry. Polls share the signal and end upon observing closed. Ruling 2 isolates the B27 item 4 stand-in and no production import was added in the correction. Item 2f limits invalid identities to three launched-fact tests, with no invalid group-kill target. Items 3, 4 and 6 replace the original preflight, correction order, evidence custody and the full-run/gate/report details for this session. Addendum 1 keeps the first-session record in the surviving manifests and re-seats the same actor under the rebuilt environment.

The first-session dispatch cleanup halt and resume item 2a amendment stand. The seven breaks assigned to the Founder at that head stand. The two halts in this session were upheld as a prompt deviation and an environment deviation. The Founder accepted the unlogged preparatory reads and later repaired the bunx link. Log 495’s abbreviated revision and missing escalation were corrected in log 497. The baseline mode-only restore used chmod. The initial patch and restore issues, a truncated inspection receipt, and draft excerpt corrections are recorded in the closing build log. The three named corrections share the acceptance run at correction C under the second-session B15 ruling. No new review round is counted. No GitHub operation, real surface, production start or live call ran.

13. Founder delivery decision

Run the B16 delivery command at the corrected head. Check the governed session record, the branch, the commits, paths and artifacts. Run the assigned breaks. Push build/3b-h3-r1 and place pull request 262 in draft as decivantiq. Run B30 on the MacBook and Ubuntu certification hosts, then copy the delivery record to the transfer branch. The B31 Tier-2 review follows at the corrected head.
