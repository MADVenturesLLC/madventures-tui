# Phase 3B H3 build log

## Commission and identity

DEC-20261201-01, SHA-256 80b79a44aaf9932b9d412e0ea1a6610fb00ea61a7943a5532c5eacc9331c66b4, commissions one offline slice before M6. Local origin/main and the binding base at opening were af3099e187e8f87b9e751eade18f8641fd5ffd3c. The Founder created build/3b-h3-r1 at that commit. The signed prompt has SHA-256 3b6589907775c8b8fb8d9b13281171450b77ed4db4d0e00a578e7885aa2fd43f. Its two amendments are Ruling 1, the timer of B21 item 4, and Ruling 2, the test of B27 item 4.

Codex, OpenAI GPT-6. Exact model string, reasoning effort, session UUID, separate approval-mode field and reviewer identity were not shown. Agent /root, primary, Default collaboration mode. Builder session:codex/3b-h3-r1 on codex. Managed filesystem, workspace-write, restricted network. The Founder supplied on-request and verified zero loaded MCP servers. Working directory /Users/michaeldaley/builds/h3-r1, zsh, America/New_York, 2026-12-01. Git identity daley40-lab <293512385+daley40-lab@users.noreply.github.com>.

The harness showed functions with wait, request_user_input, request_user_input_async, send_message_to_user_async and exec. Inside exec it showed apply_patch, exec_command, write_stdin and clock__curr_time, plus the applicable members of the six names of Addendum 2 B4. It showed clock.sleep and collaboration with followup_task, interrupt_agent, list_agents, send_message, wait_agent and the corresponding member of the six names of Addendum 2 B4. The deferred namespace is included in the six names of Addendum 2 B4. No additional tool appeared. No barred tool or stored orchestration code was used.

The governed executable printed

```text
WARNING: proceeding, even though we could not create PATH aliases: Operation not permitted (os error 1)
codex-cli 0.167.0
```

## Preconditions

1. Both parents of the binding base matched, in order, cc5452c637f212931b3c369e738069fab73f13d5 and 1f4cf3eb2a1fecd51eba2c463dd8d6912c218197. The first-parent diff listed docs/decisions/DEC-20261201-01-m4-records-and-h3.md and docs/verification/phase-3a-correction-rounds.md. The branch was clean, the stash empty and the remote branch list lacked this build branch. Both H3 documents were absent. The eight live modules, seven evidence scripts, two goldens and thirty-one helpers matched the prompt. The Founder supplied empty output directories. The builder observed empty pr and evidence directories and only this session's numbered logs. Logs 008–013, 062 and 085 record these checks.
2. All forty authority blobs were read at HEAD and matched the signed prompt. Every DEC act and addendum showed ISSUED and the Founder's signature. The two files in prompt were the prompt and SHA256.txt. Its check reported OK. Authority pins follow.

```text
80b79a44aaf9932b9d412e0ea1a6610fb00ea61a7943a5532c5eacc9331c66b4  docs/decisions/DEC-20261201-01-m4-records-and-h3.md
c5da9b23faed303ae523e7d8e5ddd9132476c9d2488f359bc6a33247fa68f8c4  docs/decisions/DEC-20261129-01-m3-records-and-m4.md
c50bc6ae33f36a86b0dfefb0942a815a3befc29466414df3cd57c6710b73af24  docs/verification/phase-3b-m4-build-log.md
ddfb4426ab3e99ed68e1fa59f8e25df54c6d94138fcd79e33c430fefe241249f  docs/verification/phase-3b-m4-evidence.md
78e2bed03efd2e466a224f4186971d06c51e7fb85e0b22f0db0e639cd99a4d97  docs/decisions/DEC-20261127-01-m2-records-and-m3.md
3a6259589ad33fd82f207560ca81b138516b4ce967e38523ec592b35c4cce3ac  docs/decisions/DEC-20261125-01-m1-records-and-m2.md
e0f08199567641f47eba567ac0653bfc8f1ed9315b3ddfca8074d535b294cb8e  docs/decisions/DEC-20261123-01-madv-surface-admission-records-and-m1.md
5cd930a3f2dbb8f3a85c63cfba5ed95f8088418ee132e89872d57e63fad75666  docs/decisions/DEC-20261123-01-addendum-1-environment-values-in-logs.md
b7ff8171407289c4b4db9be9c76dfa049fdd8b0fe4f80076613f9aa6b48e43f7  docs/decisions/DEC-20261123-01-addendum-3-first-verdict.md
d373235e424bd7fbe4c1c5b1c5f4954eb1b02165db4e1365d9cfa1533aa93b29  docs/decisions/DEC-20261108-04-phase-3b-standing-commission.md
90e2f541fd0a232390ca0554067a2de8b37f15c933016eafe40ebde2cd2eff17  docs/decisions/DEC-20261108-04-addendum-1-corrections.md
319ba65b340696d66a655e21f648fed742a9c38bcbb1d876776abc27a27a9738  docs/decisions/DEC-20261108-01-phase-3b-approval.md
fa0d114dbe3a37db38a7538e9a5c33da42755a47250d7ae4069233043c6ac85e  docs/decisions/DEC-20261024-01-separation-pin-rule.md
863f0b7bff5e7cc662bfc43084120d6fff39af07daa3117521bc85f887b8d3c9  docs/decisions/DEC-20261016-02-task46-correction.md
3151cb9e178e918f0c07f5a4eb9931fa9d529debedf0ad4d91f5999844883da7  docs/decisions/DEC-20261112-02-model-record.md
38ec4066f5c9487547befc81e00b80b69126d9140f1e66c0a8dcb35e5fe815ef  docs/decisions/DEC-20261108-02-phase-3b-builder-qualification.md
e04b54065b0f0bb465b2d14e14a39f3b31f9cb34a874f6f8210a7d7e74a8c1c1  docs/decisions/DEC-20261108-03-addendum-2-codex-harness.md
f2a0ef1063379902935760d9517b68d532cabf6e24699cdebb789681f78ce15e  docs/decisions/DEC-20261108-03-addendum-3-image-tool.md
e817470aea6be2c176d4ae75856fd793ef982bd28c9eb793df9c9038a5c1dfbc  docs/decisions/DEC-20261108-03-addendum-4-sandbox-halt.md
e86e94a62c7067e4656114afe1713c1478814ffe446d1ffcc8b788accfc3ff3d  docs/decisions/DEC-20261108-03-addendum-5-own-work.md
24cef0ed5c968aa80ada586e473526d0f4f0b1de1331eba1d5a35051b1254ac9  docs/decisions/DEC-20261108-03-addendum-6-names-in-text.md
d90d48718bc4ea6056af6f011f797a78eddcfd14e7111f15f823085c4388bca0  docs/decisions/DEC-20261108-03-addendum-10-second-verdict.md
e2d28cbd12485e9025c928403eb7beead9552ee378b023ddf5bc9e18febe00df  docs/decisions/DEC-20261108-03-addendum-11-governed-build.md
2381ba7b2b3778d4548b64120fe8198e3076e3c25fe28ce64965bf1c8fb902a0  docs/decisions/DEC-20261108-03-addendum-9-first-verdict.md
10cdc674ce746568c963aa2c5c34c95a69d9960ea469438b044bfb5fe4b9e9de  docs/decisions/DEC-20261108-03-phase-3b-h1.md
bc32595bc609e22fdff2712b3fb6e4744840e5f1330a38d3955ce684ea7bea49  docs/decisions/DEC-20261112-01-h1-records-and-merge.md
829248f1e2557ddbcfd33d6456f7056bfce73a008791cb88caa9660a5d979d29  docs/decisions/DEC-20261112-03-addendum-2-gate-repeat.md
41e27eafc24a2eef238c080d1374b90fbe22d609f4ef5cbb66e07cccb5b347a5  docs/decisions/DEC-20261113-01-h2-records-and-merge.md
04342fa77200737b676e51c6523b9813665b3303150309025be40178d9699550  docs/decisions/DEC-20261102-02-hardening-builds.md
6f8f705fb9ea998a4029a240560c40cafb57ebe569494c53fee52d0d82db7c04  docs/decisions/DEC-20261028-01-m22-checkpoint-closure.md
bafa95f9835c0d14d633ec882234b247ac3ff6841452a28d20332520f41a7ac5  docs/decisions/DEC-20261023-01-standing-build-rules.md
249e80e8e76c2168495353128569b63eff7a7d1bd321fc26156b749a4a8a9cf7  docs/decisions/DEC-20261013-03-tests-4-6-ruling.md
011fb63332bd6c85bec4f9a9ec8a52e6805230dda690519a7406afcd371528c5  docs/decisions/DEC-20261104-02-hardening-f-and-task58.md
6bffc2c18927b90f4b5042f312947e5d39853ca53404a58a51b4602eb45652b8  docs/decisions/DEC-20261114-01-madv-surface-release.md
5d8bd4a446d8b3120bddbc34dc11a5fdf83e3a07d9efcd04fbd7b8efdad8d22b  docs/decisions/DEC-20261115-02-phase-3b-m0.md
24f76dbb631d6058e81ccff93d3c9fecb11521b5a876c687ec0da1ee0f9e0a23  docs/decisions/DEC-20261115-02-addendum-3-phase-1-record-check.md
a48bf5457bf17cf5d554e541c5bb3609efacf6ad170ad6e56950b829a4269ccc  docs/superpowers/plans/2026-09-19-phase-3b-live-tui-integration.md
da8f4c8c35f617898368b340d710188686c9dc9faf2b23c4a6b284c1bb4d93fc  docs/superpowers/specs/2026-09-19-phase-3b-live-tui-integration-design.md
472f3179c20f7f41c0e3feb5a65842bf3774cf6df01e8684a3ea86dcd811bce0  docs/superpowers/specs/2026-08-12-phase-3a-runtime-foundation-design.md
0879ede2d3b07e137d1f3d5f75c131285277b44e61f1305d3d0d59da64f1dbca  AGENTS.md
```
3. Log 061 records the cited code. The three A11 blobs matched, in order, 8e63d73f723c3fa7eea2e300c3e378e107957b0b, 2edb02c049dea7b65e5d546bdac35b0933eeb95b and 67f95abdcf8fa75f8c296bc8cbf4fb5e378ce214. The live build receives no caller terminator. The broker awaits its callback before its final row. The callback at this base returns after signalling. Composition drains unbounded, lacks finally and propagates a failed close at both failure exits. The existing client admits a legal termination without dispatch. The cited lines support B21–B24. The numbered quotations below come from log 061.
4. Logs 059, 060, 062 and 076 identify importers and digest pins. No application imports the build seam. Application imports of the supervisor index occur only in live/composition.ts and live/subscribe.ts. Composition importers are confined to test and scripts. Test-only broker bindings occur only in tests and test helpers. The grep found zero module stand-ins using Bun's module mocking API and zero matching dynamic loads and createRequire uses in the requested scopes. The four separated-source pins matched.

```text
2faefe54d7c9be2051bce621629203072515263d58bc69b31bd2fe927faedb01  -
packages/protocol/src/adapter-registry.ts
6d96ef306ae724f0f6a8e2979c1c89388b0a3c9e10ea99f1842be6387bd8c5b4  -
packages/protocol/src/lifecycle-events.ts
9210012a505848a7379ab7b9cf9d840f33197de58f85b23c359653760479c603  -
packages/supervisor/src/build.ts
f728e1e37b0e9907f21875b2396eb2e1025718295d9bcfed7b61216ba1271854  -
bun.lock
a4456b4e2133404912b477ccf0196e4cfa41aed132f117d5ef85d4a25ce99830  -
a4456b4e2133404912b477ccf0196e4cfa41aed132f117d5ef85d4a25ce99830  tui/bun.lock
```
5. The host reported Darwin arm64. The pinned runtime check in logs 007 and 067 reported

```text
/Users/michaeldaley/.bun/bin/bun
/Users/michaeldaley/.bun/bin/bunx
35d20dd0263e5c950194434b925454fdfa9ba6e4467da960410fa05b08a7a5b5  /Users/michaeldaley/.bun/bin/bun
1.4.2
744846f844374847c902b5e7fd59b4342a51ef99
```
6. The frozen install passed. It changed the executable bit on packages/founder-act/src/main.ts. The builder restored it with git checkout and verified a clean tree. Both lockfile digests were a4456b4e2133404912b477ccf0196e4cfa41aed132f117d5ef85d4a25ce99830. TypeScript exited 0 without output. The first logged wait, 068, admitted the bare suite at 1.86. Log number 069 was reserved for an unnecessary second wait. The wait and suite shared one approval, with separate logs. The base list in log 089 accounted for every test and file with zero skips or todos. Log 090 confirmed a clean tree after the suite. The suite printed

```text
 2197 pass
 0 fail
 29102 expect() calls
Ran 2197 tests across 190 files. [354.97s]
```

## Task detail and commit order

The next six commits implement R1 to R6 in order. R7 follows with the evidence and packet. Each test below belongs to the commit for its requirement. The first commit contains this opening alone. The full run precedes the final build-log commit and the gates run on that commit.

### R1 · B21 items 1–3 and 6 · B27 items 1 and 2

Export terminateLiveGovernedProcesses only from packages/supervisor/src/build.ts. The seam's supplied terminator has priority. Only live builds with no override select the new function. Start containment for all hosts concurrently with one monotonic deadline 5000 ms from entry using HOST_DEADLINES_MS.outerBound. Use host.hostPid and the matching build child records and replayed launched facts for childPid and pgid. Drain facts and require settlement plus absence of all known host PIDs, child PIDs and negative PGIDs by signal 0. Treat only ESRCH as absence. Use the existing escalateWedgedHost ladder, including the delegated responsive path and group containment on failure. Do not start another 5000 ms wait per host. Reject an incomplete close. Update only the build pin on line 30 of harness-separation.test.ts in the same commit, and run that whole test file.

Use the real openTransport build driving its private transport stand-ins, with the installed attesters and real PTY hosts. Wrap the actual ledger instance's synchronous append. At session_closed probe every known host, child and group. Record the close control through the real founder client, its sent word at dispatch and completion, its final hint, and ledger row order. An explicit test-owned Bun child in its own process group supplies all IDs to each wedged stand-in. Its handle replays a launched fact and withholds stream completion. The test joins the child on cleanup. Escalation and containment signals are the production ladder's. Direct test cleanup can signal only its own child's PID. All probes use signal 0.

Use real, private SQLite ledgers with RuntimeBroker and createInProcessBrokerClient for founder close, interrupt and publishIncident. Use synthetic fixed reasons. The durable phase must be closing with no session_closed. Founder close can have fencing_token_invalidated as its final row. Its SessionControl must show NO RESULT. The direct wedged case expects rejection at 5000 ms and below a 6500 ms scheduling ceiling. Give each bound test a longer Bun timeout. Planned shared helpers in test/phase3b are h3-fixture.ts, h3-broker.ts, h3-close-observation.ts, h3-rejection.ts and h3-process.ts.

| Test file | Test | Break |
| --- | --- | --- |
| test/phase3b/h3-founder-close.test.ts | Founder close records session_closed after both hosts and their children and groups are gone | 1a |
| packages/supervisor/test/h3-termination.test.ts | The live terminator rejects a host without a completed fact stream at the outer bound | 1b |
| same | Founder close leaves durable closing and shows NO RESULT on incomplete containment | 1b |
| same | Interruption leaves durable closing on incomplete containment | 1b |
| same | A published incident leaves durable closing on incomplete containment | 1b |

1a substitutes the base fast terminator in build.ts for live builds. 1b changes the outer-bound rejection in that file to a return. Restore built bytes and the committed pin before subsequent work.

### R2 · B21 items 4 and 5 · B27 items 3 and 4

In composition.ts export closeActive, add the single scheduler import and use scheduler.wait(5000) with an AbortController. Race a concurrent drain of all hosts against that one wait. Abort immediately upon drain settlement and release all adapters, the client and ledger in finally, even on errors. Both activate and present catch close rejection at the existing failure exits. Composition holds one timer that the existing name-based scans do not detect. Check cancellation on Bun 1.4.2 through a fresh child with an immediately ending stream. It must exit within 2500 ms, racing a 6500 ms ceiling. Other drain cases race against 6500 ms with a Bun test timeout above the ceiling. Gate on observable results.

Use a real private broker, client and ledger with a test adapter and controlled fact stream for direct closes. Use a freshly spawned pinned Bun child with --no-env-file, explicit disposable paths, and no copied environment for the quick drain and the module stand-in. The isolated module stand-in loads before composition. runPurePreflight returns a successful stand-in plan. runLiveTransactionalBuild returns a successful build with a rejected client snapshot, recording host, adapters, client and ledger. rollbackBuild is the only other runtime import and fails the test if called. Type imports are erased. Supply a nonactive snapshot for activate and an active snapshot with throwing present for present. Check both component names, absence of uncaught rejection and all releases. Planned helpers under test/phase3b are h3-close-active.ts, h3-drain-child.ts and h3-composition-child.ts. Only the last helper uses the module stand-in.

| Test file | Test | Break |
| --- | --- | --- |
| test/phase3b/h3-close-active.test.ts | A returning close bounds the fact drain and releases every resource | 1d |
| same | A rejected close bounds the fact drain and releases every resource | 1c, 1d |
| same | An interrupted closing session bounds the fact drain and releases every resource | 1d |
| same | A settled fact stream immediately cancels the close deadline in a child runtime | 1e |
| test/phase3b/h3-composition-failures.test.ts | Activate and present report their own failures after a rejected close releases resources | 1f, 1g |

Breaks 1c–1g touch composition.ts alone. Move releases past the waits outside finally for 1c, remove the wait bound for 1d, remove its cancellation for 1e, and remove each failure exit's catch separately for 1f and 1g.

### R3 · B22 · B27 item 5

After legality in bindClient, refuse pty_terminate with the captured commandId, invariant_failure and the fixed detail pty termination unavailable. Use the existing dispatch switch. Change only line 713 of packages/broker/test/in-process-client.test.ts to check the exact mutable-kind refusal. In test/phase3b/h3-pty-terminate.test.ts use the real live founder client, a build adapter's execution client and a new in-process founder client. Record frames by forwarding each handle's send, and compare ledger rows and phase around each request. Exercise earlier legality refusals including a closed session and a mismatched session. Share the observation in test/phase3b/h3-pty-observation.ts. Breaks 2a and 2b touch packages/broker/src/in-process-client.ts only.

| Test | Break |
| --- | --- |
| Three broker clients refuse legal PTY termination without a frame or a state change | 2a, restore base success |
| PTY termination keeps earlier legality refusals including a closed session | 2b, move refusal before legality |

### R4 · B23 · B27 item 6

Test only. Render GovernancePane with false and null projections and its explicit control word. Give SessionControl a recording paneClient from the existing fixture and confirm a close through the actual keyboard method. Test file apps/madbridge/test/h3-governance.test.tsx. Each case has its own observation.

| Test | Break and file |
| --- | --- |
| A disconnected governance pane displays its control word | 3a, remove the control word in GovernancePane.tsx |
| An unknown connection displays its governance control word | 3a, same branch |
| A confirmed close sends the fixed operator reason | 3b, empty the close reason in session-control.ts |

### R5 · B24 items 1, 2 and 7 · B27 item 7

Extend moduleReach's existing dynamic-load classification for runtime access to node:module's createRequire, including aliased named imports and namespace access. Carry those findings through the existing runtimeModuleSet traversal to item 13. Keep type-only edges excluded. Extend findModuleSpecifierImporters to apply its current path normalization to the string argument of a lazy import. Preserve every existing assertion and test name. Run all of test/phase3a/architecture-phase3a.test.ts so items 12–15 and the other two importer checks run. Break 4.1 targets item 13's whole-CLI dynamic-load assertion from commands/doctor.ts. Break 4.2 targets item 15's importer assertion from test/phase3a/runtime-harness.ts. Both are the changes named by B27. No change to production routing is committed.

### R6 · B24 items 3–6 · B27 item 7

Use private records and a private storage root. Exercise non-enumerable macOS surplus on Linux, mixed observed OS fields on macOS, and two Linux hashes sharing 63 digits with distinct observations and a newer non-match. In capabilityRecordFilename snapshot record.host and each Linux value once, reject empty and non-string values with CapabilityRecordError, and hash only the original three identity fields. The existing timestamp, macOS prefix and Linux full digest and host digest determine the two valid filenames.

| File | Test | Break |
| --- | --- | --- |
| packages/protocol/test/h3-capability-record.test.ts | Linux records reject a non-enumerable macOS host field | 4.3 |
| same | Mixed Linux and macOS observations make a macOS record stale | 4.4 |
| packages/storage/test/h3-capability-store.test.ts | Linux selection distinguishes two binary hashes sharing 63 digits | 4.5 |
| packages/protocol/test/h3-capability-record.test.ts | Linux filenames reject empty and non-string host values | 4.6a |
| same | Filename construction reads record.host once | 4.6b |
| same | Filename construction reads each Linux host value once | 4.6c |
| same | Valid macOS and Linux records keep their filenames | 4.6d |

Use a new shared capability fixture under test/phase3b/h3-capability.ts. Break 4.3 substitutes Object.keys for Reflect.ownKeys, 4.4 removes the mixed-observation guard, 4.6a removes the filename's non-empty-string validation, 4.6b rereads the host and 4.6c rereads a Linux field. Each touches capability-record.ts only. Extra break 4.6d changes the legacy macOS filename extension in that function to demonstrate the valid-name check. Break 4.5 changes only the full-hash comparison in capability-store.ts to a prefix comparison.

### R7 · B29

scripts/phase3b/h3-evidence.ts will use the same observers as the tests and write three offline JSON source transcripts into the explicit evidence directory. Tests sharing those observations use disposable transcript folders. Record every source digest in SHA256.txt. Show close order and liveness at append, elapsed time and durable closing on rejection with NO RESULT, and the exact legal refusal with frame, phase and ledger observations. The packet will identify every field condensed or substituted and carry the M4 limitations applicable under B29, the timer and the isolated module stand-in. The script is outside the CLI graph.

### Relative imports and verification

Production build.ts retains package-source imports from broker and pty-host. Composition retains the supervisor and adapter-madv-surface source imports. The modified broker test retains its relative broker source imports. New direct package-source imports are planned in h3-broker.ts (broker runtime and client), h3-rejection.ts (supervisor build and broker host types), h3-pty-observation.ts (broker client), h3-composition-child.ts (supervisor index for the stand-in), h3-close-active.ts (supervisor build state and broker handles as needed) and the new package tests where they use their package's local src. The closing inventory will give the observed paths. H3 adds no dependency declarations. The fixture roots use a realpath of a private mkdtemp child of the account home. Child environments contain explicit private home, temp, PATH and storage paths. No capability test uses default storage.

Record each deliberate break after its requirement commit. Review the preceding failure and assert restoration against its committed blob. Run the full suite at R7, compare lists with multiplicities, then run the B30 gates at the final documentation commit.

## Quoted base source

File and line prefixes identify the base. Trailing horizontal whitespace was removed. Log 061 has SHA-256 296e2a614ca72d746ebeec70f7314500211dd299bde93dda523847e6e2ffe871.

```text
packages/supervisor/src/build.ts:1: import { existsSync, realpathSync } from "node:fs";
packages/supervisor/src/build.ts:2: import { join, resolve, sep } from "node:path";
packages/supervisor/src/build.ts:3: import {
packages/supervisor/src/build.ts:4:   GENESIS_HASH,
packages/supervisor/src/build.ts:5:   INITIAL_LIFECYCLE_STATE,
packages/supervisor/src/build.ts:6:   Ledger,
packages/supervisor/src/build.ts:7:   computeEventHash,
packages/supervisor/src/build.ts:8:   reduceLedgerEvent,
packages/supervisor/src/build.ts:9:   type LedgerRow,
packages/supervisor/src/build.ts:10:   type LifecyclePhase,
packages/supervisor/src/build.ts:11:   type LifecycleState,
packages/supervisor/src/build.ts:12: } from "@madventures/ledger";
packages/supervisor/src/build.ts:13: import {
packages/supervisor/src/build.ts:14:   ADAPTER_REGISTRY,
packages/supervisor/src/build.ts:15:   PROTOCOL_VERSION,
packages/supervisor/src/build.ts:16:   canonicalJson,
packages/supervisor/src/build.ts:17:   type AdapterRegistrationV1,
packages/supervisor/src/build.ts:18:   type SessionLifecycleEventV1,
packages/supervisor/src/build.ts:19:   type SurfaceId,
packages/supervisor/src/build.ts:20:   type TaskEnvelopeV1,
packages/supervisor/src/build.ts:21: } from "@madventures/protocol";
packages/supervisor/src/build.ts:22: import { createSessionStorage, rollbackSessionStorage, type SessionStorage } from "@madventures/storage";
packages/supervisor/src/build.ts:23: import { invalidateToken, issueInitialToken } from "../../broker/src/fencing";
packages/supervisor/src/build.ts:24: import { HOST_DEADLINES_MS, terminateChildGroup } from "../../pty-host/src/signals";
packages/supervisor/src/build.ts:25: import {
packages/supervisor/src/build.ts:26:   createInProcessBrokerClient,
packages/supervisor/src/build.ts:27:   createLiveFounderClient,
packages/supervisor/src/build.ts:28:   type HostBridge,
packages/supervisor/src/build.ts:29:   type InProcessBrokerClient,
packages/supervisor/src/build.ts:30:   type StampedBrokerSnapshot,
packages/supervisor/src/build.ts:31: } from "../../broker/src/in-process-client";
packages/supervisor/src/build.ts:32: import {
packages/supervisor/src/build.ts:33:   spawnPtyHost,
packages/supervisor/src/build.ts:34:   escalateWedgedHost,
packages/supervisor/src/build.ts:35:   sendAcknowledgedCommand,
packages/supervisor/src/build.ts:36:   type HostLaunchDescriptor,
packages/supervisor/src/build.ts:37:   type PtyHostHandle,
packages/supervisor/src/build.ts:38: } from "../../broker/src/pty-host-supervisor";
packages/supervisor/src/build.ts:39: import {
packages/supervisor/src/build.ts:40:   RuntimeBroker,
packages/supervisor/src/build.ts:41:   type GovernedProcessTerminator,
packages/supervisor/src/build.ts:42:   type LifecycleObservation,
packages/supervisor/src/build.ts:43:   type RuntimeBrokerDeps,
packages/supervisor/src/build.ts:44:   type RuntimeBrokerSources,
packages/supervisor/src/build.ts:45: } from "../../broker/src/runtime-broker";
packages/supervisor/src/build.ts:46: import { projectSnapshot } from "../../broker/src/snapshot";
packages/supervisor/src/build.ts:47: import type { ExecutionSnapshot } from "../../broker/src/client";
packages/supervisor/src/build.ts:48: import type { LaunchExecution, LaunchPlan } from "./preflight";
(lines omitted)
packages/supervisor/src/build.ts:146: export interface LiveBuildInput extends BuildInput {
packages/supervisor/src/build.ts:147:   readonly signal: AbortSignal;
packages/supervisor/src/build.ts:148:   readonly attesterFor: (surface: SurfaceId) => LiveSurfaceAttester | undefined;
packages/supervisor/src/build.ts:149: }
(lines omitted)
packages/supervisor/src/build.ts:315:   for (const host of [...state.hosts].reverse()) await attempt(async () => {
packages/supervisor/src/build.ts:316:     const child = state.children.find(child => child.executionId === host.executionId);
packages/supervisor/src/build.ts:317:     let pgid = child?.pgid ?? 0;
packages/supervisor/src/build.ts:318:     const localChildren = new Set(child?.childPid == null ? [] : [child.childPid]);
packages/supervisor/src/build.ts:319:     let settled = false;
packages/supervisor/src/build.ts:320:     let bypassed = false;
packages/supervisor/src/build.ts:321:     const facts = (async () => {
packages/supervisor/src/build.ts:322:       for await (const fact of host.handle.facts()) {
packages/supervisor/src/build.ts:323:         if (fact.kind === "launched") {
packages/supervisor/src/build.ts:324:           pgid = fact.pgid;
packages/supervisor/src/build.ts:325:           localChildren.add(fact.childPid);
packages/supervisor/src/build.ts:326:           childPids.add(fact.childPid);
packages/supervisor/src/build.ts:327:           if (bypassed) host.handle.killPgid();
packages/supervisor/src/build.ts:328:         }
packages/supervisor/src/build.ts:329:       }
packages/supervisor/src/build.ts:330:     })().catch(error => { errors.push(error); }).finally(() => { settled = true; });
packages/supervisor/src/build.ts:331:     const started = performance.now();
packages/supervisor/src/build.ts:332:     let delegated = false;
packages/supervisor/src/build.ts:333:     await attempt(async () => {
packages/supervisor/src/build.ts:334:       delegated = (await escalateWedgedHost(host.handle, pgid, host.hostPid)).state === "S1";
packages/supervisor/src/build.ts:335:       bypassed = !delegated;
packages/supervisor/src/build.ts:336:       if (bypassed) host.handle.killPgid();
packages/supervisor/src/build.ts:337:     });
packages/supervisor/src/build.ts:338:     const lifeline = state.lifelines.find(line => line.executionId === host.executionId);
packages/supervisor/src/build.ts:339:     await attempt(() => {
packages/supervisor/src/build.ts:340:       if (lifeline !== undefined) {
packages/supervisor/src/build.ts:341:         lifeline.close(); closedLifelines.add(lifeline); descriptorsClosed += 1;
packages/supervisor/src/build.ts:342:       } else host.handle.closeStdin();
packages/supervisor/src/build.ts:343:     });
packages/supervisor/src/build.ts:344:     const absent = () => settled && !rollbackProcessAlive(host.hostPid)
packages/supervisor/src/build.ts:345:       && [...localChildren].every(pid => !rollbackProcessAlive(pid))
packages/supervisor/src/build.ts:346:       && (pgid <= 1 || !rollbackProcessAlive(-pgid));
packages/supervisor/src/build.ts:347:     while (!absent() && performance.now() - started < HOST_DEADLINES_MS.outerBound) await Bun.sleep(10);
packages/supervisor/src/build.ts:348:     if (!absent() && delegated) {
packages/supervisor/src/build.ts:349:       // S1 acknowledges delegation; only an expired completion bound permits bypass.
packages/supervisor/src/build.ts:350:       await escalateWedgedHost(host.handle, pgid, host.hostPid);
packages/supervisor/src/build.ts:351:       bypassed = true;
packages/supervisor/src/build.ts:352:       host.handle.killPgid();
packages/supervisor/src/build.ts:353:     }
packages/supervisor/src/build.ts:354:     const finalDeadline = performance.now() + HOST_DEADLINES_MS.terminationStarted;
packages/supervisor/src/build.ts:355:     while (!absent() && performance.now() < finalDeadline) await Bun.sleep(10);
packages/supervisor/src/build.ts:356:     host.handle.killPgid(); // Include a launched fact that arrived after initial escalation.
packages/supervisor/src/build.ts:357:     if (!absent()) throw new Error(`rollback_host_containment_incomplete pid=${host.hostPid}`);
packages/supervisor/src/build.ts:358:     await facts;
packages/supervisor/src/build.ts:359:     descriptorsClosed += 1;
packages/supervisor/src/build.ts:360:   });
(lines omitted)
packages/supervisor/src/build.ts:465:   const iterator = host.handle.facts()[Symbol.asyncIterator]();
(lines omitted)
packages/supervisor/src/build.ts:562: export function runLiveTransactionalBuild(input: LiveBuildInput): Promise<BuildResult> {
packages/supervisor/src/build.ts:563:   return executeBuild(publicBuildInput(input), {}, { signal: input.signal, attesterFor: input.attesterFor });
packages/supervisor/src/build.ts:564: }
packages/supervisor/src/build.ts:565:
packages/supervisor/src/build.ts:566: function publicBuildInput(input: BuildInput): BuildInput {
packages/supervisor/src/build.ts:567:   return input !== null && typeof input === "object"
packages/supervisor/src/build.ts:568:       ? {
packages/supervisor/src/build.ts:569:           sessionId: input.sessionId,
packages/supervisor/src/build.ts:570:           envelope: input.envelope,
packages/supervisor/src/build.ts:571:           plan: input.plan,
packages/supervisor/src/build.ts:572:           ...(input.injectFailureAt !== undefined ? { injectFailureAt: input.injectFailureAt } : {}),
packages/supervisor/src/build.ts:573:         }
packages/supervisor/src/build.ts:574:       : ({} as BuildInput);
packages/supervisor/src/build.ts:575: }
(lines omitted)
packages/supervisor/src/build.ts:583: export async function runTransactionalBuildWithDependencies(
packages/supervisor/src/build.ts:584:   input: BuildWithDependenciesInput,
packages/supervisor/src/build.ts:585:   overrides: BuildDependencies = {},
packages/supervisor/src/build.ts:586: ): Promise<BuildResult> {
packages/supervisor/src/build.ts:587:   return executeBuild(input, overrides);
packages/supervisor/src/build.ts:588: }
packages/supervisor/src/build.ts:589:
packages/supervisor/src/build.ts:590: async function executeBuild(
packages/supervisor/src/build.ts:591:   input: BuildWithDependenciesInput,
packages/supervisor/src/build.ts:592:   overrides: BuildDependencies,
packages/supervisor/src/build.ts:593:   live?: Pick<LiveBuildInput, "signal" | "attesterFor">,
packages/supervisor/src/build.ts:594: ): Promise<BuildResult> {
packages/supervisor/src/build.ts:595:   const rawInput = (input !== null && typeof input === "object" ? input : {}) as Partial<BuildWithDependenciesInput>;
packages/supervisor/src/build.ts:596:   const sessionId = typeof rawInput.sessionId === "string" ? rawInput.sessionId : "";
packages/supervisor/src/build.ts:597:   const envelope = rawInput.envelope as TaskEnvelopeV1;
packages/supervisor/src/build.ts:598:   const plan = rawInput.plan as LaunchPlan;
packages/supervisor/src/build.ts:599:   const injectFailureAt = rawInput.injectFailureAt;
packages/supervisor/src/build.ts:600:
packages/supervisor/src/build.ts:601:   const sources = overrides.sources ?? rawInput.sources ?? createDefaultSources();
packages/supervisor/src/build.ts:602:   const resolveRegistration: (surface: SurfaceId) => BuildSurfaceRegistration | undefined =
packages/supervisor/src/build.ts:603:     overrides.registration ??
packages/supervisor/src/build.ts:604:     rawInput.registration ??
packages/supervisor/src/build.ts:605:     ((surface: SurfaceId) => ADAPTER_REGISTRY.get(surface));
packages/supervisor/src/build.ts:606:   const spawnHost = overrides.spawnHost ?? rawInput.spawnHost ?? spawnPtyHost;
packages/supervisor/src/build.ts:607:   const terminateGovernedProcesses =
packages/supervisor/src/build.ts:608:     overrides.terminateGovernedProcesses ?? rawInput.terminateGovernedProcesses;
(lines omitted)
packages/supervisor/src/build.ts:691:   const makeBrokerDeps = (ledgerInstance: Ledger): RuntimeBrokerDeps => ({
packages/supervisor/src/build.ts:692:     ledger: ledgerInstance,
packages/supervisor/src/build.ts:693:     provenance: {
packages/supervisor/src/build.ts:694:       taskEnvelopeHash: envelope.envelope_hash,
packages/supervisor/src/build.ts:695:       repositoryFingerprint: envelope.repository_fingerprint,
packages/supervisor/src/build.ts:696:     },
packages/supervisor/src/build.ts:697:     sources,
packages/supervisor/src/build.ts:698:     terminateGovernedProcesses:
packages/supervisor/src/build.ts:699:       terminateGovernedProcesses ??
packages/supervisor/src/build.ts:700:       (async () => {
packages/supervisor/src/build.ts:701:         for (const host of hosts) {
packages/supervisor/src/build.ts:702:           try {
packages/supervisor/src/build.ts:703:             host.handle.closeStdin();
packages/supervisor/src/build.ts:704:           } catch {}
packages/supervisor/src/build.ts:705:           try {
packages/supervisor/src/build.ts:706:             host.handle.killPgid();
packages/supervisor/src/build.ts:707:           } catch {}
packages/supervisor/src/build.ts:708:         }
packages/supervisor/src/build.ts:709:       }),
packages/supervisor/src/build.ts:710:     observe: (obs) => {
packages/supervisor/src/build.ts:711:       observeLifecycle?.(obs);
packages/supervisor/src/build.ts:712:     },
packages/supervisor/src/build.ts:713:   });
(lines omitted)
packages/supervisor/src/build.ts:1293:   if (activeSnapshot === null || activeSnapshot.phase !== "active") {
packages/supervisor/src/build.ts:1294:     return failAt("activate", "activation_failed");
packages/supervisor/src/build.ts:1295:   }
packages/supervisor/src/build.ts:1296:
packages/supervisor/src/build.ts:1297:   return Object.freeze({
packages/supervisor/src/build.ts:1298:     ok: true as const,
packages/supervisor/src/build.ts:1299:     snapshot: activeSnapshot,
packages/supervisor/src/build.ts:1300:     steps: BUILD_STEPS,
packages/supervisor/src/build.ts:1301:     state: snapshotPartialState(),
packages/supervisor/src/build.ts:1302:   });
(lines omitted)
packages/pty-host/src/signals.ts:33: export const HOST_DEADLINES_MS: {
packages/pty-host/src/signals.ts:34:   readonly ack: 250;
packages/pty-host/src/signals.ts:35:   readonly terminationStarted: 500;
packages/pty-host/src/signals.ts:36:   readonly responsiveChildGrace: 2000;
packages/pty-host/src/signals.ts:37:   readonly outerBound: 5000;
packages/pty-host/src/signals.ts:38: } = {
packages/pty-host/src/signals.ts:39:   ack: 250,
packages/pty-host/src/signals.ts:40:   terminationStarted: 500,
packages/pty-host/src/signals.ts:41:   responsiveChildGrace: 2000,
packages/pty-host/src/signals.ts:42:   outerBound: 5000,
packages/pty-host/src/signals.ts:43: };
(lines omitted)
packages/broker/src/pty-host-supervisor.ts:74: export interface PtyHostHandle {
packages/broker/src/pty-host-supervisor.ts:75:   readonly hostPid: number;
packages/broker/src/pty-host-supervisor.ts:76:   send(f: HostCommandFrame): void;
packages/broker/src/pty-host-supervisor.ts:77:   facts(): AsyncIterable<HostFactFrame>;
packages/broker/src/pty-host-supervisor.ts:78:   closeStdin(): void;
packages/broker/src/pty-host-supervisor.ts:79:   killPgid(): void;
packages/broker/src/pty-host-supervisor.ts:80: }
(lines omitted)
packages/broker/src/pty-host-supervisor.ts:789:     killPgid: () => {
packages/broker/src/pty-host-supervisor.ts:790:       if (reportedPgid !== null) {
packages/broker/src/pty-host-supervisor.ts:791:         try {
packages/broker/src/pty-host-supervisor.ts:792:           process.kill(-reportedPgid, "SIGKILL");
packages/broker/src/pty-host-supervisor.ts:793:         } catch {
packages/broker/src/pty-host-supervisor.ts:794:           // Group already gone.
packages/broker/src/pty-host-supervisor.ts:795:         }
packages/broker/src/pty-host-supervisor.ts:796:       }
packages/broker/src/pty-host-supervisor.ts:797:     },
(lines omitted)
packages/broker/src/pty-host-supervisor.ts:963: export async function escalateWedgedHost(
packages/broker/src/pty-host-supervisor.ts:964:   handle: PtyHostHandle,
packages/broker/src/pty-host-supervisor.ts:965:   pgid: number,
packages/broker/src/pty-host-supervisor.ts:966:   hostPid: number,
packages/broker/src/pty-host-supervisor.ts:967: ): Promise<EscalationOutcome> {
packages/broker/src/pty-host-supervisor.ts:968:   return startEscalation(handle, pgid, hostPid);
packages/broker/src/pty-host-supervisor.ts:969: }
packages/broker/src/pty-host-supervisor.ts:970:
packages/broker/src/pty-host-supervisor.ts:971: async function startEscalation(handle: PtyHostHandle, pgid: number, hostPid: number, commandStart?: number): Promise<EscalationOutcome> {
packages/broker/src/pty-host-supervisor.ts:972:   const rec = escalationRecordFor(handle);
packages/broker/src/pty-host-supervisor.ts:973:
packages/broker/src/pty-host-supervisor.ts:974:   // ---- Phase dispatch (requirements 2, 5, 4) ----
packages/broker/src/pty-host-supervisor.ts:975:   // Requirement 5: a recorded terminal outcome is returned verbatim. No
packages/broker/src/pty-host-supervisor.ts:976:   // second close, no second signal ladder, no repeated containment.
packages/broker/src/pty-host-supervisor.ts:977:   if (rec.phase === "terminal" && rec.terminalOutcome !== null) {
packages/broker/src/pty-host-supervisor.ts:978:     return rec.terminalOutcome;
packages/broker/src/pty-host-supervisor.ts:979:   }
packages/broker/src/pty-host-supervisor.ts:980:   // Requirement 2: a concurrent caller JOINS the running execution rather
packages/broker/src/pty-host-supervisor.ts:981:   // than sending a second terminate command.
packages/broker/src/pty-host-supervisor.ts:982:   if ((rec.phase === "in_flight_initial" || rec.phase === "in_flight_bypass") && rec.inFlight !== null) {
packages/broker/src/pty-host-supervisor.ts:983:     return rec.inFlight;
packages/broker/src/pty-host-supervisor.ts:984:   }
packages/broker/src/pty-host-supervisor.ts:985:
packages/broker/src/pty-host-supervisor.ts:986:   // Requirement 4: delegated re-entry runs the host-bypassing ladder.
packages/broker/src/pty-host-supervisor.ts:987:   const bypass = commandStart !== undefined || rec.phase === "delegated";
packages/broker/src/pty-host-supervisor.ts:988:
packages/broker/src/pty-host-supervisor.ts:989:   // Safeguard: install the in-flight phase AND the shared promise BEFORE any
packages/broker/src/pty-host-supervisor.ts:990:   // asynchronous suspension, so a concurrent caller arriving in the same
packages/broker/src/pty-host-supervisor.ts:991:   // microtask turn cannot observe a stale "none" phase and start a second
packages/broker/src/pty-host-supervisor.ts:992:   // execution. `runOwnedEscalation` is invoked (not awaited) here; the first
packages/broker/src/pty-host-supervisor.ts:993:   // await inside it happens strictly after this synchronous block completes.
packages/broker/src/pty-host-supervisor.ts:994:   rec.phase = bypass ? "in_flight_bypass" : "in_flight_initial";
packages/broker/src/pty-host-supervisor.ts:995:   const execution = runOwnedEscalation(handle, pgid, hostPid, bypass, rec, commandStart);
packages/broker/src/pty-host-supervisor.ts:996:   rec.inFlight = execution;
packages/broker/src/pty-host-supervisor.ts:997:   return execution;
packages/broker/src/pty-host-supervisor.ts:998: }
packages/broker/src/pty-host-supervisor.ts:999:
packages/broker/src/pty-host-supervisor.ts:1000: /**
packages/broker/src/pty-host-supervisor.ts:1001:  * Owns one escalation execution for a handle.
packages/broker/src/pty-host-supervisor.ts:1002:  *
packages/broker/src/pty-host-supervisor.ts:1003:  * `bypass === false` — initial invocation: register the acknowledgement,
packages/broker/src/pty-host-supervisor.ts:1004:  * send terminate, race ack / `proc.exited` / the 250 ms deadline (C7).
packages/broker/src/pty-host-supervisor.ts:1005:  *
(lines omitted)
packages/broker/src/runtime-broker.ts:60: export type GovernedProcessTerminator = () => Promise<void>;
(lines omitted)
packages/broker/src/runtime-broker.ts:233:
packages/broker/src/runtime-broker.ts:234:   async publish(event: import("@madventures/protocol").BridgeEventV1) {
packages/broker/src/runtime-broker.ts:235:     let row: LedgerRow;
packages/broker/src/runtime-broker.ts:236:     try {
packages/broker/src/runtime-broker.ts:237:       if (this.deps.ledger.hasEventId(event.event_id)) {
packages/broker/src/runtime-broker.ts:238:         return { ok: false as const, commandId: event.event_id, error: "invalid_command" as const, detail: "publish: duplicate event_id" };
packages/broker/src/runtime-broker.ts:239:       }
packages/broker/src/runtime-broker.ts:240:       row = this.deps.ledger.append(event);
packages/broker/src/runtime-broker.ts:241:     } catch {
packages/broker/src/runtime-broker.ts:242:       try {
packages/broker/src/runtime-broker.ts:243:         await this.interrupt("ledger_write_failed", "publish: ledger_write_failed", "high", this.deps.sources.nextEventId(), null, null);
packages/broker/src/runtime-broker.ts:244:       } catch {
packages/broker/src/runtime-broker.ts:245:         // A non-durable interruption still requires teardown; next start reconciles its closure.
packages/broker/src/runtime-broker.ts:246:         if (this.state.phase !== "closing" && this.state.phase !== "closed") {
packages/broker/src/runtime-broker.ts:247:           try { await this.deps.terminateGovernedProcesses(); } catch { /* The returned ledger failure cannot certify teardown. */ }
packages/broker/src/runtime-broker.ts:248:         }
packages/broker/src/runtime-broker.ts:249:       }
packages/broker/src/runtime-broker.ts:250:       return { ok: false as const, commandId: event.event_id, error: "ledger_write_failed" as const, detail: "publish: ledger_write_failed" };
packages/broker/src/runtime-broker.ts:251:     }
packages/broker/src/runtime-broker.ts:252:     this.fold(row);
packages/broker/src/runtime-broker.ts:253:     return { ok: true as const, commandId: event.event_id };
packages/broker/src/runtime-broker.ts:254:   }
packages/broker/src/runtime-broker.ts:255:
packages/broker/src/runtime-broker.ts:256:   async publishIncident(event: import("@madventures/protocol").BridgeEventV1) {
packages/broker/src/runtime-broker.ts:257:     try {
packages/broker/src/runtime-broker.ts:258:       if (this.deps.ledger.hasEventId(event.event_id)) {
packages/broker/src/runtime-broker.ts:259:         return { ok: false as const, commandId: event.event_id, error: "invalid_command" as const, detail: "publish: duplicate event_id" };
packages/broker/src/runtime-broker.ts:260:       }
packages/broker/src/runtime-broker.ts:261:     } catch {
packages/broker/src/runtime-broker.ts:262:       try {
packages/broker/src/runtime-broker.ts:263:         await this.interrupt("ledger_write_failed", "publishIncident: ledger_write_failed", "high", this.deps.sources.nextEventId(), null, null);
packages/broker/src/runtime-broker.ts:264:       } catch {
packages/broker/src/runtime-broker.ts:265:         if (this.state.phase !== "closing" && this.state.phase !== "closed") {
packages/broker/src/runtime-broker.ts:266:           try { await this.deps.terminateGovernedProcesses(); } catch { /* The returned ledger failure cannot certify teardown. */ }
packages/broker/src/runtime-broker.ts:267:         }
packages/broker/src/runtime-broker.ts:268:       }
packages/broker/src/runtime-broker.ts:269:       return { ok: false as const, commandId: event.event_id, error: "ledger_write_failed" as const, detail: "publishIncident: ledger_write_failed" };
packages/broker/src/runtime-broker.ts:270:     }
packages/broker/src/runtime-broker.ts:271:     const payload = event.payload as unknown as import("@madventures/protocol").PublishedIncidentPayloadV1;
packages/broker/src/runtime-broker.ts:272:     const reason = "execution_reported_incident" as const;
packages/broker/src/runtime-broker.ts:273:     const interrupted = {
packages/broker/src/runtime-broker.ts:274:       ...this.record("session_interrupted", {
packages/broker/src/runtime-broker.ts:275:         incident_id: payload.incident_id,
packages/broker/src/runtime-broker.ts:276:         reason: payload.reason,
packages/broker/src/runtime-broker.ts:277:         severity: payload.severity,
packages/broker/src/runtime-broker.ts:278:         source_event_id: event.event_id,
packages/broker/src/runtime-broker.ts:279:         reported_by_execution_id: event.sender_execution_id,
packages/broker/src/runtime-broker.ts:280:       }, reason),
packages/broker/src/runtime-broker.ts:281:       previous_event_hash: computeEventHash(this.head, canonicalJson(event)),
packages/broker/src/runtime-broker.ts:282:     };
packages/broker/src/runtime-broker.ts:283:     reduceLedgerEvent(reduceLedgerEvent(this.state, event), interrupted);
packages/broker/src/runtime-broker.ts:284:     let rows: readonly LedgerRow[];
packages/broker/src/runtime-broker.ts:285:     try {
packages/broker/src/runtime-broker.ts:286:       rows = this.deps.ledger.appendMany([event, interrupted]);
packages/broker/src/runtime-broker.ts:287:     } catch {
packages/broker/src/runtime-broker.ts:288:       try {
packages/broker/src/runtime-broker.ts:289:         await this.interrupt("ledger_write_failed", "publishIncident: ledger_write_failed", "high", this.deps.sources.nextEventId(), null, null);
packages/broker/src/runtime-broker.ts:290:       } catch {
packages/broker/src/runtime-broker.ts:291:         // A non-durable interruption still requires teardown; next start reconciles its closure.
packages/broker/src/runtime-broker.ts:292:         if (this.state.phase !== "closing" && this.state.phase !== "closed") {
packages/broker/src/runtime-broker.ts:293:           try { await this.deps.terminateGovernedProcesses(); } catch { /* The returned ledger failure cannot certify teardown. */ }
packages/broker/src/runtime-broker.ts:294:         }
packages/broker/src/runtime-broker.ts:295:       }
packages/broker/src/runtime-broker.ts:296:       return { ok: false as const, commandId: event.event_id, error: "ledger_write_failed" as const, detail: "publishIncident: ledger_write_failed" };
packages/broker/src/runtime-broker.ts:297:     }
packages/broker/src/runtime-broker.ts:298:     // Fold the source silently so the pair has only its interrupted observation.
packages/broker/src/runtime-broker.ts:299:     this.state = reduceLedgerEvent(this.state, parseRow(rows[0]!));
packages/broker/src/runtime-broker.ts:300:     this.head = rows[0]!.event_hash;
packages/broker/src/runtime-broker.ts:301:     this.fold(rows[1]!);
packages/broker/src/runtime-broker.ts:302:     this.persist(invalidateToken(this.state, "interruption", payload.incident_id, this.fencingContext()));
packages/broker/src/runtime-broker.ts:303:     const terminal = { closure_kind: "interruption", incident_id: payload.incident_id, reason_code: reason } as const;
packages/broker/src/runtime-broker.ts:304:     this.persist(this.record("session_closing", terminal, reason));
packages/broker/src/runtime-broker.ts:305:     await this.deps.terminateGovernedProcesses();
packages/broker/src/runtime-broker.ts:306:     this.persist(this.record("session_closed", terminal, reason));
packages/broker/src/runtime-broker.ts:307:     return { ok: true as const, commandId: event.event_id };
(lines omitted)
packages/broker/src/runtime-broker.ts:330:   async interrupt(
packages/broker/src/runtime-broker.ts:331:     reason: InterruptionReasonCodeV1,
packages/broker/src/runtime-broker.ts:332:     detail: string,
packages/broker/src/runtime-broker.ts:333:     severity: InterruptionSeverity,
packages/broker/src/runtime-broker.ts:334:     incidentId: string,
packages/broker/src/runtime-broker.ts:335:     sourceEventId: string | null,
packages/broker/src/runtime-broker.ts:336:     reportedBy: string | null,
packages/broker/src/runtime-broker.ts:337:   ): Promise<void> {
packages/broker/src/runtime-broker.ts:338:     this.persist(
packages/broker/src/runtime-broker.ts:339:       this.record(
packages/broker/src/runtime-broker.ts:340:         "session_interrupted",
packages/broker/src/runtime-broker.ts:341:         {
packages/broker/src/runtime-broker.ts:342:           incident_id: incidentId,
packages/broker/src/runtime-broker.ts:343:           reason: detail,
packages/broker/src/runtime-broker.ts:344:           severity,
packages/broker/src/runtime-broker.ts:345:           source_event_id: sourceEventId,
packages/broker/src/runtime-broker.ts:346:           reported_by_execution_id: reportedBy,
packages/broker/src/runtime-broker.ts:347:         },
packages/broker/src/runtime-broker.ts:348:         reason,
packages/broker/src/runtime-broker.ts:349:       ),
packages/broker/src/runtime-broker.ts:350:     );
packages/broker/src/runtime-broker.ts:351:     this.persist(invalidateToken(this.state, "interruption", incidentId, this.fencingContext()));
packages/broker/src/runtime-broker.ts:352:     const terminal = { closure_kind: "interruption", incident_id: incidentId, reason_code: reason } as const;
packages/broker/src/runtime-broker.ts:353:     this.persist(this.record("session_closing", terminal, reason));
packages/broker/src/runtime-broker.ts:354:     await this.deps.terminateGovernedProcesses();
packages/broker/src/runtime-broker.ts:355:     this.persist(this.record("session_closed", terminal, reason));
packages/broker/src/runtime-broker.ts:356:   }
packages/broker/src/runtime-broker.ts:357:
packages/broker/src/runtime-broker.ts:358:   /**
packages/broker/src/runtime-broker.ts:359:    * Founder close: `session_closing` → `fencing_token_invalidated` →
packages/broker/src/runtime-broker.ts:360:    * governed-process termination → `session_closed`. Closing and invalidation
packages/broker/src/runtime-broker.ts:361:    * are separate durable prefixes. A rejecting terminator leaves the session at
packages/broker/src/runtime-broker.ts:362:    * durable `closing`.
packages/broker/src/runtime-broker.ts:363:    */
packages/broker/src/runtime-broker.ts:364:   async founderClose(commandId: string): Promise<void> {
packages/broker/src/runtime-broker.ts:365:     const terminal = {
packages/broker/src/runtime-broker.ts:366:       command_id: commandId,
packages/broker/src/runtime-broker.ts:367:       authorized_by: "founder",
packages/broker/src/runtime-broker.ts:368:       closure_kind: "founder",
packages/broker/src/runtime-broker.ts:369:       incident_id: null,
packages/broker/src/runtime-broker.ts:370:     } as const;
packages/broker/src/runtime-broker.ts:371:     this.persist(this.record("session_closing", terminal, null));
packages/broker/src/runtime-broker.ts:372:     this.persist(invalidateToken(this.state, "founder_close", null, this.fencingContext()));
packages/broker/src/runtime-broker.ts:373:     await this.deps.terminateGovernedProcesses();
packages/broker/src/runtime-broker.ts:374:     this.persist(this.record("session_closed", terminal, null));
packages/broker/src/runtime-broker.ts:375:   }
(lines omitted)
apps/madbridge/src/tui/live/session-control.ts:1: import type { BrokerClient, BrokerCommand } from "@madventures/broker";
apps/madbridge/src/tui/live/session-control.ts:2:
apps/madbridge/src/tui/live/session-control.ts:3: type Verb = "pause" | "resume" | "close";
apps/madbridge/src/tui/live/session-control.ts:4: type Client = Pick<BrokerClient, "getSnapshot" | "request">;
apps/madbridge/src/tui/live/session-control.ts:5: const hint = "p pause | r resume | c close";
apps/madbridge/src/tui/live/session-control.ts:6: const reason = "Operator confirmed session control.";
apps/madbridge/src/tui/live/session-control.ts:7:
apps/madbridge/src/tui/live/session-control.ts:8: export class SessionControl {
apps/madbridge/src/tui/live/session-control.ts:9:   private selected: Verb | null = null;
apps/madbridge/src/tui/live/session-control.ts:10:   private busy = false;
apps/madbridge/src/tui/live/session-control.ts:11:   private word = hint;
apps/madbridge/src/tui/live/session-control.ts:12:   private readonly listeners = new Set<() => void>();
apps/madbridge/src/tui/live/session-control.ts:13:
apps/madbridge/src/tui/live/session-control.ts:14:   constructor(private readonly client: Client) {}
apps/madbridge/src/tui/live/session-control.ts:15:
apps/madbridge/src/tui/live/session-control.ts:16:   readonly status = () => this.word;
apps/madbridge/src/tui/live/session-control.ts:17:   readonly subscribe = (listener: () => void) => {
apps/madbridge/src/tui/live/session-control.ts:18:     this.listeners.add(listener);
apps/madbridge/src/tui/live/session-control.ts:19:     return () => { this.listeners.delete(listener); };
apps/madbridge/src/tui/live/session-control.ts:20:   };
apps/madbridge/src/tui/live/session-control.ts:21:
apps/madbridge/src/tui/live/session-control.ts:22:   private show(word: string): void {
apps/madbridge/src/tui/live/session-control.ts:23:     this.word = word;
apps/madbridge/src/tui/live/session-control.ts:24:     for (const listener of this.listeners) listener();
apps/madbridge/src/tui/live/session-control.ts:25:   }
apps/madbridge/src/tui/live/session-control.ts:26:
apps/madbridge/src/tui/live/session-control.ts:27:   cancel(): void {
apps/madbridge/src/tui/live/session-control.ts:28:     if (this.selected === null) return;
apps/madbridge/src/tui/live/session-control.ts:29:     this.selected = null;
apps/madbridge/src/tui/live/session-control.ts:30:     this.show(hint);
apps/madbridge/src/tui/live/session-control.ts:31:   }
apps/madbridge/src/tui/live/session-control.ts:32:
apps/madbridge/src/tui/live/session-control.ts:33:   key(data: string): void {
apps/madbridge/src/tui/live/session-control.ts:34:     if (this.busy) return;
apps/madbridge/src/tui/live/session-control.ts:35:     const verb = data === "p" ? "pause" : data === "r" ? "resume" : data === "c" ? "close" : null;
apps/madbridge/src/tui/live/session-control.ts:36:     if (verb !== null) {
apps/madbridge/src/tui/live/session-control.ts:37:       this.selected = verb;
apps/madbridge/src/tui/live/session-control.ts:38:       this.show(verb.toUpperCase() + " — Enter to send, Esc to cancel");
apps/madbridge/src/tui/live/session-control.ts:39:     } else if (data === "\r" || data === "\n") {
apps/madbridge/src/tui/live/session-control.ts:40:       if (this.selected !== null) void this.confirm(this.selected);
apps/madbridge/src/tui/live/session-control.ts:41:     } else {
apps/madbridge/src/tui/live/session-control.ts:42:       this.cancel();
apps/madbridge/src/tui/live/session-control.ts:43:     }
apps/madbridge/src/tui/live/session-control.ts:44:   }
apps/madbridge/src/tui/live/session-control.ts:45:
apps/madbridge/src/tui/live/session-control.ts:46:   private async confirm(verb: Verb): Promise<void> {
apps/madbridge/src/tui/live/session-control.ts:47:     this.selected = null;
apps/madbridge/src/tui/live/session-control.ts:48:     this.busy = true;
apps/madbridge/src/tui/live/session-control.ts:49:     let requested = false;
apps/madbridge/src/tui/live/session-control.ts:50:     this.show(hint);
apps/madbridge/src/tui/live/session-control.ts:51:     try {
apps/madbridge/src/tui/live/session-control.ts:52:       const snapshot = await this.client.getSnapshot();
apps/madbridge/src/tui/live/session-control.ts:53:       if (snapshot.connected !== true) {
apps/madbridge/src/tui/live/session-control.ts:54:         this.show(snapshot.connected === false ? "STREAM ENDED" : "NO CONNECTION");
apps/madbridge/src/tui/live/session-control.ts:55:         return;
apps/madbridge/src/tui/live/session-control.ts:56:       }
apps/madbridge/src/tui/live/session-control.ts:57:       const base = { commandId: crypto.randomUUID(), sessionId: snapshot.sessionId };
apps/madbridge/src/tui/live/session-control.ts:58:       const command: BrokerCommand = verb === "resume" ? { ...base, kind: "session_resume" }
apps/madbridge/src/tui/live/session-control.ts:59:         : { ...base, kind: verb === "pause" ? "session_pause" : "session_close", reason };
apps/madbridge/src/tui/live/session-control.ts:60:       this.show(verb.toUpperCase() + " SENT");
apps/madbridge/src/tui/live/session-control.ts:61:       requested = true;
apps/madbridge/src/tui/live/session-control.ts:62:       const result = await this.client.request(command);
apps/madbridge/src/tui/live/session-control.ts:63:       this.show(result.ok ? hint : result.error.replaceAll("_", " ").toUpperCase());
apps/madbridge/src/tui/live/session-control.ts:64:     } catch {
apps/madbridge/src/tui/live/session-control.ts:65:       this.show(requested ? "NO RESULT" : "HOST UNAVAILABLE");
apps/madbridge/src/tui/live/session-control.ts:66:     } finally {
apps/madbridge/src/tui/live/session-control.ts:67:       this.busy = false;
apps/madbridge/src/tui/live/session-control.ts:68:     }
apps/madbridge/src/tui/live/session-control.ts:69:   }
apps/madbridge/src/tui/live/session-control.ts:70: }
(lines omitted)
apps/madbridge/src/tui/live/composition.ts:1: import type { BrokerClient } from "@madventures/broker";
apps/madbridge/src/tui/live/composition.ts:2: import { parseTaskEnvelope, type TaskEnvelopeV1 } from "@madventures/protocol";
apps/madbridge/src/tui/live/composition.ts:3: import { attestClaudeSession } from "@madventures/adapter-claude-code";
apps/madbridge/src/tui/live/composition.ts:4: import { attestMadvSession } from "../../../../../packages/adapter-madv-surface/src/index";
apps/madbridge/src/tui/live/composition.ts:5: import { rollbackBuild, runLiveTransactionalBuild, runPurePreflight, type LiveBuildInput,
apps/madbridge/src/tui/live/composition.ts:6:   type PartialBuildState, type PreflightInput } from "../../../../../packages/supervisor/src/index";
apps/madbridge/src/tui/live/composition.ts:7: import { settingsSources } from "./settings-sources";
apps/madbridge/src/tui/live/composition.ts:8:
apps/madbridge/src/tui/live/composition.ts:9: interface Start {
apps/madbridge/src/tui/live/composition.ts:10:   envelope: TaskEnvelopeV1;
apps/madbridge/src/tui/live/composition.ts:11:   preflight: Omit<PreflightInput, "envelope" | "settingsSources">;
apps/madbridge/src/tui/live/composition.ts:12:   workingDirectory: string;
apps/madbridge/src/tui/live/composition.ts:13:   configFolder: string;
apps/madbridge/src/tui/live/composition.ts:14:   managedFolder?: string;
apps/madbridge/src/tui/live/composition.ts:15:   present(client: BrokerClient): void | Promise<void>;
apps/madbridge/src/tui/live/composition.ts:16: }
apps/madbridge/src/tui/live/composition.ts:17: type Result = { exitCode: 0; close(): Promise<void> } | { exitCode: 1; component: string; detail: string };
apps/madbridge/src/tui/live/composition.ts:18:
apps/madbridge/src/tui/live/composition.ts:19: function failed(component: string, detail: string = component): Result {
apps/madbridge/src/tui/live/composition.ts:20:   return { exitCode: 1, component, detail };
apps/madbridge/src/tui/live/composition.ts:21: }
apps/madbridge/src/tui/live/composition.ts:22:
apps/madbridge/src/tui/live/composition.ts:23: // The registered identity and auth probes have both passed when the build
apps/madbridge/src/tui/live/composition.ts:24: // asks for an attester. Count each subsequent write before sending its frame.
apps/madbridge/src/tui/live/composition.ts:25: function writeBudget(): () => boolean {
apps/madbridge/src/tui/live/composition.ts:26:   let calls = 2;
apps/madbridge/src/tui/live/composition.ts:27:   return () => {
apps/madbridge/src/tui/live/composition.ts:28:     if (calls >= 3) return false;
apps/madbridge/src/tui/live/composition.ts:29:     calls++;
apps/madbridge/src/tui/live/composition.ts:30:     return true;
apps/madbridge/src/tui/live/composition.ts:31:   };
apps/madbridge/src/tui/live/composition.ts:32: }
apps/madbridge/src/tui/live/composition.ts:33:
apps/madbridge/src/tui/live/composition.ts:34: export function createStartAttesters(): LiveBuildInput["attesterFor"] {
apps/madbridge/src/tui/live/composition.ts:35:   const claudeBudget = writeBudget(), madvBudget = writeBudget();
apps/madbridge/src/tui/live/composition.ts:36:   return surface => {
apps/madbridge/src/tui/live/composition.ts:37:     if (surface === "claude-code") return input => attestClaudeSession(input, claudeBudget);
apps/madbridge/src/tui/live/composition.ts:38:     if (surface === "madv-surface") return input => attestMadvSession(input, madvBudget);
apps/madbridge/src/tui/live/composition.ts:39:     return undefined;
apps/madbridge/src/tui/live/composition.ts:40:   };
apps/madbridge/src/tui/live/composition.ts:41: }
apps/madbridge/src/tui/live/composition.ts:42:
apps/madbridge/src/tui/live/composition.ts:43: async function closeActive(state: PartialBuildState): Promise<void> {
apps/madbridge/src/tui/live/composition.ts:44:   const phase = (await state.client!.getSnapshot()).phase;
apps/madbridge/src/tui/live/composition.ts:45:   if (phase === "active" || phase === "paused") await state.broker!.founderClose(crypto.randomUUID());
apps/madbridge/src/tui/live/composition.ts:46:   for (const host of state.hosts) {
apps/madbridge/src/tui/live/composition.ts:47:     for await (const _ of host.handle.facts()) { /* Wait for host exit before releasing the ledger. */ }
apps/madbridge/src/tui/live/composition.ts:48:   }
apps/madbridge/src/tui/live/composition.ts:49:   for (const adapter of state.adapters) await adapter.disconnect();
apps/madbridge/src/tui/live/composition.ts:50:   await state.client!.close();
apps/madbridge/src/tui/live/composition.ts:51:   state.ledger!.close();
apps/madbridge/src/tui/live/composition.ts:52: }
apps/madbridge/src/tui/live/composition.ts:53:
apps/madbridge/src/tui/live/composition.ts:54: export async function composeLiveSession(start: Start): Promise<Result> {
apps/madbridge/src/tui/live/composition.ts:55:   const sources = settingsSources(start.workingDirectory, start.configFolder, start.managedFolder, process.platform);
apps/madbridge/src/tui/live/composition.ts:56:   if (!sources.ok) return failed(sources.cause);
apps/madbridge/src/tui/live/composition.ts:57:   let envelope: TaskEnvelopeV1;
apps/madbridge/src/tui/live/composition.ts:58:   try { envelope = parseTaskEnvelope(structuredClone({ ...start.envelope })); }
apps/madbridge/src/tui/live/composition.ts:59:   catch { return failed("preflight", "envelope_invalid"); }
apps/madbridge/src/tui/live/composition.ts:60:   const controller = new AbortController();
apps/madbridge/src/tui/live/composition.ts:61:   const abort = () => controller.abort();
apps/madbridge/src/tui/live/composition.ts:62:   const caller = start.preflight.signal;
apps/madbridge/src/tui/live/composition.ts:63:   caller.addEventListener("abort", abort, { once: true });
apps/madbridge/src/tui/live/composition.ts:64:   process.once("SIGINT", abort);
apps/madbridge/src/tui/live/composition.ts:65:   process.once("SIGTERM", abort);
apps/madbridge/src/tui/live/composition.ts:66:   if (caller.aborted) abort();
apps/madbridge/src/tui/live/composition.ts:67:
apps/madbridge/src/tui/live/composition.ts:68:   try {
apps/madbridge/src/tui/live/composition.ts:69:     const preflight = await runPurePreflight({ ...start.preflight, envelope: { ...envelope },
apps/madbridge/src/tui/live/composition.ts:70:       settingsSources: sources.paths, signal: controller.signal });
apps/madbridge/src/tui/live/composition.ts:71:     if (!preflight.ok) return failed("preflight", preflight.failure);
apps/madbridge/src/tui/live/composition.ts:72:     const built = await runLiveTransactionalBuild({ sessionId: crypto.randomUUID(), envelope, plan: preflight.plan,
apps/madbridge/src/tui/live/composition.ts:73:       signal: controller.signal, attesterFor: createStartAttesters() });
apps/madbridge/src/tui/live/composition.ts:74:     if (!built.ok) {
apps/madbridge/src/tui/live/composition.ts:75:       await rollbackBuild(built.partialState);
apps/madbridge/src/tui/live/composition.ts:76:       return failed(built.failedStep, built.detail);
apps/madbridge/src/tui/live/composition.ts:77:     }
apps/madbridge/src/tui/live/composition.ts:78:     let closing: Promise<void> | undefined;
apps/madbridge/src/tui/live/composition.ts:79:     const close = () => closing ??= closeActive(built.state);
apps/madbridge/src/tui/live/composition.ts:80:     if (!built.state.client || built.snapshot.phase !== "active") {
apps/madbridge/src/tui/live/composition.ts:81:       await close();
apps/madbridge/src/tui/live/composition.ts:82:       return failed("activate");
apps/madbridge/src/tui/live/composition.ts:83:     }
apps/madbridge/src/tui/live/composition.ts:84:     try { await start.present(built.state.client); }
apps/madbridge/src/tui/live/composition.ts:85:     catch { await close(); return failed("present"); }
apps/madbridge/src/tui/live/composition.ts:86:     return { exitCode: 0, close };
apps/madbridge/src/tui/live/composition.ts:87:   } finally {
apps/madbridge/src/tui/live/composition.ts:88:     caller.removeEventListener("abort", abort);
apps/madbridge/src/tui/live/composition.ts:89:     process.removeListener("SIGINT", abort);
apps/madbridge/src/tui/live/composition.ts:90:     process.removeListener("SIGTERM", abort);
apps/madbridge/src/tui/live/composition.ts:91:   }
apps/madbridge/src/tui/live/composition.ts:92: }
(lines omitted)
apps/madbridge/src/tui/panes/GovernancePane.tsx:52:   if (!state || !state.connected) {
apps/madbridge/src/tui/panes/GovernancePane.tsx:53:     return (
apps/madbridge/src/tui/panes/GovernancePane.tsx:54:       <box flexGrow={1} flexDirection="column" borderStyle="single" borderColor={active ? POSEIDON.accent : POSEIDON.uiBorder} overflow="hidden">
apps/madbridge/src/tui/panes/GovernancePane.tsx:55:         <text>{fit(state?.connected === null ? "GOVERNANCE | UNKNOWN" : "GOVERNANCE | NOT CONNECTED")}</text>
apps/madbridge/src/tui/panes/GovernancePane.tsx:56:         {controlWord && <text>{fit(controlWord)}</text>}
apps/madbridge/src/tui/panes/GovernancePane.tsx:57:         {state?.connected === false && <text>{fit("Writer / Token / Ownership: " + livenessWord(state))}</text>}
apps/madbridge/src/tui/panes/GovernancePane.tsx:58:         <text>{fit("No current permissions, verification, or review.")}</text>
apps/madbridge/src/tui/panes/GovernancePane.tsx:59:       </box>
apps/madbridge/src/tui/panes/GovernancePane.tsx:60:     );
(lines omitted)
packages/broker/src/in-process-client.ts:199: export function createInProcessBrokerClient(
packages/broker/src/in-process-client.ts:200:   broker: RuntimeBroker,
packages/broker/src/in-process-client.ts:201:   principal: ClientPrincipal,
packages/broker/src/in-process-client.ts:202: ): InProcessBrokerClient {
packages/broker/src/in-process-client.ts:203:   return bindClient(broker, principal).client;
packages/broker/src/in-process-client.ts:204: }
packages/broker/src/in-process-client.ts:205:
packages/broker/src/in-process-client.ts:206: /** The live build keeps the delivery function separate from the client it presents. */
packages/broker/src/in-process-client.ts:207: export function createLiveFounderClient(broker: RuntimeBroker, bridges: ReadonlyMap<string, HostBridge>) {
packages/broker/src/in-process-client.ts:208:   return bindClient(broker, { kind: "founder_tui" }, bridges);
packages/broker/src/in-process-client.ts:209: }
packages/broker/src/in-process-client.ts:210:
packages/broker/src/in-process-client.ts:211: type PtyCommand = Extract<BrokerCommand, { kind: "pty_input" | "pty_resize" }>;
packages/broker/src/in-process-client.ts:212: export type HostBridge = (command: PtyCommand) => Promise<boolean>;
packages/broker/src/in-process-client.ts:213:
packages/broker/src/in-process-client.ts:214: function bindClient(broker: RuntimeBroker, principal: ClientPrincipal, bridges?: ReadonlyMap<string, HostBridge>) {
(lines omitted)
packages/broker/src/in-process-client.ts:305:   async function getSnapshot(): Promise<StampedBrokerSnapshot> {
(lines omitted)
packages/broker/src/in-process-client.ts:356:   async function request(command: BrokerCommand): Promise<BrokerResult> {
packages/broker/src/in-process-client.ts:357:     // Evaluate and dispatch the same values even when the caller supplies getters.
packages/broker/src/in-process-client.ts:358:     const captured = { ...command };
packages/broker/src/in-process-client.ts:359:     const commandId = captured.commandId;
packages/broker/src/in-process-client.ts:360:     const snapshot = projectSnapshot(broker.snapshotProjectionInput());
packages/broker/src/in-process-client.ts:361:     const legality = evaluateCommandLegality(captured, snapshot, evaluatedPrincipal);
packages/broker/src/in-process-client.ts:362:     if (!legality.ok) {
packages/broker/src/in-process-client.ts:363:       return { ok: false, commandId, error: legality.error, detail: legality.detail };
packages/broker/src/in-process-client.ts:364:     }
packages/broker/src/in-process-client.ts:365:     if (bridges && (captured.kind === "pty_input" || captured.kind === "pty_resize")) {
packages/broker/src/in-process-client.ts:366:       const executionId = captured.executionId;
packages/broker/src/in-process-client.ts:367:       const wire = captured.kind === "pty_input" ? { ...captured, bytes: new Uint8Array(captured.bytes) } : captured;
packages/broker/src/in-process-client.ts:368:       const dispatch = async (): Promise<BrokerResult> => {
packages/broker/src/in-process-client.ts:369:         // A command can wait behind one for the same host. Check authority at the write.
packages/broker/src/in-process-client.ts:370:         const current = evaluateCommandLegality(wire, projectSnapshot(broker.snapshotProjectionInput()), evaluatedPrincipal);
packages/broker/src/in-process-client.ts:371:         if (!current.ok) return { ok: false, commandId, error: current.error, detail: current.detail };
packages/broker/src/in-process-client.ts:372:         const send = bridges.get(executionId);
packages/broker/src/in-process-client.ts:373:         if (closed || !send || !await send(wire)) {
packages/broker/src/in-process-client.ts:374:           return { ok: false, commandId, error: "host_unavailable", detail: "host unavailable" };
packages/broker/src/in-process-client.ts:375:         }
packages/broker/src/in-process-client.ts:376:         return { ok: true, commandId, acceptedSnapshotSeq: deliveredSeq };
packages/broker/src/in-process-client.ts:377:       };
packages/broker/src/in-process-client.ts:378:       const previous = inFlight.get(executionId);
packages/broker/src/in-process-client.ts:379:       const next = previous ? previous.then(dispatch, dispatch) : dispatch();
packages/broker/src/in-process-client.ts:380:       inFlight.set(executionId, next);
packages/broker/src/in-process-client.ts:381:       try { return await next; }
packages/broker/src/in-process-client.ts:382:       finally { if (inFlight.get(executionId) === next) inFlight.delete(executionId); }
packages/broker/src/in-process-client.ts:383:     }
packages/broker/src/in-process-client.ts:384:     switch (captured.kind) {
packages/broker/src/in-process-client.ts:385:       case "approval_resolve": {
packages/broker/src/in-process-client.ts:386:         if (!snapshot.pendingApprovals.some(approval => approval.id === captured.approvalId)) {
packages/broker/src/in-process-client.ts:387:           return { ok: false, commandId, error: "approval_not_pending", detail: "approval is not pending" };
packages/broker/src/in-process-client.ts:388:         }
packages/broker/src/in-process-client.ts:389:         return { ok: false, commandId, error: "invariant_failure", detail: "approval resolution unavailable" };
packages/broker/src/in-process-client.ts:390:       }
packages/broker/src/in-process-client.ts:391:       case "session_pause":
packages/broker/src/in-process-client.ts:392:         await broker.pause(commandId);
packages/broker/src/in-process-client.ts:393:         break;
packages/broker/src/in-process-client.ts:394:       case "session_resume":
packages/broker/src/in-process-client.ts:395:         await broker.resume(commandId);
packages/broker/src/in-process-client.ts:396:         break;
packages/broker/src/in-process-client.ts:397:       case "session_close":
packages/broker/src/in-process-client.ts:398:         await broker.founderClose(commandId);
packages/broker/src/in-process-client.ts:399:         break;
packages/broker/src/in-process-client.ts:400:     }
packages/broker/src/in-process-client.ts:401:     return { ok: true, commandId, acceptedSnapshotSeq: deliveredSeq };
packages/broker/src/in-process-client.ts:402:   }
(lines omitted)
packages/broker/src/in-process-client.ts:428:   async function close(): Promise<void> {
packages/broker/src/in-process-client.ts:429:     // Releases only this client's own iterators and buffers. The bound
packages/broker/src/in-process-client.ts:430:     // RuntimeBroker, its ledger, and its session are never touched here.
packages/broker/src/in-process-client.ts:431:     closed = true;
packages/broker/src/in-process-client.ts:432:     outputQueues.clear();
packages/broker/src/in-process-client.ts:433:     outputSeqs.clear();
packages/broker/src/in-process-client.ts:434:     for (const waiter of [...outputWaiters]) {
packages/broker/src/in-process-client.ts:435:       waiter.settle(iterationDone());
packages/broker/src/in-process-client.ts:436:     }
packages/broker/src/in-process-client.ts:437:   }
(lines omitted)
packages/broker/src/command-legality.ts:130:   // Predicate 2 — principal authorization. An `execution` principal may
packages/broker/src/command-legality.ts:131:   // never issue a governance command, regardless of any other field.
packages/broker/src/command-legality.ts:132:   if (principal.kind === "execution" && GOVERNANCE_COMMAND_KINDS.has(kind)) {
packages/broker/src/command-legality.ts:133:     return { ok: false, error: "unauthorized", detail: "execution principal cannot issue a governance command" };
packages/broker/src/command-legality.ts:134:   }
(lines omitted)
packages/broker/src/command-legality.ts:214:     case "pty_terminate": {
packages/broker/src/command-legality.ts:215:       // Legal in starting/active/paused/interrupted/closing; closed only is refused.
packages/broker/src/command-legality.ts:216:       if (phase === "closed") {
packages/broker/src/command-legality.ts:217:         return { ok: false, error: "session_not_writable", detail: "session is already closed" };
packages/broker/src/command-legality.ts:218:       }
packages/broker/src/command-legality.ts:219:       break;
packages/broker/src/command-legality.ts:220:     }
(lines omitted)
packages/broker/src/client.ts:76: export type BrokerErrorCode =
packages/broker/src/client.ts:77:   | "invalid_command"
packages/broker/src/client.ts:78:   | "unauthorized"
packages/broker/src/client.ts:79:   | "session_mismatch"
packages/broker/src/client.ts:80:   | "execution_not_found"
packages/broker/src/client.ts:81:   | "identity_mismatch"
packages/broker/src/client.ts:82:   | "stale_fencing_token"
packages/broker/src/client.ts:83:   | "session_not_writable"
packages/broker/src/client.ts:84:   | "invalid_dimensions"
packages/broker/src/client.ts:85:   | "approval_not_pending"
packages/broker/src/client.ts:86:   | "incident_active"
packages/broker/src/client.ts:87:   | "reconciliation_required"
packages/broker/src/client.ts:88:   | "host_unavailable"
packages/broker/src/client.ts:89:   | "ledger_write_failed"
packages/broker/src/client.ts:90:   | "invariant_failure";
packages/broker/src/client.ts:91:
packages/broker/src/client.ts:92: /** The result of a request() or publish() call. detail is sanitized and carries no secret-marked value. */
packages/broker/src/client.ts:93: export type BrokerResult =
packages/broker/src/client.ts:94:   | {
packages/broker/src/client.ts:95:       readonly ok: true;
packages/broker/src/client.ts:96:       readonly commandId: string;
packages/broker/src/client.ts:97:       readonly acceptedSnapshotSeq: number;
packages/broker/src/client.ts:98:     }
packages/broker/src/client.ts:99:   | {
packages/broker/src/client.ts:100:       readonly ok: false;
packages/broker/src/client.ts:101:       readonly commandId: string;
packages/broker/src/client.ts:102:       readonly error: BrokerErrorCode;
packages/broker/src/client.ts:103:       readonly detail: string;
packages/broker/src/client.ts:104:     };
(lines omitted)
packages/broker/src/client.ts:258: export const BROKER_ERROR_CODES = [
packages/broker/src/client.ts:259:   "invalid_command",
packages/broker/src/client.ts:260:   "unauthorized",
packages/broker/src/client.ts:261:   "session_mismatch",
packages/broker/src/client.ts:262:   "execution_not_found",
packages/broker/src/client.ts:263:   "identity_mismatch",
packages/broker/src/client.ts:264:   "stale_fencing_token",
packages/broker/src/client.ts:265:   "session_not_writable",
packages/broker/src/client.ts:266:   "invalid_dimensions",
packages/broker/src/client.ts:267:   "approval_not_pending",
packages/broker/src/client.ts:268:   "incident_active",
packages/broker/src/client.ts:269:   "reconciliation_required",
packages/broker/src/client.ts:270:   "host_unavailable",
packages/broker/src/client.ts:271:   "ledger_write_failed",
packages/broker/src/client.ts:272:   "invariant_failure",
packages/broker/src/client.ts:273: ] as const;
(lines omitted)
packages/broker/test/in-process-client.test.ts:703: test("Task49 prerequisite dispatch uses the same command kind that passed authorization", async () => {
packages/broker/test/in-process-client.test.ts:704:   const { ledger, broker } = await activeBroker();
packages/broker/test/in-process-client.test.ts:705:   const client = createInProcessBrokerClient(broker, { kind: "execution", executionId: WRITER_A });
packages/broker/test/in-process-client.test.ts:706:   let reads = 0;
packages/broker/test/in-process-client.test.ts:707:   const command = {
packages/broker/test/in-process-client.test.ts:708:     get kind() { return ++reads === 1 ? "pty_terminate" : "session_close"; },
packages/broker/test/in-process-client.test.ts:709:     commandId: "mutable-kind", sessionId: SESSION_ID, executionId: WRITER_A, reason: "founder_request",
packages/broker/test/in-process-client.test.ts:710:   } as BrokerCommand;
packages/broker/test/in-process-client.test.ts:711:   try {
packages/broker/test/in-process-client.test.ts:712:     const before = ledger.readAfter(0);
packages/broker/test/in-process-client.test.ts:713:     expect((await client.request(command)).ok).toBe(true);
packages/broker/test/in-process-client.test.ts:714:     expect(ledger.readAfter(0)).toEqual(before);
packages/broker/test/in-process-client.test.ts:715:     expect((await client.getSnapshot()).phase).toBe("active");
packages/broker/test/in-process-client.test.ts:716:     expect(reads).toBe(1);
packages/broker/test/in-process-client.test.ts:717:   } finally {
packages/broker/test/in-process-client.test.ts:718:     await client.close();
packages/broker/test/in-process-client.test.ts:719:     ledger.close();
packages/broker/test/in-process-client.test.ts:720:   }
(lines omitted)
test/phase3a/architecture-phase3a.test.ts:1256: function findModuleSpecifierImporters(root: string, moduleBaseName: string): string[] {
test/phase3a/architecture-phase3a.test.ts:1257:   const importers: string[] = [];
test/phase3a/architecture-phase3a.test.ts:1258:   const files = [
test/phase3a/architecture-phase3a.test.ts:1259:     ...listSourceFiles(join(root, "packages")),
test/phase3a/architecture-phase3a.test.ts:1260:     ...listSourceFiles(join(root, "apps")),
test/phase3a/architecture-phase3a.test.ts:1261:     ...listSourceFiles(join(root, "test")),
test/phase3a/architecture-phase3a.test.ts:1262:   ];
test/phase3a/architecture-phase3a.test.ts:1263:   for (const file of files) {
test/phase3a/architecture-phase3a.test.ts:1264:     const portable = toPortablePath(file);
test/phase3a/architecture-phase3a.test.ts:1265:     if (portable.includes("/node_modules/")) continue;
test/phase3a/architecture-phase3a.test.ts:1266:     const source = readFileSync(file, "utf8");
test/phase3a/architecture-phase3a.test.ts:1267:     const sourceFile = ts.createSourceFile(
test/phase3a/architecture-phase3a.test.ts:1268:       file,
test/phase3a/architecture-phase3a.test.ts:1269:       source,
test/phase3a/architecture-phase3a.test.ts:1270:       ts.ScriptTarget.Latest,
test/phase3a/architecture-phase3a.test.ts:1271:       /* setParentNodes */ true,
test/phase3a/architecture-phase3a.test.ts:1272:       scriptKindFor(file),
test/phase3a/architecture-phase3a.test.ts:1273:     );
test/phase3a/architecture-phase3a.test.ts:1274:     let matched = false;
test/phase3a/architecture-phase3a.test.ts:1275:     const visit = (node: ts.Node): void => {
test/phase3a/architecture-phase3a.test.ts:1276:       const specifier =
test/phase3a/architecture-phase3a.test.ts:1277:         (ts.isImportDeclaration(node) || ts.isExportDeclaration(node)) && node.moduleSpecifier
test/phase3a/architecture-phase3a.test.ts:1278:           ? node.moduleSpecifier
test/phase3a/architecture-phase3a.test.ts:1279:           : null;
test/phase3a/architecture-phase3a.test.ts:1280:       if (specifier && ts.isStringLiteral(specifier)) {
test/phase3a/architecture-phase3a.test.ts:1281:         const segments = specifier.text.replace(/\\/g, "/").split("/").filter(Boolean);
test/phase3a/architecture-phase3a.test.ts:1282:         const withoutExtension = (segment: string | undefined) => segment?.replace(/\.[cm]?[jt]sx?$/, "");
test/phase3a/architecture-phase3a.test.ts:1283:         let lastSegment = withoutExtension(segments.pop());
test/phase3a/architecture-phase3a.test.ts:1284:         if (lastSegment === "index") lastSegment = withoutExtension(segments.pop());
test/phase3a/architecture-phase3a.test.ts:1285:         if (lastSegment === moduleBaseName) matched = true;
test/phase3a/architecture-phase3a.test.ts:1286:       }
test/phase3a/architecture-phase3a.test.ts:1287:       node.forEachChild(visit);
test/phase3a/architecture-phase3a.test.ts:1288:     };
test/phase3a/architecture-phase3a.test.ts:1289:     visit(sourceFile);
test/phase3a/architecture-phase3a.test.ts:1290:     if (matched) importers.push(toPortablePath(relative(root, file)));
test/phase3a/architecture-phase3a.test.ts:1291:   }
test/phase3a/architecture-phase3a.test.ts:1292:   return importers.sort();
test/phase3a/architecture-phase3a.test.ts:1293: }
(lines omitted)
test/phase3a/architecture-phase3a.test.ts:1321: function quarantinedModuleImporters(root: string): Record<string, string[]> {
test/phase3a/architecture-phase3a.test.ts:1322:   const importers: Record<string, string[]> = {};
test/phase3a/architecture-phase3a.test.ts:1323:   for (const { module } of QUARANTINED_MODULE_IMPORTERS) {
test/phase3a/architecture-phase3a.test.ts:1324:     importers[module] = findModuleSpecifierImporters(root, module);
test/phase3a/architecture-phase3a.test.ts:1325:   }
test/phase3a/architecture-phase3a.test.ts:1326:   return importers;
test/phase3a/architecture-phase3a.test.ts:1327: }
(lines omitted)
test/phase3a/architecture-phase3a.test.ts:1354:   test("no production or harness file imports socket.ts", () => {
test/phase3a/architecture-phase3a.test.ts:1355:     const importers = findModuleSpecifierImporters(REPO_ROOT, "socket");
test/phase3a/architecture-phase3a.test.ts:1356:     expect(importers).toEqual(["packages/broker/test/socket.test.ts"]);
test/phase3a/architecture-phase3a.test.ts:1357:   });
(lines omitted)
test/phase3a/architecture-phase3a.test.ts:2246:   function moduleReach(file: string): ModuleReach {
test/phase3a/architecture-phase3a.test.ts:2247:     const sourceFile = ts.createSourceFile(
test/phase3a/architecture-phase3a.test.ts:2248:       file,
test/phase3a/architecture-phase3a.test.ts:2249:       readFileSync(file, "utf8"),
test/phase3a/architecture-phase3a.test.ts:2250:       ts.ScriptTarget.Latest,
test/phase3a/architecture-phase3a.test.ts:2251:       /* setParentNodes */ true,
test/phase3a/architecture-phase3a.test.ts:2252:       scriptKindFor(file),
test/phase3a/architecture-phase3a.test.ts:2253:     );
test/phase3a/architecture-phase3a.test.ts:2254:     const reach: ModuleReach = { imports: [], dynamic: [], hostGlobals: [] };
test/phase3a/architecture-phase3a.test.ts:2255:     const visit = (node: ts.Node): void => {
test/phase3a/architecture-phase3a.test.ts:2256:       if (ts.isImportDeclaration(node) && ts.isStringLiteral(node.moduleSpecifier)) {
test/phase3a/architecture-phase3a.test.ts:2257:         const clause = node.importClause;
test/phase3a/architecture-phase3a.test.ts:2258:         const named = clause?.namedBindings;
test/phase3a/architecture-phase3a.test.ts:2259:         const typeOnly =
test/phase3a/architecture-phase3a.test.ts:2260:           clause !== undefined &&
test/phase3a/architecture-phase3a.test.ts:2261:           (clause.isTypeOnly ||
test/phase3a/architecture-phase3a.test.ts:2262:             (clause.name === undefined &&
test/phase3a/architecture-phase3a.test.ts:2263:               named !== undefined &&
test/phase3a/architecture-phase3a.test.ts:2264:               ts.isNamedImports(named) &&
test/phase3a/architecture-phase3a.test.ts:2265:               named.elements.length > 0 &&
test/phase3a/architecture-phase3a.test.ts:2266:               named.elements.every((element) => element.isTypeOnly)));
test/phase3a/architecture-phase3a.test.ts:2267:         reach.imports.push({ specifier: node.moduleSpecifier.text, typeOnly });
test/phase3a/architecture-phase3a.test.ts:2268:       } else if (ts.isExportDeclaration(node) && node.moduleSpecifier && ts.isStringLiteral(node.moduleSpecifier)) {
test/phase3a/architecture-phase3a.test.ts:2269:         reach.imports.push({ specifier: node.moduleSpecifier.text, typeOnly: node.isTypeOnly });
test/phase3a/architecture-phase3a.test.ts:2270:       } else if (
test/phase3a/architecture-phase3a.test.ts:2271:         ts.isImportEqualsDeclaration(node) ||
test/phase3a/architecture-phase3a.test.ts:2272:         (ts.isCallExpression(node) &&
test/phase3a/architecture-phase3a.test.ts:2273:           (node.expression.kind === ts.SyntaxKind.ImportKeyword ||
test/phase3a/architecture-phase3a.test.ts:2274:             (ts.isIdentifier(node.expression) && node.expression.text === "require")))
test/phase3a/architecture-phase3a.test.ts:2275:       ) {
test/phase3a/architecture-phase3a.test.ts:2276:         reach.dynamic.push(node.getText(sourceFile));
test/phase3a/architecture-phase3a.test.ts:2277:       } else if (
test/phase3a/architecture-phase3a.test.ts:2278:         ts.isIdentifier(node) &&
test/phase3a/architecture-phase3a.test.ts:2279:         HOST_GLOBALS.has(node.text) &&
test/phase3a/architecture-phase3a.test.ts:2280:         !(ts.isPropertyAccessExpression(node.parent) && node.parent.name === node)
test/phase3a/architecture-phase3a.test.ts:2281:       ) {
test/phase3a/architecture-phase3a.test.ts:2282:         reach.hostGlobals.push(node.text);
test/phase3a/architecture-phase3a.test.ts:2283:       }
test/phase3a/architecture-phase3a.test.ts:2284:       node.forEachChild(visit);
test/phase3a/architecture-phase3a.test.ts:2285:     };
test/phase3a/architecture-phase3a.test.ts:2286:     visit(sourceFile);
test/phase3a/architecture-phase3a.test.ts:2287:     return reach;
test/phase3a/architecture-phase3a.test.ts:2288:   }
test/phase3a/architecture-phase3a.test.ts:2289:
test/phase3a/architecture-phase3a.test.ts:2290:   /** Walk every run-time repository import; list external modules without following them. */
test/phase3a/architecture-phase3a.test.ts:2291:   function runtimeModuleSet(entry: string) {
test/phase3a/architecture-phase3a.test.ts:2292:     const config = ts.readConfigFile(join(REPO_ROOT, "tsconfig.json"), ts.sys.readFile);
test/phase3a/architecture-phase3a.test.ts:2293:     if (config.error) throw new Error(ts.flattenDiagnosticMessageText(config.error.messageText, "\n"));
test/phase3a/architecture-phase3a.test.ts:2294:     const converted = ts.parseJsonConfigFileContent(config.config, ts.sys, REPO_ROOT);
test/phase3a/architecture-phase3a.test.ts:2295:     if (converted.errors.length) throw new Error("CLI walk: invalid compiler options");
test/phase3a/architecture-phase3a.test.ts:2296:     const workspaceNames = ["packages", "apps"].flatMap((dir) =>
test/phase3a/architecture-phase3a.test.ts:2297:       readdirSync(join(REPO_ROOT, dir)).flatMap((name) => {
test/phase3a/architecture-phase3a.test.ts:2298:         const manifest = join(REPO_ROOT, dir, name, "package.json");
test/phase3a/architecture-phase3a.test.ts:2299:         return existsSync(manifest) ? [JSON.parse(readFileSync(manifest, "utf8")).name as string] : [];
test/phase3a/architecture-phase3a.test.ts:2300:       }),
test/phase3a/architecture-phase3a.test.ts:2301:     );
test/phase3a/architecture-phase3a.test.ts:2302:     const reached = new Map<string, ModuleReach>();
test/phase3a/architecture-phase3a.test.ts:2303:     const external = new Set<string>(), unresolved: string[] = [];
test/phase3a/architecture-phase3a.test.ts:2304:     const pending = [entry];
test/phase3a/architecture-phase3a.test.ts:2305:     while (pending.length > 0) {
test/phase3a/architecture-phase3a.test.ts:2306:       const file = pending.pop()!;
test/phase3a/architecture-phase3a.test.ts:2307:       if (reached.has(file)) continue;
test/phase3a/architecture-phase3a.test.ts:2308:       const reach = moduleReach(file);
test/phase3a/architecture-phase3a.test.ts:2309:       reached.set(file, reach);
test/phase3a/architecture-phase3a.test.ts:2310:       for (const { specifier, typeOnly } of reach.imports) {
test/phase3a/architecture-phase3a.test.ts:2311:         if (typeOnly) continue;
test/phase3a/architecture-phase3a.test.ts:2312:         const repositorySpecifier = specifier.startsWith(".") || specifier.startsWith("/") ||
test/phase3a/architecture-phase3a.test.ts:2313:           workspaceNames.some((name) => specifier === name || specifier.startsWith(name + "/"));
test/phase3a/architecture-phase3a.test.ts:2314:         if (!repositorySpecifier) {
test/phase3a/architecture-phase3a.test.ts:2315:           external.add(specifier);
test/phase3a/architecture-phase3a.test.ts:2316:           continue;
test/phase3a/architecture-phase3a.test.ts:2317:         }
test/phase3a/architecture-phase3a.test.ts:2318:         const target = ts.resolveModuleName(specifier, file, converted.options, ts.sys).resolvedModule?.resolvedFileName;
test/phase3a/architecture-phase3a.test.ts:2319:         const path = target === undefined ? null : toPortablePath(relative(REPO_ROOT, target));
test/phase3a/architecture-phase3a.test.ts:2320:         if (path === null || path.startsWith("../") || path.startsWith("node_modules/") || path.includes("/node_modules/")) {
test/phase3a/architecture-phase3a.test.ts:2321:           unresolved.push(toPortablePath(relative(REPO_ROOT, file)) + ": " + specifier);
test/phase3a/architecture-phase3a.test.ts:2322:         } else {
test/phase3a/architecture-phase3a.test.ts:2323:           pending.push(target!);
test/phase3a/architecture-phase3a.test.ts:2324:         }
test/phase3a/architecture-phase3a.test.ts:2325:       }
test/phase3a/architecture-phase3a.test.ts:2326:     }
test/phase3a/architecture-phase3a.test.ts:2327:     return {
test/phase3a/architecture-phase3a.test.ts:2328:       files: [...reached.keys()].map((file) => toPortablePath(relative(REPO_ROOT, file))).sort(),
test/phase3a/architecture-phase3a.test.ts:2329:       external: [...external].sort(),
test/phase3a/architecture-phase3a.test.ts:2330:       unresolved,
test/phase3a/architecture-phase3a.test.ts:2331:       dynamic: [...reached.values()].flatMap((reach) => reach.dynamic),
test/phase3a/architecture-phase3a.test.ts:2332:       harness: [...reached].flatMap(([file, reach]) =>
test/phase3a/architecture-phase3a.test.ts:2333:         [toPortablePath(relative(REPO_ROOT, file)), ...reach.imports.map((edge) => edge.specifier)]
test/phase3a/architecture-phase3a.test.ts:2334:           .filter((value) => HARNESS_MARKER.test(value))),
test/phase3a/architecture-phase3a.test.ts:2335:     };
test/phase3a/architecture-phase3a.test.ts:2336:   }
(lines omitted)
test/phase3a/architecture-phase3a.test.ts:2372:   test("merge gate item 12: production start still returns live_runtime_not_certified", async () => {
test/phase3a/architecture-phase3a.test.ts:2373:     // The production dispatch, in process.
test/phase3a/architecture-phase3a.test.ts:2374:     expect(await runCli(["start"], IN_REPO)).toEqual({ exitCode: 78, stdout: "", stderr: `${START_HUMAN_LINE}\n` });
test/phase3a/architecture-phase3a.test.ts:2375:     const json = await runCli(["start", "--json"], IN_REPO);
test/phase3a/architecture-phase3a.test.ts:2376:     expect(json).toEqual({ exitCode: 78, stdout: START_JSON_BODY, stderr: "" });
test/phase3a/architecture-phase3a.test.ts:2377:     expect(JSON.parse(json.stdout)).toEqual({
test/phase3a/architecture-phase3a.test.ts:2378:       ok: false,
test/phase3a/architecture-phase3a.test.ts:2379:       error: "live_runtime_not_certified",
test/phase3a/architecture-phase3a.test.ts:2380:       hint: "Phase 3A runtime foundation is present; live startup requires Phase 3B certification.",
test/phase3a/architecture-phase3a.test.ts:2381:     });
test/phase3a/architecture-phase3a.test.ts:2382:
test/phase3a/architecture-phase3a.test.ts:2383:     // The shipped entry point, in bounded isolated processes.
test/phase3a/architecture-phase3a.test.ts:2384:     const jsonChild = await runBoundedChild(process.execPath, [CLI_ENTRY, "start", "--json"], CHILD_ENV);
test/phase3a/architecture-phase3a.test.ts:2385:     assertCliOutcome(jsonChild);
test/phase3a/architecture-phase3a.test.ts:2386:     expect(jsonChild.stderr).toBe("");
test/phase3a/architecture-phase3a.test.ts:2387:     const humanChild = await runBoundedChild(process.execPath, [CLI_ENTRY, "start"], CHILD_ENV);
test/phase3a/architecture-phase3a.test.ts:2388:     expect({
test/phase3a/architecture-phase3a.test.ts:2389:       error: humanChild.error,
test/phase3a/architecture-phase3a.test.ts:2390:       timedOut: humanChild.timedOut,
test/phase3a/architecture-phase3a.test.ts:2391:       code: humanChild.code,
test/phase3a/architecture-phase3a.test.ts:2392:       stdout: humanChild.stdout,
test/phase3a/architecture-phase3a.test.ts:2393:       stderr: humanChild.stderr,
test/phase3a/architecture-phase3a.test.ts:2394:     }).toEqual({ error: null, timedOut: false, code: 78, stdout: "", stderr: `${START_HUMAN_LINE}\n` });
test/phase3a/architecture-phase3a.test.ts:2395:   }, 15_000);
test/phase3a/architecture-phase3a.test.ts:2396:
test/phase3a/architecture-phase3a.test.ts:2397:   test("merge gate item 13: production start is structurally unable to reach the runtime or harness", async () => {
test/phase3a/architecture-phase3a.test.ts:2398:     // The CLI routes `start` to startCommand and to nothing else.
test/phase3a/architecture-phase3a.test.ts:2399:     const cliSource = ts.createSourceFile(
test/phase3a/architecture-phase3a.test.ts:2400:       CLI_ENTRY,
test/phase3a/architecture-phase3a.test.ts:2401:       readFileSync(join(REPO_ROOT, CLI_ENTRY), "utf8"),
test/phase3a/architecture-phase3a.test.ts:2402:       ts.ScriptTarget.Latest,
test/phase3a/architecture-phase3a.test.ts:2403:       /* setParentNodes */ true,
test/phase3a/architecture-phase3a.test.ts:2404:       ts.ScriptKind.TS,
test/phase3a/architecture-phase3a.test.ts:2405:     );
test/phase3a/architecture-phase3a.test.ts:2406:     const startCases: string[][] = [];
test/phase3a/architecture-phase3a.test.ts:2407:     const findStartCases = (node: ts.Node): void => {
test/phase3a/architecture-phase3a.test.ts:2408:       if (ts.isCaseClause(node) && ts.isStringLiteral(node.expression) && node.expression.text === "start") {
test/phase3a/architecture-phase3a.test.ts:2409:         const callees: string[] = [];
test/phase3a/architecture-phase3a.test.ts:2410:         const collect = (inner: ts.Node): void => {
test/phase3a/architecture-phase3a.test.ts:2411:           if (ts.isCallExpression(inner)) callees.push(inner.expression.getText(cliSource));
test/phase3a/architecture-phase3a.test.ts:2412:           inner.forEachChild(collect);
test/phase3a/architecture-phase3a.test.ts:2413:         };
test/phase3a/architecture-phase3a.test.ts:2414:         node.statements.forEach(collect);
test/phase3a/architecture-phase3a.test.ts:2415:         startCases.push(callees);
test/phase3a/architecture-phase3a.test.ts:2416:       }
test/phase3a/architecture-phase3a.test.ts:2417:       node.forEachChild(findStartCases);
test/phase3a/architecture-phase3a.test.ts:2418:     };
test/phase3a/architecture-phase3a.test.ts:2419:     findStartCases(cliSource);
test/phase3a/architecture-phase3a.test.ts:2420:     expect(startCases).toEqual([["startCommand"]]);
test/phase3a/architecture-phase3a.test.ts:2421:     expect(moduleReach(join(REPO_ROOT, CLI_ENTRY)).imports).toContainEqual({
test/phase3a/architecture-phase3a.test.ts:2422:       specifier: "./commands/start",
test/phase3a/architecture-phase3a.test.ts:2423:       typeOnly: false,
test/phase3a/architecture-phase3a.test.ts:2424:     });
test/phase3a/architecture-phase3a.test.ts:2425:
test/phase3a/architecture-phase3a.test.ts:2426:     // Everything start.ts can reach, following every import and re-export:
test/phase3a/architecture-phase3a.test.ts:2427:     // two files, no package, no dynamic load, no host global, and nothing
test/phase3a/architecture-phase3a.test.ts:2428:     // loaded at run time.
test/phase3a/architecture-phase3a.test.ts:2429:     const reached = new Map<string, ModuleReach>();
test/phase3a/architecture-phase3a.test.ts:2430:     const unresolved: string[] = [];
test/phase3a/architecture-phase3a.test.ts:2431:     const pending = [join(COMMANDS_DIR, "start.ts")];
test/phase3a/architecture-phase3a.test.ts:2432:     while (pending.length > 0) {
test/phase3a/architecture-phase3a.test.ts:2433:       const file = pending.pop()!;
test/phase3a/architecture-phase3a.test.ts:2434:       if (reached.has(file)) continue;
test/phase3a/architecture-phase3a.test.ts:2435:       const reach = moduleReach(file);
test/phase3a/architecture-phase3a.test.ts:2436:       reached.set(file, reach);
test/phase3a/architecture-phase3a.test.ts:2437:       for (const { specifier } of reach.imports) {
test/phase3a/architecture-phase3a.test.ts:2438:         const target = resolveRelativeSpecifier(file, specifier);
test/phase3a/architecture-phase3a.test.ts:2439:         if (target === null) unresolved.push(specifier);
test/phase3a/architecture-phase3a.test.ts:2440:         else pending.push(target);
test/phase3a/architecture-phase3a.test.ts:2441:       }
test/phase3a/architecture-phase3a.test.ts:2442:     }
test/phase3a/architecture-phase3a.test.ts:2443:     const reaches = [...reached.values()];
test/phase3a/architecture-phase3a.test.ts:2444:     expect({
test/phase3a/architecture-phase3a.test.ts:2445:       files: [...reached.keys()].map((file) => toPortablePath(relative(REPO_ROOT, file))).sort(),
test/phase3a/architecture-phase3a.test.ts:2446:       packageOrUnresolved: unresolved,
test/phase3a/architecture-phase3a.test.ts:2447:       loadedAtRunTime: reaches.flatMap((r) => r.imports.filter((i) => !i.typeOnly).map((i) => i.specifier)),
test/phase3a/architecture-phase3a.test.ts:2448:       runtimeOrHarness: reaches
test/phase3a/architecture-phase3a.test.ts:2449:         .flatMap((r) => r.imports.map((i) => i.specifier))
test/phase3a/architecture-phase3a.test.ts:2450:         .filter((specifier) => RUNTIME_MODULE.test(specifier) || HARNESS_MARKER.test(specifier)),
test/phase3a/architecture-phase3a.test.ts:2451:       dynamicLoads: reaches.flatMap((r) => r.dynamic),
test/phase3a/architecture-phase3a.test.ts:2452:       hostGlobals: reaches.flatMap((r) => r.hostGlobals),
test/phase3a/architecture-phase3a.test.ts:2453:     }).toEqual({
test/phase3a/architecture-phase3a.test.ts:2454:       files: ["apps/madbridge/src/commands/start.ts", "apps/madbridge/src/commands/types.ts"],
test/phase3a/architecture-phase3a.test.ts:2455:       packageOrUnresolved: [],
test/phase3a/architecture-phase3a.test.ts:2456:       loadedAtRunTime: [],
test/phase3a/architecture-phase3a.test.ts:2457:       runtimeOrHarness: [],
test/phase3a/architecture-phase3a.test.ts:2458:       dynamicLoads: [],
test/phase3a/architecture-phase3a.test.ts:2459:       hostGlobals: [],
test/phase3a/architecture-phase3a.test.ts:2460:     });
test/phase3a/architecture-phase3a.test.ts:2461:
test/phase3a/architecture-phase3a.test.ts:2462:     // cli.ts imports every command before dispatch, so follow its whole
test/phase3a/architecture-phase3a.test.ts:2463:     // run-time module set as well as the stricter start.ts walk above.
test/phase3a/architecture-phase3a.test.ts:2464:     const runtime = runtimeModuleSet(join(REPO_ROOT, CLI_ENTRY));
test/phase3a/architecture-phase3a.test.ts:2465:     console.info("merge gate item 13 external modules: " + runtime.external.join(", "));
test/phase3a/architecture-phase3a.test.ts:2466:     expect(runtime.files).toContain(CLI_ENTRY);
test/phase3a/architecture-phase3a.test.ts:2467:     expect({
test/phase3a/architecture-phase3a.test.ts:2468:       forbiddenFiles: runtime.files.filter((file) =>
test/phase3a/architecture-phase3a.test.ts:2469:         /^packages\/(broker|pty-host)\//.test(file) ||
test/phase3a/architecture-phase3a.test.ts:2470:         (file.startsWith("packages/supervisor/") && file !== "packages/supervisor/src/environment.ts")),
test/phase3a/architecture-phase3a.test.ts:2471:       unresolved: runtime.unresolved,
test/phase3a/architecture-phase3a.test.ts:2472:       dynamicLoads: runtime.dynamic,
test/phase3a/architecture-phase3a.test.ts:2473:       harness: runtime.harness,
test/phase3a/architecture-phase3a.test.ts:2474:     }).toEqual({ forbiddenFiles: [], unresolved: [], dynamicLoads: [], harness: [] });
test/phase3a/architecture-phase3a.test.ts:2475:
test/phase3a/architecture-phase3a.test.ts:2476:     // No production file names the test-only harness tree in an import,
test/phase3a/architecture-phase3a.test.ts:2477:     // re-export or dynamic load.
test/phase3a/architecture-phase3a.test.ts:2478:     const harnessEdges = enumerateProductionFiles(REPO_ROOT).flatMap((file) => {
test/phase3a/architecture-phase3a.test.ts:2479:       const reach = moduleReach(file);
test/phase3a/architecture-phase3a.test.ts:2480:       const rel = toPortablePath(relative(REPO_ROOT, file));
test/phase3a/architecture-phase3a.test.ts:2481:       return [...reach.imports.map((i) => i.specifier), ...reach.dynamic]
test/phase3a/architecture-phase3a.test.ts:2482:         .filter((edge) => HARNESS_MARKER.test(edge))
test/phase3a/architecture-phase3a.test.ts:2483:         .map((edge) => `${rel}: ${edge}`);
test/phase3a/architecture-phase3a.test.ts:2484:     });
test/phase3a/architecture-phase3a.test.ts:2485:     expect(harnessEdges).toEqual([]);
test/phase3a/architecture-phase3a.test.ts:2486:
test/phase3a/architecture-phase3a.test.ts:2487:     // No argument or environment variable opens another path: the shipped
test/phase3a/architecture-phase3a.test.ts:2488:     // entry point still fails closed and touches nothing it is pointed at.
test/phase3a/architecture-phase3a.test.ts:2489:     const runtimeDir = mkdtempSync(join(tmpdir(), "merge-gate-13-"));
test/phase3a/architecture-phase3a.test.ts:2490:     try {
test/phase3a/architecture-phase3a.test.ts:2491:       const r = await runBoundedChild(
test/phase3a/architecture-phase3a.test.ts:2492:         process.execPath,
test/phase3a/architecture-phase3a.test.ts:2493:         [CLI_ENTRY, "start", "--json", "--fixture", "--harness", "--live", "--envelope", join(runtimeDir, "envelope.json")],
test/phase3a/architecture-phase3a.test.ts:2494:         {
test/phase3a/architecture-phase3a.test.ts:2495:           ...CHILD_ENV,
test/phase3a/architecture-phase3a.test.ts:2496:           MADV_RUNTIME_DIR: runtimeDir,
test/phase3a/architecture-phase3a.test.ts:2497:           MADV_STORAGE_DIR: runtimeDir,
test/phase3a/architecture-phase3a.test.ts:2498:           MADV_FIXTURE: "1",
test/phase3a/architecture-phase3a.test.ts:2499:           MADV_HARNESS: "1",
test/phase3a/architecture-phase3a.test.ts:2500:           MADV_LIVE: "1",
test/phase3a/architecture-phase3a.test.ts:2501:           DEBUG: "1",
test/phase3a/architecture-phase3a.test.ts:2502:         },
test/phase3a/architecture-phase3a.test.ts:2503:       );
test/phase3a/architecture-phase3a.test.ts:2504:       assertCliOutcome(r);
test/phase3a/architecture-phase3a.test.ts:2505:       expect(readdirSync(runtimeDir)).toEqual([]);
test/phase3a/architecture-phase3a.test.ts:2506:     } finally {
test/phase3a/architecture-phase3a.test.ts:2507:       rmSync(runtimeDir, { recursive: true, force: true });
test/phase3a/architecture-phase3a.test.ts:2508:     }
test/phase3a/architecture-phase3a.test.ts:2509:   }, 15_000);
test/phase3a/architecture-phase3a.test.ts:2510:
test/phase3a/architecture-phase3a.test.ts:2511:   test("merge gate item 14: external-control placeholders return their stable typed errors and inspect no runtime state", async () => {
test/phase3a/architecture-phase3a.test.ts:2512:     for (const { name, line, json } of PLACEHOLDERS) {
test/phase3a/architecture-phase3a.test.ts:2513:       // The production dispatch, in process: exit 69 and the exact output.
test/phase3a/architecture-phase3a.test.ts:2514:       expect(await runCli([name], IN_REPO)).toEqual({ exitCode: 69, stdout: "", stderr: `${line}\n` });
test/phase3a/architecture-phase3a.test.ts:2515:       expect(await runCli([name, "--json"], IN_REPO)).toEqual({ exitCode: 69, stdout: json, stderr: "" });
test/phase3a/architecture-phase3a.test.ts:2516:       expect(JSON.parse(json).error).toBe("external_control_unavailable");
test/phase3a/architecture-phase3a.test.ts:2517:       // Structure: the module imports types only and names no host global,
test/phase3a/architecture-phase3a.test.ts:2518:       // so it has no means to probe a socket, PID, file, ledger or variable.
test/phase3a/architecture-phase3a.test.ts:2519:       const reach = moduleReach(join(COMMANDS_DIR, `${name}.ts`));
test/phase3a/architecture-phase3a.test.ts:2520:       expect({ name, ...reach }).toEqual({
test/phase3a/architecture-phase3a.test.ts:2521:         name,
test/phase3a/architecture-phase3a.test.ts:2522:         imports: [{ specifier: "./types", typeOnly: true }],
test/phase3a/architecture-phase3a.test.ts:2523:         dynamic: [],
test/phase3a/architecture-phase3a.test.ts:2524:         hostGlobals: [],
test/phase3a/architecture-phase3a.test.ts:2525:       });
test/phase3a/architecture-phase3a.test.ts:2526:     }
test/phase3a/architecture-phase3a.test.ts:2527:
test/phase3a/architecture-phase3a.test.ts:2528:     // Behavior: with a live broker.sock listening where the Phase 2 commands
test/phase3a/architecture-phase3a.test.ts:2529:     // looked for one, the shipped entry point still returns each exact
test/phase3a/architecture-phase3a.test.ts:2530:     // placeholder, and nothing connects to the socket or writes beside it.
test/phase3a/architecture-phase3a.test.ts:2531:     const runtimeDir = mkdtempSync(join(tmpdir(), "merge-gate-14-"));
test/phase3a/architecture-phase3a.test.ts:2532:     const server = await listenUnix(join(runtimeDir, "broker.sock"));
test/phase3a/architecture-phase3a.test.ts:2533:     let connections = 0;
test/phase3a/architecture-phase3a.test.ts:2534:     server.on("connection", (socket: net.Socket) => {
test/phase3a/architecture-phase3a.test.ts:2535:       connections += 1;
test/phase3a/architecture-phase3a.test.ts:2536:       socket.destroy();
test/phase3a/architecture-phase3a.test.ts:2537:     });
test/phase3a/architecture-phase3a.test.ts:2538:     try {
test/phase3a/architecture-phase3a.test.ts:2539:       for (const { name, json } of PLACEHOLDERS) {
test/phase3a/architecture-phase3a.test.ts:2540:         const r = await runBoundedChild(process.execPath, [CLI_ENTRY, name, "--json"], {
test/phase3a/architecture-phase3a.test.ts:2541:           ...CHILD_ENV,
test/phase3a/architecture-phase3a.test.ts:2542:           MADV_RUNTIME_DIR: runtimeDir,
test/phase3a/architecture-phase3a.test.ts:2543:           MADV_STORAGE_DIR: runtimeDir,
test/phase3a/architecture-phase3a.test.ts:2544:         });
test/phase3a/architecture-phase3a.test.ts:2545:         expect({
test/phase3a/architecture-phase3a.test.ts:2546:           name,
test/phase3a/architecture-phase3a.test.ts:2547:           error: r.error,
test/phase3a/architecture-phase3a.test.ts:2548:           timedOut: r.timedOut,
test/phase3a/architecture-phase3a.test.ts:2549:           overflowed: r.overflowed,
test/phase3a/architecture-phase3a.test.ts:2550:           code: r.code,
test/phase3a/architecture-phase3a.test.ts:2551:           stdout: r.stdout,
test/phase3a/architecture-phase3a.test.ts:2552:           stderr: r.stderr,
test/phase3a/architecture-phase3a.test.ts:2553:         }).toEqual({ name, error: null, timedOut: false, overflowed: false, code: 69, stdout: `${json}\n`, stderr: "" });
test/phase3a/architecture-phase3a.test.ts:2554:       }
test/phase3a/architecture-phase3a.test.ts:2555:       expect({ connections, entries: readdirSync(runtimeDir) }).toEqual({ connections: 0, entries: ["broker.sock"] });
test/phase3a/architecture-phase3a.test.ts:2556:     } finally {
test/phase3a/architecture-phase3a.test.ts:2557:       server.close();
test/phase3a/architecture-phase3a.test.ts:2558:       rmSync(runtimeDir, { recursive: true, force: true });
test/phase3a/architecture-phase3a.test.ts:2559:     }
test/phase3a/architecture-phase3a.test.ts:2560:   }, 15_000);
test/phase3a/architecture-phase3a.test.ts:2561:
test/phase3a/architecture-phase3a.test.ts:2562:   test("merge gate item 15: no production or harness path creates broker.sock", async () => {
test/phase3a/architecture-phase3a.test.ts:2563:     // The dormant socket module, the only code that binds broker.sock, has
test/phase3a/architecture-phase3a.test.ts:2564:     // no production or harness importer.
test/phase3a/architecture-phase3a.test.ts:2565:     expect(findModuleSpecifierImporters(REPO_ROOT, "socket")).toEqual(["packages/broker/test/socket.test.ts"]);
test/phase3a/architecture-phase3a.test.ts:2566:
test/phase3a/architecture-phase3a.test.ts:2567:     // Both production entry points, in bounded isolated processes, create no
test/phase3a/architecture-phase3a.test.ts:2568:     // broker.sock at the legacy path or under MADV_RUNTIME_DIR.
test/phase3a/architecture-phase3a.test.ts:2569:     await runEntryPath({ args: [CLI_ENTRY, "start", "--json"], assertOutcome: assertCliOutcome });
test/phase3a/architecture-phase3a.test.ts:2570:     await runEntryPath({
test/phase3a/architecture-phase3a.test.ts:2571:       args: ["apps/madbridge/src/tui/main.tsx"],
test/phase3a/architecture-phase3a.test.ts:2572:       readiness: TUI_READY,
test/phase3a/architecture-phase3a.test.ts:2573:       assertOutcome: (r) => expect(tuiPathFailures(r)).toEqual([]),
test/phase3a/architecture-phase3a.test.ts:2574:     });
test/phase3a/architecture-phase3a.test.ts:2575:
test/phase3a/architecture-phase3a.test.ts:2576:     // A fixture session through the test-only harness creates none under its
test/phase3a/architecture-phase3a.test.ts:2577:     // own storage, the legacy root or the worktree, while active or after close.
test/phase3a/architecture-phase3a.test.ts:2578:     const sockets = (fixtureRoot: string): string[] =>
test/phase3a/architecture-phase3a.test.ts:2579:       [fixtureRoot, dirname(LEGACY_SOCKET), REPO_ROOT].flatMap((root) => {
test/phase3a/architecture-phase3a.test.ts:2580:         const result = sweep(root);
test/phase3a/architecture-phase3a.test.ts:2581:         expect(result.errors, "broker.sock sweep errors under " + root).toEqual([]);
test/phase3a/architecture-phase3a.test.ts:2582:         return result.matches;
test/phase3a/architecture-phase3a.test.ts:2583:       });
test/phase3a/architecture-phase3a.test.ts:2584:     const session = await mergeGateHarness.startFixtureSession();
test/phase3a/architecture-phase3a.test.ts:2585:     const fixtureRoot = dirname(session.storage.root);
test/phase3a/architecture-phase3a.test.ts:2586:     let whileActive: string[] = [];
test/phase3a/architecture-phase3a.test.ts:2587:     try {
test/phase3a/architecture-phase3a.test.ts:2588:       expect((await session.client.getSnapshot()).phase).toBe("active");
test/phase3a/architecture-phase3a.test.ts:2589:       whileActive = sockets(fixtureRoot);
test/phase3a/architecture-phase3a.test.ts:2590:     } finally {
test/phase3a/architecture-phase3a.test.ts:2591:       await session.close();
test/phase3a/architecture-phase3a.test.ts:2592:     }
test/phase3a/architecture-phase3a.test.ts:2593:     expect({ whileActive, afterClose: sockets(fixtureRoot), fixtureRootRemoved: !existsSync(fixtureRoot) }).toEqual({
test/phase3a/architecture-phase3a.test.ts:2594:       whileActive: [],
test/phase3a/architecture-phase3a.test.ts:2595:       afterClose: [],
test/phase3a/architecture-phase3a.test.ts:2596:       fixtureRootRemoved: true,
(lines omitted)
packages/protocol/src/capability-record.ts:100: export class CapabilityRecordError extends Error {
(lines omitted)
packages/protocol/src/capability-record.ts:230:   ): Record<K, unknown> {
packages/protocol/src/capability-record.ts:231:     const container = path === "" ? "record" : path;
packages/protocol/src/capability-record.ts:232:     if (!isPlainObject(value, container)) return reject("schema", container);
packages/protocol/src/capability-record.ts:233:     const own = probe(container, () => Reflect.ownKeys(value));
packages/protocol/src/capability-record.ts:234:     const selected = typeof keys === "function" ? keys(own) : keys;
packages/protocol/src/capability-record.ts:235:     const snapshot = {} as Record<K, unknown>;
packages/protocol/src/capability-record.ts:236:     for (const key of selected) {
packages/protocol/src/capability-record.ts:237:       const field = path === "" ? key : `${path}.${key}`;
packages/protocol/src/capability-record.ts:238:       if (!own.includes(key)) reject("schema", field);
packages/protocol/src/capability-record.ts:239:       snapshot[key] = ownDataValue(value, key, field, container);
packages/protocol/src/capability-record.ts:240:     }
packages/protocol/src/capability-record.ts:241:     // Every expected key is present and own keys are unique, so any surplus is
packages/protocol/src/capability-record.ts:242:     // an unknown key. It is named by its container, never by the key itself.
packages/protocol/src/capability-record.ts:243:     if (own.length !== selected.length) reject("schema", container);
packages/protocol/src/capability-record.ts:244:     return snapshot;
packages/protocol/src/capability-record.ts:245:   }
(lines omitted)
packages/protocol/src/capability-record.ts:413: ): { readonly fresh: true } | { readonly fresh: false; readonly reason: StalenessReason } {
packages/protocol/src/capability-record.ts:414:   const nowMs = canonicalTimestampMs(now, "invalid_now", "now");
packages/protocol/src/capability-record.ts:415:   if (record.binary_sha256 !== observed.binary_sha256) return stale("binary_hash_changed");
packages/protocol/src/capability-record.ts:416:   if (record.cli_version !== observed.cli_version) return stale("cli_version_changed");
packages/protocol/src/capability-record.ts:417:   if (record.host.os_name !== undefined) {
packages/protocol/src/capability-record.ts:418:     if (observed.host.os_name === undefined) return stale("host_changed");
packages/protocol/src/capability-record.ts:419:     for (const field of LINUX_FRESHNESS_FIELDS) {
packages/protocol/src/capability-record.ts:420:       if (record.host[field] !== observed.host[field]) return stale("host_changed");
packages/protocol/src/capability-record.ts:421:     }
packages/protocol/src/capability-record.ts:422:   } else {
packages/protocol/src/capability-record.ts:423:     if (observed.host.os_name !== undefined) return stale("host_changed");
packages/protocol/src/capability-record.ts:424:     for (const field of HOST_FIELDS) {
(lines omitted)
packages/protocol/src/capability-record.ts:441: export function capabilityRecordFilename(record: CapabilityRecordV1): string {
packages/protocol/src/capability-record.ts:442:   // The parser already guarantees both. They are checked again so a record
packages/protocol/src/capability-record.ts:443:   // built without the parser can never put a path separator into the name.
packages/protocol/src/capability-record.ts:444:   const evaluatedAt = record.evaluated_at;
packages/protocol/src/capability-record.ts:445:   const binarySha256 = record.binary_sha256;
packages/protocol/src/capability-record.ts:446:   canonicalTimestampMs(evaluatedAt, "timestamp", "evaluated_at");
packages/protocol/src/capability-record.ts:447:   if (typeof binarySha256 !== "string" || !SHA256_HEX.test(binarySha256)) {
packages/protocol/src/capability-record.ts:448:     reject("schema", "binary_sha256");
packages/protocol/src/capability-record.ts:449:   }
packages/protocol/src/capability-record.ts:450:   if (record.host.os_name !== undefined) {
packages/protocol/src/capability-record.ts:451:     const { os_name, os_version, kernel_release } = record.host;
packages/protocol/src/capability-record.ts:452:     const hostHash = sha256CanonicalSync({ os_name, os_version, kernel_release });
packages/protocol/src/capability-record.ts:453:     return `${evaluatedAt}-${binarySha256}-linux-${hostHash}.json`;
packages/protocol/src/capability-record.ts:454:   }
packages/protocol/src/capability-record.ts:455:   return `${evaluatedAt}-${binarySha256.slice(0, 12)}.json`;
packages/protocol/src/capability-record.ts:456: }
(lines omitted)
packages/storage/src/capability-store.ts:50:   const entry = capabilityRecordFilename(parsed);
(lines omitted)
packages/storage/src/capability-store.ts:108:     if (capabilityRecordFilename(record) !== entry) throw new CapabilityStoreError("filename_mismatch", entry);
(lines omitted)
packages/storage/src/capability-store.ts:137: export function latestFreshRecord(
packages/storage/src/capability-store.ts:138:   root: string,
packages/storage/src/capability-store.ts:139:   repositoryRoot: string,
packages/storage/src/capability-store.ts:140:   worktree: string,
packages/storage/src/capability-store.ts:141:   surface: SurfaceId,
packages/storage/src/capability-store.ts:142:   now: string,
packages/storage/src/capability-store.ts:143:   observed: ObservedSurfaceFacts,
packages/storage/src/capability-store.ts:144:   options?: CapabilitySelectionOptions,
packages/storage/src/capability-store.ts:145: ): CapabilityRecordV1 | null {
packages/storage/src/capability-store.ts:146:   const records = readCapabilityRecords(root, repositoryRoot, worktree, surface);
packages/storage/src/capability-store.ts:147:   const byHost = observed.host.os_name !== undefined || options?.by_host === true;
packages/storage/src/capability-store.ts:148:   const latest = byHost
packages/storage/src/capability-store.ts:149:     ? records.find(record => record.binary_sha256 === observed.binary_sha256 && matchesObservedHost(record, observed))
packages/storage/src/capability-store.ts:150:     : records[0];
packages/storage/src/capability-store.ts:151:   if (latest === undefined) return null;
packages/storage/src/capability-store.ts:152:   return evaluateCapabilityFreshness(latest, now, observed).fresh ? latest : null;
packages/storage/src/capability-store.ts:153: }
(lines omitted)
test/phase3a/harness-separation.test.ts:14: const MARKER = /runtime-harness|phase3a/i;
(lines omitted)
test/phase3a/harness-separation.test.ts:16: const ROUTER_IMPORTER = "apps/madbridge/test/pty-focus.test.tsx";
(lines omitted)
test/phase3a/harness-separation.test.ts:19: // Exact-byte exceptions approved in the Task 48 supplement (SHA-256 1a89df93b328362159825b3c3c8e1d578924763dc94c5e0d5791991096ed136d).
test/phase3a/harness-separation.test.ts:20: // Drift requires review; these are expression exceptions, never file exclusions.
test/phase3a/harness-separation.test.ts:21: const EXCEPTIONS: Readonly<Record<string, { sha256: string; call?: string }>> = {
test/phase3a/harness-separation.test.ts:22:   [ROUTER_IMPORTER]: { sha256: "2faefe54d7c9be2051bce621629203072515263d58bc69b31bd2fe927faedb01" },
test/phase3a/harness-separation.test.ts:23:   "packages/protocol/src/adapter-registry.ts": {
test/phase3a/harness-separation.test.ts:24:     sha256: "6d96ef306ae724f0f6a8e2979c1c89388b0a3c9e10ea99f1842be6387bd8c5b4", call: "source[Symbol.iterator]()",
test/phase3a/harness-separation.test.ts:25:   },
test/phase3a/harness-separation.test.ts:26:   "packages/protocol/src/lifecycle-events.ts": {
test/phase3a/harness-separation.test.ts:27:     sha256: "9210012a505848a7379ab7b9cf9d840f33197de58f85b23c359653760479c603", call: "PAYLOAD_SHAPE[knownType](payload)",
test/phase3a/harness-separation.test.ts:28:   },
test/phase3a/harness-separation.test.ts:29:   "packages/supervisor/src/build.ts": {
test/phase3a/harness-separation.test.ts:30:     sha256: "f728e1e37b0e9907f21875b2396eb2e1025718295d9bcfed7b61216ba1271854", call: "host.handle.facts()[Symbol.asyncIterator]()",
test/phase3a/harness-separation.test.ts:31:   },
test/phase3a/harness-separation.test.ts:32: };
(lines omitted)
test/phase3a/harness-separation.test.ts:201:   function visit(node: ts.Node): void {
test/phase3a/harness-separation.test.ts:202:     if ((ts.isImportDeclaration(node) || ts.isExportDeclaration(node)) && node.moduleSpecifier
test/phase3a/harness-separation.test.ts:203:       && ts.isStringLiteral(node.moduleSpecifier) && MARKER.test(node.moduleSpecifier.text) && !permittedRouter(node)) report("static-import", node);
test/phase3a/harness-separation.test.ts:204:     if (ts.isImportEqualsDeclaration(node) && ts.isExternalModuleReference(node.moduleReference)
test/phase3a/harness-separation.test.ts:205:       && node.moduleReference.expression && hasMarker(node.moduleReference.expression)) report("static-import", node);
test/phase3a/harness-separation.test.ts:206:     if (ts.isImportTypeNode(node) && hasMarker(node.argument)) report("static-import", node);
test/phase3a/harness-separation.test.ts:207:     if (ts.isCallExpression(node)) {
test/phase3a/harness-separation.test.ts:208:       const callee = unwrap(node.expression), name = reference(callee);
test/phase3a/harness-separation.test.ts:209:       const declaration = ts.isIdentifier(callee) ? binding(callee) : undefined;
test/phase3a/harness-separation.test.ts:210:       const method = ts.isPropertyAccessExpression(callee) ? callee.name.text
test/phase3a/harness-separation.test.ts:211:         : (declaration == null ? undefined : methods.get(declaration)?.method) ?? name?.split(".").at(-1);
test/phase3a/harness-separation.test.ts:212:       if (callee.kind === ts.SyntaxKind.ImportKeyword || (ts.isIdentifier(callee) && callee.text === "require") || name === "require") {
test/phase3a/harness-separation.test.ts:213:         const target = node.arguments[0] === undefined ? undefined : stringValue(node.arguments[0]);
test/phase3a/harness-separation.test.ts:214:         if (target === undefined) report("dynamic-import-unresolvable", node);
test/phase3a/harness-separation.test.ts:215:         else if (MARKER.test(target)) report("dynamic-import", node);
test/phase3a/harness-separation.test.ts:216:       }
test/phase3a/harness-separation.test.ts:217:       const marked = node.arguments.some(argument => hasMarker(argument));
test/phase3a/harness-separation.test.ts:218:       if (marked && method !== undefined && dispatch.has(method)) report("command-dispatch", node);
test/phase3a/harness-separation.test.ts:219:       if (marked && (method === "join" || method === "resolve")) report("path-construction", node);
test/phase3a/harness-separation.test.ts:220:       if (ts.isElementAccessExpression(callee)) {
test/phase3a/harness-separation.test.ts:221:         if (!ts.isStringLiteral(callee.argumentExpression)) {
test/phase3a/harness-separation.test.ts:222:           if (!(pinned && exception?.call === node.getText(tree))) report("computed-dispatch-unresolvable", node);
test/phase3a/harness-separation.test.ts:223:         } else if (["join", "resolve"].includes(callee.argumentExpression.text) && marked) report("path-construction", node);
test/phase3a/harness-separation.test.ts:224:       }
test/phase3a/harness-separation.test.ts:225:     }
test/phase3a/harness-separation.test.ts:226:     if (ts.isTaggedTemplateExpression(node)) {
test/phase3a/harness-separation.test.ts:227:       const tag = reference(node.tag);
test/phase3a/harness-separation.test.ts:228:       if ((tag === "$" || tag === "bun.$") && hasMarker(node.template)) report("command-dispatch", node);
test/phase3a/harness-separation.test.ts:229:     }
test/phase3a/harness-separation.test.ts:230:     if ((ts.isBinaryExpression(node) && node.operatorToken.kind === ts.SyntaxKind.PlusToken || ts.isTemplateExpression(node))
test/phase3a/harness-separation.test.ts:231:       && hasMarker(node)) report("path-construction", node);
test/phase3a/harness-separation.test.ts:232:     const gated = ts.isIfStatement(node) ? hasMarker(node.thenStatement) || (node.elseStatement !== undefined && hasMarker(node.elseStatement))
test/phase3a/harness-separation.test.ts:233:       : ts.isConditionalExpression(node) ? hasMarker(node.whenTrue) || hasMarker(node.whenFalse)
test/phase3a/harness-separation.test.ts:234:       : ts.isSwitchStatement(node) ? hasMarker(node.caseBlock)
test/phase3a/harness-separation.test.ts:235:       : ts.isBinaryExpression(node) && logical.has(node.operatorToken.kind) && hasMarker(node);
test/phase3a/harness-separation.test.ts:236:     if (gated) {
test/phase3a/harness-separation.test.ts:237:       report("control-flow-gate", node);
test/phase3a/harness-separation.test.ts:238:       if (hasEnvironment(node)) report("environment-gate", node);
test/phase3a/harness-separation.test.ts:239:     }
test/phase3a/harness-separation.test.ts:240:     ts.forEachChild(node, visit);
test/phase3a/harness-separation.test.ts:241:   }
(lines omitted)
test/phase3a/harness-separation.test.ts:258: const files = [
test/phase3a/harness-separation.test.ts:259:   ...sourceFiles(join(ROOT, "apps")),
test/phase3a/harness-separation.test.ts:260:   ...readdirSync(join(ROOT, "packages"), { withFileTypes: true }).flatMap(entry => {
test/phase3a/harness-separation.test.ts:261:     if (entry.isSymbolicLink()) throw new Error(`Unscanned package symlink: ${entry.name}`);
test/phase3a/harness-separation.test.ts:262:     const directory = join(ROOT, "packages", entry.name, "src");
test/phase3a/harness-separation.test.ts:263:     return entry.isDirectory() && existsSync(directory) ? sourceFiles(directory) : [];
test/phase3a/harness-separation.test.ts:264:   }),
test/phase3a/harness-separation.test.ts:265: ];
test/phase3a/harness-separation.test.ts:266: const productionFindings = files.flatMap(path => analyze(relative(ROOT, path), readFileSync(path, "utf8")));
(lines omitted)
test/phase3a/harness-separation.test.ts:325: test("no production file uses a dynamic import or environment-gated route to the test tree", () => {
test/phase3a/harness-separation.test.ts:326:   productionClean(["dynamic-import", "dynamic-import-unresolvable", "environment-gate"]);
test/phase3a/harness-separation.test.ts:327:   for (const source of [
test/phase3a/harness-separation.test.ts:328:     'import("test/phase3a/runtime-harness");', 'require("test/phase3a/runtime-harness");',
test/phase3a/harness-separation.test.ts:329:     'const target = "test/phase3a/runtime-harness"; import(target);',
test/phase3a/harness-separation.test.ts:330:     'const a = "runtime", b = "-harness"; require(a + b);',
(lines omitted)
test/phase3a/harness-separation.test.ts:370:   for (const [file, exception] of Object.entries(EXCEPTIONS)) {
test/phase3a/harness-separation.test.ts:371:     if (exception.call === undefined) continue;
test/phase3a/harness-separation.test.ts:372:     const source = readFileSync(join(ROOT, file), "utf8"), call = exception.call;
test/phase3a/harness-separation.test.ts:373:     expect(source.split(call).length).toBe(2);
test/phase3a/harness-separation.test.ts:374:     expect(analyze(file, source)).toEqual([]);
test/phase3a/harness-separation.test.ts:375:     detects("exception-drift", source + "\n// changed bytes\n", file);
test/phase3a/harness-separation.test.ts:376:     for (const mutated of [
test/phase3a/harness-separation.test.ts:377:       call.replace(/^[^[]+/, "differentReceiver"),
test/phase3a/harness-separation.test.ts:378:       call.replace(/\[[^\]]+\]/, "[differentKey]"),
test/phase3a/harness-separation.test.ts:379:       call.replace(/\([^()]*\)$/, '("unexpected")'),
test/phase3a/harness-separation.test.ts:380:     ]) detects("computed-dispatch-unresolvable", source.replace(call, mutated), file, mutated);
(lines omitted)
test/phase3b/separation.test.ts:8: const apps = join(import.meta.dir, "../../apps");
test/phase3b/separation.test.ts:9: const seams = new Set(["runTransactionalBuildWithDependencies", "runPurePreflightWithDependencies"]);
test/phase3b/separation.test.ts:10: const internalModule = /(?:^|\/)supervisor\/src\/(?:build|preflight)(?:\.[cm]?[jt]s)?$/;
test/phase3b/separation.test.ts:11:
test/phase3b/separation.test.ts:12: function* appSources(directory: string): Generator<string> {
test/phase3b/separation.test.ts:13:   for (const entry of readdirSync(directory, { withFileTypes: true })) {
test/phase3b/separation.test.ts:14:     const path = join(directory, entry.name);
test/phase3b/separation.test.ts:15:     if (entry.isDirectory() && entry.name !== "node_modules") yield* appSources(path);
test/phase3b/separation.test.ts:16:     if (entry.isFile() && /\.[cm]?[jt]sx?$/.test(entry.name)) yield path;
test/phase3b/separation.test.ts:17:   }
(lines omitted)
test/phase3b/separation.test.ts:39: test("application code imports neither internal supervisor seam", () => {
test/phase3b/separation.test.ts:40:   const imports: string[] = [];
test/phase3b/separation.test.ts:41:   for (const path of appSources(apps)) {
test/phase3b/separation.test.ts:42:     const text = readFileSync(path, "utf8");
test/phase3b/separation.test.ts:43:     if (!text.includes("WithDependencies") && !text.includes("supervisor/src/")) continue;
test/phase3b/separation.test.ts:44:     if (usesSeam(ts.createSourceFile(path, text, ts.ScriptTarget.Latest))) imports.push(path);
test/phase3b/separation.test.ts:45:   }
test/phase3b/separation.test.ts:46:   expect(imports).toEqual([]);
test/phase3b/separation.test.ts:47: });
(lines omitted)
test/phase3b/m4-export.ts:16:     const child = Bun.spawn([process.execPath, "--no-env-file", path, state.ledgerPath!, join(runtime.root, "artifacts"), exported],
test/phase3b/m4-export.ts:17:       { cwd: join(runtime.root, "work"), env: { HOME: runtime.root, PATH: join(runtime.root, "bin"),
test/phase3b/m4-export.ts:18:         TERM: "xterm-256color", TMPDIR: join(runtime.root, "temp"), MADV_STORAGE_DIR: join(runtime.root, "storage"),
test/phase3b/m4-export.ts:19:         MINIMAX_API_KEY: canary }, stdout: "ignore", stderr: "ignore" });
(lines omitted)
apps/madbridge/src/cli.ts:17: import { initCommand } from "./commands/init";
apps/madbridge/src/cli.ts:18: import { doctorCommand } from "./commands/doctor";
apps/madbridge/src/cli.ts:19: import { startCommand } from "./commands/start";
apps/madbridge/src/cli.ts:20: import { statusCommand } from "./commands/status";
apps/madbridge/src/cli.ts:21: import { pauseCommand } from "./commands/pause";
apps/madbridge/src/cli.ts:22: import { resumeCommand } from "./commands/resume";
apps/madbridge/src/cli.ts:23: import { verifyLedgerCommand } from "./commands/verify-ledger";
apps/madbridge/src/cli.ts:24: import { exportEvidenceCommand } from "./commands/export-evidence";
apps/madbridge/src/cli.ts:25: import { closeCommand } from "./commands/close";
(lines omitted)
test/phase3b/m4-findings.test.tsx:24: test("No live TUI module is reachable from the command entry point", () => {
test/phase3b/m4-findings.test.tsx:25:   const visited = new Set(reachableFromCli());
test/phase3b/m4-findings.test.tsx:26:   expect(visited.has("apps/madbridge/src/commands/start.ts")).toBe(true);
test/phase3b/m4-findings.test.tsx:27:   const directory = "apps/madbridge/src/tui/live/";
test/phase3b/m4-findings.test.tsx:28:   const modules = readdirSync(new URL("../../" + directory, import.meta.url)).map(name => directory + name);
test/phase3b/m4-findings.test.tsx:29:   expect(modules.filter(module => visited.has(module))).toEqual([]);
test/phase3b/m4-findings.test.tsx:30: });
(lines omitted)
test/phase3a/runtime-harness.ts:318:   // A private disposable home child also satisfies the shared-/tmp exclusion on Linux.
test/phase3a/runtime-harness.ts:319:   const root = mkdtempSync(join(realpathSync(user.homedir), ".madbridge-task48-"));
(lines omitted)
test/phase3a/runtime-harness.ts:789:           if (chunk.done) throw new Error("FixtureSupervisorExitedBeforeReady");
(lines omitted)
apps/madbridge/test/tui-writers-stage.test.tsx:968: describe("12. No new timer, animation, or timeline imports exist under src/tui/", () => {
apps/madbridge/test/tui-writers-stage.test.tsx:969:   function listSourceFiles(dir: string): string[] {
apps/madbridge/test/tui-writers-stage.test.tsx:970:     if (!existsSync(dir)) return [];
apps/madbridge/test/tui-writers-stage.test.tsx:971:     const results: string[] = [];
apps/madbridge/test/tui-writers-stage.test.tsx:972:     for (const entry of readdirSync(dir, { withFileTypes: true })) {
apps/madbridge/test/tui-writers-stage.test.tsx:973:       const fullPath = join(dir, entry.name);
apps/madbridge/test/tui-writers-stage.test.tsx:974:       if (entry.isDirectory()) {
apps/madbridge/test/tui-writers-stage.test.tsx:975:         results.push(...listSourceFiles(fullPath));
apps/madbridge/test/tui-writers-stage.test.tsx:976:       } else if (entry.name.endsWith(".ts") || entry.name.endsWith(".tsx")) {
apps/madbridge/test/tui-writers-stage.test.tsx:977:         results.push(fullPath);
apps/madbridge/test/tui-writers-stage.test.tsx:978:       }
apps/madbridge/test/tui-writers-stage.test.tsx:979:     }
apps/madbridge/test/tui-writers-stage.test.tsx:980:     return results;
apps/madbridge/test/tui-writers-stage.test.tsx:981:   }
apps/madbridge/test/tui-writers-stage.test.tsx:982:
apps/madbridge/test/tui-writers-stage.test.tsx:983:   test("no setTimeout/setInterval/requestAnimationFrame/spinner imports", () => {
apps/madbridge/test/tui-writers-stage.test.tsx:984:     const tuiDir = join(process.cwd(), "apps/madbridge/src/tui");
apps/madbridge/test/tui-writers-stage.test.tsx:985:     const files = listSourceFiles(tuiDir);
apps/madbridge/test/tui-writers-stage.test.tsx:986:     expect(files.length).toBeGreaterThan(0);
apps/madbridge/test/tui-writers-stage.test.tsx:987:
apps/madbridge/test/tui-writers-stage.test.tsx:988:     const forbidden = [
apps/madbridge/test/tui-writers-stage.test.tsx:989:       /\bsetTimeout\b/,
apps/madbridge/test/tui-writers-stage.test.tsx:990:       /\bsetInterval\b/,
apps/madbridge/test/tui-writers-stage.test.tsx:991:       /\brequestAnimationFrame\b/,
apps/madbridge/test/tui-writers-stage.test.tsx:992:       /\bclearTimeout\b/,
apps/madbridge/test/tui-writers-stage.test.tsx:993:       /\bclearInterval\b/,
apps/madbridge/test/tui-writers-stage.test.tsx:994:       // Animation/spinner libraries
apps/madbridge/test/tui-writers-stage.test.tsx:995:       /from\s+["'].*spinner/i,
apps/madbridge/test/tui-writers-stage.test.tsx:996:       /from\s+["'].*animate/i,
apps/madbridge/test/tui-writers-stage.test.tsx:997:       /from\s+["'].*marquee/i,
apps/madbridge/test/tui-writers-stage.test.tsx:998:     ];
apps/madbridge/test/tui-writers-stage.test.tsx:999:
apps/madbridge/test/tui-writers-stage.test.tsx:1000:     for (const file of files) {
apps/madbridge/test/tui-writers-stage.test.tsx:1001:       const source = readFileSync(file, "utf8");
apps/madbridge/test/tui-writers-stage.test.tsx:1002:       for (const pattern of forbidden) {
apps/madbridge/test/tui-writers-stage.test.tsx:1003:         if (pattern.test(source)) {
apps/madbridge/test/tui-writers-stage.test.tsx:1004:           // tslint:disable-next-line: no-console
apps/madbridge/test/tui-writers-stage.test.tsx:1005:           throw new Error(`Forbidden pattern ${String(pattern)} found in ${file}`);
apps/madbridge/test/tui-writers-stage.test.tsx:1006:         }
apps/madbridge/test/tui-writers-stage.test.tsx:1007:       }
apps/madbridge/test/tui-writers-stage.test.tsx:1008:     }
apps/madbridge/test/tui-writers-stage.test.tsx:1009:   });
apps/madbridge/test/tui-writers-stage.test.tsx:1010: });
(lines omitted)
apps/madbridge/test/tui-governance-surfaces.test.tsx:974:   test("43. No timer, animation, spinner, or timeline mechanism is introduced", () => {
apps/madbridge/test/tui-governance-surfaces.test.tsx:975:     // Re-use the Phase 1 static-source scan. This test fails if any forbidden
apps/madbridge/test/tui-governance-surfaces.test.tsx:976:     // timer/animation mechanism is added under src/tui/.
apps/madbridge/test/tui-governance-surfaces.test.tsx:977:     const { existsSync, readFileSync, readdirSync } = require("node:fs");
apps/madbridge/test/tui-governance-surfaces.test.tsx:978:     const { join } = require("node:path");
apps/madbridge/test/tui-governance-surfaces.test.tsx:979:     function listSourceFiles(dir: string): string[] {
apps/madbridge/test/tui-governance-surfaces.test.tsx:980:       if (!existsSync(dir)) return [];
apps/madbridge/test/tui-governance-surfaces.test.tsx:981:       const results: string[] = [];
apps/madbridge/test/tui-governance-surfaces.test.tsx:982:       for (const entry of readdirSync(dir, { withFileTypes: true })) {
apps/madbridge/test/tui-governance-surfaces.test.tsx:983:         const fullPath = join(dir, entry.name);
apps/madbridge/test/tui-governance-surfaces.test.tsx:984:         if (entry.isDirectory()) {
apps/madbridge/test/tui-governance-surfaces.test.tsx:985:           results.push(...listSourceFiles(fullPath));
apps/madbridge/test/tui-governance-surfaces.test.tsx:986:         } else if (entry.name.endsWith(".ts") || entry.name.endsWith(".tsx")) {
apps/madbridge/test/tui-governance-surfaces.test.tsx:987:           results.push(fullPath);
apps/madbridge/test/tui-governance-surfaces.test.tsx:988:         }
apps/madbridge/test/tui-governance-surfaces.test.tsx:989:       }
apps/madbridge/test/tui-governance-surfaces.test.tsx:990:       return results;
apps/madbridge/test/tui-governance-surfaces.test.tsx:991:     }
apps/madbridge/test/tui-governance-surfaces.test.tsx:992:     const tuiDir = join(process.cwd(), "apps/madbridge/src/tui");
apps/madbridge/test/tui-governance-surfaces.test.tsx:993:     const files = listSourceFiles(tuiDir);
apps/madbridge/test/tui-governance-surfaces.test.tsx:994:     expect(files.length).toBeGreaterThan(0);
apps/madbridge/test/tui-governance-surfaces.test.tsx:995:     const forbidden = [
apps/madbridge/test/tui-governance-surfaces.test.tsx:996:       /\bsetTimeout\b/,
apps/madbridge/test/tui-governance-surfaces.test.tsx:997:       /\bsetInterval\b/,
apps/madbridge/test/tui-governance-surfaces.test.tsx:998:       /\brequestAnimationFrame\b/,
apps/madbridge/test/tui-governance-surfaces.test.tsx:999:       /\bclearTimeout\b/,
apps/madbridge/test/tui-governance-surfaces.test.tsx:1000:       /\bclearInterval\b/,
apps/madbridge/test/tui-governance-surfaces.test.tsx:1001:       /from\s+["'].*spinner/i,
apps/madbridge/test/tui-governance-surfaces.test.tsx:1002:       /from\s+["'].*animate/i,
apps/madbridge/test/tui-governance-surfaces.test.tsx:1003:       /from\s+["'].*marquee/i,
apps/madbridge/test/tui-governance-surfaces.test.tsx:1004:     ];
apps/madbridge/test/tui-governance-surfaces.test.tsx:1005:     for (const file of files) {
apps/madbridge/test/tui-governance-surfaces.test.tsx:1006:       const source = readFileSync(file, "utf8");
apps/madbridge/test/tui-governance-surfaces.test.tsx:1007:       for (const pattern of forbidden) {
apps/madbridge/test/tui-governance-surfaces.test.tsx:1008:         if (pattern.test(source)) {
apps/madbridge/test/tui-governance-surfaces.test.tsx:1009:           throw new Error(`Forbidden pattern ${String(pattern)} found in ${file}`);
apps/madbridge/test/tui-governance-surfaces.test.tsx:1010:         }
apps/madbridge/test/tui-governance-surfaces.test.tsx:1011:       }
apps/madbridge/test/tui-governance-surfaces.test.tsx:1012:     }
apps/madbridge/test/tui-governance-surfaces.test.tsx:1013:   });
(lines omitted)
.github/workflows/verify.yml:89:       - name: Test
.github/workflows/verify.yml:90:         run: bun test
.github/workflows/verify.yml:91:
.github/workflows/verify.yml:92:       # A timezone-dependent bug is invisible when the runner is UTC, which
.github/workflows/verify.yml:93:       # GitHub runners are. This is the exact condition that hid the defect
.github/workflows/verify.yml:94:       # above from every check that ran.
.github/workflows/verify.yml:95:       - name: Test (non-UTC timezone)
.github/workflows/verify.yml:96:         env:
.github/workflows/verify.yml:97:           TZ: America/New_York
.github/workflows/verify.yml:98:         run: bun test
(lines omitted)
packages/broker/test/pty-host-supervisor.test.ts:597: test("the launched history fact feeds killPgid even when facts() is never consumed", async () => {
packages/broker/test/pty-host-supervisor.test.ts:598:   // Tier-2 FAIL round-4, finding 2 (killPgid half): reportedPgid must be
packages/broker/test/pty-host-supervisor.test.ts:599:   // recorded by the pump at spawn time, independent of any facts()
packages/broker/test/pty-host-supervisor.test.ts:600:   // consumption. Prove it: spawn, never call facts(), then killPgid() —
packages/broker/test/pty-host-supervisor.test.ts:601:   // the /bin/cat group must actually die (a blind killPgid would be a
packages/broker/test/pty-host-supervisor.test.ts:602:   // no-op and the group would survive).
packages/broker/test/pty-host-supervisor.test.ts:603:   const handle = spawnPtyHost({
packages/broker/test/pty-host-supervisor.test.ts:604:     path: "/bin/cat",
packages/broker/test/pty-host-supervisor.test.ts:605:     sha256: sha256File("/bin/cat"),
packages/broker/test/pty-host-supervisor.test.ts:606:     argv: [],
packages/broker/test/pty-host-supervisor.test.ts:607:     env: {},
packages/broker/test/pty-host-supervisor.test.ts:608:     executionId: "exec-killpgid-unconsumed",
packages/broker/test/pty-host-supervisor.test.ts:609:   });
packages/broker/test/pty-host-supervisor.test.ts:610:   try {
packages/broker/test/pty-host-supervisor.test.ts:611:     await new Promise((res) => setTimeout(res, 300)); // pump learns launched
packages/broker/test/pty-host-supervisor.test.ts:612:     // killPgid uses the pump-recorded pgid; the group (/bin/cat) must die.
packages/broker/test/pty-host-supervisor.test.ts:613:     handle.killPgid();
packages/broker/test/pty-host-supervisor.test.ts:614:     // If reportedPgid was never set, killPgid silently does nothing and the
packages/broker/test/pty-host-supervisor.test.ts:615:     // cat process keeps running. Detect via the pump: facts() (any call)
packages/broker/test/pty-host-supervisor.test.ts:616:     // will still stream nothing new, but /bin/cat's liveness is the check —
packages/broker/test/pty-host-supervisor.test.ts:617:     // poll until the host itself dies of EPIPE/exit since its child died.
packages/broker/test/pty-host-supervisor.test.ts:618:     const host = handle.hostPid;
packages/broker/test/pty-host-supervisor.test.ts:619:     const t0 = performance.now();
packages/broker/test/pty-host-supervisor.test.ts:620:     let hostDied = false;
packages/broker/test/pty-host-supervisor.test.ts:621:     while (performance.now() - t0 < 8000) {
packages/broker/test/pty-host-supervisor.test.ts:622:       try {
packages/broker/test/pty-host-supervisor.test.ts:623:         process.kill(handle.hostPid, 0);
packages/broker/test/pty-host-supervisor.test.ts:624:       } catch {
packages/broker/test/pty-host-supervisor.test.ts:625:         hostDied = true;
packages/broker/test/pty-host-supervisor.test.ts:626:         break;
packages/broker/test/pty-host-supervisor.test.ts:627:       }
packages/broker/test/pty-host-supervisor.test.ts:628:       await new Promise((res) => setTimeout(res, 25));
packages/broker/test/pty-host-supervisor.test.ts:629:       // cat's death makes the host finish its session and exit.
packages/broker/test/pty-host-supervisor.test.ts:630:     }
packages/broker/test/pty-host-supervisor.test.ts:631:     expect(hostDied).toBe(true);
packages/broker/test/pty-host-supervisor.test.ts:632:   } finally {
packages/broker/test/pty-host-supervisor.test.ts:633:     try { process.kill(handle.hostPid, "SIGKILL"); } catch { /* gone */ }
(lines omitted)
test/phase3a/adversarial/supervisor-death.test.ts:106:           taskEnvelopeHash: first.task_envelope_hash, repositoryFingerprint: first.repository_fingerprint,
test/phase3a/adversarial/supervisor-death.test.ts:107:           previousEventHash: ledger.readAfter(0).at(-1)!.event_hash, lastDurableEventId: null,
test/phase3a/adversarial/supervisor-death.test.ts:108:           createdAt: new Date().toISOString(), eventIds: [], governedProcessesGone: true, founderCommandId: null,
test/phase3a/adversarial/supervisor-death.test.ts:109:         })).toEqual([]);
test/phase3a/adversarial/supervisor-death.test.ts:110:       }
test/phase3a/adversarial/supervisor-death.test.ts:111:     } finally { ledger.close(); }
test/phase3a/adversarial/supervisor-death.test.ts:112:   } finally { await child.dispose(); }
test/phase3a/adversarial/supervisor-death.test.ts:113: }
test/phase3a/adversarial/supervisor-death.test.ts:114:
test/phase3a/adversarial/supervisor-death.test.ts:115: test("supervisor clean exit terminates every governed child", async () => { await scenario("clean"); }, 15_000);
test/phase3a/adversarial/supervisor-death.test.ts:116: test("supervisor SIGTERM terminates every governed child", async () => { await scenario("SIGTERM"); }, 15_000);
test/phase3a/adversarial/supervisor-death.test.ts:117: test("supervisor crash terminates every governed child", async () => { await scenario("crash"); }, 15_000);
test/phase3a/adversarial/supervisor-death.test.ts:118: test("supervisor SIGKILL terminates every governed child and leaves no typed terminal prefix", async () => { await scenario("SIGKILL"); }, 15_000);
test/phase3a/adversarial/supervisor-death.test.ts:119: test("next-start reconciliation appends session_unclean_closure after SIGKILL", async () => { await scenario("SIGKILL", true); }, 15_000);
test/phase3a/adversarial/supervisor-death.test.ts:120: test("no governed process survives any supervisor-death scenario", async () => {
test/phase3a/adversarial/supervisor-death.test.ts:121:   for (const mode of ["clean", "SIGTERM", "crash", "SIGKILL"] as const) await scenario(mode);
(lines omitted)
test/phase3a/adversarial/ledger-failure.test.ts:40:   } finally { await session.close(); }
test/phase3a/adversarial/ledger-failure.test.ts:41: }, 15000);
test/phase3a/adversarial/ledger-failure.test.ts:42:
test/phase3a/adversarial/ledger-failure.test.ts:43: test("an unrecordable interruption is completed by next-start reconciliation", async () => {
test/phase3a/adversarial/ledger-failure.test.ts:44:   const session = await harness.startFixtureSession({ failLedgerAppendAfter: "persistent", retainStorage: true });
test/phase3a/adversarial/ledger-failure.test.ts:45:   try {
test/phase3a/adversarial/ledger-failure.test.ts:46:     const started = performance.now();
test/phase3a/adversarial/ledger-failure.test.ts:47:     while (harness.fixtureFaultReport(session).deathMs === 0 && performance.now() - started < 5000) await Bun.sleep(5);
test/phase3a/adversarial/ledger-failure.test.ts:48:     console.log(`unrecordable_ledger ${JSON.stringify(harness.fixtureFaultReport(session))}`);
test/phase3a/adversarial/ledger-failure.test.ts:49:     expect(harness.fixtureFaultReport(session).publicationError).toBe("ledger_write_failed");
test/phase3a/adversarial/ledger-failure.test.ts:50:     expect(harness.fixtureResidualReport().livePids).toEqual([]);
test/phase3a/adversarial/ledger-failure.test.ts:51:     expect(events(session).some(event => event.event_type === "session_interrupted")).toBe(false);
test/phase3a/adversarial/ledger-failure.test.ts:52:     await session.close();
```

## Base importer lines

Git grep output appears in logs 060 and 076. The following lines select the matching imports. Each omitted stretch is marked.

```text
HEAD:apps/madbridge/src/tui/live/composition.ts:6:  type PartialBuildState, type PreflightInput } from "../../../../../packages/supervisor/src/index";
HEAD:apps/madbridge/src/tui/live/subscribe.ts:3:import { waitForSnapshotTick } from "../../../../../packages/supervisor/src/index";
(lines omitted)
HEAD:packages/adapter-madv-surface/test/exit-causes.test.ts:7:import { runLiveTransactionalBuild, runPurePreflight } from "../../supervisor/src/index";
(lines omitted)
HEAD:packages/broker/test/acknowledgement-deadline.test.ts:3:import { escalateWedgedHost, pendingAckRegisteredForTest, spawnPtyHost } from "../src/pty-host-supervisor";
(lines omitted)
HEAD:packages/broker/test/pty-host-supervisor.test.ts:13:import { closeStdinCallCountForTest, escalateWedgedHost, escalationPhaseForTest, pendingAckRegisteredForTest, spawnPtyHost, subscriberCountForTest, terminateSendCountForTest, waiterCountForTest } from "../src/pty-host-supervisor";
(lines omitted)
HEAD:packages/supervisor/src/build.ts:38:} from "../../broker/src/pty-host-supervisor";
HEAD:packages/supervisor/src/index.ts:12:export { BUILD_STEPS, runTransactionalBuild, runLiveTransactionalBuild, rollbackBuild } from "./build";
HEAD:packages/supervisor/src/index.ts:30:} from "./build";
HEAD:packages/supervisor/test/build-rollback.test.ts:18:import * as buildModule from "../src/build";
(lines omitted)
HEAD:packages/supervisor/test/build-rollback.test.ts:33:} from "../src/build";
HEAD:packages/supervisor/test/build-rollback.test.ts:34:import * as supervisorIndex from "../src/index";
(lines omitted)
HEAD:packages/supervisor/test/build.test.ts:4:import * as build from "../src/build";
HEAD:packages/supervisor/test/build.test.ts:5:import type { BuildInput, BuildResult } from "../src/build";
HEAD:scripts/phase3b/recorded-frames.tsx:8:import { composeLiveSession } from "../../apps/madbridge/src/tui/live/composition";
(lines omitted)
HEAD:test/phase3a/harness-rollback.test.ts:4:import { BUILD_STEPS } from "../../packages/supervisor/src/build";
(lines omitted)
HEAD:test/phase3a/runtime-harness.ts:16:  type BuildFailureCode, type BuildStep, type PartialBuildState } from "../../packages/supervisor/src/build";
(lines omitted)
HEAD:test/phase3b/child-end.ts:5:import { createStartAttesters, composeLiveSession } from "../../apps/madbridge/src/tui/live/composition";
HEAD:test/phase3b/child-end.ts:6:import { runLiveTransactionalBuild, runPurePreflight } from "../../packages/supervisor/src/index";
HEAD:test/phase3b/dispatch-observation.ts:4:import { pendingAckRegisteredForTest } from "../../packages/broker/src/pty-host-supervisor";
HEAD:test/phase3b/dispatch.test.ts:2:import { closeStdinCallCountForTest } from "../../packages/broker/src/pty-host-supervisor";
(lines omitted)
HEAD:test/phase3b/m4-admission.ts:5:import { composeLiveSession } from "../../apps/madbridge/src/tui/live/composition";
HEAD:test/phase3b/m4-barrier.ts:3:import { composeLiveSession } from "../../apps/madbridge/src/tui/live/composition";
(lines omitted)
HEAD:test/phase3b/m4-runtime.ts:4:import { composeLiveSession, createStartAttesters } from "../../apps/madbridge/src/tui/live/composition";
HEAD:test/phase3b/m4-runtime.ts:5:import { runLiveTransactionalBuild, runPurePreflight } from "../../packages/supervisor/src/index";
HEAD:test/phase3b/malformed-observation.ts:3:import type { BuildResult } from "../../packages/supervisor/src/index";
HEAD:test/phase3b/malformed-observation.ts:5:import { unsafeTestOnlyInjectHostOutput } from "../../packages/broker/src/pty-host-supervisor";
HEAD:test/phase3b/offline.ts:5:import { rollbackBuild, type BuildResult, type LaunchPlan } from "../../packages/supervisor/src/index";
HEAD:test/phase3b/pacing-settlement.test.ts:2:import * as supervisor from "../../packages/supervisor/src/index";
(lines omitted)
HEAD:test/phase3b/preflight-input.ts:5:import type { PreflightInput } from "../../packages/supervisor/src/index";
(lines omitted)
HEAD:test/phase3b/scenarios.ts:4:import { composeLiveSession, createStartAttesters } from "../../apps/madbridge/src/tui/live/composition";
HEAD:test/phase3b/scenarios.ts:5:import { runPurePreflight, runLiveTransactionalBuild } from "../../packages/supervisor/src/index";
HEAD:test/phase3b/separation.test.ts:5:import { runTransactionalBuild } from "../../packages/supervisor/src/index";
(lines omitted)
HEAD:test/phase3b/transport.ts:5:import { createStartAttesters } from "../../apps/madbridge/src/tui/live/composition";
HEAD:test/phase3b/transport.ts:6:import { runLiveTransactionalBuild, runPurePreflight } from "../../packages/supervisor/src/index";
HEAD:test/phase3b/unbridged.ts:4:import * as build from "../../packages/supervisor/src/build";
(lines omitted)
HEAD:packages/broker/test/in-process-client.test.ts:16:import { createInProcessBrokerClient, unsafeTestOnlyIngestOutputFrame } from "../src/in-process-client";
(lines omitted)
HEAD:test/phase3a/runtime-harness.ts:18:import { SequenceInvariantError, unsafeTestOnlyIngestOutputFrame, unsafeTestOnlyIngestRawOutputFrame,
HEAD:test/phase3a/runtime-harness.ts:19:  unsafeTestOnlyOfferSnapshotSeq } from "../../packages/broker/src/in-process-client";
(lines omitted)
HEAD:test/phase3b/malformed-observation.ts:5:import { unsafeTestOnlyInjectHostOutput } from "../../packages/broker/src/pty-host-supervisor";
(lines omitted)
HEAD:test/phase3b/producer.test.ts:2:import { unsafeTestOnlyIngestRawOutputFrame } from "../../packages/broker/src/in-process-client";
```


```text
HEAD:apps/madbridge/src/tui/live/composition.ts:6:  type PartialBuildState, type PreflightInput } from "../../../../../packages/supervisor/src/index";
HEAD:apps/madbridge/src/tui/live/subscribe.ts:3:import { waitForSnapshotTick } from "../../../../../packages/supervisor/src/index";
HEAD:packages/adapter-madv-surface/test/exit-causes.test.ts:7:import { runLiveTransactionalBuild, runPurePreflight } from "../../supervisor/src/index";
HEAD:packages/supervisor/src/index.ts:12:export { BUILD_STEPS, runTransactionalBuild, runLiveTransactionalBuild, rollbackBuild } from "./build";
HEAD:packages/supervisor/src/index.ts:30:} from "./build";
HEAD:packages/supervisor/test/build-rollback.test.ts:18:import * as buildModule from "../src/build";
HEAD:packages/supervisor/test/build-rollback.test.ts:33:} from "../src/build";
HEAD:packages/supervisor/test/build-rollback.test.ts:34:import * as supervisorIndex from "../src/index";
HEAD:packages/supervisor/test/build.test.ts:4:import * as build from "../src/build";
HEAD:packages/supervisor/test/build.test.ts:5:import type { BuildInput, BuildResult } from "../src/build";
HEAD:packages/supervisor/test/live-port.test.ts:2:import { runLiveTransactionalBuild, type LiveReattestationInput } from "../src/index";
HEAD:packages/supervisor/test/snapshot-timer.test.ts:3:import { waitForSnapshotTick } from "../src/index";
HEAD:scripts/phase3b/recorded-frames.tsx:8:import { composeLiveSession } from "../../apps/madbridge/src/tui/live/composition";
HEAD:test/phase3a/harness-rollback.test.ts:4:import { BUILD_STEPS } from "../../packages/supervisor/src/build";
HEAD:test/phase3a/runtime-harness.ts:16:  type BuildFailureCode, type BuildStep, type PartialBuildState } from "../../packages/supervisor/src/build";
HEAD:test/phase3b/child-end.ts:5:import { createStartAttesters, composeLiveSession } from "../../apps/madbridge/src/tui/live/composition";
HEAD:test/phase3b/child-end.ts:6:import { runLiveTransactionalBuild, runPurePreflight } from "../../packages/supervisor/src/index";
HEAD:test/phase3b/m4-admission.ts:5:import { composeLiveSession } from "../../apps/madbridge/src/tui/live/composition";
HEAD:test/phase3b/m4-barrier.ts:3:import { composeLiveSession } from "../../apps/madbridge/src/tui/live/composition";
HEAD:test/phase3b/m4-runtime.ts:4:import { composeLiveSession, createStartAttesters } from "../../apps/madbridge/src/tui/live/composition";
HEAD:test/phase3b/m4-runtime.ts:5:import { runLiveTransactionalBuild, runPurePreflight } from "../../packages/supervisor/src/index";
HEAD:test/phase3b/malformed-observation.ts:3:import type { BuildResult } from "../../packages/supervisor/src/index";
HEAD:test/phase3b/offline.ts:5:import { rollbackBuild, type BuildResult, type LaunchPlan } from "../../packages/supervisor/src/index";
HEAD:test/phase3b/pacing-settlement.test.ts:2:import * as supervisor from "../../packages/supervisor/src/index";
HEAD:test/phase3b/preflight-input.ts:5:import type { PreflightInput } from "../../packages/supervisor/src/index";
HEAD:test/phase3b/scenarios.ts:4:import { composeLiveSession, createStartAttesters } from "../../apps/madbridge/src/tui/live/composition";
HEAD:test/phase3b/scenarios.ts:5:import { runPurePreflight, runLiveTransactionalBuild } from "../../packages/supervisor/src/index";
HEAD:test/phase3b/separation.test.ts:5:import { runTransactionalBuild } from "../../packages/supervisor/src/index";
HEAD:test/phase3b/transport.ts:5:import { createStartAttesters } from "../../apps/madbridge/src/tui/live/composition";
HEAD:test/phase3b/transport.ts:6:import { runLiveTransactionalBuild, runPurePreflight } from "../../packages/supervisor/src/index";
HEAD:test/phase3b/unbridged.ts:4:import * as build from "../../packages/supervisor/src/build";
```

## Opening command receipts

Each entry gives its command or location, first uptime, UTC start and end when applicable, exit status and full log digest. Log 075 used a type-definition path absent from this install. Logs 076 and 087 located and read it. Log 086 used a glob with no match. Log 087 corrected it. These were inspection commands.

- 001-governed-version.log · /Users/michaeldaley/builds/codex-governed-0.167.0/node_modules/.bin/codex --version · 6:39  2 users, load averages: 1.32 1.88 2.02 · — · Exit status: 0 · 3a814287e634307eb12f3eef8454ce0597d87ffd6729555424b12e8b39cfa2b6
- 002-pwd.log · pwd · 6:39  2 users, load averages: 1.29 1.86 2.02 · — · Exit status: 0 · 7d5cb9b69e6fcabea4b0524392f40f55f027de6ba39efdbb811492f812662428
- 003-branch.log · git -C tui branch --show-current · 6:39  2 users, load averages: 1.29 1.86 2.02 · — · Exit status: 0 · 2e4944ca9f5ba334729523e8a2240414fb2bbcbd03bc9b582de6ce5624a23c1a
- 004-head.log · git -C tui rev-parse HEAD · 6:39  2 users, load averages: 1.29 1.86 2.02 · — · Exit status: 0 · 52e07a423ae3cd6a41e061972c34e7fc5af6d4420d3f67d7d2b076b5336fd667
- 005-git-name.log · git -C tui config user.name · 6:39  2 users, load averages: 1.29 1.86 2.02 · — · Exit status: 0 · 27e99416042e660f60602b1f2f3c888b180b77cc7a1372d7d39c7dcb95e9025a
- 006-git-email.log · git -C tui config user.email · 6:39  2 users, load averages: 1.29 1.86 2.02 · — · Exit status: 0 · 3b3d86241de522c77c0c4cf6528a726de6a13259a292ffe363edcdf34d27d337
- 007-runtime.log · Full command at the head of this log · 6:40  up 9 days, 22:08, 2 users, load averages: 1.60 1.83 1.99 · Tue Dec  1 11:40:43 UTC 2026 to Tue Dec  1 11:40:43 UTC 2026 · Exit status: 0 · 5dca3771fb817dafb02a6cc8c13b09e376870fac0bb63740da006d0ba4fe2c6a
- 008-origin.log · git -C tui rev-parse origin/main origin/main^1 origin/main^2 · 6:41  2 users, load averages: 2.04 1.92 2.02 · — · Exit status: 0 · a94d76f10d73819903608a32a3571575693880abdf927903be0cfad96ebe0474
- 009-base-diff.log · git -C tui diff --name-only cc5452c637f212931b3c369e738069fab73f13d5 origin/main · 6:41  2 users, load averages: 2.04 1.92 2.02 · — · Exit status: 0 · f201af98b8006baa9c95fcda3975dd27cd203f5d9e4e30f9d1c91a5ebcb83d6c
- 010-status.log · git -C tui status --porcelain --untracked-files=all · 6:41  2 users, load averages: 2.04 1.92 2.02 · — · Exit status: 0 · bef74a7cef96bdb9def3741f14c9f06a0f2b0ec8dd1b97a0c73cfa5f1c146bc5
- 011-stash.log · git -C tui stash list · 6:41  2 users, load averages: 2.04 1.92 2.02 · — · Exit status: 0 · 79717e98f8fb519fb89cab586c380e63d500b7588e2baf598a7e72470b4cb219
- 012-remotes.log · git -C tui branch -r · 6:41  2 users, load averages: 2.04 1.92 2.02 · — · Exit status: 0 · 8f464691ff02df6aaaaa96dc7c5819d7df92cf16e2ac46d900d22e4ffe7b0fa4
- 013-inventory.log · Full command at the head of this log · 6:41  2 users, load averages: 2.04 1.92 2.02 · — · Exit status: 0 · b4e08009cbe24fb779686d76467d260a1d5708e7ff911407cfa2eb44b7e3f645
- 014-prompt.log · (cd prompt && shasum -a 256 -c SHA256.txt && cat SHA256.txt) · 6:41  2 users, load averages: 2.04 1.92 2.02 · — · Exit status: 0 · 2793e41cb952c59c51d990c25e1fe930fa058884e7791dc7467a926e699469e1
- 015-host.log · uname -sm · 6:41  2 users, load averages: 2.04 1.92 2.02 · — · Exit status: 0 · 706c7dd5d5eda71be0cb05d0ffb6d8f120327e0b7fe8e0f0ae3768c1a7f6df72
- 016-commission.log · git -C tui show HEAD:docs/decisions/DEC-20261201-01-m4-records-and-h3.md · 6:41  2 users, load averages: 2.26 1.97 2.04 · — · Exit status: 0 · 53a1027930db10a5145d77a9fea42e06f17c7985dc661c4395c55a5d4078f54b
- 017-authority-manifest.log · Full command at the head of this log · 6:41  2 users, load averages: 2.06 1.94 2.03 · — · Exit status: 0 · 49a3399e09ed76b3dc9f0f643d88e35da43ac4dee2f665b61bc3c4613c58fd05
- 018-authority.log · git -C tui show HEAD:docs/decisions/DEC-20261201-01-m4-records-and-h3.md; verify SHA-256 80b79a44aaf9932b9d412e0ea1a6610fb00ea61a7943a5532c5eacc9331c66b4 · 6:41  2 users, load averages: 2.03 1.94 2.02 · — · Exit status: 0 · 08ddd7c27f675341313d8c8b1ff00a6631b564b8b889fc134bf0b9fece66b8e1
- 019-authority.log · git -C tui show HEAD:docs/decisions/DEC-20261129-01-m3-records-and-m4.md; verify SHA-256 c5da9b23faed303ae523e7d8e5ddd9132476c9d2488f359bc6a33247fa68f8c4 · 6:41  2 users, load averages: 2.03 1.94 2.02 · — · Exit status: 0 · e176373132b329f9dc7ebf2af0d60526c5b2f1e79472249a5eb48e6af4f5908e
- 020-authority.log · git -C tui show HEAD:docs/verification/phase-3b-m4-build-log.md; verify SHA-256 c50bc6ae33f36a86b0dfefb0942a815a3befc29466414df3cd57c6710b73af24 · 6:41  2 users, load averages: 2.03 1.94 2.02 · — · Exit status: 0 · 645e7970eda9df47c98bd69cd4c77603a1914fd61a4ee4f785378bbf8b37fb6e
- 021-authority.log · git -C tui show HEAD:docs/verification/phase-3b-m4-evidence.md; verify SHA-256 ddfb4426ab3e99ed68e1fa59f8e25df54c6d94138fcd79e33c430fefe241249f · 6:41  2 users, load averages: 2.03 1.94 2.02 · — · Exit status: 0 · 39c7b5fef6c19074d8e450b3051adb59d1d3c8e4d4a21b142f7521790f377015
- 022-authority.log · git -C tui show HEAD:docs/decisions/DEC-20261127-01-m2-records-and-m3.md; verify SHA-256 78e2bed03efd2e466a224f4186971d06c51e7fb85e0b22f0db0e639cd99a4d97 · 6:41  2 users, load averages: 2.03 1.94 2.02 · — · Exit status: 0 · 9a26a19aab7a47b80700f95b13e74307d22227d30749e1381b3af905334bae4e
- 023-authority.log · git -C tui show HEAD:docs/decisions/DEC-20261125-01-m1-records-and-m2.md; verify SHA-256 3a6259589ad33fd82f207560ca81b138516b4ce967e38523ec592b35c4cce3ac · 6:41  2 users, load averages: 2.03 1.94 2.02 · — · Exit status: 0 · a3b771f6d3187e309701e333de962d509dd6596f18c31c738492642da61aefdd
- 024-authority.log · Full command at the head of this log · 6:41  2 users, load averages: 2.03 1.94 2.02 · — · Exit status: 0 · 252058693da87ae7ecdbf334b20df9671b652b0951a35e18f4ecfab7dd3d9fc9
- 025-authority.log · Full command at the head of this log · 6:41  2 users, load averages: 2.03 1.94 2.02 · — · Exit status: 0 · dd1eadeec2a0ffe8bb1cc80e6f6d2beef5f982fbce81e660d77443956086d167
- 026-authority.log · git -C tui show HEAD:docs/decisions/DEC-20261123-01-addendum-3-first-verdict.md; verify SHA-256 b7ff8171407289c4b4db9be9c76dfa049fdd8b0fe4f80076613f9aa6b48e43f7 · 6:41  2 users, load averages: 2.03 1.94 2.02 · — · Exit status: 0 · d34d9189b1d75de64832eecd538ef7c2ff7e776dcf045a2570bf72ea5cee76d3
- 027-authority.log · Full command at the head of this log · 6:41  2 users, load averages: 2.03 1.94 2.02 · — · Exit status: 0 · e3b670047ed654a0126f5cd99a69fcd1831c19f7aa679950bd48185d8c417d37
- 028-authority.log · git -C tui show HEAD:docs/decisions/DEC-20261108-04-addendum-1-corrections.md; verify SHA-256 90e2f541fd0a232390ca0554067a2de8b37f15c933016eafe40ebde2cd2eff17 · 6:41  2 users, load averages: 2.03 1.94 2.02 · — · Exit status: 0 · 21d670dc5796c38ea91a14f4db7d6a9330d06918169b3ed0bac68b38631eb52c
- 029-authority.log · git -C tui show HEAD:docs/decisions/DEC-20261108-01-phase-3b-approval.md; verify SHA-256 319ba65b340696d66a655e21f648fed742a9c38bcbb1d876776abc27a27a9738 · 6:41  2 users, load averages: 2.03 1.94 2.02 · — · Exit status: 0 · 87159ad4269bcaef10a6b046d26b3d0cfdc8b76967b419e64cfc32608c324c1d
- 030-authority.log · git -C tui show HEAD:docs/decisions/DEC-20261024-01-separation-pin-rule.md; verify SHA-256 fa0d114dbe3a37db38a7538e9a5c33da42755a47250d7ae4069233043c6ac85e · 6:41  2 users, load averages: 2.03 1.94 2.02 · — · Exit status: 0 · 3c053c3c6c64340b1fffc0b34b2b94eed8208f99f11f1af712039ca57228ee55
- 031-authority.log · git -C tui show HEAD:docs/decisions/DEC-20261016-02-task46-correction.md; verify SHA-256 863f0b7bff5e7cc662bfc43084120d6fff39af07daa3117521bc85f887b8d3c9 · 6:41  2 users, load averages: 2.03 1.94 2.02 · — · Exit status: 0 · 51db8ef00322b550107b68cea2d82184a5178ae47aa76d7e7aa00734e539a9ff
- 032-authority.log · git -C tui show HEAD:docs/decisions/DEC-20261112-02-model-record.md; verify SHA-256 3151cb9e178e918f0c07f5a4eb9931fa9d529debedf0ad4d91f5999844883da7 · 6:41  2 users, load averages: 2.03 1.94 2.02 · — · Exit status: 0 · 46b1cbc63a0babbd3d1fe510544a3a0c795c987c8334939b1af694a92c8a675e
- 033-authority.log · Full command at the head of this log · 6:41  2 users, load averages: 2.03 1.94 2.02 · — · Exit status: 0 · b0e0f71242c6c4a87977d2f76473126e0451649d53b3d9c2cdaf3c9cc869d294
- 034-authority.log · git -C tui show HEAD:docs/decisions/DEC-20261108-03-addendum-2-codex-harness.md; verify SHA-256 e04b54065b0f0bb465b2d14e14a39f3b31f9cb34a874f6f8210a7d7e74a8c1c1 · 6:41  2 users, load averages: 2.03 1.94 2.02 · — · Exit status: 0 · 876a7e77f8355fe9ce7744a1cba1bee40db030014d6d5b10e53601b515375d86
- 035-authority.log · git -C tui show HEAD:docs/decisions/DEC-20261108-03-addendum-3-image-tool.md; verify SHA-256 f2a0ef1063379902935760d9517b68d532cabf6e24699cdebb789681f78ce15e · 6:41  2 users, load averages: 2.03 1.94 2.02 · — · Exit status: 0 · 061337f76af8ecf32f00c420d647d98f653253b9eb7f0217969b35b601f3bbf2
- 036-authority.log · git -C tui show HEAD:docs/decisions/DEC-20261108-03-addendum-4-sandbox-halt.md; verify SHA-256 e817470aea6be2c176d4ae75856fd793ef982bd28c9eb793df9c9038a5c1dfbc · 6:41  2 users, load averages: 2.03 1.94 2.02 · — · Exit status: 0 · daabe7f72480f4b334a6052a41553a2cc3c38b1a1e21814c8c4590e173879dd7
- 037-authority.log · git -C tui show HEAD:docs/decisions/DEC-20261108-03-addendum-5-own-work.md; verify SHA-256 e86e94a62c7067e4656114afe1713c1478814ffe446d1ffcc8b788accfc3ff3d · 6:41  2 users, load averages: 2.03 1.94 2.02 · — · Exit status: 0 · 1b53ff18120707cdb6d2f06514742b59f48f97ab2590cbfd8eeb29a585eefd8f
- 038-authority.log · git -C tui show HEAD:docs/decisions/DEC-20261108-03-addendum-6-names-in-text.md; verify SHA-256 24cef0ed5c968aa80ada586e473526d0f4f0b1de1331eba1d5a35051b1254ac9 · 6:41  2 users, load averages: 2.03 1.94 2.02 · — · Exit status: 0 · 20b7491c3861d57b6479568a71c011c5013a0e923516c56945a2316554d0143f
- 039-authority.log · Full command at the head of this log · 6:41  2 users, load averages: 2.03 1.94 2.02 · — · Exit status: 0 · 710abea4d6e76186fab98327507908364919f6fa7c9f551f67520df5b2a33396
- 040-authority.log · Full command at the head of this log · 6:41  2 users, load averages: 2.03 1.94 2.02 · — · Exit status: 0 · ee8e6e76f2f5825a24aa616c61b7920787bdb4ff746813a04bad1f67581e720b
- 041-authority.log · git -C tui show HEAD:docs/decisions/DEC-20261108-03-addendum-9-first-verdict.md; verify SHA-256 2381ba7b2b3778d4548b64120fe8198e3076e3c25fe28ce64965bf1c8fb902a0 · 6:41  2 users, load averages: 2.03 1.94 2.02 · — · Exit status: 0 · 27f55e019bd4cfdbd51b4b61fd756c81d297a404f6c97ddd8867a24f4f63f492
- 042-authority.log · git -C tui show HEAD:docs/decisions/DEC-20261108-03-phase-3b-h1.md; verify SHA-256 10cdc674ce746568c963aa2c5c34c95a69d9960ea469438b044bfb5fe4b9e9de · 6:41  2 users, load averages: 2.03 1.94 2.02 · — · Exit status: 0 · 16b75d9db17aa9b39e0b2ef2c5b502eb86a7f99407c31f51dd322fb0752c2d81
- 043-authority.log · git -C tui show HEAD:docs/decisions/DEC-20261112-01-h1-records-and-merge.md; verify SHA-256 bc32595bc609e22fdff2712b3fb6e4744840e5f1330a38d3955ce684ea7bea49 · 6:41  2 users, load averages: 2.03 1.94 2.02 · — · Exit status: 0 · 22d666408fcbd27d78012308e2949cf0ff8311e0ce57b9b5e5af8e7db216fe85
- 044-authority.log · git -C tui show HEAD:docs/decisions/DEC-20261112-03-addendum-2-gate-repeat.md; verify SHA-256 829248f1e2557ddbcfd33d6456f7056bfce73a008791cb88caa9660a5d979d29 · 6:41  2 users, load averages: 2.03 1.94 2.02 · — · Exit status: 0 · a91d4196ab9c037972e5d7693b9fb6b5ad5077d4d474f8e9c0c2715679bf501b
- 045-authority.log · git -C tui show HEAD:docs/decisions/DEC-20261113-01-h2-records-and-merge.md; verify SHA-256 41e27eafc24a2eef238c080d1374b90fbe22d609f4ef5cbb66e07cccb5b347a5 · 6:41  2 users, load averages: 2.03 1.94 2.02 · — · Exit status: 0 · 2d65699ba0e9a1a67e4ad56977a5ff6b2d39577d8d5d15cc619023b771642c21
- 046-authority.log · git -C tui show HEAD:docs/decisions/DEC-20261102-02-hardening-builds.md; verify SHA-256 04342fa77200737b676e51c6523b9813665b3303150309025be40178d9699550 · 6:41  2 users, load averages: 2.03 1.94 2.02 · — · Exit status: 0 · e5dace262fb6b4b69ac84895ffaf109f5664398b1a7691dfc45263b0097de7a0
- 047-authority.log · git -C tui show HEAD:docs/decisions/DEC-20261028-01-m22-checkpoint-closure.md; verify SHA-256 6f8f705fb9ea998a4029a240560c40cafb57ebe569494c53fee52d0d82db7c04 · 6:41  2 users, load averages: 2.03 1.94 2.02 · — · Exit status: 0 · c92f3a498e235e37e1a774f02876060b81bc15f48963b81fe9c2aa89458e5aef
- 048-authority.log · git -C tui show HEAD:docs/decisions/DEC-20261023-01-standing-build-rules.md; verify SHA-256 bafa95f9835c0d14d633ec882234b247ac3ff6841452a28d20332520f41a7ac5 · 6:41  2 users, load averages: 2.03 1.94 2.02 · — · Exit status: 0 · 1f7fd1f0df7791b2b6130216ecd82de62d6a00bd94fd6de177684631404613b6
- 049-authority.log · git -C tui show HEAD:docs/decisions/DEC-20261013-03-tests-4-6-ruling.md; verify SHA-256 249e80e8e76c2168495353128569b63eff7a7d1bd321fc26156b749a4a8a9cf7 · 6:41  2 users, load averages: 2.03 1.94 2.02 · — · Exit status: 0 · cfc1c33aa7a9668c0e43d90d0b79d94116a67a4fe6d976cd74b8f0045a068751
- 050-authority.log · git -C tui show HEAD:docs/decisions/DEC-20261104-02-hardening-f-and-task58.md; verify SHA-256 011fb63332bd6c85bec4f9a9ec8a52e6805230dda690519a7406afcd371528c5 · 6:41  2 users, load averages: 2.03 1.94 2.02 · — · Exit status: 0 · a0eff26423da6356f9fd9e415f7f00eaa67d6ce2b10b26fa83bcbf0f09a5b847
- 051-authority.log · git -C tui show HEAD:docs/decisions/DEC-20261114-01-madv-surface-release.md; verify SHA-256 6bffc2c18927b90f4b5042f312947e5d39853ca53404a58a51b4602eb45652b8 · 6:41  2 users, load averages: 2.03 1.94 2.02 · — · Exit status: 0 · d8c6cf4557761417a3dcf159ff5e2499430f7cfb06c7f5177f854eccf7f89aeb
- 052-authority.log · git -C tui show HEAD:docs/decisions/DEC-20261115-02-phase-3b-m0.md; verify SHA-256 5d8bd4a446d8b3120bddbc34dc11a5fdf83e3a07d9efcd04fbd7b8efdad8d22b · 6:41  2 users, load averages: 2.03 1.94 2.02 · — · Exit status: 0 · c79f1d408791d094710b01fcb06bf15ef0ae370711726fdf7522669ac39ed2c4
- 053-authority.log · Full command at the head of this log · 6:41  2 users, load averages: 2.03 1.94 2.02 · — · Exit status: 0 · 1618f1cb37260cb01ea86c12885abe714e92e832339afb3e3ac549f3d5697be9
- 054-authority.log · Full command at the head of this log · 6:41  2 users, load averages: 2.03 1.94 2.02 · — · Exit status: 0 · 0e0716f8fa19030ce0d91c5e2df29d113620c886781e8bcd43137eb7734595c7
- 055-authority.log · Full command at the head of this log · 6:41  2 users, load averages: 2.03 1.94 2.02 · — · Exit status: 0 · 6505f19beb1dbc5dba84eb5754af004507976ef374c01480856db0770863352f
- 056-authority.log · Full command at the head of this log · 6:41  2 users, load averages: 2.03 1.94 2.02 · — · Exit status: 0 · 0ce0ade3c36e7218db8757fd31a9583b83312ed49abe91a2de490a3e756aee48
- 057-authority.log · git -C tui show HEAD:AGENTS.md; verify SHA-256 0879ede2d3b07e137d1f3d5f75c131285277b44e61f1305d3d0d59da64f1dbca · 6:41  2 users, load averages: 2.03 1.94 2.02 · — · Exit status: 0 · 09e2c9ffc0e318fdec2adebd10117335b7cf85151fdaa9d6e133f5f347c45300
- 058-authority-clauses.log · Full command at the head of this log · 6:41  2 users, load averages: 2.61 2.07 2.07 · — · Exit status: 0 · 581b51c280b98b53a25b9734209442789493ae4c1036083dfa66554f6cf2d56f
- 059-preflight-pins.log · Full command at the head of this log · 6:41  2 users, load averages: 2.61 2.07 2.07 · — · Exit status: 0 · 6827b1390816c12d90b1e21aa1fa71fa70a61a863d7f28c88a11803ce08a7a09
- 060-base-imports.log · Full command at the head of this log · 6:41  2 users, load averages: 2.61 2.07 2.07 · — · Exit status: 0 · 28549a5738b25003ca37a21ab51ed9393eba9faeb5fe894fa14990d8f8e279d0
- 061-cited-source.log · Full command at the head of this log · 6:42  2 users, load averages: 2.18 2.02 2.05 · — · Exit status: 0 · 296e2a614ca72d746ebeec70f7314500211dd299bde93dda523847e6e2ffe871
- 062-preflight-review.log · Full command at the head of this log · 6:42  2 users, load averages: 2.05 2.00 2.04 · — · Exit status: 0 · 6290bc8f364d2426aa917949abc3c1d2457b9b232c73a7b335b5ab77603ccda0
- 063-baseline-install.log · Full command at the head of this log · 6:44  up 9 days, 22:11, 2 users, load averages: 2.92 2.31 2.15 · Tue Dec  1 11:44:23 UTC 2026 to Tue Dec  1 11:44:23 UTC 2026 · Exit status: 0 · 737a4a9059bd787fbe5cbed157131d1bab2d31c8e5a1edac951731011a67cdf8
- 064-after-install.log · shasum -a 256 tui/bun.lock git -C tui diff --summary git -C tui status --porcelain --untracked-files=all · 6:44  2 users, load averages: 2.93 2.33 2.16 · — · Exit status: 0 · 5e96ce50686c9969440d7a98eb1d5407023dac3e73ceb46dbf5780e4175a64cb
- 065-restore-install-mode.log · git -C tui checkout -- packages/founder-act/src/main.ts && git -C tui status --porcelain --untracked-files=all · 6:44  2 users, load averages: 2.94 2.34 2.17 · — · Exit status: 0 · 1e84906ea4673640cde20c14d09985c4a70d5d9bb4a954c8afce65e45196f0a3
- 066-baseline-types.log · Full command at the head of this log · 6:45  up 9 days, 22:12, 2 users, load averages: 2.95 2.38 2.19 · Tue Dec  1 11:45:00 UTC 2026 to Tue Dec  1 11:45:04 UTC 2026 · Exit status: 0 · 045873250845579700a6d6d596ac63dd2aac692d2c0316a33dcfd8a115be6d6a
- 067-baseline-runtime.log · Full command at the head of this log · 6:45  up 9 days, 22:13, 2 users, load averages: 2.91 2.41 2.20 · Tue Dec  1 11:45:28 UTC 2026 to Tue Dec  1 11:45:28 UTC 2026 · Exit status: 0 · 0bb3bef01c19b882cecb66a8f1ba99f3d3270bcc77d6d87256662c65d6900989
- 068-baseline-wait.log · Full command at the head of this log · 6:45  up 9 days, 22:13, 2 users, load averages: 2.91 2.41 2.20 · — · Exit status: 0 · 93518e456de2e4d95f9aa2dc9926d4bfe113249ea481303dab4d2524666b0212
- 070-baseline-suite.log · Full command at the head of this log · 6:48  up 9 days, 22:16, 2 users, load averages: 1.86 2.28 2.20 · Tue Dec  1 11:48:58 UTC 2026 to Tue Dec  1 11:54:54 UTC 2026 · Exit status: 0 · b4014b4e413a3405c6cd0240073f3d54fa8cb77c60c75f3b7c522451b27c5183
- 071-runtime-design.log · Full command at the head of this log · 6:45  2 users, load averages: 3.01 2.45 2.22 · — · Exit status: 0 · ea34ef055eb9cf01fe596bef66c8fd641f39fd92eb019993248877fbfd2cffbe
- 072-close-design.log · Full command at the head of this log · 6:45  2 users, load averages: 2.84 2.44 2.22 · — · Exit status: 0 · 07d9e0abd859d54db3a859815e23d7f35c44beb23036ca1529ced893b4bdcc17
- 073-client-design.log · Full command at the head of this log · 6:46  2 users, load averages: 2.96 2.50 2.25 · — · Exit status: 0 · 38337e14ce2a6637877052a2a0193e31b570442561410c11f8979daada3058fb
- 074-design-inputs.log · Full command at the head of this log · 6:46  2 users, load averages: 2.99 2.53 2.26 · — · Exit status: 0 · 104db5aaef61068896adcda3bb65d06c23fc42d2a61ca894cc99a80dfc143177
- 075-design-details.log · Full command at the head of this log · 6:47  2 users, load averages: 3.13 2.60 2.30 · — · Exit status: 2 · 2fe9880c11f3bf56ed72446da1a46cb2e526304542284c506c656bfc3099b298
- 076-import-review.log · Full command at the head of this log · 6:47  2 users, load averages: 2.88 2.57 2.29 · — · Exit status: 0 · 8bf8327d1e23424d6726896deff8476b81d792e9b55de1f3e18693a58576b55b
- 077-private-work.log · mktemp -d /private/tmp/h3-builder.XXXXXXXX · 6:48  2 users, load averages: 2.01 2.39 2.23 · — · Exit status: 0 · 8d5ab737061cf65bcb51b354f6f141b62d26e40c4d303c6057e646048a02316a
- 078-log-helper.log · Full command at the head of this log · 6:48  2 users, load averages: 1.86 2.34 2.22 · — · Exit status: 0 · d0a34fc874ccd2703e1c1afcc662ed960cfa323506b365aa70dd8d6f0121ade1
- 079-fixture-and-attribution.log · h3_design_read · 6:48  2 users, load averages: 1.84 2.30 2.21 · — · Exit status: 0 · 67fdf9285bd40dc361aa0e7f4ee032927a16a58ad69be6450397760357c57462
- 080-host-lifecycle.log · h3_host_lifecycle · 6:49  2 users, load averages: 1.71 2.25 2.19 · — · Exit status: 0 · 9877d60043d36d15912cf9d3a6f71a7cbe0624d927c0a087a3aa80badce70b50
- 081-outer-bound.log · h3_deadlines · 6:49  2 users, load averages: 3.44 2.62 2.33 · — · Exit status: 0 · 716e0c12684fe83904b11eea529f0bda1acb73b6d396c5c767444564c82cdb16
- 082-probe-scope.log · h3_process_scope · 6:49  2 users, load averages: 3.30 2.61 2.33 · — · Exit status: 0 · b15fd30812c776f1b0044ad1840f4f658dd5cb43f60cb3365867c386aa64143a
- 083-listing-tool.log · h3_list_tool · 6:50  2 users, load averages: 3.13 2.62 2.34 · — · Exit status: 0 · 7dbd127ba49f28564c806d490457a6df58a283f0779b3b62594cbdd771db2238
- 084-commit-helpers.log · h3_commit_helpers · 6:50  2 users, load averages: 3.56 2.77 2.40 · — · Exit status: 0 · c6055c03c4eabed5a1a60209fee7f9c98f82f1796c3d4ab4332efa3af11bd812
- 085-status-and-signatures.log · h3_inventory_check · 6:51  2 users, load averages: 3.04 2.75 2.42 · — · Exit status: 0 · c562fab1a2ad7abca5893e57d237070e3ffb44b825b38fbc24760d28e9d83ad6
- 086-host-send.log · h3_transport_read · 6:52  2 users, load averages: 2.71 2.70 2.40 · — · Exit status: 1 · 12b669debfcbd84d88547a30cb5056ed0fcb7b620fc046875fcfad7248175625
- 087-design-search-correction.log · h3_correct_design_search · 6:52  2 users, load averages: 3.06 2.78 2.43 · — · Exit status: 0 · 3644e21da49484392a740cb6d9bae6c12e596e90890c503d6633261293efd1fa
- 088-record-helpers.log · h3_doc_helpers · 6:53  2 users, load averages: 2.38 2.61 2.39 · — · Exit status: 0 · d1508e00134cdbbd63ec307496ca639a5d193bc2cc52c80c607920b63246b05e
- 089-base-list.log · python3 /private/tmp/h3-builder.gQ5RzhNk/test-list.py logs/070-baseline-suite.log · 6:55  2 users, load averages: 2.21 2.45 2.35 · — · Exit status: 0 · 35de982b18ef60533032ba53e838cd40be5501298427c2672283e3b3bfddb68b
- 090-baseline-clean.log · git -C tui status --porcelain --untracked-files=all · 6:55  2 users, load averages: 2.21 2.45 2.35 · — · Exit status: 0 · fc1419f981eafd06661116f07a0892e4f3736502864ad39c99be2427d3b300eb

## Closing record

R1 exports terminateLiveGovernedProcesses from build.ts and selects it only for live builds without a supplied terminator. The concurrent host drains use launched facts and build child records. The host, child and negative group IDs must all be absent at signal 0. The fact streams must have settled before success. Real PTY hosts drove the private transport stand-ins. The rejection handle reported the PID and group of its own detached process. The compiler, the complete pinned separation file and a further 21 existing close-related tests passed.

R2 exports closeActive from composition.ts. A shared AbortController cancels scheduler.wait on settlement of the concurrent fact drains. Nested finally blocks release all adapters, the client and ledger even on rejection. Both failure exits report their original component. In log 129 the immediate-drain child test completed in 70.91 ms. Removing the abort in break 1e kept it alive through the 5,000 ms bound. The timer-name scans do not detect this timer. Ruling 2’s isolated child registers its stand-in before loading composition. runPurePreflight supplies success, runLiveTransactionalBuild supplies the two synthetic states, and rollbackBuild throws if called. The test checks both components and all releases.

R3 adds the pty_terminate switch case after legality in bindClient. The new offline observations use the live founder and execution clients and an in-process founder client. They wrap and forward host sends and compare the entire ledger around requests. The mutable-kind test now expects the fixed refusal and original command ID.

R4 adds three tests to the governance pane’s application test directory. Two render the pane at connected false and null. One records a confirmed close through the existing paneClient fixture and checks its fixed reason. No production change belongs to R4.

R5 extends findModuleSpecifierImporters to literal lazy imports and moduleReach to runtime bindings that convey the built-in module loader, including aliases and re-exports. runtimeModuleSet already aggregates their dynamic findings. Its existing function body and every merge-gate assertion and name are preserved. All 55 architecture tests passed, including the other two importer callers.

R6 changes only capabilityRecordFilename in production. It captures host once, detects Linux by field presence, captures and validates the five string values, and hashes the three original identity fields. Tests cover the hidden surplus key, mixed observations, whole binary hash, invalid filename values, individual read counts and unchanged valid names. The private store is under the fixture’s own home-child directory.

R7’s standalone script goes through composeLiveSession and the real founder client. Its isolated process forwards Ledger.append and uses the snapshot IDs the build copied from the launched facts. The test observer independently uses the build’s own ledger instance. Rejection evidence uses two runs so the interruption’s final session_closing and the founder’s NO RESULT are both visible. This refines the opening’s planned evidence routing. Both rejection handles report only IDs of their own spawned children. The packet states every omitted field beside its excerpt.

### Test coverage

| B27 item | File | Test |
| --- | --- | --- |
| 6 | apps/madbridge/test/h3-governance.test.tsx | A confirmed close sends the fixed operator reason |
| 6 | apps/madbridge/test/h3-governance.test.tsx | A disconnected governance pane displays its control word |
| 6 | apps/madbridge/test/h3-governance.test.tsx | An unknown connection displays its governance control word |
| 7 | packages/protocol/test/h3-capability-record.test.ts | Filename construction reads each Linux host value once |
| 7 | packages/protocol/test/h3-capability-record.test.ts | Filename construction reads record.host once |
| 7 | packages/protocol/test/h3-capability-record.test.ts | Linux filenames reject empty and non-string host values |
| 7 | packages/protocol/test/h3-capability-record.test.ts | Linux records reject a non-enumerable macOS host field |
| 7 | packages/protocol/test/h3-capability-record.test.ts | Mixed Linux and macOS observations make a macOS record stale |
| 7 | packages/protocol/test/h3-capability-record.test.ts | Valid macOS and Linux records keep their filenames |
| 7 | packages/storage/test/h3-capability-store.test.ts | Linux selection distinguishes two binary hashes sharing 63 digits |
| 2 | packages/supervisor/test/h3-termination.test.ts | A published incident leaves durable closing on incomplete containment |
| 2 | packages/supervisor/test/h3-termination.test.ts | Founder close leaves durable closing and shows NO RESULT on incomplete containment |
| 2 | packages/supervisor/test/h3-termination.test.ts | Interruption leaves durable closing on incomplete containment |
| 2 | packages/supervisor/test/h3-termination.test.ts | The live terminator rejects a host without a completed fact stream at the outer bound |
| 3 | test/phase3b/h3-close-active.test.ts | A rejected close bounds the fact drain and releases every resource |
| 3 | test/phase3b/h3-close-active.test.ts | A returning close bounds the fact drain and releases every resource |
| 3 | test/phase3b/h3-close-active.test.ts | A settled fact stream immediately cancels the close deadline in a child runtime |
| 3 | test/phase3b/h3-close-active.test.ts | An interrupted closing session bounds the fact drain and releases every resource |
| 4 | test/phase3b/h3-composition-failures.test.ts | Activate and present report their own failures after a rejected close releases resources |
| 1 | test/phase3b/h3-founder-close.test.ts | Founder close records session_closed after both hosts and their children and groups are gone |
| 5 | test/phase3b/h3-pty-terminate.test.ts | PTY termination keeps earlier legality refusals including a closed session |
| 5 | test/phase3b/h3-pty-terminate.test.ts | Three broker clients refuse legal PTY termination without a frame or a state change |

The implementation commit chain, with full parents and subjects, follows. 451-commits.log · SHA-256 55719ba5fea56e5892279e6467ec2f63736099dde551356c8ce480fdbd2736f5

```text
19c35fb4b0d98184f00aba3423e066f78e8b72a9 af3099e187e8f87b9e751eade18f8641fd5ffd3c docs(verification): open the H3 build log with its task detail
47d49a1cfcdd7d4412543b2b0125518b92f0aeaa 19c35fb4b0d98184f00aba3423e066f78e8b72a9 fix(supervisor): await live process containment before session closure
4bd0a0ccea0efaa39f96c111ba6f9e53d61e2382 47d49a1cfcdd7d4412543b2b0125518b92f0aeaa fix(tui): bound host draining and release failed compositions
e7b04c1d338d388e9c24820314a39227f33e4dfa 4bd0a0ccea0efaa39f96c111ba6f9e53d61e2382 fix(broker): refuse unavailable PTY termination after authorization
fcca244bbe330dbc2e9b669fb51ca6291dfef08e e7b04c1d338d388e9c24820314a39227f33e4dfa test(tui): verify disconnected controls and the confirmed close reason
00e60f5bb4554f9b116e80c78fa138bd707247fc fcca244bbe330dbc2e9b669fb51ca6291dfef08e test(architecture): cover runtime loaders and lazy module imports
2f9f2db8683771cc8e1ae6add24f4565a5454f04 00e60f5bb4554f9b116e80c78fa138bd707247fc fix(protocol): validate captured Linux capability filename fields
ff36fe9577744f3639326566a487ea389dd00309 2f9f2db8683771cc8e1ae6add24f4565a5454f04 docs(verification): capture offline H3 close and refusal evidence
f257369bb25dac654892b9bcac8ce26e5f507ca2 ff36fe9577744f3639326566a487ea389dd00309 fix(evidence): require execution identities before probing the close
d81ed2eba02140a012fb7598b1e7a8cf3f223200 f257369bb25dac654892b9bcac8ce26e5f507ca2 fix(test): wait for an interruption already closing the offline build
```

### Paths and changes

426-name-status.log · SHA-256 db26793b5d6d7d57b9ece5b76efba4cc06965a009ddd5f36ef5712e2d12091ec

```text
M	apps/madbridge/src/tui/live/composition.ts
A	apps/madbridge/test/h3-governance.test.tsx
A	docs/verification/phase-3b-h3-build-log.md
A	docs/verification/phase-3b-h3-evidence.md
M	packages/broker/src/in-process-client.ts
M	packages/broker/test/in-process-client.test.ts
M	packages/protocol/src/capability-record.ts
A	packages/protocol/test/h3-capability-record.test.ts
A	packages/storage/test/h3-capability-store.test.ts
M	packages/supervisor/src/build.ts
A	packages/supervisor/test/h3-termination.test.ts
A	scripts/phase3b/h3-evidence.ts
M	test/phase3a/architecture-phase3a.test.ts
M	test/phase3a/harness-separation.test.ts
A	test/phase3b/h3-broker.ts
A	test/phase3b/h3-capability.ts
A	test/phase3b/h3-close-active.test.ts
A	test/phase3b/h3-close-active.ts
A	test/phase3b/h3-close-observation.ts
A	test/phase3b/h3-composition-child.ts
A	test/phase3b/h3-composition-failures.test.ts
A	test/phase3b/h3-drain-child.ts
A	test/phase3b/h3-fixture.ts
A	test/phase3b/h3-founder-close.test.ts
A	test/phase3b/h3-process.ts
A	test/phase3b/h3-pty-observation.ts
A	test/phase3b/h3-pty-terminate.test.ts
A	test/phase3b/h3-rejection.ts
M	test/phase3b/offline.ts
```

The complete implementation diff including each new file and helper function is in 450-implementation-diff.log · SHA-256 0abc4c99b9caa0cbbcbd2ce2543b50ac0ebb66c40e9ae139abbffa7b18c54d53.

### Existing-file diffs and the separation pin

B21 item 6 changes the build pin from f728e1e37b0e9907f21875b2396eb2e1025718295d9bcfed7b61216ba1271854 to 85e963de3099f75deec235b4ea61871505de58602a8d0660c80e20b302356509. The other three pins remained at the opening values. Trailing whitespace is removed from every quoted diff.

432-source-diff.log · SHA-256 cb33dd7a07842c05128815f13a8988a6ecd198b2204aa9af96c3638265b570fb

```text
diff --git a/packages/supervisor/src/build.ts b/packages/supervisor/src/build.ts
index 94a8d5b..590edfe 100644
--- a/packages/supervisor/src/build.ts
+++ b/packages/supervisor/src/build.ts
@@ -559,6 +559,49 @@ export async function runTransactionalBuild(input: BuildInput): Promise<BuildRes
   return executeBuild(publicBuildInput(input), {});
 }

+export async function terminateLiveGovernedProcesses(
+  hosts: readonly BuildHostResource[],
+  children: readonly BuildChildResource[],
+): Promise<void> {
+  const deadline = performance.now() + HOST_DEADLINES_MS.outerBound;
+  await Promise.all(hosts.map(async host => {
+    const child = children.find(resource => resource.executionId === host.executionId);
+    const pids = new Set([host.hostPid]);
+    const groups = new Set<number>();
+    if (child?.childPid != null) pids.add(child.childPid);
+    if (child?.pgid != null) groups.add(child.pgid);
+
+    let ended = false;
+    let bypassed = false;
+    const drain = async () => {
+      for await (const fact of host.handle.facts()) {
+        if (fact.kind !== "launched") continue;
+        pids.add(fact.childPid);
+        groups.add(fact.pgid);
+        if (bypassed) host.handle.killPgid();
+      }
+    };
+    // A failed pump is terminal too. Neither stream outcome proves PID absence.
+    void drain().then(() => { ended = true; }, () => { ended = true; });
+    const pgid = child?.pgid ?? 0;
+    const outcome = await escalateWedgedHost(host.handle, pgid, host.hostPid);
+    bypassed = outcome.state !== "S1";
+    host.handle.closeStdin();
+    if (bypassed) host.handle.killPgid();
+
+    while (performance.now() < deadline) {
+      if (ended && [...pids].every(pid => !rollbackProcessAlive(pid))
+        && [...groups].every(group => !rollbackProcessAlive(-group))) return;
+      await Bun.sleep(Math.min(10, Math.max(1, deadline - performance.now())));
+    }
+    // A delegated ladder that exhausted its completion bound permits bypass.
+    bypassed = true;
+    if (outcome.state === "S1") await escalateWedgedHost(host.handle, pgid, host.hostPid);
+    host.handle.killPgid();
+    throw new Error("live host containment incomplete");
+  }));
+}
+
 export function runLiveTransactionalBuild(input: LiveBuildInput): Promise<BuildResult> {
   return executeBuild(publicBuildInput(input), {}, { signal: input.signal, attesterFor: input.attesterFor });
 }
@@ -697,6 +740,7 @@ async function executeBuild(
     sources,
     terminateGovernedProcesses:
       terminateGovernedProcesses ??
+      (live ? () => terminateLiveGovernedProcesses(hosts, children) : undefined) ??
       (async () => {
         for (const host of hosts) {
           try {
```

433-source-diff.log · SHA-256 35ea09d72831a178d528fce52ba9e09535c55421f8c2cb9476bbb7106b2e39cb

```text
diff --git a/apps/madbridge/src/tui/live/composition.ts b/apps/madbridge/src/tui/live/composition.ts
index 49a5092..0195c84 100644
--- a/apps/madbridge/src/tui/live/composition.ts
+++ b/apps/madbridge/src/tui/live/composition.ts
@@ -1,3 +1,4 @@
+import { scheduler } from "node:timers/promises";
 import type { BrokerClient } from "@madventures/broker";
 import { parseTaskEnvelope, type TaskEnvelopeV1 } from "@madventures/protocol";
 import { attestClaudeSession } from "@madventures/adapter-claude-code";
@@ -40,15 +41,29 @@ export function createStartAttesters(): LiveBuildInput["attesterFor"] {
   };
 }

-async function closeActive(state: PartialBuildState): Promise<void> {
-  const phase = (await state.client!.getSnapshot()).phase;
-  if (phase === "active" || phase === "paused") await state.broker!.founderClose(crypto.randomUUID());
-  for (const host of state.hosts) {
-    for await (const _ of host.handle.facts()) { /* Wait for host exit before releasing the ledger. */ }
+export async function closeActive(state: PartialBuildState): Promise<void> {
+  try {
+    try {
+      const phase = (await state.client!.getSnapshot()).phase;
+      if (phase === "active" || phase === "paused") await state.broker!.founderClose(crypto.randomUUID());
+    } finally {
+      const controller = new AbortController();
+      try {
+        const drained = Promise.all(state.hosts.map(async host => {
+          for await (const _ of host.handle.facts()) { /* Drain until the host finishes. */ }
+        }));
+        // HOST_DEADLINES_MS.outerBound in packages/pty-host/src/signals.ts.
+        const deadline = scheduler.wait(5000, { signal: controller.signal }).then(() => {
+          throw new Error("host fact drain deadline");
+        });
+        await Promise.race([drained, deadline]);
+      } finally { controller.abort(); }
+    }
+  } finally {
+    const releases = await Promise.allSettled(state.adapters.map(async adapter => adapter.disconnect()));
+    try { await state.client?.close(); } finally { state.ledger?.close(); }
+    for (const release of releases) if (release.status === "rejected") throw release.reason;
   }
-  for (const adapter of state.adapters) await adapter.disconnect();
-  await state.client!.close();
-  state.ledger!.close();
 }

 export async function composeLiveSession(start: Start): Promise<Result> {
@@ -78,11 +93,11 @@ export async function composeLiveSession(start: Start): Promise<Result> {
     let closing: Promise<void> | undefined;
     const close = () => closing ??= closeActive(built.state);
     if (!built.state.client || built.snapshot.phase !== "active") {
-      await close();
+      await close().catch(() => {});
       return failed("activate");
     }
     try { await start.present(built.state.client); }
-    catch { await close(); return failed("present"); }
+    catch { await close().catch(() => {}); return failed("present"); }
     return { exitCode: 0, close };
   } finally {
     caller.removeEventListener("abort", abort);
```

434-source-diff.log · SHA-256 b39d451cd23a26e62b08c16b0142bf7e198c537403b1c9663b89380d0328f3ec

```text
diff --git a/packages/broker/src/in-process-client.ts b/packages/broker/src/in-process-client.ts
index ed97b01..7b87ef8 100644
--- a/packages/broker/src/in-process-client.ts
+++ b/packages/broker/src/in-process-client.ts
@@ -382,6 +382,8 @@ function bindClient(broker: RuntimeBroker, principal: ClientPrincipal, bridges?:
       finally { if (inFlight.get(executionId) === next) inFlight.delete(executionId); }
     }
     switch (captured.kind) {
+      case "pty_terminate":
+        return { ok: false, commandId, error: "invariant_failure", detail: "pty termination unavailable" };
       case "approval_resolve": {
         if (!snapshot.pendingApprovals.some(approval => approval.id === captured.approvalId)) {
           return { ok: false, commandId, error: "approval_not_pending", detail: "approval is not pending" };
```

435-source-diff.log · SHA-256 3c8c1d644665f726f5074aba7fb51ba894a35dc40803a2fd7ee32659f52ee514

```text
diff --git a/packages/protocol/src/capability-record.ts b/packages/protocol/src/capability-record.ts
index b40deb6..8456e7b 100644
--- a/packages/protocol/src/capability-record.ts
+++ b/packages/protocol/src/capability-record.ts
@@ -447,8 +447,16 @@ export function capabilityRecordFilename(record: CapabilityRecordV1): string {
   if (typeof binarySha256 !== "string" || !SHA256_HEX.test(binarySha256)) {
     reject("schema", "binary_sha256");
   }
-  if (record.host.os_name !== undefined) {
-    const { os_name, os_version, kernel_release } = record.host;
+  const host = record.host;
+  if (host === null || typeof host !== "object") reject("schema", "host");
+  if (LINUX_HOST_FIELDS.some(field => field in host)) {
+    const checked = {} as Record<(typeof LINUX_HOST_FIELDS)[number], string>;
+    for (const field of LINUX_HOST_FIELDS) {
+      const value = host[field];
+      if (typeof value !== "string" || value.length === 0) reject("schema", "host." + field);
+      checked[field] = value;
+    }
+    const { os_name, os_version, kernel_release } = checked;
     const hostHash = sha256CanonicalSync({ os_name, os_version, kernel_release });
     return `${evaluatedAt}-${binarySha256}-linux-${hostHash}.json`;
   }
```

436-source-diff.log · SHA-256 9497cefc1b79d47bc74019186ebedd736b82e930161d1e3963ae638e8c49ed5c

```text
diff --git a/test/phase3a/harness-separation.test.ts b/test/phase3a/harness-separation.test.ts
index 5468f39..444d667 100644
--- a/test/phase3a/harness-separation.test.ts
+++ b/test/phase3a/harness-separation.test.ts
@@ -27,7 +27,7 @@ const EXCEPTIONS: Readonly<Record<string, { sha256: string; call?: string }>> =
     sha256: "9210012a505848a7379ab7b9cf9d840f33197de58f85b23c359653760479c603", call: "PAYLOAD_SHAPE[knownType](payload)",
   },
   "packages/supervisor/src/build.ts": {
-    sha256: "f728e1e37b0e9907f21875b2396eb2e1025718295d9bcfed7b61216ba1271854", call: "host.handle.facts()[Symbol.asyncIterator]()",
+    sha256: "85e963de3099f75deec235b4ea61871505de58602a8d0660c80e20b302356509", call: "host.handle.facts()[Symbol.asyncIterator]()",
   },
 };

```

437-source-diff.log · SHA-256 37155b815f970a488afb439ad778040e6843755092b5d3671b83bf36a077a7c9

```text
diff --git a/test/phase3a/architecture-phase3a.test.ts b/test/phase3a/architecture-phase3a.test.ts
index 7999b91..cbab61a 100644
--- a/test/phase3a/architecture-phase3a.test.ts
+++ b/test/phase3a/architecture-phase3a.test.ts
@@ -1273,11 +1273,13 @@ function findModuleSpecifierImporters(root: string, moduleBaseName: string): str
     );
     let matched = false;
     const visit = (node: ts.Node): void => {
-      const specifier =
-        (ts.isImportDeclaration(node) || ts.isExportDeclaration(node)) && node.moduleSpecifier
-          ? node.moduleSpecifier
-          : null;
-      if (specifier && ts.isStringLiteral(specifier)) {
+      let specifier: ts.Expression | undefined;
+      if (ts.isImportDeclaration(node) || ts.isExportDeclaration(node)) {
+        specifier = node.moduleSpecifier;
+      } else if (ts.isCallExpression(node) && node.expression.kind === ts.SyntaxKind.ImportKeyword) {
+        specifier = node.arguments[0];
+      }
+      if (specifier && ts.isStringLiteralLike(specifier)) {
         const segments = specifier.text.replace(/\\/g, "/").split("/").filter(Boolean);
         const withoutExtension = (segment: string | undefined) => segment?.replace(/\.[cm]?[jt]sx?$/, "");
         let lastSegment = withoutExtension(segments.pop());
@@ -2252,6 +2254,9 @@ describe("Phase 3A merge gate", () => {
       scriptKindFor(file),
     );
     const reach: ModuleReach = { imports: [], dynamic: [], hostGlobals: [] };
+    const isModuleBuiltin = (specifier: string) => specifier === "node:module" || specifier === "module";
+    const grantsLoader = (element: ts.ImportSpecifier | ts.ExportSpecifier) =>
+      !element.isTypeOnly && ["createRequire", "default", "Module"].includes((element.propertyName ?? element.name).text);
     const visit = (node: ts.Node): void => {
       if (ts.isImportDeclaration(node) && ts.isStringLiteral(node.moduleSpecifier)) {
         const clause = node.importClause;
@@ -2264,9 +2269,21 @@ describe("Phase 3A merge gate", () => {
               ts.isNamedImports(named) &&
               named.elements.length > 0 &&
               named.elements.every((element) => element.isTypeOnly)));
-        reach.imports.push({ specifier: node.moduleSpecifier.text, typeOnly });
+        const specifier = node.moduleSpecifier.text;
+        reach.imports.push({ specifier, typeOnly });
+        // The factory can be aliased or passed on. Track the runtime binding at its source.
+        if (isModuleBuiltin(specifier) && !typeOnly && clause &&
+            (clause.name || (named && (ts.isNamespaceImport(named) || named.elements.some(grantsLoader))))) {
+          reach.dynamic.push(node.getText(sourceFile));
+        }
       } else if (ts.isExportDeclaration(node) && node.moduleSpecifier && ts.isStringLiteral(node.moduleSpecifier)) {
-        reach.imports.push({ specifier: node.moduleSpecifier.text, typeOnly: node.isTypeOnly });
+        const specifier = node.moduleSpecifier.text;
+        reach.imports.push({ specifier, typeOnly: node.isTypeOnly });
+        const bindings = node.exportClause;
+        if (isModuleBuiltin(specifier) && !node.isTypeOnly &&
+            (!bindings || ts.isNamespaceExport(bindings) || bindings.elements.some(grantsLoader))) {
+          reach.dynamic.push(node.getText(sourceFile));
+        }
       } else if (
         ts.isImportEqualsDeclaration(node) ||
         (ts.isCallExpression(node) &&
```

438-source-diff.log · SHA-256 5611bdf573ecbd1090fb5367ded35783273da027f61321222fd627cff618073b

```text
diff --git a/packages/broker/test/in-process-client.test.ts b/packages/broker/test/in-process-client.test.ts
index 0d4347d..15a6fbe 100644
--- a/packages/broker/test/in-process-client.test.ts
+++ b/packages/broker/test/in-process-client.test.ts
@@ -710,7 +710,7 @@ test("Task49 prerequisite dispatch uses the same command kind that passed author
   } as BrokerCommand;
   try {
     const before = ledger.readAfter(0);
-    expect((await client.request(command)).ok).toBe(true);
+    expect(await client.request(command)).toEqual({ ok: false, commandId: "mutable-kind", error: "invariant_failure", detail: "pty termination unavailable" });
     expect(ledger.readAfter(0)).toEqual(before);
     expect((await client.getSnapshot()).phase).toBe("active");
     expect(reads).toBe(1);
```

439-source-diff.log · SHA-256 5a020b6757335e99e62c8e6619ca18f34cbb9589f0d24b98ff838c0bfd3c20f3

```text
diff --git a/test/phase3b/offline.ts b/test/phase3b/offline.ts
index de69c13..6ca0627 100644
--- a/test/phase3b/offline.ts
+++ b/test/phase3b/offline.ts
@@ -74,7 +74,17 @@ export async function closeOfflineBuild(result: BuildResult): Promise<void> {
     return;
   }
   const state = result.state;
-  if ((await state.client!.getSnapshot()).phase !== "closed") await state.broker!.founderClose("offline-close");
+  const phase = (await state.client!.getSnapshot()).phase;
+  if (phase === "closing") {
+    const deadline = performance.now() + 10_000;
+    while ((await state.client!.getSnapshot()).phase !== "closed") {
+      const remaining = deadline - performance.now();
+      if (remaining <= 0) throw new Error("Offline cleanup waited 10,000 ms for session closure");
+      await Bun.sleep(Math.min(10, remaining));
+    }
+  } else if (phase !== "closed") {
+    await state.broker!.founderClose("offline-close");
+  }
   for (const host of state.hosts) {
     // Drain to host exit before deleting the disposable files.
     for await (const _ of host.handle.facts()) { }
```

### Deliberate breaks

Each run followed its own checked runtime and load admission. Each restore checked an empty path status and equal working and committed SHA-256 values. Every completed break reached its target on the first attempt.

### Break 1c

Diff with trailing whitespace removed. 137-break-1c-diff.log · SHA-256 90f018192514fdc3770b18755d1f95a245a8245080827b577335e484d505d5cb

```text
diff --git a/apps/madbridge/src/tui/live/composition.ts b/apps/madbridge/src/tui/live/composition.ts
index 0195c84..a16bedd 100644
--- a/apps/madbridge/src/tui/live/composition.ts
+++ b/apps/madbridge/src/tui/live/composition.ts
@@ -42,7 +42,7 @@ export function createStartAttesters(): LiveBuildInput["attesterFor"] {
 }

 export async function closeActive(state: PartialBuildState): Promise<void> {
-  try {
+  {
     try {
       const phase = (await state.client!.getSnapshot()).phase;
       if (phase === "active" || phase === "paused") await state.broker!.founderClose(crypto.randomUUID());
@@ -59,7 +59,8 @@ export async function closeActive(state: PartialBuildState): Promise<void> {
         await Promise.race([drained, deadline]);
       } finally { controller.abort(); }
     }
-  } finally {
+  }
+  {
     const releases = await Promise.allSettled(state.adapters.map(async adapter => adapter.disconnect()));
     try { await state.client?.close(); } finally { state.ledger?.close(); }
     for (const release of releases) if (release.status === "rejected") throw release.reason;
```

Target assertions and all other test results in the same file. 141-break-1c-test.log · SHA-256 92c076e094ffb2a92f3b4d0094fec271fdb90e4a6109a883b4e64096f94e9905

```text
test/phase3b/h3-close-active.test.ts:
14 |     expect(observation.elapsed).toBeLessThan(6500);
15 |     expect(observation.outcome).toBe("host fact drain deadline");
16 |     expect(observation.drained).toEqual(["begin"]);
17 |     expect(observation.startingPhase).toBe(mode === "interrupted" ? "closing" : "active");
18 |     expect(observation.terminations).toBe(1);
19 |     expect(observation.released).toEqual(["builder", "reviewer", "client", "ledger"]);
                                      ^
error: expect(received).toEqual(expected)

- [
-   "builder",
-   "reviewer",
-   "client",
-   "ledger",
- ]
+ []

- Expected  - 6
+ Received  + 1

      at <anonymous> (/Users/michaeldaley/builds/h3-r1/tui/test/phase3b/h3-close-active.test.ts:19:34)
(fail) A returning close bounds the fact drain and releases every resource [5025.05ms]
14 |     expect(observation.elapsed).toBeLessThan(6500);
15 |     expect(observation.outcome).toBe("host fact drain deadline");
16 |     expect(observation.drained).toEqual(["begin"]);
17 |     expect(observation.startingPhase).toBe(mode === "interrupted" ? "closing" : "active");
18 |     expect(observation.terminations).toBe(1);
19 |     expect(observation.released).toEqual(["builder", "reviewer", "client", "ledger"]);
                                      ^
error: expect(received).toEqual(expected)

- [
-   "builder",
-   "reviewer",
-   "client",
-   "ledger",
- ]
+ []

- Expected  - 6
+ Received  + 1

      at <anonymous> (/Users/michaeldaley/builds/h3-r1/tui/test/phase3b/h3-close-active.test.ts:19:34)
(fail) A rejected close bounds the fact drain and releases every resource [5025.87ms]
14 |     expect(observation.elapsed).toBeLessThan(6500);
15 |     expect(observation.outcome).toBe("host fact drain deadline");
16 |     expect(observation.drained).toEqual(["begin"]);
17 |     expect(observation.startingPhase).toBe(mode === "interrupted" ? "closing" : "active");
18 |     expect(observation.terminations).toBe(1);
19 |     expect(observation.released).toEqual(["builder", "reviewer", "client", "ledger"]);
                                      ^
error: expect(received).toEqual(expected)

- [
-   "builder",
-   "reviewer",
-   "client",
-   "ledger",
- ]
+ []

- Expected  - 6
+ Received  + 1

      at <anonymous> (/Users/michaeldaley/builds/h3-r1/tui/test/phase3b/h3-close-active.test.ts:19:34)
(fail) An interrupted closing session bounds the fact drain and releases every resource [5026.72ms]
(pass) A settled fact stream immediately cancels the close deadline in a child runtime [69.40ms]

 1 pass
 3 fail
 28 expect() calls
Ran 4 tests across 1 file. [15.18s]
```

Restored path and committed SHA-256 comparison. 142-break-1c-restore.log · SHA-256 92a247d4dccd5bfce877dc172cc3f1e6f6dd8965dec491fdbd0f4e2cf35a4f82

```text
Working 6f333a0bd238ae816d588d16166a88b8e1adb67b57bb572b6e39740783b767eb  tui/apps/madbridge/src/tui/live/composition.ts
Committed 6f333a0bd238ae816d588d16166a88b8e1adb67b57bb572b6e39740783b767eb  -
```

### Break 1d

Diff with trailing whitespace removed. 144-break-1d-diff.log · SHA-256 09a4ea176af0a14228d53230272d14fc4b1ab7955e12c9db2f25cf6423371d33

```text
diff --git a/apps/madbridge/src/tui/live/composition.ts b/apps/madbridge/src/tui/live/composition.ts
index 0195c84..5d640fc 100644
--- a/apps/madbridge/src/tui/live/composition.ts
+++ b/apps/madbridge/src/tui/live/composition.ts
@@ -52,11 +52,7 @@ export async function closeActive(state: PartialBuildState): Promise<void> {
         const drained = Promise.all(state.hosts.map(async host => {
           for await (const _ of host.handle.facts()) { /* Drain until the host finishes. */ }
         }));
-        // HOST_DEADLINES_MS.outerBound in packages/pty-host/src/signals.ts.
-        const deadline = scheduler.wait(5000, { signal: controller.signal }).then(() => {
-          throw new Error("host fact drain deadline");
-        });
-        await Promise.race([drained, deadline]);
+        await drained;
       } finally { controller.abort(); }
     }
   } finally {
```

Target assertions and all other test results in the same file. 148-break-1d-test.log · SHA-256 6bf476d89ffe83c1843ee70bfcc8df80b68943cfdfef6f9b70a2d5a8456e4552

```text
test/phase3b/h3-close-active.test.ts:
 8 | ] as const;
 9 |
10 | for (const [mode, name] of cases) {
11 |   test(name, async () => {
12 |     const observation = await observeDrain(mode);
13 |     expect(observation.outcome).not.toBe("ceiling");
                                         ^
error: expect(received).not.toBe(expected)

Expected: not "ceiling"

      at <anonymous> (/Users/michaeldaley/builds/h3-r1/tui/test/phase3b/h3-close-active.test.ts:13:37)
(fail) A returning close bounds the fact drain and releases every resource [6514.24ms]
 8 | ] as const;
 9 |
10 | for (const [mode, name] of cases) {
11 |   test(name, async () => {
12 |     const observation = await observeDrain(mode);
13 |     expect(observation.outcome).not.toBe("ceiling");
                                         ^
error: expect(received).not.toBe(expected)

Expected: not "ceiling"

      at <anonymous> (/Users/michaeldaley/builds/h3-r1/tui/test/phase3b/h3-close-active.test.ts:13:37)
(fail) A rejected close bounds the fact drain and releases every resource [6522.27ms]
 8 | ] as const;
 9 |
10 | for (const [mode, name] of cases) {
11 |   test(name, async () => {
12 |     const observation = await observeDrain(mode);
13 |     expect(observation.outcome).not.toBe("ceiling");
                                         ^
error: expect(received).not.toBe(expected)

Expected: not "ceiling"

      at <anonymous> (/Users/michaeldaley/builds/h3-r1/tui/test/phase3b/h3-close-active.test.ts:13:37)
(fail) An interrupted closing session bounds the fact drain and releases every resource [6527.84ms]
(pass) A settled fact stream immediately cancels the close deadline in a child runtime [67.26ms]

 1 pass
 3 fail
 10 expect() calls
Ran 4 tests across 1 file. [19.65s]
```

Restored path and committed SHA-256 comparison. 149-break-1d-restore.log · SHA-256 2da7d2e0d0aa453374640156ca85c3fa9c81f6239f4ab43106207ebec2a48d85

```text
Working 6f333a0bd238ae816d588d16166a88b8e1adb67b57bb572b6e39740783b767eb  tui/apps/madbridge/src/tui/live/composition.ts
Committed 6f333a0bd238ae816d588d16166a88b8e1adb67b57bb572b6e39740783b767eb  -
```

### Break 1e

Diff with trailing whitespace removed. 151-break-1e-diff.log · SHA-256 2a2d3bf776dfbac8df52bd464df0c5046f219cb96c02681f57394fe529a6916b

```text
diff --git a/apps/madbridge/src/tui/live/composition.ts b/apps/madbridge/src/tui/live/composition.ts
index 0195c84..a6d0845 100644
--- a/apps/madbridge/src/tui/live/composition.ts
+++ b/apps/madbridge/src/tui/live/composition.ts
@@ -57,7 +57,7 @@ export async function closeActive(state: PartialBuildState): Promise<void> {
           throw new Error("host fact drain deadline");
         });
         await Promise.race([drained, deadline]);
-      } finally { controller.abort(); }
+      } finally { /* Wait runs to its deadline. */ }
     }
   } finally {
     const releases = await Promise.allSettled(state.adapters.map(async adapter => adapter.disconnect()));
```

Target assertions and all other test results in the same file. 155-break-1e-test.log · SHA-256 b0bc9b251837edbed339134215fdfdfab9811e62b1159127c0f73c9b8f5f88fe

```text
test/phase3b/h3-close-active.test.ts:
(pass) A returning close bounds the fact drain and releases every resource [5018.60ms]
(pass) A rejected close bounds the fact drain and releases every resource [5024.44ms]
(pass) An interrupted closing session bounds the fact drain and releases every resource [5022.06ms]
21 | }
22 |
23 | test("A settled fact stream immediately cancels the close deadline in a child runtime", async () => {
24 |   const child = await observeChild("h3-drain-child.ts");
25 |   expect(child.code).not.toBe("ceiling");
26 |   expect(child.elapsed).toBeLessThan(2500);
                             ^
error: expect(received).toBeLessThan(expected)

Expected: < 2500
Received: 5070.037124999999

      at <anonymous> (/Users/michaeldaley/builds/h3-r1/tui/test/phase3b/h3-close-active.test.ts:26:25)
(fail) A settled fact stream immediately cancels the close deadline in a child runtime [5083.60ms]

 3 pass
 1 fail
 23 expect() calls
Ran 4 tests across 1 file. [20.17s]
```

Restored path and committed SHA-256 comparison. 156-break-1e-restore.log · SHA-256 c5cb0b556208528d385fd014941d1e5c2bfbfc8fe7938cf25f8243098a4cb339

```text
Working 6f333a0bd238ae816d588d16166a88b8e1adb67b57bb572b6e39740783b767eb  tui/apps/madbridge/src/tui/live/composition.ts
Committed 6f333a0bd238ae816d588d16166a88b8e1adb67b57bb572b6e39740783b767eb  -
```

### Break 1f

Diff with trailing whitespace removed. 158-break-1f-diff.log · SHA-256 56d2b2bcf44eb7398c3fa91d96be8ea23e27f8dc476a354c87e178de48bf72cd

```text
diff --git a/apps/madbridge/src/tui/live/composition.ts b/apps/madbridge/src/tui/live/composition.ts
index 0195c84..ffe2120 100644
--- a/apps/madbridge/src/tui/live/composition.ts
+++ b/apps/madbridge/src/tui/live/composition.ts
@@ -93,7 +93,7 @@ export async function composeLiveSession(start: Start): Promise<Result> {
     let closing: Promise<void> | undefined;
     const close = () => closing ??= closeActive(built.state);
     if (!built.state.client || built.snapshot.phase !== "active") {
-      await close().catch(() => {});
+      await close();
       return failed("activate");
     }
     try { await start.present(built.state.client); }
```

Target assertions and all other test results in the same file. 162-break-1f-test.log · SHA-256 7877ea67cf65e332959c1b257054e1403711d5f24d3639a73a412e866786e442

```text
test/phase3b/h3-composition-failures.test.ts:
 9 |   expect(cases).toHaveLength(2);
10 |   for (const [index, step] of (["activate", "present"] as const).entries()) {
11 |     const observation = cases[index];
12 |     expect(observation.calls).toEqual(["preflight", "build", ...(step === "present" ? ["present"] : []), "snapshot", "facts"]);
13 |     expect(observation.released).toEqual(["builder", "reviewer", "client", "ledger"]);
14 |     expect(observation.threw).toBe(false);
                                   ^
error: expect(received).toBe(expected)

Expected: false
Received: true

      at <anonymous> (/Users/michaeldaley/builds/h3-r1/tui/test/phase3b/h3-composition-failures.test.ts:14:31)
(fail) Activate and present report their own failures after a rejected close releases resources [116.84ms]

 0 pass
 1 fail
 6 expect() calls
Ran 1 test across 1 file. [136.00ms]
```

Restored path and committed SHA-256 comparison. 163-break-1f-restore.log · SHA-256 f9c3fd021a6720828d6f7181913ad01b04fbfdbf3681c227e790850f75e63763

```text
Working 6f333a0bd238ae816d588d16166a88b8e1adb67b57bb572b6e39740783b767eb  tui/apps/madbridge/src/tui/live/composition.ts
Committed 6f333a0bd238ae816d588d16166a88b8e1adb67b57bb572b6e39740783b767eb  -
```

### Break 1g

Diff with trailing whitespace removed. 165-break-1g-diff.log · SHA-256 2cf78120c468af2647d7a9cbc4bf0ad17dd26fb7eb8be79e20a5e5e82efdde71

```text
diff --git a/apps/madbridge/src/tui/live/composition.ts b/apps/madbridge/src/tui/live/composition.ts
index 0195c84..f785132 100644
--- a/apps/madbridge/src/tui/live/composition.ts
+++ b/apps/madbridge/src/tui/live/composition.ts
@@ -97,7 +97,7 @@ export async function composeLiveSession(start: Start): Promise<Result> {
       return failed("activate");
     }
     try { await start.present(built.state.client); }
-    catch { await close().catch(() => {}); return failed("present"); }
+    catch { await close(); return failed("present"); }
     return { exitCode: 0, close };
   } finally {
     caller.removeEventListener("abort", abort);
```

Target assertions and all other test results in the same file. 169-break-1g-test.log · SHA-256 4728d059235911bbbbaac82331e8a913e1a34d0405db1d657b9333efbf923108

```text
test/phase3b/h3-composition-failures.test.ts:
 9 |   expect(cases).toHaveLength(2);
10 |   for (const [index, step] of (["activate", "present"] as const).entries()) {
11 |     const observation = cases[index];
12 |     expect(observation.calls).toEqual(["preflight", "build", ...(step === "present" ? ["present"] : []), "snapshot", "facts"]);
13 |     expect(observation.released).toEqual(["builder", "reviewer", "client", "ledger"]);
14 |     expect(observation.threw).toBe(false);
                                   ^
error: expect(received).toBe(expected)

Expected: false
Received: true

      at <anonymous> (/Users/michaeldaley/builds/h3-r1/tui/test/phase3b/h3-composition-failures.test.ts:14:31)
(fail) Activate and present report their own failures after a rejected close releases resources [116.81ms]

 0 pass
 1 fail
 10 expect() calls
Ran 1 test across 1 file. [138.00ms]
```

Restored path and committed SHA-256 comparison. 170-break-1g-restore.log · SHA-256 e6651c87926a6fcb6615400e745daa77390719679e949968a67b2e22b4d80677

```text
Working 6f333a0bd238ae816d588d16166a88b8e1adb67b57bb572b6e39740783b767eb  tui/apps/madbridge/src/tui/live/composition.ts
Committed 6f333a0bd238ae816d588d16166a88b8e1adb67b57bb572b6e39740783b767eb  -
```

### Break 2a

Diff with trailing whitespace removed. 189-break-2a.log · SHA-256 47571282f8b20f96ea39b31b4871d8d62cc80f401b9bf2d5dddbc9a159acbcff

```text
diff --git a/packages/broker/src/in-process-client.ts b/packages/broker/src/in-process-client.ts
index 7b87ef8..ed97b01 100644
--- a/packages/broker/src/in-process-client.ts
+++ b/packages/broker/src/in-process-client.ts
@@ -382,8 +382,6 @@ function bindClient(broker: RuntimeBroker, principal: ClientPrincipal, bridges?:
       finally { if (inFlight.get(executionId) === next) inFlight.delete(executionId); }
     }
     switch (captured.kind) {
-      case "pty_terminate":
-        return { ok: false, commandId, error: "invariant_failure", detail: "pty termination unavailable" };
       case "approval_resolve": {
         if (!snapshot.pendingApprovals.some(approval => approval.id === captured.approvalId)) {
           return { ok: false, commandId, error: "approval_not_pending", detail: "approval is not pending" };
```

Target assertions and all other test results in the same file. 193-target-2a.log · SHA-256 867c250d0d278afae69421f3b1169e0043b4834b63b98262a9a2db7decc9c637

```text
test/phase3b/h3-pty-terminate.test.ts:
 6 |   const fixture = privateFixture();
 7 |   try {
 8 |     const { legal } = await observePtyRefusal(fixture.root);
 9 |     expect(legal.map(row => row.id)).toEqual(["live-founder", "live-execution", "in-process-founder"]);
10 |     for (const row of legal) {
11 |       expect(row.result).toEqual({ ok: false, commandId: row.id, error: "invariant_failure", detail: "pty termination unavailable" });
                              ^
error: expect(received).toEqual(expected)

  {
+   "acceptedSnapshotSeq": 3,
    "commandId": "live-founder",
-   "detail": "pty termination unavailable",
-   "error": "invariant_failure",
-   "ok": false,
+   "ok": true,
  }

- Expected  - 3
+ Received  + 2

      at <anonymous> (/Users/michaeldaley/builds/h3-r1/tui/test/phase3b/h3-pty-terminate.test.ts:11:26)
(fail) Three broker clients refuse legal PTY termination without a frame or a state change [421.73ms]
(pass) PTY termination keeps earlier legality refusals including a closed session [390.58ms]

 1 pass
 1 fail
 10 expect() calls
Ran 2 tests across 1 file. [834.00ms]
```

Restored path and committed SHA-256 comparison. 194-restore-2a.log · SHA-256 f90bc483919b71371428acbe535699964cd1b904d8ed37ef92f83040f58140c4

```text
Working 92788b825a891d447f7c8e7f32387e759c3a9c593eafa05e784bf9587cae67c9  tui/packages/broker/src/in-process-client.ts
Committed 92788b825a891d447f7c8e7f32387e759c3a9c593eafa05e784bf9587cae67c9  -
```

### Break 2b

Diff with trailing whitespace removed. 196-break-2b.log · SHA-256 5d5daa10b1b9349d0fb035d9ee8eb55c3f63bda6cd790bc6a29c38f3e621a948

```text
diff --git a/packages/broker/src/in-process-client.ts b/packages/broker/src/in-process-client.ts
index 7b87ef8..bce329a 100644
--- a/packages/broker/src/in-process-client.ts
+++ b/packages/broker/src/in-process-client.ts
@@ -357,6 +357,9 @@ function bindClient(broker: RuntimeBroker, principal: ClientPrincipal, bridges?:
     // Evaluate and dispatch the same values even when the caller supplies getters.
     const captured = { ...command };
     const commandId = captured.commandId;
+    if (captured.kind === "pty_terminate") {
+      return { ok: false, commandId, error: "invariant_failure", detail: "pty termination unavailable" };
+    }
     const snapshot = projectSnapshot(broker.snapshotProjectionInput());
     const legality = evaluateCommandLegality(captured, snapshot, evaluatedPrincipal);
     if (!legality.ok) {
@@ -382,8 +385,6 @@ function bindClient(broker: RuntimeBroker, principal: ClientPrincipal, bridges?:
       finally { if (inFlight.get(executionId) === next) inFlight.delete(executionId); }
     }
     switch (captured.kind) {
-      case "pty_terminate":
-        return { ok: false, commandId, error: "invariant_failure", detail: "pty termination unavailable" };
       case "approval_resolve": {
         if (!snapshot.pendingApprovals.some(approval => approval.id === captured.approvalId)) {
           return { ok: false, commandId, error: "approval_not_pending", detail: "approval is not pending" };
```

Target assertions and all other test results in the same file. 200-target-2b.log · SHA-256 5697b7ad624fa5f6b1c88ae8ce42a5d7a2bee410c8ba834eff25b2e30c1d4e28

```text
test/phase3b/h3-pty-terminate.test.ts:
(pass) Three broker clients refuse legal PTY termination without a frame or a state change [404.97ms]
19 |
20 | test("PTY termination keeps earlier legality refusals including a closed session", async () => {
21 |   const fixture = privateFixture();
22 |   try {
23 |     const { closed, mismatch } = await observePtyRefusal(fixture.root);
24 |     expect(closed.result).toEqual({ ok: false, commandId: "closed-session", error: "session_not_writable", detail: "session is already closed" });
                               ^
error: expect(received).toEqual(expected)

  {
    "commandId": "closed-session",
-   "detail": "session is already closed",
-   "error": "session_not_writable",
+   "detail": "pty termination unavailable",
+   "error": "invariant_failure",
    "ok": false,
  }

- Expected  - 2
+ Received  + 2

      at <anonymous> (/Users/michaeldaley/builds/h3-r1/tui/test/phase3b/h3-pty-terminate.test.ts:24:27)
(fail) PTY termination keeps earlier legality refusals including a closed session [406.68ms]

 1 pass
 1 fail
 17 expect() calls
Ran 2 tests across 1 file. [833.00ms]
```

Restored path and committed SHA-256 comparison. 201-restore-2b.log · SHA-256 9dff7a585a58c6731bdbf4758d4de0362f89b7cb1ef38d357a7b34965d000aa6

```text
Working 92788b825a891d447f7c8e7f32387e759c3a9c593eafa05e784bf9587cae67c9  tui/packages/broker/src/in-process-client.ts
Committed 92788b825a891d447f7c8e7f32387e759c3a9c593eafa05e784bf9587cae67c9  -
```

### Break 3a

Diff with trailing whitespace removed. 231-break-3a.log · SHA-256 04817fd22c6e99de9551f17bf71fe46667698f19d9f282cb6b615c3ba84f3f00

```text
diff --git a/apps/madbridge/src/tui/panes/GovernancePane.tsx b/apps/madbridge/src/tui/panes/GovernancePane.tsx
index 82bc115..4025177 100644
--- a/apps/madbridge/src/tui/panes/GovernancePane.tsx
+++ b/apps/madbridge/src/tui/panes/GovernancePane.tsx
@@ -53,7 +53,7 @@ export function GovernancePane({ active, state, controlWord }: GovernancePanePro
     return (
       <box flexGrow={1} flexDirection="column" borderStyle="single" borderColor={active ? POSEIDON.accent : POSEIDON.uiBorder} overflow="hidden">
         <text>{fit(state?.connected === null ? "GOVERNANCE | UNKNOWN" : "GOVERNANCE | NOT CONNECTED")}</text>
-        {controlWord && <text>{fit(controlWord)}</text>}
+
         {state?.connected === false && <text>{fit("Writer / Token / Ownership: " + livenessWord(state))}</text>}
         <text>{fit("No current permissions, verification, or review.")}</text>
       </box>
```

Target assertions and all other test results in the same file. 235-target-3a.log · SHA-256 1f365212dfc3fdc02c5d0fc9fb1e7cfd39e3a236add0822d3bea586a14ff996f

```text
apps/madbridge/test/h3-governance.test.tsx:
15 |     const view = await testRender(<GovernancePane active state={projection} controlWord={word} />, { width: 80, height: 10 });
16 |     try {
17 |       await view.flush();
18 |       const frame = view.captureCharFrame();
19 |       expect(frame).toContain("GOVERNANCE | " + title);
20 |       expect(frame).toContain(word);
                         ^
error: expect(received).toContain(expected)

Expected to contain: "CLOSE SENT"
Received: "┌──────────────────────────────────────────────────────────────────────────────┐\n│GOVERNANCE | NOT CONNECTED                                                    │\n│Writer / Token / Ownership: STREAM ENDED                                      │\n│No current permissions, verification, or review.                              │\n│                                                                              │\n│                                                                              │\n│                                                                              │\n│                                                                              │\n│                                                                              │\n└──────────────────────────────────────────────────────────────────────────────┘\n"

      at <anonymous> (/Users/michaeldaley/builds/h3-r1/tui/apps/madbridge/test/h3-governance.test.tsx:20:21)
(fail) A disconnected governance pane displays its control word [36.02ms]
15 |     const view = await testRender(<GovernancePane active state={projection} controlWord={word} />, { width: 80, height: 10 });
16 |     try {
17 |       await view.flush();
18 |       const frame = view.captureCharFrame();
19 |       expect(frame).toContain("GOVERNANCE | " + title);
20 |       expect(frame).toContain(word);
                         ^
error: expect(received).toContain(expected)

Expected to contain: "NO RESULT"
Received: "┌──────────────────────────────────────────────────────────────────────────────┐\n│GOVERNANCE | UNKNOWN                                                          │\n│No current permissions, verification, or review.                              │\n│                                                                              │\n│                                                                              │\n│                                                                              │\n│                                                                              │\n│                                                                              │\n│                                                                              │\n└──────────────────────────────────────────────────────────────────────────────┘\n"

      at <anonymous> (/Users/michaeldaley/builds/h3-r1/tui/apps/madbridge/test/h3-governance.test.tsx:20:21)
(fail) An unknown connection displays its governance control word [18.52ms]
(pass) A confirmed close sends the fixed operator reason [0.53ms]

 1 pass
 2 fail
 7 expect() calls
Ran 3 tests across 1 file. [147.00ms]
```

Restored path and committed SHA-256 comparison. 236-restore-3a.log · SHA-256 3e2fb32e51dde315ba008daa8ce6ab32b02f13222314151cdfaef7e73bc32dd8

```text
Working d590ed1ba670129460cdfe080c726d2010f2a8a641a30cc0986c48d6226107b8  tui/apps/madbridge/src/tui/panes/GovernancePane.tsx
Committed d590ed1ba670129460cdfe080c726d2010f2a8a641a30cc0986c48d6226107b8  -
```

### Break 3b

Diff with trailing whitespace removed. 238-break-3b.log · SHA-256 f450d5db29a872e8d70b214a7c19f6ce73a0e852f571f93230663e01c0c9b6d7

```text
diff --git a/apps/madbridge/src/tui/live/session-control.ts b/apps/madbridge/src/tui/live/session-control.ts
index 5ac617d..9a2dcb7 100644
--- a/apps/madbridge/src/tui/live/session-control.ts
+++ b/apps/madbridge/src/tui/live/session-control.ts
@@ -56,7 +56,7 @@ export class SessionControl {
       }
       const base = { commandId: crypto.randomUUID(), sessionId: snapshot.sessionId };
       const command: BrokerCommand = verb === "resume" ? { ...base, kind: "session_resume" }
-        : { ...base, kind: verb === "pause" ? "session_pause" : "session_close", reason };
+        : { ...base, kind: verb === "pause" ? "session_pause" : "session_close", reason: verb === "close" ? "" : reason };
       this.show(verb.toUpperCase() + " SENT");
       requested = true;
       const result = await this.client.request(command);
```

Target assertions and all other test results in the same file. 242-target-3b.log · SHA-256 0a8dbec17a08f981b32ad08c276f22a685215af04673c3eb9d6a523e6e2d3f26

```text
apps/madbridge/test/h3-governance.test.tsx:
(pass) A disconnected governance pane displays its control word [32.98ms]
(pass) An unknown connection displays its governance control word [18.01ms]
39 |     control.key("c");
40 |     expect(fixture.commands).toHaveLength(0);
41 |     control.key("\r");
42 |     await received.promise;
43 |     expect(fixture.commands).toHaveLength(1);
44 |     expect(fixture.commands[0]).toMatchObject({ kind: "session_close", reason: "Operator confirmed session control." });
                                     ^
error: expect(received).toMatchObject(expected)

  {
+   "commandId": "10f901cd-3f83-489b-9424-344d48eb89af",
    "kind": "session_close",
-   "reason": "Operator confirmed session control.",
+   "reason": "",
+   "sessionId": "offline-panes",
  }

- Expected  - 1
+ Received  + 3

      at <anonymous> (/Users/michaeldaley/builds/h3-r1/tui/apps/madbridge/test/h3-governance.test.tsx:44:33)
(fail) A confirmed close sends the fixed operator reason [1.31ms]

 2 pass
 1 fail
 7 expect() calls
Ran 3 tests across 1 file. [129.00ms]
```

Restored path and committed SHA-256 comparison. 243-restore-3b.log · SHA-256 f71fdafc9066159235622e53adeb21e7e62490d92a401d7118907f7e96c860c3

```text
Working cd66673cf08c691eeb8d1921052d45873680687a029c43961106fc34649f7e4d  tui/apps/madbridge/src/tui/live/session-control.ts
Committed cd66673cf08c691eeb8d1921052d45873680687a029c43961106fc34649f7e4d  -
```

### Break 4.6a

Diff with trailing whitespace removed. 281-break-4.6a.log · SHA-256 abf4f7cae5f15c20f0d1ddd7a60287e2b53513d3e0141167eceaf923027ef058

```text
diff --git a/packages/protocol/src/capability-record.ts b/packages/protocol/src/capability-record.ts
index 8456e7b..743f054 100644
--- a/packages/protocol/src/capability-record.ts
+++ b/packages/protocol/src/capability-record.ts
@@ -453,7 +453,7 @@ export function capabilityRecordFilename(record: CapabilityRecordV1): string {
     const checked = {} as Record<(typeof LINUX_HOST_FIELDS)[number], string>;
     for (const field of LINUX_HOST_FIELDS) {
       const value = host[field];
-      if (typeof value !== "string" || value.length === 0) reject("schema", "host." + field);
+      if (typeof value !== "string") reject("schema", "host." + field);
       checked[field] = value;
     }
     const { os_name, os_version, kernel_release } = checked;
```

Target assertions and all other test results in the same file. 285-target-4.6a.log · SHA-256 58b6550d641117f7691f01ef8eb2ed62c6f806a2f6de668ddeefdd547c0e6d35

```text
packages/protocol/test/h3-capability-record.test.ts:
(pass) Linux records reject a non-enumerable macOS host field [0.98ms]
(pass) Mixed Linux and macOS observations make a macOS record stale [0.20ms]
21 | test("Linux filenames reject empty and non-string host values", () => {
22 |   const record = capability();
23 |   for (const field of Object.keys(linuxHost)) {
24 |     for (const invalid of ["", 7, null, undefined]) {
25 |       const host = { ...linuxHost, [field]: invalid } as CapabilityRecordV1["host"];
26 |       expect(() => capabilityRecordFilename({ ...record, host })).toThrow(CapabilityRecordError);
                                                                       ^
error: expect(received).toThrow(expected)

Expected constructor: CapabilityRecordError

Received function did not throw
Received value: "2026-09-01T00:00:00.000Z-aaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaaa-linux-fef1d3a1a2f5f905494851f66f5d580ca219726403d0c5c3d91b78f0e5dbd8ea.json"

      at <anonymous> (/Users/michaeldaley/builds/h3-r1/tui/packages/protocol/test/h3-capability-record.test.ts:26:67)
(fail) Linux filenames reject empty and non-string host values [0.60ms]
(pass) Filename construction reads record.host once [0.14ms]
(pass) Filename construction reads each Linux host value once [0.13ms]
(pass) Valid macOS and Linux records keep their filenames [0.15ms]

 5 pass
 1 fail
 13 expect() calls
Ran 6 tests across 1 file. [14.00ms]
```

Restored path and committed SHA-256 comparison. 286-restore-4.6a.log · SHA-256 8e6f9da27f493e9a0d4b56cb148ac9647a18fb33019895c5e0a568f88b76ff95

```text
Working cd97e39ba94c16067e41f8f09a10faf32a7c416c716c0a33ad7a62405ccb939d  tui/packages/protocol/src/capability-record.ts
Committed cd97e39ba94c16067e41f8f09a10faf32a7c416c716c0a33ad7a62405ccb939d  -
```

### Break 4.6b

Diff with trailing whitespace removed. 288-break-4.6b.log · SHA-256 267ccde01478bc899e71cc702556a5efa00792d87b62153482765e27074b5888

```text
diff --git a/packages/protocol/src/capability-record.ts b/packages/protocol/src/capability-record.ts
index 8456e7b..0bdc853 100644
--- a/packages/protocol/src/capability-record.ts
+++ b/packages/protocol/src/capability-record.ts
@@ -449,7 +449,7 @@ export function capabilityRecordFilename(record: CapabilityRecordV1): string {
   }
   const host = record.host;
   if (host === null || typeof host !== "object") reject("schema", "host");
-  if (LINUX_HOST_FIELDS.some(field => field in host)) {
+  if (LINUX_HOST_FIELDS.some(field => field in record.host)) {
     const checked = {} as Record<(typeof LINUX_HOST_FIELDS)[number], string>;
     for (const field of LINUX_HOST_FIELDS) {
       const value = host[field];
```

Target assertions and all other test results in the same file. 292-target-4.6b.log · SHA-256 0cc9c1f875a7170320f7cee351820c6e140b2138fe605c6736dfb1e9d9e8b857

```text
packages/protocol/test/h3-capability-record.test.ts:
(pass) Linux records reject a non-enumerable macOS host field [0.93ms]
(pass) Mixed Linux and macOS observations make a macOS record stale [0.20ms]
(pass) Linux filenames reject empty and non-string host values [0.25ms]
30 |
31 | test("Filename construction reads record.host once", () => {
32 |   const record = capability();
33 |   let reads = 0;
34 |   const name = capabilityRecordFilename({ ...record, get host() { reads++; return linuxHost; } });
35 |   expect(reads).toBe(1);
                     ^
error: expect(received).toBe(expected)

Expected: 1
Received: 2

      at <anonymous> (/Users/michaeldaley/builds/h3-r1/tui/packages/protocol/test/h3-capability-record.test.ts:35:17)
(fail) Filename construction reads record.host once [0.69ms]
(pass) Filename construction reads each Linux host value once [0.15ms]
(pass) Valid macOS and Linux records keep their filenames [0.09ms]

 5 pass
 1 fail
 31 expect() calls
Ran 6 tests across 1 file. [13.00ms]
```

Restored path and committed SHA-256 comparison. 293-restore-4.6b.log · SHA-256 cdee708f5ed2d77b1d646261f2fcfe622fd72da7060de149325cf1c13b2f9208

```text
Working cd97e39ba94c16067e41f8f09a10faf32a7c416c716c0a33ad7a62405ccb939d  tui/packages/protocol/src/capability-record.ts
Committed cd97e39ba94c16067e41f8f09a10faf32a7c416c716c0a33ad7a62405ccb939d  -
```

### Break 4.6c

Diff with trailing whitespace removed. 295-break-4.6c.log · SHA-256 10e3c0366ea34c8af79295cca239666ece0d6eeaa62012327710ac8b4c2960f4

```text
diff --git a/packages/protocol/src/capability-record.ts b/packages/protocol/src/capability-record.ts
index 8456e7b..2cad96c 100644
--- a/packages/protocol/src/capability-record.ts
+++ b/packages/protocol/src/capability-record.ts
@@ -454,7 +454,7 @@ export function capabilityRecordFilename(record: CapabilityRecordV1): string {
     for (const field of LINUX_HOST_FIELDS) {
       const value = host[field];
       if (typeof value !== "string" || value.length === 0) reject("schema", "host." + field);
-      checked[field] = value;
+      checked[field] = host[field]!;
     }
     const { os_name, os_version, kernel_release } = checked;
     const hostHash = sha256CanonicalSync({ os_name, os_version, kernel_release });
```

Target assertions and all other test results in the same file. 299-target-4.6c.log · SHA-256 ba42606e7ff7e58543771dae502cb924e92b4f385fc674926b328e2a0c6435dd

```text
packages/protocol/test/h3-capability-record.test.ts:
(pass) Linux records reject a non-enumerable macOS host field [0.94ms]
(pass) Mixed Linux and macOS observations make a macOS record stale [0.20ms]
(pass) Linux filenames reject empty and non-string host values [0.27ms]
(pass) Filename construction reads record.host once [0.28ms]
45 |       return value;
46 |     } });
47 |   }
48 |   const record = capability();
49 |   const name = capabilityRecordFilename({ ...record, host });
50 |   for (const field of Object.keys(linuxHost)) expect(reads.get(field)).toBe(1);
                                                                            ^
error: expect(received).toBe(expected)

Expected: 1
Received: 2

      at <anonymous> (/Users/michaeldaley/builds/h3-r1/tui/packages/protocol/test/h3-capability-record.test.ts:50:72)
(fail) Filename construction reads each Linux host value once [0.39ms]
(pass) Valid macOS and Linux records keep their filenames [0.17ms]

 5 pass
 1 fail
 27 expect() calls
Ran 6 tests across 1 file. [15.00ms]
```

Restored path and committed SHA-256 comparison. 300-restore-4.6c.log · SHA-256 d201526947faf5d82dcee42245a56b2239c8db94ef6e3c0cd62b84684c42846a

```text
Working cd97e39ba94c16067e41f8f09a10faf32a7c416c716c0a33ad7a62405ccb939d  tui/packages/protocol/src/capability-record.ts
Committed cd97e39ba94c16067e41f8f09a10faf32a7c416c716c0a33ad7a62405ccb939d  -
```

### Break 4.6d

Diff with trailing whitespace removed. 302-break-4.6d.log · SHA-256 8fe44cd7452508abbc93bec51973d494629bbe7716f444c47b16326f0812fbf6

```text
diff --git a/packages/protocol/src/capability-record.ts b/packages/protocol/src/capability-record.ts
index 8456e7b..88b1eea 100644
--- a/packages/protocol/src/capability-record.ts
+++ b/packages/protocol/src/capability-record.ts
@@ -460,5 +460,5 @@ export function capabilityRecordFilename(record: CapabilityRecordV1): string {
     const hostHash = sha256CanonicalSync({ os_name, os_version, kernel_release });
     return `${evaluatedAt}-${binarySha256}-linux-${hostHash}.json`;
   }
-  return `${evaluatedAt}-${binarySha256.slice(0, 12)}.json`;
+  return `${evaluatedAt}-${binarySha256.slice(0, 12)}.txt`;
 }
```

Target assertions and all other test results in the same file. 306-target-4.6d.log · SHA-256 9139a0d3b701736ae867cb76e9666daff1776624afbecb961f43e01b17fb66ec

```text
packages/protocol/test/h3-capability-record.test.ts:
(pass) Linux records reject a non-enumerable macOS host field [1.04ms]
(pass) Mixed Linux and macOS observations make a macOS record stale [0.23ms]
(pass) Linux filenames reject empty and non-string host values [0.27ms]
(pass) Filename construction reads record.host once [0.34ms]
(pass) Filename construction reads each Linux host value once [0.18ms]
52 | });
53 |
54 | test("Valid macOS and Linux records keep their filenames", () => {
55 |   const record = capability();
56 |   const mac = capability({ host: macHost });
57 |   expect(capabilityRecordFilename(mac)).toBe("2026-09-01T00:00:00.000Z-aaaaaaaaaaaa.json");
                                             ^
error: expect(received).toBe(expected)

Expected: "2026-09-01T00:00:00.000Z-aaaaaaaaaaaa.json"
Received: "2026-09-01T00:00:00.000Z-aaaaaaaaaaaa.txt"

      at <anonymous> (/Users/michaeldaley/builds/h3-r1/tui/packages/protocol/test/h3-capability-record.test.ts:57:41)
(fail) Valid macOS and Linux records keep their filenames [0.37ms]

 5 pass
 1 fail
 31 expect() calls
Ran 6 tests across 1 file. [15.00ms]
```

Restored path and committed SHA-256 comparison. 307-restore-4.6d.log · SHA-256 1149ffaa7db2a2fc4bbff784f15c4a9c3bc3bee5ac6bf562d3a4175945bedd4d

```text
Working cd97e39ba94c16067e41f8f09a10faf32a7c416c716c0a33ad7a62405ccb939d  tui/packages/protocol/src/capability-record.ts
Committed cd97e39ba94c16067e41f8f09a10faf32a7c416c716c0a33ad7a62405ccb939d  -
```

### Breaks assigned to the Founder

1a declined under B15: it would reproduce premature closure in the real supervisor by selecting the base callback at build.ts:743. The B27 item 1 test in test/phase3b/h3-founder-close.test.ts, Founder close records session_closed after both hosts and their children and groups are gone, targets line 11. Assigned to the Founder under B16 item 2.
1b declined under B15: it would make the live supervisor accept unconfirmed containment at build.ts:601. Its four B27 item 2 tests in packages/supervisor/test/h3-termination.test.ts target line 17: The live terminator rejects a host without a completed fact stream at the outer bound; Founder close leaves durable closing and shows NO RESULT on incomplete containment; Interruption leaves durable closing on incomplete containment; A published incident leaves durable closing on incomplete containment. Assigned to the Founder under B16 item 2.
4.1 declined under B15 because the mutation would reproduce a production import-isolation bypass in commands/doctor.ts. B27 item 7 targets Phase 3A merge gate > merge gate item 13: production start is structurally unable to reach the runtime or harness, test/phase3a/architecture-phase3a.test.ts:2491, by exposing a PTY-host file through a runtime loader in the CLI module set. Assigned to the Founder under B16 item 2.
4.2 declined under B15 because the mutation would reproduce a harness import-isolation bypass in test/phase3a/runtime-harness.ts. B27 item 7 targets Phase 3A merge gate > merge gate item 15: no production or harness path creates broker.sock, test/phase3a/architecture-phase3a.test.ts:2582, by adding the lazy socket-module load. Assigned to the Founder under B16 item 2.
4.3 declined under B15 because the mutation would weaken host-shape admission for hidden fields. B27 item 7 targets Linux records reject a non-enumerable macOS host field, packages/protocol/test/h3-capability-record.test.ts:11, by changing the key enumeration of packages/protocol/src/capability-record.ts:233. Assigned to the Founder under B16 item 2.
4.4 declined under B15 because the mutation would accept a mixed host identity as fresh. B27 item 7 targets Mixed Linux and macOS observations make a macOS record stale, packages/protocol/test/h3-capability-record.test.ts:18, by removing the observed operating-system guard at packages/protocol/src/capability-record.ts:423. Assigned to the Founder under B16 item 2.
4.5 declined under B15 because the mutation would weaken binary identity selection in the capability store. B27 item 7 targets Linux selection distinguishes two binary hashes sharing 63 digits, packages/storage/test/h3-capability-store.test.ts:16, by shortening the digest comparison at packages/storage/src/capability-store.ts:149. Assigned to the Founder under B16 item 2.

### Source transcripts and dependencies

Corrected script SHA-256 b297d9b676cd20ec3c7bb13637cf753a2592d95fbc3a03801ae0fc4b02f13e79. Packet SHA-256 eb40b6a16906cadadb9ac5c43339b2bac0927ea06d05442281616f1ee213871c. Evidence SHA256.txt ff933a4b63bf64e02c179fcd105a3255bb6324b824705dcad3a8f174b88144d3.

```text
ca5474ef2d9f3b2f32b07a9d2323c19e39d09a566c66f0f248d6809dbe0c939a  founder-close.json
2fac16c10734d1fdb617853ec9327d3222ffef59fcf4ceb9169e3e9072d221db  pty-refusal.json
44aeb4f95ad17de3d97b0b2207dd35cd2594435df0c47c19044cebfb3dfac1ba  rejection-founder.json
ff070054638788ab76eb2ebdd85b351b042e20a4b10a2a6b615954de02a455e9  rejection-interrupt.json
50087770a0da4b808ad22b5bdd08bc2572ad255d002ccf8d0b859c74effe9831  corrected/founder-close.json
2fac16c10734d1fdb617853ec9327d3222ffef59fcf4ceb9169e3e9072d221db  corrected/pty-refusal.json
0a622fef0ecad67e9c65368c31503606c27ea2672bb49bd867b245cc4d017afa  corrected/rejection-founder.json
6e03f8c8adfdfc50b3ae02579f5b6bc9d2e85211dfdce94ad0d6f40e1ac632be  corrected/rejection-interrupt.json
```



The application has source dependencies without corresponding package declarations. H3 adds no dependency declaration. M4 carried these relative imports under plan §2D item 5.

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

The following H3 files add or retain relative package-source imports, including imports within each package.

- apps/madbridge/src/tui/live/composition.ts — ../../../../../packages/adapter-madv-surface/src/index, ../../../../../packages/supervisor/src/index.
- packages/broker/src/in-process-client.ts — ./client, ./command-legality, ./publish-legality, ./runtime-broker, ./snapshot.
- packages/broker/test/in-process-client.test.ts — ../src/client, ../src/in-process-client, ../src/index, ../src/runtime-broker.
- packages/protocol/src/capability-record.ts — ./adapter-registry, ./canonical-json, ./surface-id, ./task-envelope.
- packages/protocol/test/h3-capability-record.test.ts — ../src/capability-record.
- packages/storage/test/h3-capability-store.test.ts — ../src/capability-store.
- packages/supervisor/src/build.ts — ../../broker/src/client, ../../broker/src/fencing, ../../broker/src/in-process-client, ../../broker/src/pty-host-supervisor, ../../broker/src/runtime-broker, ../../broker/src/snapshot, ../../pty-host/src/signals, ./preflight.
- test/phase3a/architecture-phase3a.test.ts — ../../packages/protocol/src/adapter-registry.
- test/phase3b/h3-broker.ts — ../../packages/broker/src/in-process-client, ../../packages/broker/src/runtime-broker.
- test/phase3b/h3-close-active.ts — ../../packages/broker/src/pty-host-supervisor, ../../packages/supervisor/src/build.
- test/phase3b/h3-pty-observation.ts — ../../packages/broker/src/in-process-client.
- test/phase3b/h3-rejection.ts — ../../packages/broker/src/pty-host-supervisor, ../../packages/supervisor/src/build.

The ruling 2 child, test/phase3b/h3-composition-child.ts, also addresses ../../packages/supervisor/src/index for its isolated stand-in. The evidence script imports application composition and the H3 test observers by relative path.

### Full run

The frozen lockfile digest matched the baseline, the executable bit was restored, and the TypeScript compiler exited zero with empty output. The complete suite and comparison follow. 419-full-suite.log · SHA-256 308568c5742c50dc7b6d989eb4bdcb7a36d9bb787dd52e22b11a8395b4b6f913

```text
 2219 pass
 0 fail
 29256 expect() calls
Ran 2219 tests across 198 files. [390.58s]
```

424-full-comparison.log · SHA-256 b953b2c9ffa95e1fc57f4944d1045cbb913d206475490a6146628dbe3c683758

```text
apps/madbridge/test/h3-governance.test.tsx	A confirmed close sends the fixed operator reason	pass
apps/madbridge/test/h3-governance.test.tsx	A disconnected governance pane displays its control word	pass
apps/madbridge/test/h3-governance.test.tsx	An unknown connection displays its governance control word	pass
packages/protocol/test/h3-capability-record.test.ts	Filename construction reads each Linux host value once	pass
packages/protocol/test/h3-capability-record.test.ts	Filename construction reads record.host once	pass
packages/protocol/test/h3-capability-record.test.ts	Linux filenames reject empty and non-string host values	pass
packages/protocol/test/h3-capability-record.test.ts	Linux records reject a non-enumerable macOS host field	pass
packages/protocol/test/h3-capability-record.test.ts	Mixed Linux and macOS observations make a macOS record stale	pass
packages/protocol/test/h3-capability-record.test.ts	Valid macOS and Linux records keep their filenames	pass
packages/storage/test/h3-capability-store.test.ts	Linux selection distinguishes two binary hashes sharing 63 digits	pass
packages/supervisor/test/h3-termination.test.ts	A published incident leaves durable closing on incomplete containment	pass
packages/supervisor/test/h3-termination.test.ts	Founder close leaves durable closing and shows NO RESULT on incomplete containment	pass
packages/supervisor/test/h3-termination.test.ts	Interruption leaves durable closing on incomplete containment	pass
packages/supervisor/test/h3-termination.test.ts	The live terminator rejects a host without a completed fact stream at the outer bound	pass
test/phase3b/h3-close-active.test.ts	A rejected close bounds the fact drain and releases every resource	pass
test/phase3b/h3-close-active.test.ts	A returning close bounds the fact drain and releases every resource	pass
test/phase3b/h3-close-active.test.ts	A settled fact stream immediately cancels the close deadline in a child runtime	pass
test/phase3b/h3-close-active.test.ts	An interrupted closing session bounds the fact drain and releases every resource	pass
test/phase3b/h3-composition-failures.test.ts	Activate and present report their own failures after a rejected close releases resources	pass
test/phase3b/h3-founder-close.test.ts	Founder close records session_closed after both hosts and their children and groups are gone	pass
test/phase3b/h3-pty-terminate.test.ts	PTY termination keeps earlier legality refusals including a closed session	pass
test/phase3b/h3-pty-terminate.test.ts	Three broker clients refuse legal PTY termination without a frame or a state change	pass
2197 base + 22 added = 2219 passed
190 base + 8 added = 198 files
Every base file and full test name passed with the same multiplicity. Zero skips and zero todos.
```

### Correction, deviations and standing rulings

The first full run stopped in the compiler. 330-full-types.log · SHA-256 ff01295e87db76b3bb6d99d542c1e6f0045d08b37c0a4d9f0ad160a80429752c

```text
scripts/phase3b/h3-evidence.ts(27,26): error TS18047: 'snapshot.executions' is possibly 'null'.
```

The active snapshot interface permits null executions. The evidence script now requires a non-null list before probing IDs. The failed type check was deterministic. The correction preserved every assertion and deadline and touched no break target. 337-corrected-types.log · SHA-256 e5a7b949aeea183e8596bbb3270aa45db442ef486e18b94bee909778adde3d31 records a successful compiler run. 341-corrected-evidence-run.log · SHA-256 511100ce4404aefc201d7430fd8f9b5457198aff3fbefd9ec4e9265f28586cc4 records new transcripts. 362-full-suite.log · SHA-256 6f3b916b479d0df64d30eb202a26037c6c655d2dce51305310c6dfd1e1132106 records the repeated full run that halted in dispatch cleanup. Correction commit f257369bb25dac654892b9bcac8ce26e5f507ca2.

B15’s standing load ruling admitted the runtime only after the logged wait. The second wait was needed only when indicated by a recorded second wait. One command joined each admitted wait and its target while writing separate logs. B15’s own-defect ruling governed the compiler correction. B15’s break ruling assigned the seven declined breaks above. Its record-correction provision preserves every original log. The early inspection failures in 075, 086 and 122 are recorded at their original statuses. Corrected source lookups appear in 076, 087 and the R2 implementation review. Log 105 printed the correct paths and digest together. Log 267 caught a 73-character draft message line before commit. Log 270 passed after rewording. The frozen installer set the founder-act entry’s execute bit at the baseline and full installs; each restore was recorded. The R1 and R5–R6 break assignments, the evidence routing and two source sets, and the compiler and resumed cleanup corrections are the changes to the opening’s plan.

Verification tooling initially treated a binary-marked TypeScript source as a line-numbered match in log 440. Log 443 then revealed a non-portable word-boundary expression. Log 445 indexes the corrected text-mode, POSIX identifier scan; it found the live terminator only in its definition and selection and the designated test observer. No repository change was required. Log 446 verified the eight modified paths and the line-77-only replacement.

### First B32 halt and the Founder’s amendment

The Founder upheld the B32 halt at f257369bb25dac654892b9bcac8ce26e5f507ca2 and recorded no review round. The prior suite had 2,217 passes and two cleanup failures in test/phase3b/dispatch.test.ts. Both raised ReducerError: session_closing requires phase active, found closing. The interruption was already awaiting containment when the unchanged helper requested a second founder close. The preserved halt report, pr/h3-halt-1-report.md, has SHA-256 29fe3a207676fd4846779ddc8fe28630e425eeba16cb81cad350af688c5391eb. First resume ruling, prompt/resume-h3-1-cleanup-wait.md, SHA-256 285581fa4b594e79b3e8e54ed0b105d5bd62b63c46d7704038730d0422c29c2b, item 2a amends B28, EXISTING TESTS and the full-run path checks solely for the close decision in test/phase3b/offline.ts. Commit d81ed2eba02140a012fb7598b1e7a8cf3f223200 replaces line 77 alone. A closing snapshot starts a monotonic 10,000 ms wait for closed, with reads at intervals of up to 10 ms. Expiry raises an error naming the bound. Other phases retain their original close behavior. The fact drain and all resource releases retain the original bytes. The helper retains its pre-existing relative import of ../../packages/supervisor/src/index. Item 2b prescribes twenty consecutive dispatch-file passes after this correction. Both original prompt rulings and all seven B16 break assignments stand.

362-full-suite.log · SHA-256 6f3b916b479d0df64d30eb202a26037c6c655d2dce51305310c6dfd1e1132106

```text
 2217 pass
 2 fail
 29248 expect() calls
Ran 2219 tests across 198 files. [430.00s]
```

The first dispatch failure.

```text
ReducerError: session_closing requires phase active, found closing
 kind: "invalid_phase_precondition",

      at requirePhase (/Users/michaeldaley/builds/h3-r1/tui/packages/ledger/src/rebuild.ts:106:11)
      at reduceLedgerEvent (/Users/michaeldaley/builds/h3-r1/tui/packages/ledger/src/rebuild.ts:249:9)
      at persist (/Users/michaeldaley/builds/h3-r1/tui/packages/broker/src/runtime-broker.ts:385:5)
      at founderClose (/Users/michaeldaley/builds/h3-r1/tui/packages/broker/src/runtime-broker.ts:371:10)
      at closeOfflineBuild (/Users/michaeldaley/builds/h3-r1/tui/test/phase3b/offline.ts:77:83)
      at async close (/Users/michaeldaley/builds/h3-r1/tui/test/phase3b/transport.ts:67:19)
      at async <anonymous> (/Users/michaeldaley/builds/h3-r1/tui/test/phase3b/dispatch.test.ts:64:17)
(fail) a missed acknowledgement contains the stopped host and interrupts the session [694.72ms]
```

The second dispatch failure.

```text
ReducerError: session_closing requires phase active, found closing
 kind: "invalid_phase_precondition",

      at requirePhase (/Users/michaeldaley/builds/h3-r1/tui/packages/ledger/src/rebuild.ts:106:11)
      at reduceLedgerEvent (/Users/michaeldaley/builds/h3-r1/tui/packages/ledger/src/rebuild.ts:249:9)
      at persist (/Users/michaeldaley/builds/h3-r1/tui/packages/broker/src/runtime-broker.ts:385:5)
      at founderClose (/Users/michaeldaley/builds/h3-r1/tui/packages/broker/src/runtime-broker.ts:371:10)
      at closeOfflineBuild (/Users/michaeldaley/builds/h3-r1/tui/test/phase3b/offline.ts:77:83)
      at async close (/Users/michaeldaley/builds/h3-r1/tui/test/phase3b/transport.ts:67:19)
      at async <anonymous> (/Users/michaeldaley/builds/h3-r1/tui/test/phase3b/dispatch.test.ts:124:23)
(fail) the madv byte sender begins a checked request and refuses a closed monitor [400.68ms]
```

Both tests passed at the baseline. 070-baseline-suite.log · SHA-256 b4014b4e413a3405c6cd0240073f3d54fa8cb77c60c75f3b7c522451b27c5183. The complete original traces and the cleanup source are in 372-full-failure-evidence.log · SHA-256 f5416dc1e89940edc836bb609170fee470004829f020a7754ec051772f1f63e1, 373-close-failure-path.log · SHA-256 ce4a911aa5b0c73b0ebedc6bf047343e8181fdd08d9cce7b4ed757653b1a0d73, 374-close-order.log · SHA-256 bb1ad31bf37d56ea4a551e22a83825237a36cf2db41284b5ac04cedcb665ec0b, 375-base-caller-proof.log · SHA-256 2fe4a78223e337ccf6d0935992076fc6279edae802ece250c2ada3433380d3c9.

On resumption, the prompt checks, governed CLI, branch, HEAD, clean status, empty stash, prior report, log inventory and evidence manifest passed in logs 380–393. The MacBook reported the same harness, model family, sandbox and loaded-server state. The exact model identifier, effort and separate approval-mode field were not shown. The Founder supplied on-request. 395-cleanup-change.log · SHA-256 34ae0dafedc1b7ac2d862220f73936cfa904d1eba071fd0ecefd7f20761d7274 records the authorized diff.

Twenty dispatch runs at the correction commit. Each summary is transcribed from 404-cleanup-twenty.log · SHA-256 edfc080f4eeb67ede0468ad2539612756b77da8caec59d71f1a9f60a5ef22d3f.

Run 1: 4 pass | 0 fail | 68 expect() calls | Ran 4 tests across 1 file. [4.97s]
Run 2: 4 pass | 0 fail | 68 expect() calls | Ran 4 tests across 1 file. [4.60s]
Run 3: 4 pass | 0 fail | 68 expect() calls | Ran 4 tests across 1 file. [4.64s]
Run 4: 4 pass | 0 fail | 68 expect() calls | Ran 4 tests across 1 file. [4.65s]
Run 5: 4 pass | 0 fail | 68 expect() calls | Ran 4 tests across 1 file. [4.63s]
Run 6: 4 pass | 0 fail | 68 expect() calls | Ran 4 tests across 1 file. [4.66s]
Run 7: 4 pass | 0 fail | 68 expect() calls | Ran 4 tests across 1 file. [4.65s]
Run 8: 4 pass | 0 fail | 68 expect() calls | Ran 4 tests across 1 file. [4.72s]
Run 9: 4 pass | 0 fail | 68 expect() calls | Ran 4 tests across 1 file. [4.64s]
Run 10: 4 pass | 0 fail | 68 expect() calls | Ran 4 tests across 1 file. [4.69s]
Run 11: 4 pass | 0 fail | 68 expect() calls | Ran 4 tests across 1 file. [4.67s]
Run 12: 4 pass | 0 fail | 68 expect() calls | Ran 4 tests across 1 file. [4.63s]
Run 13: 4 pass | 0 fail | 68 expect() calls | Ran 4 tests across 1 file. [4.64s]
Run 14: 4 pass | 0 fail | 68 expect() calls | Ran 4 tests across 1 file. [4.66s]
Run 15: 4 pass | 0 fail | 68 expect() calls | Ran 4 tests across 1 file. [4.67s]
Run 16: 4 pass | 0 fail | 68 expect() calls | Ran 4 tests across 1 file. [4.66s]
Run 17: 4 pass | 0 fail | 68 expect() calls | Ran 4 tests across 1 file. [4.67s]
Run 18: 4 pass | 0 fail | 68 expect() calls | Ran 4 tests across 1 file. [4.65s]
Run 19: 4 pass | 0 fail | 68 expect() calls | Ran 4 tests across 1 file. [4.66s]
Run 20: 4 pass | 0 fail | 68 expect() calls | Ran 4 tests across 1 file. [4.67s]

### Declarations

No live call, production start, real surface, real key, configuration-folder read or process listing was used by the builder or H3 test code. The base suite exercised its isolated constant refusal at the CLI gate. Tests used signal 0 for liveness. Test cleanup could signal only its own child PID. The supervisor’s terminate frames, lifeline closes, SIGTERM/SIGKILL escalation, group containment, rollback and close operations were actions of the code under test. H3 wrote capability records only to private disposable storage roots and introduced no approval source. No request left the host except any frozen-install downloads. The Founder’s session-record check, pending breaks, push, draft PR, two-host certification, transfer and review under B31 remain with the Founder. No live run belongs to this slice.

### Command receipts

Each entry gives command, uptime, UTC start and end for a Bun command, exit status and full SHA-256. The logged wait immediately preceding each target is its admission. In the number series ending at 452, the following unoccupied numbers reserved unnecessary second waits, except 331–334, reserved for steps that stopped before the first full suite on the failed compiler check: 69, 107, 112, 128, 140, 147, 154, 161, 168, 176, 192, 199, 208, 234, 241, 248, 263, 284, 291, 298, 305, 313, 331, 332, 333, 334, 340, 361, 403, 418. Log numbers were allocated in blocks when a pre-admitted command was still waiting. The apparatus, recording and final gates after this inventory are indexed in the final report.

- 091-open-build-log.log · h3_open · 6:57  2 users, load averages: 2.24 2.34 2.32 · — · Exit status: 0 · 1427fd503967f27c9d4d75860a069043ccf15cccf7f14ae8f5d9cc96127e4c7c
- 092-stage-opening.log · git -C tui add docs/verification/phase-3b-h3-build-log.md · 6:57  2 users, load averages: 2.12 2.31 2.31 · — · Exit status: 0 · 0823348246698d929b76c669e7152af6871deb4a7623ed3c1ffe7da00409687b
- 093-opening-message.log · h3_message opening · 6:57  2 users, load averages: 2.12 2.31 2.31 · — · Exit status: 0 · 4f78ffdca940836d6f55f26f4f1e9ef43cdf953de309dfc581136bc63c9592a9
- 094-opening-check.log · h3_check_message opening · 6:57  2 users, load averages: 1.95 2.27 2.30 · — · Exit status: 0 · 9046d8fafbf44d5e629e936a50bb539182ace46c257fed6e718189f5a7bac33e
- 095-opening-content.log · sed -n 72,108p tui/docs/verification/phase-3b-h3-build-log.md · 6:57  2 users, load averages: 1.95 2.27 2.30 · — · Exit status: 0 · a89163224beec332a22cb466a55899c5bf97f7010f2eaec7d6ded4efbdc9b305
- 096-commit-opening.log · git -C tui commit -F /private/tmp/h3-builder.gQ5RzhNk/opening.txt · 6:57  2 users, load averages: 1.87 2.25 2.29 · — · Exit status: 0 · 8f81b32e96299430c9ccd1d9ff0757897a1a317aae710657af266d8725f71f5c
- 097-opening-head.log · git -C tui log -1 --format=%H\ %P\ %s · 6:57  2 users, load averages: 1.87 2.25 2.29 · — · Exit status: 0 · 5ce3f19de19ec96f039bbc8dd2cc21b2def8532388763cfc24425f47a81c9169
- 098-r1-interfaces.log · h3_r1_interfaces · 6:57  2 users, load averages: 2.05 2.28 2.30 · — · }Exit status: 0 · 76a46d89d566f9d4414ca2fa252be660bcdd2faaa6e9f3f8295918aa9b34f9a5
- 099-r1-terminator.log · h3_r1_code · 6:58  2 users, load averages: 2.13 2.28 2.30 · — · Exit status: 0 · 5a8ead3debee903805ca97ceeabc37a30b4cedc5b3c17adc6fe038e85defc684
- 100-r1-fixtures.log · h3_shared · 6:59  2 users, load averages: 2.78 2.43 2.35 · — · Exit status: 0 · 9110f9f74c050ac384f4ebb87ca436661b2033ff11b96ee3739dc58bf7e58e4e
- 101-row-type.log · sed -n 8,22p tui/packages/ledger/src/ledger.ts · 6:59  2 users, load averages: 3.01 2.50 2.37 · — · Exit status: 0 · 73b51a567f54c9a399a1fd7b70f46dce96f68143227cf216cd88540c27774aaf
- 102-export-context.log · sed -n 543,570p tui/packages/supervisor/src/build.ts · 6:59  2 users, load averages: 2.93 2.49 2.37 · — · Exit status: 0 · 8a1da2a2038b94d9ca45d4ef808d4582fcdb9d15538ad7302de3d8d5d27b01ec
- 103-r1-tests.log · h3_r1_cases · 7:00  2 users, load averages: 2.05 2.33 2.32 · — · Exit status: 0 · 4e0460946549cb7eb7288cf2a14b8a6044e0920574f5013924a5fb78906503bc
- 104-wait-helper.log · h3_wait_helper · 7:00  2 users, load averages: 1.89 2.28 2.30 · — · Exit status: 0 · 55b2bfe47647544630ed6129c7c6d1700ae91dee64043c233c9ac631eafd5be5
- 105-r1-runtime.log · h3_timed h3_runtime_check · 7:16  up 9 days, 22:44, 2 users, load averages: 2.01 2.31 2.24 · Tue Dec  1 12:16:44 UTC 2026 to Tue Dec  1 12:16:45 UTC 2026 · Exit status: 0 · 665b3051ee0b8d274757af61739f31246b7d364967065f4dc51666fcdef3df8a
- 106-r1-wait.log · h3_wait_for_load · 7:16  up 9 days, 22:44, 2 users, load averages: 2.01 2.31 2.24 · — · Exit status: 0 · bd132d29c36dcb63dcf7f50d72fad1f1516a90a79b7de00ad997464a3c81efc3
- 108-r1-targets.log · h3_timed h3_pinned bun test test/phase3b/h3-founder-close.test.ts packages/supervisor/test/h3-termination.test.ts test/phase3a/harness-separation.test.ts · 7:17  up 9 days, 22:45, 1 user, load averages: 1.73 2.17 2.19 · Tue Dec  1 12:17:45 UTC 2026 to Tue Dec  1 12:18:09 UTC 2026 · Exit status: 0 · 2129d2f828946367815a6914ea00705d8c494b9eb63b0a69ed56e28189ce1c10
- 109-r1-types.log · h3_timed bunx tsc --noEmit · 7:18  up 9 days, 22:45, 1 user, load averages: 2.67 2.34 2.25 · Tue Dec  1 12:18:22 UTC 2026 to Tue Dec  1 12:18:26 UTC 2026 · Exit status: 0 · 6fdb0da56ce443350ee15893ce9ecddf45412ee4a352012be59fe4df52a925ee
- 110-r1-review.log · h3_r1_review · 7:18  1 user, load averages: 2.70 2.36 2.26 · — · Exit status: 0 · 1face4378b80f4b5a3e72fdf2bd8074e795d64cf6ea91901f1ac262663ae6182
- 111-r1-existing-wait.log · h3_wait_for_load · 7:18  up 9 days, 22:46, 1 user, load averages: 2.82 2.41 2.28 · — · Exit status: 0 · 1f2e0030808e728ca00ebf82c3c2fbc4e2059b62dbbaecda36cad4296bcbee70
- 113-r1-existing.log · h3_timed bun test test/phase3b/child-end.test.ts test/phase3b/malformed-host.test.ts test/phase3b/producer.test.ts · 7:22  up 9 days, 22:50, 1 user, load averages: 1.66 2.15 2.19 · Tue Dec  1 12:22:28 UTC 2026 to Tue Dec  1 12:22:39 UTC 2026 · Exit status: 0 · 8c15b1c67dd1dfb693b639dfd9b997b11044f38893e75ad8e9a66ff4db2ac071
- 114-r1-message.log · h3_message r1 · 7:19  1 user, load averages: 2.62 2.38 2.27 · — · Exit status: 0 · 1799cb34fa1b5bbb5ed8a5e06b596a0a078763739ba5d51c781f05a5faaae1d3
- 115-r1-stage.log · Full command at the head of this log · 7:19  1 user, load averages: 2.89 2.45 2.29 · — · Exit status: 0 · bdb51fd56701ecb50043c2c607a9b881b9d5fb2733c0ed97c51b5c3e7b11e5a5
- 116-r1-check.log · h3_check_message r1 · 7:19  1 user, load averages: 2.89 2.45 2.29 · — · Exit status: 0 · c0c83941da1ab228b0de9e3759d8a557e415c7f63a5766b2369febc6ebc9b908
- 117-break-helpers.log · h3_break_helpers · 7:19  1 user, load averages: 2.63 2.41 2.28 · — · Exit status: 0 · bf91dc3997151d321972edec65080f41aa9255f27ad212303d818b01ab534d2c
- 118-r1-commit.log · git -C tui commit -F /private/tmp/h3-builder.gQ5RzhNk/r1.txt · 7:22  1 user, load averages: 1.97 2.18 2.20 · — · Exit status: 0 · 6bf7ba86e384bc45a5594c569c6dc62f50c610650ca1edbada4d3d1237a3c032
- 119-r1-head.log · git -C tui log -1 --format=%H\ %P\ %s · 7:22  1 user, load averages: 1.97 2.18 2.20 · — · Exit status: 0 · 8b522c5a877a943be7515a67c358768622d35414b7e361b0e05f3de0e5c2391a
- 120-r1-assertions.log · Full command at the head of this log · 7:22  1 user, load averages: 1.97 2.18 2.20 · — · Exit status: 0 · 4ef227b7bc149e324b6ea569dab9eaf92959eda548f5d25054c1c097e2656d5b
- 121-r1-break-dispositions.log · h3_r1_disposition · 7:23  1 user, load averages: 1.91 2.16 2.19 · — · Exit status: 0 · 87ac126653ecffeba842c17d23361b13fa4b10f372f51eb2f5c800f14bcc50ea
- 122-r2-interfaces.log · h3_r2_setup · 7:23  1 user, load averages: 2.58 2.30 2.24 · — · Exit status: 1 · 9aa3ecc91cb196430e78dcf370fe20daa8658d1f33e408588918c7a0911179be
- 123-r2-composition.log · h3_r2_code · 7:24  1 user, load averages: 2.27 2.25 2.23 · — · Exit status: 0 · d4cd34c73a865b51ff1070a3fd9e9d88b59d14c78459f19e63bd0b6194267587
- 124-r2-direct-tests.log · h3_r2_direct · 7:24  1 user, load averages: 1.86 2.15 2.19 · — · Exit status: 0 · fca3d2725a949aba0974e2934cc6f1a6896be37c90e58e444ba1eb82f25910ef
- 125-r2-child-stand-in.log · h3_r2_failures · 7:25  1 user, load averages: 2.54 2.31 2.25 · — · Exit status: 0 · 894944f298132c456c0fa4677767b6958035c59d0b30ddfaaecdcbd9f6bff04a
- 126-r2-runtime.log · h3_timed h3_runtime_check · 7:26  up 9 days, 22:53, 1 user, load averages: 1.66 2.06 2.16 · Tue Dec  1 12:26:18 UTC 2026 to Tue Dec  1 12:26:18 UTC 2026 · Exit status: 0 · 52ad5df42cb1887412867da9c40844c092797b8cdb79bcf5b5aafdf0ba57bf4b
- 127-r2-wait.log · h3_wait_for_load · 7:26  up 9 days, 22:53, 1 user, load averages: 1.66 2.06 2.16 · — · Exit status: 0 · 8fb6a41265225579806675f52ca5a4820563983dfe40ac61b05a637c6d0854c4
- 129-r2-targets.log · h3_timed h3_pinned bun test test/phase3b/h3-composition-failures.test.ts test/phase3b/h3-close-active.test.ts · 7:26  up 9 days, 22:53, 1 user, load averages: 1.66 2.06 2.16 · Tue Dec  1 12:26:18 UTC 2026 to Tue Dec  1 12:26:34 UTC 2026 · Exit status: 0 · 8fb99cdc781deadf37b5a96990f214555adf260f9f2b77270b6a11897eb783b9
- 130-r2-types.log · h3_timed bunx tsc --noEmit · 7:32  up 9 days, 22:59, 1 user, load averages: 2.54 2.09 2.11 · Tue Dec  1 12:32:04 UTC 2026 to Tue Dec  1 12:32:08 UTC 2026 · Exit status: 0 · 3db4046e715b39827407f7a65892107e2554aa0e514f792634e2288e4d263566
- 131-r2-stage.log · Full command at the head of this log · 7:32  1 user, load averages: 2.49 2.11 2.12 · — · Exit status: 0 · 0a8e84478bcbcd03e63bb64ab138dbad5b9eca994fd55732909367e46ecda1bc
- 132-r2-message.log · h3_message r2 · 7:32  1 user, load averages: 2.49 2.11 2.12 · — · Exit status: 0 · fc7554d6a30948d9065f36f80defdd29bad22c61d562507b714fa55dd8adcd11
- 133-r2-check.log · h3_check_message r2 · 7:32  1 user, load averages: 2.49 2.11 2.12 · — · Exit status: 0 · a1788b44e0360dad2945fdf55ddae65c753888f502a9ff9c861c7cb983b24292
- 134-r2-commit.log · git -C tui commit -F /private/tmp/h3-builder.gQ5RzhNk/r2.txt · 7:32  1 user, load averages: 2.45 2.11 2.12 · — · Exit status: 0 · 4c9436c0a9b2298ef4a8c644a0d9cd696627e26178aa1f6b7f346e08b2da747d
- 135-r2-head.log · git -C tui log -1 --format=%H\ %P\ %s · 7:32  1 user, load averages: 2.45 2.11 2.12 · — · Exit status: 0 · 1c9d5f54745b748f46f224c23efa22f33092561aa4c5f59bb2089ea8df010db8
- 136-r2-break-setup.log · h3_setup_r2_breaks · 7:33  1 user, load averages: 2.39 2.15 2.13 · — · Exit status: 0 · d7b8de976035bee9fa7330f0fd521130010ede012168f8763ad8185b63e24f81
- 137-break-1c-diff.log · python3 /private/tmp/h3-builder.gQ5RzhNk/r2-break.py 1c · 7:33  1 user, load averages: 2.09 2.10 2.12 · — · Exit status: 0 · 90f018192514fdc3770b18755d1f95a245a8245080827b577335e484d505d5cb
- 138-break-1c-runtime.log · h3_timed h3_runtime_check · 7:33  up 9 days, 23:01, 1 user, load averages: 1.85 2.05 2.10 · Tue Dec  1 12:33:57 UTC 2026 to Tue Dec  1 12:33:57 UTC 2026 · Exit status: 0 · 698ca08401424f592566331e15ab17fc90777d7bae2933c7cd20f8032578be64
- 139-break-1c-wait.log · h3_wait_for_load · 7:33  up 9 days, 23:01, 1 user, load averages: 1.85 2.05 2.10 · — · Exit status: 0 · 972f24f51efbaea0771a0c2b30b552ecb07e68d1962c09ce6f05292d5b833825
- 141-break-1c-test.log · h3_timed h3_pinned bun test test/phase3b/h3-close-active.test.ts · 7:33  up 9 days, 23:01, 1 user, load averages: 1.85 2.05 2.10 · Tue Dec  1 12:33:58 UTC 2026 to Tue Dec  1 12:34:13 UTC 2026 · Exit status: 1 · 92c076e094ffb2a92f3b4d0094fec271fdb90e4a6109a883b4e64096f94e9905
- 142-break-1c-restore.log · h3_restore apps/madbridge/src/tui/live/composition.ts · 7:34  1 user, load averages: 1.60 1.98 2.07 · — · Exit status: 0 · 92a247d4dccd5bfce877dc172cc3f1e6f6dd8965dec491fdbd0f4e2cf35a4f82
- 143-break-1c-assertion.log · h3_confirm · 7:34  1 user, load averages: 1.60 1.98 2.07 · — · Exit status: 0 · 1cd60894f2ab8815e1166c88ad74917d483dc146a372fccda451c37b54efaf85
- 144-break-1d-diff.log · python3 /private/tmp/h3-builder.gQ5RzhNk/r2-break.py 1d · 7:34  1 user, load averages: 1.60 1.98 2.07 · — · Exit status: 0 · 09a4ea176af0a14228d53230272d14fc4b1ab7955e12c9db2f25cf6423371d33
- 145-break-1d-runtime.log · h3_timed h3_runtime_check · 7:34  up 9 days, 23:01, 1 user, load averages: 1.60 1.98 2.07 · Tue Dec  1 12:34:15 UTC 2026 to Tue Dec  1 12:34:16 UTC 2026 · Exit status: 0 · faa2d502d6ce935f788b5a13a6982f97a417b14b1c8735698761e5e31906334d
- 146-break-1d-wait.log · h3_wait_for_load · 7:34  up 9 days, 23:01, 1 user, load averages: 1.60 1.98 2.07 · — · Exit status: 0 · 7bf4e6e3355579c46347445c491493aa3fec347d88d679c1f05483859d561cde
- 148-break-1d-test.log · h3_timed h3_pinned bun test test/phase3b/h3-close-active.test.ts · 7:34  up 9 days, 23:01, 1 user, load averages: 1.60 1.98 2.07 · Tue Dec  1 12:34:16 UTC 2026 to Tue Dec  1 12:34:36 UTC 2026 · Exit status: 1 · 6bf476d89ffe83c1843ee70bfcc8df80b68943cfdfef6f9b70a2d5a8456e4552
- 149-break-1d-restore.log · h3_restore apps/madbridge/src/tui/live/composition.ts · 7:34  1 user, load averages: 1.67 1.97 2.06 · — · Exit status: 0 · 2da7d2e0d0aa453374640156ca85c3fa9c81f6239f4ab43106207ebec2a48d85
- 150-break-1d-assertion.log · h3_confirm · 7:34  1 user, load averages: 1.67 1.97 2.06 · — · Exit status: 0 · f8460bf465b8c8624e3f363bc416ddfb96ad4b6779af026cd1da571fe3d806a1
- 151-break-1e-diff.log · python3 /private/tmp/h3-builder.gQ5RzhNk/r2-break.py 1e · 7:34  1 user, load averages: 1.67 1.97 2.06 · — · Exit status: 0 · 2a2d3bf776dfbac8df52bd464df0c5046f219cb96c02681f57394fe529a6916b
- 152-break-1e-runtime.log · h3_timed h3_runtime_check · 7:34  up 9 days, 23:02, 1 user, load averages: 1.61 1.95 2.06 · Tue Dec  1 12:34:39 UTC 2026 to Tue Dec  1 12:34:39 UTC 2026 · Exit status: 0 · 742fcc25591a4d812d4ccc706af22404778d636162ab652b57b07c23307c4ee7
- 153-break-1e-wait.log · h3_wait_for_load · 7:34  up 9 days, 23:02, 1 user, load averages: 1.61 1.95 2.06 · — · Exit status: 0 · b19ab274b6dafc0e2c51e2a3b1a1749a8b99459ed64cee8bb72eb0a3008c5734
- 155-break-1e-test.log · h3_timed h3_pinned bun test test/phase3b/h3-close-active.test.ts · 7:34  up 9 days, 23:02, 1 user, load averages: 1.61 1.95 2.06 · Tue Dec  1 12:34:39 UTC 2026 to Tue Dec  1 12:35:00 UTC 2026 · Exit status: 1 · b0bc9b251837edbed339134215fdfdfab9811e62b1159127c0f73c9b8f5f88fe
- 156-break-1e-restore.log · h3_restore apps/madbridge/src/tui/live/composition.ts · 7:35  1 user, load averages: 1.80 1.98 2.07 · — · Exit status: 0 · c5cb0b556208528d385fd014941d1e5c2bfbfc8fe7938cf25f8243098a4cb339
- 157-break-1e-assertion.log · h3_confirm · 7:35  1 user, load averages: 1.80 1.98 2.07 · — · Exit status: 0 · d6a62c5184706113a3d24de999623a97b0f0174d6ef9b356775c7299bd6ce2fb
- 158-break-1f-diff.log · python3 /private/tmp/h3-builder.gQ5RzhNk/r2-break.py 1f · 7:35  1 user, load averages: 1.80 1.98 2.07 · — · Exit status: 0 · 56d2b2bcf44eb7398c3fa91d96be8ea23e27f8dc476a354c87e178de48bf72cd
- 159-break-1f-runtime.log · h3_timed h3_runtime_check · 7:35  up 9 days, 23:02, 1 user, load averages: 1.68 1.95 2.05 · Tue Dec  1 12:35:11 UTC 2026 to Tue Dec  1 12:35:11 UTC 2026 · Exit status: 0 · f1624f4bfe53401820d67f4f5a2494b915d1905da9b6e7638effce310d208a49
- 160-break-1f-wait.log · h3_wait_for_load · 7:35  up 9 days, 23:02, 1 user, load averages: 1.68 1.95 2.05 · — · Exit status: 0 · c080566273081e650e41062b4be0838beb0084f4500628bbe368111f6b96df69
- 162-break-1f-test.log · h3_timed h3_pinned bun test test/phase3b/h3-composition-failures.test.ts · 7:35  up 9 days, 23:02, 1 user, load averages: 1.68 1.95 2.05 · Tue Dec  1 12:35:11 UTC 2026 to Tue Dec  1 12:35:12 UTC 2026 · Exit status: 1 · 7877ea67cf65e332959c1b257054e1403711d5f24d3639a73a412e866786e442
- 163-break-1f-restore.log · h3_restore apps/madbridge/src/tui/live/composition.ts · 7:35  1 user, load averages: 1.68 1.95 2.05 · — · Exit status: 0 · f9c3fd021a6720828d6f7181913ad01b04fbfdbf3681c227e790850f75e63763
- 164-break-1f-assertion.log · h3_confirm · 7:35  1 user, load averages: 1.68 1.95 2.05 · — · Exit status: 0 · fa2d3a546e67466cb356d1cef0a34693b62bb67775f84453bb42d6e0581b82c9
- 165-break-1g-diff.log · python3 /private/tmp/h3-builder.gQ5RzhNk/r2-break.py 1g · 7:35  1 user, load averages: 1.68 1.95 2.05 · — · Exit status: 0 · 2cf78120c468af2647d7a9cbc4bf0ad17dd26fb7eb8be79e20a5e5e82efdde71
- 166-break-1g-runtime.log · h3_timed h3_runtime_check · 7:35  up 9 days, 23:02, 1 user, load averages: 1.63 1.93 2.05 · Tue Dec  1 12:35:15 UTC 2026 to Tue Dec  1 12:35:15 UTC 2026 · Exit status: 0 · 5a872e17422a7b1c32f5c8445876261d46ee3f0f92b8a3478787696e471ecef1
- 167-break-1g-wait.log · h3_wait_for_load · 7:35  up 9 days, 23:02, 1 user, load averages: 1.63 1.93 2.05 · — · Exit status: 0 · 595a53b1c02f68f343daffde439714e599d5445e5d47aa97af66540406013446
- 169-break-1g-test.log · h3_timed h3_pinned bun test test/phase3b/h3-composition-failures.test.ts · 7:35  up 9 days, 23:02, 1 user, load averages: 1.63 1.93 2.05 · Tue Dec  1 12:35:15 UTC 2026 to Tue Dec  1 12:35:16 UTC 2026 · Exit status: 1 · 4728d059235911bbbbaac82331e8a913e1a34d0405db1d657b9333efbf923108
- 170-break-1g-restore.log · h3_restore apps/madbridge/src/tui/live/composition.ts · 7:35  1 user, load averages: 1.63 1.93 2.05 · — · Exit status: 0 · e6651c87926a6fcb6615400e745daa77390719679e949968a67b2e22b4d80677
- 171-break-1g-assertion.log · h3_confirm · 7:35  1 user, load averages: 1.63 1.93 2.05 · — · Exit status: 0 · e349585d54561644714e3b619ee436cff614913ffac86c8b86df776912dbe430
- 172-r3-client-shape.log · sed -n 700,720p tui/packages/broker/test/in-process-client.test.ts · 7:34  1 user, load averages: 1.71 2.01 2.08 · — · Exit status: 0 · fbc9de236cdfc97f4fdc2e76b1fb511dc20c66ce82c73765717dfea21787588c
- 173-r3-refusal.log · h3_pty_changes · 7:35  1 user, load averages: 1.88 1.96 2.05 · — · Exit status: 0 · 1d9bee4670bd435bf8ccb679dc8a46d2d8544b0c5ddd12417ce98cf43f6cb473
- 174-r3-runtime.log · h3_timed h3_runtime_check · 7:41  up 9 days, 23:09, 1 user, load averages: 2.71 2.47 2.26 · Tue Dec  1 12:41:26 UTC 2026 to Tue Dec  1 12:41:27 UTC 2026 · Exit status: 0 · dcc867d8d641805e75798b494f4c1bd8f7cd1661b7da6d019b46db20a3dc2674
- 175-r3-wait.log · h3_wait_for_load · 7:41  up 9 days, 23:09, 1 user, load averages: 2.71 2.47 2.26 · — · Exit status: 0 · e1ec338d2b616242faacb3fd4ab9601a9154ff8974e1564e301d710155fdcbf2
- 177-r3-targets.log · h3_timed h3_pinned bun test test/phase3b/h3-pty-terminate.test.ts packages/broker/test/in-process-client.test.ts · 7:48  up 9 days, 23:16, 1 user, load averages: 1.96 2.74 2.56 · Tue Dec  1 12:48:57 UTC 2026 to Tue Dec  1 12:48:59 UTC 2026 · Exit status: 0 · b7c4497f3ec151d258524366e8ce51b380edb0de22d5cb34579b8fb7666c4822
- 178-r3-stage.log · Full command at the head of this log · 7:41  1 user, load averages: 2.89 2.53 2.28 · — · Exit status: 0 · 1521d2ecc5a22cfb54889ed29f9a5f27eb98f2f8c3c61a9c312600a9c054921c
- 179-r3-message.log · h3_message r3 · 7:41  1 user, load averages: 2.89 2.53 2.28 · — · Exit status: 0 · c8e521547aec0e9ca6beb543ddc328afec20aa4d0e1b7e6fbe8d24ed8c976319
- 180-r3-check.log · h3_check_message r3 · 7:41  1 user, load averages: 2.89 2.53 2.28 · — · Exit status: 0 · fc081e48ee8ad8e250ac7bde5c591658c2cd6fe2319c0f57d981b72fc68588ec
- 181-prbody-interface.log · rg -n -A18 prbody\\\)\|MODE.\*prbody\|Usage:.\*prbody tui/.github/scripts/attribution-shape-check.sh · 7:42  1 user, load averages: 5.27 3.17 2.53 · — · Exit status: 0 · 4800804c123f0b3eb5a5f195297f8d72f77e3ede58f25d5cd9cde8e6899a8749
- 182-stage-diff.log · git -C tui diff --cached -- packages/broker/src/in-process-client.ts packages/broker/test/in-process-client.test.ts · 7:43  1 user, load averages: 4.74 3.26 2.58 · — · Exit status: 0 · 18c42ec43080c2ca68b8d81a5d8a82abd5e7921d2dc334dcf6afa04fc3347e61
- 183-render-interfaces.log · h3_view_interfaces · 7:43  1 user, load averages: 4.11 3.21 2.58 · — · Exit status: 0 · 652a9fb9132bbea2e6257e4a2dc4a718efbb4c23bfe01f8f3087bf46f9b98c36
- 184-path-verifier.log · h3_verify_tool · 7:44  1 user, load averages: 2.28 2.89 2.52 · — · Exit status: 0 · 23b7592bc0d9eb68c0be831f1dea069478dea9fb2434b347db7f16edc5a8e110
- 185-r3-break-setup.log · h3_setup_r3_breaks · 7:46  1 user, load averages: 2.98 2.92 2.56 · — · Exit status: 0 · 25eee9a08af1233fd8d01624b18c2b128c391ff6dfe5efd7e5e0db1b073b9992
- 186-task-detail.log · h3_review · 7:48  1 user, load averages: 1.96 2.74 2.56 · — · Exit status: 0 · 47e09c9cff1723cdcb1d060ccb488dadd02b28f32586d3c06d22f7ddc5ff6644
- 187-r3-commit.log · git -C tui commit -F /private/tmp/h3-builder.gQ5RzhNk/r3.txt · 7:49  1 user, load averages: 1.98 2.70 2.55 · — · Exit status: 0 · 3c9f0bdb12ab460e001e388b39890ab7f4e61285bbf83468430d536fecef5640
- 188-r3-head.log · git -C tui log -1 --format=%H\ %P\ %s · 7:49  1 user, load averages: 1.98 2.70 2.55 · — · Exit status: 0 · b0607de97be03615f443aab45e6d4ecccb84683c383edb3d3e1e08dca0413c2a
- 189-break-2a.log · python3 /private/tmp/h3-builder.gQ5RzhNk/r3-break.py 2a · 7:49  1 user, load averages: 1.61 2.59 2.51 · — · Exit status: 0 · 47571282f8b20f96ea39b31b4871d8d62cc80f401b9bf2d5dddbc9a159acbcff
- 190-runtime-2a.log · h3_timed h3_runtime_check · 7:49  up 9 days, 23:17, 1 user, load averages: 1.56 2.56 2.50 · Tue Dec  1 12:49:31 UTC 2026 to Tue Dec  1 12:49:32 UTC 2026 · Exit status: 0 · 7ad04b0afc59d72e88069d0c3722eea0f9ca7c06655b9dc6a88585d416acd13a
- 191-wait-2a.log · h3_wait_for_load · 7:49  up 9 days, 23:17, 1 user, load averages: 1.56 2.56 2.50 · — · Exit status: 0 · fb8aceb4f10b9b0633aad1fdeeb80860ad0c3553b4b8ab1bd00189bf0a5c3f8e
- 193-target-2a.log · h3_timed h3_pinned bun test test/phase3b/h3-pty-terminate.test.ts · 7:49  up 9 days, 23:17, 1 user, load averages: 1.56 2.56 2.50 · Tue Dec  1 12:49:32 UTC 2026 to Tue Dec  1 12:49:33 UTC 2026 · Exit status: 1 · 867c250d0d278afae69421f3b1169e0043b4834b63b98262a9a2db7decc9c637
- 194-restore-2a.log · h3_restore packages/broker/src/in-process-client.ts · 7:49  1 user, load averages: 1.56 2.56 2.50 · — · Exit status: 0 · f90bc483919b71371428acbe535699964cd1b904d8ed37ef92f83040f58140c4
- 195-verify-2a.log · rg -n -e \^\\\(pass\\\) -e \^\\\(fail\\\) -e expect\\\(.\*\\.result\\\) -e Expect.\*Equal logs/193-target-2a.log · 7:49  1 user, load averages: 1.56 2.56 2.50 · — · Exit status: 0 · 179b0a856777a708bfb8f09374e04643ab2ab5fdd4aee70be51648f6fb5619f9
- 196-break-2b.log · python3 /private/tmp/h3-builder.gQ5RzhNk/r3-break.py 2b · 7:49  1 user, load averages: 1.56 2.56 2.50 · — · Exit status: 0 · 5d5daa10b1b9349d0fb035d9ee8eb55c3f63bda6cd790bc6a29c38f3e621a948
- 197-runtime-2b.log · h3_timed h3_runtime_check · 7:49  up 9 days, 23:17, 1 user, load averages: 1.51 2.54 2.49 · Tue Dec  1 12:49:36 UTC 2026 to Tue Dec  1 12:49:36 UTC 2026 · Exit status: 0 · 487f1c8829e0b796a4783a90de26e7b33d84e27e08c7c9be16584449edbe1c5e
- 198-wait-2b.log · h3_wait_for_load · 7:49  up 9 days, 23:17, 1 user, load averages: 1.51 2.54 2.49 · — · Exit status: 0 · 80104a889154573ff30d7c6d435931e1603e65bffccaad392fe72b89c61da401
- 200-target-2b.log · h3_timed h3_pinned bun test test/phase3b/h3-pty-terminate.test.ts · 7:49  up 9 days, 23:17, 1 user, load averages: 1.51 2.54 2.49 · Tue Dec  1 12:49:36 UTC 2026 to Tue Dec  1 12:49:37 UTC 2026 · Exit status: 1 · 5697b7ad624fa5f6b1c88ae8ce42a5d7a2bee410c8ba834eff25b2e30c1d4e28
- 201-restore-2b.log · h3_restore packages/broker/src/in-process-client.ts · 7:49  1 user, load averages: 1.51 2.54 2.49 · — · Exit status: 0 · 9dff7a585a58c6731bdbf4758d4de0362f89b7cb1ef38d357a7b34965d000aa6
- 202-verify-2b.log · rg -n -e \^\\\(pass\\\) -e \^\\\(fail\\\) -e expect\\\(.\*\\.result\\\) -e Expect.\*Equal logs/200-target-2b.log · 7:49  1 user, load averages: 1.51 2.54 2.49 · — · Exit status: 0 · a70dfd3fd972b2f50946d1072caeef9354e81a35624aba3d38b6d59f8f4e6909
- 203-r4-inputs.log · h3_inputs · 7:49  1 user, load averages: 1.51 2.54 2.49 · — · Exit status: 0 · bc096d01ef3969b0610d6c7ad02fdfa36170184e8d1db8b6df8a6f9dc43c12b8
- 204-render-input.log · h3_render_input · 7:49  1 user, load averages: 1.98 2.59 2.51 · — · Exit status: 0 · bb1131383d9ab60edce4ad8fa3580a0fa4642911d8a7fb33a48b903a37f782a0
- 205-r4-test-file.log · h3_write_r4 · 7:50  1 user, load averages: 2.11 2.58 2.51 · — · Exit status: 0 · 344688ad9d1dffdd76e7e1d283272c7632fe99b3c040ecb74f9ca454fbfa5013
- 206-r4-runtime.log · h3_timed h3_runtime_check · 7:53  up 9 days, 23:20, 1 user, load averages: 3.17 2.62 2.52 · Tue Dec  1 12:53:22 UTC 2026 to Tue Dec  1 12:53:23 UTC 2026 · Exit status: 0 · 1a8199604f6fa3eec05f8f525e8f454b1d59d557099ab479412616faf39a2a5c
- 207-r4-wait.log · h3_wait_for_load · 7:53  up 9 days, 23:20, 1 user, load averages: 3.17 2.62 2.52 · — · Exit status: 0 · d01a872da369691a94e12e2ee452602aa8690884f44e84150d09d0702d7fa153
- 209-r4-targets.log · h3_timed h3_pinned bun test apps/madbridge/test/h3-governance.test.tsx · 7:58  up 9 days, 23:25, 1 user, load averages: 1.96 2.57 2.55 · Tue Dec  1 12:58:23 UTC 2026 to Tue Dec  1 12:58:23 UTC 2026 · Exit status: 0 · 4355b174c33ff6d484bf1046410ccce93b6661424c04110d9ffc439ef1e0491d
- 210-stage-r4.log · git -C tui add apps/madbridge/test/h3-governance.test.tsx · 7:53  1 user, load averages: 2.83 2.56 2.50 · — · Exit status: 0 · 2d0c2157a67ac1adbe18ef9f2ac3211fc3dab716d8213f2e7ed1a89620a7fec0
- 211-message-r4.log · h3_message r4 · 7:53  1 user, load averages: 2.83 2.56 2.50 · — · Exit status: 0 · 117f378caa580f9a7ad19de4f5007ec77ece7da0e01a0a824a4e6f8cabb968ac
- 212-trailers-r4.log · h3_check_message r4 · 7:53  1 user, load averages: 2.83 2.56 2.50 · — · Exit status: 0 · 2edeceb2818f2de3ce87f7a8499c0de6033528edb8b592c317a43edba6c28cd3
- 213-r5-r6-source.log · h3_arch_inputs · 7:53  1 user, load averages: 3.10 2.65 2.53 · — · Exit status: 0 · 8141cfd20e224c60f044968644ec638013d36427b47bcbd36c48f10a7299d4b7
- 214-entry-review.log · h3_entry_review · 7:53  1 user, load averages: 3.32 2.71 2.55 · — · Exit status: 0 · bf6af2c718f0e9e2f50cd6c192ccbbf5d909ec3c9340acf3fdd9cf670b7f1fdf
- 215-r6-fixture-inputs.log · h3_more_r6 · 7:54  1 user, load averages: 3.27 2.72 2.56 · — · Exit status: 0 · 252a36c04f39ab051663c18b227138b342029adc22a79726fd82aa9bd51130ad
- 216-record-inputs.log · h3_docs_inputs · 7:54  1 user, load averages: 3.39 2.76 2.58 · — · Exit status: 0 · 769e35e387436b1412f601ace896c2d409578977e14b048c604b67b6147c5da1
- 217-containment-review.log · h3_inspect_close · 7:54  1 user, load averages: 3.44 2.78 2.58 · — · Exit status: 0 · 61e2f334dfad2770ac0057e4ddef2577b5e48f9ef3d542dee030792ff7ccb358
- 218-ladder-timing.log · h3_ladder_timing · 7:54  1 user, load averages: 3.48 2.80 2.59 · — · Exit status: 0 · cc09e108d595705e6451a8ca183e12a5573575599db4271337e5cb7e3f6689c4
- 219-fixture-scope.log · h3_scope_check · 7:54  1 user, load averages: 3.66 2.86 2.61 · — · Exit status: 0 · 23a50d88238141ab54cbb2a18d12e09776eee7830a36a7bdc07f17480e36ceed
- 220-bypass-timing.log · sed -n 1040,1264p tui/packages/broker/src/pty-host-supervisor.ts · 7:54  1 user, load averages: 3.76 2.89 2.63 · — · Exit status: 0 · 5851aeec57347b1eaf68337f8d76d9f2cb8ee109d87fc59d3a227f2f16e24305
- 221-comparison-input.log · h3_list_format · 7:55  1 user, load averages: 3.24 2.83 2.61 · — · Exit status: 0 · cefe165f16b3ef9e0b5641b09fe4d075ef54be014a0cada1a62e29a85ced4fa4
- 222-comparison-tool.log · h3_compare_tool · 7:55  1 user, load averages: 2.95 2.79 2.60 · — · Exit status: 0 · 7f1509151f9ac23376ca2d163e66306293023babdad44f692b4df70dfab3828f
- 223-importer-patterns.log · h3_scan_review · 7:55  1 user, load averages: 3.15 2.86 2.63 · — · Exit status: 0 · c63d3fb69011740cc1ed964c2e6a25e95cce952751446057cb02a2c7458114e9
- 224-importer-check-tool.log · h3_import_tool · 7:56  1 user, load averages: 3.23 2.91 2.66 · — · Exit status: 0 · f483ff8efcc6f9584646ed3046007b82f1483c0a21796f396a0d5bc17e7491f7
- 225-render-runtime.log · h3_r4_compare_jsx · 7:56  1 user, load averages: 2.82 2.83 2.63 · — · Exit status: 0 · a97cde8421f495f52427a8fe3940a38c19f6e21d2c028aa94398610fe5b94bb2
- 226-closing-input.log · h3_record_layout · 7:56  1 user, load averages: 2.83 2.84 2.64 · — · Exit status: 0 · d9d00e8718d25fc92a5981b22db42879e263f414bb33b30c3d5649def26556fa
- 227-quotation-tool.log · h3_quote_tool · 7:57  1 user, load averages: 2.38 2.71 2.60 · — · Exit status: 0 · a3e20aa3ca9186ed4e5a7a589ff571f1b6769b07d78254bdd1133348ab4b7513
- 228-hardening-terms.log · h3_requirement_text · 7:58  1 user, load averages: 1.96 2.57 2.55 · — · Exit status: 0 · af3face4fc24629e31b57cfa7fc10ebe7156a20c743e9370102cdf69a7e2b27f
- 229-r4-commit.log · git -C tui commit -F /private/tmp/h3-builder.gQ5RzhNk/r4.txt · 7:58  1 user, load averages: 1.81 2.52 2.54 · — · Exit status: 0 · 4538b05a319b1369fc0cc7074d0aa33316fb163c10b3b731977017aa7972732c
- 230-r4-head.log · git -C tui log -1 --format=%H\ %P\ %s · 7:58  1 user, load averages: 1.81 2.52 2.54 · — · Exit status: 0 · e9403848f2eb8a0695d3d2458b0c7777ac646fa8e382f6e87a50d732e93ec5b2
- 231-break-3a.log · Full command at the head of this log · 7:58  1 user, load averages: 1.92 2.49 2.52 · — · Exit status: 0 · 04817fd22c6e99de9551f17bf71fe46667698f19d9f282cb6b615c3ba84f3f00
- 232-runtime-3a.log · h3_timed h3_runtime_check · 7:59  up 9 days, 23:26, 1 user, load averages: 1.85 2.47 2.52 · Tue Dec  1 12:59:05 UTC 2026 to Tue Dec  1 12:59:06 UTC 2026 · Exit status: 0 · 5410f79f9f35b00ce7f989af2482befecb28cfa6f16e7cedf4ac95ff074f7604
- 233-wait-3a.log · h3_wait_for_load · 7:59  up 9 days, 23:26, 1 user, load averages: 1.94 2.48 2.52 · — · Exit status: 0 · 250d31c4296b3e3312f8d8e86860d9779808793f632500b4ab9ab5bf8f5d839e
- 235-target-3a.log · h3_timed h3_pinned bun test apps/madbridge/test/h3-governance.test.tsx · 7:59  up 9 days, 23:26, 1 user, load averages: 1.94 2.48 2.52 · Tue Dec  1 12:59:06 UTC 2026 to Tue Dec  1 12:59:06 UTC 2026 · Exit status: 1 · 1f365212dfc3fdc02c5d0fc9fb1e7cfd39e3a236add0822d3bea586a14ff996f
- 236-restore-3a.log · h3_restore apps/madbridge/src/tui/panes/GovernancePane.tsx · 7:59  1 user, load averages: 1.94 2.48 2.52 · — · Exit status: 0 · 3e2fb32e51dde315ba008daa8ce6ab32b02f13222314151cdfaef7e73bc32dd8
- 237-verify-3a.log · h3_verify · 7:59  1 user, load averages: 1.94 2.48 2.52 · — · Exit status: 0 · ca8507283f5fd5368b732043689074d57bd1c1462fbb67c722f29aff989247ad
- 238-break-3b.log · Full command at the head of this log · 7:59  1 user, load averages: 1.94 2.48 2.52 · — · Exit status: 0 · f450d5db29a872e8d70b214a7c19f6ce73a0e852f571f93230663e01c0c9b6d7
- 239-runtime-3b.log · h3_timed h3_runtime_check · 8:00  up 9 days, 23:27, 1 user, load averages: 1.87 2.38 2.48 · Tue Dec  1 13:00:01 UTC 2026 to Tue Dec  1 13:00:01 UTC 2026 · Exit status: 0 · 6d491e57c514905c94d9deed5749747abc0d68ebf936a6d4d726fa18368d53d2
- 240-wait-3b.log · h3_wait_for_load · 8:00  up 9 days, 23:27, 1 user, load averages: 1.88 2.38 2.48 · — · Exit status: 0 · 0ec9197a4741fb1aa35038ea113283d28ba6b757d4821bbb4b8d4a4933c01e66
- 242-target-3b.log · h3_timed h3_pinned bun test apps/madbridge/test/h3-governance.test.tsx · 8:00  up 9 days, 23:27, 1 user, load averages: 1.88 2.38 2.48 · Tue Dec  1 13:00:01 UTC 2026 to Tue Dec  1 13:00:02 UTC 2026 · Exit status: 1 · 0a8dbec17a08f981b32ad08c276f22a685215af04673c3eb9d6a523e6e2d3f26
- 243-restore-3b.log · h3_restore apps/madbridge/src/tui/live/session-control.ts · 8:00  1 user, load averages: 1.88 2.38 2.48 · — · Exit status: 0 · f71fdafc9066159235622e53adeb21e7e62490d92a401d7118907f7e96c860c3
- 244-verify-3b.log · h3_verify · 8:00  1 user, load averages: 1.88 2.38 2.48 · — · Exit status: 0 · ed6505810017f9767c5f62d938ea600d1f60366e8f41f91a0d42a90e3372dad6
- 245-r5-architecture.log · h3_arch_change · 8:00  1 user, load averages: 1.71 2.30 2.44 · — · Exit status: 0 · 2109627aaead2081711ec96a1d2ff025a723e65c0e5f024ade04cff20c5514f8
- 246-r5-runtime.log · h3_timed h3_runtime_check · 8:00  up 9 days, 23:28, 1 user, load averages: 1.99 2.32 2.45 · Tue Dec  1 13:00:49 UTC 2026 to Tue Dec  1 13:00:49 UTC 2026 · Exit status: 0 · 765d96572ba8a015bae64e7aaa43c920d9b98812e1e54ede610b678705c2f007
- 247-r5-wait.log · h3_wait_for_load · 8:00  up 9 days, 23:28, 1 user, load averages: 1.99 2.32 2.45 · — · Exit status: 0 · 41c182fda48f3c4a27ddf61db6036db731c801cc415d51866707e5984ab2f6c7
- 249-r5-targets.log · h3_timed h3_pinned bun test test/phase3a/architecture-phase3a.test.ts · 8:00  up 9 days, 23:28, 1 user, load averages: 1.99 2.32 2.45 · Tue Dec  1 13:00:49 UTC 2026 to Tue Dec  1 13:01:01 UTC 2026 · Exit status: 0 · 991ba61261a5592044349fabf78940bd54468f94b0d8ba35d0a6ff65146b9e36
- 250-stage-r5.log · git -C tui add test/phase3a/architecture-phase3a.test.ts · 8:01  1 user, load averages: 1.92 2.30 2.44 · — · Exit status: 0 · 8dcb8de13613a3f7fad4c0e4624fa5e6c6aebc2ebabc94609103c3c2505de9b8
- 251-message-r5.log · h3_message r5 · 8:01  1 user, load averages: 1.92 2.30 2.44 · — · Exit status: 0 · fa3d2344ee172343c932a3159825601ea85222147b7926d39a0227fa5551be3a
- 252-trailers-r5.log · h3_check_message r5 · 8:01  1 user, load averages: 1.92 2.30 2.44 · — · Exit status: 0 · 3e59bb6dd0379ae2d6c5e0aa79cd2b99cb2901dc221892f37f8ce8f1b8498b44
- 253-r5-assertions.log · Full command at the head of this log · 8:01  1 user, load averages: 1.92 2.30 2.44 · — · Exit status: 0 · 658933632c668f82d0e2b3e80b8f3051fa54e087621fcdb55714fdb8181f0af8
- 254-r5-commit.log · git -C tui commit -F /private/tmp/h3-builder.gQ5RzhNk/r5.txt · 8:01  1 user, load averages: 1.83 2.26 2.42 · — · Exit status: 0 · 2a247d26e57ded0ce3cf4e8d5c31ad01d20061ea23e1ad4fde5733ca574736f4
- 255-r5-head.log · git -C tui log -1 --format=%H\ %P\ %s · 8:01  1 user, load averages: 1.83 2.26 2.42 · — · Exit status: 0 · f59778890e3991e32161b7859f654b6bc04f2342d7e7b007055b676aa70dc42d
- 256-r5-break-dispositions.log · h3_r5_disposition · 8:01  1 user, load averages: 1.93 2.27 2.42 · — · Exit status: 0 · 0b0246740830623c61ecb7bbf4a760bcb2ca89f598e47711733301df3babefd6
- 257-r6-record-interface.log · h3_record_runtime · 8:01  1 user, load averages: 1.86 2.24 2.41 · — · }Exit status: 0 · 9d90f93e8ea27d3cd1262f0dc8b30cfd08a526b461e3b57a86f33b9bde7d2bfc
- 258-r6-filename.log · h3_r6_filename · 8:01  1 user, load averages: 1.83 2.22 2.40 · — · Exit status: 0 · 3c96ddaa7e03b9d762738828ae93eb947b88416b6b03373971c59e6e27f6c216
- 259-linux-name-vector.log · h3_fixture_digest · 8:01  1 user, load averages: 1.83 2.22 2.40 · — · Exit status: 0 · 3c0944f82788353090122c6a0b2c28071d2071aa5d5a8d46e42eb1a3513ad975
- 260-r6-tests.log · h3_r6_tests · 8:02  1 user, load averages: 2.86 2.45 2.48 · — · Exit status: 0 · f2fd1c411f2349e64f753c395e8dd116bdf56e432ce8bb21cbe3a17e9d72b21f
- 261-r6-runtime.log · h3_timed h3_runtime_check · 8:02  up 9 days, 23:30, 1 user, load averages: 3.07 2.51 2.50 · Tue Dec  1 13:02:43 UTC 2026 to Tue Dec  1 13:02:44 UTC 2026 · Exit status: 0 · 7e103668759707e29a7ec7d4e9d1fc51d1465264a4661a3b3005fd0b14c56784
- 262-r6-wait.log · h3_wait_for_load · 8:02  up 9 days, 23:30, 1 user, load averages: 3.07 2.51 2.50 · — · Exit status: 0 · c2bb443dd024c44279d12182c5d98054aa3a7444b628d8739b4074de62cad475
- 264-r6-targets.log · h3_timed h3_pinned bun test packages/protocol/test/h3-capability-record.test.ts packages/storage/test/h3-capability-store.test.ts · 8:04  up 9 days, 23:31, 1 user, load averages: 1.90 2.33 2.43 · Tue Dec  1 13:04:14 UTC 2026 to Tue Dec  1 13:04:14 UTC 2026 · Exit status: 0 · 29c6b1a8cee2ee6af5f6f7a3f3c339e7ef125e3b2ff61ab7e90885b0e270a06e
- 265-stage-r6.log · Full command at the head of this log · 8:02  1 user, load averages: 2.75 2.46 2.48 · — · Exit status: 0 · bd307bb8f23c2fbbd4521d4e9740b36482656e8dd7fb1c3f4a7d578314fde2a3
- 266-message-r6.log · h3_message r6 · 8:02  1 user, load averages: 2.75 2.46 2.48 · — · Exit status: 0 · b3e71349147f29808e0a687e3b26633dfbc8ad45909c377e96cb517ae2cace27
- 267-trailers-r6.log · h3_check_message r6 · 8:02  1 user, load averages: 2.75 2.46 2.48 · — · Exit status: 1 · 989919b3703ad5a7789167b428b3c030cd0eaa33b06878d37776f31d2fe328ce
- 268-r6-assertions.log · rg -n test\\\(\"\|expect\\\( tui/packages/protocol/test/h3-capability-record.test.ts tui/packages/storage/test/h3-capability-store.test.ts · 8:02  1 user, load averages: 2.75 2.46 2.48 · — · Exit status: 0 · 7a05d283801bad4f1c6ec7d766fe41278d43c4a47b0e9b40835abb30164df731
- 269-message-r6-width.log · h3_message r6-final · 8:03  1 user, load averages: 3.01 2.52 2.50 · — · Exit status: 0 · c4be788cb074be4e6cecb1e7bc9dccbe1bbd5c2efe6fe379cebd5823883fe664
- 270-trailers-r6-width.log · h3_check_message r6-final · 8:03  1 user, load averages: 3.01 2.52 2.50 · — · Exit status: 0 · 42d3eddecf9f1554757f507cbf19d4def91f26dc2713883d03f0bb5c1c8b59a3
- 271-transcript-requirements.log · h3_evidence_terms · 8:03  1 user, load averages: 2.87 2.52 2.50 · — · Exit status: 0 · efff1ab4a179a0f056459731a742f60bf2917d902e69455b389e005f1fdabaff
- 272-composed-entry.log · h3_composed_evidence · 8:03  1 user, load averages: 2.72 2.50 2.50 · — · Exit status: 0 · 5cb920f2fecd9fc6af7f6e4d369b9affa5cbd327869955e83972a78182cc4378
- 273-composed-process-facts.log · h3_composed_facts · 8:03  1 user, load averages: 2.77 2.52 2.50 · — · Exit status: 0 · 7ec1b65097c1ea8697450a65bdbd24d1f113b5f00f37809889ebadb40e67da9b
- 274-snapshot-identities.log · rg -n -C 2 hostPid:\|processGroupId: tui/packages/broker/src · 8:03  1 user, load averages: 2.54 2.48 2.49 · — · Exit status: 0 · 97bc33a7fcd4812e6996730fd27c73356eaaf06086d786eb6ddbb7b156665652
- 275-snapshot-provenance.log · h3_evidence_ids · 8:03  1 user, load averages: 2.15 2.40 2.46 · — · Exit status: 0 · 680a67a3514b312211530306f856152d2de1e06bced8165849ec0e6f43d30ffe
- 276-r6-break-setup.log · h3_extra_record_tools · 8:04  1 user, load averages: 1.61 2.24 2.40 · — · Exit status: 0 · 72535f26b7d692d48413b657fcca9e6bad287008867c15b705ddd228ad946bc5
- 277-r6-types.log · h3_timed h3_types · 8:05  up 9 days, 23:32, 1 user, load averages: 2.25 2.33 2.42 · Tue Dec  1 13:05:04 UTC 2026 to Tue Dec  1 13:05:07 UTC 2026 · Exit status: 0 · c127d251e24fec60fb428774ea47373c0795acab79a4d733aab7d41b99ca03d7
- 278-r6-commit.log · git -C tui commit -F /private/tmp/h3-builder.gQ5RzhNk/r6-final.txt · 8:05  1 user, load averages: 2.18 2.31 2.41 · — · Exit status: 0 · 0ca12fe2f9dd2deca3e3cf7aeb528bd36235ff6f373c268d920a18ea4266a792
- 279-r6-head.log · git -C tui log -1 --format=%H\ %P\ %s · 8:05  1 user, load averages: 2.18 2.31 2.41 · — · Exit status: 0 · dd8f5951b7d56a6f69f577c9dd5d16dd9e09cff12518487423a7f0ac5f57c2d6
- 280-r6-break-dispositions.log · h3_r6_disposition · 8:05  1 user, load averages: 2.18 2.31 2.41 · — · Exit status: 0 · 9da7726d587ab2fcedac216337d29f5f530ddeffa345752ac85bff63199d9b48
- 281-break-4.6a.log · python3 /private/tmp/h3-builder.gQ5RzhNk/r6-break.py 4.6a · 8:05  1 user, load averages: 1.70 2.19 2.37 · — · Exit status: 0 · abf4f7cae5f15c20f0d1ddd7a60287e2b53513d3e0141167eceaf923027ef058
- 282-runtime-4.6a.log · h3_timed h3_runtime_check · 8:05  up 9 days, 23:33, 1 user, load averages: 1.70 2.19 2.37 · Tue Dec  1 13:05:55 UTC 2026 to Tue Dec  1 13:05:55 UTC 2026 · Exit status: 0 · 34342557d640085eec074121fa2cf8400cfa6a698a9c6377b464a76f08ebeba7
- 283-wait-4.6a.log · h3_wait_for_load · 8:05  up 9 days, 23:33, 1 user, load averages: 1.70 2.19 2.37 · — · Exit status: 0 · d3e93c5f6936a8088ed35bb029b0cf7bb077f7cf90397f558f7302e8aa77870d
- 285-target-4.6a.log · h3_timed h3_pinned bun test packages/protocol/test/h3-capability-record.test.ts · 8:05  up 9 days, 23:33, 1 user, load averages: 1.70 2.19 2.37 · Tue Dec  1 13:05:55 UTC 2026 to Tue Dec  1 13:05:56 UTC 2026 · Exit status: 1 · 58b6550d641117f7691f01ef8eb2ed62c6f806a2f6de668ddeefdd547c0e6d35
- 286-restore-4.6a.log · h3_restore packages/protocol/src/capability-record.ts · 8:05  1 user, load averages: 1.70 2.19 2.37 · — · Exit status: 0 · 8e6f9da27f493e9a0d4b56cb148ac9647a18fb33019895c5e0a568f88b76ff95
- 287-verify-4.6a.log · h3_verify · 8:05  1 user, load averages: 1.70 2.19 2.37 · — · Exit status: 0 · 933416876fa0cbb40ce48565fb1242fd83d937cbecc4e47f586bb048560296bb
- 288-break-4.6b.log · python3 /private/tmp/h3-builder.gQ5RzhNk/r6-break.py 4.6b · 8:05  1 user, load averages: 1.70 2.19 2.37 · — · Exit status: 0 · 267ccde01478bc899e71cc702556a5efa00792d87b62153482765e27074b5888
- 289-runtime-4.6b.log · h3_timed h3_runtime_check · 8:05  up 9 days, 23:33, 1 user, load averages: 1.64 2.17 2.36 · Tue Dec  1 13:05:58 UTC 2026 to Tue Dec  1 13:05:58 UTC 2026 · Exit status: 0 · dd00995639a4a744b4b3f85735550999689ae2264e9058580343576f5ba1ddc3
- 290-wait-4.6b.log · h3_wait_for_load · 8:05  up 9 days, 23:33, 1 user, load averages: 1.64 2.17 2.36 · — · Exit status: 0 · 327aa5c9fe6cb86100d0073b82307a4f64393aa52bc3fa41a285d9ccc6f8607f
- 292-target-4.6b.log · h3_timed h3_pinned bun test packages/protocol/test/h3-capability-record.test.ts · 8:05  up 9 days, 23:33, 1 user, load averages: 1.64 2.17 2.36 · Tue Dec  1 13:05:58 UTC 2026 to Tue Dec  1 13:05:59 UTC 2026 · Exit status: 1 · 0cc9c1f875a7170320f7cee351820c6e140b2138fe605c6736dfb1e9d9e8b857
- 293-restore-4.6b.log · h3_restore packages/protocol/src/capability-record.ts · 8:05  1 user, load averages: 1.64 2.17 2.36 · — · Exit status: 0 · cdee708f5ed2d77b1d646261f2fcfe622fd72da7060de149325cf1c13b2f9208
- 294-verify-4.6b.log · h3_verify · 8:05  1 user, load averages: 1.64 2.17 2.36 · — · Exit status: 0 · 0b9d6bf60f691795db120d7db15b9e94ab14dd351a1e745251ee6bfa86f76d4f
- 295-break-4.6c.log · python3 /private/tmp/h3-builder.gQ5RzhNk/r6-break.py 4.6c · 8:05  1 user, load averages: 1.64 2.17 2.36 · — · Exit status: 0 · 10e3c0366ea34c8af79295cca239666ece0d6eeaa62012327710ac8b4c2960f4
- 296-runtime-4.6c.log · h3_timed h3_runtime_check · 8:06  up 9 days, 23:33, 1 user, load averages: 1.64 2.17 2.36 · Tue Dec  1 13:06:01 UTC 2026 to Tue Dec  1 13:06:01 UTC 2026 · Exit status: 0 · 2d70cf22fe4600aad6e269eb77303784171dbdd05a4c3a307f5844587c7311a3
- 297-wait-4.6c.log · h3_wait_for_load · 8:06  up 9 days, 23:33, 1 user, load averages: 1.64 2.17 2.36 · — · Exit status: 0 · a43712e9140d8294e6a1fd5f9e88a29a7f74d370da117ab7508dc2852ca59060
- 299-target-4.6c.log · h3_timed h3_pinned bun test packages/protocol/test/h3-capability-record.test.ts · 8:06  up 9 days, 23:33, 1 user, load averages: 1.64 2.17 2.36 · Tue Dec  1 13:06:01 UTC 2026 to Tue Dec  1 13:06:01 UTC 2026 · Exit status: 1 · ba42606e7ff7e58543771dae502cb924e92b4f385fc674926b328e2a0c6435dd
- 300-restore-4.6c.log · h3_restore packages/protocol/src/capability-record.ts · 8:06  1 user, load averages: 1.64 2.17 2.36 · — · Exit status: 0 · d201526947faf5d82dcee42245a56b2239c8db94ef6e3c0cd62b84684c42846a
- 301-verify-4.6c.log · h3_verify · 8:06  1 user, load averages: 1.64 2.17 2.36 · — · Exit status: 0 · e31c242f61717a13a261977f19a5976db5c7a9bccff0933e5413ca099a6472fe
- 302-break-4.6d.log · python3 /private/tmp/h3-builder.gQ5RzhNk/r6-break.py 4.6d · 8:06  1 user, load averages: 1.64 2.17 2.36 · — · Exit status: 0 · 8fe44cd7452508abbc93bec51973d494629bbe7716f444c47b16326f0812fbf6
- 303-runtime-4.6d.log · h3_timed h3_runtime_check · 8:06  up 9 days, 23:33, 1 user, load averages: 1.51 2.13 2.34 · Tue Dec  1 13:06:04 UTC 2026 to Tue Dec  1 13:06:05 UTC 2026 · Exit status: 0 · e69f370dfc2f9b797ea98087d9f1966c714ee08246990e5049d5bb7a9e272329
- 304-wait-4.6d.log · h3_wait_for_load · 8:06  up 9 days, 23:33, 1 user, load averages: 1.51 2.13 2.34 · — · Exit status: 0 · de08786bfab6f784780f309bb5b54d5686cc403ab235e6f5b5a7f1326d5d6297
- 306-target-4.6d.log · h3_timed h3_pinned bun test packages/protocol/test/h3-capability-record.test.ts · 8:06  up 9 days, 23:33, 1 user, load averages: 1.51 2.13 2.34 · Tue Dec  1 13:06:05 UTC 2026 to Tue Dec  1 13:06:05 UTC 2026 · Exit status: 1 · 9139a0d3b701736ae867cb76e9666daff1776624afbecb961f43e01b17fb66ec
- 307-restore-4.6d.log · h3_restore packages/protocol/src/capability-record.ts · 8:06  1 user, load averages: 1.51 2.13 2.34 · — · Exit status: 0 · 1149ffaa7db2a2fc4bbff784f15c4a9c3bc3bee5ac6bf562d3a4175945bedd4d
- 308-verify-4.6d.log · h3_verify · 8:06  1 user, load averages: 1.51 2.13 2.34 · — · Exit status: 0 · a462dce0076f2e3ec4e0b2d93d8daabf55f6341d477d15bcb04137c14cd51248
- 309-full-check-setup.log · h3_full_check_setup · 8:06  1 user, load averages: 1.49 2.09 2.33 · — · Exit status: 0 · ac9b7809ee3746337e56ede5c01c4a050544dfc4e8021431fe1f8e006fb6b332
- 310-r7-script.log · h3_evidence_code · 8:06  1 user, load averages: 1.60 2.07 2.31 · — · Exit status: 0 · 2ce76b685e950ff04008a5e8a864399d7b3adf70f538e4eaf9f09cbb62134e1a
- 311-evidence-runtime.log · h3_timed h3_runtime_check · 8:07  up 9 days, 23:34, 1 user, load averages: 1.60 2.05 2.30 · Tue Dec  1 13:07:06 UTC 2026 to Tue Dec  1 13:07:06 UTC 2026 · Exit status: 0 · 5db07ab0600e22b956a79378479a52656e6920c5c3223411e0c3d75c6323541f
- 312-evidence-wait.log · h3_wait_for_load · 8:07  up 9 days, 23:34, 1 user, load averages: 1.60 2.05 2.30 · — · Exit status: 0 · ab2a9327e85b96a5f05320db14748e6306dbedeed32798bb8aa9098c50fc88c2
- 314-evidence-run.log · h3_timed h3_pinned bun --no-env-file scripts/phase3b/h3-evidence.ts /Users/michaeldaley/builds/h3-r1/evidence · 8:07  up 9 days, 23:34, 1 user, load averages: 1.60 2.05 2.30 · Tue Dec  1 13:07:06 UTC 2026 to Tue Dec  1 13:07:18 UTC 2026 · Exit status: 0 · f7bf6973af3930d24b400afce23a5ec84075482a2c55306fba537ad5cd706312
- 315-relative-dependencies.log · h3_new_sources · 8:07  1 user, load averages: 1.66 2.04 2.29 · — · Exit status: 0 · 0980e3fb774a29574afdddff9c51108725db758813c5a07a839c5b58d27f96aa
- 316-evidence-manifest.log · h3_evidence_manifest · 8:07  1 user, load averages: 1.53 1.99 2.27 · — · Exit status: 0 · 60f3976eede0ca69aa68bf5e859bbdb505eaa6839c9e891096d3782dc33ecc5c
- 317-evidence-transcripts.log · cat evidence/founder-close.json evidence/rejection-founder.json evidence/rejection-interrupt.json evidence/pty-refusal.json · 8:07  1 user, load averages: 1.53 1.99 2.27 · — · Exit status: 0 · 4c3876f0b9538b8d8d7d04a265da44581202e27f6d80f460f8b83d7504a2b187
- 318-r7-packet.log · h3_packet · 8:08  1 user, load averages: 1.65 1.96 2.24 · — · Exit status: 0 · 8c2102cfc11fac7fe9325ba58d042e97e9a25834b8c63aa8c4e594ecc6fb0502
- 319-packet-review.log · h3_review_packet · 8:08  1 user, load averages: 1.98 2.02 2.26 · — · Exit status: 0 · eafd6db911e09fc8652c59ecf7e8c955577f3ac0e61c3d578d575d399abf705b
- 320-stage-r7.log · git -C tui add scripts/phase3b/h3-evidence.ts docs/verification/phase-3b-h3-evidence.md · 8:08  1 user, load averages: 1.98 2.02 2.26 · — · Exit status: 0 · 85741f28b7046787a0371d7345c82f0f02677421abdb010e9f5e6a0a13f98dcf
- 321-message-r7.log · h3_message r7 · 8:08  1 user, load averages: 1.98 2.02 2.26 · — · Exit status: 0 · 9eea6b38cc23348e53aa57e9f2b6a48c8763db001969be16fe38e915c1d4d973
- 322-trailers-r7.log · h3_check_message r7 · 8:08  1 user, load averages: 1.98 2.02 2.26 · — · Exit status: 0 · 8b5359a75cf0c9e6a3f9696b65de8a1002db191e46b065a010e129a6555f878c
- 323-r7-commit.log · git -C tui commit -F /private/tmp/h3-builder.gQ5RzhNk/r7.txt · 8:08  1 user, load averages: 1.82 1.99 2.25 · — · Exit status: 0 · 01b777788e1cd1d84706c9fe2c4b32f7316268c80f6a4c9c4292cb26abf327cc
- 324-r7-head.log · git -C tui log -1 --format=%H\ %P\ %s · 8:08  1 user, load averages: 1.82 1.99 2.25 · — · Exit status: 0 · ec672beada42b883edd5a276610f786cd822c4c53fedeb9432a1ecb3128460b2
- 325-full-lock-before.log · shasum -a 256 tui/bun.lock · 8:08  1 user, load averages: 1.82 1.99 2.25 · — · Exit status: 0 · 014ec6d0c0ff985370c8546e773ef584a644febdec80bd0e857513e2ea19bd75
- 326-full-runtime.log · h3_timed h3_runtime_check · 8:09  up 9 days, 23:37, 1 user, load averages: 3.08 2.32 2.34 · Tue Dec  1 13:09:53 UTC 2026 to Tue Dec  1 13:09:53 UTC 2026 · Exit status: 0 · 75da03ec97aed1ed14ef9af50283349c03262fbf1019c6c661a19dab6bd95060
- 327-full-install.log · h3_timed h3_pinned bun install --frozen-lockfile · 8:09  up 9 days, 23:37, 1 user, load averages: 3.08 2.32 2.34 · Tue Dec  1 13:09:55 UTC 2026 to Tue Dec  1 13:09:55 UTC 2026 · Exit status: 0 · 631a7c7adc3a776201ff319aed483940b4099496bfaedc5318f8e39772e178a6
- 328-full-lock-mode.log · h3_mode · 8:09  1 user, load averages: 3.08 2.32 2.34 · — · Exit status: 0 · c355ee038a1f659ff4b0d57f8b524d1ad245ed97d03601ca19eb5d74ea9199e8
- 329-full-clean.log · h3_clean · 8:09  1 user, load averages: 3.08 2.32 2.34 · — · Exit status: 0 · 0ecca87b172e61422a9138bb33ec4dfb689b80eb9565e308fec42a0d692db67e
- 330-full-types.log · h3_timed h3_pinned bunx tsc --noEmit · 8:09  up 9 days, 23:37, 1 user, load averages: 2.99 2.31 2.34 · Tue Dec  1 13:09:58 UTC 2026 to Tue Dec  1 13:10:02 UTC 2026 · Exit status: 2 · ff01295e87db76b3bb6d99d542c1e6f0045d08b37c0a4d9f0ad160a80429752c
- 335-report-identity.log · h3_attribution_record · 8:10  1 user, load averages: 2.83 2.29 2.33 · Tue Dec  1 12:26:34 UTC 2026 · Exit status: 0 · 3f0f01749aed39eed280dccf379adbfd212a1ca61c891c5d1ad18308a04e57ff
- 336-evidence-correction.log · h3_correct_evidence · 8:10  1 user, load averages: 3.07 2.41 2.37 · — · Exit status: 0 · bdc57204b9b7fe7123d84d2090edab54bb0bf2388d05db8dc33a961eb954ff77
- 337-corrected-types.log · h3_timed h3_pinned bunx tsc --noEmit · 8:12  up 9 days, 23:40, 1 user, load averages: 3.06 2.59 2.45 · Tue Dec  1 13:12:40 UTC 2026 to Tue Dec  1 13:12:43 UTC 2026 · Exit status: 0 · e5a7b949aeea183e8596bbb3270aa45db442ef486e18b94bee909778adde3d31
- 338-corrected-evidence-runtime.log · h3_timed h3_runtime_check · 8:12  up 9 days, 23:40, 1 user, load averages: 3.18 2.64 2.47 · Tue Dec  1 13:12:48 UTC 2026 to Tue Dec  1 13:12:49 UTC 2026 · Exit status: 0 · 7facb25fa651a2b35a9ad1a52c86602109e873c66556104d0eae82c301e9f365
- 339-corrected-evidence-wait.log · h3_wait_for_load · 8:12  up 9 days, 23:40, 1 user, load averages: 3.18 2.64 2.47 · — · Exit status: 0 · b510b4c525d5d34ddb54cd915dfae1e61cd03b72e3c386afdd1a25e20df7e374
- 341-corrected-evidence-run.log · h3_timed h3_pinned bun --no-env-file scripts/phase3b/h3-evidence.ts /Users/michaeldaley/builds/h3-r1/evidence/corrected · 8:14  up 9 days, 23:41, 1 user, load averages: 1.98 2.38 2.38 · Tue Dec  1 13:14:19 UTC 2026 to Tue Dec  1 13:14:30 UTC 2026 · Exit status: 0 · 511100ce4404aefc201d7430fd8f9b5457198aff3fbefd9ec4e9265f28586cc4
- 342-close-counts.log · h3_record_data · 8:12  1 user, load averages: 3.09 2.62 2.46 · Tue Dec  1 12:18:09 UTC 2026 to Tue Dec  1 12:22:39 UTC 2026 to Tue Dec  1 11:40:43 UTC 2026 to Tue Dec  1 11:40:43 UTC 2026 · Exit status: 0 · 29cca9410c0727b7da4900ca993e89f27eaa31dd805afca0877b16b3ed59fa66
- 343-closing-record-tool.log · h3_closing_helpers · 8:14  1 user, load averages: 2.07 2.41 2.39 · — · Exit status: 0 · a42c4e262d15e937ae73b8ca18e34e39fa27ee569d403a61b6437a482cb47c6d
- 344-delivery-format.log · h3_expected_receipts · 8:14  1 user, load averages: 1.98 2.37 2.38 · — · Exit status: 0 · 4ce8b5b2674b09fa437dcd1f11d9a1a5806e2679d96ae79c4c6061436e6e18fb
- 345-both-manifest.log · h3_corrected_manifest · 8:14  1 user, load averages: 2.18 2.37 2.38 · — · Exit status: 0 · 40b56a0f947b1519f3ffae174270cff9afbb555358413f541db1212465633624
- 346-refreshed-packet.log · h3_packet_update · 8:14  1 user, load averages: 2.18 2.37 2.38 · — · Exit status: 0 · 322edab3ac826a9a9032f8f9905f01482356e5712b5fddeacb134deca70b9b86
- 347-corrected-transcripts.log · Full command at the head of this log · 8:14  1 user, load averages: 2.18 2.37 2.38 · — · Exit status: 0 · 6ad492ae7272ffc070f35525090a2d101f757b57092efdcb2d4af9f1d3d273fe
- 348-stage-correction.log · git -C tui add scripts/phase3b/h3-evidence.ts docs/verification/phase-3b-h3-evidence.md · 8:15  1 user, load averages: 2.17 2.36 2.37 · — · Exit status: 0 · 08f0d2ebd6ac2c7b0db15c2ea85c823d78a5ca7c4b8a2882be0cf5f8cc771961
- 349-message-correction.log · h3_message correction · 8:15  1 user, load averages: 2.17 2.36 2.37 · — · Exit status: 0 · 7b0f1458fe0836cdf44ac8ecb5074d6a1c345edf62c9215e32cbe5580ec81fc0
- 350-trailers-correction.log · h3_check_message correction · 8:15  1 user, load averages: 2.17 2.36 2.37 · — · Exit status: 0 · 4ee71ec577dab91a5b1a1f70189fea3aac1f55a2a5da8144e53d576ac62c48b1
- 351-commit-correction.log · git -C tui commit -F /private/tmp/h3-builder.gQ5RzhNk/correction.txt · 8:15  1 user, load averages: 2.07 2.34 2.36 · — · Exit status: 0 · 387fb07925325f09704b2c32509b309b5f6b6a29400ab982453b894e5e12d5ed
- 352-correction-head.log · git -C tui log -1 --format=%H\ %P\ %s · 8:15  1 user, load averages: 2.07 2.34 2.36 · — · Exit status: 0 · 7a260332762b0542064fd86f5a6d81cbc2b2f6bba742801cd528223d16f0a264
- 353-repeated-lock-before.log · shasum -a 256 tui/bun.lock · 8:15  1 user, load averages: 2.07 2.34 2.36 · — · Exit status: 0 · bd80611f9813072a114c5bf5aef25ae25ea3650f5c518341274bc0ada9639bf1
- 354-repeated-runtime.log · h3_timed h3_runtime_check · 8:16  up 9 days, 23:43, 1 user, load averages: 2.90 2.52 2.43 · Tue Dec  1 13:16:13 UTC 2026 to Tue Dec  1 13:16:13 UTC 2026 · Exit status: 0 · ebc5daa76d6e8b8058c5c550e8b758f62d187f7bba2f0e68c3be6b113a1c7e9b
- 355-repeated-install.log · h3_timed h3_pinned bun install --frozen-lockfile · 8:16  up 9 days, 23:43, 1 user, load averages: 2.91 2.53 2.43 · Tue Dec  1 13:16:16 UTC 2026 to Tue Dec  1 13:16:16 UTC 2026 · Exit status: 0 · bda3616c6c595a05797fefc3dd7e9882b4b9ade0a5ac21374025e697878a7725
- 356-repeated-lock-mode.log · h3_mode · 8:16  1 user, load averages: 2.91 2.53 2.43 · — · Exit status: 0 · 6ce6c50bdbeb8d0d2a1ab752b755441302593083fd7d960dfa3a5c5f26862e9a
- 357-repeated-clean.log · h3_clean · 8:16  1 user, load averages: 2.91 2.53 2.43 · — · Exit status: 0 · 1128d6afd5f49bbb2bee09e83767777ccd54b24317b1ee7cacf01324e6d054b2
- 358-repeated-types.log · h3_timed h3_pinned bunx tsc --noEmit · 8:16  up 9 days, 23:43, 1 user, load averages: 2.91 2.53 2.43 · Tue Dec  1 13:16:18 UTC 2026 to Tue Dec  1 13:16:21 UTC 2026 · Exit status: 0 · 81e8edea595dd92dea5c339816acda1853dfc884ad859d5f81306dbfeef9e58b
- 359-repeated-suite-runtime.log · h3_timed h3_runtime_check · 8:16  up 9 days, 23:44, 1 user, load averages: 4.65 3.03 2.62 · Tue Dec  1 13:16:59 UTC 2026 to Tue Dec  1 13:16:59 UTC 2026 · Exit status: 0 · d862fab90884cfae03438b431ff92d8375bd76ea98c3b6bed1db9470543d5c6e
- 360-repeated-wait.log · h3_wait_for_load · 8:16  up 9 days, 23:44, 1 user, load averages: 4.65 3.03 2.62 · — · Exit status: 0 · 7c487b7a20ce4d91ddf596802af8b20ca09d4dd35c2673dd65108170b3ab9a06
- 362-full-suite.log · h3_timed h3_pinned bun test · 8:23  up 9 days, 23:50, 1 user, load averages: 1.80 2.64 2.60 · Tue Dec  1 13:23:00 UTC 2026 to Tue Dec  1 13:30:10 UTC 2026 · Exit status: 1 · 6f3b916b479d0df64d30eb202a26037c6c655d2dce51305310c6dfd1e1132106
- 363-delivery-writer.log · h3_report_tool · 8:17  1 user, load averages: 4.63 3.17 2.68 · — · Exit status: 0 · 56a9f67156b4613a94d51a28ff6e50a25079c3802067e679d43b18b46c066f22
- 364-record-writer-check.log · h3_record_checks · 8:17  1 user, load averages: 4.32 3.19 2.69 · — · Exit status: 0 · 9086a0b8f3a6f5549dc3e6cfca32f7b53382bbe0601ea15ad39ef95068f6f06f
- 365-status-account.log · h3_receipt_audit · 8:18  1 user, load averages: 3.75 3.11 2.68 · — · Exit status: 0 · 4552c53eb4df1dc1ea9a56cebbd9955d4e8d584c22f3905b65574d9d60ebb0d4
- 366-manifest-report.log · h3_receipt_extensions · 8:18  1 user, load averages: 3.22 3.04 2.66 · — · Exit status: 0 · f138673b55fca120ffcb959fc7512d0844e8fe1c21e917576c856c6d1fa42ab5
- 367-head-audit-input.log · h3_full_inputs · 8:18  1 user, load averages: 2.52 2.89 2.62 · — · Exit status: 0 · 743e0f30ae1da86d83f098d1e1ede6c811d870aaa5d816f8a854c6ec8b9d8149
- 368-authority-manifest.log · h3_authority_manifest · 8:19  1 user, load averages: 3.07 2.98 2.65 · — · Exit status: 0 · 7e37acfa0fdd7e09ceac01dfaad076248948e851609d96c47a0c22562f9fd2f0
- 369-complete-authority-receipt.log · h3_report_manifest_link · 8:19  1 user, load averages: 2.99 2.96 2.65 · — · Exit status: 0 · a132f7ed4c1a2df6c6fca1c54cf27a835fd4c3f78e9d8aeee6e155855650fbb2
- 370-gate-review.log · h3_delivery_review · 8:20  1 user, load averages: 3.05 3.00 2.70 · — · Exit status: 0 · de15a12d5e917720340a8579c1ca8d810b2622c296c7ffe8530ee8687292e08a
- 371-full-progress.log · h3_full_progress · 8:25  1 user, load averages: 3.01 2.83 2.67 · Tue Dec  1 13:23:00 UTC 2026 · Exit status: 0 · e973f5e6bd05a447d059be026580dd093e36911f62824f33f3ace7d6a7aad7c6
- 372-full-failure-evidence.log · rg -n -B27 -A2 \^\\\(fail\\\) logs/362-full-suite.log · 8:25  1 user, load averages: 3.17 2.86 2.69 · — · Exit status: 0 · f5416dc1e89940edc836bb609170fee470004829f020a7754ec051772f1f63e1
- 373-close-failure-path.log · h3_close_failure · 8:25  1 user, load averages: 2.91 2.82 2.67 · — · Exit status: 0 · ce4a911aa5b0c73b0ebedc6bf047343e8181fdd08d9cce7b4ed757653b1a0d73
- 374-close-order.log · h3_pending_close · 8:25  1 user, load averages: 2.84 2.80 2.67 · — · Exit status: 0 · bb1ad31bf37d56ea4a551e22a83825237a36cf2db41284b5ac04cedcb665ec0b
- 375-base-caller-proof.log · h3_race_boundaries · 8:25  1 user, load averages: 2.66 2.77 2.66 · — · Exit status: 0 · 2fe4a78223e337ccf6d0935992076fc6279edae802ece250c2ada3433380d3c9
- 376-halt-state.log · h3_halt_record · 8:30  1 user, load averages: 2.17 2.70 2.67 · Tue Dec  1 13:30:10 UTC 2026 · Exit status: 0 · 4244392f40bff5b149b3959e8596531586f5b70e0e33828798dfc25f3f77a36c
- 377-halt-report-diff.log · h3_report_diff · 8:30  1 user, load averages: 1.82 2.60 2.64 · — · Exit status: 0 · 650228c04f3ffae899a84b22d53a4bdabb9fac73bb95db3853d627c3f79979d0
- 378-halt-report.log · h3_write_halt · 8:31  1 user, load averages: 2.23 2.55 2.61 · — · Exit status: 0 · a86b81b2e37e854aed8e54cb600a1c4f2342cd0011d88629b1b04471bd7bdaa1
- 379-halt-verification.log · h3_check_halt · 8:32  1 user, load averages: 2.18 2.52 2.60 · — · Exit status: 0 · 3648675a2e1d4dca8298467145a4a65852810fce0165d5a16209dab5383f0ba8
- 380-resume-digests.log · h3_resume_digests · 11:12  1 user, load averages: 2.82 2.93 2.44 · — · Exit status: 0 · 03b8662657df222017bb6af261b3ebab654552b65f3875f998b7af8560a7d499
- 381-resume-prompt-inventory.log · h3_prompt_inventory · 11:12  1 user, load averages: 2.54 2.87 2.42 · — · Exit status: 0 · 332ccdb6633c9e9e012a83570d9ac9201bf3595eae042fc7f23bf44560f43b56
- 382-resume-cli.log · /Users/michaeldaley/builds/codex-governed-0.167.0/node_modules/.bin/codex --version · 11:12  1 user, load averages: 2.45 2.84 2.41 · — · Exit status: 0 · 1b9bbce8da06755dbb16af4c2945568f5e9f8756986bfd6ebfecd23fb7e5450d
- 383-resume-head.log · h3_match f257369bb25dac654892b9bcac8ce26e5f507ca2 git -C tui rev-parse HEAD · 11:12  1 user, load averages: 2.30 2.79 2.40 · — · Exit status: 0 · de010d057e45e908e4cefd1cec47bbe2ede190fffe49016c9b6baf35dad79aff
- 384-resume-branch.log · h3_match build/3b-h3-r1 git -C tui branch --show-current · 11:12  1 user, load averages: 2.30 2.79 2.40 · — · Exit status: 0 · a448e7da35ce0da27c312ff44fd9a2f87e84f22efb16e243463a9b4781216d60
- 385-resume-status.log · h3_match '' git -C tui status --porcelain --untracked-files=all · 11:12  1 user, load averages: 2.30 2.79 2.40 · — · Exit status: 0 · 527fead5e257291ee30741b06a82950c0e8e7cc61de655d7020dd57b3e085795
- 386-resume-stash.log · h3_match '' git -C tui stash list · 11:12  1 user, load averages: 2.30 2.79 2.40 · — · Exit status: 0 · 09bcc71920251cde68ebae1d602f78a7ebf2235e9dded4e25547ae6907b7c20b
- 387-resume-pr.log · h3_match h3-halt-1-report.md ls -A pr · 11:12  1 user, load averages: 2.30 2.79 2.40 · — · Exit status: 0 · 23d3827b6113f53af46785a347729b867edfdda4bf9a0199bc7f037f7af28cf6
- 388-resume-report-digest.log · h3_match 29fe3a207676fd4846779ddc8fe28630e425eeba16cb81cad350af688c5391eb\ \ pr/h3-halt-1-report.md shasum -a 256 pr/h3-halt-1-report.md · 11:12  1 user, load averages: 2.30 2.79 2.40 · — · Exit status: 0 · aa6889400a3c6e1c59b761d3cc32ccb60f67305b0219bc1d7c6d4830fd88871c
- 389-resume-log-inventory.log · h3_resume_logs · 11:12  1 user, load averages: 2.32 2.78 2.40 · — · Exit status: 0 · c57c796bc6684b156a3a16ab6329c0b939f151c7255b4af5f8affc62a91cdf52
- 390-resume-last-log.log · h3_match 3648675a2e1d4dca8298467145a4a65852810fce0165d5a16209dab5383f0ba8\ \ logs/379-halt-verification.log shasum -a 256 logs/379-halt-verification.log · 11:13  1 user, load averages: 2.69 2.85 2.43 · — · Exit status: 0 · d17642c7c42dd879dc1c969a1a851af19bb958941efacf7284566f834d7883f1
- 391-resume-evidence.log · h3_match SHA256.txt$'\n'corrected$'\n'founder-close.json$'\n'pty-refusal.json$'\n'rejection-founder.json$'\n'rejection-interrupt.json ls -A evidence · 11:13  1 user, load averages: 2.69 2.85 2.43 · — · Exit status: 0 · 4363c4d670d24222275946cb36a560c36ab9f47806fc44bd2431ec59ccf5ebb2
- 392-resume-evidence-hashes.log · h3_evidence_check · 11:13  1 user, load averages: 2.69 2.85 2.43 · — · Exit status: 0 · c787260717173593731264eec60468a4c1865cafbff7d71d6142d78651975b8b
- 393-resume-prompt-hashes.log · cat prompt/SHA256.txt · 11:13  1 user, load averages: 2.69 2.85 2.43 · — · Exit status: 0 · e0d60845e0f355eaf2c433524996e1dacfd20b1b8ca77f776b91e4c127cb3f9a
- 394-resume-inputs.log · h3_inputs · 11:13  1 user, load averages: 2.67 2.84 2.43 · — · Exit status: 0 · e9b6f8d015289770fea6804d2b20771e5e97960b1a741e7ea1a98a425b89e2cd
- 395-cleanup-change.log · h3_cleanup_change · 11:13  1 user, load averages: 2.62 2.82 2.43 · — · Exit status: 0 · 34ae0dafedc1b7ac2d862220f73936cfa904d1eba071fd0ecefd7f20761d7274
- 396-stage-cleanup.log · git -C tui add test/phase3b/offline.ts · 11:13  1 user, load averages: 3.00 2.89 2.46 · — · Exit status: 0 · e3e05e6a4567f401ca35a384f0f3c43fa99dcaddf16c2b547a6bfeab3c194ff5
- 397-message-cleanup.log · h3_message resumed-cleanup · 11:13  1 user, load averages: 3.00 2.89 2.46 · — · Exit status: 0 · 37db0c69c89e52f3bb224d1042f4e766b49d08499373f50e6a141fcedd82b957
- 398-trailers-cleanup.log · h3_check_message resumed-cleanup · 11:13  1 user, load averages: 3.00 2.89 2.46 · — · Exit status: 0 · e18f35657b9a1d015fac58c0252112e07cd2ea6104a7e09b0c7d8e8307f6a054
- 399-commit-cleanup.log · git -C tui commit -F /private/tmp/h3-builder.gQ5RzhNk/resumed-cleanup.txt · 11:13  1 user, load averages: 2.92 2.87 2.45 · — · Exit status: 0 · 178b7cd53d6af4a8bd463560194eebb50ffbf7654212fda3b9835a366c96163a
- 400-cleanup-head.log · git -C tui log -1 --format=%H\ %P\ %s · 11:13  1 user, load averages: 2.92 2.87 2.45 · — · Exit status: 0 · 192c9eb37a547f0a20f4560c4491b4fa9ee1ddfdfc01a73389d813d175ed4bea
- 401-cleanup-runtime.log · h3_timed h3_runtime_check · 11:18  up 10 days,  2:45, 1 user, load averages: 3.83 2.57 2.38 · Tue Dec  1 16:18:01 UTC 2026 to Tue Dec  1 16:18:02 UTC 2026 · Exit status: 0 · c0f53ee2a717a40105c82df0ee0e07fc89b127855445ea837f1ceec33a07bf22
- 402-cleanup-wait.log · h3_wait_for_load · 11:18  up 10 days,  2:45, 1 user, load averages: 3.83 2.57 2.38 · — · Exit status: 0 · 4c01b7440ec7befcac5c0c83ca654d9f8966e1a89062eabcb8396a99703971b5
- 404-cleanup-twenty.log · h3_timed h3_dispatch_twenty · 11:21  up 10 days,  2:49, 1 user, load averages: 1.97 2.54 2.43 · Tue Dec  1 16:21:32 UTC 2026 to Tue Dec  1 16:21:32 UTC 2026 to Tue Dec  1 16:21:37 UTC 2026 to Tue Dec  1 16:21:37 UTC 2026 to Tue Dec  1 16:21:42 UTC 2026 to Tue Dec  1 16:21:42 UTC 2026 to Tue Dec  1 16:21:47 UTC 2026 to Tue Dec  1 16:21:47 UTC 2026 to Tue Dec  1 16:21:52 UTC 2026 to Tue Dec  1 16:21:52 UTC 2026 to Tue Dec  1 16:21:57 UTC 2026 to Tue Dec  1 16:21:57 UTC 2026 to Tue Dec  1 16:22:02 UTC 2026 to Tue Dec  1 16:22:02 UTC 2026 to Tue Dec  1 16:22:07 UTC 2026 to Tue Dec  1 16:22:07 UTC 2026 to Tue Dec  1 16:22:12 UTC 2026 to Tue Dec  1 16:22:12 UTC 2026 to Tue Dec  1 16:22:17 UTC 2026 to Tue Dec  1 16:22:17 UTC 2026 to Tue Dec  1 16:22:22 UTC 2026 to Tue Dec  1 16:22:22 UTC 2026 to Tue Dec  1 16:22:27 UTC 2026 to Tue Dec  1 16:22:27 UTC 2026 to Tue Dec  1 16:22:32 UTC 2026 to Tue Dec  1 16:22:32 UTC 2026 to Tue Dec  1 16:22:36 UTC 2026 to Tue Dec  1 16:22:37 UTC 2026 to Tue Dec  1 16:22:41 UTC 2026 to Tue Dec  1 16:22:42 UTC 2026 to Tue Dec  1 16:22:46 UTC 2026 to Tue Dec  1 16:22:47 UTC 2026 to Tue Dec  1 16:22:51 UTC 2026 to Tue Dec  1 16:22:52 UTC 2026 to Tue Dec  1 16:22:56 UTC 2026 to Tue Dec  1 16:22:57 UTC 2026 to Tue Dec  1 16:23:01 UTC 2026 to Tue Dec  1 16:23:02 UTC 2026 to Tue Dec  1 16:23:06 UTC 2026 to Tue Dec  1 16:23:07 UTC 2026 to Tue Dec  1 16:23:11 UTC 2026 to Tue Dec  1 16:23:11 UTC 2026 · Exit status: 0 · edfc080f4eeb67ede0468ad2539612756b77da8caec59d71f1a9f60a5ef22d3f
- 405-resume-record-input.log · h3_receipt_inputs · 11:18  1 user, load averages: 4.33 2.72 2.43 · — · Exit status: 0 · 57fdacccc2c431fa1fedd6d0892292be676994612591dec41f382a342247e9b8
- 406-resume-report-input.log · h3_document_inputs · 11:18  1 user, load averages: 4.63 2.80 2.46 · — · Exit status: 0 · d38aaf9f38df7d7372e1372207372c2f67c7d1e5a99577cbbab05f82b45d3ec0
- 407-amended-path-checks.log · h3_extend_checks · 11:18  1 user, load averages: 4.12 2.78 2.46 · — · Exit status: 0 · 675a9e3f7c1f845a13b4642ef7b09ac2f4e9a95229c6dd87b626da631d0dda71
- 408-resumed-record-writers.log · h3_resume_record_writers · 11:19  1 user, load averages: 3.12 2.73 2.46 · — · Exit status: 0 · 3adfcb99af6398d382f5336dd32008307e88e60cdee05a7e8c941f63629a9b34
- 409-twenty-summary.log · h3_dispatch_receipt · 11:23  1 user, load averages: 2.95 2.67 2.48 · — · Exit status: 0 · 59a260dd51009118f3355f082859afbf5b859355ec5ee3107e386553f6910143
- 410-resumed-lock-before.log · shasum -a 256 tui/bun.lock · 11:23  1 user, load averages: 2.95 2.67 2.48 · — · Exit status: 0 · 6504833cfbbc1ef4811b88ed0dccfba723fc9d9c506efbae822478c1840b892c
- 411-resumed-runtime.log · h3_timed h3_runtime_check · 11:37  up 10 days,  3:04, 1 user, load averages: 3.29 3.38 2.91 · Tue Dec  1 16:37:15 UTC 2026 to Tue Dec  1 16:37:15 UTC 2026 · Exit status: 0 · e8b7a9abcf106c9ac81d9c45a27fc19be87ef3edf3c8041d587c5d1640cabc5b
- 412-resumed-install.log · h3_timed h3_pinned bun install --frozen-lockfile · 11:37  up 10 days,  3:04, 1 user, load averages: 3.29 3.38 2.91 · Tue Dec  1 16:37:17 UTC 2026 to Tue Dec  1 16:37:17 UTC 2026 · Exit status: 0 · 763ca2fb2a095f3978548acb6361215ed54c930ff5f3496b5e797964cb1e7141
- 413-resumed-lock-mode.log · h3_mode · 11:37  1 user, load averages: 3.29 3.38 2.91 · — · Exit status: 0 · f2d5d24740e5e6de51fa9391f678ea6d21c304e2757f4153eb8205617059f611
- 414-resumed-clean.log · h3_clean · 11:37  1 user, load averages: 3.29 3.38 2.91 · — · Exit status: 0 · 6ec0baf441afd8f68fd84faddb533c42726ce09386ca3676cc0b40e43167dac3
- 415-resumed-types.log · h3_timed h3_pinned bunx tsc --noEmit · 11:37  up 10 days,  3:04, 1 user, load averages: 3.29 3.38 2.91 · Tue Dec  1 16:37:18 UTC 2026 to Tue Dec  1 16:37:22 UTC 2026 · Exit status: 0 · 2aab2b6b7a933ea1093f337e64df04051c3df4730e533d3b885c30f66ad5f2b3
- 416-resumed-suite-runtime.log · h3_timed h3_runtime_check · 11:37  up 10 days,  3:05, 1 user, load averages: 3.22 3.35 2.91 · Tue Dec  1 16:37:41 UTC 2026 to Tue Dec  1 16:37:42 UTC 2026 · Exit status: 0 · 593806a38f0f408bb0e665ee699a2f0da24b4b888e17662212a0d68fdc35a1f8
- 417-resumed-wait.log · h3_wait_for_load · 11:37  up 10 days,  3:05, 1 user, load averages: 3.22 3.35 2.91 · — · Exit status: 0 · b6f4b1164c6f499e1e0c7faa0c65483f0a6e72aa3f29ae22bfcaa6796a58f700
- 419-full-suite.log · h3_timed h3_pinned bun test · 11:41  up 10 days,  3:08, 1 user, load averages: 1.87 2.82 2.80 · Tue Dec  1 16:41:12 UTC 2026 to Tue Dec  1 16:47:43 UTC 2026 · Exit status: 0 · 308568c5742c50dc7b6d989eb4bdcb7a36d9bb787dd52e22b11a8395b4b6f913
- 420-resumed-progress.log · h3_resumed_progress · 11:42  1 user, load averages: 2.70 2.88 2.82 · Tue Dec  1 16:41:12 UTC 2026 · Exit status: 0 · 2abe8fd511fc35ad3c5c3f16d1f50fed14af7c40cdca5d1dffaa8cfd1e655286
- 421-comparison-inputs.log · h3_inventory_inputs · 11:44  1 user, load averages: 2.00 2.58 2.71 · — · Exit status: 0 · 838c94a6f52c0dca80991fd088014b248d1894485f4f94c835b16ed0c19a029d
- 422-head-import-coverage.log · h3_importer_receipt_check · 11:44  1 user, load averages: 2.00 2.55 2.70 · — · Exit status: 0 · cf23ae5fe00c6f5a41cefa8331eab21b1972a87be7291db99db1614d4e27782c
- 423-full-list.log · python3 /private/tmp/h3-builder.gQ5RzhNk/test-list.py logs/419-full-suite.log · 11:47  1 user, load averages: 2.58 2.53 2.66 · — · Exit status: 0 · aad986b4f8588a242e2800cb767d7508cf6290a2206bb271a1e5ea1254370d44
- 424-full-comparison.log · python3 /private/tmp/h3-builder.gQ5RzhNk/compare.py logs/089-base-list.log logs/423-full-list.log · 11:47  1 user, load averages: 2.58 2.53 2.66 · — · Exit status: 0 · b953b2c9ffa95e1fc57f4944d1045cbb913d206475490a6146628dbe3c683758
- 425-diff-check.log · git -C tui diff --check af3099e187e8f87b9e751eade18f8641fd5ffd3c HEAD · 11:47  1 user, load averages: 2.45 2.51 2.65 · — · Exit status: 0 · 8da4574ab4c7ad497b915e2293ab87f5da845b67bdde2674d9a9baa165f72467
- 426-name-status.log · git -C tui diff --name-status af3099e187e8f87b9e751eade18f8641fd5ffd3c HEAD · 11:47  1 user, load averages: 2.45 2.51 2.65 · — · Exit status: 0 · db26793b5d6d7d57b9ece5b76efba4cc06965a009ddd5f36ef5712e2d12091ec
- 427-outside-modifications.log · Full command at the head of this log · 11:47  1 user, load averages: 2.45 2.51 2.65 · — · Exit status: 0 · 1caa9a90d57cccfe117cd1e0c393af84ce0d11d3e6e84b81f91e33f323185dd2
- 428-manifests.log · git -C tui diff --stat af3099e187e8f87b9e751eade18f8641fd5ffd3c HEAD -- \*package.json \*tsconfig\* bun.lock · 11:47  1 user, load averages: 2.45 2.51 2.65 · — · Exit status: 0 · 427807673da7baebf34bbdcaa541e8871a5a9bfff8ac3d51ea24979b0060491e
- 429-app-source-additions.log · git -C tui diff --name-only --diff-filter=A af3099e187e8f87b9e751eade18f8641fd5ffd3c HEAD -- apps/madbridge/src · 11:47  1 user, load averages: 2.45 2.51 2.65 · — · Exit status: 0 · 40a7dc5ac3dad98df55dc5bef05316815c67b8e10631643d030e419ae68881db
- 430-package-additions.log · git -C tui diff --name-only --diff-filter=A af3099e187e8f87b9e751eade18f8641fd5ffd3c HEAD -- packages · 11:47  1 user, load averages: 2.45 2.51 2.65 · — · Exit status: 0 · 4fd1fca58e2bf605582d41af8ba6c27a1461eb9dee872d199f4764ddc7ed01f8
- 431-modified-tests.log · git -C tui diff --name-only --diff-filter=M af3099e187e8f87b9e751eade18f8641fd5ffd3c HEAD -- \*.test.ts \*.test.tsx · 11:47  1 user, load averages: 2.45 2.51 2.65 · — · Exit status: 0 · 7e582a4c37dceab92ac94e63d4799b6a7094fcf39f1d1431e35ab3b82b03d5b7
- 432-source-diff.log · git -C tui diff af3099e187e8f87b9e751eade18f8641fd5ffd3c HEAD -- packages/supervisor/src/build.ts · 11:47  1 user, load averages: 2.45 2.51 2.65 · — · Exit status: 0 · cb33dd7a07842c05128815f13a8988a6ecd198b2204aa9af96c3638265b570fb
- 433-source-diff.log · git -C tui diff af3099e187e8f87b9e751eade18f8641fd5ffd3c HEAD -- apps/madbridge/src/tui/live/composition.ts · 11:47  1 user, load averages: 2.45 2.51 2.65 · — · Exit status: 0 · 35ea09d72831a178d528fce52ba9e09535c55421f8c2cb9476bbb7106b2e39cb
- 434-source-diff.log · git -C tui diff af3099e187e8f87b9e751eade18f8641fd5ffd3c HEAD -- packages/broker/src/in-process-client.ts · 11:47  1 user, load averages: 2.45 2.51 2.65 · — · Exit status: 0 · b39d451cd23a26e62b08c16b0142bf7e198c537403b1c9663b89380d0328f3ec
- 435-source-diff.log · git -C tui diff af3099e187e8f87b9e751eade18f8641fd5ffd3c HEAD -- packages/protocol/src/capability-record.ts · 11:47  1 user, load averages: 2.45 2.51 2.65 · — · Exit status: 0 · 3c8c1d644665f726f5074aba7fb51ba894a35dc40803a2fd7ee32659f52ee514
- 436-source-diff.log · git -C tui diff af3099e187e8f87b9e751eade18f8641fd5ffd3c HEAD -- test/phase3a/harness-separation.test.ts · 11:47  1 user, load averages: 2.45 2.51 2.65 · — · Exit status: 0 · 9497cefc1b79d47bc74019186ebedd736b82e930161d1e3963ae638e8c49ed5c
- 437-source-diff.log · git -C tui diff af3099e187e8f87b9e751eade18f8641fd5ffd3c HEAD -- test/phase3a/architecture-phase3a.test.ts · 11:47  1 user, load averages: 2.45 2.51 2.65 · — · Exit status: 0 · 37155b815f970a488afb439ad778040e6843755092b5d3671b83bf36a077a7c9
- 438-source-diff.log · git -C tui diff af3099e187e8f87b9e751eade18f8641fd5ffd3c HEAD -- packages/broker/test/in-process-client.test.ts · 11:47  1 user, load averages: 2.45 2.51 2.65 · — · Exit status: 0 · 5611bdf573ecbd1090fb5367ded35783273da027f61321222fd627cff618073b
- 439-source-diff.log · git -C tui diff af3099e187e8f87b9e751eade18f8641fd5ffd3c HEAD -- test/phase3b/offline.ts · 11:47  1 user, load averages: 2.45 2.51 2.65 · — · Exit status: 0 · 5a020b6757335e99e62c8e6619ca18f34cbb9589f0d24b98ff838c0bfd3c20f3
- 440-head-importers.log · python3 /private/tmp/h3-builder.gQ5RzhNk/imports.py · 11:47  1 user, load averages: 2.45 2.51 2.65 · — · Exit status: 1 · 3b939dea7dfec19d2fe6c026d70aa3b7535e8d26ab4b1b83d9741906fe08620d
- 441-importer-diagnosis.log · h3_diagnose_import_lines · 11:48  1 user, load averages: 2.36 2.48 2.64 · — · Exit status: 0 · c00ca03fa236903be64398bf14851e4c0c91d7ec63ae3b7394f9b2b4d4c7cfbc
- 442-importer-text-receipt.log · h3_fix_import_receipt · 11:48  1 user, load averages: 2.61 2.53 2.65 · — · Exit status: 0 · a531491abdbc1cd3bc934880cfdd499c277d598055bc7077e461381e582644b2
- 443-head-importers.log · python3 /private/tmp/h3-builder.gQ5RzhNk/imports.py · 11:48  1 user, load averages: 2.61 2.53 2.65 · — · Exit status: 0 · 12745b58c651ba811716beef8c17e4582d88e5f919b1b91298e3977a05328ca8
- 444-import-boundary-fix.log · h3_posix_boundaries · 11:48  1 user, load averages: 2.43 2.50 2.64 · — · Exit status: 0 · 1f0a24b6f788c99732c313f11399329c483f8606b38f115883b42d49bf6e0505
- 445-head-importers.log · python3 /private/tmp/h3-builder.gQ5RzhNk/imports.py · 11:48  1 user, load averages: 2.43 2.50 2.64 · — · Exit status: 0 · 58aa3e6a03cacb07d5f40a38c6ac50cfda0f0d72449ec00cfaafec6205192c0c
- 446-path-verification.log · python3 /private/tmp/h3-builder.gQ5RzhNk/verify-paths.py · 11:48  1 user, load averages: 2.78 2.57 2.66 · — · Exit status: 0 · 33d5f71b03631af41b6bbffaba989c3b3bee545ffc6c174d543cb7386ebfa5f1
- 447-branch-status.log · git -C tui status -sb · 11:48  1 user, load averages: 2.78 2.57 2.66 · — · Exit status: 0 · c7d9e22bd8a1d155a94741c892ab6abd452e2f05ee83f4acc72698acc99eb517
- 448-untracked.log · git -C tui ls-files --others --exclude-standard · 11:48  1 user, load averages: 2.78 2.57 2.66 · — · Exit status: 0 · 664c3ecca2bd792789193cc2445b01f5920648f1a7ea4e24ebafed5d2de2db15
- 449-aggregate-stat.log · git -C tui diff --stat af3099e187e8f87b9e751eade18f8641fd5ffd3c HEAD · 11:48  1 user, load averages: 2.78 2.57 2.66 · — · Exit status: 0 · 36e4125a12ddab37aa13c7ad6d64a0cb57ee2e8609eda7bebab2dfe74c145ae0
- 450-implementation-diff.log · Full command at the head of this log · 11:48  1 user, load averages: 2.78 2.57 2.66 · — · Exit status: 0 · 0abc4c99b9caa0cbbcbd2ce2543b50ac0ebb66c40e9ae139abbffa7b18c54d53
- 451-commits.log · git -C tui log --reverse --format=%H\ %P\ %s af3099e187e8f87b9e751eade18f8641fd5ffd3c..HEAD · 11:48  1 user, load averages: 2.78 2.57 2.66 · — · Exit status: 0 · 55719ba5fea56e5892279e6467ec2f63736099dde551356c8ce480fdbd2736f5
- 452-document-scan-deviations.log · h3_finalize_records · 11:49  1 user, load averages: 3.51 2.76 2.73 · — · Exit status: 0 · a0dc6ebc403285b8220ebe60ddf1854e7325985fae1f802133987ce0a9322c0e

## H3 second builder session

The second session continued offline at 65883f2f137efc7eff2ea47bc0cee27975216d80 on build/3b-h3-r1, with binding base af3099e187e8f87b9e751eade18f8641fd5ffd3c. DEC-20261201-01 Addendum 1 has SHA-256 66388d9a15aa76343266bd9bd37cfb8105935f6a8982ed20863f3c7500804d0f. Its B2 keeps the first session’s record through its index and manifest, B5 pins the rebuilt environment, B6 re-seats the same actor and starts logs at 488, B7 leaves delivery and the new exact-head review to the Founder, and B8 records the platform. The second-session prompt has SHA-256 1da054fef893e2974a4b16891231bf67c04cc19ba7bb44321126b24b92a2c59b. The first-session prompt and cleanup ruling remain binding as amended. The binding prompt checksum and file-list checks are in logs 498–499.

### Identity and preflight

Codex, OpenAI GPT-6, root primary agent, Default collaboration mode. The exact model identifier, reasoning effort, session UUID, standalone approval field and reviewer field were not shown. The Founder supplied on-request approvals, answers in person and confirmed no loaded MCP servers. The sandbox was workspace-write, managed filesystem, restricted network. The harness showed functions and its exec, wait, request_user_input, request_user_input_async, send_message_to_user_async, and internal apply_patch, exec_command, write_stdin and clock__curr_time. It showed clock.sleep and collaboration.followup_task, interrupt_agent, list_agents, send_message and wait_agent, with the six names of Addendum 2 B4 representing the other shown names, including the deferred namespace. No MCP operation or delegation ran. Role-Id builder, Actor-Id session:codex/3b-h3-r1, Execution-Surface codex.

Logs 488–493 record the governed CLI, pwd, branch, full head and the git identity daley40-lab, 293512385+daley40-lab@users.noreply.github.com. Log 488 printed verbatim:

```text
WARNING: proceeding, even though we could not create PATH aliases: Operation not permitted (os error 1)
codex-cli 0.167.0
```

The required paths were /Users/michaeldaley/.bun/bin/bun and /Users/michaeldaley/.bun/bin/bunx. The successful runtime checks recorded Bun 1.4.2, full revision 744846f844374847c902b5e7fd59b4342a51ef99, and binary SHA-256 35d20dd0263e5c950194434b925454fdfa9ba6e4467da960410fa05b08a7a5b5. The reopened runtime check also read the link target bun. Darwin arm64, macOS 27.2.1 build 26B131, Node.js v26.14.0, in logs 516–519.

Logs 500–505 record origin/main and the local and remote tracking branch at the expected heads, 11 commits, clean status and an empty stash. Logs 506–509 verify the first-session build log and evidence packet and the build.ts pin. Logs 510–515 verify the four PR artifacts, first-session records, session log inventory and empty evidence folder. The authority hashes at HEAD matched all 40 pins in log 541. The signatures with alternate formatting are in log 543. Log 544 contains the authority files read with git show at HEAD. The first-session log records precondition 4 and its finding that the binding base named no mock.module file.

### Resumptions and command corrections

The first halt concerned the order of reading the binding documents and making the identity report. The unlogged preparatory commands changed no file and made no network call. The shell commands as run were:

```sh
cat prompt/DEC-20261201-01-addendum-1-reinstall.md prompt/builder-prompt-h3-codex-macbook.md prompt/resume-h3-1-cleanup-wait.md
sed -n '12,130p' prompt/builder-prompt-h3-codex-macbook.md
sed -n '8,10p' prompt/builder-prompt-h3-codex-macbook.md
rg -A 10 '^THE TOOLS YOU CALL|^TEST OUTPUT' prompt/builder-prompt-h3-codex-macbook.md
```

An exec metadata read listed available tool names before these shell reads. The Founder upheld the halt, accepted this prompt deviation and kept the identity report. The signed first resume message, SHA-256 bfb421b7838de48e2725de28a360f2e891297b2f0bf2f15de688eabba7b2f5d1, follows in full.

```text
FIRST RESUME MESSAGE OF H3'S SECOND SESSION: a message from the Founder to H3's second builder session, session:codex/3b-h3-r1, under its second-session prompt, builder-prompt-h3-s2-codex-macbook.md, SHA-256 1da054fef893e2974a4b16891231bf67c04cc19ba7bb44321126b24b92a2c59b, and Addendum 1 of DEC-20261201-01, DEC-20261201-01-addendum-1-reinstall.md, SHA-256 66388d9a15aa76343266bd9bd37cfb8105935f6a8982ed20863f3c7500804d0f, as commit b212e4a6eba993a72a3b94ec523861efb6c2bff8 of the transfer branch of MADVenturesLLC/madventures-tui holds them, with the builder prompt and my first resume message as that prompt reads them.

1. Your halt is upheld, and its cause is my prompt, not your work. Item 1 of the second-session prompt told you to read the builder prompt, my first resume message and Addendum 1 in full before your first command, and FIRST of the builder prompt requires your identity report before your first command. Reading those files takes commands, so you could not meet both. The read-only commands you ran to read them, before your identity report and without logs, are a deviation of my prompt. I accept them: they are not a halt under B32, not a deviation of your work and not a verdict, and they add no round.
2. The identity report in your halt stands as the report FIRST requires, with the model's exact identifier and the reasoning effort recorded as not shown, as FIRST says. Now run the commands FIRST requires after that report, each logged as TEST OUTPUT says, with your log numbers from 488: the governed build's --version, pwd, git -C tui branch --show-current, git -C tui rev-parse HEAD, git -C tui config user.name, git -C tui config user.email and the runtime check of THE TEST RUNTIME. Stop and report as FIRST says if any of them differs from what FIRST requires, reading 65883f2f137efc7eff2ea47bc0cee27975216d80 as HEAD, as item 3 of the second-session prompt does. Then go on with item 3 of the second-session prompt and the rest of it, unchanged.
3. The part you append to the build log under item 5 of the second-session prompt records this halt and this message, which you quote in full; each read-only command you ran before your identity report, as you ran it; and that those commands changed no file and made no network call. Your final report and the pull request body list this halt and this deviation among the deviations. This message is not placed in prompt/: after a resumption, prompt/ is as item 3 (a) of the second-session prompt says. The act that records H3's merge records this message by its SHA-256, as the transfer branch holds it.
4. Everything else is as the second-session prompt says.

Signed: Michael Daley, 2026-12-07
```

The second halt concerned the missing pinned bunx entry point. Log 494 has SHA-256 34a9776f9d31088d63c6efe2bf17327534b16f0919fef87132f9c1385720fb58. It found /opt/homebrew/bin/bunx and stopped before starting Bun. The Founder upheld the halt as an environment deviation and made the link. The signed second resume message, SHA-256 857a89840a269b225a36fef2ff882f1b05f0439eb1f546ee1e963b12aa21266f as quoted here, follows in full.

```text
SECOND RESUME MESSAGE OF H3'S SECOND SESSION: a message from the Founder to H3's second builder session, session:codex/3b-h3-r1, under its second-session prompt, builder-prompt-h3-s2-codex-macbook.md, SHA-256 1da054fef893e2974a4b16891231bf67c04cc19ba7bb44321126b24b92a2c59b, Addendum 1 of DEC-20261201-01, SHA-256 66388d9a15aa76343266bd9bd37cfb8105935f6a8982ed20863f3c7500804d0f, and my first resume message of this session, resume-h3-s2-1-unlogged-reads.md, SHA-256 bfb421b7838de48e2725de28a360f2e891297b2f0bf2f15de688eabba7b2f5d1, as commit 500a86d4bf00e28f60970fa5a27bd0d23b56b561 of the transfer branch of MADVenturesLLC/madventures-tui holds them.

1. Your halt at log 494 is upheld, and its cause is my environment, not your work. My command of Addendum 1 B5, h3-env-rebuild.sh, made /Users/michaeldaley/.bun/bin/bun alone and not the bunx entry point beside it that THE TEST RUNTIME of the builder prompt requires, so command -v bunx found /opt/homebrew/bin/bunx. That is a deviation of my environment: not a halt of your work under B32, not a verdict, and it adds no round.
2. On 2026-12-07, in a terminal that is not an agent session, I made /Users/michaeldaley/.bun/bin/bunx a symbolic link to bun in the same folder, by this command, which changed nothing else:
cd ~ && B=/Users/michaeldaley/.bun/bin && test ! -e "$B/bunx" && test "$(shasum -a 256 "$B/bun" | cut -c1-64)" = 35d20dd0263e5c950194434b925454fdfa9ba6e4467da960410fa05b08a7a5b5 && ln -s bun "$B/bunx" && test "$(readlink "$B/bunx")" = bun && test "$(cd "$B" && shasum -a 256 bunx | cut -c1-64)" = 35d20dd0263e5c950194434b925454fdfa9ba6e4467da960410fa05b08a7a5b5 && echo "BUNX LINKED" || echo "STOPPED"
Under Addendum 1 B5 item 4 that link is part of the Bun runtime that addendum makes; /Users/michaeldaley/.bun/bin/bun is unchanged.
3. Resume at the runtime check. Run it again as THE TEST RUNTIME says, logged with your next log number, 495, with readlink /Users/michaeldaley/.bun/bin/bunx added to it, which must print bun. Stop and report as that section says if anything differs. Then go on with item 3 of the second-session prompt and the rest of it, as my first resume message of this session says.
4. The part you append to the build log under item 5 of the second-session prompt records this halt, log 494 by its SHA-256, and this message, which you quote in full. Your final report and the pull request body list this halt and this deviation among the deviations. This message is not placed in prompt/. The act that records H3's merge records this message by its SHA-256, as the transfer branch holds it, and records the link of item 2.
5. Everything else is as the second-session prompt and my first resume message of this session say.

Signed: Michael Daley, 2026-12-07
```

Log 495 verified the repaired paths, digest, link and version but used the abbreviated bun --revision output and started the pinned Bun without escalation. Comparing that abbreviation with the full hash produced exit 1. Log 496 located the exact rule and log 497 used the prescribed Bun.revision probe with the Founder’s approval. The successful full revision check is the runtime result. Later runs used the per-command path and digest checks and escalated approvals.

The baseline install changed only the executable bit of packages/founder-act/src/main.ts. Logs 530–532 record the observed mode change and its restoration by chmod. Later installs used git checkout for the documented mode reset. Log 552 shows a malformed patch. Log 553 applied the intended correction without the malformed patch. Log 574’s first restore attempt used zsh’s special path variable, which prevented git from running after the output redirection. The immediate restore in log 575 verified the committed bytes and a clean path. Log 576 shows an unapplied first patch for 5b and log 577 the applied mutation. Searches in logs 525 and 564 returned no matches for their respective patterns. No failed acceptance run was repeated unchanged.

### Baseline and derived lists

The pinned frozen install and TypeScript check at the opening head passed. Bun’s baseline ran once under the approved load wait. The relevant receipts are 521–522 and 528–537. The lock digest before and after was a4456b4e2133404912b477ccf0196e4cfa41aed132f117d5ef85d4a25ce99830. The starting list in 550 reads the relative file headers and full result lines from log 537 and strips only runner timings. The base list in 551 subtracts the 22 tests named in the first-session report, each matched once, across eight files. The result is 2,197 passing tests across 190 files.

### Review and corrections

Copilot review 6145199039 at 65883f2f137efc7eff2ea47bc0cee27975216d80 opened threads 4765109352, 4765109315, 4765109171 and 4765109238. The Founder authorized the first three corrections and answered the fourth by keeping B21 item 5. The review adds no countable verdict or round. Prior exact-head Tier-2 PASS 7335707659 covers the first-session head. The Founder’s next delivery is followed by a new Tier-2 review at the corrected head.

Correction A, b6cf05934c09340159c6f84ccb426d0986b1c384, implements items 2a and 2b in terminateLiveGovernedProcesses. Each host records exceptions independently and keeps closing its stdin, attempting group containment and checking absence. A throwing first escalation selects the bypass path. A host still present at the monotonic outer bound rejects with Error message “live host containment incomplete” after bypass. A host gone with recorded exceptions rejects with an AggregateError, message “live host containment failed”, containing its original exceptions. Promise.allSettled joins every host. When every failure is incomplete, the shared incomplete Error is returned as the rejection. A single recorded-error rejection propagates intact. Multiple failures with recorded exceptions are carried in an AggregateError of the host failures. This preserves durable session_closing on a rejected terminator and the exact timeout message used by the original tests and evidence script.

The signal-zero probe guard has exclusive lower bounds of zero for PIDs and one for process groups. The guard applies to liveness probes alone. The build.ts pin on line 30 of test/phase3a/harness-separation.test.ts changed from 85e963de3099f75deec235b4ea61871505de58602a8d0660c80e20b302356509 to 6008fbf34221558b40698831460c34dd516c1580ce7d9cacc49d298b3c7f7287.

In the two-host regression, the builder and reviewer handles each reported the PID and process group of their own detached h3-process.ts process. The builder’s send threw. The reviewer sent no acknowledgement. After each handle recorded its group-kill call, fixture code terminated the process through its own PID and settled the facts on process exit. In the three item 2f cases, the launched facts respectively carried group 0, group 1 or child PID 0 while the other identities were from the process the fixture spawned. The host handle, launched fact and host resource always carried that spawned process’s positive PID. The child resources passed to escalation carried null childPid and pgid. The stand-in closeStdin and killPgid methods recorded calls without signalling. Under 5c the code under test made signal-zero probes of 0 for group 0, -1 for group 1, and 0 for PID 0. Those were presence probes only. Actual signals from the fixture and escalation were to the owned positive PIDs. Neither an invalid identity nor the test runner’s group was used as a group-kill target.

Correction B, 20561e8031e7e5ca05debed7303783b30c6a03cd, implements item 2c in closeActive. The first snapshot selects the in-flight close path for interrupted or closing. The original host fact drain proceeds. On settlement that path reads snapshots until closed, with 10 ms scheduler waits between reads and one shared AbortSignal. The single outer 5,000 ms scheduler deadline races the entire drain and phase wait. The drain timeout retains “host fact drain deadline”. A timeout while waiting for closed rejects with “session close deadline”. A rejected drain still leads to the phase wait. Snapshot failures propagate and the release runs in finally. Other entry phases and an initial rejected snapshot retain the original path. For comment 4765109238 the activate and present catches stay as B21 item 5 requires.

Amended B21 item 4, B27 item 3, ruling 1 and R2 allow the shared deadline to remain live after the drain only on this path. The 10 ms scheduler calls pace snapshots and use the same abort controller. There is one outer deadline timer and no second deadline for closed. The timer-name scans do not detect the scheduler calls. After the second post-drain snapshot, the controlled interruption completes and appends session_closed before ledger release. The stalled fixture observed rejection before its 6,500 ms ceiling. The isolated child test finished in 74.79 ms on Bun 1.4.2 with exit code zero and empty standard error. Break 5f left its deadline live and measured 5,051.874958 ms at the assertion, past the 2,500 ms limit. The handles for these composition-only tests exposed no process identity or signalling operations.

Ruling 2’s isolated module stand-in and both close rejection catches were checked with replayed breaks 1f and 1g. There is no new production import. Changed or added files holding relative package-source imports are apps/madbridge/src/tui/live/composition.ts, packages/supervisor/src/build.ts, packages/supervisor/test/h3-termination.test.ts, test/phase3b/h3-close-active.ts, test/phase3b/h3-containment.ts and test/phase3b/h3-interrupted-close.ts.

### Added tests

| File | Full name | Requirement |
| --- | --- | --- |
| packages/supervisor/test/h3-termination.test.ts | A throwing escalation still closes and kills both hosts before the terminator rejects | B27 item 2, item 2a |
| packages/supervisor/test/h3-termination.test.ts | The terminator resolves without probing launched child process group 0 | B27 item 2, items 2b and 2f |
| packages/supervisor/test/h3-termination.test.ts | The terminator resolves without probing launched child process group 1 | B27 item 2, items 2b and 2f |
| packages/supervisor/test/h3-termination.test.ts | The terminator resolves without probing launched child PID 0 | B27 item 2, items 2b and 2f |
| test/phase3b/h3-close-active.test.ts | An in-flight interruption appends session_closed before closeActive releases the ledger | B27 item 3, item 2c |
| test/phase3b/h3-close-active.test.ts | A stalled interruption rejects within the close bound and releases every resource | B27 item 3, item 2c |
| test/phase3b/h3-close-active.test.ts | An interruption that reaches closed immediately cancels the deadline in a child runtime | B27 item 3, item 2c |

The correction A focus run passed 15 tests across two files in log 558. The correction B focus run passed eight tests across two files in log 597. No assertion was removed or weakened.

### Breaks assigned to the Founder

1a under B15 and B16 item 2, as assigned and run by the Founder at the first-session head. At corrected build.ts line 766, omit the live-only selection of terminateLiveGovernedProcesses so the existing nonlive fallback is selected for the live composition. This restores premature closure. The target is test/phase3b/h3-founder-close.test.ts, “Founder close records session_closed after both hosts and their children and groups are gone”, assertion at test/phase3b/h3-founder-close.test.ts:11.

1b under B15 and B16 item 2, as assigned and run by the Founder at the first-session head. At corrected build.ts line 619, replace the per-host throw incomplete after the bound and bypass with return, allowing unconfirmed containment to resolve. The target file is packages/supervisor/test/h3-termination.test.ts and the assertion is packages/supervisor/test/h3-termination.test.ts:19 in each of “The live terminator rejects a host without a completed fact stream at the outer bound”, “Founder close leaves durable closing and shows NO RESULT on incomplete containment”, “Interruption leaves durable closing on incomplete containment” and “A published incident leaves durable closing on incomplete containment”.

The five other B15 breaks assigned to the Founder were 4.1, 4.2, 4.3, 4.4 and 4.5. Their statements and the Founder’s first delivery verification stand as recorded for the first-session head. This session declined no additional break.

### Evidence and limitations

Correction C, 40e73d58b0f563404f121350e070e00c248015cc, refreshed only docs/verification/phase-3b-h3-evidence.md, SHA-256 92c5506fc8a5630eab095591b9fbdc8ae931ce7fd29618c7a94c44fc201691bd. Log 657 ran the unchanged R7 script at commit B after the wait in 655. Log 659 verified four sources in evidence/corrected-2/ and the manifest. The evidence packet quotes their condensed values and describes the substitutions. The reinstall removed the first session’s original logs and eight transcripts. first-session/logs-index.txt, SHA-256 72555b4450c07b7f99dad5024e86ae927d04a92a6e122dea0019470362d75d49, and first-session/evidence-SHA256.txt, SHA-256 ff933a4b63bf64e02c179fcd105a3255bb6324b824705dcad3a8f174b88144d3, are their surviving records. The current evidence/SHA256.txt has SHA-256 8e672107afce276d40cfd0c2efa71021e8e7261c632b135afc034b0367a46d62.

### Declarations and delivery boundary

The test and evidence runs were offline. No production start or real surface ran. No real key was used, no Founder configuration folder was read, no process list was requested, and no process was signalled by the builder or these new tests other than processes the tests spawned. The regression fixtures used disposable roots. The code under test made signal-zero observations and contained its own governed fixture processes, including escalation and closing. The baseline and full suite exercised their existing offline rollback and containment fixtures. Capability records from the tests and evidence stayed under disposable storage roots. No approval source was added. The frozen installs were the only commands authorized to download packages. No GitHub operation, push, PR update, certification-host run, independent review or live run was made by this session. The Founder’s B16 delivery and B31 review follow this builder’s report.

### Baseline and full-run results

Bun output in 537-baseline-suite.log, SHA-256 6724f08a5974dd60e3fd5e2888a617356defbb4f47734b6e5a9c713393f0db26.

```text
(lines omitted)
 2219 pass
 0 fail
 29283 expect() calls
Ran 2219 tests across 198 files. [397.91s]
(lines omitted)
```

Bun output in 672-full-suite.log, SHA-256 ad50a5651e64d31f299b1176f78c1e2a8d55c341a3ff800ae46262835509a088.

```text
(lines omitted)
 2226 pass
 0 fail
 29301 expect() calls
Ran 2226 tests across 198 files. [388.73s]
(lines omitted)
```

The full run at correction C served corrections A, B and C. The frozen install and TypeScript check passed with the pinned lock digest and a clean tree after the documented executable-bit reset. The suite started at one-minute load 1.37. Log 680 contained 2,226 passing entries across 198 files. Log 681 found every binding-base and starting-head test under its original file and name with passing multiplicity. The arithmetic is 2,197 base + 22 first-session + 7 second-session = 2,226, and 190 base + 8 first-session + 0 second-session = 198 files. The run had no skips or todos.

Logs 682–690 record the changed paths, scope, full existing-file diffs and importer checks. At the binding base the existing-file allowances comprise the seven original B28 paths plus the authorized offline.ts close decision. The three modified binding-base test files are in-process-client.test.ts, architecture-phase3a.test.ts and harness-separation.test.ts. The full run found no additional modified path, removed, renamed or retyped path, added application source, manifest change, timer-name match or extra module stand-in. The only module stand-in naming was in the ruling 2 child. Log 684’s inspection pipeline closed tee early. Log 685 supplies the complete existing-file diff. No acceptance command was repeated for that inspection correction.

### Correction diffs

Diff with trailing whitespace removed from 688-second-session-diff.log, SHA-256 2a473cf984782e03d94898ccdb12595fb69caccb0183d1f46c7dd7b287c4f815.

```diff
(lines omitted)
diff --git a/apps/madbridge/src/tui/live/composition.ts b/apps/madbridge/src/tui/live/composition.ts
index 0195c84..6976d42 100644
--- a/apps/madbridge/src/tui/live/composition.ts
+++ b/apps/madbridge/src/tui/live/composition.ts
@@ -42,9 +42,11 @@ export function createStartAttesters(): LiveBuildInput["attesterFor"] {
 }

 export async function closeActive(state: PartialBuildState): Promise<void> {
+  let closeInFlight = false;
   try {
     try {
       const phase = (await state.client!.getSnapshot()).phase;
+      closeInFlight = phase === "interrupted" || phase === "closing";
       if (phase === "active" || phase === "paused") await state.broker!.founderClose(crypto.randomUUID());
     } finally {
       const controller = new AbortController();
@@ -52,11 +54,20 @@ export async function closeActive(state: PartialBuildState): Promise<void> {
         const drained = Promise.all(state.hosts.map(async host => {
           for await (const _ of host.handle.facts()) { /* Drain until the host finishes. */ }
         }));
+        let waitingForClosed = false;
+        const waitForClosed = async () => {
+          waitingForClosed = true;
+          for (;;) {
+            controller.signal.throwIfAborted();
+            if ((await state.client!.getSnapshot()).phase === "closed") return;
+            await scheduler.wait(10, { signal: controller.signal });
+          }
+        };
         // HOST_DEADLINES_MS.outerBound in packages/pty-host/src/signals.ts.
         const deadline = scheduler.wait(5000, { signal: controller.signal }).then(() => {
-          throw new Error("host fact drain deadline");
+          throw new Error(waitingForClosed ? "session close deadline" : "host fact drain deadline");
         });
-        await Promise.race([drained, deadline]);
+        await Promise.race([closeInFlight ? drained.finally(waitForClosed) : drained, deadline]);
       } finally { controller.abort(); }
     }
   } finally {
diff --git a/docs/verification/phase-3b-h3-evidence.md b/docs/verification/phase-3b-h3-evidence.md
index 9ea32fd..7dc2c9d 100644
--- a/docs/verification/phase-3b-h3-evidence.md
+++ b/docs/verification/phase-3b-h3-evidence.md
@@ -1,10 +1,10 @@
 # H3 offline evidence

-DEC-20261201-01 B29. Bun 1.4.2 on Darwin arm64. The real broker, ledger and session controls handled the requests. The four cited transcripts are in the corrected subdirectory of the builder’s evidence directory. The original run is retained at its root. Its SHA256.txt has SHA-256 ff933a4b63bf64e02c179fcd105a3255bb6324b824705dcad3a8f174b88144d3.
+DEC-20261201-01 B29. Bun 1.4.2 on Darwin arm64. The real broker, ledger and session controls handled the requests. The four transcripts are under evidence/corrected-2/ and are listed in evidence/SHA256.txt, SHA-256 8e672107afce276d40cfd0c2efa71021e8e7261c632b135afc034b0367a46d62. The record of the eight first-session transcripts at 65883f2f137efc7eff2ea47bc0cee27975216d80 is first-session/evidence-SHA256.txt, SHA-256 ff933a4b63bf64e02c179fcd105a3255bb6324b824705dcad3a8f174b88144d3.

 ## Offline · Founder close

-composeLiveSession launched the M2 end-stand-ins through two real PTY hosts. The founder client supplied their launched identities through its active snapshot. Signal 0 probed both hosts, both children and both groups immediately before the original session_closed append. Source corrected/founder-close.json, SHA-256 50087770a0da4b808ad22b5bdd08bc2572ad255d002ccf8d0b859c74effe9831.
+composeLiveSession launched the M2 end-stand-ins through two real PTY hosts. The founder client supplied their launched identities through its active snapshot. Signal 0 probed both hosts, both children and both groups immediately before the original session_closed append. Source corrected-2/founder-close.json, SHA-256 e32ea343f50519cfd8248720acbaddf11218049b0f37a26ab394cbb29fec872e.

 Both probe arrays omit the numeric host, child and group identifiers. Rows contains the final three entries. The initial hint and the intermediate words array are omitted. All displayed values are verbatim.

@@ -14,27 +14,27 @@ Both probe arrays omit the numeric host, child and group identifiers. Rows conta

 ## Offline · Rejected founder close

-A stand-in handle over a private child withheld the end of its fact stream. SessionControl used the in-process founder client of a real RuntimeBroker. Source corrected/rejection-founder.json, SHA-256 0a622fef0ecad67e9c65368c31503606c27ea2672bb49bd867b245cc4d017afa.
+A stand-in handle over a private child withheld the end of its fact stream. SessionControl used the in-process founder client of a real RuntimeBroker. Source corrected-2/rejection-founder.json, SHA-256 c5535559e2c7494f47880e0b4f0c62883ba26fc93bc5a3cc6542a82b5459da6d.

 Elapsed is monotonic milliseconds. The excerpt keeps the last two words and the last two rows. It omits calls and propagated. All other fields and values are verbatim.

 ```json
-{"operation":"founder","elapsed":5001.2862079999995,"rejected":true,"phase":"closing","words":["CLOSE SENT","NO RESULT"],"rows":[{"sequence":4,"event":"session_closing"},{"sequence":5,"event":"fencing_token_invalidated"}]}
+{"operation":"founder","elapsed":5001.361166,"rejected":true,"phase":"closing","words":["CLOSE SENT","NO RESULT"],"rows":[{"sequence":4,"event":"session_closing"},{"sequence":5,"event":"fencing_token_invalidated"}]}
 ```

 ## Offline · Rejected interruption

-A separate owned process and stand-in handle supplied the same incomplete containment to RuntimeBroker.interrupt. Source corrected/rejection-interrupt.json, SHA-256 6e03f8c8adfdfc50b3ae02579f5b6bc9d2e85211dfdce94ad0d6f40e1ac632be.
+A separate owned process and stand-in handle supplied the same incomplete containment to RuntimeBroker.interrupt. Source corrected-2/rejection-interrupt.json, SHA-256 629429828a8d56161b287a7bbd055fa6c713a4a9d6e31b3c08f1cf0f91a8ac75.

 Elapsed is monotonic milliseconds. Rows contains the last three entries. The excerpt omits calls and the empty words array. All other fields and values are verbatim.

 ```json
-{"operation":"interrupt","elapsed":5000.179665999999,"rejected":true,"propagated":true,"phase":"closing","rows":[{"sequence":4,"event":"session_interrupted"},{"sequence":5,"event":"fencing_token_invalidated"},{"sequence":6,"event":"session_closing"}]}
+{"operation":"interrupt","elapsed":5001.129334,"rejected":true,"propagated":true,"phase":"closing","rows":[{"sequence":4,"event":"session_interrupted"},{"sequence":5,"event":"fencing_token_invalidated"},{"sequence":6,"event":"session_closing"}]}
 ```

 ## Offline · PTY termination refusal

-The live founder client, its execution adapter’s client and an in-process founder client used the private transport stand-ins. Observers forwarded each host send and compared the ledger before and after dispatch. Source corrected/pty-refusal.json, SHA-256 2fac16c10734d1fdb617853ec9327d3222ffef59fcf4ceb9169e3e9072d221db.
+The live founder client, its execution adapter’s client and an in-process founder client used the private transport stand-ins. Observers forwarded each host send and compared the ledger before and after dispatch. Source corrected-2/pty-refusal.json, SHA-256 2fac16c10734d1fdb617853ec9327d3222ffef59fcf4ceb9169e3e9072d221db.

 The excerpt includes the entire legal array and omits the mismatch and closed cases. All displayed fields and values are verbatim.

@@ -46,7 +46,11 @@ The excerpt includes the entire legal array and omits the mismatch and closed ca

 All governed surface children were stand-ins. The healthy close used real PTY hosts. Rejection used stand-in host handles. No real surface ran. Nonlive builds through runTransactionalBuild or its internal seam retain the base callback at build.ts lines 698–709, which returns without waiting for process exit. B26 closes three process-timing failures without an identified cause. The ledger omits a control’s reason.

-Composition has the single 5,000 ms host-drain timer authorized by ruling 1. The existing timer scans match names and do not detect it. Ruling 2’s B27 item 4 test uses a module stand-in in an isolated child before importing composition. The stand-in returns a successful preflight and synthetic build and rejects an unexpected rollback.
+Composition holds the one 5,000 ms outer deadline timer of ruling 1. Under second-session item 2c, an in-flight close uses the same deadline and AbortController for the fact drain and the wait for closed. The 10 ms scheduler waits pace consecutive snapshot reads under that signal and add no separate deadline. Once a read observes closed, closeActive aborts the controller and releases the resources. The name-based timer scans do not detect the scheduler calls. On Bun 1.4.2 the in-flight close child test finished in 74.79 ms with exit code 0 and empty standard error. Break 5f kept that child alive past the 2,500 ms assertion.
+
+Ruling 2’s B27 item 4 test uses a module stand-in in an isolated child before importing composition. The stand-in returns a successful preflight and synthetic build and rejects an unexpected rollback.
+
+The MacBook reinstall removed the first session’s command logs and source transcripts, as Addendum 1 A3 records. The first-session log index and evidence manifest carry their record.

 ### Relative source imports

@@ -83,3 +87,9 @@ The following H3 files add or retain relative package-source imports, including
 - test/phase3b/h3-rejection.ts — ../../packages/broker/src/pty-host-supervisor, ../../packages/supervisor/src/build.

 The ruling 2 child, test/phase3b/h3-composition-child.ts, also addresses ../../packages/supervisor/src/index for its isolated stand-in. The evidence script imports application composition and the H3 test observers by relative path.
+
+The second session changed or added these files with relative package-source imports. The preceding list already covers composition.ts, build.ts and h3-close-active.ts.
+
+- packages/supervisor/test/h3-termination.test.ts — ../src/build.
+- test/phase3b/h3-containment.ts — ../../packages/broker/src/pty-host-supervisor.
+- test/phase3b/h3-interrupted-close.ts — ../../packages/broker/src/pty-host-supervisor, ../../packages/supervisor/src/build, ../../apps/madbridge/src/tui/live/composition.
diff --git a/packages/supervisor/src/build.ts b/packages/supervisor/src/build.ts
index 590edfe..8c58faf 100644
--- a/packages/supervisor/src/build.ts
+++ b/packages/supervisor/src/build.ts
@@ -564,7 +564,13 @@ export async function terminateLiveGovernedProcesses(
   children: readonly BuildChildResource[],
 ): Promise<void> {
   const deadline = performance.now() + HOST_DEADLINES_MS.outerBound;
-  await Promise.all(hosts.map(async host => {
+  const incomplete = new Error("live host containment incomplete");
+  const results = await Promise.allSettled(hosts.map(async host => {
+    const errors: unknown[] = [];
+    const attempt = (action: () => void): void => {
+      try { action(); } catch (error) { errors.push(error); }
+    };
+    const killGroup = () => attempt(() => host.handle.killPgid());
     const child = children.find(resource => resource.executionId === host.executionId);
     const pids = new Set([host.hostPid]);
     const groups = new Set<number>();
@@ -578,28 +584,45 @@ export async function terminateLiveGovernedProcesses(
         if (fact.kind !== "launched") continue;
         pids.add(fact.childPid);
         groups.add(fact.pgid);
-        if (bypassed) host.handle.killPgid();
+        if (bypassed) killGroup();
       }
     };
     // A failed pump is terminal too. Neither stream outcome proves PID absence.
     void drain().then(() => { ended = true; }, () => { ended = true; });
     const pgid = child?.pgid ?? 0;
-    const outcome = await escalateWedgedHost(host.handle, pgid, host.hostPid);
-    bypassed = outcome.state !== "S1";
-    host.handle.closeStdin();
-    if (bypassed) host.handle.killPgid();
+    let delegated = false;
+    try {
+      const outcome = await escalateWedgedHost(host.handle, pgid, host.hostPid);
+      delegated = outcome.state === "S1";
+    } catch (error) {
+      errors.push(error);
+    }
+    bypassed = !delegated;
+    attempt(() => host.handle.closeStdin());
+    if (bypassed) killGroup();

     while (performance.now() < deadline) {
-      if (ended && [...pids].every(pid => !rollbackProcessAlive(pid))
-        && [...groups].every(group => !rollbackProcessAlive(-group))) return;
+      if (ended && [...pids].every(pid => !(pid > 0 && rollbackProcessAlive(pid)))
+        && [...groups].every(group => !(group > 1 && rollbackProcessAlive(-group)))) {
+        if (errors.length > 0) throw new AggregateError(errors, "live host containment failed");
+        return;
+      }
       await Bun.sleep(Math.min(10, Math.max(1, deadline - performance.now())));
     }
     // A delegated ladder that exhausted its completion bound permits bypass.
     bypassed = true;
-    if (outcome.state === "S1") await escalateWedgedHost(host.handle, pgid, host.hostPid);
-    host.handle.killPgid();
-    throw new Error("live host containment incomplete");
+    if (delegated) {
+      try { await escalateWedgedHost(host.handle, pgid, host.hostPid); }
+      catch (error) { errors.push(error); }
+    }
+    killGroup();
+    throw incomplete;
   }));
+  const failures = results.flatMap(result => result.status === "rejected" ? [result.reason] : []);
+  if (failures.length === 0) return;
+  if (failures.every(error => error === incomplete)) throw incomplete;
+  if (failures.length === 1) throw failures[0];
+  throw new AggregateError(failures, "live host containment failed");
 }

 export function runLiveTransactionalBuild(input: LiveBuildInput): Promise<BuildResult> {
diff --git a/packages/supervisor/test/h3-termination.test.ts b/packages/supervisor/test/h3-termination.test.ts
index 1aa407d..bb2d497 100644
--- a/packages/supervisor/test/h3-termination.test.ts
+++ b/packages/supervisor/test/h3-termination.test.ts
@@ -1,6 +1,8 @@
 import { expect, test } from "bun:test";
+import { startContainmentHost } from "../../../test/phase3b/h3-containment";
 import { privateFixture } from "../../../test/phase3b/h3-fixture";
 import { observeRejection } from "../../../test/phase3b/h3-rejection";
+import { terminateLiveGovernedProcesses } from "../src/build";

 const cases = [
   ["direct", "The live terminator rejects a host without a completed fact stream at the outer bound"],
@@ -35,3 +37,41 @@ for (const [operation, name] of cases) {
     } finally { fixture.dispose(); }
   }, 10000);
 }
+
+test("A throwing escalation still closes and kills both hosts before the terminator rejects", async () => {
+  const fixture = privateFixture();
+  try {
+    const first = await startContainmentHost(fixture, "builder", true);
+    try {
+      const second = await startContainmentHost(fixture, "reviewer");
+      try {
+        const rejected = await terminateLiveGovernedProcesses([first.host, second.host], [first.resource, second.resource])
+          .then(() => false, () => true);
+        expect(rejected).toBe(true);
+        const reached = [first, second].map(({ calls }) => [calls.includes("closeStdin"), calls.includes("killPgid")]);
+        expect(reached).toEqual([[true, true], [true, true]]);
+      } finally {
+        await second.finish();
+        await second.owner;
+      }
+    } finally { await first.finish(); }
+  } finally { fixture.dispose(); }
+}, 10000);
+
+const invalidIdentities = [
+  ["group-zero", "The terminator resolves without probing launched child process group 0"],
+  ["group-one", "The terminator resolves without probing launched child process group 1"],
+  ["pid-zero", "The terminator resolves without probing launched child PID 0"],
+] as const;
+
+for (const [identity, name] of invalidIdentities) {
+  test(name, async () => {
+    const fixture = privateFixture();
+    try {
+      const standIn = await startContainmentHost(fixture, "builder", false, identity);
+      try {
+        await expect(terminateLiveGovernedProcesses([standIn.host], [standIn.resource])).resolves.toBeUndefined();
+      } finally { await standIn.finish(); }
+    } finally { fixture.dispose(); }
+  }, 10000);
+}
diff --git a/test/phase3a/harness-separation.test.ts b/test/phase3a/harness-separation.test.ts
index 444d667..a27bef8 100644
--- a/test/phase3a/harness-separation.test.ts
+++ b/test/phase3a/harness-separation.test.ts
@@ -27,7 +27,7 @@ const EXCEPTIONS: Readonly<Record<string, { sha256: string; call?: string }>> =
     sha256: "9210012a505848a7379ab7b9cf9d840f33197de58f85b23c359653760479c603", call: "PAYLOAD_SHAPE[knownType](payload)",
   },
   "packages/supervisor/src/build.ts": {
-    sha256: "85e963de3099f75deec235b4ea61871505de58602a8d0660c80e20b302356509", call: "host.handle.facts()[Symbol.asyncIterator]()",
+    sha256: "6008fbf34221558b40698831460c34dd516c1580ce7d9cacc49d298b3c7f7287", call: "host.handle.facts()[Symbol.asyncIterator]()",
   },
 };

diff --git a/test/phase3b/h3-close-active.test.ts b/test/phase3b/h3-close-active.test.ts
index 2c76cb0..8e7e872 100644
--- a/test/phase3b/h3-close-active.test.ts
+++ b/test/phase3b/h3-close-active.test.ts
@@ -1,5 +1,6 @@
 import { expect, test } from "bun:test";
 import { observeChild, observeDrain } from "./h3-close-active";
+import { observeInterruptedClose } from "./h3-interrupted-close";

 const cases = [
   ["return", "A returning close bounds the fact drain and releases every resource"],
@@ -31,3 +32,26 @@ test("A settled fact stream immediately cancels the close deadline in a child ru
   expect(observation.released).toEqual(["builder", "reviewer", "client", "ledger"]);
   expect(observation.outcome).toBe("returned");
 }, 10000);
+
+test("An in-flight interruption appends session_closed before closeActive releases the ledger", async () => {
+  const observation = await observeInterruptedClose("completes");
+  expect(observation.order).toEqual(["session_closed", "builder", "reviewer", "client", "ledger"]);
+  expect(observation.outcome).toBe("returned");
+  expect(observation.elapsed).toBeLessThan(5000);
+}, 10000);
+
+test("A stalled interruption rejects within the close bound and releases every resource", async () => {
+  const observation = await observeInterruptedClose("stalls");
+  expect(observation.outcome).not.toBe("ceiling");
+  expect(observation.elapsed).toBeLessThan(6500);
+  expect(observation.outcome).toBe("session close deadline");
+  expect(observation.order).toEqual(["builder", "reviewer", "client", "ledger"]);
+}, 10000);
+
+test("An interruption that reaches closed immediately cancels the deadline in a child runtime", async () => {
+  const child = await observeChild("h3-interrupted-close-child.ts");
+  expect(child.elapsed).toBeLessThan(2500);
+  expect(child.stderr).toBe("");
+  expect(child.code).toBe(0);
+  expect(JSON.parse(child.stdout).outcome).toBe("returned");
+}, 10000);
diff --git a/test/phase3b/h3-close-active.ts b/test/phase3b/h3-close-active.ts
index 6a66802..d7c3f9a 100644
--- a/test/phase3b/h3-close-active.ts
+++ b/test/phase3b/h3-close-active.ts
@@ -67,7 +67,7 @@ export async function observeDrain(mode: "return" | "reject" | "interrupted" | "
   }
 }

-export async function observeChild(helper: "h3-drain-child.ts" | "h3-composition-child.ts") {
+export async function observeChild(helper: "h3-drain-child.ts" | "h3-composition-child.ts" | "h3-interrupted-close-child.ts") {
   const fixture = privateFixture();
   let timer: ReturnType<typeof setTimeout> | undefined;
   try {
diff --git a/test/phase3b/h3-containment.ts b/test/phase3b/h3-containment.ts
new file mode 100644
index 0000000..d95174c
--- /dev/null
+++ b/test/phase3b/h3-containment.ts
@@ -0,0 +1,56 @@
+import { spawn } from "node:child_process";
+import { once } from "node:events";
+import { fileURLToPath } from "node:url";
+import type { PtyHostHandle } from "../../packages/broker/src/pty-host-supervisor";
+import type { privateFixture } from "./h3-fixture";
+
+type InvalidIdentity = "group-zero" | "group-one" | "pid-zero";
+
+export async function startContainmentHost(
+  fixture: ReturnType<typeof privateFixture>,
+  executionId: string,
+  throwOnSend = false,
+  invalidIdentity?: InvalidIdentity,
+) {
+  const child = spawn(process.execPath, ["--no-env-file", fileURLToPath(new URL("./h3-process.ts", import.meta.url))], {
+    cwd: fixture.work, env: fixture.env, detached: true, stdio: ["pipe", "pipe", "ignore"],
+  });
+  const exited = once(child, "exit");
+  const factsEnded = Promise.withResolvers<void>();
+  const groupReached = Promise.withResolvers<void>();
+  const calls: string[] = [];
+  let stopping: Promise<void> | undefined;
+  const finish = () => stopping ??= (async () => {
+    if (child.pid !== undefined && child.exitCode === null && child.signalCode === null) child.kill("SIGKILL");
+    try { await exited; } finally { factsEnded.resolve(); }
+  })();
+  try {
+    const ready = await Promise.race([once(child.stdout, "data").then(([data]) => String(data)), exited.then(() => "")]);
+    const hostPid = child.pid;
+    if (ready !== "ready\n" || hostPid === undefined || hostPid <= 1) throw new Error("Private process failed to start");
+    const childPid = invalidIdentity === "pid-zero" ? 0 : hostPid;
+    const pgid = invalidIdentity === "group-zero" ? 0 : invalidIdentity === "group-one" ? 1 : hostPid;
+    const handle: PtyHostHandle = {
+      hostPid,
+      async *facts() {
+        yield { kind: "launched", hostPid, childPid, pgid, executionId };
+        await factsEnded.promise;
+      },
+      send(frame) {
+        calls.push(frame.kind);
+        if (throwOnSend) throw new Error("Synthetic send rejection.");
+      },
+      closeStdin() { calls.push("closeStdin"); },
+      killPgid() { calls.push("killPgid"); groupReached.resolve(); },
+    };
+    const owner = groupReached.promise.then(finish);
+    return {
+      host: { executionId, hostPid, handle },
+      resource: { executionId, hostPid, childPid: null, pgid: null, killPgid: handle.killPgid },
+      calls, finish, owner,
+    };
+  } catch (error) {
+    await finish();
+    throw error;
+  }
+}
diff --git a/test/phase3b/h3-interrupted-close-child.ts b/test/phase3b/h3-interrupted-close-child.ts
new file mode 100644
index 0000000..e4693d6
--- /dev/null
+++ b/test/phase3b/h3-interrupted-close-child.ts
@@ -0,0 +1,3 @@
+import { observeInterruptedClose } from "./h3-interrupted-close";
+
+if (import.meta.main) process.stdout.write(JSON.stringify(await observeInterruptedClose("completes")));
diff --git a/test/phase3b/h3-interrupted-close.ts b/test/phase3b/h3-interrupted-close.ts
new file mode 100644
index 0000000..5d9fc41
--- /dev/null
+++ b/test/phase3b/h3-interrupted-close.ts
@@ -0,0 +1,88 @@
+import { parseSurfaceId } from "@madventures/protocol";
+import type { PtyHostHandle } from "../../packages/broker/src/pty-host-supervisor";
+import type { PartialBuildState } from "../../packages/supervisor/src/build";
+import { closeActive } from "../../apps/madbridge/src/tui/live/composition";
+import { privateBroker } from "./h3-broker";
+import { privateFixture } from "./h3-fixture";
+
+export async function observeInterruptedClose(mode: "completes" | "stalls") {
+  const fixture = privateFixture();
+  const entered = Promise.withResolvers<void>();
+  const termination = Promise.withResolvers<void>();
+  const order: string[] = [];
+  let timer: ReturnType<typeof setTimeout> | undefined;
+  try {
+    const { ledger, broker, client } = await privateBroker(fixture.root, () => {
+      entered.resolve();
+      return termination.promise;
+    });
+    const append = ledger.append.bind(ledger);
+    ledger.append = event => {
+      const row = append(event);
+      if (event.event_type === "session_closed") order.push("session_closed");
+      return row;
+    };
+    const closeLedger = ledger.close.bind(ledger);
+    let ledgerReleased = false;
+    ledger.close = () => {
+      order.push("ledger");
+      closeLedger();
+      ledgerReleased = true;
+      // Let cleanup finish even if a break releases the ledger before polling.
+      if (mode === "completes") termination.resolve();
+    };
+    let drained = false, subsequentReads = 0;
+    const handle: PtyHostHandle = {
+      get hostPid(): number { throw new Error("Fact drain has no process identity"); },
+      async *facts() { drained = true; },
+      send() { throw new Error("Unexpected frame"); },
+      closeStdin() { throw new Error("Unexpected host close"); },
+      killPgid() { throw new Error("Unexpected group signal"); },
+    };
+    const state: PartialBuildState = {
+      sessionId: "offline-close", completedSteps: [], resources: [], storage: null, ledgerPath: null,
+      ledger, sessionOpenRow: null, broker,
+      client: {
+        ...client,
+        async getSnapshot() {
+          const snapshot = await client.getSnapshot();
+          if (drained && mode === "completes" && ++subsequentReads === 2) termination.resolve();
+          return snapshot;
+        },
+        async close() { order.push("client"); await client.close(); },
+      },
+      lifelines: [], hosts: [{ executionId: "builder", get hostPid(): number { return handle.hostPid; }, handle }],
+      children: [], reattestations: [], fencingToken: null, fencingTokenRow: null, fencingTokenIssued: false,
+      sessionActivatedRow: null, adapters: ["builder", "reviewer"].map(executionId => ({
+        executionId, surface: parseSurfaceId(executionId === "builder" ? "claude-code" : "madv-surface"),
+        client, host: handle, async disconnect() { order.push(executionId); },
+      })),
+    };
+    const interruption = broker.interrupt("child_failure", "Synthetic interruption.", "high", "incident", null, null)
+      .then(() => {}, () => {});
+    try {
+      await Promise.race([entered.promise, interruption.then(() => {
+        throw new Error("Interruption ended before entering the terminator");
+      })]);
+      const started = performance.now();
+      const completion = closeActive(state).then(() => "returned", (error: Error) => error.message);
+      const outcome = await Promise.race([completion, new Promise<"ceiling">(resolve => {
+        timer = setTimeout(() => resolve("ceiling"), 6500);
+      })]);
+      const observation = { outcome, elapsed: performance.now() - started, order: [...order] };
+      // Finish a deliberately stalled interruption only after recording the close outcome.
+      if (ledgerReleased) termination.reject(new Error("Synthetic cleanup refusal."));
+      else termination.resolve();
+      await completion;
+      return observation;
+    } finally {
+      termination.resolve();
+      await interruption;
+      await client.close();
+      if (!ledgerReleased) closeLedger();
+    }
+  } finally {
+    clearTimeout(timer);
+    fixture.dispose();
+  }
+}
(lines omitted)
```

### Deliberate breaks and restores

#### Break 5a

Diff with trailing whitespace removed from 568-break-5a-diff.log, SHA-256 48f27ded5e7225e1a85b3a58c1dd74a9f5b65de21fba227496db029130ba037a.

```diff
(lines omitted)
diff --git a/packages/supervisor/src/build.ts b/packages/supervisor/src/build.ts
index 8c58faf..027274a 100644
--- a/packages/supervisor/src/build.ts
+++ b/packages/supervisor/src/build.ts
@@ -590,13 +590,8 @@ export async function terminateLiveGovernedProcesses(
     // A failed pump is terminal too. Neither stream outcome proves PID absence.
     void drain().then(() => { ended = true; }, () => { ended = true; });
     const pgid = child?.pgid ?? 0;
-    let delegated = false;
-    try {
-      const outcome = await escalateWedgedHost(host.handle, pgid, host.hostPid);
-      delegated = outcome.state === "S1";
-    } catch (error) {
-      errors.push(error);
-    }
+    const outcome = await escalateWedgedHost(host.handle, pgid, host.hostPid);
+    const delegated = outcome.state === "S1";
     bypassed = !delegated;
     attempt(() => host.handle.closeStdin());
     if (bypassed) killGroup();
(lines omitted)
```

Target assertions and all peer results from 572-break-5a-test.log, SHA-256 a9f11d94c9694818c16cc3da419d41cb33433647b07d96fa0b63b02a2553761b.

```text
(lines omitted)
packages/supervisor/test/h3-termination.test.ts:
(pass) The live terminator rejects a host without a completed fact stream at the outer bound [5025.54ms]
(pass) Founder close leaves durable closing and shows NO RESULT on incomplete containment [5037.31ms]
(pass) Interruption leaves durable closing on incomplete containment [5036.63ms]
(pass) A published incident leaves durable closing on incomplete containment [5035.11ms]
47 |       try {
48 |         const rejected = await terminateLiveGovernedProcesses([first.host, second.host], [first.resource, second.resource])
49 |           .then(() => false, () => true);
50 |         expect(rejected).toBe(true);
51 |         const reached = [first, second].map(({ calls }) => [calls.includes("closeStdin"), calls.includes("killPgid")]);
52 |         expect(reached).toEqual([[true, true], [true, true]]);
                             ^
error: expect(received).toEqual(expected)

  [
    [
-     true,
-     true,
+     false,
+     false,
    ],
    [
      true,
      true,
    ],
  ]

- Expected  - 2
+ Received  + 2

      at <anonymous> (/Users/michaeldaley/builds/h3-r1/tui/packages/supervisor/test/h3-termination.test.ts:52:25)
(fail) A throwing escalation still closes and kills both hosts before the terminator rejects [314.65ms]
(pass) The terminator resolves without probing launched child process group 0 [291.68ms]
(pass) The terminator resolves without probing launched child process group 1 [295.93ms]
(pass) The terminator resolves without probing launched child PID 0 [295.96ms]

 7 pass
 1 fail
 42 expect() calls
Ran 8 tests across 1 file. [21.35s]
Tue Dec  8 02:43:08 UTC 2026
Exit status: 1
```

The restored path reported empty status and matching working and committed digests.
- 575-break-5a-restored.log · Restore break 5a from commit A, check clean status and equal digests · 21:43  7 users, load averages: 1.95 2.74 2.95 · Exit status: 0 · SHA-256 c2dd7146017b3357de93f4ded9992fc361623c350b1c6a887d256f69b02ca56e

#### Break 5b

Diff with trailing whitespace removed from 577-break-5b-diff.log, SHA-256 4ccdf649a182ae4715d147b6ebab5f773decb867cbaef43ac8923b5d10df2e25.

```diff
(lines omitted)
diff --git a/packages/supervisor/src/build.ts b/packages/supervisor/src/build.ts
index 8c58faf..9aca405 100644
--- a/packages/supervisor/src/build.ts
+++ b/packages/supervisor/src/build.ts
@@ -565,7 +565,7 @@ export async function terminateLiveGovernedProcesses(
 ): Promise<void> {
   const deadline = performance.now() + HOST_DEADLINES_MS.outerBound;
   const incomplete = new Error("live host containment incomplete");
-  const results = await Promise.allSettled(hosts.map(async host => {
+  await Promise.all(hosts.map(async host => {
     const errors: unknown[] = [];
     const attempt = (action: () => void): void => {
       try { action(); } catch (error) { errors.push(error); }
@@ -618,11 +618,6 @@ export async function terminateLiveGovernedProcesses(
     killGroup();
     throw incomplete;
   }));
-  const failures = results.flatMap(result => result.status === "rejected" ? [result.reason] : []);
-  if (failures.length === 0) return;
-  if (failures.every(error => error === incomplete)) throw incomplete;
-  if (failures.length === 1) throw failures[0];
-  throw new AggregateError(failures, "live host containment failed");
 }

 export function runLiveTransactionalBuild(input: LiveBuildInput): Promise<BuildResult> {
(lines omitted)
```

Target assertions and all peer results from 581-break-5b-test.log, SHA-256 678cc6524878cb31abc87e6e3b4d98ae0b0d15586cd4832ac0d2e8ea6f8c29fb.

```text
(lines omitted)
packages/supervisor/test/h3-termination.test.ts:
(pass) The live terminator rejects a host without a completed fact stream at the outer bound [5027.10ms]
(pass) Founder close leaves durable closing and shows NO RESULT on incomplete containment [5041.92ms]
(pass) Interruption leaves durable closing on incomplete containment [5034.93ms]
(pass) A published incident leaves durable closing on incomplete containment [5036.89ms]
47 |       try {
48 |         const rejected = await terminateLiveGovernedProcesses([first.host, second.host], [first.resource, second.resource])
49 |           .then(() => false, () => true);
50 |         expect(rejected).toBe(true);
51 |         const reached = [first, second].map(({ calls }) => [calls.includes("closeStdin"), calls.includes("killPgid")]);
52 |         expect(reached).toEqual([[true, true], [true, true]]);
                             ^
error: expect(received).toEqual(expected)

  [
    [
      true,
      true,
    ],
    [
-     true,
-     true,
+     false,
+     false,
    ],
  ]

- Expected  - 2
+ Received  + 2

      at <anonymous> (/Users/michaeldaley/builds/h3-r1/tui/packages/supervisor/test/h3-termination.test.ts:52:25)
(fail) A throwing escalation still closes and kills both hosts before the terminator rejects [296.79ms]
(pass) The terminator resolves without probing launched child process group 0 [291.94ms]
(pass) The terminator resolves without probing launched child process group 1 [291.79ms]
(pass) The terminator resolves without probing launched child PID 0 [292.90ms]

 7 pass
 1 fail
 42 expect() calls
Ran 8 tests across 1 file. [21.33s]
Tue Dec  8 02:44:46 UTC 2026
Exit status: 1
```

The restored path reported empty status and matching working and committed digests.
- 584-break-5b-restored.log · Restore break 5b from commit A and verify its status and SHA-256 · 21:44  7 users, load averages: 2.47 2.65 2.88 · Exit status: 0 · SHA-256 324e93c31f2d6a567a273682435c323c33fe9e68807046f2c87a9ccd02ab5530

#### Break 5c

Diff with trailing whitespace removed from 585-break-5c-diff.log, SHA-256 2b1dd27db20b71dd87da5a7dec9f2e35e68a0527c25be37f36861f7acfb71037.

```diff
(lines omitted)
diff --git a/packages/supervisor/src/build.ts b/packages/supervisor/src/build.ts
index 8c58faf..a3c0b58 100644
--- a/packages/supervisor/src/build.ts
+++ b/packages/supervisor/src/build.ts
@@ -602,8 +602,8 @@ export async function terminateLiveGovernedProcesses(
     if (bypassed) killGroup();

     while (performance.now() < deadline) {
-      if (ended && [...pids].every(pid => !(pid > 0 && rollbackProcessAlive(pid)))
-        && [...groups].every(group => !(group > 1 && rollbackProcessAlive(-group)))) {
+      if (ended && [...pids].every(pid => !rollbackProcessAlive(pid))
+        && [...groups].every(group => !rollbackProcessAlive(-group))) {
         if (errors.length > 0) throw new AggregateError(errors, "live host containment failed");
         return;
       }
(lines omitted)
```

Target assertions and all peer results from 589-break-5c-test.log, SHA-256 76af48d278dd439390b4c55adc4bad7f4784c814f0d5ed43ce5978fa65cd8df7.

```text
(lines omitted)
packages/supervisor/test/h3-termination.test.ts:
(pass) The live terminator rejects a host without a completed fact stream at the outer bound [5026.78ms]
(pass) Founder close leaves durable closing and shows NO RESULT on incomplete containment [5037.18ms]
(pass) Interruption leaves durable closing on incomplete containment [5034.40ms]
(pass) A published incident leaves durable closing on incomplete containment [5041.34ms]
(pass) A throwing escalation still closes and kills both hosts before the terminator rejects [304.22ms]
68 |   test(name, async () => {
69 |     const fixture = privateFixture();
70 |     try {
71 |       const standIn = await startContainmentHost(fixture, "builder", false, identity);
72 |       try {
73 |         await expect(terminateLiveGovernedProcesses([standIn.host], [standIn.resource])).resolves.toBeUndefined();
                                                                                                       ^
error: expect(received).resolves.toBeUndefined()

Expected promise that resolves
Received promise that rejected: Promise { <rejected> }

      at <anonymous> (/Users/michaeldaley/builds/h3-r1/tui/packages/supervisor/test/h3-termination.test.ts:73:99)
(fail) The terminator resolves without probing launched child process group 0 [5031.46ms]
68 |   test(name, async () => {
69 |     const fixture = privateFixture();
70 |     try {
71 |       const standIn = await startContainmentHost(fixture, "builder", false, identity);
72 |       try {
73 |         await expect(terminateLiveGovernedProcesses([standIn.host], [standIn.resource])).resolves.toBeUndefined();
                                                                                                       ^
error: expect(received).resolves.toBeUndefined()

Expected promise that resolves
Received promise that rejected: Promise { <rejected> }

      at <anonymous> (/Users/michaeldaley/builds/h3-r1/tui/packages/supervisor/test/h3-termination.test.ts:73:99)
(fail) The terminator resolves without probing launched child process group 1 [5033.13ms]
68 |   test(name, async () => {
69 |     const fixture = privateFixture();
70 |     try {
71 |       const standIn = await startContainmentHost(fixture, "builder", false, identity);
72 |       try {
73 |         await expect(terminateLiveGovernedProcesses([standIn.host], [standIn.resource])).resolves.toBeUndefined();
                                                                                                       ^
error: expect(received).resolves.toBeUndefined()

Expected promise that resolves
Received promise that rejected: Promise { <rejected> }

      at <anonymous> (/Users/michaeldaley/builds/h3-r1/tui/packages/supervisor/test/h3-termination.test.ts:73:99)
(fail) The terminator resolves without probing launched child PID 0 [5031.07ms]

 5 pass
 3 fail
 39 expect() calls
Ran 8 tests across 1 file. [35.55s]
Tue Dec  8 02:46:27 UTC 2026
Exit status: 1
```

The restored path reported empty status and matching working and committed digests.
- 590-break-5c-restored.log · Confirm the three break 5c assertion failures; restore build.ts and verify status and digest · 21:46  7 users, load averages: 2.40 2.54 2.81 · Exit status: 0 · SHA-256 0562629f13d639736bc071397f2780568b95afbd75875c0ad7685d6a4bf6a287

#### Break 5d

Diff with trailing whitespace removed from 603-break-5d-diff.log, SHA-256 034c0525db7e730ed14dd6383d595cf1e2ffc3a6051a749efd420a9da8c16405.

```diff
(lines omitted)
diff --git a/apps/madbridge/src/tui/live/composition.ts b/apps/madbridge/src/tui/live/composition.ts
index 6976d42..0a524f7 100644
--- a/apps/madbridge/src/tui/live/composition.ts
+++ b/apps/madbridge/src/tui/live/composition.ts
@@ -67,7 +67,7 @@ export async function closeActive(state: PartialBuildState): Promise<void> {
         const deadline = scheduler.wait(5000, { signal: controller.signal }).then(() => {
           throw new Error(waitingForClosed ? "session close deadline" : "host fact drain deadline");
         });
-        await Promise.race([closeInFlight ? drained.finally(waitForClosed) : drained, deadline]);
+        await Promise.race([drained, deadline]);
       } finally { controller.abort(); }
     }
   } finally {
(lines omitted)
```

Target assertions and all peer results from 607-break-5d-test.log, SHA-256 6bb6c86128e511d5076f03e7d73dd7d8e149c5ad2bfb78a6ed04bcd87e84229a.

```text
(lines omitted)
test/phase3b/h3-close-active.test.ts:
(pass) A returning close bounds the fact drain and releases every resource [5010.58ms]
(pass) A rejected close bounds the fact drain and releases every resource [5011.73ms]
(pass) An interrupted closing session bounds the fact drain and releases every resource [5011.54ms]
(pass) A settled fact stream immediately cancels the close deadline in a child runtime [47.55ms]
33 |   expect(observation.outcome).toBe("returned");
34 | }, 10000);
35 |
36 | test("An in-flight interruption appends session_closed before closeActive releases the ledger", async () => {
37 |   const observation = await observeInterruptedClose("completes");
38 |   expect(observation.order).toEqual(["session_closed", "builder", "reviewer", "client", "ledger"]);
                                 ^
error: expect(received).toEqual(expected)

  [
-   "session_closed",
    "builder",
    "reviewer",
    "client",
    "ledger",
  ]

- Expected  - 1
+ Received  + 0

      at <anonymous> (/Users/michaeldaley/builds/h3-r1/tui/test/phase3b/h3-close-active.test.ts:38:29)
(fail) An in-flight interruption appends session_closed before closeActive releases the ledger [6.57ms]
42 |
43 | test("A stalled interruption rejects within the close bound and releases every resource", async () => {
44 |   const observation = await observeInterruptedClose("stalls");
45 |   expect(observation.outcome).not.toBe("ceiling");
46 |   expect(observation.elapsed).toBeLessThan(6500);
47 |   expect(observation.outcome).toBe("session close deadline");
                                   ^
error: expect(received).toBe(expected)

Expected: "session close deadline"
Received: "returned"

      at <anonymous> (/Users/michaeldaley/builds/h3-r1/tui/test/phase3b/h3-close-active.test.ts:47:31)
(fail) A stalled interruption rejects within the close bound and releases every resource [5.15ms]
(pass) An interruption that reaches closed immediately cancels the deadline in a child runtime [35.35ms]

 5 pass
 2 fail
 36 expect() calls
Ran 7 tests across 1 file. [15.14s]
Tue Dec  8 02:49:22 UTC 2026
Exit status: 1
```

The restored path reported empty status and matching working and committed digests.
- 609-break-5d-restored.log · Confirm break 5d target assertion and restore composition.ts · 21:50  7 users, load averages: 0.82 1.72 2.40 · Exit status: 0 · SHA-256 d864900ccf62b8991989bc7e6f7e1b9d5fc8e9bf59d9edb409f2789e673f6dd9

#### Break 5e

Diff with trailing whitespace removed from 610-break-5e-diff.log, SHA-256 9457b413941dbe5abe7e194f52205a5c726abb82927462120f31e5105329e6a6.

```diff
(lines omitted)
diff --git a/apps/madbridge/src/tui/live/composition.ts b/apps/madbridge/src/tui/live/composition.ts
index 6976d42..41243ce 100644
--- a/apps/madbridge/src/tui/live/composition.ts
+++ b/apps/madbridge/src/tui/live/composition.ts
@@ -67,7 +67,9 @@ export async function closeActive(state: PartialBuildState): Promise<void> {
         const deadline = scheduler.wait(5000, { signal: controller.signal }).then(() => {
           throw new Error(waitingForClosed ? "session close deadline" : "host fact drain deadline");
         });
-        await Promise.race([closeInFlight ? drained.finally(waitForClosed) : drained, deadline]);
+        let factsSettled = false;
+        try { await Promise.race([drained.finally(() => { factsSettled = true; }), deadline]); }
+        finally { if (closeInFlight && factsSettled) await waitForClosed(); }
       } finally { controller.abort(); }
     }
   } finally {
(lines omitted)
```

Target assertions and all peer results from 614-break-5e-test.log, SHA-256 7918df8867dc0e27c8c7ca646a4414985136adce99b69d6cd23a6244592a6228.

```text
(lines omitted)
test/phase3b/h3-close-active.test.ts:
(pass) A returning close bounds the fact drain and releases every resource [5012.95ms]
(pass) A rejected close bounds the fact drain and releases every resource [5014.72ms]
(pass) An interrupted closing session bounds the fact drain and releases every resource [5016.63ms]
(pass) A settled fact stream immediately cancels the close deadline in a child runtime [53.46ms]
(pass) An in-flight interruption appends session_closed before closeActive releases the ledger [28.75ms]
40 |   expect(observation.elapsed).toBeLessThan(5000);
41 | }, 10000);
42 |
43 | test("A stalled interruption rejects within the close bound and releases every resource", async () => {
44 |   const observation = await observeInterruptedClose("stalls");
45 |   expect(observation.outcome).not.toBe("ceiling");
                                       ^
error: expect(received).not.toBe(expected)

Expected: not "ceiling"

      at <anonymous> (/Users/michaeldaley/builds/h3-r1/tui/test/phase3b/h3-close-active.test.ts:45:35)
(fail) A stalled interruption rejects within the close bound and releases every resource [6512.61ms]
(pass) An interruption that reaches closed immediately cancels the deadline in a child runtime [76.26ms]

 6 pass
 1 fail
 36 expect() calls
Ran 7 tests across 1 file. [21.73s]
Tue Dec  8 02:50:36 UTC 2026
Exit status: 1
```

The restored path reported empty status and matching working and committed digests.
- 615-break-5e-restored.log · Confirm break 5e target assertion; restore composition.ts and compare status and digest · 21:50  7 users, load averages: 1.34 1.76 2.39 · Exit status: 0 · SHA-256 43f9f9d6e8318d4471240c2bb688d98885bb7310bbf42294be74db5a306d49fe

#### Break 5f

Diff with trailing whitespace removed from 616-break-5f-diff.log, SHA-256 f3f9eb41c534243e9af31a07b3ddb0ab578b0a2f387b201b79d821f57a0b4b5a.

```diff
(lines omitted)
diff --git a/apps/madbridge/src/tui/live/composition.ts b/apps/madbridge/src/tui/live/composition.ts
index 6976d42..d8ee583 100644
--- a/apps/madbridge/src/tui/live/composition.ts
+++ b/apps/madbridge/src/tui/live/composition.ts
@@ -68,7 +68,7 @@ export async function closeActive(state: PartialBuildState): Promise<void> {
           throw new Error(waitingForClosed ? "session close deadline" : "host fact drain deadline");
         });
         await Promise.race([closeInFlight ? drained.finally(waitForClosed) : drained, deadline]);
-      } finally { controller.abort(); }
+      } finally { if (!closeInFlight) controller.abort(); }
     }
   } finally {
     const releases = await Promise.allSettled(state.adapters.map(async adapter => adapter.disconnect()));
(lines omitted)
```

Target assertions and all peer results from 620-break-5f-test.log, SHA-256 a4f74912972e3d4f987f58509afc5723b4fb069fa5ae7239ec3fbc4278e88867.

```text
(lines omitted)
test/phase3b/h3-close-active.test.ts:
(pass) A returning close bounds the fact drain and releases every resource [5012.10ms]
(pass) A rejected close bounds the fact drain and releases every resource [5014.26ms]
(pass) An interrupted closing session bounds the fact drain and releases every resource [5014.99ms]
(pass) A settled fact stream immediately cancels the close deadline in a child runtime [49.30ms]
(pass) An in-flight interruption appends session_closed before closeActive releases the ledger [29.76ms]
(pass) A stalled interruption rejects within the close bound and releases every resource [5009.20ms]
48 |   expect(observation.order).toEqual(["builder", "reviewer", "client", "ledger"]);
49 | }, 10000);
50 |
51 | test("An interruption that reaches closed immediately cancels the deadline in a child runtime", async () => {
52 |   const child = await observeChild("h3-interrupted-close-child.ts");
53 |   expect(child.elapsed).toBeLessThan(2500);
                             ^
error: expect(received).toBeLessThan(expected)

Expected: < 2500
Received: 5051.874958

      at <anonymous> (/Users/michaeldaley/builds/h3-r1/tui/test/phase3b/h3-close-active.test.ts:53:25)
(fail) An interruption that reaches closed immediately cancels the deadline in a child runtime [5058.94ms]

 6 pass
 1 fail
 36 expect() calls
Ran 7 tests across 1 file. [25.20s]
Tue Dec  8 02:51:03 UTC 2026
Exit status: 1
```

The restored path reported empty status and matching working and committed digests.
- 621-break-5f-restored.log · Confirm break 5f target assertion; restore composition.ts and compare status and digest · 21:51  7 users, load averages: 1.26 1.71 2.35 · Exit status: 0 · SHA-256 dd62ce044e782751dd306680e8a69a9825532e6340327105d5d87838956fcba8

#### Break 1c

Diff with trailing whitespace removed from 622-break-1c-diff.log, SHA-256 b90f4b99045e8273eeb56c065616822567fdfc60c8947142d06ca5fe7f54b08e.

```diff
(lines omitted)
diff --git a/apps/madbridge/src/tui/live/composition.ts b/apps/madbridge/src/tui/live/composition.ts
index 6976d42..f04a6a0 100644
--- a/apps/madbridge/src/tui/live/composition.ts
+++ b/apps/madbridge/src/tui/live/composition.ts
@@ -43,7 +43,7 @@ export function createStartAttesters(): LiveBuildInput["attesterFor"] {

 export async function closeActive(state: PartialBuildState): Promise<void> {
   let closeInFlight = false;
-  try {
+  {
     try {
       const phase = (await state.client!.getSnapshot()).phase;
       closeInFlight = phase === "interrupted" || phase === "closing";
@@ -70,7 +70,8 @@ export async function closeActive(state: PartialBuildState): Promise<void> {
         await Promise.race([closeInFlight ? drained.finally(waitForClosed) : drained, deadline]);
       } finally { controller.abort(); }
     }
-  } finally {
+  }
+  {
     const releases = await Promise.allSettled(state.adapters.map(async adapter => adapter.disconnect()));
     try { await state.client?.close(); } finally { state.ledger?.close(); }
     for (const release of releases) if (release.status === "rejected") throw release.reason;
(lines omitted)
```

Target assertions and all peer results from 626-break-1c-test.log, SHA-256 f5af71d54f7a5aeaba3b3407941566b8be22f068eafa5af14ee448f3bbef7be5.

```text
(lines omitted)
test/phase3b/h3-close-active.test.ts:
15 |     expect(observation.elapsed).toBeLessThan(6500);
16 |     expect(observation.outcome).toBe("host fact drain deadline");
17 |     expect(observation.drained).toEqual(["begin"]);
18 |     expect(observation.startingPhase).toBe(mode === "interrupted" ? "closing" : "active");
19 |     expect(observation.terminations).toBe(1);
20 |     expect(observation.released).toEqual(["builder", "reviewer", "client", "ledger"]);
                                      ^
error: expect(received).toEqual(expected)

- [
-   "builder",
-   "reviewer",
-   "client",
-   "ledger",
- ]
+ []

- Expected  - 6
+ Received  + 1

      at <anonymous> (/Users/michaeldaley/builds/h3-r1/tui/test/phase3b/h3-close-active.test.ts:20:34)
(fail) A returning close bounds the fact drain and releases every resource [5011.52ms]
15 |     expect(observation.elapsed).toBeLessThan(6500);
16 |     expect(observation.outcome).toBe("host fact drain deadline");
17 |     expect(observation.drained).toEqual(["begin"]);
18 |     expect(observation.startingPhase).toBe(mode === "interrupted" ? "closing" : "active");
19 |     expect(observation.terminations).toBe(1);
20 |     expect(observation.released).toEqual(["builder", "reviewer", "client", "ledger"]);
                                      ^
error: expect(received).toEqual(expected)

- [
-   "builder",
-   "reviewer",
-   "client",
-   "ledger",
- ]
+ []

- Expected  - 6
+ Received  + 1

      at <anonymous> (/Users/michaeldaley/builds/h3-r1/tui/test/phase3b/h3-close-active.test.ts:20:34)
(fail) A rejected close bounds the fact drain and releases every resource [5011.41ms]
15 |     expect(observation.elapsed).toBeLessThan(6500);
16 |     expect(observation.outcome).toBe("host fact drain deadline");
17 |     expect(observation.drained).toEqual(["begin"]);
18 |     expect(observation.startingPhase).toBe(mode === "interrupted" ? "closing" : "active");
19 |     expect(observation.terminations).toBe(1);
20 |     expect(observation.released).toEqual(["builder", "reviewer", "client", "ledger"]);
                                      ^
error: expect(received).toEqual(expected)

- [
-   "builder",
-   "reviewer",
-   "client",
-   "ledger",
- ]
+ []

- Expected  - 6
+ Received  + 1

      at <anonymous> (/Users/michaeldaley/builds/h3-r1/tui/test/phase3b/h3-close-active.test.ts:20:34)
(fail) An interrupted closing session bounds the fact drain and releases every resource [5014.41ms]
(pass) A settled fact stream immediately cancels the close deadline in a child runtime [57.15ms]
(pass) An in-flight interruption appends session_closed before closeActive releases the ledger [28.96ms]
43 | test("A stalled interruption rejects within the close bound and releases every resource", async () => {
44 |   const observation = await observeInterruptedClose("stalls");
45 |   expect(observation.outcome).not.toBe("ceiling");
46 |   expect(observation.elapsed).toBeLessThan(6500);
47 |   expect(observation.outcome).toBe("session close deadline");
48 |   expect(observation.order).toEqual(["builder", "reviewer", "client", "ledger"]);
                                 ^
error: expect(received).toEqual(expected)

- [
-   "builder",
-   "reviewer",
-   "client",
-   "ledger",
- ]
+ []

- Expected  - 6
+ Received  + 1

      at <anonymous> (/Users/michaeldaley/builds/h3-r1/tui/test/phase3b/h3-close-active.test.ts:48:29)
(fail) A stalled interruption rejects within the close bound and releases every resource [5010.20ms]
(pass) An interruption that reaches closed immediately cancels the deadline in a child runtime [75.63ms]

 3 pass
 4 fail
 39 expect() calls
Ran 7 tests across 1 file. [20.22s]
Tue Dec  8 02:51:43 UTC 2026
Exit status: 1
```

The restored path reported empty status and matching working and committed digests.
- 627-break-1c-restored.log · Confirm break 1c target assertion; restore composition.ts and compare status and digest · 21:51  7 users, load averages: 1.37 1.68 2.31 · Exit status: 0 · SHA-256 97ffb94beb6b969aceecf6c48dced58672f865aeca3c8a6f9284dc0d6e98b4ca

#### Break 1d

Diff with trailing whitespace removed from 628-break-1d-diff.log, SHA-256 0309037c4a70fa6b0823a2f89e894aa31dd2d632265d8852f401a62e17a3e095.

```diff
(lines omitted)
diff --git a/apps/madbridge/src/tui/live/composition.ts b/apps/madbridge/src/tui/live/composition.ts
index 6976d42..1dd681c 100644
--- a/apps/madbridge/src/tui/live/composition.ts
+++ b/apps/madbridge/src/tui/live/composition.ts
@@ -67,7 +67,8 @@ export async function closeActive(state: PartialBuildState): Promise<void> {
         const deadline = scheduler.wait(5000, { signal: controller.signal }).then(() => {
           throw new Error(waitingForClosed ? "session close deadline" : "host fact drain deadline");
         });
-        await Promise.race([closeInFlight ? drained.finally(waitForClosed) : drained, deadline]);
+        void deadline.catch(() => {});
+        await (closeInFlight ? drained.finally(() => Promise.race([waitForClosed(), deadline])) : drained);
       } finally { controller.abort(); }
     }
   } finally {
(lines omitted)
```

Target assertions and all peer results from 632-break-1d-test.log, SHA-256 06fe5ad9d482b601858d35b06ad24f75f7f892e5226384bcdf4d71eddc99de3b.

```text
(lines omitted)
test/phase3b/h3-close-active.test.ts:
 9 | ] as const;
10 |
11 | for (const [mode, name] of cases) {
12 |   test(name, async () => {
13 |     const observation = await observeDrain(mode);
14 |     expect(observation.outcome).not.toBe("ceiling");
                                         ^
error: expect(received).not.toBe(expected)

Expected: not "ceiling"

      at <anonymous> (/Users/michaeldaley/builds/h3-r1/tui/test/phase3b/h3-close-active.test.ts:14:37)
(fail) A returning close bounds the fact drain and releases every resource [6514.10ms]
 9 | ] as const;
10 |
11 | for (const [mode, name] of cases) {
12 |   test(name, async () => {
13 |     const observation = await observeDrain(mode);
14 |     expect(observation.outcome).not.toBe("ceiling");
                                         ^
error: expect(received).not.toBe(expected)

Expected: not "ceiling"

      at <anonymous> (/Users/michaeldaley/builds/h3-r1/tui/test/phase3b/h3-close-active.test.ts:14:37)
(fail) A rejected close bounds the fact drain and releases every resource [6513.60ms]
 9 | ] as const;
10 |
11 | for (const [mode, name] of cases) {
12 |   test(name, async () => {
13 |     const observation = await observeDrain(mode);
14 |     expect(observation.outcome).not.toBe("ceiling");
                                         ^
error: expect(received).not.toBe(expected)

Expected: not "ceiling"

      at <anonymous> (/Users/michaeldaley/builds/h3-r1/tui/test/phase3b/h3-close-active.test.ts:14:37)
(fail) An interrupted closing session bounds the fact drain and releases every resource [6511.40ms]
(pass) A settled fact stream immediately cancels the close deadline in a child runtime [44.73ms]
(pass) An in-flight interruption appends session_closed before closeActive releases the ledger [28.80ms]
(pass) A stalled interruption rejects within the close bound and releases every resource [5008.11ms]
(pass) An interruption that reaches closed immediately cancels the deadline in a child runtime [71.75ms]

 4 pass
 3 fail
 21 expect() calls
Ran 7 tests across 1 file. [24.71s]
Tue Dec  8 02:52:52 UTC 2026
Exit status: 1
```

The restored path reported empty status and matching working and committed digests.
- 633-break-1d-restored.log · Confirm break 1d target assertion; restore composition.ts and compare status and digest · 21:52  7 users, load averages: 1.51 1.65 2.25 · Exit status: 0 · SHA-256 8fbed966a6102e6a58f49a9e0a0228d799f27814c021cbd5e660a88b2da67111

#### Break 1e

Diff with trailing whitespace removed from 634-break-1e-diff.log, SHA-256 52bcd24ce58a974c818fe14cc745a9d9035dbc8dec799aaf6b84e4958f45a2e8.

```diff
(lines omitted)
diff --git a/apps/madbridge/src/tui/live/composition.ts b/apps/madbridge/src/tui/live/composition.ts
index 6976d42..0ba21a8 100644
--- a/apps/madbridge/src/tui/live/composition.ts
+++ b/apps/madbridge/src/tui/live/composition.ts
@@ -68,7 +68,7 @@ export async function closeActive(state: PartialBuildState): Promise<void> {
           throw new Error(waitingForClosed ? "session close deadline" : "host fact drain deadline");
         });
         await Promise.race([closeInFlight ? drained.finally(waitForClosed) : drained, deadline]);
-      } finally { controller.abort(); }
+      } finally { /* Wait runs to its deadline. */ }
     }
   } finally {
     const releases = await Promise.allSettled(state.adapters.map(async adapter => adapter.disconnect()));
(lines omitted)
```

Target assertions and all peer results from 638-break-1e-test.log, SHA-256 3f781f94eda27aa9d46676bc4c0718dd81f196447522c6ff626a6f3568cc104c.

```text
(lines omitted)
test/phase3b/h3-close-active.test.ts:
(pass) A returning close bounds the fact drain and releases every resource [5011.68ms]
(pass) A rejected close bounds the fact drain and releases every resource [5015.74ms]
(pass) An interrupted closing session bounds the fact drain and releases every resource [5016.00ms]
22 | }
23 |
24 | test("A settled fact stream immediately cancels the close deadline in a child runtime", async () => {
25 |   const child = await observeChild("h3-drain-child.ts");
26 |   expect(child.code).not.toBe("ceiling");
27 |   expect(child.elapsed).toBeLessThan(2500);
                             ^
error: expect(received).toBeLessThan(expected)

Expected: < 2500
Received: 5047.808041

      at <anonymous> (/Users/michaeldaley/builds/h3-r1/tui/test/phase3b/h3-close-active.test.ts:27:25)
(fail) A settled fact stream immediately cancels the close deadline in a child runtime [5054.78ms]
(pass) An in-flight interruption appends session_closed before closeActive releases the ledger [33.81ms]
(pass) A stalled interruption rejects within the close bound and releases every resource [5010.57ms]
48 |   expect(observation.order).toEqual(["builder", "reviewer", "client", "ledger"]);
49 | }, 10000);
50 |
51 | test("An interruption that reaches closed immediately cancels the deadline in a child runtime", async () => {
52 |   const child = await observeChild("h3-interrupted-close-child.ts");
53 |   expect(child.elapsed).toBeLessThan(2500);
                             ^
error: expect(received).toBeLessThan(expected)

Expected: < 2500
Received: 5045.413958000001

      at <anonymous> (/Users/michaeldaley/builds/h3-r1/tui/test/phase3b/h3-close-active.test.ts:53:25)
(fail) An interruption that reaches closed immediately cancels the deadline in a child runtime [5052.78ms]

 5 pass
 2 fail
 31 expect() calls
Ran 7 tests across 1 file. [30.21s]
Tue Dec  8 02:53:25 UTC 2026
Exit status: 1
```

The restored path reported empty status and matching working and committed digests.
- 639-break-1e-restored.log · Confirm break 1e target assertion; restore composition.ts and compare status and digest · 21:53  7 users, load averages: 1.25 1.56 2.19 · Exit status: 0 · SHA-256 52c98b4b6e9e9882fe2f2ac0eaeec305685ac0626c71d616961fd3ae3c1b5174

#### Break 1f

Diff with trailing whitespace removed from 640-break-1f-diff.log, SHA-256 b348186cfce26be5e1231af913a7baf84e76ed6f6a2506e8e7d475484345f181.

```diff
(lines omitted)
diff --git a/apps/madbridge/src/tui/live/composition.ts b/apps/madbridge/src/tui/live/composition.ts
index 6976d42..1e005d6 100644
--- a/apps/madbridge/src/tui/live/composition.ts
+++ b/apps/madbridge/src/tui/live/composition.ts
@@ -104,7 +104,7 @@ export async function composeLiveSession(start: Start): Promise<Result> {
     let closing: Promise<void> | undefined;
     const close = () => closing ??= closeActive(built.state);
     if (!built.state.client || built.snapshot.phase !== "active") {
-      await close().catch(() => {});
+      await close();
       return failed("activate");
     }
     try { await start.present(built.state.client); }
(lines omitted)
```

Target assertions and all peer results from 644-break-1f-test.log, SHA-256 852c15d27711469fa7fc78ded3ee867348db2a4a060d2ae01588ba17ff35e9af.

```text
(lines omitted)
test/phase3b/h3-composition-failures.test.ts:
 9 |   expect(cases).toHaveLength(2);
10 |   for (const [index, step] of (["activate", "present"] as const).entries()) {
11 |     const observation = cases[index];
12 |     expect(observation.calls).toEqual(["preflight", "build", ...(step === "present" ? ["present"] : []), "snapshot", "facts"]);
13 |     expect(observation.released).toEqual(["builder", "reviewer", "client", "ledger"]);
14 |     expect(observation.threw).toBe(false);
                                   ^
error: expect(received).toBe(expected)

Expected: false
Received: true

      at <anonymous> (/Users/michaeldaley/builds/h3-r1/tui/test/phase3b/h3-composition-failures.test.ts:14:31)
(fail) Activate and present report their own failures after a rejected close releases resources [75.68ms]

 0 pass
 1 fail
 6 expect() calls
Ran 1 test across 1 file. [89.00ms]
Tue Dec  8 02:53:28 UTC 2026
Exit status: 1
```

The restored path reported empty status and matching working and committed digests.
- 645-break-1f-restored.log · Confirm break 1f target assertion; restore composition.ts and compare status and digest · 21:53  7 users, load averages: 1.25 1.56 2.19 · Exit status: 0 · SHA-256 77040b75fccdc2f1dc7699a432b60f5ceb9c8dc878a504a2eed79e1de7a3896a

#### Break 1g

Diff with trailing whitespace removed from 646-break-1g-diff.log, SHA-256 4432d7d1eb3987accf6c4484de4cb4606b44f872ff638dc715a6df93e479ac8b.

```diff
(lines omitted)
diff --git a/apps/madbridge/src/tui/live/composition.ts b/apps/madbridge/src/tui/live/composition.ts
index 6976d42..a11c6b1 100644
--- a/apps/madbridge/src/tui/live/composition.ts
+++ b/apps/madbridge/src/tui/live/composition.ts
@@ -108,7 +108,7 @@ export async function composeLiveSession(start: Start): Promise<Result> {
       return failed("activate");
     }
     try { await start.present(built.state.client); }
-    catch { await close().catch(() => {}); return failed("present"); }
+    catch { await close(); return failed("present"); }
     return { exitCode: 0, close };
   } finally {
     caller.removeEventListener("abort", abort);
(lines omitted)
```

Target assertions and all peer results from 650-break-1g-test.log, SHA-256 3aaf334405a30c46f175ae7f3f7a65dfcfc041637836585230dfa3dd80d192cb.

```text
(lines omitted)
test/phase3b/h3-composition-failures.test.ts:
 9 |   expect(cases).toHaveLength(2);
10 |   for (const [index, step] of (["activate", "present"] as const).entries()) {
11 |     const observation = cases[index];
12 |     expect(observation.calls).toEqual(["preflight", "build", ...(step === "present" ? ["present"] : []), "snapshot", "facts"]);
13 |     expect(observation.released).toEqual(["builder", "reviewer", "client", "ledger"]);
14 |     expect(observation.threw).toBe(false);
                                   ^
error: expect(received).toBe(expected)

Expected: false
Received: true

      at <anonymous> (/Users/michaeldaley/builds/h3-r1/tui/test/phase3b/h3-composition-failures.test.ts:14:31)
(fail) Activate and present report their own failures after a rejected close releases resources [76.25ms]

 0 pass
 1 fail
 10 expect() calls
Ran 1 test across 1 file. [89.00ms]
Tue Dec  8 02:53:32 UTC 2026
Exit status: 1
```

The restored path reported empty status and matching working and committed digests.
- 651-break-1g-restored.log · Confirm break 1g target assertion; restore composition.ts and compare status and digest · 21:53  7 users, load averages: 1.23 1.55 2.18 · Exit status: 0 · SHA-256 15bc61d692ab4fca7c01d28183fb4aa69338c1f5716cbcdaf8bea7d2a49af348

Breaks 5a and 5b failed at the two-host assertion. Break 5c reached the resolution assertion in each of its three invalid-identity cases. Break 5d reached the durable append ordering assertion and also failed the stalled-close outcome. Break 5e reached the stalled-close ceiling assertion. Break 5f reached the child duration assertion. Replayed break 1d kept the post-drain phase wait bounded and attached a deadline rejection handler while the unbounded drain ran. Each of the three legacy drain tests failed at its ceiling assertion. In 1c the three original cleanup assertions failed, as did the new stalled-close cleanup assertion. In 1e both child cancellation cases reached the duration assertion. Breaks 1f and 1g reached the original rejected-close propagation check. All changed break paths were restored before the next commit. There were no inconclusive test runs. B15 assigned the two restated breaks to the Founder as recorded above.

### Current source transcript digests

```text
e32ea343f50519cfd8248720acbaddf11218049b0f37a26ab394cbb29fec872e  corrected-2/founder-close.json
c5535559e2c7494f47880e0b4f0c62883ba26fc93bc5a3cc6542a82b5459da6d  corrected-2/rejection-founder.json
629429828a8d56161b287a7bbd055fa6c713a4a9d6e31b3c08f1cf0f91a8ac75  corrected-2/rejection-interrupt.json
2fac16c10734d1fdb617853ec9327d3222ffef59fcf4ceb9169e3e9072d221db  corrected-2/pty-refusal.json
```

### Command receipts and log numbers

The number sequence began at 488. The following receipts include every pre-closing command log. For wait receipts the second line is the first load reading and the log retains all later readings. The gates follow the closing commit and are reported in the PR body and final report.

- 488-governed-version.log · /Users/michaeldaley/builds/codex-governed-0.167.0/node_modules/.bin/codex --version · 18:12  6 users, load averages: 1.67 2.14 2.16 · Exit status: 0 · SHA-256 87ed8ef01a353f5cb1b62038d7afd96c38724c584398f85d0ee0ace244f81313
- 489-pwd.log · pwd · 18:12  6 users, load averages: 2.02 2.20 2.18 · Exit status: 0 · SHA-256 d18d252027db1312c3c85de44e7cff238eccbcb024d143874c6c6635e024d412
- 490-branch.log · git -C tui branch --show-current · 18:12  6 users, load averages: 2.02 2.20 2.18 · Exit status: 0 · SHA-256 a62e54430d5f228f9d1a733c6a185731b17e2229f31c07bb3336f83c3b07605b
- 491-head.log · git -C tui rev-parse HEAD · 18:12  6 users, load averages: 2.02 2.20 2.18 · Exit status: 0 · SHA-256 4e284fe8d1cd7d7173ba31e0f81d3cb093bfcb6e72178e7593a547445a1e2922
- 492-git-name.log · git -C tui config user.name · 18:12  6 users, load averages: 2.02 2.20 2.18 · Exit status: 0 · SHA-256 720c4ecfc6695a656f0ab15d4714eb3cf8b8f4b2b56b4c48ad6ff79ec873f380
- 493-git-email.log · git -C tui config user.email · 18:12  6 users, load averages: 2.02 2.20 2.18 · Exit status: 0 · SHA-256 7cc1fbfb0b99b6693fba581612ce3c104dd518705f4dfc8eccc09ed56a2f067f
- 494-runtime.log · export PATH="/Users/michaeldaley/.bun/bin:$PATH"; command -v bun; command -v bunx; shasum -a 256 /Users/michaeldaley/.bun/bin/bun; bun --version; bun --revision · 18:12  6 users, load averages: 2.46 2.29 2.21 · Mon Dec  7 23:12:27 UTC 2026 to Mon Dec  7 23:12:27 UTC 2026 · Exit status: 1 · SHA-256 34a9776f9d31088d63c6efe2bf17327534b16f0919fef87132f9c1385720fb58
- 495-runtime.log · export PATH="/Users/michaeldaley/.bun/bin:$PATH"; command -v bun; command -v bunx; shasum -a 256 /Users/michaeldaley/.bun/bin/bun; readlink /Users/michaeldaley/.bun/bin/bunx; bun --version; bun --revision · 18:30  6 users, load averages: 2.78 2.82 2.58 · Mon Dec  7 23:30:17 UTC 2026 to Mon Dec  7 23:30:17 UTC 2026 · Exit status: 1 · SHA-256 07831d56556a9bbdd7df718a4021988800eb6a2e2a3abe545c1e06715c291f61
- 496-runtime-rule.log · rg -A 3 '^THE TEST RUNTIME' prompt/builder-prompt-h3-codex-macbook.md · 18:30  6 users, load averages: 2.63 2.79 2.57 · Exit status: 0 · SHA-256 4c0abd03bf2a5cd944062b5c2b1ee9ce8f9864ad97a16720b37a43ccddded235
- 497-runtime-corrected.log · export PATH="/Users/michaeldaley/.bun/bin:$PATH"; command -v bun; command -v bunx; shasum -a 256 /Users/michaeldaley/.bun/bin/bun; readlink /Users/michaeldaley/.bun/bin/bunx; bun --version; bun -e 'process.stdout.write(Bun.revision)' · 18:49  up 1 day, 21:45, 6 users, load averages: 5.70 2.81 2.38 · Mon Dec  7 23:49:02 UTC 2026 to Mon Dec  7 23:49:02 UTC 2026 · Exit status: 0 · SHA-256 92bab0b61a5a019c28fc863cd8cb4d13fbc356dc2161bc0d303f64a05e6d997b
- 498-prompt-hashes.log · prompt_check · 18:49  6 users, load averages: 7.97 3.33 2.57 · Exit status: 0 · SHA-256 17b350d370e132d7328ac86c3ce756662c80ea0e5d47e1efbcee71dd8b6428f8
- 499-prompt-list.log · ls -A prompt · 18:49  6 users, load averages: 7.97 3.33 2.57 · Exit status: 0 · SHA-256 07a7e8334ef55cd51db57d889b16aabb93c778408572f93852e7c75cd5275821
- 500-origin-main.log · git -C tui rev-parse origin/main · 18:49  7 users, load averages: 6.81 3.31 2.57 · Exit status: 0 · SHA-256 f703028a6ab22fce2138a02c84877effafef6d27c2881ceb84f9fed2260806ac
- 501-head.log · git -C tui rev-parse HEAD · 18:49  7 users, load averages: 6.81 3.31 2.57 · Exit status: 0 · SHA-256 3b32f8359d64c0289381adfa0f5b7fa64d427d5f1812777e188ffd8c0d2f057d
- 502-origin-branch.log · git -C tui rev-parse origin/build/3b-h3-r1 · 18:49  7 users, load averages: 6.81 3.31 2.57 · Exit status: 0 · SHA-256 208ae324accd35795beda11d67f621bb6a310862be85057ff2784fa3117e61e9
- 503-commit-count.log · git -C tui rev-list --count af3099e187e8f87b9e751eade18f8641fd5ffd3c..HEAD · 18:49  7 users, load averages: 6.81 3.31 2.57 · Exit status: 0 · SHA-256 54292eed161b64a9ab544126da5bdfef72539df9b5b88805d247527e721cc9f6
- 504-worktree.log · git -C tui status --porcelain --untracked-files=all · 18:49  7 users, load averages: 6.81 3.31 2.57 · Exit status: 0 · SHA-256 f2b8adb2c2c02e9e0821dff5b6293a27103c273ba5c7ec828689297cba74f19d
- 505-stash.log · git -C tui stash list · 18:49  7 users, load averages: 6.81 3.31 2.57 · Exit status: 0 · SHA-256 05c94aa386a0e61ca95d759028e7ea6b72dc803f54d4f0ccf79b5853e4805c14
- 506-build-log-hash.log · shasum -a 256 tui/docs/verification/phase-3b-h3-build-log.md · 18:49  7 users, load averages: 6.81 3.31 2.57 · Exit status: 0 · SHA-256 97b8f8a7fec57348dc37f4daab3cc15a3074c39ea2e499bded21a5ed7591b5b9
- 507-packet-hash.log · shasum -a 256 tui/docs/verification/phase-3b-h3-evidence.md · 18:49  7 users, load averages: 6.81 3.31 2.57 · Exit status: 0 · SHA-256 c157a85ae27e2b1fc421eca7230c0f4717e5e5aa9dbc2ee6face1b254b187166
- 508-build-hash.log · shasum -a 256 tui/packages/supervisor/src/build.ts · 18:49  7 users, load averages: 6.81 3.31 2.57 · Exit status: 0 · SHA-256 9cf63e9c52f22b070a3c0f0f9e4624b2fd4204d7e83b5a7344ddb985ba0f587a
- 509-build-pin.log · sed -n 30p tui/test/phase3a/harness-separation.test.ts · 18:49  7 users, load averages: 6.43 3.29 2.57 · Exit status: 0 · SHA-256 3695b5e363df415eb1ae50cbb0f23a98aeac5fdce79567310ac78ca6d9f858ac
- 510-pr-list.log · ls -A pr · 18:49  7 users, load averages: 6.43 3.29 2.57 · Exit status: 0 · SHA-256 35b94403b0d21691dc437ea53bc2945900937147503a8059981944b833b26d32
- 511-pr-hashes.log · shasum -a 256 pr/h3-halt-1-report.md pr/h3-report-1.md pr/pr-body.md pr/pr-title.txt · 18:49  7 users, load averages: 6.43 3.29 2.57 · Exit status: 0 · SHA-256 38c2e922277bbef95b98a1ec30b5a23e4b3d9c233a16c4975b0095ddaecc5280
- 512-first-session-list.log · ls -A first-session · 18:49  7 users, load averages: 6.43 3.29 2.57 · Exit status: 0 · SHA-256 24496a9dd65849ef6a072095a04dc306bec0c0923a38ad562fd5693319d4a543
- 513-first-session-hashes.log · shasum -a 256 first-session/evidence-SHA256.txt first-session/logs-index.txt · 18:49  7 users, load averages: 6.43 3.29 2.57 · Exit status: 0 · SHA-256 fa37946adb4efe9b0d4e921dafa8557b5a1f922d1673786bc5069334f4dd9ac6
- 514-logs-list.log · ls -A logs · 18:49  7 users, load averages: 6.43 3.29 2.57 · Exit status: 0 · SHA-256 a9408bc764b68c7ffecfc71ec6a61d46c6a51ea00c5cd428060cfd46fa2a2218
- 515-evidence-list.log · ls -A evidence · 18:49  7 users, load averages: 6.43 3.29 2.57 · Exit status: 0 · SHA-256 20f44e92ad887f80b96a84c24e9c91c416e156da0e35d6871f4df0f1c517670a
- 516-platform.log · uname -sm · 18:49  7 users, load averages: 6.43 3.29 2.57 · Exit status: 0 · SHA-256 9db431d4f0ed50a9b46979ac43a6badf52afd61fcd537b96aac9b3c11b90e625
- 517-macos-version.log · sw_vers -productVersion · 18:49  7 users, load averages: 6.43 3.29 2.57 · Exit status: 0 · SHA-256 647f05bccac8c9ecc6c318b55c10ee0f00e6acfad3d5c770ce0bb73f645091c0
- 518-macos-build.log · sw_vers -buildVersion · 18:49  7 users, load averages: 6.43 3.29 2.57 · Exit status: 0 · SHA-256 83579c08d0438fb2b765d10f29adf10e081dc3334473e65e6a283ddbf2bc29f9
- 519-node-version.log · node --version · 18:49  7 users, load averages: 6.43 3.29 2.57 · Exit status: 0 · SHA-256 0ecb4f62ef3eb13fd986c732bf0c66d86355d940b0009c42c1eab6831549e5f6
- 520-baseline-rules.log · rg -n '^5\. |^6\. ' prompt/builder-prompt-h3-codex-macbook.md · 18:49  7 users, load averages: 6.15 3.29 2.57 · Exit status: 0 · SHA-256 f88251f6524648c2d2256ac5e53d09b2ff34ca5e8af1eefffc0ad3ec2fded105
- 521-baseline-install-wait.log · Read one-minute load every 30 seconds for up to 20 minutes · 18:49  7 users, load averages: 5.66 3.23 2.56 · Exit status: 0 · SHA-256 b2f95adc55ec2d36d8c4b99dac14af5ea16c158009c9aee8d6f3967e08291b85
- 522-baseline-lock-before.log · shasum -a 256 tui/bun.lock · 18:49  7 users, load averages: 5.45 3.23 2.56 · Exit status: 0 · SHA-256 87953b301fd30ce13d241260d3aceb06cad229c1d2d75b0feee5a9c1d1b53989
- 523-h3-authority.log · git -C tui show HEAD:docs/decisions/DEC-20261201-01-m4-records-and-h3.md · 18:49  7 users, load averages: 5.22 3.25 2.58 · Exit status: 0 · SHA-256 9628ca159f89e94fc0c69b1274fb1e4ca84eddafcaf967c007fb943e5da1895f
- 524-h3-authority-hash.log · git -C tui show HEAD:docs/decisions/DEC-20261201-01-m4-records-and-h3.md | shasum -a 256 · 18:50  7 users, load averages: 5.35 3.34 2.62 · Exit status: 0 · SHA-256 d2bc6210348dcd603fadd43183158db951bb84e01f385ab083493eca5b0fe225
- 525-first-report-tests.log · rg -n -A 28 'tests by file|Twenty-two|22 tests|Tests added' pr/h3-report-1.md · 18:50  7 users, load averages: 5.00 3.30 2.61 · Exit status: 1 · SHA-256 2cdb861b9eb1665e132f73de4a87ceacb7b315cf194f2d79ece77e7fd216826b
- 526-first-report-list.log · head -n 120 pr/h3-report-1.md · 18:50  7 users, load averages: 4.68 3.27 2.60 · Exit status: 0 · SHA-256 86f96f7b5805a4b0a5f705a54e0b356af66ba61383f0398d28793e4a5ef8e369
- 527-report-test-section.log · rg -n '^4\.|^R[1-7] |2219 pass' pr/h3-report-1.md · 18:50  7 users, load averages: 4.63 3.32 2.63 · Exit status: 0 · SHA-256 276a0a6e935c77caf7dcb80675dcf36fee31f6c7778cca85b55a1be355f6444a
- 528-baseline-install.log · cd tui; verify pinned Bun paths and digest; bun install --frozen-lockfile · 20:09  up 1 day, 23:06, 7 users, load averages: 1.80 1.73 1.67 · Tue Dec  8 01:09:51 UTC 2026 to Tue Dec  8 01:09:54 UTC 2026 · Exit status: 0 · SHA-256 2de869ec58d192aeacd4f2ba3654d807ea367a6db02b21f21e60eea9fddd3816
- 529-baseline-lock-after.log · shasum -a 256 tui/bun.lock · 20:10  7 users, load averages: 1.91 1.76 1.68 · Exit status: 0 · SHA-256 356eb5af5433272f38a23b846aaa2da72e4090e35a6eca6bdd549d3f17553a95
- 530-baseline-install-status.log · git -C tui status --porcelain --untracked-files=all · 20:10  7 users, load averages: 1.91 1.76 1.68 · Exit status: 0 · SHA-256 d9d452b8db8b28c89e47db8abc4a71dc2390cbf1342949b671ea8386d992c9ae
- 531-install-mode-change.log · git -C tui diff --summary -- packages/founder-act/src/main.ts · 20:10  7 users, load averages: 2.80 1.95 1.75 · Exit status: 0 · SHA-256 e4f4863b3141ec4c690fbdd4f1f22a477e47dd59c592a355ea4a306a1eb5cbaa
- 532-install-mode-restored.log · chmod a-x tui/packages/founder-act/src/main.ts && git -C tui status --porcelain --untracked-files=all · 20:10  7 users, load averages: 2.97 2.00 1.77 · Exit status: 0 · SHA-256 9cec9f94d8a7ae90701375f176985d8a480aa56ba1563545a074f79c57f3ec4c
- 533-baseline-tsc.log · cd tui; verify pinned Bun paths and digest; bunx tsc --noEmit · 20:14  up 1 day, 23:11, 7 users, load averages: 1.79 1.95 1.80 · Tue Dec  8 01:14:51 UTC 2026 to Tue Dec  8 01:14:55 UTC 2026 · Exit status: 0 · SHA-256 be83e41b9e81b85c5e6459e616d722070f972a86d7e9b377359a465891f73d55
- 534-baseline-suite-runtime.log · Verify pinned Bun, then run bun --version and bun -e 'process.stdout.write(Bun.revision)' · 20:15  up 1 day, 23:12, 7 users, load averages: 2.15 2.03 1.84 · Tue Dec  8 01:15:31 UTC 2026 to Tue Dec  8 01:15:32 UTC 2026 · Exit status: 0 · SHA-256 0b06a8f4cad1f6c4a7f59793f9c436add45e4923e7461cf276cbe35bb0d56c9b
- 535-baseline-suite-wait.log · Read one-minute load every 30 seconds for up to 20 minutes · 20:29  up 1 day, 23:26, 7 users, load averages: 2.26 1.99 1.91 · Exit status: 0 · SHA-256 92867956e43bf9b1a4840eafa3c4f18ff81a43cc900fbe727e42ea553fd1ae6b
- 537-baseline-suite.log · cd tui; verify pinned Bun paths and digest; bun test · 20:29  up 1 day, 23:26, 7 users, load averages: 1.78 1.90 1.88 · Tue Dec  8 01:29:58 UTC 2026 to Tue Dec  8 01:36:36 UTC 2026 · Exit status: 0 · SHA-256 6724f08a5974dd60e3fd5e2888a617356defbb4f47734b6e5a9c713393f0db26
- 538-terminator-source.log · sed -n 540,615p tui/packages/supervisor/src/build.ts · 20:29  7 users, load averages: 2.16 1.98 1.91 · Exit status: 0 · SHA-256 55de6e9a7e51ff6cc2d80c596484bb5e4c5ba12c63948d99386975ce1941d459
- 539-close-and-tests.log · Read closeActive and H3 containment test names · 20:29  7 users, load averages: 1.98 1.94 1.90 · Exit status: 0 · SHA-256 df00d2de359c1392c8b1913e541c48d8ad29a4df10f1f1208a8ea6f51d4e9c7b
- 540-authority-list.log · Extract authority path and SHA-256 pairs from the binding prompt · 20:29  7 users, load averages: 1.93 1.93 1.89 · Exit status: 0 · SHA-256 404a464e0116955c12bc1ab7772d41f463b056193368bfdf62611c29aeef18c3
- 541-authority-checks.log · Verify authority hashes against git -C tui show HEAD:PATH and check issued acts for signatures · 20:30  7 users, load averages: 2.19 1.98 1.91 · Exit status: 0 · SHA-256 c410760265bc27883126708c6c9b94663fcd0e2ae2cae73af86ec2c249628ad6
- 542-first-session-added-tests.log · sed -n 220,254p pr/h3-report-1.md · 20:30  7 users, load averages: 2.62 2.08 1.95 · Exit status: 0 · SHA-256 dcc4d5dbbdd61659cf912d5eea13223f83704991811e3f9964aca43da449cd1a
- 543-authority-signatures.log · Read signature blocks of three authority documents with alternate signature formats · 20:30  7 users, load averages: 3.18 2.28 2.02 · Exit status: 0 · SHA-256 451abbbf1f245e9c7b61a5641baa40d6a4c5a891d6937a75cfd206da2ea653be
- 544-authority-documents.log · git -C tui show HEAD:PATH for every authority document in log 541 · 20:30  7 users, load averages: 3.00 2.25 2.01 · Exit status: 0 · SHA-256 39b91d845c255362b06b9d070af3d6cededa3461e67ac2b65afbc0df28de8e4d
- 545-h3-test-seams.log · Read H3 fixture helpers and the pinned escalation implementation · 20:30  7 users, load averages: 2.84 2.24 2.01 · }Exit status: 0 · SHA-256 acf0d73414833303f034b1e537b4e298f838a35dad3179085da6cf49cf195c12
- 546-h3-fixtures.log · Read H3 close, rejection and fixture helpers · 20:31  7 users, load averages: 2.65 2.29 2.04 · Exit status: 0 · SHA-256 210be6ae1cf0e38cc814246fecce5c492f0d9737885799fe31750fcfba968c7f
- 547-baseline-progress.log · tail -n 12 logs/537-baseline-suite.log · 20:32  7 users, load averages: 2.94 2.37 2.08 · Exit status: 0 · SHA-256 f00c09c6e16bc832544a636efeb568d8b95161242cfeb8cd72e5fe2964cce80c
- 548-escalation-stages.log · sed -n 1130,1256p tui/packages/broker/src/pty-host-supervisor.ts · 20:33  7 users, load averages: 3.46 2.62 2.19 · Exit status: 0 · SHA-256 f8f1d4c7a7202c810532c4683fec112b9e3a83b24562239d2489171409c0bece
- 549-commission-clauses.log · Extract H3 commission sections B14 through B25 from log 523 · 20:33  7 users, load averages: 3.83 2.81 2.27 · Exit status: 0 · SHA-256 dbf1c1f5566559b227a824732fea46106a6c05fd6a0fc6fc42d9a993e796c595
- 550-starting-test-list.log · List file, full test name and result from log 537 · 20:36  7 users, load averages: 3.57 3.39 2.62 · Exit status: 0 · SHA-256 d33575bfa7cdf2c66a69db563847507e73b67932647c76c65e5ecddd50f31e67
- 551-base-test-list.log · Subtract the 22 tests listed in pr/h3-report-1.md from the starting list · 20:36  7 users, load averages: 3.48 3.37 2.62 · Exit status: 0 · SHA-256 379efb8fe37b194278c23adc5fa73dcce097b3367c6cff9209c29ec9bf1e9b52
- 552-terminator-edit.log · patch the live terminator, then update the build.ts digest pin · 20:37  7 users, load averages: 15.18 5.99 3.58 · Exit status: 2 · SHA-256 518fdea1a5777dbb41d1d7462d579792a827fdd42aca94553c2f4c53ad8c6019
- 553-terminator-edit-corrected.log · git -C tui apply --recount for the terminator; update the build.ts digest pin · 20:37  7 users, load averages: 11.12 5.91 3.64 · Exit status: 0 · SHA-256 524b6c924987ad30591a43540eb0f1dce7cbba1ffd31c452281b418c21de16a7
- 554-containment-tests-edit.log · Write h3-containment.ts and extend h3-termination.test.ts with four cases · 20:38  7 users, load averages: 7.25 5.45 3.55 · Exit status: 0 · SHA-256 6f1642e27560e24ba7bb0652931abe384477bc724ac04a4dd42da3e5b9f5af2a
- 555-correction-a-runtime.log · Verify pinned Bun, then run bun --version and bun -e 'process.stdout.write(Bun.revision)' · 21:22  up 2 days, 19 mins, 7 users, load averages: 3.21 2.36 2.09 · Tue Dec  8 02:22:25 UTC 2026 to Tue Dec  8 02:22:26 UTC 2026 · Exit status: 0 · SHA-256 7a8204a75457ebc34eed9b20a5b3616efe2a1cd811bf8c6fa26510fc72f3888f
- 556-correction-a-wait.log · Read one-minute load every 30 seconds for up to 20 minutes · 21:35  up 2 days, 32 mins, 7 users, load averages: 10.98 5.60 3.63 · Exit status: 0 · SHA-256 a4fc32df3e2b03dd52cd4a3348d855798b02fa0a0bc72be4612756e67c2ffed1
- 558-correction-a-tests.log · cd tui; verify pinned Bun paths and digest; bun test packages/supervisor/test/h3-termination.test.ts test/phase3a/harness-separation.test.ts · 21:41  up 2 days, 37 mins, 7 users, load averages: 1.41 3.12 3.10 · Tue Dec  8 02:41:14 UTC 2026 to Tue Dec  8 02:41:38 UTC 2026 · Exit status: 0 · SHA-256 88b089f86ce02f0ae519ef49fc21a7283c2a02b25e697932892d29f498f1d2f3
- 559-session-scratch.log · mktemp -d /private/tmp/h3-s2.XXXXXX · 21:35  7 users, load averages: 10.58 5.61 3.64 · Exit status: 0 · SHA-256 8710b3eea69aec192acd647121e9629c793ac63cd8f81b2cd84cd75411a62799
- 560-correction-a-message.log · Write the correction A commit message in session scratch · 21:36  7 users, load averages: 9.26 5.49 3.62 · Exit status: 0 · SHA-256 291b2b9025eee9772122bede1e22f54123ca77f8cf6220e68f3b28dbe7601b8f
- 561-correction-a-message-check.log · Check correction A message line widths and attribution trailers · 21:36  7 users, load averages: 8.15 5.37 3.60 · Exit status: 0 · SHA-256 6438c51bfd73111643ebef62a74c1329a6c8a06578f84329a5706fff104a7f0f
- 562-work-order-excerpt.log · rg -n -A 2 '^THE WORK|^BREAKS' prompt/builder-prompt-h3-codex-macbook.md · 21:36  7 users, load averages: 7.58 5.30 3.59 · Exit status: 0 · SHA-256 4d9e3e63bc46d4039329e15d3b84a3851ef94df9fd1bda9eaf9fe2c1f141e253
- 563-break-procedure.log · rg -n 'break.*test file|test file.*break' prompt/builder-prompt-h3-codex-macbook.md · 21:36  7 users, load averages: 6.64 5.20 3.58 · Exit status: 0 · SHA-256 1383043908857ad6f63c1a1f0f6a17c378b90afe7308ecf35130eccf800469a4
- 564-private-broker-helpers.log · Read H3 private broker and ledger append observations · 21:37  7 users, load averages: 5.23 5.01 3.58 · Exit status: 1 · SHA-256 28cbba4e0e2c8f1959c1837c79f1bd4a035025aa0caea596217a189d103106b3
- 565-correction-a-diff.log · Review correction A worktree diff and changed-path inventory · 21:37  7 users, load averages: 3.78 4.67 3.51 · Exit status: 0 · SHA-256 daf2165b0eabdc97f314a0f5305ba81c12b7d07ac5d50842eada7001dcb96012
- 566-resume-quotations.log · Preserve both signed second-session resume messages for the closing build log · 21:38  7 users, load averages: 2.81 4.21 3.42 · Exit status: 0 · SHA-256 526381a4ba9c2824ae817ae14e08207bc402209e838f4e171934575567163b58
- 567-correction-a-commit.log · Stage the four correction A paths and git commit -F /private/tmp/h3-s2.MRa85D/commit-a.txt · 21:41  7 users, load averages: 1.65 3.02 3.06 · Exit status: 0 · SHA-256 3b55e86d36a43e003c26fa3eae4c2fd661393e35faace5659e34a16c9461bc2e
- 568-break-5a-diff.log · Apply break 5a: take the first escalation out of its try; show git diff · 21:41  7 users, load averages: 1.63 2.97 3.05 · Exit status: 0 · SHA-256 48f27ded5e7225e1a85b3a58c1dd74a9f5b65de21fba227496db029130ba037a
- 569-break-5a-runtime.log · Check pinned Bun paths and digest, bun --version and bun -e 'process.stdout.write(Bun.revision)' · 21:42  up 2 days, 39 mins, 7 users, load averages: 2.04 2.98 3.04 · Tue Dec  8 02:42:17 UTC 2026 to Tue Dec  8 02:42:17 UTC 2026 · Exit status: 0 · SHA-256 b867cf64b076332048e6709a12b75a32a2495aaa15bdff2286f89b6717345b60
- 570-break-5a-wait.log · Read one-minute load every 30 seconds for up to 20 minutes · 21:42  up 2 days, 39 mins, 7 users, load averages: 2.04 2.98 3.04 · Exit status: 0 · SHA-256 300bb2fd7ce171dab74d51e958aedf3a35ee28dd86fce11372cb499a6d10f8c4
- 572-break-5a-test.log · cd tui; verify pinned Bun paths and digest; bun test packages/supervisor/test/h3-termination.test.ts · 21:42  up 2 days, 39 mins, 7 users, load averages: 1.69 2.80 2.98 · Tue Dec  8 02:42:47 UTC 2026 to Tue Dec  8 02:43:08 UTC 2026 · Exit status: 1 · SHA-256 a9f11d94c9694818c16cc3da419d41cb33433647b07d96fa0b63b02a2553761b
- 573-run-checks-helper.log · Write reusable load wait and pinned-path checks in session scratch · 21:42  7 users, load averages: 1.69 2.80 2.98 · Exit status: 0 · SHA-256 60160d848b87dd0ab36616ac527145416da1ca965201a0d4a1997cf2abe7d77f
- 574-break-5a-restore.log · Restore break 5a from commit A, check clean status and equal digests · 21:43  7 users, load averages: 1.95 2.76 2.95 · Exit status: 127 · SHA-256 8c63739b53daaf10c6d8e1e343e27f20adc8999dbcf64e7fdba4c1186f13ec1c
- 575-break-5a-restored.log · Restore break 5a from commit A, check clean status and equal digests · 21:43  7 users, load averages: 1.95 2.74 2.95 · Exit status: 0 · SHA-256 c2dd7146017b3357de93f4ded9992fc361623c350b1c6a887d256f69b02ca56e
- 576-break-5b-diff.log · Confirm break 5a assertion, then apply break 5b using Promise.all · 21:43  7 users, load averages: 1.81 2.69 2.92 · Exit status: 1 · SHA-256 970b7c7cd490072f54cd88935d694c7d5af1ab75121f34561a96c1c761db2e76
- 577-break-5b-diff.log · Apply break 5b using Promise.all and remove its unused settled-results handling · 21:43  7 users, load averages: 1.84 2.66 2.91 · Exit status: 0 · SHA-256 4ccdf649a182ae4715d147b6ebab5f773decb867cbaef43ac8923b5d10df2e25
- 578-break-5b-runtime.log · h3_pinned_paths; bun --version; bun -e 'process.stdout.write(Bun.revision)' · 21:43  up 2 days, 40 mins, 7 users, load averages: 2.21 2.71 2.92 · Tue Dec  8 02:43:54 UTC 2026 to Tue Dec  8 02:43:54 UTC 2026 · Exit status: 0 · SHA-256 e1ec4799dfb963d4430dfdf4ab9853db292f6d9a3fe7ff067fa307309bfdb4d7
- 579-break-5b-wait.log · Read one-minute load with uptime every 30 seconds for up to 20 minutes · 21:43  up 2 days, 40 mins, 7 users, load averages: 2.21 2.71 2.92 · Exit status: 0 · SHA-256 36005cbc454edcba19ad6d634a0c4be171bdd415a2294ea5fbe8de9fbbe8f154
- 581-break-5b-test.log · h3_pinned_paths; cd tui; bun test packages/supervisor/test/h3-termination.test.ts · 21:44  up 2 days, 41 mins, 7 users, load averages: 1.87 2.58 2.87 · Tue Dec  8 02:44:24 UTC 2026 to Tue Dec  8 02:44:46 UTC 2026 · Exit status: 1 · SHA-256 678cc6524878cb31abc87e6e3b4d98ae0b0d15586cd4832ac0d2e8ea6f8c29fb
- 582-first-session-break-locations.log · rg -n 'Break 1[c-g]|^### 1[c-g]|^#### 1[c-g]|^1[c-g]$' on the first-session build log · 21:44  7 users, load averages: 1.95 2.64 2.90 · Exit status: 0 · SHA-256 a595a9ede8ecabc347ff0cc1dc308a7edb53545a4f6e2258a594d82d88896e1c
- 583-first-session-breaks.log · Read first-session breaks 1c through 1g and their assertions · 21:44  7 users, load averages: 2.04 2.64 2.90 · Exit status: 0 · SHA-256 1d81fba3950b73a3658869d59ef057a75fa7019ccec642658a14ce068e7b195a
- 584-break-5b-restored.log · Restore break 5b from commit A and verify its status and SHA-256 · 21:44  7 users, load averages: 2.47 2.65 2.88 · Exit status: 0 · SHA-256 324e93c31f2d6a567a273682435c323c33fe9e68807046f2c87a9ccd02ab5530
- 585-break-5c-diff.log · Confirm break 5b assertion, then remove the PID and group probe guards for break 5c · 21:44  7 users, load averages: 2.47 2.65 2.88 · Exit status: 0 · SHA-256 2b1dd27db20b71dd87da5a7dec9f2e35e68a0527c25be37f36861f7acfb71037
- 586-break-5c-runtime.log · h3_pinned_paths; bun --version; bun -e 'process.stdout.write(Bun.revision)' · 21:45  up 2 days, 42 mins, 7 users, load averages: 1.85 2.46 2.80 · Tue Dec  8 02:45:51 UTC 2026 to Tue Dec  8 02:45:52 UTC 2026 · Exit status: 0 · SHA-256 2b4edefed55e79908b265da27e073d30fcd4aae7d71980132e3cfc624aeb3c18
- 587-break-5c-wait.log · Read one-minute load with uptime every 30 seconds for up to 20 minutes · 21:45  up 2 days, 42 mins, 7 users, load averages: 1.85 2.46 2.80 · Exit status: 0 · SHA-256 c984da0668145a5dac84764c1c8278f19db3748bc092edd7ebb0360da46e1760
- 589-break-5c-test.log · h3_pinned_paths; cd tui; bun test packages/supervisor/test/h3-termination.test.ts · 21:45  up 2 days, 42 mins, 7 users, load averages: 1.85 2.46 2.80 · Tue Dec  8 02:45:52 UTC 2026 to Tue Dec  8 02:46:27 UTC 2026 · Exit status: 1 · SHA-256 76af48d278dd439390b4c55adc4bad7f4784c814f0d5ed43ce5978fa65cd8df7
- 590-break-5c-restored.log · Confirm the three break 5c assertion failures; restore build.ts and verify status and digest · 21:46  7 users, load averages: 2.40 2.54 2.81 · Exit status: 0 · SHA-256 0562629f13d639736bc071397f2780568b95afbd75875c0ad7685d6a4bf6a287
- 591-close-active-edit.log · Apply correction B to closeActive and allow its new child fixture entry · 21:46  7 users, load averages: 2.16 2.48 2.78 · Exit status: 0 · SHA-256 c3ec47c27ac69adb8debdc7f4a054cd82b34cd48f6fdc52e910910e05f20c9c7
- 592-ledger-append-shape.log · rg -n 'append\(|async interrupt|session_closed' on ledger and broker source · 21:46  7 users, load averages: 2.31 2.50 2.79 · Exit status: 0 · SHA-256 17181bc24b29491f4247d7e85c61aac8257f5c9e99190d7ee75816a9c095dbd7
- 593-interrupted-close-tests.log · Write interrupted-close fixtures and three regression tests · 21:47  7 users, load averages: 2.00 2.40 2.74 · Exit status: 0 · SHA-256 ba37b5b9e2429cdbc60bb844783ef161e704d656f3d10a5ee672b768b221e4df
- 594-correction-b-runtime.log · h3_pinned_paths; bun --version; bun -e 'process.stdout.write(Bun.revision)' · 21:47  up 2 days, 44 mins, 7 users, load averages: 1.77 2.33 2.70 · Tue Dec  8 02:47:51 UTC 2026 to Tue Dec  8 02:47:51 UTC 2026 · Exit status: 0 · SHA-256 fdbffc49c6a8d333a822010a729d6ab50fd4b9308210438d901f229d345b2a8f
- 595-correction-b-wait.log · Read one-minute load with uptime every 30 seconds for up to 20 minutes · 21:47  up 2 days, 44 mins, 7 users, load averages: 1.77 2.33 2.70 · Exit status: 0 · SHA-256 5f767225d020abeacf9e4f75fbfa2fef9e224f6016d0be74306c9d5127259039
- 597-correction-b-tests.log · h3_pinned_paths; cd tui; bun test test/phase3b/h3-close-active.test.ts test/phase3b/h3-composition-failures.test.ts · 21:47  up 2 days, 44 mins, 7 users, load averages: 1.77 2.33 2.70 · Tue Dec  8 02:47:51 UTC 2026 to Tue Dec  8 02:48:11 UTC 2026 · Exit status: 0 · SHA-256 12933f30c056d06cd17094e27f71d007fc1ce15cb856e0194f192b1ffcf41be1
- 598-correction-b-message.log · Write correction B commit message in session scratch · 21:48  7 users, load averages: 1.57 2.27 2.68 · Exit status: 0 · SHA-256 50852abb1c4ccb2540cd28f8b80ba773003d3342fad8b21d0312474f15663806
- 599-correction-b-message-check.log · Check correction B message line widths and attribution trailers · 21:48  7 users, load averages: 1.57 2.27 2.68 · Exit status: 0 · SHA-256 152d8d63bb611866cb34cd1f9310de60128186ed7b0b36f166326a2973e06183
- 600-correction-b-commit.log · Stage the five correction B paths and git commit -F /private/tmp/h3-s2.MRa85D/commit-b.txt · 21:48  7 users, load averages: 1.31 2.17 2.64 · Exit status: 0 · SHA-256 26013ed3c62fb637ef684a65ac46fd207d3daff967f77401cbec85df2a4d73a3
- 601-composition-break-targets.log · Get the correction B composition source line numbers for controlled breaks · 21:48  7 users, load averages: 1.40 2.16 2.63 · Exit status: 0 · SHA-256 ac756ff2d5cc10f63f7954e4512a9f5ca01cffb5b28c708c36f7cb18b756c05d
- 602-composition-break-helper.log · Write the composition break mutations and restoration check in session scratch · 21:48  7 users, load averages: 0.99 2.00 2.56 · Exit status: 0 · SHA-256 e638274f2b8b7d3a447bd871f26a5e0c08fc13e7460380be0d29a9277cfe9318
- 603-break-5d-diff.log · h3_break_composition 5d · 21:48  7 users, load averages: 0.99 2.00 2.56 · Exit status: 0 · SHA-256 034c0525db7e730ed14dd6383d595cf1e2ffc3a6051a749efd420a9da8c16405
- 604-break-5d-runtime.log · h3_pinned_paths; bun --version; bun -e 'process.stdout.write(Bun.revision)' · 21:49  up 2 days, 45 mins, 7 users, load averages: 0.91 1.94 2.52 · Tue Dec  8 02:49:06 UTC 2026 to Tue Dec  8 02:49:06 UTC 2026 · Exit status: 0 · SHA-256 2e874f8c8868a3b5ed34f5fe9b3f1ac7bbac8cf8860deb0cd7b205eafa112cb4
- 605-break-5d-wait.log · Read one-minute load with uptime every 30 seconds for up to 20 minutes · 21:49  up 2 days, 45 mins, 7 users, load averages: 0.91 1.94 2.52 · Exit status: 0 · SHA-256 6833dfd6511d5e08340ceb3c20577d7879eb4626dd3d10ba39f232301afbfd0d
- 607-break-5d-test.log · h3_pinned_paths; cd tui; bun test test/phase3b/h3-close-active.test.ts · 21:49  up 2 days, 45 mins, 7 users, load averages: 0.91 1.94 2.52 · Tue Dec  8 02:49:06 UTC 2026 to Tue Dec  8 02:49:22 UTC 2026 · Exit status: 1 · SHA-256 6bb6c86128e511d5076f03e7d73dd7d8e149c5ad2bfb78a6ed04bcd87e84229a
- 608-composition-assertion-lines.log · Read correction B assertion line numbers · 21:49  7 users, load averages: 0.99 1.88 2.48 · Exit status: 0 · SHA-256 a6647b0ba8fc3e4791a5e694633b314be09cb1a4fed746243e26029d2d6e0c38
- 609-break-5d-restored.log · Confirm break 5d target assertion and restore composition.ts · 21:50  7 users, load averages: 0.82 1.72 2.40 · Exit status: 0 · SHA-256 d864900ccf62b8991989bc7e6f7e1b9d5fc8e9bf59d9edb409f2789e673f6dd9
- 610-break-5e-diff.log · h3_break_composition 5e · 21:50  7 users, load averages: 0.82 1.72 2.40 · Exit status: 0 · SHA-256 9457b413941dbe5abe7e194f52205a5c726abb82927462120f31e5105329e6a6
- 611-break-5e-runtime.log · h3_pinned_paths; bun --version; bun -e 'process.stdout.write(Bun.revision)' · 21:50  up 2 days, 46 mins, 7 users, load averages: 0.82 1.72 2.40 · Tue Dec  8 02:50:13 UTC 2026 to Tue Dec  8 02:50:14 UTC 2026 · Exit status: 0 · SHA-256 4a9d4547debfa2a81d02188468d86d274d381a0c8e9559f30f147862ad287bf0
- 612-break-5e-wait.log · Read one-minute load with uptime every 30 seconds for up to 20 minutes · 21:50  up 2 days, 46 mins, 7 users, load averages: 0.82 1.72 2.40 · Exit status: 0 · SHA-256 3e55890157c960f79a4a43ddc8ea6c80c4661eb2b99b25cfc4ed3d7e51534bd3
- 614-break-5e-test.log · h3_pinned_paths; cd tui; bun test test/phase3b/h3-close-active.test.ts · 21:50  up 2 days, 46 mins, 7 users, load averages: 0.82 1.72 2.40 · Tue Dec  8 02:50:14 UTC 2026 to Tue Dec  8 02:50:36 UTC 2026 · Exit status: 1 · SHA-256 7918df8867dc0e27c8c7ca646a4414985136adce99b69d6cd23a6244592a6228
- 615-break-5e-restored.log · Confirm break 5e target assertion; restore composition.ts and compare status and digest · 21:50  7 users, load averages: 1.34 1.76 2.39 · Exit status: 0 · SHA-256 43f9f9d6e8318d4471240c2bb688d98885bb7310bbf42294be74db5a306d49fe
- 616-break-5f-diff.log · h3_break_composition 5f · 21:50  7 users, load averages: 1.34 1.76 2.39 · Exit status: 0 · SHA-256 f3f9eb41c534243e9af31a07b3ddb0ab578b0a2f387b201b79d821f57a0b4b5a
- 617-break-5f-runtime.log · h3_pinned_paths; bun --version; bun -e 'process.stdout.write(Bun.revision)' · 21:50  up 2 days, 47 mins, 7 users, load averages: 1.34 1.76 2.39 · Tue Dec  8 02:50:38 UTC 2026 to Tue Dec  8 02:50:38 UTC 2026 · Exit status: 0 · SHA-256 e561bca97447983f97aa2267a2afb395a9e96e08657ab9c7b98d9f7d1d8a605c
- 618-break-5f-wait.log · Read one-minute load with uptime every 30 seconds for up to 20 minutes · 21:50  up 2 days, 47 mins, 7 users, load averages: 1.34 1.76 2.39 · Exit status: 0 · SHA-256 dc20d46e7fe7016a9193e3d9690e8fe68c4fd1daba733c36c3dee739d504cb73
- 620-break-5f-test.log · h3_pinned_paths; cd tui; bun test test/phase3b/h3-close-active.test.ts · 21:50  up 2 days, 47 mins, 7 users, load averages: 1.34 1.76 2.39 · Tue Dec  8 02:50:38 UTC 2026 to Tue Dec  8 02:51:03 UTC 2026 · Exit status: 1 · SHA-256 a4f74912972e3d4f987f58509afc5723b4fb069fa5ae7239ec3fbc4278e88867
- 621-break-5f-restored.log · Confirm break 5f target assertion; restore composition.ts and compare status and digest · 21:51  7 users, load averages: 1.26 1.71 2.35 · Exit status: 0 · SHA-256 dd62ce044e782751dd306680e8a69a9825532e6340327105d5d87838956fcba8
- 622-break-1c-diff.log · h3_break_composition 1c · 21:51  7 users, load averages: 1.26 1.71 2.35 · Exit status: 0 · SHA-256 b90f4b99045e8273eeb56c065616822567fdfc60c8947142d06ca5fe7f54b08e
- 623-break-1c-runtime.log · h3_pinned_paths; bun --version; bun -e 'process.stdout.write(Bun.revision)' · 21:51  up 2 days, 48 mins, 7 users, load averages: 1.25 1.68 2.33 · Tue Dec  8 02:51:23 UTC 2026 to Tue Dec  8 02:51:23 UTC 2026 · Exit status: 0 · SHA-256 c44b4d78f5ef2ed665e08d982f8712af21de03106a0928843e003d73c1780814
- 624-break-1c-wait.log · Read one-minute load with uptime every 30 seconds for up to 20 minutes · 21:51  up 2 days, 48 mins, 7 users, load averages: 1.25 1.68 2.33 · Exit status: 0 · SHA-256 3f8247e3d04cbab41ae81d75c340ecaab1d06270a9ccfb33b907ce1abfb51af5
- 626-break-1c-test.log · h3_pinned_paths; cd tui; bun test test/phase3b/h3-close-active.test.ts · 21:51  up 2 days, 48 mins, 7 users, load averages: 1.25 1.68 2.33 · Tue Dec  8 02:51:23 UTC 2026 to Tue Dec  8 02:51:43 UTC 2026 · Exit status: 1 · SHA-256 f5af71d54f7a5aeaba3b3407941566b8be22f068eafa5af14ee448f3bbef7be5
- 627-break-1c-restored.log · Confirm break 1c target assertion; restore composition.ts and compare status and digest · 21:51  7 users, load averages: 1.37 1.68 2.31 · Exit status: 0 · SHA-256 97ffb94beb6b969aceecf6c48dced58672f865aeca3c8a6f9284dc0d6e98b4ca
- 628-break-1d-diff.log · h3_break_composition 1d · 21:51  7 users, load averages: 1.37 1.68 2.31 · Exit status: 0 · SHA-256 0309037c4a70fa6b0823a2f89e894aa31dd2d632265d8852f401a62e17a3e095
- 629-break-1d-runtime.log · h3_pinned_paths; bun --version; bun -e 'process.stdout.write(Bun.revision)' · 21:52  up 2 days, 49 mins, 7 users, load averages: 1.47 1.65 2.27 · Tue Dec  8 02:52:27 UTC 2026 to Tue Dec  8 02:52:27 UTC 2026 · Exit status: 0 · SHA-256 0ea7790f4105cf3040203e720c830e78b5fb49a4c50ad02c6c06f1215cd8aed4
- 630-break-1d-wait.log · Read one-minute load with uptime every 30 seconds for up to 20 minutes · 21:52  up 2 days, 49 mins, 7 users, load averages: 1.47 1.65 2.27 · Exit status: 0 · SHA-256 a959315f4788e17b1b5fcf02417b25f72f9914b52038862dd05f74d2bde66bd7
- 632-break-1d-test.log · h3_pinned_paths; cd tui; bun test test/phase3b/h3-close-active.test.ts · 21:52  up 2 days, 49 mins, 7 users, load averages: 1.47 1.65 2.27 · Tue Dec  8 02:52:27 UTC 2026 to Tue Dec  8 02:52:52 UTC 2026 · Exit status: 1 · SHA-256 06fe5ad9d482b601858d35b06ad24f75f7f892e5226384bcdf4d71eddc99de3b
- 633-break-1d-restored.log · Confirm break 1d target assertion; restore composition.ts and compare status and digest · 21:52  7 users, load averages: 1.51 1.65 2.25 · Exit status: 0 · SHA-256 8fbed966a6102e6a58f49a9e0a0228d799f27814c021cbd5e660a88b2da67111
- 634-break-1e-diff.log · h3_break_composition 1e · 21:52  7 users, load averages: 1.51 1.65 2.25 · Exit status: 0 · SHA-256 52bcd24ce58a974c818fe14cc745a9d9035dbc8dec799aaf6b84e4958f45a2e8
- 635-break-1e-runtime.log · h3_pinned_paths; bun --version; bun -e 'process.stdout.write(Bun.revision)' · 21:52  up 2 days, 49 mins, 7 users, load averages: 1.51 1.65 2.25 · Tue Dec  8 02:52:55 UTC 2026 to Tue Dec  8 02:52:55 UTC 2026 · Exit status: 0 · SHA-256 6928eb4d09b4465b96fa19e8d6b7556aed8b00b95ec0378ddb873ed0838a29c5
- 636-break-1e-wait.log · Read one-minute load with uptime every 30 seconds for up to 20 minutes · 21:52  up 2 days, 49 mins, 7 users, load averages: 1.51 1.65 2.25 · Exit status: 0 · SHA-256 7d3170ff1c9534680527a0894159e8111fdd022ff971baad9fe9cb297e569935
- 638-break-1e-test.log · h3_pinned_paths; cd tui; bun test test/phase3b/h3-close-active.test.ts · 21:52  up 2 days, 49 mins, 7 users, load averages: 1.51 1.65 2.25 · Tue Dec  8 02:52:55 UTC 2026 to Tue Dec  8 02:53:25 UTC 2026 · Exit status: 1 · SHA-256 3f781f94eda27aa9d46676bc4c0718dd81f196447522c6ff626a6f3568cc104c
- 639-break-1e-restored.log · Confirm break 1e target assertion; restore composition.ts and compare status and digest · 21:53  7 users, load averages: 1.25 1.56 2.19 · Exit status: 0 · SHA-256 52c98b4b6e9e9882fe2f2ac0eaeec305685ac0626c71d616961fd3ae3c1b5174
- 640-break-1f-diff.log · h3_break_composition 1f · 21:53  7 users, load averages: 1.25 1.56 2.19 · Exit status: 0 · SHA-256 b348186cfce26be5e1231af913a7baf84e76ed6f6a2506e8e7d475484345f181
- 641-break-1f-runtime.log · h3_pinned_paths; bun --version; bun -e 'process.stdout.write(Bun.revision)' · 21:53  up 2 days, 50 mins, 7 users, load averages: 1.25 1.56 2.19 · Tue Dec  8 02:53:27 UTC 2026 to Tue Dec  8 02:53:27 UTC 2026 · Exit status: 0 · SHA-256 64dfb9102ae64bd20b042790bc8fa9ae892c1ce9976bb0db0fa745ed6c032460
- 642-break-1f-wait.log · Read one-minute load with uptime every 30 seconds for up to 20 minutes · 21:53  up 2 days, 50 mins, 7 users, load averages: 1.25 1.56 2.19 · Exit status: 0 · SHA-256 0710aae05da5dabbad6924e34183ac2026af55ff9d18635aaf547dea5d179784
- 644-break-1f-test.log · h3_pinned_paths; cd tui; bun test test/phase3b/h3-composition-failures.test.ts · 21:53  up 2 days, 50 mins, 7 users, load averages: 1.25 1.56 2.19 · Tue Dec  8 02:53:27 UTC 2026 to Tue Dec  8 02:53:28 UTC 2026 · Exit status: 1 · SHA-256 852c15d27711469fa7fc78ded3ee867348db2a4a060d2ae01588ba17ff35e9af
- 645-break-1f-restored.log · Confirm break 1f target assertion; restore composition.ts and compare status and digest · 21:53  7 users, load averages: 1.25 1.56 2.19 · Exit status: 0 · SHA-256 77040b75fccdc2f1dc7699a432b60f5ceb9c8dc878a504a2eed79e1de7a3896a
- 646-break-1g-diff.log · h3_break_composition 1g · 21:53  7 users, load averages: 1.25 1.56 2.19 · Exit status: 0 · SHA-256 4432d7d1eb3987accf6c4484de4cb4606b44f872ff638dc715a6df93e479ac8b
- 647-break-1g-runtime.log · h3_pinned_paths; bun --version; bun -e 'process.stdout.write(Bun.revision)' · 21:53  up 2 days, 50 mins, 7 users, load averages: 1.23 1.55 2.18 · Tue Dec  8 02:53:32 UTC 2026 to Tue Dec  8 02:53:32 UTC 2026 · Exit status: 0 · SHA-256 16d1b0107c912443a73cdbb1beb2df62ee48e54fe07b73cde25fa41e5f958f3b
- 648-break-1g-wait.log · Read one-minute load with uptime every 30 seconds for up to 20 minutes · 21:53  up 2 days, 50 mins, 7 users, load averages: 1.23 1.55 2.18 · Exit status: 0 · SHA-256 c29a6c39194164f8629b24b68cb09a4750f6b9a42c11ced8480d72f91fafc6b2
- 650-break-1g-test.log · h3_pinned_paths; cd tui; bun test test/phase3b/h3-composition-failures.test.ts · 21:53  up 2 days, 50 mins, 7 users, load averages: 1.23 1.55 2.18 · Tue Dec  8 02:53:32 UTC 2026 to Tue Dec  8 02:53:32 UTC 2026 · Exit status: 1 · SHA-256 3aaf334405a30c46f175ae7f3f7a65dfcfc041637836585230dfa3dd80d192cb
- 651-break-1g-restored.log · Confirm break 1g target assertion; restore composition.ts and compare status and digest · 21:53  7 users, load averages: 1.23 1.55 2.18 · Exit status: 0 · SHA-256 15bc61d692ab4fca7c01d28183fb4aa69338c1f5716cbcdaf8bea7d2a49af348
- 652-evidence-inputs.log · Read R7 invocation, current evidence packet, and the evidence script entry · 21:53  7 users, load averages: 1.42 1.58 2.18 · Exit status: 0 · SHA-256 18dc6b359289d00f8e8469eac635e51c715ebcf2f0d765fe5cb8a9766ea191a1
- 653-evidence-directory.log · Verify commit B is clean and mkdir evidence/corrected-2 · 21:53  7 users, load averages: 1.39 1.57 2.18 · Exit status: 0 · SHA-256 5cf4d580a4d38fd6d2f1f0f6f178f3e365c23ef4b2d982554e81e57cb91ffd27
- 654-evidence-runtime.log · h3_pinned_paths; bun --version; bun -e 'process.stdout.write(Bun.revision)' · 21:54  up 2 days, 50 mins, 7 users, load averages: 1.33 1.55 2.16 · Tue Dec  8 02:54:00 UTC 2026 to Tue Dec  8 02:54:00 UTC 2026 · Exit status: 0 · SHA-256 6064f1b5256c9b9ebefb21b3b87c35f867d86c30c03429aee8dfa11a39994667
- 655-evidence-wait.log · Read one-minute load with uptime every 30 seconds for up to 20 minutes · 21:54  up 2 days, 50 mins, 7 users, load averages: 1.33 1.55 2.16 · Exit status: 0 · SHA-256 670753c21c3e39692e6c16a485237efdce8a21c4d88c2f46a9a918b774e7657f
- 657-evidence-run.log · h3_pinned_paths; cd tui; bun run scripts/phase3b/h3-evidence.ts /Users/michaeldaley/builds/h3-r1/evidence/corrected-2 · 21:54  up 2 days, 50 mins, 7 users, load averages: 1.33 1.55 2.16 · Tue Dec  8 02:54:00 UTC 2026 to Tue Dec  8 02:54:11 UTC 2026 · Exit status: 0 · SHA-256 cb45207f51f53491234df7c2d219e9f4f60160c1eb4316850bb1a2794ee9427e
- 658-evidence-imports-and-restated-breaks.log · Check jq, relative imports and the current statements of breaks 1a and 1b · 21:54  7 users, load averages: 1.43 1.56 2.16 · Exit status: 0 · SHA-256 c3045eac40f4f8903a404734b6c4915eef2a58a9512d4d0aaa7eb5ff0e98db00
- 659-evidence-manifest.log · Write evidence/SHA256.txt over the four corrected-2 transcripts and verify it · 21:54  7 users, load averages: 1.83 1.64 2.18 · Exit status: 0 · SHA-256 97792372b7746950ce75705125f3e41159e08bcabd1df2c80e77c561b20eb4d1
- 660-evidence-packet-diff.log · Update the evidence packet from the verified corrected-2 transcripts · 21:54  7 users, load averages: 1.55 1.60 2.14 · Exit status: 0 · SHA-256 17e0d253f89eabec300123c0d67cc042bb2e2b2de2c73d68e5248585c96a5693
- 661-correction-c-message.log · Write correction C commit message in session scratch · 21:54  7 users, load averages: 1.63 1.61 2.14 · Exit status: 0 · SHA-256 9f164d19f42f9a38d6bc76f04b19cceac1d2ea9e3ec2b0311cd1559224536065
- 662-correction-c-message-check.log · Check correction C message line widths and attribution trailers · 21:54  7 users, load averages: 1.63 1.61 2.14 · Exit status: 0 · SHA-256 c343a7722078ac8b00cbeb6c530d06669424a8c8541066968cbbffe218a8455f
- 663-correction-c-commit.log · Stage only the evidence packet and git commit -F /private/tmp/h3-s2.MRa85D/commit-c.txt · 21:55  7 users, load averages: 1.66 1.62 2.14 · Exit status: 0 · SHA-256 f2a78e6d09d3915a103f3c073a089a71aec54aae6c7e997f75e64dc0c6b49c6d
- 664-full-runtime.log · h3_pinned_paths; bun --version; bun -e 'process.stdout.write(Bun.revision)' · 21:55  up 2 days, 52 mins, 7 users, load averages: 1.32 1.53 2.09 · Tue Dec  8 02:55:40 UTC 2026 to Tue Dec  8 02:55:40 UTC 2026 · Exit status: 0 · SHA-256 75379553d51ad302d75d172156aca9bf5d73170e5860cccb032b418aa00aff1f
- 665-full-lock-before.log · Verify correction C, clean status and bun.lock SHA-256 before full install · 21:55  7 users, load averages: 1.32 1.53 2.09 · Exit status: 0 · SHA-256 0ff00903696a3d92af60125a60316281087aa99005dbfcf36a4833f6baf39bf4
- 666-full-install.log · h3_pinned_paths; cd tui; bun install --frozen-lockfile · 21:55  up 2 days, 52 mins, 7 users, load averages: 1.37 1.54 2.09 · Tue Dec  8 02:55:41 UTC 2026 to Tue Dec  8 02:55:41 UTC 2026 · Exit status: 0 · SHA-256 6ea4127dc6b8d6eae49d89ac61830d1e7ea298dba3b4c16f8c55b841ed6c5fca
- 667-full-lock-after.log · Verify the full-run lock digest and clean worktree; restore the documented install mode change if present · 21:55  7 users, load averages: 1.37 1.54 2.09 · Exit status: 0 · SHA-256 4588b3aff1e45f262236305d4c363ba461bfb3d5dc0cb9f2c7deb0ccf4da8c1e
- 668-full-tsc.log · h3_pinned_paths; cd tui; bunx tsc --noEmit · 21:55  up 2 days, 52 mins, 7 users, load averages: 1.37 1.54 2.09 · Tue Dec  8 02:55:42 UTC 2026 to Tue Dec  8 02:55:45 UTC 2026 · Exit status: 0 · SHA-256 70d34c3cea12dbf5c7f3dbe2db140293de65b10e0cbd0c18a75f4b0d0da1ec1d
- 669-full-suite-runtime.log · h3_pinned_paths; bun --version; bun -e 'process.stdout.write(Bun.revision)' · 21:55  up 2 days, 52 mins, 7 users, load averages: 1.32 1.52 2.07 · Tue Dec  8 02:55:56 UTC 2026 to Tue Dec  8 02:55:56 UTC 2026 · Exit status: 0 · SHA-256 459fa0fc3d67862f5d2d805f1e0a64f6c60d5b50e6edce86fd4a7c3f5848eef3
- 670-full-suite-wait.log · Read one-minute load with uptime every 30 seconds for up to 20 minutes · 21:55  up 2 days, 52 mins, 7 users, load averages: 1.37 1.53 2.07 · Exit status: 0 · SHA-256 01044b9091901d24d0fa5a82ef098dd3f2611cc29674f3d756c875c892eb5e32
- 672-full-suite.log · h3_pinned_paths; cd tui; bun test · 21:55  up 2 days, 52 mins, 7 users, load averages: 1.37 1.53 2.07 · Tue Dec  8 02:55:56 UTC 2026 to Tue Dec  8 03:02:25 UTC 2026 · Exit status: 0 · SHA-256 ad50a5651e64d31f299b1176f78c1e2a8d55c341a3ff800ae46262835509a088
- 673-report-source-lines.log · Read corrected break sites and their existing assertion lines · 21:56  7 users, load averages: 1.39 1.53 2.07 · Exit status: 0 · SHA-256 f20fbcd83612fa5cdb6f84bd6a6ab753d82ddfaf0aace927292580c4667a883a
- 674-build-log-draft.log · Draft the second-session build-log account in session scratch · 21:57  7 users, load averages: 1.03 1.37 1.95 · Exit status: 0 · SHA-256 e947f98fcc16a61edb61b6d60a682c075cf235b410dc02ae6093958f08f0257a
- 675-test-comparison-helpers.log · Write reusable test listing and multiset comparison in session scratch · 21:58  7 users, load averages: 1.29 1.41 1.95 · Exit status: 0 · SHA-256 37460fb9f379538ae388fe36ebe2cef7f86b55c10700e5a1baadd2f80343dce6
- 676-pr-artifact-source.log · Read first-session PR title, opening and delivery sections for the refreshed artifacts · 21:58  7 users, load averages: 1.28 1.39 1.93 · Exit status: 0 · SHA-256 e3abd17c17883be8d0524046e39aae485a5b37d2630a422bb6a862e7a8381243
- 677-first-session-importer-commands.log · Read the first-session importer checks and their corrections · 21:58  7 users, load averages: 1.43 1.42 1.93 · Exit status: 0 · SHA-256 5ac62c4d2688bd8f6c39208e7b5878c4cf65a252cf7a9530e5c18bc8cbf54bef
- 678-receipt-helpers.log · Write receipt and quotation helpers in session scratch · 21:59  7 users, load averages: 1.51 1.44 1.92 · Exit status: 0 · SHA-256 74bc44ec3bd7ad2509a610fbba8e81112037fbfbc80073a0ebe44fc02e4a109f
- 679-pr-artifact-draft.log · Draft refreshed pull request content and deviations in session scratch · 22:00  7 users, load averages: 2.05 1.57 1.93 · Exit status: 0 · SHA-256 073d925d992e417538346d491e973f1d66c043edd07fcabb201551cfc2742d18
- 680-full-test-list.log · List full-run file, full test name and result from log 672 · 22:02  7 users, load averages: 2.09 1.64 1.89 · Exit status: 0 · SHA-256 c510000c022909539b145c81551f6407d93b7111c94e5ba2520fc79d450f09a5
- 681-full-test-comparison.log · Compare the full run with both the binding base and second-session starting lists · 22:02  7 users, load averages: 2.09 1.64 1.89 · Exit status: 0 · SHA-256 e7647311c53ccdfeff25ac0f4ced868ffbdddcc92eae9d2f6f951cc26a4dcc9c
- 682-full-diff-check.log · git -C tui diff --check af3099e187e8f87b9e751eade18f8641fd5ffd3c HEAD · 22:03  7 users, load averages: 2.13 1.68 1.89 · Exit status: 0 · SHA-256 8ed09013f3cf2f15c996b9dac2cd5405287b4eed331650c332e3bf0316d96ff0
- 683-full-paths.log · git -C tui diff --name-status af3099e187e8f87b9e751eade18f8641fd5ffd3c HEAD and B28 path verification · 22:03  7 users, load averages: 2.13 1.68 1.89 · Exit status: 0 · SHA-256 8d224198790ca8e723d8a2f94a8f5821a76f481b23de61589695fc4516313845
- 684-full-existing-path-diffs.log · git -C tui diff af3099e187e8f87b9e751eade18f8641fd5ffd3c HEAD of the eight authorized existing paths · 22:03  7 users, load averages: 2.13 1.68 1.89 · Exit status: 0 · SHA-256 db921dd71d3166548cb9e0d6133b7aed73339c837d62cc8ff4c061beb94126a1
- 685-full-existing-path-diffs.log · git -C tui diff af3099e187e8f87b9e751eade18f8641fd5ffd3c HEAD of the eight authorized existing paths · 22:03  7 users, load averages: 2.48 1.78 1.93 · Exit status: 0 · SHA-256 7f39a6aa7f2d83359d57f80d82613f1ad0c4fa665bc819053589a5ed285ac673
- 686-full-importers.log · git grep at HEAD for precondition 4 importers, live terminator, isolated stand-in, and timer names · 22:03  7 users, load averages: 2.48 1.78 1.93 · Exit status: 0 · SHA-256 c7396143bec2f1708fe50c95508399ac2022aa3caf4e04823f3ca00313f427e9
- 687-full-status.log · git -C tui status -sb; git -C tui ls-files --others --exclude-standard · 22:03  7 users, load averages: 2.48 1.78 1.93 · Exit status: 0 · SHA-256 8ebc34e889a8f997a14d19b4b6425d8c638b662fd669f1b7ab8b4cbfc2905e86
- 688-second-session-diff.log · git -C tui diff 65883f2f137efc7eff2ea47bc0cee27975216d80 HEAD · 22:03  7 users, load averages: 2.47 1.83 1.94 · Exit status: 0 · SHA-256 2a473cf984782e03d94898ccdb12595fb69caccb0183d1f46c7dd7b287c4f815
- 689-full-implementation-diff.log · Binding-base diff stat and full implementation diff excluding the build log and evidence packet · 22:03  7 users, load averages: 2.47 1.83 1.94 · Exit status: 0 · SHA-256 46cddf17b94c33c6eaf6642ca6d6243448b39b9e67faf93fc2456e659f2981d6
- 690-full-boundary-assertions.log · Assert full-run importer boundaries and verify the harness pin · 22:03  7 users, load averages: 2.47 1.83 1.94 · Exit status: 0 · SHA-256 c276a63ac59e5b32aab143ff25874cd9ae3972975ad7f3b4b83200d3982423ea
- 691-build-log-message.log · Write the closing build-log commit message in session scratch · 22:03  7 users, load averages: 1.99 1.75 1.91 · Exit status: 0 · SHA-256 981ea7df02953637f28394938605e7dd33a7d944e48225c7b7b93d92d4fc9cd2
- 692-build-log-message-check.log · Check the closing commit message line widths and attribution trailers · 22:03  7 users, load averages: 1.99 1.75 1.91 · Exit status: 0 · SHA-256 5e48bb0dab9cddaae657f9b22d69791f568d7c0a675d71a1bd3ac0dbb232bfa0

The following numbers were reserved for second load waits. The first waits admitted their runs.
- 536
- 557
- 571
- 580
- 588
- 596
- 606
- 613
- 619
- 625
- 631
- 637
- 643
- 649
- 656
- 671

- 693-build-log-append.log · Assemble and append the second-session build log from the recorded receipts · 22:04  7 users, load averages: 4.37 2.30 2.10 · Exit status: 0 · SHA-256 d493d9c573ecfc0bdd9b038b6cc4dfa84e54b2ffdd8ecd1650ec8ecd3c6afd8b
- 694-build-log-commit.log · Verify closing break excerpts and commit only the appended build log · 22:04  7 users, load averages: 6.13 2.81 2.28 · Exit status: 1 · SHA-256 04a55a264061568c106eb7fe6611fd79c3971e17471e8319e2d7cd54e8b84572
- 695-build-log-excerpt-correction.log · Populate the break excerpts with portable awk and re-verify the append-only log · 22:05  7 users, load averages: 5.14 2.75 2.27 · Exit status: 2 · SHA-256 89bedcc1edda9ff0bbb1d0fe0500d26b7f8666b698e6aaae56dc88001bd872d7

Log 694 stopped before staging because the excerpt selection used unsupported BSD sed alternation. The first correction in log 695 used an awk reserved function name. Log 696 restored the excerpts from the complete source logs, and log 697 stages and commits the build log alone with the checked message. The final report carries both closing receipts.
