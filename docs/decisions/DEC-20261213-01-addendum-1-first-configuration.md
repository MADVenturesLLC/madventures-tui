DEC-20261213-01 Addendum 1: the first governed build's configuration in my install command and probe check of the second build, and their version 2

> **Status:** ISSUED
> **Repository:** `MADVenturesLLC/madventures-tui`
> **`origin/main` when drafted:** `b8e39d52dcf85839332acfc612ebe8e6dcc109e5`
> **Amends:** `DEC-20261213-01` A1, B6, B8, B12 item 1, B13 and B14, as B1 and B2 say; and how its A6 and B2 are read, as B4 says; and, for the sign-in of `DEC-20261213-01` B5 and the start and two messages of the probe session of its B8 alone, bullet 2 of Part E of `DEC-20261108-04` and bullet 4 of Part D of `DEC-20261212-01`, as B3 says. It rules on the check that `DEC-20261210-01` Addendum 5 B4 leaves to an act of mine.

I, Michael Daley, Founder of MAD Ventures, rule as follows.

## Part A: Basis

A1. **The pin.** `DEC-20261213-01` A1 gives the first governed build's configuration as the one `DEC-20261210-01` Addendum 2 B1 fixes, SHA-256 `ff6ec0e8d58d89ec66971b253d7db6cfc390908069b19b44257728dab8c9cc66`. Its B6 item 5 and B8 item 6 take that value through A1, and its B13 names the configuration of Addendum 2 B1. My install command `codex-governed-0.177.4-install.sh`, SHA-256 `68307ee3a9bfb3dea43c6988b78498c13609be6a6f14794ffa4c9725fedbfee1`, at its line 18, and my probe check `probe-check-2.sh`, SHA-256 `2dceddf3f3b193f2a3b011672e837dfa763ade435dc28ecc6b8a25ce422036d3`, at its line 20, each hold that value as the constant `CX1`, and every check of the first configuration in them reads `CX1`.

A2. **The configuration now.** `DEC-20261210-01` Addendum 5 A1 to A4 record that `/Users/michaeldaley/.codex-governed/config.toml` has been, since 2026-12-12T11:39:25-0500, the text of Addendum 2 B1 with `model = "gpt-6.2-sol"` and `model_reasoning_effort = "high"` added after its fifth line, SHA-256 `7c3b7e2a863ec3b423de16251a00d7d41a81bdfa56e1bb56ef88e2ae86ec3a78`. Its B1 accepts that file as the configuration in which M6's builder ran, rules that nobody edits or restores it, and freezes the first build: no governed session starts or resumes on it until an act of mine rules on those two lines. Its B4 records that the install command and probe check of A1 stop on that file, so that the second build is not installed until an act of mine rules on that check.

A3. **Version 2.** The drafting assistant made version 2 of each script by two exact replacements of version 1:
1. my install command `codex-governed-0.177.4-install-2.sh`, SHA-256 `07340f26609ac765f79b8244cf6ebd4dec7fa87dc0bbef62e86c5f101d06c31b`, 183 lines, differs from version 1 only in its line 18, which pins `CX1=7c3b7e2a863ec3b423de16251a00d7d41a81bdfa56e1bb56ef88e2ae86ec3a78`, and its line 15, the first line it prints, which names it version 2 and cites `DEC-20261210-01` Addendum 5 B1;
2. my probe check `probe-check-2-v2.sh`, SHA-256 `6316a901f6227226e0eeb7f223e0885b8f6da99a901dbe76bfde7bf38e8529ff`, 948 lines, differs from version 1 only in its line 20, which pins the same `CX1`, and its line 858, the first line it prints, which names it version 2 and cites the same ruling. The texts embedded in it are unchanged: `record-check-2.mjs`, SHA-256 `18cde0f0c4fd48d4a134329b6910db6c1994582004fb108b7fd40def5cd38c47`, my count of code from a string, and the second governed configuration, SHA-256 `2066eed52bc2d2269050633e2768117fb2f2b98515fd18badb65e6f07139d1cc`.
Neither holds `ff6ec0e8d58d89ec66971b253d7db6cfc390908069b19b44257728dab8c9cc66` any more, and neither pins a SHA-256 of `DEC-20261213-01`. The probe check still prints, unchanged from version 1, words that name the act as a draft.

A4. **The rehearsal.** The drafting assistant rehearsed both on a Linux sandbox with stand-ins, not on my MacBook, with a stand-in first configuration that it made from the text of Addendum 2 B1 and the two lines of A2 and that has SHA-256 `7c3b7e2a863ec3b423de16251a00d7d41a81bdfa56e1bb56ef88e2ae86ec3a78`. With it, version 2 of the install command made the second build, and version 2 of the probe check ended `PROBE_CHECK_OK`. With the first configuration at `ff6ec0e8d58d89ec66971b253d7db6cfc390908069b19b44257728dab8c9cc66`, at the configuration of `DEC-20261201-01` Addendum 1, with a line added or with the effort `xhigh`, each stopped: the install command before making the second build, the probe check with a single reason naming the first configuration, keeping its record folder. With the model `gpt-6.3-astra`, the install command was rehearsed and stopped in the same way; the probe check was not rehearsed with it. Every other rehearsed case that version 1's rehearsal also held ended on the same line as it did there. Version 1, run as a control, stopped on the configuration of A2 and passed on `ff6ec0e8d58d89ec66971b253d7db6cfc390908069b19b44257728dab8c9cc66`.

A5. **What `DEC-20261213-01` says of the first configuration elsewhere.** Its A6 says that the governed configuration of Codex 0.167.0 fixes no model; since 2026-12-12T11:39:25-0500, as A2 records, it has held a model. Its B2 gives the second governed configuration, SHA-256 `2066eed52bc2d2269050633e2768117fb2f2b98515fd18badb65e6f07139d1cc`, whose own comment says it keeps every setting of the 0.167.0 governed configuration and fixes the model; the first configuration now also holds a model and an effort, which the second does not copy. Its B11 and its B2's citation of Addendum 2 A2 name Addendum 2 for which build sessions run on and for where a line came from, not for the configuration's SHA-256.

A6. **The drafting assistant.** A Claude Code session drafted the two scripts of A3 and this addendum, and read A1, A2 and A5 from the transfer branch. A fresh agent of the same kind made and rehearsed the scripts of A3, and the session checked that each differs from version 1 only in the lines A3 names. That is not an independent review.

## Part B: Founder rulings

B1. **The first configuration in `DEC-20261213-01`.** Except as B4 says, wherever `DEC-20261213-01` names or takes the first governed build's configuration, it is the configuration of `DEC-20261210-01` Addendum 5 B1, SHA-256 `7c3b7e2a863ec3b423de16251a00d7d41a81bdfa56e1bb56ef88e2ae86ec3a78`. I amend:
1. A1: "with the configuration that `DEC-20261210-01` Addendum 2 B1 fixes, SHA-256 `ff6ec0e8d58d89ec66971b253d7db6cfc390908069b19b44257728dab8c9cc66`" is read as "with the configuration that `DEC-20261210-01` Addendum 5 B1 accepts, SHA-256 `7c3b7e2a863ec3b423de16251a00d7d41a81bdfa56e1bb56ef88e2ae86ec3a78`";
2. B6 item 5 and B8 item 6, which take the configuration's value from A1, so take it from A1 as item 1 amends it;
3. B13: "its configuration of `DEC-20261210-01` Addendum 2 B1" is read as "its configuration of `DEC-20261210-01` Addendum 5 B1".
Addendum 5 B1 stands: nobody edits or restores the file, and no governed session starts or resumes on the first build until an act of mine rules on its two lines. This addendum is not that act.

B2. **Version 2 of my install command and probe check.** My install command of A3 item 1, SHA-256 `07340f26609ac765f79b8244cf6ebd4dec7fa87dc0bbef62e86c5f101d06c31b`, replaces version 1 in `DEC-20261213-01` B6, and my probe check of A3 item 2, SHA-256 `6316a901f6227226e0eeb7f223e0885b8f6da99a901dbe76bfde7bf38e8529ff`, replaces version 1 in its B8, B12 item 1 and B14. The transfer branch holds them as `transfer/codex-governed-0.177.4-install-2.sh` and `transfer/probe-check-2-v2.sh` before I run either. Everything `DEC-20261213-01` says of version 1 binds version 2. The words of A3 that name the act as a draft change nothing. Version 1 of each is not run.

B3. **When my install command runs.** As `DEC-20261210-01` Addendum 5 B4 reads `DEC-20261213-01` B6, the first run of M6's delivery command that passed its check of `DEC-20261210-01` B17 item 1 is the run of version 2 of that command from 2026-12-14T13:25:41Z, which ended that check `CHECK_OK`. This addendum is the act of mine that Addendum 5 B4 leaves to rule on the check of A1. So, once I sign it, I may run version 2 of my install command as `DEC-20261213-01` B6 and B7 set, then sign in as its B5 sets, then make the probe and run version 2 of my probe check as its B8 sets. The first build is not run by any of them. Under the freeze of Addendum 5 B1 no governed session starts or resumes on the first build; I run each of them only while no session on the second build, other than the probe at its own step, runs, as `DEC-20261213-01` B6 and B8 require. Bullet 2 of Part E of `DEC-20261108-04`, which bars any live provider call outside a slice act that names it, and bullet 4 of Part D of `DEC-20261212-01`, which bars any live call, do not reach the sign-in of `DEC-20261213-01` B5, or the start of the probe session of its B8 and that session's two messages, which that act authorizes as its B7 says; they bind everything else as they did.

B4. **A6 and B2 of `DEC-20261213-01`.** Its A6's first sentence is read as true of the configuration of Addendum 2 B1 and not of the file since 2026-12-12T11:39:25-0500, as A2 records. The second governed configuration of its B2 is unchanged, and its comment is read as describing the configuration of Addendum 2 B1. Neither changes a ruling of `DEC-20261213-01`.

B5. **Effect, filing and scope.** This addendum takes effect when I sign it. It is filed unchanged as `docs/decisions/DEC-20261213-01-addendum-1-first-configuration.md`, with version 2 of my probe check in place of version 1, by the filing that `DEC-20261213-01` B14 sets for that act; until then the transfer branch holds it. These are new Founder rulings, which Phase 3A plan section 11.3 does not count. They authorize no live call other than those `DEC-20261213-01` authorizes, no slice, no session on the second build other than the probe of its B8, no start or resumption of a governed session on the first build, and no change of the first build, its launcher, its configuration folder or its configuration. Beyond B1 to B4, nothing in `DEC-20261213-01` or in `DEC-20261210-01` and its Addenda 1 to 5 changes.

## Part E: Signature

Signed:

— Michael Daley

Date: 2026-12-14

Actor-Id: founder
