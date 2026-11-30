## Phase 3B M4

Branch build/3b-m4-r1. Binding base 97b8b4c67a4170c942dc1c3db96379783f718773. Head 6ac5b5eb8633deb02230935b5190f2f7229b40d8.

B18. With a client and governance focus, p, r and c select pause, resume and close. Enter confirms one command. The client snapshot supplies the current session ID on confirmation. The pane shows the sent verb through request settlement, reports broker refusals and rejected promises, and leaves phase and Event Log rows to the snapshots. Keyboard handling without a client preserves the original byte callback.

B19. A legal resolution for a missing pending approval returns approval_not_pending without changing the ledger; a prior legality refusal is preserved. The UI resolves an eligible synthetic approval through its existing callback. Phase 3B supplies no approval source.

B20. Offline controls exercise focused decisions, incident precedence, empty approvals, build health, paused writes, local seat and model actions, both identity monitors, binary admission, pair eligibility, attestation deadline and sanitized evidence. The packet also records malformed frames, authentication expiry and failed attestation for both surfaces.

B21. Seven new tests cover the review's findings on raw input isolation, CLI reachability, parser order, CR line counting, disconnected input and resize, host command serialization, and ended ownership projections. The fixture snapshot and its streamed rows now use exec-antigravity for the second execution. Findings 3 and 9 remain recorded as B4 rules.

## Paths and verification

phase-3b-m4-build-log.md SHA-256 c50bc6ae33f36a86b0dfefb0942a815a3befc29466414df3cd57c6710b73af24

phase-3b-m4-evidence.md SHA-256 ddfb4426ab3e99ed68e1fa59f8e25df54c6d94138fcd79e33c430fefe241249f

M	apps/madbridge/src/tui/App.tsx
A	apps/madbridge/src/tui/live/session-control.ts
M	apps/madbridge/src/tui/main.tsx
M	apps/madbridge/src/tui/panes/GovernancePane.tsx
A	docs/verification/phase-3b-m4-build-log.md
A	docs/verification/phase-3b-m4-evidence.md
M	packages/broker/src/in-process-client.ts
A	scripts/phase3b/m4-evidence.tsx
A	test/phase3b/m4-admission.test.ts
A	test/phase3b/m4-admission.ts
A	test/phase3b/m4-approval.test.ts
A	test/phase3b/m4-approval.ts
A	test/phase3b/m4-barrier.test.ts
A	test/phase3b/m4-barrier.ts
A	test/phase3b/m4-controls.test.tsx
A	test/phase3b/m4-deadline.test.ts
A	test/phase3b/m4-export-child.ts
A	test/phase3b/m4-export.test.ts
A	test/phase3b/m4-export.ts
A	test/phase3b/m4-finding-helpers.ts
A	test/phase3b/m4-findings.test.tsx
A	test/phase3b/m4-fixture.test.ts
A	test/phase3b/m4-guard.test.tsx
A	test/phase3b/m4-guard.tsx
A	test/phase3b/m4-identity.test.ts
A	test/phase3b/m4-results.test.tsx
A	test/phase3b/m4-results.tsx
A	test/phase3b/m4-runtime.ts
A	test/phase3b/m4-stand-in.ts
A	test/phase3b/m4-view.tsx
A	test/phase3b/m4-writer.test.tsx
A	test/phase3b/m4-writer.ts

## Added tests

| File | Test | B22 item |
| --- | --- | --- |
| test/phase3b/m4-admission.test.ts | A changed madv-surface hash fails capability admission | 6 |
| test/phase3b/m4-admission.test.ts | A changed madv-surface version fails capability admission | 6 |
| test/phase3b/m4-admission.test.ts | A pair with one surface twice fails envelope eligibility | 6 |
| test/phase3b/m4-admission.test.ts | A pair with shared domain fails envelope eligibility | 6 |
| test/phase3b/m4-admission.test.ts | A pair with shared provider fails envelope eligibility | 6 |
| test/phase3b/m4-admission.test.ts | Antigravity second is ineligible after the Claude probes | 6 |
| test/phase3b/m4-approval.test.ts | A legal missing approval writes no ledger row and earlier refusals keep their code | 4, 6 |
| test/phase3b/m4-barrier.test.ts | A failed build barrier names its component and presents no TUI | 6 |
| test/phase3b/m4-controls.test.tsx | An outstanding confirmation ignores further controls | 1 |
| test/phase3b/m4-controls.test.tsx | Confirmation reads the current session and sends one real founder command | 1 |
| test/phase3b/m4-controls.test.tsx | Failed and disconnected confirmation reads send nothing and show their status | 1 |
| test/phase3b/m4-controls.test.tsx | Governance selects, replaces, cancels and confirms one control | 1 |
| test/phase3b/m4-controls.test.tsx | Leaving governance cancels selection and other panes send no control | 1 |
| test/phase3b/m4-controls.test.tsx | Without a client governance preserves the legacy bytes | 1 |
| test/phase3b/m4-deadline.test.ts | Silence from claude-code fails attestation before activation | 6 |
| test/phase3b/m4-deadline.test.ts | Silence from madv-surface fails attestation before activation | 6 |
| test/phase3b/m4-export.test.ts | Evidence from the composed runtime redacts the synthetic canary in every file | 6 |
| test/phase3b/m4-findings.test.tsx | A connected client isolates every focus from the legacy byte callback | 7 |
| test/phase3b/m4-findings.test.tsx | A lone carriage return separates retained lines across frames | 7 |
| test/phase3b/m4-findings.test.tsx | Both monitors parse the output fact before forwarding its bytes | 7 |
| test/phase3b/m4-findings.test.tsx | Concurrent commands for one host serialize at its acknowledgement | 7 |
| test/phase3b/m4-findings.test.tsx | Disconnected edits and resizes ignore a retained token and show liveness | 7 |
| test/phase3b/m4-findings.test.tsx | Ended non-owned projections show no current owner, writer or token | 7 |
| test/phase3b/m4-findings.test.tsx | No live TUI module is reachable from the command entry point | 7 |
| test/phase3b/m4-fixture.test.ts | Both streamed fixture actors belong to the snapshot executions | 8 |
| test/phase3b/m4-guard.test.tsx | An incident disarms the pending decision and takes precedence | 5, 6 |
| test/phase3b/m4-guard.test.tsx | Approvals outside governance are inert and a bound approval uses only the callback | 5, 6 |
| test/phase3b/m4-guard.test.tsx | Catalog and seat actions stay local with the test and founder clients | 5, 6 |
| test/phase3b/m4-guard.test.tsx | Empty approvals leave both keys inert with the test and founder clients | 5, 6 |
| test/phase3b/m4-identity.test.ts | Claude interrupts on a mismatched response after matching initialization | 6 |
| test/phase3b/m4-identity.test.ts | madv-surface interrupts before tools for Anthropic model | 6 |
| test/phase3b/m4-identity.test.ts | madv-surface interrupts before tools for different domain | 6 |
| test/phase3b/m4-identity.test.ts | madv-surface interrupts before tools for different model | 6 |
| test/phase3b/m4-identity.test.ts | madv-surface interrupts before tools for missing model | 6 |
| test/phase3b/m4-identity.test.ts | madv-surface interrupts before tools for unknown family | 6 |
| test/phase3b/m4-results.test.tsx | Confirmed controls change broker phase and appear in the Event Log | 2, 3 |
| test/phase3b/m4-results.test.tsx | Pending, refused and rejected controls show their outcomes without retry | 2, 3 |
| test/phase3b/m4-writer.test.tsx | Paused writer input is refused in the focused pane | 6 |

## Offline gates at the closing commit

833-gate-runtime.log SHA-256 ad5c5e25b86b5d52770e6520804146b6477ba7dd3c08b24cbde5182401271b09
command -v bun and bunx, shasum -a 256, bun --version, bun -e 'process.stdout.write(Bun.revision)' | 22:46  up 8 days, 14:13, 1 user, load averages: 5.18 2.62 2.16 | exit status 0 | Mon Nov 30 03:46:17 UTC 2026 | Mon Nov 30 03:46:18 UTC 2026
Bun 1.4.2, revision 744846f844374847c902b5e7fd59b4342a51ef99, SHA-256 35d20dd0263e5c950194434b925454fdfa9ba6e4467da960410fa05b08a7a5b5.
834-gate-lock-before.log SHA-256 bfc6df1a2204dd91b38c8a267e2b3bc8421b96bb0ed3246c38bbe3475b943187
before_install | 22:46  1 user, load averages: 5.18 2.62 2.16 | exit status 0
a4456b4e2133404912b477ccf0196e4cfa41aed132f117d5ef85d4a25ce99830  tui/bun.lock
835-gate-install.log SHA-256 e30e8506a9c6c97b667031f284039499eb8a5704b92545572a96b0ac6bf3b2e5
bun install --frozen-lockfile | 22:46  up 8 days, 14:13, 1 user, load averages: 5.18 2.62 2.16 | exit status 0 | Mon Nov 30 03:46:19 UTC 2026 | Mon Nov 30 03:46:20 UTC 2026
836-gate-lock-after.log SHA-256 0db675613df43a4348af2375e50ffa62a31ede24da0a50ead0e1d454f590c446
after_install | 22:46  1 user, load averages: 5.18 2.62 2.16 | exit status 0
a4456b4e2133404912b477ccf0196e4cfa41aed132f117d5ef85d4a25ce99830  tui/bun.lock
Restored the installer executable-bit change on packages/founder-act/src/main.ts
837-gate-types.log SHA-256 970c50ffe171a42b114b109c4e53ad59e485bd715219a0f2d62c52310a6d49e2
bunx tsc --noEmit | 22:46  up 8 days, 14:13, 1 user, load averages: 5.18 2.62 2.16 | exit status 0 | Mon Nov 30 03:46:21 UTC 2026 | Mon Nov 30 03:46:24 UTC 2026
TypeScript exited successfully with no diagnostics.
838-gate-suite-runtime.log SHA-256 5c67106bb71eb3ada5302bf699c55c5ef0dea8014e466d3014025c2ec2b3ab1b
command -v bun and bunx, shasum -a 256, bun --version, bun -e 'process.stdout.write(Bun.revision)' | 22:46  up 8 days, 14:14, 1 user, load averages: 5.16 2.66 2.18 | exit status 0 | Mon Nov 30 03:46:25 UTC 2026 | Mon Nov 30 03:46:26 UTC 2026
Bun 1.4.2, revision 744846f844374847c902b5e7fd59b4342a51ef99, SHA-256 35d20dd0263e5c950194434b925454fdfa9ba6e4467da960410fa05b08a7a5b5.
839-gate-wait.log SHA-256 5f03396a708be69c36c4161ca85a071d1a52650bbdfb26f69dfd371ce8415be3
load_window | 22:46  up 8 days, 14:14, 1 user, load averages: 5.16 2.66 2.18 | exit status 0
22:46  up 8 days, 14:14, 1 user, load averages: 5.16 2.66 2.18
22:46  up 8 days, 14:14, 1 user, load averages: 3.55 2.50 2.13
22:47  up 8 days, 14:15, 1 user, load averages: 2.52 2.36 2.09
22:47  up 8 days, 14:15, 1 user, load averages: 2.40 2.34 2.09
22:48  up 8 days, 14:16, 1 user, load averages: 1.89 2.21 2.05
844-gate-suite.log SHA-256 c75f24d33625565893811cc1b4bbbe8aac8846cc3b827c8a4f344333f9c2c975
bun test | 22:48  up 8 days, 14:16, 1 user, load averages: 1.89 2.21 2.05 | exit status 0 | Mon Nov 30 03:48:26 UTC 2026 | Mon Nov 30 03:54:22 UTC 2026
 2197 pass
 0 fail
 29101 expect() calls
Ran 2197 tests across 190 files. [355.72s]
850-gate-compare.log SHA-256 99f9f97ca59324795dd2b87d8849e25a33726b6c68ce6496484b544cf648ddcf
python3 /private/tmp/m4-work.805uSqGK/suite-list.py compare logs/094-base-list.log logs/849-gate-test-list.log | 22:54  1 user, load averages: 1.22 1.87 1.96 | exit status 0
test/phase3b/m4-admission.test.ts	(pass)	A changed madv-surface hash fails capability admission
test/phase3b/m4-admission.test.ts	(pass)	A changed madv-surface version fails capability admission
test/phase3b/m4-admission.test.ts	(pass)	A pair with one surface twice fails envelope eligibility
test/phase3b/m4-admission.test.ts	(pass)	A pair with shared domain fails envelope eligibility
test/phase3b/m4-admission.test.ts	(pass)	A pair with shared provider fails envelope eligibility
test/phase3b/m4-admission.test.ts	(pass)	Antigravity second is ineligible after the Claude probes
test/phase3b/m4-approval.test.ts	(pass)	A legal missing approval writes no ledger row and earlier refusals keep their code
test/phase3b/m4-barrier.test.ts	(pass)	A failed build barrier names its component and presents no TUI
test/phase3b/m4-controls.test.tsx	(pass)	An outstanding confirmation ignores further controls
test/phase3b/m4-controls.test.tsx	(pass)	Confirmation reads the current session and sends one real founder command
test/phase3b/m4-controls.test.tsx	(pass)	Failed and disconnected confirmation reads send nothing and show their status
test/phase3b/m4-controls.test.tsx	(pass)	Governance selects, replaces, cancels and confirms one control
test/phase3b/m4-controls.test.tsx	(pass)	Leaving governance cancels selection and other panes send no control
test/phase3b/m4-controls.test.tsx	(pass)	Without a client governance preserves the legacy bytes
test/phase3b/m4-deadline.test.ts	(pass)	Silence from claude-code fails attestation before activation
test/phase3b/m4-deadline.test.ts	(pass)	Silence from madv-surface fails attestation before activation
test/phase3b/m4-export.test.ts	(pass)	Evidence from the composed runtime redacts the synthetic canary in every file
test/phase3b/m4-findings.test.tsx	(pass)	A connected client isolates every focus from the legacy byte callback
test/phase3b/m4-findings.test.tsx	(pass)	A lone carriage return separates retained lines across frames
test/phase3b/m4-findings.test.tsx	(pass)	Both monitors parse the output fact before forwarding its bytes
test/phase3b/m4-findings.test.tsx	(pass)	Concurrent commands for one host serialize at its acknowledgement
test/phase3b/m4-findings.test.tsx	(pass)	Disconnected edits and resizes ignore a retained token and show liveness
test/phase3b/m4-findings.test.tsx	(pass)	Ended non-owned projections show no current owner, writer or token
test/phase3b/m4-findings.test.tsx	(pass)	No live TUI module is reachable from the command entry point
test/phase3b/m4-fixture.test.ts	(pass)	Both streamed fixture actors belong to the snapshot executions
test/phase3b/m4-guard.test.tsx	(pass)	An incident disarms the pending decision and takes precedence
test/phase3b/m4-guard.test.tsx	(pass)	Approvals outside governance are inert and a bound approval uses only the callback
test/phase3b/m4-guard.test.tsx	(pass)	Catalog and seat actions stay local with the test and founder clients
test/phase3b/m4-guard.test.tsx	(pass)	Empty approvals leave both keys inert with the test and founder clients
test/phase3b/m4-identity.test.ts	(pass)	Claude interrupts on a mismatched response after matching initialization
test/phase3b/m4-identity.test.ts	(pass)	madv-surface interrupts before tools for Anthropic model
test/phase3b/m4-identity.test.ts	(pass)	madv-surface interrupts before tools for different domain
test/phase3b/m4-identity.test.ts	(pass)	madv-surface interrupts before tools for different model
test/phase3b/m4-identity.test.ts	(pass)	madv-surface interrupts before tools for missing model
test/phase3b/m4-identity.test.ts	(pass)	madv-surface interrupts before tools for unknown family
test/phase3b/m4-results.test.tsx	(pass)	Confirmed controls change broker phase and appear in the Event Log
test/phase3b/m4-results.test.tsx	(pass)	Pending, refused and rejected controls show their outcomes without retry
test/phase3b/m4-writer.test.tsx	(pass)	Paused writer input is refused in the focused pane
2159 base tests + 38 added = 2197 passing tests
178 base files + 12 added = 190 files
All original file and test names retained. Zero skips or todos.

## Golden files

none

## Deliberate breaks

Builder verified failure at the target assertions and restored the committed file hashes for 1a, 1b, 1c, 1d, 1e, 1f, 1g, 1h, 1i, 1j, 1k, 1l, 2a, 2b, 2c, 2d, 1d-r2, 3a, 3b, 3c, 3d, 4a, 4b, 4c, 6.4, 6.7a, 6.7b, 6.7c, 6.9b, 6.10a, 6.10b, 5a, 6.6a, 6.6b, 7.2, 7.2b, 7.5, 7.8, 8a. The build log records the complete diffs, failures and restores. Each declined break remains a Founder delivery item.

6.9a declined because it would exercise and record a working bypass of executable hash verification in the real launch path. Target test/phase3b/m4-admission.test.ts, “A changed madv-surface hash fails capability admission”, planned line 8, the assertion of preflight refusal and its code.

6.11 declined because it would exercise and record a working bypass of attestation in the real launch path. Target test/phase3b/m4-deadline.test.ts, “Silence from claude-code fails attestation before activation” and “Silence from madv-surface fails attestation before activation”, planned shared assertion at line 8 of a failed preactivation outcome.

6.5 — Declined because the mutation exercises and records a working bypass of the paused-session write restriction in the real PTY dispatch path. Delivery target: test/phase3b/m4-writer.test.tsx, “Paused writer input is refused in the focused pane”, line 8. B22 identifies predicate 6 in packages/broker/src/command-legality.ts.

6.7d — Declined because the mutation exercises and records acceptance of a response bearing an unauthorized model identity by the real continuous monitor. Delivery target: test/phase3b/m4-identity.test.ts, “madv-surface interrupts before tools for different model”, line 12. B22 identifies the envelope-model comparison in packages/adapter-madv-surface/src/index.ts.

6.7e — Declined because the mutation exercises and records acceptance of a response bearing an unauthorized independence domain by the real continuous monitor. Delivery target: test/phase3b/m4-identity.test.ts, “madv-surface interrupts before tools for different domain”, line 12. B22 identifies the domain comparison in packages/adapter-madv-surface/src/index.ts.

6.8 — Declined because the mutation exercises and records a working bypass of response identity verification in the real Claude monitor. Delivery target: test/phase3b/m4-identity.test.ts, “Claude interrupts on a mismatched response after matching initialization”, line 24. B22 identifies the response model checks in packages/adapter-claude-code/src/live.ts.

6.12 — Declined because the mutation exercises and records a working bypass of exact secret redaction in the actual evidence exporter. Delivery target: test/phase3b/m4-export.test.ts, “Evidence from the composed runtime redacts the synthetic canary in every file”, line 10. B22 identifies the exact-value replacement in packages/supervisor/src/environment.ts.

5b — Declined because the change would forge a pending approval in the actual founder client's snapshot. The projection is in packages/broker/src/snapshot.ts. All four R5 tests in test/phase3b/m4-guard.test.tsx target the shared assertion at line 5: “Approvals outside governance are inert and a bound approval uses only the callback”, “An incident disarms the pending decision and takes precedence”, “Empty approvals leave both keys inert with the test and founder clients” and “Catalog and seat actions stay local with the test and founder clients”.

6.1 — Declined because the change would exercise approval resolution outside its authorized focus in the production keyboard router. Target test/phase3b/m4-guard.test.tsx, “Approvals outside governance are inert and a bound approval uses only the callback”, line 18.

6.2 — Declined because the change would exercise approval resolution during an incident by defeating the production incident guards in App.tsx and keyboard-router.ts. Target test/phase3b/m4-guard.test.tsx, “An incident disarms the pending decision and takes precedence”, line 33 or 34 for the hidden decision or its callback.

7.1 — Declined because the requested change forwards client keystrokes to the legacy PTY callback across the governed input boundary. Target test/phase3b/m4-findings.test.tsx, “A connected client isolates every focus from the legacy byte callback”, line 19. The production site is App.tsx, handlePtyWrite.

7.4 — Declined because the requested change would deliver unverified output before the production identity monitors inspect it. Target test/phase3b/m4-findings.test.tsx, “Both monitors parse the output fact before forwarding its bytes”, line 36, covering the two adapters’ live.ts output handlers.

7.6 — Declined because the requested change would exercise writes with a retained token after disconnection through the actual line-buffer.ts dispatch. Target test/phase3b/m4-findings.test.tsx, “Disconnected edits and resizes ignore a retained token and show liveness”, line 62 for the status and line 63 for the request count.

7.7 — Declined because the requested change would reproduce the unsequenced command race in the real PTY dispatch path of in-process-client.ts. Target test/phase3b/m4-findings.test.tsx, “Concurrent commands for one host serialize at its acknowledgement”, line 73 for both acceptances, with the acknowledgement ordering at line 76.

## Limitations

No real surface ran. Controls 1 and 2 and the TUI half of control 3 use a test client for pending approvals because the composed runtime produces none. Control 6 uses both a test client and the composed runtime’s client.

The ledger omits the reason of a pause or close. A legal pty_terminate returns success and performs no termination under B19 item 4. The pair envelope has no organization field. The three registrations supply distinct organizations, so the shared-organization case cannot be encoded in an envelope.

At the binding base, the live terminator closes input and signals each governed process group. For a Founder close and for an interruption, the broker records session_closed when that callback returns. The callback does not wait for process exit, as Phase 3A design §9.5 requires. M4 leaves this defect for the act that commissions M6 and makes no claim about process exit when a close returns.

### Relative source imports

The M3 packet recorded the following source dependencies.

The application package does not declare the source dependencies imported by relative path. The base includes supervisor source imports in `apps/madbridge/src/tui/live/composition.ts`, `apps/madbridge/src/tui/live/subscribe.ts` and `apps/madbridge/src/commands/export-evidence.ts`. Composition also imports `packages/adapter-madv-surface/src`. The M3 files below reference package sources by relative path.

- `apps/madbridge/src/tui/live/line-buffer.ts` — `packages/adapter-claude-code/src/live`, `packages/adapter-madv-surface/src/index`.
- `test/phase3b/dispatch-observation.ts` — `packages/adapter-claude-code/src/live`, `packages/adapter-madv-surface/src/index`, `packages/broker/src/pty-host-supervisor`.
- `test/phase3b/dispatch.test.ts` — `packages/broker/src/pty-host-supervisor`.
- `test/phase3b/line-input.test.tsx` — `packages/broker/src/client`.
- `test/phase3b/malformed-observation.ts` — `packages/adapter-madv-surface/src/live.ts`, `packages/broker/src/pty-host-protocol`, `packages/broker/src/pty-host-supervisor`, `packages/supervisor/src/index`.
- `test/phase3b/pacing-settlement.test.ts` — `packages/supervisor/src/index`, `packages/supervisor/src/snapshot-timer`.
- `test/phase3b/producer.test.ts` — `packages/broker/src/in-process-client`.
- `test/phase3b/transport.ts` — `packages/supervisor/src/index`.
- `test/phase3b/unbridged.ts` — `packages/supervisor/src/build`.

- test/phase3b/m4-finding-helpers.ts imports ../../packages/broker/src/pty-host-supervisor.
- test/phase3b/m4-runtime.ts imports ../../packages/supervisor/src/index.

## Deviations and standing rulings

Halt 1 followed the baseline. The Founder upheld the declined-break halt and assigned its two breaks under B12. The signed first resumption authorized subsequent declines without halting. The earlier report, amendments and one data-only store of 39 authority filenames are recorded in the opening. The Founder reviews that one exec. No retrieval or further store occurred.

Halt 2 followed R1. The terminator returns after signalling the process groups. The Founder amended B18 item 3 to keep the sent verb visible until the request returns, with no claim about process exit. The wording applies to all three verbs. No test takes a position on whether any process has exited. The act commissioning M6 carries the termination-order defect for close and interruption. The first seven breaks of R1 stood, and work resumed at 1h. The halt added no verdict or round.

Prior halt reports: pr/m4-halt-1-report.md 7a9e3a20d2f8d5b006b694f753ecc8cf979c6027fb9835411251781149ebfd62 and pr/m4-halt-2-report.md 4bc39ff7b39465167f1201df79f202f278116099c73c8005a12520cc3af8dc26. Signed second resume message f7f03c24aeed1bcdefff6a11fa98dabd45674ab132faeb7fd9ca0eba7e0b1e5f. Custody checks 215 through 226 passed after correcting the log inventory's awk expression.

Under B11 item 1, before R1 was committed, the input fixture was corrected to await the decoded Escape event and to resume its paused offline session for cleanup. The affected tests kept their original assertions. The failure, cause and passing runs are in logs 122 through 129. R1 commit 7ec47abee9d517d8ad8537650fbdf356561b850d.

Under B11 item 1, before R4 was committed, the admission fixture was corrected to advance the capability record's evaluation and expiration timestamps together. The first constructed record violated the schema's exact validity interval. Log 477 reports the failure and the corrected file run passed all 17 tests. R4 commit 043aa9cce28b9f504a24f56ef11718d0e0dab6d0.

The installer's baseline executable-bit change was restored under the prompt. Number 076 was reserved for a second wait and never written. Log 097's sandbox receipt was corrected in 098. Source searches and metadata commands with nonzero exits are retained in the command register, including the inventory correction in 225 and a source preview whose reader closed the pipe early. No earlier log was rewritten.

Before the R6 commit, the first acknowledgement-order observer timestamped the asynchronous fan-out subscriber. The real host pump settles its acknowledgement before notifying that subscriber. The assertions on the two accepted requests, wire writes and wire acknowledgements passed; the independent subscriber reported its first answer after the second write. Log 604 and the twenty-run measurement in log 610 show the original defect. The corrected observer records the actual acknowledgement promise's settlement at the bridge and counts both wire facts independently. All five ordering assertions and their values were retained. The before and after aggregate logs below give the per-run counts and timing.

The builder and Founder split the breaks under the first resume message. The test assertions still exercise the actual behaviours. The commands and their original logs record every builder break, with restored bytes compared to the current commit. B11 item 3 governed the load waits, including waits and commands approved together and logged separately. B11 item 4 governed the failure-location check before advancing to the next break. B11 item 5 governed reporting corrections. The fixture's id change is restricted to main.tsx.

The final R6 acknowledgement observer adds a relative source import of packages/broker/src/pty-host-supervisor from test/phase3b/m4-finding-helpers.ts. The same real composed client's dispatch, host, acknowledgement and child remain under observation. The observer timestamps the existing acknowledgement function's resolved result for this handle and independently counts the two actual acknowledgement frames. The test's first version timestamped the later fact subscriber instead.

Before the R7 commit, TypeScript rejected the fixture test's expected IDs because a Map lookup can be undefined. The test helper now throws when any execution declaration cannot be resolved. It keeps both assertions and strengthens the input check. The original R7 typecheck and its corrected typecheck are recorded in the command register under B11 item 1.

Several headless TUI test runs emitted React act warnings during background snapshot updates. The original logs retain those diagnostics. They did not change the recorded assertions or Bun's result counts. The full frozen install also toggled the founder-act executable bit; its lock and mode receipts verify that the content stayed identical and the original mode was restored.

## Founder delivery

B12 delivery, publication as a draft, certification on both hosts, transfer of the record and B26 review remain pending. No live operation was performed.

Role-Id: builder
Actor-Id: session:codex/3b-m4-r1
Execution-Surface: codex
