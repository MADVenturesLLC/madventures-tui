DEC-20261210-01 Addendum 2: the governed configuration that M6's builder runs in

> **Status:** ISSUED
> **Repository:** `MADVenturesLLC/madventures-tui`
> **`origin/main` when drafted:** `b8e39d52dcf85839332acfc612ebe8e6dcc109e5`
> **Amends:** how `DEC-20261210-01` B17 item 1, B19, B20 item 1 and the item of its Part D that bars a change to my governed configuration are read for M6; how the item of `DEC-20261201-01` Part D that bars a change to my governed configuration, and its Addendum 1 B5, are read for the three lines of A2; and my M6 setup command, SHA-256 `e0470cbf6a58a6b500d92dbcd4fbc241bac004ff3b856419356ea0d8e5ac279b`, which B3 replaces

I, Michael Daley, Founder of MAD Ventures, rule as follows.

## Part A: Basis

A1. **The stops.** On 2026-12-12 I ran my M6 setup command, SHA-256 `e0470cbf6a58a6b500d92dbcd4fbc241bac004ff3b856419356ea0d8e5ac279b`, from transfer commit `7a8c70b261c6b3bbb57200d0dbd3634e623d681c`, on my MacBook, in a terminal that is not an agent session. It first stopped because its count of processes naming Hermes was 3. `launchctl bootout` of Hermes's launch agent answered "Boot-out failed: 5: Input/output error", and I quit the Hermes app. On the second run the count was 0. The command then stopped with "the governed configuration is not d97ca562845df7c5f5428e6ba97773e4036e86b7075d03deced0dc51c6adbfd4 of Addendum 1 B5", after its checks of the launcher, `codex.js` and the governed executable, and before the line that begins making the builder folder. Neither run made anything.

A2. **What the file holds.** My read-only check of 2026-12-12 found that `/Users/michaeldaley/.codex-governed/config.toml` has SHA-256 `ff6ec0e8d58d89ec66971b253d7db6cfc390908069b19b44257728dab8c9cc66`, 32 lines and 848 bytes, mode 600, last changed at 2026-12-07T18:07:32-0500. Against the configuration that `DEC-20261201-01` Addendum 1 B5 made, SHA-256 `d97ca562845df7c5f5428e6ba97773e4036e86b7075d03deced0dc51c6adbfd4`, 29 lines and 805 bytes, it differs only by three lines added at its end: an empty line, `[tui]` and `screen_reader_detection_done = true`. Every line of that configuration is present unchanged and in order.

A3. **When it changed.** The governed folder holds one session record, `rollout-2026-12-07T18-07-37-01a252c3-4121-7c93-9082-49267cc7dba1.jsonl`, whose starting folder is `/Users/michaeldaley/builds/h3-r1`: the record of H3's second builder session, which `DEC-20261210-01` A6 item 2 names. The file changed at 18:07:32; the record began at 18:07:37. My H3 second-session setup command, SHA-256 `bb645a4be09882517cf8f1840989754242d291594d65b50a8b52ef865ff0719f`, which stops before it makes the builder folder unless the file is `d97ca562845df7c5f5428e6ba97773e4036e86b7075d03deced0dc51c6adbfd4`, made that folder before I started the session, as `DEC-20261210-01` A4 records; so the file was still `d97ca562845df7c5f5428e6ba97773e4036e86b7075d03deced0dc51c6adbfd4` when that command ran. No entry directly in the governed folder, and no session record, shows a time after 2026-12-07T22:25:40-0500.

A4. **What the lines are.** I read them as the governed Codex 0.167.0 recording, when its terminal interface first started, that it had checked for a screen reader. By their text they set no feature, sandbox, approval, model, reasoning effort, MCP server, plugin, sign-in method or web search setting. Each turn of that session recorded the approval setting on-request, the reviewer user and the sandbox workspace-write, as `DEC-20261210-01` A6 item 2 records. This reading rests on the text of the lines and on the times of A3. It has not been checked against the Codex source.

A5. **The texts it touches.** My M6 builder prompt, SHA-256 `e83adc1506ee0ab713a87ac6f1fba63bf4004c675ce81f3c560200611ef3b9f3`, names no SHA-256 of the governed configuration. My M6 setup command of A1 pins `d97ca562845df7c5f5428e6ba97773e4036e86b7075d03deced0dc51c6adbfd4`, and stops while any process names Hermes. Part D of `DEC-20261210-01`, like Part D of `DEC-20261201-01`, bars any change to my governed configuration. My M6 setup command uses no `decivantiq` credential: it reads `MADVenturesLLC/madventures-tui`, which is public, as its download in A1 without a credential shows, and its commits carry the identity `daley40-lab`. `DEC-20261129-01` B14, which `DEC-20261210-01` B19 applies to M6, has a guarded command of mine that uses no `decivantiq` credential count Hermes's processes, record the count and not stop for it; `DEC-20261201-01` Addendum 1 B9 requires the stop of Hermes by its launch agent before a guarded command of mine that uses that credential.

A6. **The drafting assistant.** A Claude Code session drafted my M6 setup command, the read-only check of A2 and this addendum, and read A1 to A3 from the outputs I returned to it. The reading of A4 is its own. A fresh agent of the same kind checked the drafts. That is not an independent review.

## Part B: Founder rulings

B1. **The configuration of B20 item 1.** The governed configuration in which M6's builder runs is `/Users/michaeldaley/.codex-governed/config.toml` as it stands, SHA-256 `ff6ec0e8d58d89ec66971b253d7db6cfc390908069b19b44257728dab8c9cc66`: the configuration `DEC-20261201-01` Addendum 1 B5 made, with the three lines of A2, which neither I nor any command of mine added, and which I read under A4 as the governed Codex's. For those three lines alone, I read the item of Part D of each act that bars a change to my governed configuration as not reaching a change I neither made nor directed, and I accept it. Nobody edits or restores the file.

B2. **H3's record.** From 2026-12-07T18:07:32-0500, five seconds before its record began, H3's second builder session ran with the file at the content of B1. I record that here. It changes no record, finding or verdict of H3, and no filed text is edited for it.

B3. **The setup command.** My M6 setup command of A1 is replaced by my M6 setup command with SHA-256 `08c4bcfdf2709a2d03b39495ada590afa25c97d498170aef79e22347e634757f`, which the transfer branch holds as `transfer/m6-setup.sh` before I run it. It differs from the first only on four lines: the pin of the configuration, `ff6ec0e8d58d89ec66971b253d7db6cfc390908069b19b44257728dab8c9cc66` in place of `d97ca562845df7c5f5428e6ba97773e4036e86b7075d03deced0dc51c6adbfd4`; the two lines that name the pin's source; and the line that counts Hermes's processes, which now records the count and does not stop for it, as B5 says. Any other SHA-256 of the file stops it before it makes the folder. My M6 builder prompt stands unchanged.

B4. **My delivery command.** In its check under B17 item 1, my delivery command for M6 records the SHA-256 of the governed configuration. If the file is not `ff6ec0e8d58d89ec66971b253d7db6cfc390908069b19b44257728dab8c9cc66`, the command shows how it differs from the text of B1, the configuration of `DEC-20261201-01` Addendum 1 B5 followed by the three lines of A2, with the value of every line whose key name contains, in any case, token, key, secret or password masked, and stops before the push; the next step is mine. The check of each turn's approval, sandbox, reviewer, model and effort under B17 item 1 is unchanged.

B5. **Hermes.** As `DEC-20261129-01` B14, which `DEC-20261210-01` B19 applies, provides, my M6 setup command of B3, which uses no `decivantiq` credential, counts Hermes's processes, records the count and does not stop for it. Before my delivery command for M6, which uses that credential, I stop Hermes by its launch agent as `DEC-20261201-01` Addendum 1 B9 requires, and the command stops while any process names it. If the launch agent is not loaded, as the error of A1 may show, quitting the Hermes app so that the command's count is 0 meets that requirement.

B6. **Effect, filing and scope.** This addendum takes effect when I sign it. It is filed unchanged as `docs/decisions/DEC-20261210-01-addendum-2-governed-configuration.md` by the filing of the act that records M6's verdict; until then the transfer branch holds it. These are new Founder rulings, which Phase 3A plan section 11.3 does not count. They authorize no live call and no change of a feature, model, effort, sandbox, approval, MCP server, plugin or sign-in, of the launcher, of the governed build or of the Bun runtime. Nothing else in `DEC-20261210-01` or `DEC-20261201-01` changes.

## Part E: Signature

Signed:

— Michael Daley

Date: 2026-12-12

Actor-Id: founder
