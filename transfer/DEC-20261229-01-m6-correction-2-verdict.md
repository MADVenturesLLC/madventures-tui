FOUNDER-ACT-20261229-M6-CORRECTION-2-VERDICT: the verdict of M6's second correction entered, PASS with no finding, its build, configuration, delivery and review recorded, M6's count kept at zero, and M7 left to its own act

> **Status:** ISSUED
> **Number:** DEC-20261229-01
> **Repository:** `MADVenturesLLC/madventures-tui`
> **`origin/main` when drafted:** `f590d2aebddf7cf73cd65fb79763a9ba144ec5ab` (the merge of pull request 273), confirmed live on 2026-12-29 by the check C3 records
> **Governs:** `DEC-20261228-01` B18 and C1, as the act that records this correction's verdict; its B5 item 2, as the act that ends the period it names; its B6 item 3 and B7, for the session record; its Addendum 1 B6 and its Addendum 2 B5, as the act whose filing files both; `docs/verification/phase-3a-correction-rounds.md`
> **Amends:** for the filing of C2 and its separately authorized merge alone, the items of Part D that C4 names, as C4 says
> **Read with:** `DEC-20261228-01` B1 to B21, C1 and Part D, and its Addenda 1 and 2; `DEC-20261227-01` B2 item 1 and Part D; `DEC-20261216-01` B4, B5 and B8; `DEC-20261215-01` B3, B5 item 7 and B23; `DEC-20261213-01` Addendum 2; `DEC-20261112-01` B7; `DEC-20261108-04` C7; `DEC-20261108-02` B1; `DEC-20261108-01` B9 item 2; `DEC-20261031-01`; `DEC-20261015-05` B3 to B5; Phase 3A design §7.3 and §7.6; Phase 3A plan §11.3; Phase 3B plan §2B, §2C and §3 M6 and M7

I, Michael Daley, Founder of MAD Ventures, rule as follows.

## Part A: Basis

A1. **The build.** Under `DEC-20261228-01`, SHA-256 `49384bcadf0f216a30cbd54d5f6a407b34a17c12414735bff7c3f892300945b4`, governed Codex 0.177.4 on the second governed build, Actor-Id `session:codex/3b-m6-c2`, worked in `/Users/michaeldaley/builds/m6-c2`, which my setup command `m6-c2-setup.sh`, SHA-256 `8c088fa82601b0c12ec8ea1c7e23c45035a85961f6bb23b1f656a93392694df5`, had made, under my builder prompt, SHA-256 `eaa8672753ed31aa081057609d2dc3ce0ee8d19a2219dcdfdb5e9750666eb247`.
1. Its record, `rollout-2026-12-28T17-18-58-01a2bebc-40cb-7050-a170-73ea91da2d14.jsonl`, the only one that starts in that folder, started at 2026-12-28T22:18:58.127Z. It holds one turn, one message of mine, the builder prompt, and 207 calls. The model is `gpt-6.3-astra` in each of the 128 fields that name one, with no reroute, fallback model or switch of model, and the turn records the effort `persistent`.
2. Its final report, SHA-256 `47861723138df861d8d4fb6bfc261365a1b8c952b0dbb8130003b8919adee60b`, gives the head `b22909b96b5a6066769430e40e2486da18884498` of `build/3b-m6-r1`, root tree `23724728609678f8fdf8d149cf908c6fa84fca0b`: three commits on `cefbef52bdc17b7b10d2292dbf88ae91d7a8922d`, `461fe63de0db63c2a6fdd3a64475d9afbbea95a8`, `1da14cd842320e2e1b51ad2c62e41e97720431f5` and `b22909b96b5a6066769430e40e2486da18884498`. They change `packages/supervisor/src/attestation.ts`, where the limit of `DEC-20261228-01` B10 is one new constant and one choice of limit for each stream; add five tests to `packages/supervisor/test/attestation.test.ts`, which loses no line; and add the build log, `docs/verification/phase-3b-m6-correction-2-build-log.md`, SHA-256 `8ea6e8f04213e873cf575f3c96c6549b6ca86c712de8d173d7c5d476b7da25a2`. No other path changes.
3. Its `pr-title.txt` has SHA-256 `708cbf6ae63768cf1d3434b81d04dee2238357d108271e5f6317372b8284eb3e`, its `pr-body.md` `a9d11bd7ef0fda0339770830eb0726ff1a87da7179360219058ff9df01be272a`, and its `declined-breaks.txt`, which reads "none", `fcf33dfbe13c2354bf0e1b063f9fb422747a46cee00b7420bceff2b81457b345`. Its logs are 001 to 243.
4. Its baseline at the starting head was bare `bun test` 2274 pass, 0 fail, across 206 files; its full run and its gates, `bun.lock` unchanged and `bunx tsc --noEmit` clean, gave 2279 pass, 0 fail, across 206 files. Each of the six breaks failed the tests `DEC-20261228-01` B14 names and was restored. It raised no halt, corrected no failure of its own work after a commit and declined no break.

A2. **The configuration, and the stop of version 5.** They are as Addendum 1, SHA-256 `af03e7af9351ec212b01d683e2e7015fabe33fdcc0ed033a54e164b05f2e6ea5`, records and rules: I turned on the effort `persistent` and the speed `fast` inside Codex before I sent the builder prompt, so the builder ran with `/Users/michaeldaley/.codex-governed-2/config.toml` at SHA-256 `ac2edbdc569ca62519a81c78b3b0f27a0f257099f8e7e2837e63d27152b87be5`, and version 5 of my delivery command stopped on that file before any push. As I state, after version 6 had ended as A3 has it, I ran `m6-c2-config-restore.sh`, SHA-256 `46c2c32e7a767227800a9382fd498f42618dc3f892152d1506c9526a8653fc5c`, once, under Addendum 1 B5. It printed `RESTORED`: the file is at `2066eed52bc2d2269050633e2768117fb2f2b98515fd18badb65e6f07139d1cc` again, 45 lines, mode 600, and the one the builder ran in is kept as `/Users/michaeldaley/builds/m6-c2-config-record/config-the-builder-ran-in.toml`.

A3. **My delivery.** Version 6 of my delivery command, `m6-deliver-6.sh`, SHA-256 `c6f335bca48b274540875905b6a2efdf36373cf503ab02fb7972c5b428b33329`, transfer commit `3f3623aae98662f7542ad4a8411f4da6ed104ecc`, ran on my MacBook, run stamp `20261229T021546Z`, after I quit the builder session, and ended "SECOND M6 CORRECTION DELIVERED, B17 PASSED on both hosts". It:
1. passed its part 1: version 4 of my record check, SHA-256 `b2366a292b34ac789895e41b673ef7f42005d0c5dab08306b600f8b11964c8d3`, ended `CHECK_OK` over the record of A1 after its self-test of 366 cases ended `SELFTEST_OK`, with the configuration of Addendum 1 B1; the count of code from a string ended `B4_OK` over 97 exec inputs, 0 not parsed and 0 of the six names; and the branch, its three commits, its paths and its deliverables passed. The check's folder has the manifest SHA-256 `b49eaede3e02e1c382c9b475eee0d09d9e5d3b6b310c6b55f653dddbea065ecd`;
2. found no break that fell to me, and no note;
3. as `decivantiq`, pushed `build/3b-m6-r1` from `cefbef52bdc17b7b10d2292dbf88ae91d7a8922d` to `b22909b96b5a6066769430e40e2486da18884498` as a fast-forward, set the title and body of pull request 264 from the builder's files, left it an open draft with no auto-merge, and changed none of its comments;
4. ran B17 from fresh clones at the head, on my MacBook, log manifest SHA-256 `90010c35ebc151b5db235e3b9e28033d2b653c3aef951106f278b9b850c68ca5`, and on my Ubuntu PC over ssh, log manifest SHA-256 `824589e86822f61c15629522b5b2708e9128acdbdd2489e86ee90f0ca01f1307`: each the frozen install with `bun.lock` unchanged, `bunx tsc --noEmit` clean and bare `bun test` 2279 pass, 0 fail, across 206 files, with no skip or todo; the Ubuntu run counted 18 processes naming Hermes, a count only;
5. copied its record, eight files, to `transfer/m6/founder-delivery-6/run-20261229T021546Z/`, the last in transfer commit `621ca692552177ffc54cc0f01341c8cb45eb9cf8`, among them `record-check.txt`, SHA-256 `75b4f44fa60e606a02fd3334e5283893c8335be930067ddc53108f7dc5f05b97`, `b17/b17-summary.txt`, SHA-256 `e8461e7e9463e7eeaa5b2aacf2165c7b1a7ce69eae0a23421e17f3a6ae6674eb`, and `pr-facts.txt`, SHA-256 `fc2c4dc7f1673b5937b0848890709ca0eb8b0f6640c63f37fe5206b717f3cdab`.
At the head there are fourteen check runs: thirteen succeeded, Verify and Verify (macOS) among them, and `fork-pr-notice` was skipped.

A4. **The review.** Under Addendum 2, SHA-256 `4c631968e0df1ef8a93695af7ddeaf0936c0ccad8c84b046ed4bac4fe1348d13`:
1. my review setup command, `m6c2-review-setup.sh`, SHA-256 `f821c22bd0aa03790f8ed8e27d1739c0ab78103ba0416d466415209c2a8f176e`, built `/Users/michaeldaley/builds/review-m6-c2` from my review prompt, `review-prompt-m6-c2-antigravity-r2.md`, SHA-256 `22fbeddc418d31413be774bf027b7e9ce54a8e829a5280e990fe82ab48de6460`, all three signed on 2026-12-29, transfer commit `de6307f4022002db19ce50483aa2fe4c57475257`. By its text the setup uses no GitHub login and opens no key file;
2. a fresh Gemini session in Antigravity, reviewer id `antigravity`, which declares that it took no part in the review of M6 or of its first correction, reviewed `b22909b96b5a6066769430e40e2486da18884498`. Its report records the harness Antigravity, the model Gemini Hydrogen (Medium), and the active workspaces the harness showed, `/Users/michaeldaley` and `/Users/michaeldaley/MADVenturesOPs` besides the review folder;
3. its report, SHA-256 `f48e382f9e9df0686fb8b9180dcd3d2d775441f892d581fea65ef8546f390577`, 408 lines, 32,592 bytes, gives PASS, items 1 to 14 PASS, with no finding. Its own run of bare `bun test` at the head gave 2279 pass and 0 fail; it made the six breaks again with the results of the build log, and four mutations and two attempts of its own. It needed no correction of its form;
4. my command `m6c2-review-post.sh`, SHA-256 `d63f45b8504904ad2ff05fef0c43e151ebf25a8ab2ebe6079ecafaa4de0799f9`, signed on 2026-12-29, transfer commit `9838e7c0b96f9851ad15f86684394c7348f1ded0`, checked the report and its folder as plan §2C and the prompt require, 15 quoted blocks found and 54 files matching; uploaded the report as `transfer/m6/review-c2/review-m6-c2.md` in transfer commit `c2aaab1749e095cde89af8148436264e9e31a078`; and posted it as `decivantiq` on pull request 264, after my note, as comment `8192190471` at 2026-12-29T16:26:44Z, and read both back. The pull request stayed an open draft at the head, with no auto-merge.

A5. **Remarks on the report.** The drafting assistant made three, and none changes an item's result:
1. the reviewer's attempt A2, a limit that names Claude Code where the code excludes madv-surface, passes every test of the three probe test files, and would refuse output of 65,537 to 1,048,576 bytes from the identity probe of a registration that is neither. The code at the head allows it, as `DEC-20261228-01` B10 item 1 requires, and B14 asks for no test of it. The report describes this in its section 5 and makes no finding of it;
2. the report gives the length of the pull request's title as 64 characters. It is 68, within the limit of 72;
3. for its item 6 the report names two prefixes of a key, fewer than the shape the prompt cites. The setup had searched `prompt/`, E1 and E3 to E6 for strings of a key's shape before the review started, and stops if it finds one that no file of the repository holds.

A6. **The drafting assistant's slips.** None changed a result, a check or a pin:
1. `DEC-20261228-01` B5 item 3 lifted the bars on a frozen install, `bunx`, a change to code and a live call for the builder and for my runs, and not for the reviewer of its B18, and the bars on my `decivantiq` credential and on a change to pull request 264 not for the report and the verdict. As I state, Plato found the first part; Addendum 2 rules on all of it, and was signed before the review started;
2. the builder prompt, signed before Addendum 1, names my delivery command as version 5; version 6 ran in its place, as Addendum 1 B3 has it;
3. Addendum 1 A3 names my read-only look at the session's record, `m6-c2-record-look.sh`, SHA-256 `66948f9121053f0c4286c23bff6b82cff2313f7b3e33d95857fd715589a290aa`, which was never put on the transfer branch.

A7. **The drafting assistant.** A Claude Code session drafted this act, and drafted my commands and texts that A1 to A6 name. It read A1 to A4 from the outputs I returned to it, from the transfer branch, and from read-only passes on GitHub that I authorized, the last under C3; it read no session record and no file of my hosts. What A1 to A6 say I state is what I told it. It checked each item of Part D that C4 names against the signed text, by its place and its words. That is not an independent review.

## Part B: Founder rulings

B1. **The build.** It stands as A1 records it, within `DEC-20261228-01` B1, B4 to B8, B10 to B16 and B19, as its Addendum 1 reads them. The model rule of its B6 is met. The effort of the turn is recorded, and is neither a stop nor a deviation.

B2. **The configuration.** Addendum 1 B1, B2 and B4 ruled on the changed configuration, the persistent mode and the stop of version 5; this act records them and does not rule on them again. The restoration of A2 meets its B5. The second governed configuration is again that of `DEC-20261213-01` B2.

B3. **My delivery and runs.** Version 6 of my delivery command meets `DEC-20261228-01` B9, as Addendum 1 B3 reads it, at the head, and B17 is met on both certification hosts there, with Verify and Verify (macOS) passing on pull request 264. One record starts in the correction's folder, and it is the builder's, so nothing is left to this act under its B6 item 3.

B4. **The verdict.** The report of A4 item 3 is this correction's Tier-2 verdict under `DEC-20261228-01` B18: PASS at `b22909b96b5a6066769430e40e2486da18884498`, comment `8192190471`, with no finding. It is not the exact-SHA verdict of plan §3 M7, which follows M7's runs.

B5. **Counting.** Under `DEC-20261228-01` B3 this verdict counts under rubric milestone 9, in M6's own count, which stood at zero, and a FAIL, or a verdict with a SUBSTANTIVE finding, would be round 1 of that count. It is neither, so M6's count stays at zero correction rounds. M6's verdict of `DEC-20261214-01` B4 stays the verdict of `71576fb428c0d50fb0ca4b024adcc42c7f91331f`, the first correction's, of `DEC-20261216-01` B4, that of `cefbef52bdc17b7b10d2292dbf88ae91d7a8922d`, and the verdict of B4 is that of `b22909b96b5a6066769430e40e2486da18884498`. Nothing else this act records is a verdict or adds a round.

B6. **The remarks and the slips.** The remarks of A5 are not findings, and the report stands as posted. I require no test for A5 item 1 in this correction. The slips of A6 are not findings and add nothing to M6's count. That of A6 item 3 is put right: with this act the drafting assistant adds `m6-c2-record-look.sh`, at the SHA-256 of A6 item 3, to the transfer branch as `transfer/m6-c2-record-look.sh`.

B7. **What this act does not take.** `DEC-20261228-01` B20 stands: whether a real Claude Code passes the changed probe is first shown by M7's runs. M7 starts again only on the new act of `DEC-20261227-01` B2 item 1, which commissions it at `b22909b96b5a6066769430e40e2486da18884498` and names every live call before any is made. Under `DEC-20261108-04` C7 pull request 264 stays a draft, is not marked ready and is not merged by this act.

B8. **What these rulings change.** B1 to B7 are new Founder rulings, which Phase 3A plan §11.3 does not count. They authorize nothing that Part D names, no change to the gate of Phase 3A design §4.2 on `main` and no approval source, and change no registration. They change earlier texts only as C4 says. The period of `DEC-20261215-01` B5 item 7, which `DEC-20261228-01` B5 item 2 ran again, ends with this act, and Part D bars every session on either build. This act takes effect when I sign it.

## Part C: Filing and recording

C1. The pull request of C2 appends one entry in the form of the log's latest entries: this correction's verdict under rubric milestone 9, with A1 to A4 in brief (the head and its commits, the limit, the builder session, its model and its effort, the changed configuration, its restoration and Addendum 1, my delivery and runs, the reviewer and the model its report records, the review prompt and setup, Addendum 2, the report's SHA-256 and comment `8192190471`); the verdict PASS with no finding; M6's count of zero correction rounds under B5; the remarks and slips of A5, A6 and B6; the filings of C2; and B7.

C2. **One filing.** One docs-only pull request, made by a Claude Code filing session under a filing prompt I sign, adds, each unchanged: this act as `docs/decisions/DEC-20261229-01-m6-correction-2-verdict.md`; Addendum 1, at the SHA-256 of A2, as `docs/decisions/DEC-20261228-01-addendum-1-configuration.md`; and Addendum 2, at the SHA-256 of A4, as `docs/decisions/DEC-20261228-01-addendum-2-review.md`. It appends to the end of the correction-round log the entry of C1. As `DEC-20261015-05` B3 allows, the same pull request also files `DEC-20261229-02`, the new act of `DEC-20261227-01` B2 item 1, under that act's own Part C, if I have signed it before I sign that filing prompt. It changes nothing else. It touches `docs/decisions/`, so under `AGENTS.md`, as `DEC-20261031-01` amended it, it merges only by an act of mine naming its exact head.

C3. **The identifier.** The §13 availability check of this identifier, which I authorized, was completed at 2026-12-29T16:33:26Z and found it clear in both repositories. Its record has SHA-256 `e531f2730a870f471af489d9803b4a8cf534b37145be346048b3ac0cb01d7236`.

C4. **Narrow exceptions for this filing and its merge alone.** An item is named by its place among the first-level bullets of its Part D. These do not reach the additions, the entry and the filing session of C2, my `decivantiq` credential's use to mark that pull request ready and to merge it on my separate authorization, or that merge, and bind everything else as they did:
1. for the additions and the entry: the eighth of `DEC-20261213-01`, the seventh of `DEC-20261216-02` and the fourteenth of `DEC-20261221-02`, each of which bars any change to "the correction-round log or an earlier decision record", and the tenth of `DEC-20261227-01` ("or an earlier decision record");
2. for the merge: the fifth of `DEC-20261214-01`, the seventh of `DEC-20261215-01`, the fifth of `DEC-20261216-01` and the seventh of `DEC-20261228-01`, each of which bars "Any merge other than by C2";
3. for the credential: the seventh of `DEC-20261227-01` ("Any use of my `decivantiq` credential other than by the fetch of B7 item 1 and the commands of B20") and the sixth of `DEC-20261221-02` ("Any use of my `decivantiq` credential other than by the command of B10");
4. for the messages and turns of the filing session, which are not a live call of the product: the second of `DEC-20261227-01` ("any live call by an agent session") and the third of `DEC-20261221-02` ("any model prompt");
5. any item of an earlier act of mine, not named here, that bars the same in other words, for what this item names and nothing else.
No earlier decision record and no existing entry of the log is edited.

## Part D: Not authorized

- Any live provider call, any use of my M Plan key, any start or resumption of a governed session on either build, any production `start`, and any run of `start` past the point `DEC-20261210-01` B27 allows.
- Any step of M7 on either host, any marking of pull request 264 as ready, any merge of it, and any change to `build/3b-m6-r1` or to the candidate's head.
- Any change to my governed or personal configuration on either host, to the launchers or to either governed build.
- Any edit of an existing entry of the correction-round log, of an addendum's text, or of an earlier decision record.
- Any merge other than by C2, any slice, and any change in `MADVenturesLLC/madventures-surface`.

## Part E: Signature

Signed:

— Michael Daley

Date: 2026-12-29

Actor-Id: founder
