DEC-20261215-01 Addendum 1: the start of the correction's builder session that the model refused, its record, version 4 of my record check and of my delivery command, and a new builder session

> **Status:** ISSUED. It is signed only after the texts of A7 are signed and the check of A7 item 3 has ended `FAILREC_COMPATIBLE` over the record of A3.
> **Repository:** `MADVenturesLLC/madventures-tui`
> **`origin/main` when drafted:** `bf948c03a9cf58ef26f69535163e7ab42ad3fbfa` (the merge of pull request 266, which filed `DEC-20261215-01`)
> **Amends:** in `DEC-20261215-01`, for the correction:
> - A6 items 1 and 4, B11, and B11 item 1's record check, and the words 'their push by version 3 of my delivery command (B11)' of B5 item 5 and of the third item of Part D, and B26 item 6, so that the record check and the delivery command that check the correction's records are version 4 of each (A7), as B3 says;
> - B9's "the record must hold at least one", for a refused start, as B3 says;
> - B5 item 7: its sentence that leaves a session that holds no call and starts in `/Users/michaeldaley/builds/m6-c1` to the act that records the correction's verdict, for the refused starts of B2, as B2 says; and its list of the uses of the second build, for the runs of B4;
> - how B8 items 1 and 2 are met, as B2, B3, B6 and B7 say;
> - how B4 item 2 is read for the new session, as B6 says;
> - how B5 item 5, B7 and Part D items 1, 2 and 4 are read for the starts of A2 and B6, as B1, B4 and B6 say;
> - how C2's filing of the record check of A6 item 1 is read, as B8 says;
> - Part D item 1 and B26, for the sign-in of B4, as B4 says.
>
> In `DEC-20261213-01`: how B12 items 1 and 4 and Addendum 2 B5, which have the record check and the delivery command of a slice on the second build signed before the act that commissions it, are read for version 4 of each, as B3 says; and Addendum 2 B5's words that have that record check stop 'on a session record that holds no item of A3 item 2', which do not reach a record that version 4's narrow rule accepts, as B3 says. For the sign-in of B4 alone: how B5 and the first item of its Part D are read, and item 1 of Part D of `DEC-20261214-01`, `DEC-20261210-01` and `DEC-20261201-01`, as B4 says.
>
> It rules on the stop of the correction's builder session that A2 records, which `DEC-20261215-01` B8 item 2 leaves to an act of mine.

I, Michael Daley, Founder of MAD Ventures, rule as follows.

## Part A: Basis

A1. **The setup.** On 2026-12-15, after the merge of pull request 266, I ran the setup command of `DEC-20261215-01` A6 item 2 on my MacBook, in a terminal that is not an agent session. The command is `m6-c1-setup.sh`, SHA-256 `e5aee71be5835636cb23bcd6b36121b76e9be7f851a3889998c73f9be8df6ea8`, from transfer commit `c2638947c539a7f4415a80cf273c517aef5a3b38`. As I state, it ended `SETUP OK` with:
1. `/Users/michaeldaley/builds/m6-c1/tui` on `build/3b-m6-r1` at `71576fb428c0d50fb0ca4b024adcc42c7f91331f`, as `daley40-lab`;
2. `main` at `bf948c03a9cf58ef26f69535163e7ab42ad3fbfa`;
3. the act at `main` at SHA-256 `8d72b1f10ef8131f5318c08a29dd15dda45c0e9616f8bbe3b152d52fb11c630a`, equal to its copy at transfer commit `2ea6b4a68af30cc501baf9fe63bbaa51bbdba4e3`;
4. `prompt/SHA256.txt` at SHA-256 `a460d83ce21b6aa3503f46e0665093a02937644776e6bfb2394ede27e474c02a`;
5. `m6/SHA256.txt` at SHA-256 `8a8e18047d59cdd5cb217d4263c1da480a72874d18abd5ceecdcfb473753cac8`;
6. the builder prompt, SHA-256 `b2f4bb4b224689f3a693ea490a7cdd6c08e30ccc4fda022ffe8ddb48393a86a7`, copied;
7. the second launcher printing `codex-cli 0.177.4`, and the second build signed in with ChatGPT;
8. the second governed configuration at `2066eed52bc2d2269050633e2768117fb2f2b98515fd18badb65e6f07139d1cc` before and after its runs, with the 32 features of `DEC-20261213-01` B3 false;
9. the first build untouched, its configuration at `7c3b7e2a863ec3b423de16251a00d7d41a81bdfa56e1bb56ef88e2ae86ec3a78`;
10. no session record of either build naming `/Users/michaeldaley/builds/m6-c1`.

A2. **The start.** I then started the correction's builder session by the setup's line `NEXT`, `cd /Users/michaeldaley/builds/m6-c1 && /Users/michaeldaley/builds/codex-governed-2 -s workspace-write -a on-request`, and pasted the builder prompt as my first message. Codex answered "The 'gpt-6.3-astra' model is not supported when using Codex with a ChatGPT account." It then showed a picker, "Select Model and Effort", offering only GPT-6-Luna and GPT-5.6-Luna. On the drafting assistant's instruction I pressed Esc, chose nothing in the picker, and quit the session with Ctrl-C.

A3. **Its record.** Under `/Users/michaeldaley/.codex-governed-2/sessions` there is one record naming `/Users/michaeldaley/builds/m6-c1`: `2026/12/15/rollout-2026-12-15T00-18-01-01a27822-e1c8-7f21-80a7-4c2ee1b2948a.jsonl`, SHA-256 `2a1ea906587c6bf3a1fe54c2a2ae6de6e652c66813190ca24237437c92178408`. It has 10 lines, started at 2026-12-15T05:18:01.676Z, and its last item is at 05:18:45.587Z. It holds:
1. one message of mine, an item of type `UserMessage`, and no call (the two `message` items of role `user` and the one of role `developer` are not counted, `DEC-20261213-01` Addendum 2 B3);
2. one `turn_context`, at 05:18:44.811Z, naming:
   - the model `gpt-6.3-astra`;
   - approval `on-request` and approvals reviewer `user`;
   - sandbox `workspace-write`, with network access off;
   - the folder `/Users/michaeldaley/builds/m6-c1`.

   It has 13 fields; it holds neither `comp_hash` nor `cyber_access_program`, and for its `multi_agent_version` the check printed `multi_agent_version disabled`;
3. a `task_complete` event that holds an `error` with `codex_error_info`;
4. no item of type `additional_tools`, and no output or reasoning of the model;
5. in every field that names a model, `gpt-6.3-astra`.

The record does not show whether my message reached the service or was refused by Codex before it was sent.

A4. **The model catalog, and the cause.** Codex fetched `/Users/michaeldaley/.codex-governed-2/models_cache.json` at the start of A2, at 2026-12-15T05:18:01Z. That fetch was before my renewal, and the file has SHA-256 `51b4e562587448a4716137f5aa7c073c3176f721b81c8969144ab1bd986da44c`. The file lists only `gpt-reserve`, `gpt-6-luna`, `gpt-5.6-terra`, `gpt-5.6-luna` and `codex-auto-review`, and not `gpt-6.3-astra`.

As I state, my ChatGPT subscription had lapsed, and I have since renewed it. Under the same sign-in, the probe of `DEC-20261213-01` B8 ran both its turns with the model `gpt-6.3-astra` on 2026-12-14 (`DEC-20261213-01` Addendum 2 A2). I read the refusal and the picker as the service's answer to an account that, at that moment, did not have the plan that offers `gpt-6.3-astra`. I do not read them as a change of the second build, its configuration or its harness.

A5. **The check of the folder.** My read-only check `m6-c1-failcheck.sh`, SHA-256 `982d6b6de1a1e127d0fcd476c86145bbc3b7ccaf1d72b8c5d88989644f7061c2`, signed as a text, ran on my MacBook after A2 and ended `FAILCHECK_AS_EXPECTED`. It showed:
1. no process of either build;
2. both governed configurations, at `7c3b7e2a863ec3b423de16251a00d7d41a81bdfa56e1bb56ef88e2ae86ec3a78` and `2066eed52bc2d2269050633e2768117fb2f2b98515fd18badb65e6f07139d1cc`, unchanged;
3. both launchers, both `codex.js` files and both executables unchanged;
4. `/Users/michaeldaley/builds/m6-c1` exactly as the setup left it:
   - mode 700;
   - only `logs`, `m6`, `pr`, `prompt` and `tui`, with `logs` and `pr` empty;
   - `prompt/SHA256.txt` at `a460d83c…` passing over 16 entries, and `m6/SHA256.txt` at `8a8e1804…` passing over 4;
   - `tui` on `build/3b-m6-r1` at `71576fb428c0d50fb0ca4b024adcc42c7f91331f`, tree `ebb62b70f6ebfc0c39bd6455df115feaf4837254`, with no status entry and no stash;
5. no record of the first build naming that folder;
6. the probe record of `DEC-20261215-01` A5 item 1 unchanged at `47206d80e6dd2eb4246ab659a67087f23a31a78096d9e4e1ba8097616839a138`;
7. no folder `/Users/michaeldaley/.codex-governed-2/rules`;
8. the one record of A3, as A3 describes it.

Its section (g) ran the record check of `DEC-20261215-01` A6 item 1, SHA-256 `b7d8fbf98c6e6347017b89bff99d3ed60e937462435095f56237883e571d2574`, read-only, over a copy of that record alone, with the flags of my delivery command. It gave two stops, "HARNESS_STOP: no response_item additional_tools" and "SESSION_STOP: 0 records hold a call", and so `FAILREC_INCOMPATIBLE`.

A6. **What this means for the signed texts.** `DEC-20261215-01` B9 requires each record of the correction to hold at least one `additional_tools` item. B11 has version 3 of my delivery command, SHA-256 `1e275bc5a02731e19a6f97da05b8e84d37923bee46de131a1097e7eaf5fd0f25`, stop unless the record check of A6 item 1 ends `CHECK_OK` over every record whose starting folder is that folder. With the record of A3 present, that check stops on its first stop of A5 whatever the builder does, so version 3 cannot deliver. The record cannot be moved, edited or removed, because it is part of my governed configuration folder's records, which `DEC-20261215-01` B8 and Part D keep.

`DEC-20261215-01` B8 item 2 has no session start in that folder, when the session ends before its final report, "until an act of mine names it and the version of my delivery command that checks the records it makes".

`DEC-20261213-01` B12 items 1 and 4 and its Addendum 2 B5 have the record check and the delivery command of a slice on the second build signed before the act that commissions it. They were signed: `DEC-20261215-01` A6.

A7. **The texts of version 4.** Before signing this addendum I signed, each as a text, and the transfer branch holds them:
1. version 4 of my record check, `record-check-2-slice.mjs`, SHA-256 `b2366a292b34ac789895e41b673ef7f42005d0c5dab08306b600f8b11964c8d3`. It differs from version 3 by a narrow rule, for "a start refused before any model output". It does not stop for want of an item `additional_tools` on a record that, and only on a record that:
   - holds at least one turn;
   - holds only items of the types `session_meta`, `event_msg`, `response_item`, `turn_context` and `world_state`;
   - holds `event_msg` items only of the types `task_started`, `thread_settings_applied`, `item_completed` and `task_complete`;
   - holds `response_item` items only as messages of role `developer` or `user`;
   - holds exactly one `item_completed`, of type `UserMessage`;
   - holds no call;
   - holds no item `additional_tools`;
   - holds an `error` in every `task_complete`, each with `last_agent_message` null or absent;
   - names the model `gpt-6.3-astra` in every field that names a model, and records no reroute, fallback model or switch of model;
   - holds in every turn approval `on-request`, approvals reviewer `user`, sandbox `workspace-write` without network access, and the folder `/Users/michaeldaley/builds/m6-c1`;
   - started before the builder session's record.

   Such a record counts toward the three records of `DEC-20261215-01` B8 item 1, and is printed as such. Every other rule of version 3 applies to every record, the refused ones among them;
2. version 4 of my M6 delivery command, `m6-deliver-4.sh`, SHA-256 `991ba4432ac10806f1b4cff64b0f26bb35dda3171763df2f26506be6f57066b3`, which runs version 4 of the record check in place of version 3 and otherwise checks, pushes and runs as version 3, and copies its record to `transfer/m6/founder-delivery-4/`;
3. my check of the refused record under version 4, `failrec-v4.sh`, SHA-256 `4fe274327eaec7d176a85f90c356f2afd11002c361e3c61cf12295cd32a7fb42`, which reruns section (g) of my check of the folder of A5 with version 4 of the record check, over the record of A3 alone, and ends `FAILREC_COMPATIBLE` when that record passes version 4's narrow rule.

Before signing these texts I ran the check of item 3 over the record of A3, and it ended `FAILREC_COMPATIBLE`.

A8. **The drafting assistant.** A Claude Code session drafted this addendum. It read A1, A2 and A4's cause from what I told it, A3 to A5 from the check's output as I returned it to it, and A6 from the transfer branch at `744bb14f`, with the record check and version 3 of my delivery command at the SHA-256 values A5 and A6 give. Another session of the same kind drafted the texts of A7. That is not an independent review.

## Part B: Founder rulings

B1. **The refused start.** The session of A2 was the correction's builder session, as `DEC-20261215-01` B7 seats it, started as B7 and the setup's line `NEXT` require. It ended before its identity report, before any model output and before any command or tool call, when Codex refused the model `gpt-6.3-astra` that the second governed configuration fixes.
1. Its one message, my builder prompt, is a message of that session with my ChatGPT subscription, which `DEC-20261215-01` B5 item 5 authorizes, whether or not it reached the service.
2. No model and no effort was chosen, as B7 item 1 requires: I left the picker by Esc. The configuration is unchanged (A5).
3. The session ended before its final report, so `DEC-20261215-01` B8 item 2 applies, and B6 is the act it requires.
4. The start is not a halt of the builder's work, a finding, a verdict, a correction round or a deviation of the builder. It adds nothing to M6's count.

B2. **The refused records.**
1. I accept the record of A3, `2026/12/15/rollout-2026-12-15T00-18-01-01a27822-e1c8-7f21-80a7-4c2ee1b2948a.jsonl`, SHA-256 `2a1ea906587c6bf3a1fe54c2a2ae6de6e652c66813190ca24237437c92178408`, as the record of the start of B1.
2. I accept in advance at most one more record of a start of the new session of B6 that Codex refuses in the same way, under B7. Such a record holds what version 4's narrow rule requires, as A7 item 1 states it.
3. Each such record is one that `DEC-20261215-01` B8 item 1 lets stand beside the builder session's record, as a record that holds no call and started before it.
4. `DEC-20261215-01` B5 item 7 leaves such a session to the act that records the correction's verdict. I amend that sentence for these records: I rule on them now. That act records them and does not rule on them again. Any other session that holds no call stays as B5 item 7 leaves it.
5. Nobody moves, edits or removes these records.

B3. **Version 4 of the record check and of the delivery command.**
1. For the correction, the record check of `DEC-20261215-01` A6 item 1, as B11 item 1 runs it, is version 4 of A7 item 1, SHA-256 `b2366a292b34ac789895e41b673ef7f42005d0c5dab08306b600f8b11964c8d3`, and my delivery command of A6 item 4 and B11 is version 4 of A7 item 2, SHA-256 `991ba4432ac10806f1b4cff64b0f26bb35dda3171763df2f26506be6f57066b3`. Version 4 of my delivery command is the version that checks the records of the new session, as `DEC-20261215-01` B8 item 2 requires.
2. `DEC-20261215-01` B9's "the record must hold at least one" `additional_tools` item does not reach a record that version 4's narrow rule accepts. Nor does `DEC-20261213-01` Addendum 2 B5's stop "on a session record that holds no item of A3 item 2". Every other rule of B9 binds every record.
3. Versions 3 of each, `b7d8fbf98c6e6347017b89bff99d3ed60e937462435095f56237883e571d2574` and `1e275bc5a02731e19a6f97da05b8e84d37923bee46de131a1097e7eaf5fd0f25`, are not run for the correction's delivery.
4. `DEC-20261213-01` B12 items 1 and 4 and its Addendum 2 B5 were met before `DEC-20261215-01` was signed, by the texts of its A6. I read them as allowing these versions 4, signed as texts before this addendum, for the correction alone. Everything `DEC-20261215-01` and those texts say of version 3 of each binds version 4, but for the narrow rule.

B4. **The renewal and the sign-in.** I have renewed my ChatGPT subscription (A4). Before the new session, in a plain terminal, while no session on either build runs, I run the second launcher's `login status`. It must say that I am signed in with ChatGPT.
1. If it does not, I sign the second build in again by its `login` form, with my ChatGPT subscription and never an API key, as `DEC-20261213-01` B5 sets it. For this sign-in alone, that live call is read as the sign-in of `DEC-20261213-01` B5 and of the first item of its Part D. Its writes to the sign-in file in `/Users/michaeldaley/.codex-governed-2` are among the own writes that `DEC-20261215-01` B5 item 5 authorizes. Item 1 of Part D of `DEC-20261214-01`, `DEC-20261210-01` and `DEC-20261201-01`, the first item of Part D of `DEC-20261215-01` and its B26 do not reach that sign-in or the `login status` runs of B4.
2. These runs of the second launcher start no session, and they are uses of the second build that `DEC-20261215-01` B5 item 7 permits besides those it names. The second governed configuration must stay at `2066eed52bc2d2269050633e2768117fb2f2b98515fd18badb65e6f07139d1cc`.
3. No command shows which models the catalog offers without starting a session. I accept that the start of B6 may be refused again, as B7 provides.

B5. **The check before the new session.** After B4, while no session on either build runs, I run my check of the folder of A5, `m6-c1-failcheck.sh`, SHA-256 `982d6b6de1a1e127d0fcd476c86145bbc3b7ccaf1d72b8c5d88989644f7061c2`, again, and then the check of A7 item 3. The first must end `FAILCHECK_AS_EXPECTED`, its section (g) giving `FAILREC_INCOMPATIBLE` under version 3 as in A5, and must show:
1. the folder as A5 item 4 describes it, unchanged;
2. the record of A3 alone naming that folder, at its SHA-256, and no other record of either build naming it;
3. both governed configurations, launchers, `codex.js` files and executables, and the probe record, as A5 shows them;
4. nothing under `/Users/michaeldaley/.codex-governed-2/rules`;
5. the check of A7 item 3 must end `FAILREC_COMPATIBLE`.

Any other result halts the correction for my ruling.

B6. **The new builder session.** Under `DEC-20261215-01` B8 item 2, this addendum names one new builder session of the correction. It is the correction's builder session as B7 seats it, in `/Users/michaeldaley/builds/m6-c1`, with the folder, clone and copies that the setup of A1 made.
1. It starts only after the `login status` of B4 and the check of B5. Before it starts I copy the builder prompt again from `/Users/michaeldaley/builds/m6-c1/prompt/builder-prompt-m6-c1-codex-macbook.md` and check that the copy's SHA-256 is `b2f4bb4b224689f3a693ea490a7cdd6c08e30ccc4fda022ffe8ddb48393a86a7`.
2. I start it by the setup's line `NEXT` and paste the builder prompt as my first message, as A2 did.
3. The setup is not run again. It would stop on the folder and on the record, at its lines 37 and 73. For the new session, `DEC-20261215-01` B4 item 2 is met by the setup's run of A1 and the check of B5.
4. Everything in `DEC-20261215-01` binds the new session as it bound the start of A2: B5 items 5 and 8, B7 to B11 as B3 reads them, B24 and Part D. The start and messages of B5 item 5, and Part D items 1 and 2's exception for the correction's builder session, reach it.
5. Its record is the record of the correction's builder session of `DEC-20261215-01` B8 item 1. The records of B2 are the records of that folder that hold no call and started before it.
6. No other session starts in that folder.

B7. **If the model is refused again.** If, when the new session starts, Codex refuses the model `gpt-6.3-astra` again, or shows a model picker, I choose nothing, quit the session, and the correction halts for my ruling.
1. If that session's record is refused in the same way, version 4's narrow rule accepts it, as B2 item 2 accepts it in advance, and the act that records the correction's verdict records it.
2. If it names another model, holds any output of the model, or otherwise falls outside that rule, it is not accepted, and my ruling decides it.
3. Either way, no further session starts in that folder until an act of mine names it.
4. Any other halt of the new session is a halt as `DEC-20261215-01` B24 has it.

B8. **Effect, filing and scope.**
1. This addendum takes effect when I sign it. It is filed unchanged as `docs/decisions/DEC-20261215-01-addendum-1-model-refused.md` by the filing of the act that records the correction's verdict, as `DEC-20261210-01` Addendum 5 was filed by the filing of the act that recorded M6's verdict. Until then the transfer branch holds it, with the texts of A5 and A7.
2. The record check that `DEC-20261215-01` C2 filed, `docs/decisions/DEC-20261213-01-record-check-2-slice.mjs.txt`, stays filed as the text that `DEC-20261213-01` B12 item 1 required before that act. Version 4 of it is filed by the filing of the act that records the correction's verdict. That act names its path.
3. These are new Founder rulings, which Phase 3A plan section 11.3 does not count. The start of A2 and its record are not a finding, a verdict or a correction round.
4. These rulings authorize:
   - no live call other than those of B4 and of the new session of B6;
   - no session on either build other than that session;
   - no change of either build, its launcher, its configuration folder or its configuration, other than the own writes of `DEC-20261215-01` B5 item 5 and the sign-in of B4.
5. Beyond B1 to B7, nothing in `DEC-20261215-01`, `DEC-20261213-01` and its addenda, or `DEC-20261210-01` and its addenda changes.

## Part E: Signature

Signed:

— Michael Daley

Date: 2026-12-15

Actor-Id: founder
