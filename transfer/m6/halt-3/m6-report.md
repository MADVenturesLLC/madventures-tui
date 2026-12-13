FOUNDER_DECISION_REQUIRED

M6 halted under DEC-20261210-01 B33. B22 and the unchanged malformed-host test cannot both be satisfied within B29's paths.

The session resumed as Codex, OpenAI GPT-6. The exact model variant and reasoning effort were not shown. Sandbox workspace-write, network restricted, approval on-request as supplied by the Founder. The harness exposed per-command escalation and did not separately show the active approval policy. No MCP server was reported loaded. No barred tool was called. No exec input contained any of the six names of Addendum 2 B4 or ran code from a string inside exec.

All resumption checks matched, including the five prompt hashes, governed codex-cli 0.167.0, both refs, the five R2 file hashes, the empty stash and evidence directory, the two prior reports and the numbered log inventory. Log 234 preserved pr/m6-halt-2-report.md byte for byte with SHA-256 b599371448d1342460c39df174502751fc978283f76a1de6a64e431c40929873. The Founder upheld that halt and ruled that log 215's runtime check failure was unexplained and adds no correction round.

The new runtime check in log 235 ran once and passed. Both paths, the link target bun, and the digest 35d20dd0263e5c950194434b925454fdfa9ba6e4467da960410fa05b08a7a5b5 matched. Bun reported 1.4.2 and revision 744846f844374847c902b5e7fd59b4342a51ef99. Every step returned zero. The R2 command recorded the prerequisites per second resume item 4 and each passed. Its load wait in log 236 reached 1.65 on the first wait. Log 237 was reserved for a second wait and unused.

R2 test run, log 238, 03:29:44 to 03:29:47 UTC on December 13, exit 1. Summary: 2 pass, 1 fail, 6 expect calls, across 2 files.

Passed in test/phase3b/m6-termination.test.ts:
- the live terminator rejects a failed fact stream after its processes exit
- a failed fact stream leaves founder close at durable session_closing

Failed in test/phase3b/malformed-host.test.ts:
- malformed payloads and unknown tags interrupt each live monitor without client bytes

The failure was ReducerError: session_closing requires phase active, found closing. The stack led through RuntimeBroker.founderClose to closeAndDrain at test/phase3b/malformed-observation.ts line 64, column 80. The existing test passed at the base baseline and in the repeated B24 item 1 check at the restored B22 base behavior. No unchanged retry of this run was made.

The host pump stores the malformed-frame error and throws it to the terminator's subscription after replaying its facts. B22 records it and rejects even when containment finishes within the bound. RuntimeBroker therefore leaves durable session_closing and does not append session_closed. The existing observer at line 57 waits for closed and at line 64 attempts a second founder close when it sees closing, which the ledger rejects. The existing test's line 15 expects closed. Log 239 quotes the paths and logic. This behavior cannot be made green while keeping both the commissioned rejection and the existing requirement of closed.

Single next Founder decision. Rule whether to amend B29 to let R2 update test/phase3b/malformed-host.test.ts and test/phase3b/malformed-observation.ts to expect durable closing after a malformed fact stream, avoid the second founder close, and retain the other assertions and cleanup obligations under B22.

Head remains ec243635dc7bbb28e57114c97e9abaa650f7277a on build/3b-m6-r1. Local origin/main is b8e39d52dcf85839332acfc612ebe8e6dcc109e5 and the binding base is 998bf121e7b83aeca6ed9c84618ccc632760dc82. The verified R2 worktree has the same two modified and three untracked files as when the second resume began. No commit was made. R2 break 2a, the rest of M6, and B31 gates remain pending. No production start, live call, GitHub operation or Ubuntu run occurred.

Resumption log SHA-256 values
42c6c303f6e266962bd6f658229fdd6d385f2fa90856d034de0580b076a427e2  logs/215-r2-runtime.log
0ff1a41c4ff4c7831d47172383a44373aabec21962ec87961f57d358307f2bdf  logs/216-runtime-entry-inspection.log
5951981d09a3fd14826ccb16a18b7e29b4ffd03b2b4186f283a4c49b970c340e  logs/217-readlink-diagnosis.log
1358a80d15ececf7d71b8799c380cb004c0c9fae4ee747d6c6b91a448f6664f3  logs/218-second-halt-state.log
ad2377e3dff4c80f853d4a824b5e20255a34f0960618b39ec3a3b50c50f735c9  logs/219-second-halt-report.log
9b5cd99b4e33479e08b73bdd821c418ef1edf4bef78da3661edd574e330d20e9  logs/220-resume-prompt-manifest.log
0570a4b44f9039fededaf94182dfe236ea520bc8aa9426f5bbb53c305997366b  logs/221-resume-host-facts-digest.log
6b45f8d67800ed2fb48d7da9a385231c84edf07c792f119d64c93fb558b1c03b  logs/222-resume-prompt-inventory.log
87923611f34c74b251ac6a698e4bc39328c0eccfc27b314705013437b2843927  logs/223-resume-version.log
a761cba82b5db2166a7a021d92bc0dabcda675465778502fedf73f05a077c551  logs/224-resume-head.log
4681ec2f573cbfbf63229ee0a61c46bee3ff827e60807ccff8976d6c27474ae4  logs/225-resume-branch.log
f8121bf125eac878c32e827e3fc1d51d740bea714c5e47033c0e2e334d50d6f6  logs/226-resume-main.log
77bc4bdee858b95481a693a2fd3be9e15baa5cf403ba64827e52a8708f94fbab  logs/227-resume-stash.log
b49dfb393a3ef487f0c18e769f5089b74feaa9095f9357e9c168313fb309653f  logs/228-resume-worktree.log
af188375b4c6b3a3fb738f83771122a9dc3e3a586e83183f2043f0ce9e91054c  logs/229-resume-worktree-digests.log
1ab04c905ce5b0045cdfa98e5c61ef7078c7709493aa9c1636e777fa3d979fd1  logs/230-resume-pr-inventory.log
e57638d00004464727ba98273100ed5eebc13279952428ad9ecab0866f117fac  logs/231-resume-pr-digests.log
7e374d645aa65edc90a8ff31cf54ea8365d88f4e6ecb1cda639df27ef6ba1a54  logs/232-resume-log-inventory.log
8e35173a92bfbdc4ec421c59449e1e57272b6d588315d09478dfb1abed577554  logs/233-resume-evidence-inventory.log
8e629d80ceff5dde382aee65452b53ac2750d5bd0266c34b0f9cdb253d224890  logs/234-preserve-second-halt-report.log
1cc0fafce2a0789aa41cdfec46a044884654655263d42694f5d8601322f0f292  logs/235-resume-runtime-diagnostic.log
72cbf58fb9f59d0c45135ad2da89449a191dd2e5df8b77af6e892b2fc59368f8  logs/236-r2-wait.log
83924cc92fb2082f6006da7e8fa1dfec184293d407eb3f09e4da55278af47129  logs/238-r2-and-malformed-host-test.log
b77efab1cd31e03a5a6c29ecc365af3beaf0c33331566a0b6c68ee629b35e5c4  logs/239-r2-source-trace.log
ab62e4685b0555b45ab1e4f03bc0a94bb41b74249db1907fbbbbfb0c8ffb960a  logs/240-third-halt-state.log
