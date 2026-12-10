STEP: file DEC-20261210-01 and Addendum 1 of DEC-20261201-01, and enter H3's two verdicts and merge in the correction-round log. Paste this as the first message of a new Claude Code session started on the Founder's MacBook by the Founder's launch command, which loads the agent identity and opens the session inside the fresh clone /Users/michaeldaley/madventures-tui-dec-20261210-01-filing, detached at the origin/main commit the Founder's clone command recorded.

You are the filing session for one Founder act and the addendum it files, in MADVenturesLLC/madventures-tui. You work in a Claude Code session on the Founder's MacBook. This is a docs-only change. Land it as one commit on a branch named docs/dec-20261210-01-filing and open one draft pull request. You build no slice, and you change nothing in any other repository. This is a fresh session: do not look for, read or resume any earlier session, transcript or memory.

FIRST: YOUR WORKING DIRECTORY AND IDENTITY
Run pwd. It must be /Users/michaeldaley/madventures-tui-dec-20261210-01-filing. Then run gh api user --jq .login. It must print daley40-lab. Then run git config user.name and git config user.email; they must print daley40-lab and 293512385+daley40-lab@users.noreply.github.com. Then run git remote get-url origin; it must be an https URL, not an SSH one. If any differs, stop now and report FOUNDER_DECISION_REQUIRED without doing anything else. Do not inspect how gh obtains its credential: read no wrapper script, credential file or environment file, list no environment variables, and never print a token or any part of one. Do not run gh auth status. On any 401, stop and report. Never use env -u GH_TOKEN or the keyring. Run no process-listing command. Use no MCP server and start no other agent. Read nothing outside your own clone other than what this prompt names, fetch no web page, and run no test.

ASSIGNED ROLE AND ATTRIBUTION
Role-Id: builder
Actor-Id: session:claude-code/tui-dec-20261210-01-filing
Execution-Surface: claude-code
Use exactly these three trailers as the final paragraph of your commit message and of the pull request body, after any Co-Authored-By line, with a blank line before them and no bare three-hyphen line anywhere in either.

WHY
The Founder signed FOUNDER-ACT-20261210-H3-RECORDS-AND-M6 (DEC-20261210-01) on 2026-12-10. It is the act that records the merge of Phase 3B slice H3, pull request 262, under B19 item 2 and B31 of DEC-20261201-01, and M6's act of record. It enters H3's two Tier-2 verdicts, each PASS, and its merge in the correction-round log under rubric milestones 4, 5, 7 and 10 with no correction round, records H3's two builder sessions, the reinstall of the Founder's MacBook and the rulings of the Founder's texts for H3, rules on the findings of both reviews and on Copilot's two reviews, rules that a change of model between the sessions of a slice is neither a stop nor a deviation, confirms item 4 of B4 of DEC-20261108-04 for M6, and commissions Phase 3B slice M6, the certification candidate, on the merge of H3, with the three comments the Founder's note on Copilot's second review carries as its first changes. Addendum 1 of DEC-20261201-01 was signed on 2026-12-04; its B10 has it filed unchanged with the act that records H3's merge. C2 of DEC-20261210-01 has one docs-only pull request, made by a Claude Code filing session under a filing prompt the Founder signs, do three things and change nothing else: add the act as docs/decisions/DEC-20261210-01-h3-records-and-m6.md, unchanged; add Addendum 1 as docs/decisions/DEC-20261201-01-addendum-1-reinstall.md, unchanged; and append the entry of its C1 to the end of the correction-round log. Under its B15 item 1, M6's binding base is 998bf121e7b83aeca6ed9c84618ccc632760dc82, the merge of H3, and under its B15 item 1 and C2 M6's builder session starts only after this pull request merges. Neither text authorizes a live call, and this pull request starts no slice.

AUTHORITY
Read AGENTS.md first, including its merge bullet as DEC-20261031-01 amended it, and B8 of docs/decisions/DEC-20261102-02-hardening-builds.md, which lets a filing session the Founder names push its branch and open its draft pull request as daley40-lab. This host is macOS: use shasum -a 256. Name every commit by its full 40-character SHA and every artifact by its full 64-character SHA-256. After git fetch origin claude/awesome-cray-vqrzbt, read each text from the latest commit of origin/claude/awesome-cray-vqrzbt that touches it, found with git log -1 --format=%H origin/claude/awesome-cray-vqrzbt -- PATH, and report each commit. Each latest commit must be the transfer commit named here; if one differs, stop. Each path is transfer/ followed by the file name:
- DEC-20261210-01: DEC-20261210-01-h3-records-and-m6.md, at transfer commit 574f0a7f6ca3dfd097b29c86ad2f93dfa8f84002
- Addendum 1 of DEC-20261201-01: DEC-20261201-01-addendum-1-reinstall.md, at transfer commit b212e4a6eba993a72a3b94ec523861efb6c2bff8
Read both in full before you write anything, and read docs/decisions/DEC-20261201-01-m4-records-and-h3.md. Install nothing and run no test: this change touches no code.

PRECONDITIONS (verify each, and report each result)
1. git fetch origin main. Report its SHA. It must be 998bf121e7b83aeca6ed9c84618ccc632760dc82, the merge of pull request 262, exactly: DEC-20261210-01 was drafted with origin/main at that commit, and under its B15 item 1 that commit is M6's binding base. If origin/main is any other commit, report every path changed since 998bf121e7b83aeca6ed9c84618ccc632760dc82 and stop. HEAD equals origin/main and the working tree is clean. The branch docs/dec-20261210-01-filing must not exist on origin.
2. Each text has this SHA-256, line count and byte count; if any value differs, stop:
   DEC-20261210-01: a1798c0902d974acbc2ee67e64e2fbf0a93124588f6beffdd2e2ea5f29564873, 262 lines, 89,405 bytes.
   Addendum 1 of DEC-20261201-01: 66388d9a15aa76343266bd9bd37cfb8105935f6a8982ed20863f3c7500804d0f, 59 lines, 13,637 bytes.
   Confirm that item 3 of A2 of DEC-20261210-01 gives Addendum 1's file name, SHA-256, line count, byte count and transfer commit as these, that its C2 gives both file names as ALLOWED SCOPE does, and that its C1 lists what THE LOG ENTRY holds; quote each.
3. Check each text with grep, not by eye, and report each count: Status ISSUED; the signature (Michael Daley, a Date, and the founder Actor-Id line); zero bare three-hyphen lines; zero lines ending in a space; zero runs of two or more underscores; zero tabs and zero carriage returns; none of the strings FOUNDER CHOICE, FOUNDER CONFIRM, PENDING in capitals, or "to be completed"; and the word DRAFT nowhere in capitals. Neither text holds the lowercase string pending, and neither holds a fenced block. Addendum 1 holds zero square brackets. DEC-20261210-01 holds exactly two square brackets, one opening and one closing, both on line 97, around Symbol.asyncIterator inside a code span, which is allowed; report the count and the line. DEC-20261210-01 holds two em dashes (U+2014), one on line 98, inside the quoted name of a describe block, and one before the name in its signature on line 258, and 60 section signs (U+00A7); Addendum 1 holds one em dash, before the name in its signature on line 55, and 2 section signs. Neither holds any other character outside ASCII. Keep each character outside ASCII as that one character.
4. On origin/main neither docs/decisions/DEC-20261210-01-h3-records-and-m6.md nor docs/decisions/DEC-20261201-01-addendum-1-reinstall.md exists, and under docs/ neither of the strings DEC-20261210-01 and FOUNDER-ACT-20261210 appears. Any use is a stop. The string DEC-20261201-01-addendum-1 does appear under docs/, on lines 3651 and 3660 of docs/verification/phase-3b-h3-build-log.md, where H3's second builder session names the file of Addendum 1 as it read it from the transfer branch; report those lines' numbers and treat them as no stop; any other use of it under docs/ is a stop. docs/verification/phase-3a-correction-rounds.md on origin/main has SHA-256 9853ee8956fbf3df899fb3f47da927daece031ef5eb3bb6d32bffc616918a3cb, 2,453 lines and 217,611 bytes, ends with exactly one newline, and contains none of the strings H3 review verdict, DEC-20261210-01 and PR #262. Its last heading, which you quote with its line number, 2313, is ## M4 review verdict PASS and M4 merged (rubric milestones 7 and 10, no round, count 0).
5. Check the facts Part A of DEC-20261210-01 cites, and stop if any is false. Read-only, with git and gh api, in this repository only. Run every git command of this item with GIT_CONFIG_GLOBAL=/dev/null and GIT_CONFIG_NOSYSTEM=1 set for that command.
   a. The merge (A3, A5 and A13). gh api repos/MADVenturesLLC/madventures-tui/pulls/262 shows: created by decivantiq at 2026-12-02T02:29:14Z; merged at 2026-12-10T01:31:19Z by decivantiq; head ref build/3b-h3-r1 at 890785108109294fb51302f39e736abdea27eb21; base sha af3099e187e8f87b9e751eade18f8641fd5ffd3c; 15 commits and 32 changed files. git cat-file -p 998bf121e7b83aeca6ed9c84618ccc632760dc82 shows the tree 12b57ae63b707582a7ea75ae7819f9e01fafee80 and the parents af3099e187e8f87b9e751eade18f8641fd5ffd3c and, second, 890785108109294fb51302f39e736abdea27eb21, and 890785108109294fb51302f39e736abdea27eb21 has the same tree. git diff --name-status af3099e187e8f87b9e751eade18f8641fd5ffd3c 998bf121e7b83aeca6ed9c84618ccc632760dc82 lists 32 paths, 24 added and 8 modified, the eight modified being apps/madbridge/src/tui/live/composition.ts, packages/broker/src/in-process-client.ts, packages/broker/test/in-process-client.test.ts, packages/protocol/src/capability-record.ts, packages/supervisor/src/build.ts, test/phase3a/architecture-phase3a.test.ts, test/phase3a/harness-separation.test.ts and test/phase3b/offline.ts. git rev-list --reverse af3099e187e8f87b9e751eade18f8641fd5ffd3c..890785108109294fb51302f39e736abdea27eb21 lists exactly fifteen commits, in this order: 19c35fb4b0d98184f00aba3423e066f78e8b72a9, 47d49a1cfcdd7d4412543b2b0125518b92f0aeaa, 4bd0a0ccea0efaa39f96c111ba6f9e53d61e2382, e7b04c1d338d388e9c24820314a39227f33e4dfa, fcca244bbe330dbc2e9b669fb51ca6291dfef08e, 00e60f5bb4554f9b116e80c78fa138bd707247fc, 2f9f2db8683771cc8e1ae6add24f4565a5454f04, ff36fe9577744f3639326566a487ea389dd00309, f257369bb25dac654892b9bcac8ce26e5f507ca2, d81ed2eba02140a012fb7598b1e7a8cf3f223200, 65883f2f137efc7eff2ea47bc0cee27975216d80, b6cf05934c09340159c6f84ccb426d0986b1c384, 20561e8031e7e5ca05debed7303783b30c6a03cd, 40e73d58b0f563404f121350e070e00c248015cc and 890785108109294fb51302f39e736abdea27eb21. Each has one parent, author and committer name daley40-lab, and the three trailers Role-Id: builder, Actor-Id: session:codex/3b-h3-r1 and Execution-Surface: codex in its message. At 65883f2f137efc7eff2ea47bc0cee27975216d80, docs/verification/phase-3b-h3-build-log.md has SHA-256 f9c38928268b4a0d2e4636d28079ea768ac71637169a3c34eb9e36f1de6bd9ff and docs/verification/phase-3b-h3-evidence.md has SHA-256 eb40b6a16906cadadb9ac5c43339b2bac0927ea06d05442281616f1ee213871c; at 998bf121e7b83aeca6ed9c84618ccc632760dc82 they have a6d0a542f535e971fb6d7d0dfd2dfd1f3a374faba96b6e7b2bed807137cece28 and 92c5506fc8a5630eab095591b9fbdc8ae931ce7fd29618c7a94c44fc201691bd. bun.lock has SHA-256 a4456b4e2133404912b477ccf0196e4cfa41aed132f117d5ef85d4a25ce99830 at each of af3099e187e8f87b9e751eade18f8641fd5ffd3c, 65883f2f137efc7eff2ea47bc0cee27975216d80 and 890785108109294fb51302f39e736abdea27eb21. packages/supervisor/src/build.ts has SHA-256 6008fbf34221558b40698831460c34dd516c1580ce7d9cacc49d298b3c7f7287 at 998bf121e7b83aeca6ed9c84618ccc632760dc82, and line 30 of test/phase3a/harness-separation.test.ts holds that value there.
   b. The comments (A10 to A13). gh api repos/MADVenturesLLC/madventures-tui/issues/262/comments lists exactly six comments: 7333000444 by the github-actions bot, created at 2026-12-02T02:35:52Z and updated at 2026-12-09T23:04:09Z; 7335707659 by decivantiq at 2026-12-02T05:13:20Z, whose first line begins TIER-2 REVIEW VERDICT: MADVenturesLLC/madventures-tui; 7498689011 by decivantiq at 2026-12-07T22:52:42Z, whose first line begins FOUNDER NOTE ON THE COPILOT REVIEW: MADVenturesLLC/madventures-tui; 7568636476 by decivantiq at 2026-12-09T22:56:59Z, whose first line begins TIER-2 REVIEW VERDICT: MADVenturesLLC/madventures-tui; 7570995135 by decivantiq at 2026-12-10T00:51:23Z, whose first line begins FOUNDER NOTE ON THE SECOND COPILOT REVIEW: MADVenturesLLC/madventures-tui; and 7571662141 by decivantiq at 2026-12-10T01:25:39Z, whose first line begins MERGE AUTHORIZATION: MADVenturesLLC/madventures-tui. For 7335707659 and 7568636476, quote each one's Reviewer id, Head reviewed, Verdict and Report SHA-256 lines, and confirm that each head, SHA-256, line count, byte count and saved path equals that of THE LOG ENTRY for the first and the second verdict. For 7498689011, 7570995135 and 7571662141, confirm that each body, with carriage returns removed and trailing newlines dropped, equals, with trailing newlines dropped, respectively transfer/pr262-copilot-note-2.md, at the latest commit of origin/claude/awesome-cray-vqrzbt that touches it, b212e4a6eba993a72a3b94ec523861efb6c2bff8, with SHA-256 0fc68b62b6558dbfe94248e590d1b267de74356b3c920ca551fde2ecf407e0c9; transfer/pr262-copilot-note-3.md, at 0b791a0755548bfc5cbb8935bd5d83440836216c, with SHA-256 a3c3bd247ae421a86589b9da7b6a3888d5e27e2079a2aa606bfbe235bcb22035; and transfer/pr262-merge-authorization.md, at 0b791a0755548bfc5cbb8935bd5d83440836216c, with SHA-256 947ab5ef6148dc96b8f964c130ea9659ba0f069d8ee4d385ef5c8b95104d97e3. Quote nothing else from any comment.
   c. Ready, Copilot and the merge (A13). gh api repos/MADVenturesLLC/madventures-tui/pulls/262/reviews shows exactly two reviews, each by a login that begins copilot-pull-request-reviewer, state COMMENTED: 6145199039 at commit 65883f2f137efc7eff2ea47bc0cee27975216d80, submitted at 2026-12-02T05:21:20Z, and 6270917298 at commit 890785108109294fb51302f39e736abdea27eb21, submitted at 2026-12-09T23:09:20Z. gh api repos/MADVenturesLLC/madventures-tui/pulls/262/comments lists exactly eight review comments: with pull_request_review_id 6145199039, 4765109171 and 4765109238 on apps/madbridge/src/tui/live/composition.ts and 4765109315 and 4765109352 on packages/supervisor/src/build.ts; and with pull_request_review_id 6270917298, 4865059830 on apps/madbridge/src/tui/live/composition.ts with start_line 54 and line 56, and, on packages/supervisor/src/build.ts, 4865059887 with start_line 590 and line 591, 4865059923 with line 601 and a null start_line, and 4865059966 with start_line 582 and line 591. gh api graphql on the review threads of pull request 262 shows exactly eight threads, each resolved. The timeline, read with gh api "repos/MADVenturesLLC/madventures-tui/issues/262/timeline?per_page=100" --paginate, has: a ready_for_review event by decivantiq at 2026-12-02T05:16:32Z, after comment 7335707659 and before the reviewed event of review 6145199039; two review_requested events, at 2026-12-02T05:16:33Z for the team owners and at 2026-12-02T05:16:34Z for Copilot; a copilot_work_started event at 2026-12-02T05:17:03Z; one convert_to_draft event by decivantiq at 2026-12-07T22:52:48Z, after comment 7498689011; a second ready_for_review event by decivantiq at 2026-12-09T23:04:57Z, after comment 7568636476 and before the reviewed event of review 6270917298; a review_requested event at 2026-12-09T23:04:58Z for Copilot; a copilot_work_started event at 2026-12-09T23:05:36Z; and one merged event at 2026-12-10T01:31:19Z; report the time of each.
   d. The runs (A10 and A13). gh api repos/MADVenturesLLC/madventures-tui/actions/runs/ID shows, for each of 48449089361, 48449086735 and 48449086478, status completed, conclusion success and head_sha 998bf121e7b83aeca6ed9c84618ccc632760dc82; report each one's name. It shows run 46795410203 with status completed, conclusion success and head_sha 65883f2f137efc7eff2ea47bc0cee27975216d80, and run 48059710976 with status completed, conclusion success and head_sha 890785108109294fb51302f39e736abdea27eb21; report each one's name. For each of 48059710716, 48427640880, 48427642088, 48427642108, 48427642355 and 48427642371, it shows name code-review, status completed, conclusion success, run_attempt 2 and head_sha 890785108109294fb51302f39e736abdea27eb21. gh api repos/MADVenturesLLC/madventures-tui/actions/jobs/ID shows: for 147454310538, run_id 48059710976, name Verify, conclusion success; for 147454310147, run_id 48059710976, name Verify (macOS), conclusion success; and for 147458142166, run_id 48059710716, run_attempt 1, name code-review, conclusion failure; each with head_sha 890785108109294fb51302f39e736abdea27eb21. Read no job log. gh api repos/MADVenturesLLC/madventures-tui/check-runs/148742197301 shows name code-review, conclusion success, completed at 2026-12-09T23:04:13Z, at head_sha 890785108109294fb51302f39e736abdea27eb21.
   e. The signed texts and records (A2 to A13, and Addendum 1 A1). For each of these, find the latest commit of origin/claude/awesome-cray-vqrzbt that touches it, and confirm the commit and the SHA-256 of the file at that commit, and for each of the eleven of A2, also its line count and byte count as A2 gives them: transfer/builder-prompt-h3-codex-macbook.md at 302ead5911de98d9819ff8350585d13ac257c3a2, 3b6589907775c8b8fb8d9b13281171450b77ed4db4d0e00a578e7885aa2fd43f; transfer/resume-h3-1-cleanup-wait.md at b52120a7d87262a3dfe694eda5dc7fc578f6af83, 285581fa4b594e79b3e8e54ed0b105d5bd62b63c46d7704038730d0422c29c2b; transfer/DEC-20261201-01-addendum-1-reinstall.md at b212e4a6eba993a72a3b94ec523861efb6c2bff8, with the SHA-256 of precondition 2; transfer/builder-prompt-h3-s2-codex-macbook.md at b212e4a6eba993a72a3b94ec523861efb6c2bff8, 1da054fef893e2974a4b16891231bf67c04cc19ba7bb44321126b24b92a2c59b; transfer/resume-h3-s2-1-unlogged-reads.md at 500a86d4bf00e28f60970fa5a27bd0d23b56b561, bfb421b7838de48e2725de28a360f2e891297b2f0bf2f15de688eabba7b2f5d1; transfer/resume-h3-s2-2-bunx-link.md at 66aeff39c1904118542f7018f0eb5cefd048de5c, 857a89840a269b225a36fef2ff882f1b05f0439eb1f546ee1e963b12aa21266f; transfer/review-prompt-h3-antigravity-r1.md at 1598ed29822f51f18b70afb6bed990dad9874644, 8c6fccbc0dd58a55097ac8ebb3189c7e9e3237dd760a911fb88c97f6517442c3; transfer/review-prompt-h3-antigravity-r2.md at 8db4cbdf71e160786dac30c6d9c075c372566a77, 5886a0c372e766721f8ef58d7101defdbacabab841b25608e9cfcebcbd13e967; transfer/pr262-copilot-note-2.md, transfer/pr262-copilot-note-3.md and transfer/pr262-merge-authorization.md at the commits and with the SHA-256 of item b; the four superseded texts of A2 at 6b2402666505b28cd8c471a83066aeb4ac1a4c89, transfer/resume-h3-2-copilot-corrections.md, 38b66055228bd5795166c22bfd68a28dd0842bf4d9960118aa0d89a27340f0ad, transfer/pr262-copilot-note.md, 1c5c33fdc0d94dfb2c04234aee249c5ff88b53f70b8f8ccdfee1299c5e95b543, transfer/h3-note-draft.sh, 263fd930e4b936cafd4f4424bce9edf9a1d4e117c2a1515188dad3be3effb199, and transfer/h3-resume2-add.sh, 868039478fa1045c824eae87326806dfc177aa74fbf018d18452b86bf76ba8bc; transfer/h3-env-rebuild.sh at b212e4a6eba993a72a3b94ec523861efb6c2bff8, 1c1b743795df32863fc61b9fff2dbf3e35defb742fc864e1d6e49668ef363a07; transfer/h3-s2-setup.sh at b212e4a6eba993a72a3b94ec523861efb6c2bff8, bb645a4be09882517cf8f1840989754242d291594d65b50a8b52ef865ff0719f; transfer/h3-note-draft-2.sh at b212e4a6eba993a72a3b94ec523861efb6c2bff8, a244aefc7d328e47ee6ab666a48d3bb7992c24caa275dc68c7ff757cc647cd13; transfer/h2-record-check.mjs at 730df3014bf31d2dc0770cb4d30a4a4a79e30afe, c1834dcc689e94cf57fb123a09a0600225d8e97b428c648f14276136e3dd383f; transfer/recovered/b4-count.mjs at 71899cc10652451495c0ac20f366e0b6e4533560, 2dcff5987b35e4a1e7c60e1b9229f32f7ebca58376ea0af0d39ba2b6ef647689; transfer/h3-deliver.sh at 0156a962501e3e8148eda1b883cd15bf7f8fc7a6, 5337284eb6bd1a589fd61988b4be2e025a6f9105f5656e727e358002e31771b8; transfer/h3-deliver-3.sh at 0a36aef7890b41f2ee2acdb4db367f6863929b98, 7ab75f0cc0bd8e2dc4ce22aa78a2274fb0178235b0890cdb235a0ffb683d43ff; transfer/h3-review-setup.sh at 1598ed29822f51f18b70afb6bed990dad9874644, f4d6272e91fe44b84efc2e40e2a076d2283fb86f783a4fe749778ed64de1b2e7; transfer/h3-review-setup-r2.sh at 8db4cbdf71e160786dac30c6d9c075c372566a77, 622b19ce7e58a837977798157eaafac25943d7f4b6f870c25740124a953e0d9b; transfer/h3-post-ready.sh at 16e5e7598f281f0f701509e58678a3034e7eaa06, 755ead934f5cdbe2e37a510fc761edf1db9e26c1d9ae64c4cb3585bfe6baecf1; transfer/h3-post-ready-r2.sh at 04ff0ba1f754608fa9cb378cfb7fcc311ec81c67, adf573fc80ffe4679ba72e1fb28b1f9345bb31922f18e5d603fd6f90a219b780; transfer/pr262-note-merge.sh at 0b791a0755548bfc5cbb8935bd5d83440836216c, 5b748de9d33cd77d1bc3942d21111d9305f50d5586f7f83d4ef83a7ab4bebe07; transfer/h3/delivery/h3-halt-1-report.md at 0011014318b09b33bb6c3d3cbcaf35ee7de6d3ce, 29fe3a207676fd4846779ddc8fe28630e425eeba16cb81cad350af688c5391eb; transfer/h3/delivery/h3-report.md at 99b81da9f27948c213d5e032d5a0a99572f11f2e, ff08c014c4b6735fde4315413c177a4e83592d9c890ce7562e75a73d473fe44d; transfer/h3/delivery/logs-index.txt at c647d1453c28888379e08cdf27ebdc0b73fb7b79, 72555b4450c07b7f99dad5024e86ae927d04a92a6e122dea0019470362d75d49; transfer/h3/delivery/evidence-SHA256.txt at 929f36d3141248253a652fe298e50e7dade21e54, ff933a4b63bf64e02c179fcd105a3255bb6324b824705dcad3a8f174b88144d3; transfer/h3/delivery/pr-title.txt at 08d0e28bf6318dea9d4b81ae34a4444b29cd15a2, 9be4d1dd2f9bb35f67c882abe356212331a9934f900819e52c9948bc5af84cdb; transfer/h3/delivery/pr-body.md at 8a590a6a6f0e24e310c44829cb3837a8192664bb, 71459c3987337d147dcd7eda9dd6a60ffb243e93695c88fdd052d78b118f1a43; transfer/h3/delivery-2/h3-report.md at 0b3a7731c6c2e44ce29d600764fab90383dbb94d, e0c43dfe634f00bc38f7678a3fe1ff7e81856d7d56b2292c6d8e2f624cf3913a; transfer/h3/delivery-2/logs-index.txt at 24506d48f92c009a21167d4b48e4812a4f5e00f4, c68e7527aa7cadd41be4d59843fc8807e16bf5417285b349c3f0e4ac20276f1f; transfer/h3/delivery-2/evidence-SHA256.txt at 93f2177c3d1117dbcdc33539421cd53330ca56b6, 8e672107afce276d40cfd0c2efa71021e8e7261c632b135afc034b0367a46d62; transfer/h3/delivery-2/pr-title.txt at cfb6ba84b1bbbc4e071d7a5aa104229ea7e49763, 18578a8f7574fb2e534a52863e7add0d486036f81bd29388f1962ea9275e9ea5; transfer/h3/delivery-2/pr-body.md at f07de951dbfc9747df09269c422ef4371881c3aa, 54aae7cb660c7739594386374a153f9d42ce78176ab08c573a70369b97441a62; transfer/h3/founder-delivery/record-check.txt at 267d0fdb9c1cf3917ad91c09a538272de84c4180, 8e712ba3deff3dcc7780ad1a652c02badef4fa0235784771a4387770c321bb86; transfer/h3/founder-delivery/breaks/break-record.txt at c6582de3783e65bf65bdec9b14b77d0b82bac10c, 529a2db121c33ed10c3b7302649fad2ff600f65029167e948274c2dcd52c631e; transfer/h3/founder-delivery/b30/b30-summary.txt at 8492f5def111783e8f639d70d6ac05482db3b018, d5d35888958e595523870dd1d3adb11daf55c09b3f83a9ff61790c0bf47ff274; transfer/h3/founder-delivery/b30/b30-macbook-MANIFEST.sha256 at 8322c9c21869a5ddf2b23aeae0b573e018c250e7, 9cc77de3c0f2409e4703ee8420868505075cf9e5ef8c091b357320454b2768c8; transfer/h3/founder-delivery/b30/b30-ubuntu-MANIFEST.sha256 at cd9a1ff42efd1e85d5b28b6a609912a122fee57d, 7989924cbd9abc4b98a47529ad312ad47c8d187055f47e339e303f54bfd5b47f; transfer/h3/founder-delivery-2/run-20261208T121948Z/record-check.txt at e0e984002a0e2d5f585a590c62b2837b8ceaffef, a4cffb48944eca63a9c52560bc76f36c27a35413f7d18e9e15ea9d3c05b54432; transfer/h3/founder-delivery-2/run-20261208T121948Z/breaks/break-record.txt at 915e2d7133114d1ce6bcd2672c22b2f2391f1e1c, 316671f18284fbe0ba174350bf01e9490d9702e86adbdcaf0289d360af442d2f; transfer/h3/founder-delivery-2/run-20261208T121948Z/breaks/MANIFEST.sha256 at 175a7996ae27232f043be53f6bbd447aee42f529, 3c7a977cef618fa7e7cd94cbc275048a88ff41d8f0d43b051ea0890bdf30a9f6; transfer/h3/founder-delivery-2/run-20261208T121948Z/b30/b30-summary.txt at 8370822afebaa46c243cf52ba5d28d500fa4e9a3, 8eda6caf98c52b72c8365b8c46e4c55a1f555c6ef636b80fea65d14b05dad588; transfer/h3/founder-delivery-2/run-20261208T121948Z/b30/b30-macbook-MANIFEST.sha256 at 57cbb60591528e82c5cad5c7d5e0165e5fa0f67d, f5bf918a0fb26bd32e7576b0c7b3f64ef73805fdc7e2e2fdefcbaed7377969f8; transfer/h3/founder-delivery-2/run-20261208T121948Z/b30/b30-ubuntu-MANIFEST.sha256 at e4c539de21886a9df48beaaedaadf58e69c6fe73, a0bd5469bcd7c841a6b57e610b0a243a65ecf8cef45b8474c8b0ffaa6e830f1d; transfer/h3/review/review-h3-r1.md at a16228aea20058cb53624e65127e8134ba78e4d6, 608a8259c7a1c0b0fe31fd96f57e8e585c83d003a7ab3895f0eb831a5e58a4ca; and transfer/h3/review/review-h3-r2.md at 906f37b619c4d76eacd11d4df0e900b871b287ed, 774b8dd221d3c55a999ee0c95708ae1bbb0dc977c50314286a5b0f0dbdc27631. Then confirm that the seven patches transfer/h3/founder-breaks/NAME.patch have, as the latest commit that touches each and at that commit, the SHA-256 that A7 item 2 gives it: 1a at 0156a962501e3e8148eda1b883cd15bf7f8fc7a6, ab919f7d55f48f9731eaea40bbc5e184534394579d3e37d2a2087e7c7aa86bbf; and 1b, 4.1, 4.2, 4.3, 4.4 and 4.5 at cb1f2cfde1465bd967a4005cda6d99ee5f41094a, adf8d47f6f35d07c3ca80f04ef939a9a83f6154bdf4bb89297ba886586c756fe, db1db46b4006bf664b179eb042e79a24f09ed37e175a1b8fdba25e436bd5e28a, 7607d31ee08b903e57ad4997843b63df02d4581a8ef25ac0ce11ac91c4405c1e, c066805a0330693cbf78827dad99adc24cebceebe3d7d5498f8644325c25806a, 9f38f0a5f426c14e62d06ee2069fa96d93d640da0001e4477984a03a753bbde2 and d68742e5639c1cfeb724d8be92671305dc54c315e9cf9a1bd867ad49e2e0d198; and that transfer/h3/founder-breaks-2/1a.patch and transfer/h3/founder-breaks-2/1b.patch have 0a36aef7890b41f2ee2acdb4db367f6863929b98 as that commit and, there, f4f239197258ed935554e21d6cdf5fe89a1a15a33b82c1083b563ea8879510ff and e0ac91a5502f20410d908d5929c5cf0f07c89f5b582cb8d609149e476e4d4732.
   f. Preflight (A14). With git rev-parse, at both af3099e187e8f87b9e751eade18f8641fd5ffd3c and 998bf121e7b83aeca6ed9c84618ccc632760dc82, test/phase3a/runtime-harness.ts is blob 8e63d73f723c3fa7eea2e300c3e378e107957b0b, packages/supervisor/src/preflight.ts is blob 2edb02c049dea7b65e5d546bdac35b0933eeb95b and packages/supervisor/test/preflight.test.ts is blob 67f95abdcf8fa75f8c296bc8cbf4fb5e378ce214.
   g. In this repository, at 998bf121e7b83aeca6ed9c84618ccc632760dc82, quote with line numbers: B19 (lines 145 to 147), item 3 of B20 (line 152), B31 (line 219) and B33 (line 223) of docs/decisions/DEC-20261201-01-m4-records-and-h3.md; item 4 of B4 (lines 100 to 105), C7 (lines 180 to 182) and item 2 of Part D (line 191) of docs/decisions/DEC-20261108-04-phase-3b-standing-commission.md; item 2 of B9 (line 54) and B12 (line 60) of docs/decisions/DEC-20261108-01-phase-3b-approval.md; B2 (lines 29 to 33) and B4 (line 37) of docs/decisions/DEC-20261112-02-model-record.md; B7 (line 90) of docs/decisions/DEC-20261112-01-h1-records-and-merge.md; B3 (line 32) of docs/decisions/DEC-20261015-05-phase-3a-process.md; and, for A15 of DEC-20261210-01, lines 44 to 78 of apps/madbridge/src/tui/live/composition.ts, lines 330 to 343, 465 and 562 to 626 of packages/supervisor/src/build.ts, lines 664, 751 to 763 and 789 to 797 of packages/broker/src/pty-host-supervisor.ts, lines 30 and 373 of test/phase3a/harness-separation.test.ts, line 59 of apps/madbridge/src/cli.ts, lines 1785, 2389, 2414 and 2579 of test/phase3a/architecture-phase3a.test.ts, lines 33 and 101 of apps/madbridge/test/cli-gate.test.ts, lines 155, 163, 170, 341 and 348 of apps/madbridge/test/cli.test.ts and lines 24 to 30 of test/phase3b/m4-findings.test.tsx. Confirm that apps/madbridge/src/commands/start.ts has SHA-256 768083737e6890a3335ada367577e191d0e330386f06a9ed1a63a19afc79fa49 and 28 lines, and that docs/verification/2026-08-12-bun-terminal-spike-imac.md, docs/verification/2026-08-12-bun-terminal-spike-macbook.md and docs/verification/2026-10-11-bun-terminal-spike-ubuntu.md have SHA-256 7d09d3dbd35f4a55ec74702c63a6258fca079c75bb4fa93b4c5e55c56e449e95, 7722932a9d158ef25293dbac89da3c3aa039a571be100fe938a682c149182916 and 670653fd50a6107f40503a9942d59b5574f83101d3a345708d97cbfa208b8e88. Confirm with grep -n -F that the message THE LOG ENTRY quotes, live host containment incomplete, stands once in packages/supervisor/src/build.ts, on line 567.
   The facts that rest on the Founder's MacBook or Ubuntu PC, which are the builder sessions, their identity reports, halts, logs, reports and session records of A3 and A5, the reinstall, the rebuild and the link of A4, the Founder's checks of A6, his breaks of A7, the pushes and the copies of A8, his runs of A9, the CI facts of A10 that this item does not name, the reviewers' reports and the Founder's checks of them of A11 and A12, the setting of the Founder's account and the rules on main of A13 item 4, the facts of A16 and A17, and the drafting assistant's account of A18, rest on the Founder's own checks and on reports to the Founder; read none of them beyond what this item names, and report them as not checked. Report every other fact of Part A of DEC-20261210-01, and every fact of Part A of Addendum 1, that this item does not name as not checked, and do not stop on it.

ALLOWED SCOPE
One commit, exactly three paths. Two are new, each byte for byte from its transfer blob and with the file name the AUTHORITY list gives:
  docs/decisions/DEC-20261201-01-addendum-1-reinstall.md
  docs/decisions/DEC-20261210-01-h3-records-and-m6.md
The third is docs/verification/phase-3a-correction-rounds.md, modified only by appending the entry of THE LOG ENTRY at its end. Before committing, git status --porcelain must list only those three paths. Do not change any other file.

THE LOG ENTRY
A pasted copy of this prompt can lose its line breaks and formatting, so take the text between the marker lines from this prompt's copy on the transfer branch, transfer/filing-prompt-dec-20261210-01-macbook.md at the latest commit of origin/claude/awesome-cray-vqrzbt that touches it, and report that commit. Append to the end of docs/verification/phase-3a-correction-rounds.md, after its present last line: exactly one blank line, then the text of THE LOG ENTRY without its marker lines, ending with exactly one newline. Change no other byte of the file. Then show git diff of that file and confirm that every changed line is an added line at its end. Report the entry's line count, byte count and SHA-256 as appended, without its leading blank line: it has 213 lines, 19,724 bytes and SHA-256 6f67bb770f909d042759eaa797e2608dbbae82436b9d2947ada063272ee56714. The file then has SHA-256 2c8a0fad50cf782a3b558f8c1209a9704eae3bc824e2781b078a4b9976b0d793, 2,667 lines and 237,336 bytes, and its new heading is on line 2455. The entry is ASCII only.
BEGIN LOG ENTRY
## H3 review verdicts PASS and PASS and H3 merged (rubric milestones 4, 5, 7 and 10, no round, count 0)

- **Recorded:** 2026-12-10, under `DEC-20261210-01` B1 to B10, B14 to B36 and C1, and `DEC-20261201-01`
  Addendum 1 B1, B2 and B10.
- **Plan milestone:** Phase 3B slice H3, the hardening slice before M6: the order of `session_closed`
  after the governed processes are gone, a legal `pty_terminate` refused, Findings 2 and 3 of M4's
  review as tests, and `DEC-20261112-01` B6 items 1 and 2 and `DEC-20261113-01` B9 items 2 to 5, offline
  (`DEC-20261201-01` B14 to B33). **Rubric milestones:** 4, 5, 7 and 10 (`DEC-20261108-01` B9 item 2, as
  `DEC-20261201-01` B20 item 3 adds H3), in H3's own count.
- **Heads reviewed:** `65883f2f137efc7eff2ea47bc0cee27975216d80`, then
  `890785108109294fb51302f39e736abdea27eb21`, on PR #262 (`build/3b-h3-r1`), fifteen commits built by
  `session:codex/3b-h3-r1` in two builder sessions from binding base
  `af3099e187e8f87b9e751eade18f8641fd5ffd3c`, the merge of PR #261, under `DEC-20261201-01` and its
  Addendum 1, SHA-256 `66388d9a15aa76343266bd9bd37cfb8105935f6a8982ed20863f3c7500804d0f`; the builder
  prompt with SHA-256 `3b6589907775c8b8fb8d9b13281171450b77ed4db4d0e00a578e7885aa2fd43f` and one resume
  message, SHA-256 `285581fa4b594e79b3e8e54ed0b105d5bd62b63c46d7704038730d0422c29c2b`; and the
  second-session prompt, SHA-256 `1da054fef893e2974a4b16891231bf67c04cc19ba7bb44321126b24b92a2c59b`, and
  two resume messages of the second session, SHA-256
  `bfb421b7838de48e2725de28a360f2e891297b2f0bf2f15de688eabba7b2f5d1` and
  `857a89840a269b225a36fef2ff882f1b05f0439eb1f546ee1e963b12aa21266f`.
- **The first session and its halt (`DEC-20261210-01` A3, B1 and B9 item 3):** eleven commits, from
  `19c35fb4b0d98184f00aba3423e066f78e8b72a9` to `65883f2f137efc7eff2ea47bc0cee27975216d80`. Its baseline
  ended with 2197 pass and 0 fail across 190 files. It halted after its full run at
  `f257369bb25dac654892b9bcac8ce26e5f507ca2`, with 2217 pass and 2 fail across 198 files: two tests of
  `test/phase3b/dispatch.test.ts` failed in their cleanup, through `closeOfflineBuild` of
  `test/phase3b/offline.ts`, a helper `DEC-20261201-01` B28 kept. The first resume message upheld the
  halt and, in its item 2a, amended `DEC-20261201-01` B28 for H3 so that `test/phase3b/offline.ts`
  changes in `closeOfflineBuild` alone, at its decision whether to close the session. After that
  correction its full run and its bare `bun test` at the head each ended with 2219 pass and 0 fail
  across 198 files.
- **The reinstall and Addendum 1 (`DEC-20261210-01` A4 and B2):** on 2026-12-03 the Founder erased his
  MacBook and installed macOS again. The first session's folder, with its logs, transcripts and session
  record, the folders of his delivery, his breaks, his run of `DEC-20261201-01` B30 on the MacBook and
  his first review, and the governed build, its launcher, its configuration and the Bun runtime were
  lost; the branch, the pull request and the copies on the transfer branch survive. Addendum 1, signed
  2026-12-04, rules the reinstall an event of the Founder's environment that adds no round (B1); keeps
  the first session's record through its index of logs, SHA-256
  `72555b4450c07b7f99dad5024e86ae927d04a92a6e122dea0019470362d75d49`, and its `evidence/SHA256.txt`,
  `ff933a4b63bf64e02c179fcd105a3255bb6324b824705dcad3a8f174b88144d3`, and has the act that records H3's
  merge state the lost logs and transcripts as a limitation of H3's record, which `DEC-20261210-01` B2
  does (B2); had `h3-env-rebuild.sh`, SHA-256
  `1c1b743795df32863fc61b9fff2dbf3e35defb742fc864e1d6e49668ef363a07`, make the governed build, its
  configuration, the launcher and the Bun runtime again (B5); and continued H3 in a second session with
  the same Actor-Id (B6). It is filed unchanged with `DEC-20261210-01` (Addendum 1 B10).
- **The second session and its two halts (`DEC-20261210-01` A4, A5, B1 and B9 item 5):** four commits on
  `65883f2f137efc7eff2ea47bc0cee27975216d80`: commit A, `b6cf05934c09340159c6f84ccb426d0986b1c384`,
  items 2a, 2b and 2f of the second-session prompt; commit B,
  `20561e8031e7e5ca05debed7303783b30c6a03cd`, item 2c; commit C,
  `40e73d58b0f563404f121350e070e00c248015cc`, the evidence packet alone; and the closing commit
  `890785108109294fb51302f39e736abdea27eb21`, the build log alone. It halted twice, as caused by the
  Founder's prompt and by his environment, not by the builder's work, and a resume message upheld each
  halt: before its identity report, because the prompt had it read three texts before its first command
  and also make its identity report before its first command, and the first resume message of the second
  session accepted those reads; and when `command -v bunx` found `/opt/homebrew/bin/bunx`, and the
  second resume message recorded the link `/Users/michaeldaley/.bun/bin/bunx` to `bun` that the Founder
  made on 2026-12-07 in a terminal that is not an agent session. It recorded `Darwin arm64`, macOS
  27.2.1, build 26B131, and Node.js v26.14.0. Its baseline at the first head ended with 2219 pass and 0
  fail across 198 files, and its one full run, at commit C, and its bare `bun test` at the head each
  with 2226 pass and 0 fail across 198 files.
- **The rulings of the second-session prompt (`DEC-20261210-01` B7 and B9 item 4):** items 2a and 2b
  corrected the live terminator and item 2c `closeActive`; item 2d answered comment 4765109238 with no
  change; item 2e named their paths. Item 2c amended, for H3 and for the path of a close already in
  flight alone, `DEC-20261201-01` B21 item 4 and B27 item 3, so that on that path the bound's timer is
  cleared when the phase is closed, or runs out at the bound, which `DEC-20261210-01` B7 records as the
  Founder's note on Copilot's first review, item 3, requires; B9 item 4 records that it amended ruling 1
  and R2 of the builder prompt for that path too. Item 2f excepted from R1 of the builder prompt, for
  the test of item 2b alone, stand-in host handles reporting a launched child process group of 0 or 1 or
  a child PID of 0. Its items 3, 4 and 6 set in place of the builder prompt the checks and the baseline
  at `65883f2f137efc7eff2ea47bc0cee27975216d80`, logs numbered from 488, commits A, B and C as
  corrections with one full run at commit C, and the pull request's title and body and the final report
  written again.
- **The declined breaks and the Founder's breaks (`DEC-20261210-01` A3 item 3, A5 item 4, A7, B1 and
  B4):** the first session made and restored thirteen breaks, 1c to 1g, 2a, 2b, 3a, 3b and 4.6a to 4.6d,
  and declined seven under `DEC-20261201-01` B15, without a halt: 1a, 1b and 4.1 to 4.5. The second
  session made and restored breaks 5a to 5f, made 1c to 1g again at the corrected `composition.ts`, and
  restated 1a and 1b for the corrected `build.ts`. The seven fell to the Founder. Version 1 of his
  delivery command stopped at break 1a, attempt 1, `BREAK_UNCLEAR`, before any push; version 2, after he
  signed attempt 2 of 1a, made the seven at `65883f2f137efc7eff2ea47bc0cee27975216d80`, and version 3
  made them again at `890785108109294fb51302f39e736abdea27eb21`, with 1a and 1b as restated, each in a
  disposable clone under Bun 1.4.2 from the patches of `transfer/h3/founder-breaks/` and
  `transfer/h3/founder-breaks-2/`, each checked against its SHA-256. Each was caught at its target line:
  1a in `test/phase3b/h3-founder-close.test.ts`, 1b in the four tests of
  `packages/supervisor/test/h3-termination.test.ts` it targets, 4.1 and 4.2 in merge gate items 13 and
  15 of `test/phase3a/architecture-phase3a.test.ts`, 4.3 and 4.4 in
  `packages/protocol/test/h3-capability-record.test.ts` and 4.5 in
  `packages/storage/test/h3-capability-store.test.ts`; each restored file passed. Break records SHA-256
  `529a2db121c33ed10c3b7302649fad2ff600f65029167e948274c2dcd52c631e` and
  `316671f18284fbe0ba174350bf01e9490d9702e86adbdcaf0289d360af442d2f`.
- **Reviewer:** `antigravity`, a fresh Gemini session in Antigravity on the Founder's MacBook, for each
  verdict; each report records the harness as Antigravity and the model as Gemini 4 Hydrogen (Medium),
  as the harness showed them. Review prompts SHA-256
  `8c6fccbc0dd58a55097ac8ebb3189c7e9e3237dd760a911fb88c97f6517442c3` and
  `5886a0c372e766721f8ef58d7101defdbacabab841b25608e9cfcebcbd13e967`.
- **First verdict text SHA-256:** `608a8259c7a1c0b0fe31fd96f57e8e585c83d003a7ab3895f0eb831a5e58a4ca`,
  24,755 bytes, 162 lines, saved at `/Users/michaeldaley/builds/review-h3-r1.md`, at the first head,
  posted on PR #262 in one part as comment 7335707659 by `decivantiq`.
- **First result:** PASS, items 1 to 18, no SUBSTANTIVE finding, and three findings the reviewer
  classifies ADVISORY, each a change to the code at that head that the tests H3 adds do not catch: the
  kill of the group in the drain of the live terminator when the host was bypassed removed (Finding 1);
  the rethrow of a rejected `adapter.disconnect()` in `closeActive` removed (2); and extra text appended
  to the control word of `apps/madbridge/src/tui/panes/GovernancePane.tsx` line 56, which the assertion
  `toContain` of `apps/madbridge/test/h3-governance.test.tsx` allows (3). Its own run of bare `bun test`
  ended with 2213 pass and 6 fail, in two files of `apps/madv-agent` that H3 does not change, where a
  proxy of its session answered requests to `127.0.0.1` (`DEC-20261210-01` A11). **Counted:** no round.
- **Second verdict text SHA-256:** `774b8dd221d3c55a999ee0c95708ae1bbb0dc977c50314286a5b0f0dbdc27631`,
  28,717 bytes, 190 lines, saved at `/Users/michaeldaley/builds/review-h3-r2.md`, at the head, posted on
  PR #262 in one part as comment 7568636476 by `decivantiq`.
- **Second result:** PASS, items 1 to 22, no SUBSTANTIVE finding, and three findings it lists under the
  label ADVISORY: Finding 2 of the first report at the corrected code (Finding 1); the refusal of
  `pty_terminate` bypassed in the paused phase, `packages/broker/src/in-process-client.ts` lines 385 and
  386 (2); and the catch around the second call of `escalateWedgedHost`, after the outer bound, removed,
  `packages/supervisor/src/build.ts` lines 614 to 617 (3). Its own run of bare `bun test` ended with
  2220 pass and 6 fail, in the same two files and for the same cause. The Founder's check passed with
  two exceptions he accepted on 2026-12-09, which change neither the verdict nor what the report checks
  and which the note posted with it states: its section 7 gives for `logs/12-e3-e4-summary.log` only 57
  of the 64 characters of its SHA-256,
  `e81cd5e7b11f21e650397f7215e249665508f47700483098227f7932adef70a9`, with its characters 34 to 40
  missing; and its section 3 classifies its findings by the group labels above them, not on each finding
  (`DEC-20261210-01` A12 and B5). The first verdict does not cover the corrected head; the second does.
  The Founder rules the failures of each reviewer's own run of bare `bun test` failures of its
  environment, neither findings nor a gate of `DEC-20261201-01` B30 (`DEC-20261210-01` B5). **Counted:**
  no round.
- **The findings (`DEC-20261210-01` B6):** each ADVISORY, a limit of the tests H3 adds, not a defect of
  the code. Finding 1 of the first report and Finding 3 of the second, of the live terminator, and
  Finding 2 of the first report, which is Finding 1 of the second, of `closeActive`, are carried to M6
  as tests; Finding 2 of the second report is carried to M6 as a test, with no change of
  `packages/broker/src/in-process-client.ts`; and Finding 3 of the first report is recorded and carried
  nowhere.
- **Checks at the heads:** in run 46795410203 at the first head, Verify passed with 2219 pass, 0 fail,
  across 198 files, and Verify (macOS) passed both suites, each with the same count. In run 48059710976
  at the head, Verify passed with 2226 pass, 0 fail, across 198 files, and Verify (macOS) passed both
  suites, each with the same count; tui-chaos on both hosts, attribution-shape, CodeQL and every Analyze
  job succeeded, and fork-pr-notice was skipped. The first attempt of the code-review run 48059710716
  failed because the four threads of Copilot's first review were unresolved; its second attempt
  succeeded. The Founder's runs of `DEC-20261201-01` B30 passed at each head from fresh clones, in a
  terminal that is not an agent session, on the MacBook under Bun 1.4.2 and on the Ubuntu PC under the
  custodied Bun 1.4.1, the second over ssh from the MacBook, none skipped: 2219 pass, 0 fail, across 198
  files on each at the first head, and 2226 pass, 0 fail, across 198 files on each at the head
  (`DEC-20261210-01` A9, A10 and B4).
- **Merged:** PR #262 was opened as a draft by the Founder's delivery command on 2026-12-02 and marked
  ready at the first head that day, after the first PASS was posted. Copilot's review 6145199039 at that
  head opened four threads, on `apps/madbridge/src/tui/live/composition.ts` and
  `packages/supervisor/src/build.ts`. The Founder's note on it, comment 7498689011, SHA-256
  `0fc68b62b6558dbfe94248e590d1b267de74356b3c920ca551fde2ecf407e0c9`, answered three by the corrections
  of the second-session prompt and one with no change, and his command returned the pull request to
  draft on 2026-12-07. His delivery command, version 3, pushed the corrected head as a fast-forward.
  After the second PASS was posted, his command resolved the four threads with no reply, re-ran the
  code-review run and marked the pull request ready at the head on 2026-12-09; GitHub then requested
  Copilot's review under a setting of the Founder's account, not by his command and not by a rule of the
  repository, which he turned off that day (`DEC-20261210-01` B7). Copilot's review 6270917298 opened
  four threads: comment 4865059830, rated high, on `composition.ts` lines 54 to 56, and comments
  4865059887, rated high, 4865059923, rated high, and 4865059966, rated medium, on `build.ts`. The
  Founder's note on it, comment 7570995135, SHA-256
  `a3c3bd247ae421a86589b9da7b6a3888d5e27e2079a2aa606bfbe235bcb22035`, found comments 4865059830,
  4865059887 and 4865059966 right and carried each to `DEC-20261210-01`, and answered 4865059923 with no
  change; his command resolved the four threads with no reply and re-ran the five held code-review runs,
  each to success. Neither Copilot review is a countable verdict, and neither adds a round
  (`DEC-20261210-01` B7). Under the Founder's merge authorization in comment 7571662141, SHA-256
  `947ab5ef6148dc96b8f964c130ea9659ba0f069d8ee4d385ef5c8b95104d97e3`, it merged on 2026-12-10 at
  `998bf121e7b83aeca6ed9c84618ccc632760dc82`, with parents `af3099e187e8f87b9e751eade18f8641fd5ffd3c`
  and `890785108109294fb51302f39e736abdea27eb21`, changing exactly 32 paths, 24 added and 8 modified.
  Every run on the merge commit succeeded (`DEC-20261210-01` A8 and A13).
- **Harness (`DEC-20261210-01` B3):** two builder sessions under Codex 0.167.0, the governed build of
  `DEC-20261108-03` Addendum 11, the second as Addendum 1 B5 made it again, whose configuration sets
  neither a model nor an effort. All six turns of the first session's record name the model
  `gpt-6.2-astra` and the effort `xhigh`; all three turns of the second session's record name the model
  `gpt-6.2-sol` and record no effort. The harness showed the model as OpenAI GPT-6 in both sessions and
  showed neither its exact identifier nor the effort, which each builder reported as not shown. Under
  `DEC-20261112-02` B4 no act fixes a builder session's effort, and the effort the second record does
  not name is recorded and is neither a stop nor a deviation. The Founder rules that no act fixes a
  builder session's model either, and that the change of model between H3's two sessions is neither a
  stop nor a deviation.
- **H3's count (`DEC-20261210-01` B8):** H3's count under rubric milestones 4, 5, 7 and 10 closes at
  **0**: each of its two verdicts is PASS with no SUBSTANTIVE finding. The corrections of the
  second-session prompt answer Copilot's review, which is not a countable verdict, and add no round. The
  three halts, the resume messages, the second-session prompt, the reinstall and the rebuild, the
  corrections of the builders' own work, the stops of the Founder's commands and Copilot's two reviews
  add no round.
- **The rulings of H3's texts, recorded (`DEC-20261210-01` B9 and B10):** ruling 1 of the builder
  prompt: `DEC-20261201-01` B21 item 4 authorizes one bound, and no other timer, under
  `apps/madbridge/src/tui/`, despite `DEC-20261129-01` A13 item 6; `closeActive` waits with
  `scheduler.wait` of `node:timers/promises` under an `AbortSignal` it aborts as soon as `facts()`
  settles, or, on the path of a close already in flight, as soon as the phase is closed; and the build
  log and the evidence packet state that `composition.ts` holds this one timer. Ruling 2: for the test
  of `DEC-20261201-01` B27 item 4 alone, a stand-in of the module `packages/supervisor/src/index` made
  with `mock.module` of `bun:test` in a child process, which changes no production file and adds no
  test-only seam. These rulings, the amendment of the first resume message, item 2a, the rulings of the
  second-session prompt, items 2a to 2g, and the two resume messages of the second session with the link
  of the second, which under Addendum 1 B5 item 4 is part of the Bun runtime, are each made for H3
  alone, widen nothing H3 was commissioned to do and bind no later slice, except as B10 and B16 say.
  `DEC-20261201-01` B7 bound H3's evidence packet; each review checked its excerpts against their
  transcripts and passed the item; it binds M6's packet (B10).
- **The three comments M6 takes:** comments 4865059830, 4865059887 and 4865059966 of Copilot's second
  review, on `closeActive` waiting for every host's fact stream, a failed fact stream recorded as an
  error, and the close of the drain's iteration requested at the bound, become the first three changes
  of M6, and comment 4865059923 stands answered with no change (`DEC-20261210-01` B21 to B23 and B34).
- **`DEC-20261108-04` B4 item 4 confirmed (`DEC-20261210-01` A14 and B15):** for M6's base,
  `998bf121e7b83aeca6ed9c84618ccc632760dc82`, where `test/phase3a/runtime-harness.ts`,
  `packages/supervisor/src/preflight.ts` and `packages/supervisor/test/preflight.test.ts` are the git
  blobs `DEC-20261201-01` A11 records at M4's merge, which H3 did not change. Items 2 and 3 of that B4
  stay met under `DEC-20261119-02` B7 and `DEC-20261123-01` B8.
- **M6 commissioned (`DEC-20261210-01` B14 to B36):** `DEC-20261210-01` is M6's act of record under
  `DEC-20261108-04` B4 item 4 and C7, as `DEC-20261201-01` B19 item 2 makes it. M6, the certification
  candidate, is built on `build/3b-m6-r1` from binding base `998bf121e7b83aeca6ed9c84618ccc632760dc82`,
  the merge of H3, by `session:codex/3b-m6-r1`, with reviewer `antigravity`. Its deliverable is the
  three changes of B21 to B23, each with its tests and breaks; the four findings of B6, as tests (B24);
  and then the candidate commit of plan section 3 M6, which replaces the `start` placeholder with the
  certified composition and changes the tests that assert the Phase 3A gate, M4's test of
  `DEC-20261201-01` B33 among them (B25), in the order of commits of B26, which amends plan section 3
  M6. Under `DEC-20261108-04` C7 the pull request stays a draft and is not merged in M6, and M7 does not
  start on `DEC-20261210-01`. M6's builder session starts only after the pull request that files
  `DEC-20261210-01` merges (B15 item 1). Its verdicts count under rubric milestone 9, in M6's own count,
  which starts at zero (B20 item 3).
END LOG ENTRY

ATTRIBUTION-SHAPED LINES
The pull request body becomes the merge commit message on main, where the attribution check reads every line. In the commit message and in the pull request body, no line other than the three trailers in the final paragraph, and the Co-Authored-By line, may begin with Role-Id:, Role-Id-Secondary:, Actor-Id: or Execution-Surface:. That includes a wrapped line in your prose, such as one quoting a signature or the trailers of H3's commits. Check both texts with grep -nE '^(Role-Id|Role-Id-Secondary|Actor-Id|Execution-Surface):' and confirm that the only matches are the three trailers. Rewrap any other match before you commit or create the pull request.

COMMIT AND PULL REQUEST
- Commit subject: docs: file DEC-20261210-01 and Addendum 1 of DEC-20261201-01, and enter H3. The body says that the Founder signed DEC-20261210-01 on 2026-12-10 and Addendum 1 of DEC-20261201-01 on 2026-12-04; that the act records the merge of Phase 3B slice H3, pull request 262, at 998bf121e7b83aeca6ed9c84618ccc632760dc82, records H3's two builder sessions and the reinstall of the Founder's MacBook, confirms item 4 of B4 of DEC-20261108-04 for M6 and commissions Phase 3B slice M6, the certification candidate; that under its C2 this one pull request files the act and Addendum 1 unchanged and appends the entry of its C1 to the correction-round log; that under its B15 item 1 M6's binding base is 998bf121e7b83aeca6ed9c84618ccc632760dc82 and M6's builder session starts only after this pull request merges; that the texts come from the transfer commits you reported; that neither authorizes a live call; and that the change is docs only. Then the Co-Authored-By line your tooling adds and the three trailers.
- Run the CONTRIBUTING.md secret scan over the staged diff before you commit, and classify each hit as CONTRIBUTING.md says. The texts hold many SHA-256 values and git SHAs; a hit that is an actual credential value is a stop.
- cmp each of the two new files against its transfer blob, and report that the bytes match and that each committed git blob ID equals its transfer blob ID. Report the SHA-256, line count and byte count of the committed log file, which must equal those THE LOG ENTRY gives.
- Push the branch with git push -u origin docs/dec-20261210-01-filing over the https remote. Do not force-push. If the push is refused for any reason, do not retry or work around it: stop, report the commit SHA and the error text, and save the prepared PR title and body to files under /tmp.
- Open a draft pull request against main. Read the body of pull request 261 with gh api repos/MADVenturesLLC/madventures-tui/pulls/261 --jq .body and mirror its structure: what and why, the paths changed, the hashes, the preconditions with results, the verification you ran, not-run items, deviations, not done, then the three trailers as the final paragraph. Say in it that docs/decisions/ is a governance path, so the pull request merges only on a Founder act naming its exact head, and that under B15 item 1 and C2 of DEC-20261210-01 M6's builder session starts only after it merges. Create it with gh api repos/MADVenturesLLC/madventures-tui/pulls -f title=... -F body=@file -f head=docs/dec-20261210-01-filing -f base=main -F draft=true, not gh pr create. Before you create it, check that the body has zero bare three-hyphen lines and zero square brackets anywhere, including the line that names Claude Code: write that line as plain text without a link, and do not write the login of the Copilot reviewer or of the github-actions bot in the body, each of which ends in a bracketed suffix; describe each as Copilot's reviewer account and the github-actions bot.
- Run .github/scripts/attribution-shape-check.sh in pr mode on the branch and in prbody mode on the body, and report both results. If you edit the body after a prbody check, run the check again on the edited body and report both runs.
- Report the checks that have started on the pull request, each with its name and status, once, after you create it. Do not wait for them to complete.
- A check named Cursor Security Agent, from the GitHub app cursor, may start on the pull request. Under DEC-20261112-01 B7 it is not a check, review or gate. Report its name, status and conclusion, and do nothing about it.
- The PR stays a draft. Do not mark it ready, do not merge, do not re-run any job, do not request any review, do not touch any other pull request or repository, do not resolve threads, do not change any repository setting, do not post any authorization, and post no comment of your own, on this PR or any other.

STOP CONDITIONS
Return FOUNDER_DECISION_REQUIRED and do not improvise when any of these occurs. State what passed, what failed, what is unchanged, and the single next decision.
- Your working directory is not the named clone, gh is not daley40-lab, the git identity differs, or the origin remote is not https.
- A hash, line count or byte count differs, or a transfer commit or blob is missing or is not the latest commit touching its path.
- main has moved outside precondition 1, or a file name or identifier of precondition 4 is already used under docs/ other than as that precondition allows.
- Any fact in precondition 5 is false.
- The log file would change anywhere but its end, or any path other than the three of ALLOWED SCOPE would change.
- An attribution-shaped line outside the final trailers cannot be rewrapped, or the secret scan finds a credential value.
- The branch exists on origin, the push is refused, or gh returns 401.

FINAL REPORT (in this order)
1. Your working directory, the host from uname -s, which must be Darwin, the gh login, the git identity, the origin remote's scheme, and the preconditions, each result with full SHAs, hashes, line and byte counts, and every quoted line.
2. The commit: full 40-character SHA, the three paths, the diff stat, the two cmp and blob-ID results, and the git diff of the log file with the appended entry's line count, byte count and SHA-256 and the file's SHA-256, line count and byte count.
3. The attribution-shaped-line check on the commit message and on the body, with every match.
4. The secret-scan hits and their classification.
5. attribution-shape-check results in pr and prbody modes.
6. The PR number, its head SHA and state, the checks that have started, the count of square brackets in the body, and the body's SHA-256 as printed by gh api repos/MADVenturesLLC/madventures-tui/pulls/N --jq .body | shasum -a 256.
7. Deviations from this prompt, or the word none.
8. The single next decision for the Founder: marking the PR ready with the guarded command of DEC-20261015-05 B4, before the act naming its exact head that lets it merge.
