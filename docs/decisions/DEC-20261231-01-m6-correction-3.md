FOUNDER-ACT-20261231-M6-CORRECTION-3: the third correction of Phase 3B slice M6's candidate commissioned, to connect each governed child to its PTY host by three pipes and no terminal, and to print why a start failed, after M7's second attempt stopped at re-attestation on my Ubuntu PC, as work of M6 counted in M6's own count

> **Status:** ISSUED. It is signed only after the three texts of A8 are signed.
> **Number:** DEC-20261231-01
> **Repository:** `MADVenturesLLC/madventures-tui`
> **`origin/main` when drafted:** `3e7fa811c28f87aa9ae2b7b3f55ee76b36f8580b` (the merge of pull request 274), confirmed live on 2026-12-31 by the check C3 records
> **Governs:** `DEC-20261229-02` B2 item 1 and `DEC-20261227-01` B18 item 4, as the act that commissions the change of the candidate; `DEC-20261215-01` B8 item 2, B11's last sentence and B17 item 4; `DEC-20261108-04` C7, for this correction; Phase 3A design §7.4, for the changes of B10 to B12; the third correction of M6 on `build/3b-m6-r1` and pull request 264; the filing of this act; `docs/verification/phase-3a-correction-rounds.md`
> **Amends:** Phase 3A design §2.1 step 6 of the transactional build, §3.1, §3.3 item 6, §3.6 and §9.7, and `DEC-20261123-01` Addendum 2 B1 to B3 and `DEC-20261103-01` B6 item 3, each as B11 says; for the paths and tests of B15 alone, `DEC-20261108-04` Part C, Part D items 1 and 4 and the fourth bullet of its Part E; for this correction alone, `DEC-20261228-01` B2, B4 to B9, B12, B13 and B16 to B19 and its Addendum 2 B1 to B4, as B4 to B9 and B14 to B18 read them; the last sentence of `DEC-20261210-01` B26, as B13 says; and the items of Part D that B20 and C2 name, for what they name and nothing else.
> **Read with:** my Halt Ruling of 2026-12-31 (A3); `DEC-20261229-02` B2, B6 and Part D; `DEC-20261229-01` B4 to B8 and Part D; `DEC-20261228-01`, with its Addenda 1 and 2; `DEC-20261227-01` B2, B8, B17, B18 and Part D; `DEC-20261215-01` B4 to B24; `DEC-20261210-01` B26 and B27; `DEC-20261123-01` B21, and its Addenda 1 and 2; `DEC-20261108-01` B9 item 2 and B12; `DEC-20261108-04` B4, C7 and Parts D and E; `DEC-20261015-05` B3 and B7; Phase 3A design §2.1, §3.1 to §3.6, §7.3, §7.4, §9.7 and §9.8; Phase 3B plan §1 item 1, §2A to §2C and §3 M6 and M7

I, Michael Daley, Founder of MAD Ventures, rule as follows.

## Part A: Basis

A1. **What earlier texts leave to this act.** `DEC-20261229-02` B2 item 1: "Any change to the candidate makes a new head, and all of them repeat at it, under a new act of mine." `DEC-20261227-01` B18 item 4 returns a failure of the candidate to me. Phase 3A design §7.4 has a builder stop and obtain my approval before "weakening or replacing PTY containment" or "changing stable CLI names, errors, exit codes, JSON shapes". Its §3.6 says: "No pipe-based fallback is allowed. Failure stops the PTY implementation and produces an evidence report for evaluating alternatives." Its §9.7 says: "Any alternative requires a stop, a written evidence report, and a new Founder-approved design amendment." The stop is my Halt Ruling (A3), the written evidence report is A4 to A6, and the amendment is B11.

A2. **The candidate.** `build/3b-m6-r1` is at `b22909b96b5a6066769430e40e2486da18884498`, root tree `23724728609678f8fdf8d149cf908c6fa84fca0b`: seventeen commits on `998bf121e7b83aeca6ed9c84618ccc632760dc82`, the fourteen of `DEC-20261228-01` A2 and the second correction's three (`DEC-20261229-01` A1 item 2). Pull request 264 is an open draft at that head. It carries three verdicts, each PASS: comments `7714518725`, `7757016351` and `8192190471`. M6's count stands at zero correction rounds (`DEC-20261229-01` B5). Bare `bun test` at the head gave 2279 pass and 0 fail across 206 files on both certification hosts (its A3 item 4).

A3. **M7's second attempt.** As I state:
1. on my Ubuntu PC every step up to the capability records passed at that head. Run 1 started on 2026-12-30 at 21:52:24 UTC and did not pass: `start` ended with status 1 and wrote `Start failed (start_component_failed): reattest.` Its record is `m7-ubuntu-runs-20261230T215224Z`, manifest SHA-256 `f286408b759060f5bde00ff59785a54d46d129e77e4888d455e930d95e7ddbff`;
2. my command `m7-ubuntu-stdin-check-r1.py`, SHA-256 `3d40650a5a5b05e9686a10d4b3939098e547b37c8dc0f02f829ff0fa40b065c3`, then passed there with no live call: record `m7-ubuntu-stdin-check-20261230T231143Z`, manifest SHA-256 `b202409717ddbb3c3205594c3534c9bb918e5f52dac8c917b0c32849ee36d939`;
3. I signed my Halt Ruling, 3,007 bytes, SHA-256 `85b0d63d7a1dc07f44d8f0fd9651a4e573a4220d17399f9d1a05e224c5470cf3`, on 2026-12-31. It halts M7 at that head on both hosts. No run was made on my MacBook.

A4. **The cause.**
1. At the head, `spawnGoverned` in `packages/pty-host/src/terminal.ts` (lines 53 to 86) makes one `Bun.Terminal` and gives it to the child as its input, its output and its errors. The registry starts Claude Code with `--print`, `--input-format stream-json` and `--output-format stream-json`. Claude Code 2.1.325 refuses a terminal there: `Error: Input must be provided either through stdin or as a prompt argument when using --print`, and exits 1. The attester reads that line as `attestation_malformed`, and the build stops at `reattest`. My check showed the refusal on the host.
2. madv-surface takes a terminal and a pipe alike, and reads its input line by line while it stays open, on either.
3. The test stand-ins hid it. They took a terminal on their input as the sign of a live session, where the real program refuses one.

A5. **A second defect in the same place.** A terminal passes at most 4,095 bytes of one line on Linux and drops the rest without a word. Each prompt typed in the TUI goes to the child as one line of JSON, so a longer one would arrive cut. On macOS the documented limit is 1,024 bytes; nobody has tested it there.

A6. **What the trials showed.** The drafting assistant tried the change in its own Linux container, in copies of the candidate's tree, with the official Bun 1.4.2, revision `744846f844374847c902b5e7fd59b4342a51ef99`. It is no certification host, and nothing here is evidence of the correction.
1. With pipes, the real Claude Code 2.1.325, with no login and no network, read the attestation prompt and one of 100,000 bytes, and answered each in JSON; ended by `SIGTERM`, it closed both of its streams at once. A rehearsal of M7's Runs 1 to 3, with stand-ins of which Claude Code's refuses a terminal, passed end to end.
2. Of the 206 test files, all but one passed once the tests of B15 items 4 and 5 no longer needed a terminal. The one, `packages/tui-chaos/test/review-corrections.test.ts`, fails in that container without the change too. Every process test under `test/phase3a/adversarial/` passed, so the child's process group, the lifeline and the two kill paths hold without a terminal.
3. On Linux under that official Bun, the host's path for a child that ends by itself passed only with pipes. With a terminal it needs the fix that `DEC-20261013-03` A4 names, which the build of its B2 item 2 carries.
4. A plain version of the change had two faults that B10 rules out. When a child ended with input unread, the late write error ended the host. And a process that had left the child's group, holding a stream open when the host ended the child, went unnoticed, as it does with a terminal today. The drafting assistant's own remedy in `terminal.ts` alone then left the host running for as long as such a process lived when the child had ended by itself. Plato found that, and the change of `main.ts` in B10 item 3, which it proposed, ended both cases at the bound.
5. It wrote its own version of the twelve tests of B14 and made the eleven breaks: every test passed, and each break failed the test B14 gives it. They are no part of the correction, and the builder does not get them.
6. Nothing was tried on macOS, and no model answered through any version.

A7. **My choices.** On 2026-12-31 I decided:
> 1. Design P (three pipes, no terminal) for both surfaces, with a narrow Founder amendment to Phase 3A design §3.6, §3.1 (resize acknowledged as a no-op), and build step 6 for non-interactive `stream-json` surfaces (preserving gap-free `hash` -> `exec`, `detached: true` process-group containment, and draining both `stdout` and `stderr` pipes before settlement).
> 2. Keep `stderr` fail-closed (routed to the same output channel).
> 3. Require the zero-call real offline Claude Code host test before M7 restarts (on both Ubuntu and macOS if feasible).
> 4. Include printing the sanitized failure `detail`/`cause` in `start` (closed-enum values only).
> 5. Also include fixing the `inert()` early-return bug in the next revisions of the Ubuntu and MacBook runs commands.

The fifth is about my commands and not the candidate; B19 item 1 places it. On the same day I accepted the seven choices of the drafting assistant's note to the first draft, SHA-256 `4db88f8b5c5d422787c06558c99425f6a5857293cfd23a1e36a1adebbe6f64aa`, and had Plato's findings on that draft folded in.

A8. **The texts of `DEC-20261213-01` B12, for this correction.** Before signing this act I signed, each as a text, and the transfer branch holds them: the setup command `m6-c3-setup.sh`, SHA-256 `b983dc14ca7a1bbc6a9442568dd810cf389f8317a37870fa135ec611172e14df`; the builder prompt `builder-prompt-m6-c3-codex-macbook.md`, SHA-256 `403adcb552dee90ebf591e33e4b16c6b3e9ae76e23d5a861ba474699e45a161b`; and version 7 of my M6 delivery command, `m6-deliver-7.sh`, SHA-256 `ed59b016a3fcf5b7ffa4774a851b57040f221df4b6ec17663b61810b80b1daaa`. Version 4 of my record check, SHA-256 `b2366a292b34ac789895e41b673ef7f42005d0c5dab08306b600f8b11964c8d3`, is used unchanged.

A9. **The drafting assistant.** A Claude Code session drafted this act. It read A2 from the acts it names; A3 from what I told it; A4 item 1, A5 and the lines of B10 to B15 from its own exact copy of the candidate's tree; and it made the trials of A6. Under my authorization of 2026-12-31 it made the check C3 records, read-only and on `MADVenturesLLC/madventures-tui` and `MADVenturesLLC/FounderOS` alone, which also confirmed live the `main` of the header and that pull request 264 is an open draft at the head of A2. It checked its rulings against the acts and clauses each one names, as `DEC-20261015-05` B7 requires. That is not an independent review.

## Part B: Founder rulings

B1. **M6's third correction commissioned.** This act commissions it on `build/3b-m6-r1`, continuing from `b22909b96b5a6066769430e40e2486da18884498`, under `DEC-20261108-04` B4 item 4 and C7. Its deliverables are the pipes of B10 and the printed cause of B12, with the tests of B14, under the clauses B11 amends. It starts on this act once it is on `main`. Task-level detail beyond B10 to B15 is the builder's, in its build log. The candidate commit stays `fb08c6fce2516fd2a96bf9f15b894fcda1d8bfe9`. Pull request 264 stays a draft and is not merged in this correction, and M7 does not start again on this act.

B2. **A correction of M6.** `DEC-20261228-01` B2 holds for this correction too: it is work of M6 and not a slice, and M6's binding base stays `998bf121e7b83aeca6ed9c84618ccc632760dc82`.

B3. **Counting.** The correction adds no round. The terminal is what Phase 3A design §3.6 required, and none of the three verdicts of A2 found against it. Replacing it is a new Founder ruling made after M6's implementation, which its §7.3 does not count. This correction's Tier-2 verdict counts under rubric milestone 9, in M6's own count, which stands at zero; a FAIL, or a verdict with a SUBSTANTIVE finding, is round 1 of that count.

B4. **What carries over.** `DEC-20261228-01` B4 to B9, B12, B13 and B16 to B19 bind this correction as they bound the second, each read with this table and with B5 to B9 and B13 to B18 here. Where they differ, this act governs.

| There | Here |
|---|---|
| the starting head `cefbef52bdc17b7b10d2292dbf88ae91d7a8922d`, and the fourteen commits | `b22909b96b5a6066769430e40e2486da18884498`, and the seventeen of A2 |
| the folder `/Users/michaeldaley/builds/m6-c2` | `/Users/michaeldaley/builds/m6-c3` |
| the Actor-Id `session:codex/3b-m6-c2` | `session:codex/3b-m6-c3` |
| `/Users/michaeldaley/builds/m6-c1/pr`, with its two hashes | `/Users/michaeldaley/builds/m6-c2/pr`: `pr-title.txt`, SHA-256 `708cbf6ae63768cf1d3434b81d04dee2238357d108271e5f6317372b8284eb3e`, and `pr-body.md`, SHA-256 `a9d11bd7ef0fda0339770830eb0726ff1a87da7179360219058ff9df01be272a` |
| its setup command, its builder prompt, and version 5 of my delivery command | those of A8 |
| its B10, B14 and B15 | B10 and B12, B14, and B15 here |
| its B8: no file under `apps/madbridge/src/tui/` changes | only `live/composition.ts` changes there, for B12, and nothing the TUI shows |
| its build log | `docs/verification/phase-3b-m6-correction-3-build-log.md` |
| the floor of 2274 pass across 206 files | 2279 pass and 0 fail across 206 files |
| comments `7714518725` and `7757016351` | those two and `8192190471` |
| the three session records of its B7 | those three and `rollout-2026-12-28T17-18-58-01a2bebc-40cb-7050-a170-73ea91da2d14.jsonl` |

B5. **The builder.** Governed Codex 0.177.4 on the second governed build, with the model `gpt-6.3-astra` and the configuration SHA-256 `2066eed52bc2d2269050633e2768117fb2f2b98515fd18badb65e6f07139d1cc`, on the terms of `DEC-20261228-01` B5 and B6. I change no setting inside Codex before or during the session, its effort and its speed among them, because a change there writes that file (its Addendum 1 A2). My setup command checks the file before the session, and my delivery command after it.

B6. **What may run.** `DEC-20261215-01` B18 binds this correction unchanged: nothing runs `start` in a way that reaches `runPurePreflight`, and nothing launches or probes a real surface's executable; my trial of B17 is no part of the build. The tests of B14 run the PTY host and its children with stand-ins under disposable folders. The builder, the tests and the reviewer get nothing of a real capture; the one line of Claude Code quoted in A4 is a message of the program and may be used. No test waits out a deadline in real time: a test of the bound of B10 item 3 gives a small one through the parameter `makeSessionCloser` has for it. A test of rows 11 and 12 of B14 may call `startCommand` with `composeLiveSession` replaced by a stand-in's answer, or `composeLiveSession` with the supervisor's functions replaced, so that `runPurePreflight` is not reached and no host is started; I read `DEC-20261210-01` B27 to allow that.

B7. **The delivery.** Version 7 of my delivery command does for this correction, in the same order and stopping at the first failure, what `DEC-20261228-01` B9 has version 5 do. It pins the configuration of B5 and copies its record to `transfer/m6/founder-delivery-7/`.

B8. **The review.** As `DEC-20261228-01` B18 has it: a fresh Gemini session in Antigravity, reviewer id `antigravity`, that took no part in the reviews of A2's three verdicts, under a review prompt and a review setup command I sign after the delivery. B1 to B4 of its Addendum 2 hold for this review, read with `/Users/michaeldaley/builds/review-m6-c3`, the paths of B15, the breaks of B14 and `transfer/m6/review-c3/`. The act that records the verdict follows.

B9. **The order of the commits.** After the seventeen commits of A2, which do not change: the build log's first commit; the pipes of B10 with their tests and the changes of B15 items 4 and 5; the printed cause of B12 with its tests; and the build log's closing commit. `DEC-20261228-01` B12 governs later correction commits and what happens after the final report.

B10. **The first deliverable: three pipes.** `spawnGoverned` in `packages/pty-host/src/terminal.ts` changes, and `packages/pty-host/src/main.ts` for item 3 alone, so that:
1. **the start.** The child's input, output and errors are each a pipe of `Bun.spawn`, and no terminal is made. The path, the arguments, the environment and `detached: true` stay, so the child leads its own session and process group as now. `launch.ts` does not change, so nothing comes between the hash and the start of the program;
2. **the output.** The bytes of both streams go to the one reader as they come, each stream's own in order. What a child writes to its errors therefore still reaches the attester and the monitor, and a line there that is no event of its protocol still ends the session;
3. **the end.** The session's output counts as ended only when both streams have ended, so what a child wrote last on either is delivered before `drained`. That holds also when the host has ended the child. For it, `makeSessionCloser` in `main.ts` no longer closes the terminal before it waits (lines 452 to 458): it waits for both streams to end, for at most the bound it has, `PTY_CLOSE_WAIT_MS` of 3,000 ms (line 141), and closes afterwards in every case, whether the host ended the child or the child ended by itself (lines 479 to 487). `close()` lets go of both streams at once. So if another process still holds a stream open after the child is gone, the host writes its diagnostic, publishes neither `drained` nor `exited`, and ends with a status other than 0. A read error on either stream while the child runs is contained as one on the terminal is now;
4. **the input.** Every byte arrives, in order, whatever the length of a line. A write that fails at once throws, so that `main.ts` contains the child as it does now. One that fails later, because the child ended or closed its input with bytes unread, is not an unhandled error and does not end the host, and each write after it throws;
5. **a resize.** The host accepts, checks and acknowledges the frame as now. It has no effect on the child;
6. **unchanged.** Everything else in `main.ts`, and `launch.ts`, `frames.ts`, `signals.ts` and `index.ts` of that package; the frames; every deadline; and the names `terminal`, `ptyClosed`, `PtyReadError`, `pty_input` and `pty_resize`, which other files use. The comments of `terminal.ts`, and those of `main.ts` on the lines of item 3, say what the code now does; comments elsewhere that speak of a PTY stay.

B11. **The clauses amended.**
1. For Claude Code and madv-surface, the two surfaces the registry starts non-interactively with `stream-json` on their input and output:

   | Text | Read as |
   |---|---|
   | §2.1, step 6: "then launch that exact artifact in a new PTY/process group" | then launch that exact artifact on three new pipes, in a new session and process group |
   | §3.1: "resize the PTY" | accept and acknowledge a resize, which has no effect on a child on pipes |
   | §3.3, item 6: "The host creates the PTY/session/process group and launches the child." | The host creates the child's three pipes, its session and its process group and launches the child. |
   | §3.6: "No pipe-based fallback is allowed." and §9.7: "or a pipe fallback is not an implementation choice" | The three pipes of B10 are the approved design. No other pipe-based design is allowed. |

2. The host starts every child in that one way. For a surface that needs a terminal, §3.6 and §9.7 stand as written, and this host does not start one until an act of mine rules on it. Where the design, a plan or an act says PTY of a child of the two surfaces, it is read with item 1. The process group, the lifeline, the termination ladder, the deadlines of §9.8 and the spike's record do not change.
3. `DEC-20261123-01` Addendum 2: the change of its B1 item 1 leaves the code with the terminal, and with it the break of its B3 item 2, since a pipe has no echo; lines 309 and 335 of its B1 item 2 change as B15 says; and the limitation its B2 has the evidence state reads: the child has no terminal, so none echoes. An echoed line that reaches an attester still fails, and the test of its B3 item 1 stays.
4. `DEC-20261103-01` B6 item 3: the child reports no resize any more, so that test waits for the echo of the accepted input alone. Every assertion that nothing refused reaches the child stays.
5. The design's own text is not edited in this correction. These readings take effect in code at this correction's head and reach `main` with the merge of M7; whether the file is then edited is for the act that merges it.

B12. **The second deliverable: why a start failed.** When the live session cannot be composed, `start` prints after the component what it knows, from closed lists alone:
1. for a failure of preflight, its `PreflightFailure`; for a failure of the build, its `BuildFailureCode`; and, when a live surface ended the build, the surface's name and the cause, one of the values `liveFailureCause` can return (`packages/supervisor/src/build.ts` lines 152 to 160). The stop of A3 would read: `Start failed (start_component_failed): reattest, reattestation_failed, claude-code, attestation_malformed.`;
2. with `--json`, the same values as `failure`, `surface` and `cause`, after the three fields that are there now, which do not change. When nothing more is known, both forms stay as they are. No exit status changes;
3. it never prints an execution id, a path, a model, a byte of a child's output or the text of an error, and a surface or cause outside those lists, which `composition.ts` writes out, is left out;
4. `build.ts` does not change, because `test/phase3a/harness-separation.test.ts` pins it. The surface and the cause come from the end of the detail the build already returns, where that file writes only values of those lists.

B13. **The head.** I amend the last sentence of `DEC-20261210-01` B26, as `DEC-20261228-01` B12 amended it: the head of the branch at this correction builder's final report, as my delivery command of B7 pushes it, is the candidate head that M7 runs.

B14. **Tests and breaks.** New tests, each named for what it proves and shown failing on its break, under the rules of `DEC-20261123-01` B21 and its Addendum 1:

| | The test proves | A break it must catch |
|---|---|---|
| 1 | the child has no terminal on its input, output or errors, and leads its own process group | K1: the terminal of the starting head |
| 2 | with a Claude Code stand-in that refuses a terminal in the words of A4, both surfaces attest | K1 |
| 3 | a line of 100,000 bytes arrives whole | K1 |
| 4 | a child that closes its output, and then writes to its errors and ends, loses nothing of either before `drained` | K2: the end taken from the output stream alone |
| 5 | with a child the host ended, `main.ts` closes only after both streams have ended | K3: the close before the wait put back |
| 6 | with a process outside the group still holding a stream, there is no `drained` and no `exited`, and both streams are let go after the bound, once with a child the host ended and once with one that ended by itself | K4: a `close()` that does not let go |
| 7 | when a child ends with input unread, the host publishes `drained` and `exited`, ends with 0 and writes nothing to its errors | K5: the late failure of a write left unhandled |
| 8 | input to a child that has closed its input contains the child | K6: the immediate failure of a write swallowed |
| 9 | a line of text on Claude Code's errors ends its attestation as `attestation_malformed` | K7: the errors ignored |
| 10 | a resize is acknowledged, and the input after it arrives | K8: a resize that throws |
| 11 | `start` prints the values of B12 in both forms, for a failure of preflight and for a cause of a live surface, and what it prints now when nothing more is known | K9: the cause left out |
| 12 | `start` prints no execution id, and a surface or cause outside the lists is left out | K10: the build's detail printed whole; K11: the lists not checked |

B15. **Paths.** The correction changes only these. This item is the amendment plan §1 item 1 requires for each of them outside plan §2's list or preserved by it, and it amends `DEC-20261108-04` Part C, Part D items 1 and 4 and the fourth bullet of its Part E for them, as `DEC-20261123-01` Addendum 2 B4 did for the echo.
1. `packages/pty-host/src/terminal.ts`, for B10; and `packages/pty-host/src/main.ts`, for B10 item 3 in `makeSessionCloser` (lines 436 to 458 and 479 to 487), with the comments on it at lines 133 to 140 and 709 to 724, and nothing else in it.
2. `apps/madbridge/src/tui/live/composition.ts` and `apps/madbridge/src/commands/start.ts`, for B12 and nothing else.
3. New: `packages/pty-host/test/child-streams.test.ts` and `test/phase3b/m6-correction-3.test.ts`, for B14, and the build log of B4.
4. Nine test helpers, so that a stand-in no longer needs a terminal: `test/phase3a/fixture-adapters.ts`, whose raw mode and window size run only on a terminal; and `test/phase3b/stand-in.ts`, `end-stand-in.ts`, `m4-stand-in.ts`, `transport-stand-in.ts`, `unbridged-stand-in.ts`, `scenarios.ts`, `m2-offline.ts` and `transport.ts`. Each tells a live session from a probe by a fact that holds on both hosts and lists no process, such as that a live child leads its own process group, which signal 0 to that group shows, and never by a terminal. Claude Code's stand-in for a live session refuses a terminal in the words of A4.
5. Five existing test files, in these lines alone:

   | File | Lines at the starting head | Change |
   |---|---|---|
   | `packages/pty-host/test/main-guard.test.ts` | 309, 335 | the line end is `\n` |
   | `test/phase3b/pty-input-echo.test.ts` | 41, 47 | the same |
   | `test/phase3a/environment-equality.test.ts` | 18 | the same |
   | `test/phase3b/dispatch.test.ts` | 14 | the child reports the bytes and no window size |
   | `test/phase3a/harness-lifecycle.test.ts` | 25, 26, 83 to 96, 183 to 190 | the line end; the resize is acknowledged, changes nothing and is followed by input that arrives; the refused resize is still refused |

   The test at line 83 of the last file may take a name that says what it now proves. Every other test of the starting head stays under its file and name, unchanged.
No other path changes, `packages/supervisor/`, the adapters, `packages/broker/`, `packages/protocol/`, the golden files, every manifest and `bun.lock`, `.github/` and `docs/decisions/` among them. A break may touch a file outside these paths and is restored before the next commit. No dependency and no test-only seam in production code is added.

B16. **Evidence.** The build log follows `DEC-20261228-01` B16 in its form, records the diff of each existing file it changes, and states as limitations: that no real surface ran through the changed host in this correction; that A6 is the drafting assistant's trial and no evidence; that a child has no window size any more; and that a read error on a stream which the host sees before the exit of a child that no longer runs is taken as its end, as `main.ts` takes one on the terminal now (lines 555 to 563).

B17. **The offline trial of the real program.** M7 does not start again before this has passed at this correction's head, after its delivery:
1. **what it is.** One guarded command, which I sign as a text and run as `madgov`, starts the real Claude Code 2.1.325, at the SHA-256 my acts pin for that host, through the candidate's own PTY host, in a new empty configuration folder with no login. It sends the attestation prompt, and a line longer than 4,095 bytes, and ends the session;
2. **what passes.** Claude Code reads both, answers with `system/init`, an assistant event and a result, writes nothing that is not JSON, and the host ends with `drained` and `exited`. That no model answered is expected;
3. **no live call.** Before it starts the program, the command confirms that no login can be reached from there, or that the network is closed to it. It counts no call and uses no key;
4. **where.** On my Ubuntu PC it must pass. On my MacBook it must pass too, if item 3 can be shown there, the login keychain included, without a change of my configuration. If it cannot, the new act for M7 says so and I rule there on what takes its place;
5. **a failure** returns to me. It is not a verdict and adds no round.

B18. **Halts.** `DEC-20261228-01` B19 governs, read with B4. The correction also halts when: `main.ts` would have to change beyond B15 item 1; `build.ts` or another path outside B15 would have to change; a test of the starting head outside B15 item 5 fails or would have to change; a child would need a terminal; or a process test under `test/phase3a/adversarial/` fails.

B19. **What this correction does not take.**
1. Everything for M7's next act and its commands: the clone and the records at the new head, how the 32 calls marked on my Ubuntu PC count, the ceilings, the window, and my M Plan key on both hosts. In the next revision of the runs command for each host, its function `inert` returns as soon as a step has failed and sends no key after it (A7, the fifth).
2. The certification runtime of `DEC-20261013-03` B2, which stays, though A6 item 3 bears on it.
3. An answer of a real model through the pipes, which M7's runs show first.

B20. **What earlier bars do not reach.** An item is named by its place among the first-level bullets of its Part D. These do not reach the builder session of B5, its commits within B15, their push and the update of pull request 264 by B7, the review of B8, the trial of B17, or the filing of C1, and bind everything else as they did:
1. the items `DEC-20261228-01` B5 item 3 and its Addendum 2 B1 to B4 name, for what those name, read with B4 and B8;
2. of `DEC-20261228-01`, the first, second, third, fifth and seventh, with its B21, its Addendum 1 B6 and its Addendum 2 B5 on what they do not authorize;
3. of `DEC-20261229-01`, the first, second and fifth, with its B8 on every session on either build; and the third, for the own writes of the builder session and of the setup command's runs that `DEC-20261228-01` B5 item 3 (b) names, and for the disposable configuration folder of B17, and for nothing else;
4. of `DEC-20261229-02`, the first, second, third, sixth and seventh;
5. of my Halt Ruling (A3), "a change to the candidate", and "any other run or live call" for the sessions of B5 and B8 and the trial of B17;
6. any item of an earlier act of mine, not named here, that bars the same in other words, for what this act names and nothing else.
The period of `DEC-20261215-01` B5 item 7, which `DEC-20261229-01` B8 ended, runs again from this act until the act that records this correction's verdict.

B21. **Counting and effect.** B1 to B20 are new Founder rulings, which Phase 3A plan §11.3 does not count. This act takes effect when I sign it. It changes no registration, no gate on `main` and no approval source, and nothing in `MADVenturesLLC/madventures-surface`.

## Part C: Filing and recording

C1. **One filing.** One docs-only pull request, made by a Claude Code filing session under a filing prompt I sign, adds this act, unchanged, as `docs/decisions/DEC-20261231-01-m6-correction-3.md`, and appends one entry to the end of the correction-round log: M6's third correction commissioned, its builder and model, its counting under B3, M7's stop of A3 and its cause, and the clauses B11 amends. It changes nothing else, and merges only by an act of mine naming its exact head. The builder session starts only after that merge.

C2. **Narrow exceptions for this filing and its merge alone.** `DEC-20261229-01` C4 reaches them as it reached its own filing. For the merge, neither do the fifth item of Part D of `DEC-20261229-01` and the seventh of `DEC-20261229-02`. No earlier decision record and no existing entry of the log is edited.

C3. **The identifier.** The §13 availability check of this identifier, which I authorized, was completed at 2026-12-31T18:41:44Z and found it clear in both repositories. Its record has SHA-256 `5c78363d39cda5fc60d3a0aa95d5d6e3d0719fa4fe0a805f1d8e65ac1485b19a`.

## Part D: Not authorized

- Any live provider call other than the messages and turns of the builder session of B5 and of the review session of B8; any use of my M Plan key; any production `start`, and any run of `start` past the point `DEC-20261210-01` B27 allows.
- Any session on the first governed build; any session on the second build other than that of B5; any further session in its folder before an act of mine names it.
- Any step of M7 on either host, the trial of B17 excepted; any marking of pull request 264 as ready, and any merge of it; any change to the candidate's head other than by this correction's commits and their push by B7.
- Any change to my governed or personal configuration on either host, to the launchers or to either governed build, other than the own writes that `DEC-20261228-01` B5 items 2 and 3 name.
- Any change of a path outside B15; any test in the repository that runs a real surface's executable or waits out a deadline in real time; anything of a real capture, a host record or a raw artifact given to the builder, to a test, to the reviewer, to the transfer branch or to any remote.
- Any edit of the Phase 3A design, of an existing entry of the correction-round log, of an addendum's text or of an earlier decision record.
- Any use, change or removal of what my Halt Ruling item 7 keeps, on either host.
- Any merge other than by C1, any slice, and any change in `MADVenturesLLC/madventures-surface`.

## Part E: Signature

Signed:

— Michael Daley

Date: 2026-12-31

Actor-Id: founder
