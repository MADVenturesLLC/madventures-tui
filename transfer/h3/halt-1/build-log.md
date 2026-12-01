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
