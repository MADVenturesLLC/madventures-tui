FOUNDER-ACT-20261223-SIMPLIFIED-PRIVATE-CUSTODY: simplified offline private custody for Stage 1 and Stage 2 evidence sets using encrypted offline storage, pre-copy source inventory verification, and a SHA-256-pinned Founder-audited local offline script, preserving all privacy, exclusion, and Hermes safeguards

> **Status:** ISSUED
> **Number:** DEC-20261223-01
> **Repository:** `MADVenturesLLC/madventures-tui`
> **`origin/main` when drafted:** `78d8560875a34698fe2b231c19017038c8c26059` (the merge of pull request 270)
> **Governs:** simplified offline private custody for the Stage 1 evidence set (`DEC-20261216-02`) and the Stage 2 evidence set (`DEC-20261221-02`); the filing of Part C
> **Amends:** `DEC-20261221-01` (B1 to B9, and Part D bullets 1 and 2 for the custody steps of B2 to B6); `DEC-20261216-02` Addendum 1 (P1 to P4 custody mechanics); `DEC-20261221-02` (B4 item 2; B15 opening words, item 1, items 2, 3, 6 and 7, and item 5's designation reference; and Part D bullet 1 for the custody steps of B2 to B6); and for C1 filing alone, the Part D bars named in C2
> **Read with:** `DEC-20261216-02` B2, B4 to B6 and Part D; `DEC-20261216-02` Addendum 1 P1 to P5; `DEC-20261221-01` B10 and B11; `DEC-20261221-02` B4, B14 to B16 and Part D; `DEC-20261015-05` B3 to B5 and B7; `DEC-20261129-01` B14; `AGENTS.md`, the governance-path rule

I, Michael Daley, Founder of MAD Ventures, rule as follows.

## Part A: Basis

A1. **Why this simplification is made.** Pull request 270 filed `DEC-20261221-01` (Stage 1 private custody) and `DEC-20261221-02` (Stage 2 host restoration) on `main`. Attempting Stage 1 custody in person showed that requiring a manually written two-part pre-inspection designation, a standalone encrypted Git repository, manual command-by-command read-back, and a prohibition on local self-checking scripts creates high operator error risk without adding security over verified offline encrypted storage.

A2. **What stays unchanged.** Every substantive security and privacy boundary stands in full: Founder-exclusive encrypted offline storage, closing all agent sessions and stopping Hermes before unlocking storage, zero unencrypted writes to either host's disk, zero network or SSH operations for custody, untouched originals, a pre-copy approved inventory verified for exact paths, modes, lengths, and SHA-256 digests with zero omissions or extras, keeping external signing-statement copies and receipts outside the evidence folder, every host-only and credential exclusion, strict non-disclosure to agents, reviewers, and public surfaces, and no recovery copy.

A3. **Drafting record (`DEC-20261015-05` B7).** Gemini Neon drafted this text at the Founder's direction from `main` at `78d8560875a34698fe2b231c19017038c8c26059` and the filed texts of `DEC-20261216-02`, its Addendum 1, `DEC-20261221-01`, and `DEC-20261221-02`, incorporating all five blocking findings and three notes from Claude's Draft 1 review (2026-12-23). This public act records and rules on no private custody event; any prior preparation or uncertain-access event is addressed solely by separate private Founder ruling under `DEC-20261221-01` B8 and Addendum 1 P4 with no particular filed. Rulings were checked against `DEC-20261015-05` B3 to B5 and B7, `DEC-20261216-02` B6 and Part D, Addendum 1 P1 to P5, `DEC-20261221-01` B1 to B11 and Part D, `DEC-20261221-02` B4, B14 to B16 and Part D, `DEC-20261129-01` B14, and `AGENTS.md`. This is drafting, not an independent review.

## Part B: Founder rulings

B1. **Scope, express authority, and supersession.** This act is the later written act required by `DEC-20261216-02` Addendum 1 P3, and expressly authorizes only the custody steps of B2 to B6 below, once for the Stage 1 evidence set (`DEC-20261216-02`) and once for the Stage 2 evidence set (`DEC-20261221-02`).
1. For those steps, B2 to B6 replace `DEC-20261221-01` B1 to B9, replace `DEC-20261216-02` Addendum 1 P1 to P4 solely so far as they require a standalone encrypted Git repository, a manually written two-part designation, or non-automated verification, and replace `DEC-20261221-02` B15's opening words ("done by hand") and items 2, 3, 6, and 7 alone.
2. `DEC-20261221-02` B15 items 4, 5, and 8 remain in full force, except that item 5's words "as Part 1 of my designation names them" read as "as the pre-copy designation and approved inventory (`APPROVED-INVENTORY.tsv`) names them".
3. So far as they would otherwise bar the steps of B2 to B6, `DEC-20261221-01` Part D bullets 1 and 2, `DEC-20261221-02` B15 item 1 ("the steps of this clause") and Part D bullet 1 ("anything after the restoration ends other than the custody steps of B15"), and `DEC-20261221-02` B4 item 2 read accordingly for the steps authorized here.
4. No custody step under this act begins until this act is on `main` under `DEC-20261015-05` B3 and any halt or uncertain-access event from a prior attempt has been settled by my separate private written ruling under `DEC-20261221-01` B8 and Addendum 1 P4; custody under this act then starts afresh into a clean folder on my encrypted offline storage. Stage 2 custody remains gated until after both Stage 2 restoration records are signed (`DEC-20261221-02` B15 item 1).

B2. **Exclusive offline control and Hermes (unchanged).** I perform every custody step alone and in person on each host. Before unlocking encrypted storage on a machine:
1. all agent sessions are closed on that machine, and no synchronization, indexing (such as Spotlight), backup (such as Time Machine), or upload service can reach the storage;
2. where Hermes is installed on that machine, I stop it via that host's service manager (Hermes's launch agent on my MacBook, as in my earlier acts) and confirm it is absent before unlocking storage, restarting it only after the storage is locked and ejected;
3. for Stage 2 custody, `DEC-20261221-02` B15 item 4 stands in full: no governed-account session or process runs on that machine, and the encrypted storage is accessible to my account alone.

If exclusive control cannot be established, I stop before unlocking storage.

B3. **SHA-256-pinned Founder-audited local offline script permitted.** To eliminate manual transcription and command errors, I may run a plain, offline, Founder-reviewed local script in person using only the host's existing system tools (such as `cp`, `shasum`/`sha256sum`, `stat`, `tar`, `openssl`, standard shell, or Python). Before running it, I verify its exact SHA-256 against the digest I reviewed and approved, and run only that exact file. The script:
1. makes zero network calls, changes no host software or configuration, and alters, moves, or deletes no original file;
2. writes strictly inside my encrypted offline storage (zero unencrypted writes to either host's disk);
3. runs completely offline with no agent observing its execution or receiving its output.

B4. **Pre-copy designation and approved inventory, deposit format, and cross-host transport.** A standalone encrypted Git repository and a manually written two-part designation are no longer required. Each stage is deposited once into its own separate dated folder inside my encrypted offline storage (keeping Stage 1 and Stage 2 strictly separate), in this order:
1. **Pre-copy designation and approved inventory (`APPROVED-INVENTORY.tsv`).** Before any source file is copied or deposited, the script (or I in person) inspects the permitted sources read-only and writes one file, `APPROVED-INVENTORY.tsv`, directly inside my encrypted offline storage (outside the evidence subfolder). It names the encrypted storage, target evidence folder, permitted source roots, every excluded host-only entry by name, each external signing statement's private reference and SHA-256, and — for every permitted source file to be deposited — its exact relative target path, octal mode, byte length, and SHA-256. This pre-copy file is the designation and approved inventory required by Addendum 1 P3 and P4, and is frozen before the first copy is made.
2. **Stage 1 deposit set:** read-only verbatim copies of permitted files from the original Stage 1 `m7host-records` folders on each originating host (including the three deposit-included acquisition entries), my signed Stage 1 commands and wrappers, and both signed Stage 1 host record bodies. The **eight host-only excluded acquisition entries** stay untouched and unopened on their originating host and are never copied.
3. **Stage 2 deposit set:** governed in full by `DEC-20261221-02` B15 item 5 (preserved verbatim, including its complete list of permitted items, its complete list of excluded items — every credential, token, pasted code, raw authentication output, sign-in file, anything of a sign-in's storage, executable, tarball, registry metadata, clone, working folder, what it installed, any moved binary, the working location of B7 item 4, and governed configuration folders — and its narrow authorization to read the governed account's `m7host-records` read-only with Founder-supplied administrator rights as named in `APPROVED-INVENTORY.tsv`).
4. **External signing-statement custody copies kept outside the deposit folder.** For both Stage 1 (Addendum 1 P2) and Stage 2, the verbatim custody copy of each external signing statement is placed inside my encrypted offline storage **beside `RECEIPT-AND-ACCEPTANCE.txt` and outside the deposited evidence folder**, never inside the evidence folder.
5. **Offline cross-host transport.** What leaves a host travels only inside Founder-carried encrypted offline storage — either a hardware-encrypted drive or an `openssl enc -aes-256-cbc -pbkdf2 -iter 600000 -md sha256 -salt` encrypted archive on portable media decrypted directly into the primary encrypted storage with zero unencrypted writes to host disk or portable media. Because `openssl enc` does not authenticate ciphertext integrity, every decrypted file is verified against `APPROVED-INVENTORY.tsv` under B5 before acceptance. Any temporary encrypted transfer file or staging directory is removed after acceptance (and kept locked if halted). Zero network or SSH transfer is permitted.

B5. **Mandatory automatic read-back verification before acceptance.** Before I accept a deposit, I run automatic read-back verification over the deposited evidence folder inside my encrypted offline storage, with none omitted:
1. **Complete read-back against `APPROVED-INVENTORY.tsv`:** Walk every file present inside the deposited evidence folder and compare it against `APPROVED-INVENTORY.tsv`, verifying exact relative path, octal mode, byte length, and SHA-256 for every listed file, with **zero omissions and zero extra files** (detecting any missing, modified, truncated, mode-altered, or unexpected extra file).
2. **Original manifests and host-only exclusions:** Verify every original `MANIFEST.sha256` inside each deposited record folder against the signed host or restoration record and verify its deposited entries against that manifest; confirm that no excluded host-only entry (including all eight excluded Stage 1 acquisition entries and all Stage 2 B15 item 5 exclusions) is present in the deposit, and account individually by name for each excluded entry as host-only (without claiming to have reverified it from the deposit).
3. **Signed records, commands, and outside-folder signing statement:** Verify each deposited host or restoration record body (byte count and SHA-256) against the external signing statement, each deposited signed command and wrapper against the SHA-256 by which I signed it, and each outside-folder verbatim signing-statement custody copy against its SHA-256 in `APPROVED-INVENTORY.tsv`.

Any discrepancy, loss, missing required source, extra or omitted file, mode or digest mismatch, failed check, or uncertain access stops work for my written Founder ruling (with any temporary storage left locked until I rule). Acceptance cannot cure a failed check.

B6. **Receipt, unconditional acceptance, and unlocking Stage 2.** Only after all B5 checks pass cleanly, I record and sign `RECEIPT-AND-ACCEPTANCE.txt` inside my encrypted offline storage (kept outside the deposited evidence folder alongside the verbatim signing-statement copy), binding: UTC timestamp, stage, deposited evidence folder name, `APPROVED-INVENTORY.tsv` SHA-256, verified file count, recorded results of B5 items 1 to 3 (including each host/restoration record byte count and SHA-256 comparison), individual accounting of excluded host-only entries, external signing statement private reference and SHA-256, and my signed unconditional written acceptance (`Actor-Id: founder`).
- For **Stage 1**, this signed unconditional acceptance establishes primary custody, discharges `DEC-20261216-02` B6, and satisfies `DEC-20261221-02` B4 item 2 so Stage 2 may begin.
- For **Stage 2**, this signed unconditional acceptance satisfies `DEC-20261221-02` B15 item 8.

After acceptance, I remove any temporary encrypted transfer file or staging directory, eject and lock the encrypted storage, and only then restart Hermes.

B7. **Non-disclosure and no recovery copy (unchanged).** `DEC-20261221-01` B10 and B11, `DEC-20261216-02` Addendum 1 P5, and `DEC-20261221-02` B15 item 9 and B16 remain in full force. No recovery copy is authorized. No raw evidence, private locator, media identifier, file-level inventory, private digest, signing statement, or receipt is shared with any agent, reviewer, or public material. A public acknowledgment states only the decision reference and completion status.

## Part C: Filing

C1. **Its filing.** Subject to fresh §13 identifier availability verification before signature, one docs-only pull request adds this act unchanged as `docs/decisions/DEC-20261223-01-simplified-private-custody.md` and changes nothing else.

C2. **Narrow exceptions for this filing and merge alone.** So far as they would otherwise prevent adding and merging this act under `DEC-20261015-05` B3 to B5, these do not reach this single addition and its separately authorized merge: `DEC-20261213-01` Part D item 8; `DEC-20261216-01` Part D final bullet; `DEC-20261216-02` Part D first and final bullets; `DEC-20261221-01` Part D; and `DEC-20261221-02` Part D final bullet. No earlier file is edited.

C3. **Gates stand.** `DEC-20261015-05` B3 to B5 and `AGENTS.md` approval gates apply in full. This act is neither the filing instruction nor a ready or merge authorization.

## Part D: Not authorized

- Any custody step under this act before it is on `main` or before any prior halt or uncertain-access event is settled by private Founder ruling; any Stage 2 custody step before both Stage 2 restoration records are signed.
- Any access by an agent, reviewer, or other person to private evidence, locators, inventories, private digests, signing statements, or receipts.
- Any network or SSH operation for custody; any unencrypted write to a host disk; any change to host software, configuration, or credentials; any alteration, move, or deletion of originals; any opening or copying of excluded host-only files; any deposit of credentials, tokens, or sign-in files; or any recovery copy.
- Any Stage 2 host command before unconditional Stage 1 acceptance; any change to `build/3b-m6-r1`, candidate head `cefbef52bdc17b7b10d2292dbf88ae91d7a8922d`, or pull request 264 (which stays an open draft); or any M7 certification activity.

## Part E: Signature

Signed:

— Michael Daley

Date: 2026-12-23

Actor-Id: founder
