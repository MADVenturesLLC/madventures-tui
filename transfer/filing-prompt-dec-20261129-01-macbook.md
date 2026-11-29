STEP: file DEC-20261129-01, and enter M3's verdict and merge in the correction-round log. Paste this as the first message of a new Claude Code session started on the Founder's MacBook by the Founder's launch command, which loads the agent identity and opens the session inside the fresh clone /Users/michaeldaley/madventures-tui-dec-20261129-01-filing, detached at the origin/main commit the Founder's clone command recorded.

You are the filing session for one Founder act, in MADVenturesLLC/madventures-tui. You work in a Claude Code session on the Founder's MacBook. This is a docs-only change. Land it as one commit on a branch named docs/dec-20261129-01-filing and open one draft pull request. You build no slice, and you change nothing in any other repository. This is a fresh session: do not look for, read or resume any earlier session, transcript or memory.

FIRST: YOUR WORKING DIRECTORY AND IDENTITY
Run pwd. It must be /Users/michaeldaley/madventures-tui-dec-20261129-01-filing. Then run gh api user --jq .login. It must print daley40-lab. Then run git config user.name and git config user.email; they must print daley40-lab and 293512385+daley40-lab@users.noreply.github.com. Then run git remote get-url origin; it must be an https URL, not an SSH one. If any differs, stop now and report FOUNDER_DECISION_REQUIRED without doing anything else. Do not inspect how gh obtains its credential: read no wrapper script, credential file or environment file, list no environment variables, and never print a token or any part of one. Do not run gh auth status. On any 401, stop and report. Never use env -u GH_TOKEN or the keyring. Run no process-listing command. Use no MCP server and start no other agent. Read nothing outside your own clone other than what this prompt names, fetch no web page, and run no test.

ASSIGNED ROLE AND ATTRIBUTION
Role-Id: builder
Actor-Id: session:claude-code/tui-dec-20261129-01-filing
Execution-Surface: claude-code
Use exactly these three trailers as the final paragraph of your commit message and of the pull request body, after any Co-Authored-By line, with a blank line before them and no bare three-hyphen line anywhere in either.

WHY
The Founder signed FOUNDER-ACT-20261129-M3-RECORDS-AND-M4 (DEC-20261129-01) on 2026-11-29. It is the act that records the merge of Phase 3B slice M3, pull request 258, under B22 of DEC-20261127-01. It enters M3's Tier-2 verdict, PASS, and its merge in the correction-round log under rubric milestones 5 and 7 with no correction round, rules on the nine findings of the review and on the point of the Founder's note on Copilot's review, rules on the fixture's execution id, joins slices M4 and M5 into one slice, M4, sets standing rulings and one delivery command for M4, amends the Hermes rule of DEC-20261102-02 B5 item 2, confirms item 4 of B4 of DEC-20261108-04 for M4, and commissions Phase 3B slice M4. B28 of DEC-20261129-01 has one docs-only pull request, made by a Claude Code filing session under a filing prompt the Founder signs, do two things and change nothing else: add the act as docs/decisions/DEC-20261129-01-m3-records-and-m4.md, unchanged; and append the entry of its C1 to the correction-round log. Under its B16 the merge commit of this pull request is M4's binding base, and M4's builder session starts only after it. The act authorizes no live call, and this pull request starts no slice.

AUTHORITY
Read AGENTS.md first, including its merge bullet as DEC-20261031-01 amended it, and B8 of docs/decisions/DEC-20261102-02-hardening-builds.md, which lets a filing session the Founder names push its branch and open its draft pull request as daley40-lab. This host is macOS: use shasum -a 256. Name every commit by its full 40-character SHA and every artifact by its full 64-character SHA-256. After git fetch origin claude/awesome-cray-vqrzbt, read the text from the latest commit of origin/claude/awesome-cray-vqrzbt that touches it, found with git log -1 --format=%H origin/claude/awesome-cray-vqrzbt -- PATH, and report that commit. The latest commit must be the transfer commit named here; if it differs, stop. Its path is transfer/ followed by the file name:
- DEC-20261129-01: DEC-20261129-01-m3-records-and-m4.md, at transfer commit e82a5266fa487638440709f33fa4d4819c7d7640
Read it in full before you write anything, and read docs/decisions/DEC-20261127-01-m2-records-and-m3.md. Install nothing and run no test: this change touches no code.

PRECONDITIONS (verify each, and report each result)
1. git fetch origin main. Report its SHA. It must be afa547eba09f7bef7186a4c1b50eb31051520504, the merge of pull request 258, exactly: under B8 and B16 of DEC-20261129-01 this pull request's merge commit is M4's binding base and may differ from that commit only under docs/decisions/ and docs/verification/. If origin/main is any other commit, report every path changed since afa547eba09f7bef7186a4c1b50eb31051520504 and stop. HEAD equals origin/main and the working tree is clean. The branch docs/dec-20261129-01-filing must not exist on origin.
2. The text has this SHA-256, line count and byte count; if any value differs, stop:
   DEC-20261129-01: c5da9b23faed303ae523e7d8e5ddd9132476c9d2488f359bc6a33247fa68f8c4, 224 lines, 71,168 bytes.
   Confirm that B28 of DEC-20261129-01 gives the act's file name as above, and that its C1 lists what THE LOG ENTRY holds; quote both.
3. Check the text with grep, not by eye, and report each count: Status ISSUED; the signature (Michael Daley, a Date, and the founder Actor-Id line); zero bare three-hyphen lines; zero lines ending in a space; zero runs of two or more underscores; zero tabs and zero carriage returns; none of the strings FOUNDER CHOICE, FOUNDER CONFIRM, PENDING in capitals, or "to be completed"; the word DRAFT nowhere in capitals; and zero square brackets. DEC-20261129-01 holds the lowercase string pending eleven times, on lines 34, 89, 90, 158, 159, 160, 165, 179 and 180, twice on each of lines 89 and 158, as the word pending and inside the identifiers pendingApprovals and approval_not_pending, which is allowed; it holds no fenced block. It holds one em dash (U+2014), before the name in its signature on line 220, and 81 section signs (U+00A7). It holds no other character outside ASCII. Keep each character outside ASCII as that one character.
4. On origin/main the path docs/decisions/DEC-20261129-01-m3-records-and-m4.md does not exist, and under docs/ neither of the strings DEC-20261129-01 and FOUNDER-ACT-20261129 appears. Any use is a stop. docs/verification/phase-3a-correction-rounds.md on origin/main has SHA-256 51bced873694675164883d264b831444658c5233fa8ba88c483eba3c4b102fa9, 2,207 lines and 195,073 bytes, ends with exactly one newline, and contains none of the strings M3 review verdict, DEC-20261129-01 and PR #258. Its last heading, which you quote with its line number, 2139, is ## M2 review verdict PASS and M2 merged (rubric milestone 7, no round, count 0).
5. Check the facts Part A of DEC-20261129-01 cites, and stop if any is false. Read-only, with git and gh api, in this repository only. Run every git command of this item with GIT_CONFIG_GLOBAL=/dev/null and GIT_CONFIG_NOSYSTEM=1 set for that command.
   a. The merge (A3 and A10). gh api repos/MADVenturesLLC/madventures-tui/pulls/258 shows: created by decivantiq at 2026-11-28T13:47:46Z; merged at 2026-11-29T14:46:29Z by decivantiq; head ref build/3b-m3-r1 at 47c1ffb6b71292dc86284781964af190bfc795fc; base sha a7ceccbe96950b63646edc1dc6cc8590c957bf28; 15 commits and 50 changed files. git cat-file -p afa547eba09f7bef7186a4c1b50eb31051520504 shows the tree 14b94676f1866f1f40230fc9aa05872eee8b9412 and the parents a7ceccbe96950b63646edc1dc6cc8590c957bf28 and, second, 47c1ffb6b71292dc86284781964af190bfc795fc, and 47c1ffb6b71292dc86284781964af190bfc795fc has the same tree. git diff --name-status a7ceccbe96950b63646edc1dc6cc8590c957bf28 afa547eba09f7bef7186a4c1b50eb31051520504 lists 50 paths, 25 added and 25 modified. git rev-list --reverse a7ceccbe96950b63646edc1dc6cc8590c957bf28..47c1ffb6b71292dc86284781964af190bfc795fc lists exactly fifteen commits, in this order: 66ebd2081cbba90a31a116960984154780d020da, 8a95854cda8ffc21ea35aac56a2c9e4b95a789bc, ee21c4439c59f83686fd9bdb11217d2798accfa8, 790eba2b5a3ea1beb37aa07311165c0fa9b8109f, 4f44a80bf323b36c80a83c194591e2a9838e0fa0, 0ca50afec2867a337cfb37bd476c09ae8e6604b8, fcbadbe14340a5a24908fae920fce4ab8ccb3b0c, 9a6ed3f38329543e3f9e00e575139efceb773ef6, ed8685a7f1a7cc4e5e0ea22020eb8c1907c62f1e, a78e2d589a7d1740da86177af277472b98e9be1e, 67dce10bb771092743664dbdafa873e38748b5d4, e4dc4042a8b6f58c167ba5311eef6c41bb1225c9, 42852df9bb10b0fe59e42c46c7432f8f7356d4cb, 5cd9c7277c3e73fe53da4d7a5618b325e7a562db and 47c1ffb6b71292dc86284781964af190bfc795fc. Each has one parent, author and committer name daley40-lab, and the three trailers Role-Id: builder, Actor-Id: session:codex/3b-m3-r1 and Execution-Surface: codex in its message. At afa547eba09f7bef7186a4c1b50eb31051520504, docs/verification/phase-3b-m3-build-log.md has SHA-256 5ec6ecb6ce20312da032c5ce7a1f7f565bacb30643ee3ebf8f1668501050e5cb and docs/verification/phase-3b-m3-evidence.md has SHA-256 6bdc7fa2a766a2f6788cccbc092cfdfcd8fda359c7a114fc4af4c5799020e91b. git show --stat of e4dc4042a8b6f58c167ba5311eef6c41bb1225c9 shows test/phase3b/unbridged-stand-in.ts alone, and that of 5cd9c7277c3e73fe53da4d7a5618b325e7a562db shows test/phase3b/malformed-observation.ts alone. packages/supervisor/src/build.ts has SHA-256 0b329d97e88a13bd58902fe7dd1afe971d52c61bbf310862230465fd1fdd3553 at a7ceccbe96950b63646edc1dc6cc8590c957bf28, 1c1a766135f45c7bd1c07799f532fefd6ffdd2fadbe2c587821b233b45aa78bc at 8a95854cda8ffc21ea35aac56a2c9e4b95a789bc, and f728e1e37b0e9907f21875b2396eb2e1025718295d9bcfed7b61216ba1271854 at 790eba2b5a3ea1beb37aa07311165c0fa9b8109f and at 47c1ffb6b71292dc86284781964af190bfc795fc; line 30 of test/phase3a/harness-separation.test.ts holds each in turn at the same commits; and git diff --stat a7ceccbe96950b63646edc1dc6cc8590c957bf28 afa547eba09f7bef7186a4c1b50eb31051520504 -- test/phase3a/harness-separation.test.ts shows one insertion and one deletion.
   b. The comments (A9 and A10). gh api repos/MADVenturesLLC/madventures-tui/issues/258/comments lists exactly five comments: 7240242486 by the github-actions bot at 2026-11-28T13:52:09Z; 7251526069 by decivantiq at 2026-11-29T05:54:06Z, whose first line begins TIER-2 REVIEW VERDICT: MADVenturesLLC/madventures-tui; 7251526364 by decivantiq at 2026-11-29T05:54:07Z, whose first line begins TIER-2 REVIEW VERDICT, CONTINUED: MADVenturesLLC/madventures-tui; 7257309335 by decivantiq at 2026-11-29T14:26:49Z, whose first line begins FOUNDER NOTE ON THE COPILOT REVIEW: MADVenturesLLC/madventures-tui; and 7257563398 by decivantiq at 2026-11-29T14:46:19Z, whose first line begins MERGE AUTHORIZATION: MADVenturesLLC/madventures-tui. For 7251526069, quote its Reviewer id, Head reviewed, Verdict and Report SHA-256 lines, and confirm that the head, SHA-256, line count, byte count and saved path equal those of THE LOG ENTRY; for 7251526364, quote its Head reviewed line and confirm that its Report SHA-256 line names the same SHA-256. For 7257309335 and 7257563398, confirm that each body, with carriage returns removed and trailing newlines dropped, equals, with trailing newlines dropped, respectively transfer/pr258-copilot-note.md and transfer/pr258-merge-authorization.md at the latest commit of origin/claude/awesome-cray-vqrzbt that touches each, e3dd8709e63d76eb1d01e572ae221e8077fe7968 for both, with SHA-256 ae8b619d912af4ace6619e3e7f911cd8dcf48183b6af7708bf7fa5a9cd9eb0bf and cd749064be1456c2544a159194b1880c1761506adba39cab22c6edab01f8b44f. Quote nothing else from any comment.
   c. Ready, Copilot and the merge (A10). gh api repos/MADVenturesLLC/madventures-tui/pulls/258/reviews shows exactly one review, 6101673991, by a login that begins copilot-pull-request-reviewer, state COMMENTED, at commit 47c1ffb6b71292dc86284781964af190bfc795fc, submitted at 2026-11-29T05:58:08Z. gh api repos/MADVenturesLLC/madventures-tui/pulls/258/comments lists exactly three review comments, each with pull_request_review_id 6101673991: 4730261612 on apps/madbridge/src/tui/App.tsx with start_line 123 and line 125; 4730261628 on apps/madbridge/src/tui/live/retention.ts with start_line 57 and line 59; and 4730261638 on apps/madbridge/src/tui/main.tsx with line 42 and a null start_line. gh api graphql on the review threads of pull request 258 shows exactly three threads, each resolved. The timeline, read with gh api "repos/MADVenturesLLC/madventures-tui/issues/258/timeline?per_page=100" --paginate, has one ready_for_review event by decivantiq, at or after 2026-11-29T05:54:07Z and before the reviewed event of review 6101673991, and one merged event at 2026-11-29T14:46:29Z; report the time of the ready_for_review event.
   d. The runs (A8 and A10). gh api repos/MADVenturesLLC/madventures-tui/actions/runs/ID shows, for each of 46274679727, 46274679262 and 46274679149, status completed, conclusion success and head_sha afa547eba09f7bef7186a4c1b50eb31051520504; report each one's name. For each of 46231383900, 46231384037, 46231384043 and 46231384270, it shows name code-review, status completed, conclusion success, run_attempt 2 and head_sha 47c1ffb6b71292dc86284781964af190bfc795fc. For 46218531429 it shows status completed, conclusion success and head_sha 47c1ffb6b71292dc86284781964af190bfc795fc; report its name. gh api repos/MADVenturesLLC/madventures-tui/check-runs/ID shows check run 141207956217 named Verify and check run 141207956494 named Verify (macOS), each with conclusion success, and check run 141246994627 named copilot-pull-request-reviewer with conclusion success, each at head_sha 47c1ffb6b71292dc86284781964af190bfc795fc. gh api "repos/MADVenturesLLC/madventures-tui/commits/47c1ffb6b71292dc86284781964af190bfc795fc/check-runs?per_page=100" lists no check run from the app with the slug cursor; report its total_count.
   e. The signed texts and records (A2, A4 and A5). For each of these, find the latest commit of origin/claude/awesome-cray-vqrzbt that touches it, and confirm the commit and the SHA-256 of the file at that commit: transfer/builder-prompt-m3-codex-macbook.md at c1809b3e3798ab9576a550428caea3a816961509, ed699228da7e9924d7d175c89b0ca3d3accd1f1385b36e6cc41de9b0d8fbb1ca; transfer/resume-m3-1-principal-break.md at 528eb77dd961228a442aeaeb468bb2978e39ddc5, e7d8676a52790218b18997d9808f9c93731a2b2d2851762e73f58c3e7cc47d92; transfer/resume-m3-2-declined-break.md at 2cb35766f9b0a78513a21823ff0c06e85e92c32f, 5774d3f07e3c3475d539f027cdaef9ce76154403cd76b5a47d40f3ae33b6c6eb; transfer/resume-m3-3-own-work.md at 65df668a25e45f29a879e9d8e650aa3fe73ce003, bddce6b1e9ea86017dbcace9cec2d76388468204cf60e78fd2b682332b3d29da; transfer/resume-m3-4-golden-grids-r2.md at c69fb205767cc636d66d34961acea59b8cb18403, ba7d3036565ad4beaab34b551c6ce453a3913374d057fb8c209a0ca6ca8ecda3; transfer/resume-m3-4-golden-grids.md at 8d350a4d47cab6059ee91a9fcb0caac9b3e27bab, 999f8ad1eb43319136f6ee60411da911393aa3f553c304d62c677f3e410f4160; transfer/resume-m3-5-stand-in-sigterm.md at 900970749dafe956422ce7175883fc41b8c9b43d, b00d12c38d17bbed2d8c26c171637235f0014130344f00fc12b255b25d2a796e; transfer/resume-m3-6-injection-race.md at 1818605f1dac99654596a3630c51c1e433f4ecb1, 6634ea039914c62817d82242c403168d3c5e4a472ec22ea68171c93d00cdf58f; transfer/review-prompt-m3-antigravity-r1.md at bbb4fe56e690455a629ca8c2b08050fc6b84f060, 5c42e499db2ca74b3687e1fcb43af51d8b67f26d31d43fc2603b57680e299813; transfer/pr258-copilot-note.md and transfer/pr258-merge-authorization.md at the commit and with the SHA-256 of item b; transfer/h2-record-check.mjs at 730df3014bf31d2dc0770cb4d30a4a4a79e30afe, c1834dcc689e94cf57fb123a09a0600225d8e97b428c648f14276136e3dd383f; transfer/recovered/b4-count.mjs at 71899cc10652451495c0ac20f366e0b6e4533560, 2dcff5987b35e4a1e7c60e1b9229f32f7ebca58376ea0af0d39ba2b6ef647689; transfer/m3/delivery/record-check.txt at 7f5b55fcd6344fbe291247b9860e2ff429ab6e7f, a1d7175d54322afef3603eb44124e14fa87c3e16f71ca79957bc90f041c051ce; transfer/m3/delivery-2/record-check.txt at 78beda47916c1d978d37072ebb7e4c368d8a9c8b, ef27963de17a6cb206820752f4544e4bb8706099e9f595d02595d2cc2c292a58; transfer/m3/delivery-3/record-check.txt at 150ba28e49dae1f3d8c7c55f8bc1de941326a867, 9088add94f12640e8dd11a1f18de3c6a09f4f82f30cd952af34d7ca1a95eccb6; transfer/m3/founder-break/break-record.txt at 57b5bdfbffe7cec0227bff7226918dbb51666b11, 2decfd5b972392b0e03b3f3039ec4c5aa4168a4ce0f63f4fb10d62221b7a7364; transfer/m3/founder-break-2/break-record.txt at 13314894e2c1eadc91a42475446bbbb0b6ceb05e, 19caea3da7b0a3600fa572861e24d9bd56631a43786db0a56e4af61ad26b888f; and transfer/m3/founder-break-3/break-record.txt at 0d4b10a896c706ef5a644d415c17ba6eb53dbc8f, 8068cccdd04a2c7b6d787eda01da02a43071c65dc1fd6e716c6b20829fd3cedf.
   f. Preflight (A11). With git rev-parse, at both a7ceccbe96950b63646edc1dc6cc8590c957bf28 and afa547eba09f7bef7186a4c1b50eb31051520504, test/phase3a/runtime-harness.ts is blob 8e63d73f723c3fa7eea2e300c3e378e107957b0b, packages/supervisor/src/preflight.ts is blob 2edb02c049dea7b65e5d546bdac35b0933eeb95b and packages/supervisor/test/preflight.test.ts is blob 67f95abdcf8fa75f8c296bc8cbf4fb5e378ce214.
   g. In this repository, at afa547eba09f7bef7186a4c1b50eb31051520504, quote with line numbers: B12 (lines 89 to 93), B22 (line 134) and B24 (line 138) of docs/decisions/DEC-20261127-01-m2-records-and-m3.md; the first line of B2 (line 70), item 4 of B3 (lines 87 and 88), item 4 of B4 (lines 100 to 105), and C5 to C7 (lines 173 to 182), of docs/decisions/DEC-20261108-04-phase-3b-standing-commission.md; item 2 of B9 (line 54) and B12 (line 60) of docs/decisions/DEC-20261108-01-phase-3b-approval.md; item 2 of B5 (line 38) of docs/decisions/DEC-20261102-02-hardening-builds.md; the first line of A6 (line 31) and of B5 (line 52) of docs/decisions/DEC-20261028-01-m22-checkpoint-closure.md; lines 251 to 262 and 524 to 541 of docs/superpowers/plans/2026-09-19-phase-3b-live-tui-integration.md; for A12 of DEC-20261129-01, line 42 of apps/madbridge/src/tui/main.tsx, line 83 of apps/madbridge/src/fixture/harness.ts and line 35 of apps/madbridge/src/tui/components/EventLog.tsx; and, for A13, lines 36 to 46 of apps/madbridge/src/tui/keybindings.ts, lines 498 and 514 of apps/madbridge/test/tui-governance-surfaces.test.tsx, lines 16 and 22 of test/phase3a/harness-separation.test.ts, lines 182 to 187 of apps/madbridge/src/tui/App.tsx, lines 221 to 242 of packages/broker/src/command-legality.ts, lines 43 to 52 of apps/madbridge/src/tui/live/composition.ts, lines 384 to 395 of packages/broker/src/in-process-client.ts, line 299 of packages/broker/src/snapshot.ts and line 102 of packages/broker/src/publish-legality.ts.
   The facts that rest on the Founder's MacBook or Ubuntu PC, which are the builder session, its halts, reports and session record of A3 and A4, the Founder's break of A5, the push of A6, the Founder's runs of A7, the CI facts of A8 that this item does not name, the reviewer's report and the Founder's check of it of A9, the commands of A9, A10 and A14, the evidence of A15, and the drafting session's account of A16, rest on the Founder's own checks and on reports to the Founder; read none of them, and report them as not checked. Report every other fact of Part A that this item does not name as not checked, and do not stop on it.

ALLOWED SCOPE
One commit, exactly two paths. One is new, byte for byte from its transfer blob and with the file name the AUTHORITY list gives:
  docs/decisions/DEC-20261129-01-m3-records-and-m4.md
The second is docs/verification/phase-3a-correction-rounds.md, modified only by appending the entry of THE LOG ENTRY at its end. Before committing, git status --porcelain must list only those two paths. Do not change any other file.

THE LOG ENTRY
A pasted copy of this prompt can lose its line breaks and formatting, so take the text between the marker lines from this prompt's copy on the transfer branch, transfer/filing-prompt-dec-20261129-01-macbook.md at the latest commit of origin/claude/awesome-cray-vqrzbt that touches it, and report that commit. Append to the end of docs/verification/phase-3a-correction-rounds.md, after its present last line: exactly one blank line, then the text of THE LOG ENTRY without its marker lines, ending with exactly one newline. Change no other byte of the file. Then show git diff of that file and confirm that every changed line is an added line at its end. Report the entry's line count, byte count and SHA-256 as appended, without its leading blank line: it has 103 lines, 9,301 bytes and SHA-256 76654f8bcbd40397eb5f7cf247cfeceb574a8af55276a4d6c7119430700ae586. The file then has SHA-256 429395789a70020fc3c44d9deba08c5b1473a00766f24f79032829f7defbc7a8, 2,311 lines and 204,375 bytes, and its new heading is on line 2209. The entry is ASCII only.
BEGIN LOG ENTRY
## M3 review verdict PASS and M3 merged (rubric milestones 5 and 7, no round, count 0)

- **Recorded:** 2026-11-29, under `DEC-20261129-01` B1 to B10, B15 to B17 and C1.
- **Plan milestone:** Phase 3B slice M3, ordered output frames, input ownership and encoding, their
  production routing and the madv-surface pane, offline (`DEC-20261127-01` B10 to B23). **Rubric
  milestones:** 5 and 7 (`DEC-20261108-01` B9 item 2), in M3's own count (`DEC-20261127-01` B12 item 3).
- **Head reviewed:** `47c1ffb6b71292dc86284781964af190bfc795fc` on PR #258 (`build/3b-m3-r1`), fifteen
  commits built by `session:codex/3b-m3-r1` from binding base `a7ceccbe96950b63646edc1dc6cc8590c957bf28`
  under `DEC-20261127-01`, the builder prompt with SHA-256
  `ed699228da7e9924d7d175c89b0ca3d3accd1f1385b36e6cc41de9b0d8fbb1ca` and six resume messages, SHA-256
  `e7d8676a52790218b18997d9808f9c93731a2b2d2851762e73f58c3e7cc47d92`,
  `5774d3f07e3c3475d539f027cdaef9ce76154403cd76b5a47d40f3ae33b6c6eb`,
  `bddce6b1e9ea86017dbcace9cec2d76388468204cf60e78fd2b682332b3d29da`,
  `ba7d3036565ad4beaab34b551c6ce453a3913374d057fb8c209a0ca6ca8ecda3`,
  `b00d12c38d17bbed2d8c26c171637235f0014130344f00fc12b255b25d2a796e` and
  `6634ea039914c62817d82242c403168d3c5e4a472ec22ea68171c93d00cdf58f`.
- **Halts:** four, each upheld by the resume message that answered it (`DEC-20261129-01` A3 items 1 to 4
  and B1): at R3, when the first attempt at the break of a bridge installed on the clients of the
  execution principals stopped every live build at its adapters step before the target assertion; when
  the session declined to make that break, which fell to the Founder; when run 292, whose first load
  reading was 2.16, failed four new tests of the session's own uncommitted R4 code, which the third
  resume message ruled the builder's to correct at any load; and when its full run failed two tests of
  the binding base that compare the fixture TUI's screen with two golden files, whose stamp line and
  dock line the fourth resume message let the builder change. The fourth resume message replaced a
  signed earlier text, SHA-256 `999f8ad1eb43319136f6ee60411da911393aa3f553c304d62c677f3e410f4160`, that
  never reached the session.
- **Corrections:** two intermittent failures of the builder's committed work, each ruled by a resume
  message and corrected under `DEC-20261023-01` B4 (`DEC-20261129-01` A3 items 6 and 7 and B1): the
  stand-in handled SIGTERM only in its fixture mode, corrected by the twelfth commit,
  `e4dc4042a8b6f58c167ba5311eef6c41bb1225c9`, in `test/phase3b/unbridged-stand-in.ts` alone; and the R7
  helper sampled the outcome after a fixed wait while the injected fact could still be pending,
  corrected by the fourteenth commit, `5cd9c7277c3e73fe53da4d7a5618b325e7a562db`, in
  `test/phase3b/malformed-observation.ts` alone, after which fifty runs of the file and two bare suites
  passed.
- **The Founder's break of the declined item (`DEC-20261129-01` A5):** the live build's host bridges
  passed to `createInProcessBrokerClient` at the adapters step of `packages/supervisor/src/build.ts`,
  patch SHA-256 `b2c9f33449eb39d09deb55c01927cef1730b9a66240195e88e01767c386f392c`, made in a disposable
  clone at each of the three deliveries and caught each time at line 84 of
  `test/phase3b/dispatch.test.ts`. At the first delivery the restored file then failed once, the defect
  the twelfth commit corrected; at the second delivery and at the head it passed 4 of 4.
- **Reviewer:** `antigravity`, a fresh Gemini session in Antigravity on the Founder's MacBook; the
  report records the model as Gemini 4 Neon (XHigh), as the harness showed it. Review prompt SHA-256
  `5c42e499db2ca74b3687e1fcb43af51d8b67f26d31d43fc2603b57680e299813`.
- **Verdict text SHA-256:** `b7f27906ab3a69fc3cbb02fbbb26e786922f6cc729b59b8f6cca22cfbb8e809f`, 103,486
  bytes, 1,138 lines, saved at `/Users/michaeldaley/builds/review-m3-r1.md`, posted on PR #258 as
  comments 7251526069 and 7251526364 by `decivantiq`.
- **Result:** PASS, items 1 to 18, no SUBSTANTIVE finding, and nine findings the reviewer classifies
  ADVISORY, each from a mutation or an attempt that broke what an item checks while the tests it ran
  still passed: no test gives `App` both a client and `onPtyWrite` (Finding 1); no test fails when
  `apps/madbridge/src/cli.ts` imports a file M3 adds under `apps/madbridge/src/tui/live/` (2); the
  `madv-surface` sender's refusal after its monitor closes is tested only on a monitor that had already
  failed (3); no test shows that the parsers read output before the adapters pass it on (4); no test
  counts a line ended by a lone carriage return (5); no test submits a line or a resize with `connected`
  false and a retained token (6); no test sends two commands of one execution at once (7); the
  ended-stream test shows `connected` false only under the ownership kind `owned` (8); and the
  `madv-surface` reason `malformed_stream` is checked from the source of its catch site rather than at
  run time (9). The Founder rules all nine limits of the tests, not defects of the code: M4 answers
  Findings 1, 2 and 4 to 8 with tests, and Findings 3 and 9 are recorded and require nothing
  (`DEC-20261129-01` B4). **Counted:** no round. The halts, the resume messages, the two corrections,
  the Founder's answers on the load and Copilot's review add no round. M3's count under rubric
  milestones 5 and 7 closes at **0** (`DEC-20261129-01` B6).
- **Checks at the head:** in run 46218531429, Verify passed with 2159 pass, 0 fail, across 178 files,
  and Verify (macOS) passed both suites, the second with 2159 pass, 0 fail, across 178 files; tui-chaos
  on both hosts, both attribution-shape runs, validate-code-review, code-review, CodeQL and every
  Analyze job succeeded. At `42852df9bb10b0fe59e42c46c7432f8f7356d4cb`, Verify (macOS) had failed its
  second suite once, with 2158 pass and 1 fail, the failure the fourteenth commit corrected. The
  Founder's runs of `DEC-20261127-01` B21 passed at the head on the MacBook under Bun 1.4.2 and on the
  Ubuntu PC under the custodied Bun 1.4.1: 2159 pass, 0 fail, across 178 files on each, log manifests
  SHA-256 `e5370e5f9958c54e710734055f2f1dedf098732b8bdd389472c838a9e2df2663` and
  `319698d0ce9cfd21567a175aa8ef2fc27bd4bdf54550b31bf0dc47df83cd6f9b`. The Founder's runs at
  `42852df9bb10b0fe59e42c46c7432f8f7356d4cb` had also passed on both hosts, log manifests SHA-256
  `b69ccee1476d84026cdef42e84eeac811776f3e963d0e49b39c7a20afefc9af2` and
  `b574e0ca88e8d713af7c60681573d332c220cd6d1f21e1cc552c99930934e195`, and stand as recorded
  (`DEC-20261129-01` A7 item 1 and B3).
- **Merged:** PR #258 was marked ready at the head on 2026-11-29, after the PASS was posted, and
  Copilot's review was then requested. Copilot's review 6101673991 opened three threads: on the live
  client the TUI is not yet given, on a retained chunk it said goes stale, and on the fixture's
  execution id. The Founder's note on that review, comment 7257309335, SHA-256
  `ae8b619d912af4ace6619e3e7f911cd8dcf48183b6af7708bf7fa5a9cd9eb0bf`, stands as signed
  (`DEC-20261129-01` A2 item 9 and B5). As signed, it found the first right as to the code and as
  `DEC-20261127-01` requires until M6, the second not to reproduce, and the third right and a breach of
  no ruling, and it carried the point of the third to `DEC-20261129-01` (A1 and A12); the Founder's
  command resolved the three threads and re-ran the four held code-review runs to success. Under the
  Founder's merge authorization in comment 7257563398, SHA-256
  `cd749064be1456c2544a159194b1880c1761506adba39cab22c6edab01f8b44f`, it merged at
  `afa547eba09f7bef7186a4c1b50eb31051520504`, with parents `a7ceccbe96950b63646edc1dc6cc8590c957bf28`
  and `47c1ffb6b71292dc86284781964af190bfc795fc`, changing exactly 50 paths, 25 added and 25 modified.
  Every run on the merge commit succeeded.
- **Harness:** one builder session under Codex 0.167.0, the governed build of `DEC-20261108-03` Addendum
  11, in one session record across the Founder's two resumptions. All twelve turns of that record name
  the model `gpt-6.2-astra` and the effort `ultra` (`DEC-20261129-01` B2).
- **The fixture's execution id (`DEC-20261129-01` A12, B7 and B21 item 3):** M3 named the fixture
  snapshot's `madv-surface` execution `exec-madv-surface`, while every other event the fixture streams
  names `exec-antigravity`. The Founder ruled that the snapshot gives that execution the id
  `exec-antigravity`, as the base did, so that the snapshot and the events name the same execution, with
  `apps/madbridge/src/fixture/` unchanged. M4 builds it.
- **M4 and M5 joined (`DEC-20261129-01` B10):** M4 and M5 are one slice, M4, built on one branch, in one
  pull request, under one review, one merge authorization and one merge. Its verdicts count under rubric
  milestones 7 and 10, in one count that starts at zero. M6's binding base becomes a branch from the
  merge of M4, and the act that records M4's merge is M6's act of record.
- **M4 (`DEC-20261129-01` B8 and B15 to B17):** `DEC-20261108-04` B4 item 4 is confirmed for M4's base.
  `DEC-20261129-01` is M4's act: M4's binding base is the merge commit of the pull request that files
  it, and its builder is `session:codex/3b-m4-r1` and its reviewer `antigravity`.
END LOG ENTRY

ATTRIBUTION-SHAPED LINES
The pull request body becomes the merge commit message on main, where the attribution check reads every line. In the commit message and in the pull request body, no line other than the three trailers in the final paragraph, and the Co-Authored-By line, may begin with Role-Id:, Role-Id-Secondary:, Actor-Id: or Execution-Surface:. That includes a wrapped line in your prose, such as one quoting a signature or the trailers of M3's commits. Check both texts with grep -nE '^(Role-Id|Role-Id-Secondary|Actor-Id|Execution-Surface):' and confirm that the only matches are the three trailers. Rewrap any other match before you commit or create the pull request.

COMMIT AND PULL REQUEST
- Commit subject: docs: file DEC-20261129-01 and enter M3. The body says that the Founder signed DEC-20261129-01 on 2026-11-29; that it records the merge of Phase 3B slice M3, pull request 258, at afa547eba09f7bef7186a4c1b50eb31051520504, rules on the fixture's execution id, joins slices M4 and M5 into one slice, M4, confirms item 4 of B4 of DEC-20261108-04 for M4 and commissions Phase 3B slice M4; that under its B28 this one pull request files the act unchanged and appends the entry of its C1 to the correction-round log; that under its B16 the merge commit of this pull request is M4's binding base; that the text comes from the transfer commit you reported; that it authorizes no live call; and that the change is docs only. Then the Co-Authored-By line your tooling adds and the three trailers.
- Run the CONTRIBUTING.md secret scan over the staged diff before you commit, and classify each hit as CONTRIBUTING.md says. The texts hold many SHA-256 values and git SHAs; a hit that is an actual credential value is a stop.
- cmp the new file against its transfer blob, and report that the bytes match and that the committed git blob ID equals the transfer blob ID. Report the SHA-256, line count and byte count of the committed log file, which must equal those THE LOG ENTRY gives.
- Push the branch with git push -u origin docs/dec-20261129-01-filing over the https remote. Do not force-push. If the push is refused for any reason, do not retry or work around it: stop, report the commit SHA and the error text, and save the prepared PR title and body to files under /tmp.
- Open a draft pull request against main. Read the body of pull request 257 with gh api repos/MADVenturesLLC/madventures-tui/pulls/257 --jq .body and mirror its structure: what and why, the paths changed, the hashes, the preconditions with results, the verification you ran, not-run items, deviations, not done, then the three trailers as the final paragraph. Say in it that docs/decisions/ is a governance path, so the pull request merges only on a Founder act naming its exact head, and that its merge commit is M4's binding base under B16 of DEC-20261129-01. Create it with gh api repos/MADVenturesLLC/madventures-tui/pulls -f title=... -F body=@file -f head=docs/dec-20261129-01-filing -f base=main -F draft=true, not gh pr create. Before you create it, check that the body has zero bare three-hyphen lines and zero square brackets anywhere, including the line that names Claude Code: write that line as plain text without a link, and do not write the login of the Copilot reviewer or of the github-actions bot in the body, each of which ends in a bracketed suffix; describe each as Copilot's reviewer account and the github-actions bot.
- Run .github/scripts/attribution-shape-check.sh in pr mode on the branch and in prbody mode on the body, and report both results. If you edit the body after a prbody check, run the check again on the edited body and report both runs.
- Report the checks that have started on the pull request, each with its name and status, once, after you create it. Do not wait for them to complete.
- A check named Cursor Security Agent, from the GitHub app cursor, may start on the pull request. Under DEC-20261112-01 B7 it is not a check, review or gate. Report its name, status and conclusion, and do nothing about it.
- The PR stays a draft. Do not mark it ready, do not merge, do not re-run any job, do not request any review, do not touch any other pull request or repository, do not resolve threads, do not change any repository setting, do not post any authorization, and post no comment of your own, on this PR or any other.

STOP CONDITIONS
Return FOUNDER_DECISION_REQUIRED and do not improvise when any of these occurs. State what passed, what failed, what is unchanged, and the single next decision.
- Your working directory is not the named clone, gh is not daley40-lab, the git identity differs, or the origin remote is not https.
- A hash, line count or byte count differs, or a transfer commit or blob is missing or is not the latest commit touching its path.
- main has moved outside precondition 1, or a file name or identifier of precondition 4 is already used under docs/.
- Any fact in precondition 5 is false.
- The log file would change anywhere but its end, or any path other than the two of ALLOWED SCOPE would change.
- An attribution-shaped line outside the final trailers cannot be rewrapped, or the secret scan finds a credential value.
- The branch exists on origin, the push is refused, or gh returns 401.

FINAL REPORT (in this order)
1. Your working directory, the host from uname -s, which must be Darwin, the gh login, the git identity, the origin remote's scheme, and the preconditions, each result with full SHAs, hashes, line and byte counts, and every quoted line.
2. The commit: full 40-character SHA, the two paths, the diff stat, the cmp and blob-ID result, and the git diff of the log file with the appended entry's line count, byte count and SHA-256 and the file's SHA-256, line count and byte count.
3. The attribution-shaped-line check on the commit message and on the body, with every match.
4. The secret-scan hits and their classification.
5. attribution-shape-check results in pr and prbody modes.
6. The PR number, its head SHA and state, the checks that have started, the count of square brackets in the body, and the body's SHA-256 as printed by gh api repos/MADVenturesLLC/madventures-tui/pulls/N --jq .body | shasum -a 256.
7. Deviations from this prompt, or the word none.
8. The single next decision for the Founder: marking the PR ready with the guarded command of DEC-20261015-05 B4, before the act naming its exact head that lets it merge.
