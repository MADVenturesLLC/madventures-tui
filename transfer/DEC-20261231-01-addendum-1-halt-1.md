DEC-20261231-01 Addendum 1, which is also my resume message 1 to the builder session of M6's third correction: my ruling on its halt 1

> **Status:** ISSUED
> **Repository:** `MADVenturesLLC/madventures-tui`
> **`origin/main` when drafted:** `0d0801b0f899445edd17f4531ca6c5d8ec5e1b28` (the merge of pull request 275)
> **Answers:** `pr/m6-c3-halt-1-report.md`, SHA-256 `11c5d6a68590e7ec429071227d0c0d5d969687ba0330179068c6d965e662e548`
> **Amends, for this correction alone:** `DEC-20261231-01` A8 and B7 on the version of my delivery command, B6 and the fifth item of Part D for one test, B10 items 3 and 6, B14, B15 item 1 and, for the lines of B1 below, B18; `DEC-20261015-05` B3, for the filing of this text; and the builder prompt, SHA-256 `403adcb552dee90ebf591e33e4b16c6b3e9ae76e23d5a861ba474699e45a161b`, where this text says otherwise

I, Michael Daley, Founder of MAD Ventures, rule as follows. A clause named with no act is one of this text; "the act" is `DEC-20261231-01`.

## Part A: Basis

A1. **The halt.** At `4e25ddffb38f4e9c3361a0f5d98e0bcfd3d6b2af`, with C1 uncommitted, T4 and T7 missed `drained` and `exited` in every run on my MacBook. As the report has it, T7's host ended with status 1 on ENOENT: on macOS `isZombiePid` in `packages/pty-host/src/main.ts` (lines 251 to 259 at the starting head) starts `ps` by its bare name, and the `PATH` that `DEC-20261123-01` B21 requires holds only stand-ins.

A2. **A second fault behind it.** The pipes of a child that ends close a moment before the system shows the child as ended. The host then asks whether the child still runs, and can contain one that has already ended by itself. The drafting assistant counted this in its own Linux container, where no `ps` is used, with its own version of the change: 15 of 344 such children were contained. With the wait of B2, none of 1,660 was. That is its trial, and no evidence of the correction.

A3. **Why both changes.** In the same trial, with the macOS lookup simulated: the lookup of B1 alone contained every child that had ended by itself when `ps` could not run, as in a sandbox; the wait of B2 alone left a live child running after the host had died on ENOENT. The report is right that a delay cannot establish liveness. The wait of B2 establishes nothing by itself: the child's exit does, and when it does not come the host asks as it asks now.

## Part B: Founder rulings

B1. **The lookup.** B15 item 1 of the act also allows lines 251 to 259 of `packages/pty-host/src/main.ts`, for this alone: `ps` is started as `/bin/ps`, and if it cannot be started the answer is that the child is not a zombie, as the Linux branch answers when it cannot read the state. So the host takes that child as running and contains it. The arguments, the reading of the state and every caller stay as they are, and so does the `PATH` of stand-ins alone.

B2. **The wait for the exit.** In `packages/pty-host/src/terminal.ts`, `ptyClosed` settles once both streams have ended and the child's exit has been seen, or 1,000 ms after both streams have ended, whichever comes first. If `close()` lets go of the streams before they have ended, `ptyClosed` settles without that wait. B10 item 3 of the act is read with this, and its item 6 with this one new bound, a named constant; every other deadline is unchanged. After the bound, `main.ts` asks as it does now and contains a child that still runs.

B3. **Two more rows of B14 of the act,** in `packages/pty-host/test/child-streams.test.ts`, committed with C1, each through one real host process started from `main.ts` under the `PATH` of stand-ins alone:

| | The test proves | A break it must catch |
|---|---|---|
| 13 | a child that closes both of its streams, and ends by itself about 200 ms later, is joined: `drained` and `exited` come, the host's own exit status is 0 and its errors are empty | K12: the wait of B2 taken out of `terminal.ts` |
| 14 | a child that closes both of its streams and lives on is contained: neither `drained` nor `exited` comes, the host's own exit status is not 0, and the child no longer runs, which signal 0 to it shows | K13: in `main.ts`, the bare name put back and the failure to start it no longer caught |

T14 waits out the bound of B2 once, because it needs the real host. B6 and the fifth item of Part D of the act, on a deadline in real time, do not reach that. K12 and K13 follow K8. K13 shows only on macOS, where the builder runs it.

B4. **Before the commit of C1,** the builder runs each of the two new test files by itself twenty times, each run logged. No test fails in any of them. A failure there is a failure, which is corrected and not run again to pass (`DEC-20261023-01` B5).

B5. **The record.** The build log records this text by its SHA-256 with the halt, the lines of B1, and the two rows and their breaks, and adds one limitation: a child that closes both of its streams and lives on runs for up to 1,000 ms more before the host contains it. The restored diagnostic and the restored line of `test/phase3b/dispatch.test.ts` that the report names are recorded as it says and need no ruling.

B6. **The delivery.** Version 8 of my delivery command, which I sign as a text after the builder's final report and before I run it, takes the place of version 7 in A8 and B7 of the act. It allows the lines of B1 and copies its record to `transfer/m6/founder-delivery-8/`. Nothing in it is the builder's.

B7. **Counting and filing.** This text adds no round and is no verdict. The act that records this correction's verdict files it unchanged as `docs/decisions/DEC-20261231-01-addendum-1-halt-1.md`, and `DEC-20261015-05` B3 does not hold it back until then. Everything else in the act and the builder prompt stands.

## Part C: To the builder

This is my answer to your halt 1. Go on in this session: finish C1 under Part B, then follow your prompt in its order, with K12 and K13 after K8. Halt again only as your prompt says.

Signed: Michael Daley
Date: 2027-01-02
Actor-Id: founder
