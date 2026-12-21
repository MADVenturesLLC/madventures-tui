# DEC-20261216-02 · Addendum 1 · Private custody of Stage 1 evidence

**Repository** The product repository named in DEC-20261216-02.

**Scope** The single Stage 1 evidence set governed by DEC-20261216-02.

**Amendments** B6 and B12 of that act, with the timing of B3 item 4 and the application of Part D stated below.

**Drafted by** Plato (Codex). Only the Founder may issue this text.

## Part A. Basis

**A1. Reason for a separate destination.** DEC-20261210-01 A2 identifies the branch used for earlier transfers. DEC-20261216-02 C1 uses the transfer branch for filing materials. B12 carries forward the earlier practice. The read-only preflight of 20 December 2026 reported the product repository publicly readable. Its description as private in the opening of `AGENTS.md` cannot establish restricted readership. A new branch there would leave the audience unchanged. Evidence can disclose operational details even when it contains none of the values that B6 forbids. The custody requirement therefore needs an express exception to that practice.

**A2. Status and limits of the record.** The Founder signed both host records externally over their exact bytes. The assessment sequence has stopped. Signature alone does not establish deposit or acceptance of a custody receipt. The rule below covers new working copies and the materials expressly listed in P1. It makes no finding about the existence, location, readership, deletion or confidentiality of earlier copies of the signing statement, including any in prior conversations. It gives no authority to inspect, move or erase them. No actual storage arrangement or recovery test is certified here.

**A3. Drafting basis under DEC-20261015-05 B7.** The drafting checks covered the following provisions.

- DEC-20261216-02 B1–B3, B6, B7, B12, B13, B15, C1 and Part D for the Stage 1 stop, evidence, permitted network operations, prior filing, baseline and limits. DEC-20261210-01 A2 supplies the precedent for the transfer destination.
- DEC-20261015-05 B3–B5 and B7, DEC-20261031-01 B1 and the governance-path rule of `AGENTS.md` for filing, readiness, exact-head authorization and the drafting record. The filing restrictions addressed in Part C include DEC-20261213-01 Part D item 8.
- Phase 3B plan §0A items 1–3, 5 and 6 and §3 M7, Phase 3B design §5, DEC-20261108-04 C7 and DEC-20261216-01 B7 and Part D for the separation of a governance filing from the certification candidate, live calls and M7.
- Phase 3A design §7.3 and Phase 3A plan §11.3 for correction-round accounting. This ruling concerns custody alone. It changes no correction-round count.

## Part B. Founder rulings

The five numbered paragraphs below are the operative provisions P1 through P5, respectively. The quotation markers preserve the reviewed text and do not make these provisions advisory. Within them, B3, B6, B12 and Part D refer to DEC-20261216-02. P4 means paragraph 4 below.

> 1. For the Stage 1 evidence of DEC-20261216-02 alone, this amendment replaces the prior transfer practice in B6 and the last paragraph of B12. “The transfer branch” for this set means a dedicated offline Git branch in a standalone, encrypted repository under the Founder’s exclusive control. No remote, private or public, shared object store, inherited history, publication hook, synchronization, indexing, automatic upload or agent access is permitted. All new working copies, the designation, receipt, custody copy of the signing statement and any recovery copy must remain encrypted, offline and Founder-exclusive, with no sync or agent access. Keep storage locked outside isolated Founder use. Where exclusive control cannot be established, stop before copying.
>
> 2. The branch must hold the full permitted original set, including the signed commands and wrappers, their logs and manifests and the two signed host record bodies. Preserve every byte of each original manifest and signed text. No redacted substitute is permitted. The Founder preserves a verbatim custody copy of the external signing statement separately in encrypted offline storage outside the evidence tree. No alteration of the original evidence or existing signing history is authorized. All other B6 requirements stand, including host-only exclusions, the prohibition on key, token or environment values, and the rule for recording a halt.
>
> 3. For B3 item 4 and B6, Stage 1 ended and stopped with the two signed records. The distinct B6 custody obligation remains open until P4 acceptance. This amendment alone authorizes no designation, evidence handling or movement. Before any custody work, a separate, later written Founder act under Part D bullet 1 must expressly authorize only the custody steps it names. It must cover a private designation of the repository, branch and exact inventory, preservation of the signing statement, the human operator, sources, permitted route, temporary storage, writes, verification and receipt acceptance. Operational particulars must stay in the private designation. The designation must be complete before deposit and confers no authority by itself. No Stage 1 command or previous network permission is reused. After primary acceptance, any recovery copy requires its own express, separate written Founder act. At most one such encrypted offline copy is permitted, under the same exclusive controls, with recovery material held apart and a recovery test against the accepted commit and inventory.
>
> 4. Only the Founder’s acceptance of a private receipt establishes primary custody. The receipt must bind the designation, exact inventory, verified commit and tree to the external signing statement by a private reference and its digest. For each committed host record, compare its byte count and SHA-256 to the corresponding values in that statement and record the result. Read every committed file back and verify exact paths, modes, lengths and hashes against the approved inventory, with no omissions or extras. Verify every original manifest’s digest against the signed record and every included entry against its manifest. For the acquisition manifest verify its three included entries and account individually for all eight excluded entries as host-only. Do not claim to have reverified those eight from the deposit. Preserve the receipt separately from the tree. Any discrepancy, loss or uncertain access stops work for a Founder ruling. Acceptance cannot cure a failed check. Primary acceptance neither requires nor authorizes a recovery copy.
>
> 5. The public filing and all associated materials must omit evidence, excerpts, private locators, media identifiers, file-level inventories and digests, designation, external signing statement, receipt and recovery details. A separately directed public acknowledgment may give only the decision reference and completion status. Only the evidence destination and custody procedure change under B6 and B12. Earlier filings, original record folders, the certification baseline and requalification rules stand. No rerun, new Stage 1 network operation, repository visibility change, host configuration change, credential operation, Stage 2 work, M7 work or change to the certification candidate is authorized.

**B1. Construction and effect.** P1–P5 replace only the evidence destination and custody procedure of DEC-20261216-02 B6 and the final paragraph of B12 for this set. P3 settles how B3 item 4 and the closing sentence of B6 apply to the signed records. P4 settles when the outstanding custody obligation is discharged. This addendum leaves the rules for all other transfers unchanged. In particular, this change does not redirect the filing materials of the parent act’s C1.

**B2. Sequence of authority.** This addendum takes effect on the Founder’s signature for the purpose of its own separately directed filing. The custody rulings apply once this addendum is on `main`. The Founder’s acceptance of the proposal, review of a draft, issuance, filing and merge do not individually or together supply the later custody act required by P3. No custody step may begin until both this addendum and the separate governing act have met DEC-20261015-05 B3. That later act must define the authorized scope and limits without publishing the private designation. The Founder may then complete the designation within that authority. If the authority cannot be established without disclosure, work stops for a further ruling.

**B3. Continuing limits.** Permission to name a route in a later act grants no route now. The operations listed in DEC-20261216-02 B12 remain confined to their original purposes. No later route may defeat P1. The eight acquisition entries excluded under P4 remain on the originating host. Nothing in P4 authorizes access to them. No act for an optional recovery copy may precede P4 acceptance. The same filing rule applies to such an act before any task it governs. No exception to DEC-20261216-02 B7, B13 or B15 is made.

## Part C. Filing of this addendum only

**C1. Sole permitted scope of a future filing.** Subject to separate Founder direction, one documentation-only pull request adds the issued addendum unchanged as `docs/decisions/DEC-20261216-02-addendum-1-private-custody.md` and change nothing else. The earlier act stays intact. No review packet is filed. The disclosure limits of P5 protect the underlying evidence and private implementation particulars. They leave the general custody rules in this text public upon filing. Those limits apply from issuance to the filing text, transfer materials, commit messages, pull request, comments, attachments and automated outputs. Of the materials under consideration here, only the public act and its own filing identifiers may enter the ordinary transfer process. The transfer commit and SHA-256 required by DEC-20261015-05 B3 identify the filing text alone. They identify no private evidence file. Any conflict between a required disclosure and P5 stops the filing for the Founder.

**C2. Narrow application of earlier restrictions.** For C1 of this addendum alone, and only upon issuance, this addendum supplies the later act required by DEC-20261216-02 Part D bullet 1 for the separate filing process. To the extent they would otherwise prevent that filing or its separately authorized merge, DEC-20261216-02 Part D final bullet, DEC-20261213-01 Part D item 8 and DEC-20261216-01 Part D final bullet do not reach that one addition and merge. The exception in DEC-20261216-02 C1 remains limited to its original filing. No prior text is edited. These exceptions do not extend to custody work or to any later filing.

**C3. Independent gates.** The filing prompt must identify the issued text by transfer commit and SHA-256. DEC-20261015-05 B3–B5 stand. Only the Founder’s guarded command may take the filing out of draft after the conditions of DEC-20261015-05 B4 are met. A separate Founder merge authorization must name the exact head, record the checks, gaps and deviations, rule on every review finding, state its effect and limits, and be posted before merge. This addendum supplies neither the filing instruction nor the ready or merge authorization.

## Part D. Authority withheld

This addendum grants no authority to designate a destination, access or deposit evidence, create a recovery copy, publish evidence, make network calls or perform repository operations. No existing authority to handle private material is inferred. No assessment is repeated. No change to either host, authentication, capability record, governed installation, certification candidate or pull request 264 is authorized. That pull request remains a draft. Stage 2 and M7 require their own authority. All restrictions outside the express scope above stand.

## Part E. Issuance

Founder signature:

Date of issue:

Actor-Id:
