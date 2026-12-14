# Phase 3B M6 build log

## Commission

The binding base is 998bf121e7b83aeca6ed9c84618ccc632760dc82 on
build/3b-m6-r1. Local origin/main at opening was
b8e39d52dcf85839332acfc612ebe8e6dcc109e5. The branch comes from
the H3 merge under DEC-20261210-01 B15. The filing merge differs by
the three filed texts, the correction-round entry and two workflow files.
The CI limits in Addendum 1 B4 are outside M6.

The commissioned texts read at origin/main match prompt/ byte for byte.

- DEC-20261210-01, SHA-256 a1798c0902d974acbc2ee67e64e2fbf0a93124588f6beffdd2e2ea5f29564873.
- Its Addendum 1, SHA-256 0982407ccddd3a5e9e15f0ef65ccfa74754331a317493bab134850b298d00071.
- DEC-20261201-01 Addendum 1, SHA-256 66388d9a15aa76343266bd9bd37cfb8105935f6a8982ed20863f3c7500804d0f.

B16 carries DEC-20261129-01 B11 into M6 with the break rule of
DEC-20261201-01 B15. B16 also extends H3 ruling 1. Composition keeps
its single 5,000 ms bound and the 10 ms polling waits under its existing
AbortController. The timer scans match names and miss the scheduler waits.
B20 item 1 carries the reinstalled governed seat and B9 item 5's Bun link.
B10 carries the requirement to identify every evidence excerpt substitution
or condensation. The existing H3 module stand-in runs under B27 unchanged.
B19 applies the Hermes rule to the Founder and his commands. This session
loaded and used no MCP server.

## Identity and runtime

Codex, OpenAI GPT-6. The exact resolved model ID is not machine-verifiable.
The exact variant, effort, session ID, active approval-mode field and approvals
reviewer were not shown. The Founder supplied on-request. Sandbox
workspace-write, managed filesystem permissions and restricted network.
Collaboration mode Default, primary agent /root. Shell zsh and time zone
America/New_York. Actor session:codex/3b-m6-r1, role builder, surface codex.
Git identity daley40-lab, 293512385+daley40-lab@users.noreply.github.com.

The harness exposed functions with wait, request_user_input,
request_user_input_async, send_message_to_user_async and exec. Inside exec
it exposed apply_patch, exec_command, write_stdin and clock__curr_time among
the six names of Addendum 2 B4. Clock exposed sleep. Collaboration exposed
followup_task, interrupt_agent, list_agents, send_message and wait_agent among
the six names of Addendum 2 B4. The deferred namespace is among the six names
of Addendum 2 B4. No individual tool within the deferred namespace was shown.
No web, image generation or editing, or goal tool was shown.

Log 001 printed the following from the governed version executable.

~~~text
WARNING: proceeding, even though we could not create PATH aliases: Operation not permitted (os error 1)
codex-cli 0.167.0
~~~

Logs 002–006 confirmed /Users/michaeldaley/builds/m6-r1, branch, base
and Git identity. Logs 007 and 025 confirmed /Users/michaeldaley/.bun/bin/bun
and /Users/michaeldaley/.bun/bin/bunx with link target bun, Bun 1.4.2,
revision 744846f844374847c902b5e7fd59b4342a51ef99 and binary SHA-256
35d20dd0263e5c950194434b925454fdfa9ba6e4467da960410fa05b08a7a5b5.
Log 007 printed a redundant summary line before the individual values.
Logs 013–016 confirmed Darwin arm64, macOS 27.2.1, build 26B131,
and Node.js v26.14.0.

## Preconditions and baseline

Log 009 confirms both refs, their parents and trees, the exact six changed
paths between refs, the clean branch and absent stash and remote branch,
the expected repository and workspace inventories, and four verified prompt
checksums. Authorities from HEAD and origin/main were printed in full in
log 044 and matched every commissioned digest in log 011. Log 021 verified
all issued statuses and signatures, including the indented in-session
signature missed by the initial format scan in log 019.

Log 010 records the source grep results and the three preflight blob IDs.
Its digest loop failed because a local zsh variable named path affected PATH.
Log 011 verified the six source and lockfile digests separately. The live
composition importers are under test/ and scripts/ and its nine calls and
definition match the inventory. The only module stand-in is the H3 child.
The timer and animation name scan has no match. The three host spike
digests match A15 item 8 in log 048.

The source excerpts below retain the numbered code at the base. B33 of
DEC-20261201-01 refers to merge gate items 12 and 13 at lines 2372 and 2397.
At this base they start at 2389 and 2414. The prompt's description before
its nine enumerated composition calls says "eight calls" and additionally
names the mocked H3 child. The nine sites appear in logs 010 and 018.
R4 break 4.4 describes the success shape with acceptedSnapshotSeq shorthand.
The actual line 403 supplies it as acceptedSnapshotSeq: deliveredSeq.

The frozen install ran 16:52:28–16:52:29 UTC, uptime 1.11, exit 0, log 022.
The lockfile before and after was
a4456b4e2133404912b477ccf0196e4cfa41aed132f117d5ef85d4a25ce99830.
The install temporarily changed only the executable bit on
packages/founder-act/src/main.ts. Log 023 verifies the mode-only change
and the clean status after restoring the mode with git checkout.
Typecheck ran 16:52:47–16:52:51 UTC, uptime 1.60, exit 0, log 024,
with no compiler output. The runtime check in log 025 passed immediately
before the combined wait and suite command, which kept separate logs.
The first reading in log 026 was 1.75, so log number 027 was reserved
for an unused second wait. The test run in log 028 started at 1.75
and ran 16:53:23–17:00:11 UTC, exit 0. All three timing tests of
DEC-20261201-01 B26 passed.

~~~text
 2226 pass
 0 fail
 29306 expect() calls
Ran 2226 tests across 198 files. [407.62s]
~~~

Log 056 extracts each file, full name and result without timings. The
baseline has 2,226 passing results in 198 files with no skip or todo.
Log 057 confirmed a clean tree and no stash, and hashes the opening record.

## Task detail

### R1, B21 and B28 item 1

Change only closeActive in apps/madbridge/src/tui/live/composition.ts.
Settle every fact stream concurrently. Within the existing deadline,
wait for a pending close to finish after the streams settle. Re-throw a
single original stream rejection or aggregate multiple causes in host order
with AggregateError. Preserve deadline text and the existing final cleanup.

test/phase3b/m6-close-active.test.ts will add "closeActive releases every
resource after the last host stream settles despite a rejected peer".
test/phase3b/m6-close-observation.ts will supply disposable ledger, broker
and client through the H3 fixture and two synthetic streams with no process
identities. It will record rejection, the peer's settlement, both adapter
releases, client close and ledger close. The test will open the peer stream
until a checkpoint after the first stream rejects. The ceiling is 6,500 ms
and the test timeout is 10,000 ms. Break 1a restores Promise.all in
composition.ts and must show an early release or a mismatch in release order.

### R2, B22 and B28 item 2

Change only terminateLiveGovernedProcesses in packages/supervisor/src/build.ts.
Push the original stream error before marking the drain ended, as unwindBuild
does. Preserve independent process-absence proof, host aggregations, the
stdin close and the pure bound error. Repin line 30 of harness-separation
to the file digest in this commit and again in R3.

test/phase3b/m6-termination.test.ts will prove "the live terminator rejects
a failed fact stream after its processes exit" and "a failed fact stream
leaves founder close at durable session_closing". The observer in
test/phase3b/m6-termination-observation.ts will spawn a dedicated Bun script
in its own process group with explicit private folders, use its actual PID
for the synthetic launched fact and wait for its exit before throwing the
synthetic stream error. Use a separate handle and process for each operation.
The broker case gives that terminator to the H3 private RuntimeBroker and
reads durable rows. Break 2a restores the no-error drain rejection handler
in build.ts and must fail both assertions. A private process stand-in in
test/phase3b/m6-process.ts announces readiness and ends on stdin close.
The helper ceiling is 6,500 ms and test timeout is 10,000 ms.

### R3, B23 and B28 item 3

Keep the exact facts iterable obtained by terminateLiveGovernedProcesses.
Use the structural intersection AsyncIterable with an optional return member.
After the deadline permits bypass and before the second escalation, request
return using an ordinary member call. Consume an async rejection and contain
a synchronous throw without waiting or changing the bound result. Preserve
the single computed call elsewhere in build.ts.

test/phase3b/m6-iterator-close.test.ts will add "the live terminator requests
its pending drain close once at the bound without awaiting it". The private
stand-in process stays alive with stdin open. Its handle rejects the initial
send before escalation can signal it. Use a self-iterable that counts the
one iterator and exact return request, keeps next and return pending, and
settles both after the outcome is captured. Record timestamps relative to
the drain start, with a 6,500 ms ceiling and 10,000 ms test timeout. Break
3a removes the return request in build.ts. Its count assertion must fail.

### R4, B24 and B28 item 4

Keep these tests in their own commit. For 4.1 remove only the call to
killGroup from the drain while build.ts is still at the base. Log each
existing test file that reaches the live terminator or closes a live build
through it, beginning with packages/supervisor/test/h3-termination.test.ts
and test/phase3b/h3-founder-close.test.ts. The call-path inventory is in
logs 053 and 055. Run each file separately and restore the checked bytes.
If none detects 4.1, add "late launched facts after escalation bypass kill
the reported process group" in test/phase3b/m6-findings.test.ts. A gate
resolved by the initial containment call controls when the spawned group's
launched fact reaches the drain. Record the later kill separately.

The same findings file will prove "closeActive rethrows adapter disconnect
failure after client and ledger release" with synthetic disconnect rejection
and ordered release observations. Break 4.2 removes the rethrow in
composition.ts.

It will prove "a throwing second escalation still attempts the group kill
and rejects at the outer bound". Use a real host handle with a test stand-in
executable so an acknowledgement exercises S1 through the real pump. Record
and throw from its group-kill callback on the next attempt, and retain a
pending fact drain until after the bound. Break 4.3 removes the second
escalation's catch in build.ts. The test checks that the final group-kill
attempt follows the throw and the bound result is preserved. The ceiling is
6,500 ms and the test timeout is 10,000 ms.

The paused refusal uses a test each for createInProcessBrokerClient and
createLiveFounderClient in the findings file. For each, a legal pty_terminate
with a valid builder target and current token is refused with
invariant_failure and pty termination unavailable in both active and paused
phases. Compare the frames, rows and phase before and after. Break 4.4
returns false success in the paused branch in packages/broker/src/in-process-client.ts
and is restored outside the commits.

### R5, B30

scripts/phase3b/m6-evidence.ts will run the R1, R2 and R3 observers without
any start or composition entry point. It will write three sanitized-by-design
source transcripts and SHA256.txt under evidence/. The packet will identify
the stand-ins, each transcript's digest and every excerpt omission or
substitution. It will carry the H3 relative source import list and add the
entries that M6 introduces. The packet and script commit precedes R6.

### R6, B25 and B28 item 5

Only the candidate commit will change start.ts, cli.ts help line 59 and the
commissioned tests. Required flags are --envelope, --repository-root,
--worktree, --working-directory, --config-folder, --managed-folder and
--approved-path. The help line lists them with their purpose. The caller
validates flag presence and shape first, then validates named files and
directories, then reads environment and host capabilities. An explicit
ordered list of valued flag names is used for deterministic errors. Rebuild
invocationArguments from the accepted parsed flag/value entries in parse
order, including --json if used. CLI dispatch passes flags only.

Start.envelope comes from the parsed JSON file. Start.workingDirectory,
configFolder and managedFolder are the explicit validated directories.
Start.present creates one foreground renderer in
apps/madbridge/src/tui/live/present.tsx after health succeeds. It passes
the composed client to App and projects with the existing subscribeToClient
helper. Quit, renderer destroy or a shutdown signal settles the presentation
lifecycle. Start awaits its end and always awaits the close returned by
composition. It owns the signal and cleans up its handlers.

PreflightInput.repositoryRoot and worktree are explicit checked folders.
Composition provides envelope and settingsSources, and the caller supplies
its arguments, signal, and ambient process.env whole. installation_uid and
passwd_home come from OS userInfo. approved_path comes from the explicit
approved-path flag, and claude_config_dir from the checked configuration
flag, without sourcing any installation field from environment.
storageRootOverride is MADV_STORAGE_DIR when present. Read now as a UTC
timestamp. Read the current terminal and supported OS/process-group
capabilities and a monotonic timing capability from the host. Supply the
platform-specific freshness fields from the actual host, the Bun executable
and terminal. Bind the installed surface version to prior capability
evidence for the exact executable bytes on the approved search path,
without invoking an executable to obtain a version. Preserve the
preflight's independent probes, freshness and health checks.

Typed input errors name the missing or invalid argument, unreadable or
invalid envelope or invalid folder without echoing contents. Host setup
errors and composition failures name the component. Cases in
test/phase3b/m6-start-inputs.test.ts will each assert the typed error for
missing and malformed required arguments, unreadable or invalid envelopes
and invalid named directories. Use a new child helper in test/phase3b/,
explicit disposable environment and working directory, and observe zero
PTY-host spawn, no runtime directory and no broker.sock. The input break
changes the typed error of each case while preserving its early return.
The full suite will run no valid production start.

Merge gate items 12 and 13 will walk runtime imports and prove composition
reachability and exclusion of the test tree and internal test seams.
The socket tests retain their checks. The M4 finding test identifies the live
modules on the CLI path by name. Change the other existing gate tests only
as B25 item 3 allows. Break 5a restores the base start.ts and must fail
item 12 and the M4 reachability test. Break 5b adds an unused static import
of the test harness to start.ts and runs only structural/rejection tests.
It must fail the item 13 walk and will then be restored.

New relative package imports are confined to the observer and test
files that need existing internal broker or supervisor types and helpers.
The existing source imports of composition and build are kept. Use the
public protocol and storage workspace names where available and the
relative supervisor package index only if a new type import needs it.
The final entry will list the exact files and paths.

## Opening command digests

~~~text
615de64b49feae2b4f45792e6296d760ecdd9c37004d1cca0f93946d94fd7745  logs/001-governed-version.log
3c4ae2a16f7fc7ce416a6c23d4a5d5245f11c62f1f496fff9a0c3bde3dde4a4a  logs/002-pwd.log
24e14b4615dbcff83e4c26d244e3612450ea0543cb7e30ca7ad8a567e7841133  logs/003-branch.log
07279db802cef9faf84f69419d6eb4f2d32d84f3d1151ea97bb093d77382b6a8  logs/004-head.log
e4e52332fba9de23be2ff048de22d16df8209ee388ce337bec34e9d355ead4fc  logs/005-git-name.log
8ec2f19c159692b7c0d0002abc8066a0608f906a0d3ef5d99748d5ad1490b061  logs/006-git-email.log
91d0afbd28eba963dd81a48dca98d7f700012ac095cb7b129557ac332a142518  logs/007-runtime.log
4f649fdff6475beb2193762a2c367a857c4bec7a5de075ac06177b57f58d983a  logs/008-act.log
1875389747965fb52758a55684e0754120c93227cb0a48547817f02e003b73ca  logs/009-topology.log
44c8b8e1efa8a5b79b43b700500d62dabcaac4790f39f2025b43a415b0b43d06  logs/010-source-inventory.log
37006c6889fed8e31b136a02215c4a795eaeafb4b337ad607c306291fd2a6264  logs/011-authority-digests.log
2fb51e07629240aa8d6703653f3554160cd9a69643c61f8d10ac20b8a2e03514  logs/012-standing-rules.log
5b60f283662be38204adf6e80e12c123a9da4a212fc02f5b42065025348896db  logs/013-uname.log
458d57efd501f509d85dde6cb6dae154dbc1181198802afff55624e2322c05e5  logs/014-macos-version.log
832b307e7c0b0c8b07033fdab5bc017320493aa0e3258be1969ca17b5760ccb2  logs/015-macos-build.log
cffcef3339f5f67b97f9381106c2d3e2ca7f4b23a129ab970185841b7849b069  logs/016-node-version.log
a72221674993649ccd1c76bd721e3201b98a8a0a60b384e9e5d9d7213c88e1d9  logs/017-start-scope.log
4fdc874a939d2ac66a4b2df8e509c5ef848beb7e5d15a0c80938bc8b8bc39352  logs/018-base-excerpts.log
235bd839e466ce88d6f6e56e233233426e98a1b21763aa429372f8e07dce5713  logs/019-authority-signatures.log
4e11243c6eb2518c1454bf90ee8cd938117abe092b49f1d4fc8d984bacad5e70  logs/020-standing-commission.log
eaf9239b55ba85d1d2a96f63be728309e0001740b34a1795d0d01a567cba32d1  logs/021-authority-signature-formats.log
75710627a755afd2c9ee5e31ad664cc438a9cfd51d1cb6ba69090a7943737ab8  logs/022-baseline-install.log
b5e82263a8906a3e40d24576de6bc1b285ab5b4c32c913f104c326617c61c577  logs/023-restore-install-mode.log
fb810d2be1e6fce532c248ed714edc98a935c2a255639fbcf953c7ff2044e33f  logs/024-baseline-typecheck.log
abbe3a850b27ae136cb835441716ecaa2145c202c37b3001bce918ee85349b72  logs/025-baseline-suite-runtime.log
83a96492d2956b8716858c87977789a1a143896d6a7bd62b4bde34a0a0daa6db  logs/026-baseline-wait.log
fd71848bb9306f81c0a7db264f30ca40419ab8882e5e5a94a8c4f0410dcce0e8  logs/028-baseline-suite.log
9a3bb9ebed2124d8426d3d559ee2d1a5954b924e8a1b74753b1e8662e15b1ba4  logs/029-seat-authority.log
a1d32c45d4491af24e89b35f91a6050472abf8d0c56e7bd38f806045b3d594bf  logs/030-preflight-inputs.log
8c85eea89ca30183a18c08c77052e0f888cb7642eb77089a063fee99ca1b35ff  logs/031-freshness-and-guards.log
4b1fb3f3b6f11ab510ea645b25c1e4a5a1cd03a3674905de0551d16c7dc72de0  logs/032-facts-shape.log
56993c0528e8d2b40ebb82d444cb15892ff0e3d6fb047496143f212be08708b1  logs/033-freshness-comparison.log
cadb28edf23fd53af844e6e2eb7c6cf2aba788591033a2f9f7a5e0c3c16d0299  logs/034-h3-stand-ins.log
4e634116873502b706262fa169c4955876ad2d8c56ba485c5e8af2b0dc28e0bc  logs/035-harness-authority.log
d671690997b2ef9977aa2ad2c076c546e39a43cc94bd91f9aebdb54e66b45839  logs/036-correction-and-lifecycle.log
6ad6ce138cfce6ffd235b3cc62ee49b64c17521c68603a9196d1cc6360e59689  logs/037-presentation-and-escalation.log
3f5f497522a1bb13c5f945115fd996dc38c91de7b0974147aed37980d1a75524  logs/038-phase3b-design-and-plan.log
b32f7646fce1c21cb25928c541a3b6bab30c07067adad8adc62799a7d7ba1171  logs/039-authority-size-and-import-reads.log
4409bcdaec7da6f3fdf21dc3674d9ee09b94589f1dc581bd524cc2b84e59cd20  logs/040-ladder-and-arguments.log
bf93aea3393d8e22996444cefb3ac5cf040f235bc80c0d60c4bd89a953d23d25  logs/041-escalation-ack.log
c84aa78e43f88544b4646ff0aa7f7a85e68d39893d679fdf89c88dc7e56d6c7c  logs/042-stand-in-ack-entry.log
096838422076f74464989da5de1755186232431045005d081295df5d740bbb95  logs/043-host-constructor.log
a11267c61eb7543b49191f16e1b88aa248d2d64c97da988cbb849a19cfaebb0f  logs/044-authority-full.log
3f23386e42f9cd4418396536d3bcf89785121a699da456f03e4b2d3ed618358a  logs/045-existing-termination-coverage.log
1765f8fa43963a0019853a408a1b3c6878239edd2477f6ba68dd125eb6874062  logs/046-capability-paths-and-quit.log
e6a6f541f0350815b638075888384b163e13eaf30c9b3565e5a9609ddbc4f6de  logs/047-baseline-timing-observation.log
37c87b11efb17286da19fe0f392e79f0c80a572af2a94bf69157e891f6e8646c  logs/048-host-spike-digests.log
0323330a0d1e6090819403fe03558c6b398947f2e76126ae3b50a16e7550f584  logs/049-host-observation-conventions.log
061b71a38ce1cae2a0d2d08fe51fa3113040ecc6bab556f9452f2d1d52920abf  logs/050-capability-citations.log
8f809c481da93c24c17ef960db261820eadd17bcf4034e293514b8512f0371be  logs/051-renderer-teardown.log
1ebe571f7850f6da07a8edeb36c0fdb85b63d86ad7ea3385a171c51af9ce9461  logs/052-envelope-validation.log
d7bbea09044dddd3a34a3eabece1528fda66ee0983fbd8d8ee2f0dcc359dd435  logs/053-close-call-paths.log
dd839d5c9d4a20009fb7e3ad5f6c01fcd0a384c07e510ed62d6a0ad99a73388f  logs/054-final-base-excerpts.log
fc58edfe0e56d148385b7944484d6fa25f6b95b526925b98c4b18a2c0d21b3ef  logs/055-live-close-test-files.log
e4c1696d3c98d65dbe549a93d89b135f707f0fe65acbee4abad0326d1c2204de  logs/056-base-list.log
9c0a0dba70a140a8c26da2b7e61e4777c8fe28dd8de216d1ea474dc106ff7fde  logs/057-baseline-log-digests.log
~~~

## Numbered base excerpts

The excerpts remove trailing whitespace. Log 017 records dispatch, start
and composition. Logs 018 and 054 record the remaining cited code.

~~~text
apps/madbridge/src/commands/start.ts
     1	// apps/madbridge/src/commands/start.ts
     2	// start — the Phase 3A production gate (spec section 4.2).
     3	//
     4	// Production `start` contains no path to the live runtime. It is a constant:
     5	// no flag, positional argument, environment variable, debug branch, dynamic
     6	// import, or alternate argument path reaches a runtime, and the command
     7	// performs no filesystem inspection and imports no runtime module.
     8	//
     9	// Removing this gate is a Phase 3B certification event, not an incidental
    10	// edit. See spec section 4.2 for the evidence the certification commit cites.
    11
    12	import type { CommandFlags, CommandContext, CommandResult } from "./types";
    13
    14	const HUMAN_LINE =
    15	  "Live runtime not certified. Phase 3A runtime foundation is present; live startup requires Phase 3B certification.";
    16
    17	const JSON_BODY =
    18	  '{"ok":false,"error":"live_runtime_not_certified","hint":"Phase 3A runtime foundation is present; live startup requires Phase 3B certification."}';
    19
    20	export async function startCommand(
    21	  _flags: CommandFlags,
    22	  ctx: CommandContext,
    23	): Promise<CommandResult> {
    24	  if (ctx.json) {
    25	    return { exitCode: 78, stdout: JSON_BODY, stderr: "" };
    26	  }
    27	  return { exitCode: 78, stdout: "", stderr: `${HUMAN_LINE}\n` };
    28	}
apps/madbridge/src/commands/types.ts
     1	// apps/madbridge/src/commands/types.ts
     2	// Shared types for CLI command implementations.
     3
     4	export interface CommandFlags {
     5	  readonly [key: string]: string | boolean;
     6	}
     7
     8	export interface CommandContext {
     9	  readonly stdin: string;
    10	  readonly cwd: string;
    11	  readonly json: boolean;
    12	}
    13
    14	export interface CommandResult {
    15	  readonly exitCode: number;
    16	  readonly stdout: string;
    17	  readonly stderr: string;
    18	}
apps/madbridge/src/cli.ts
     1	// apps/madbridge/src/cli.ts
     2	// MadBridge CLI entry point — the nine approved commands plus the four
     3	// frozen Room Runtime Phase 1 attach verbs.
     4	//
     5	// Commands: init, doctor, start, status, pause, resume,
     6	//           verify-ledger, export-evidence, close
     7	// Phase 1 attach family (Commission Final r3 §9 — verbs frozen exactly;
     8	// no aliases, no competing public contract):
     9	//           join --room <room_id>, leave, follow --json, rooms --json
    10	// Founder-ruled addition (2026-09-20, Act GLM-20260920-FIRST-LIVE-ROOM-JOIN,
    11	// Option A): room create — thin front-end for the amended IPC v2 CreateRoom
    12	// control op; the Gateway mints the room_id.
    13	//
    14	// Exit codes: 0 = success, nonzero = blocked / invalid / interrupted
    15	// --json: produces JSON output on stdout
    16
    17	import { initCommand } from "./commands/init";
    18	import { doctorCommand } from "./commands/doctor";
    19	import { startCommand } from "./commands/start";
    20	import { statusCommand } from "./commands/status";
    21	import { pauseCommand } from "./commands/pause";
    22	import { resumeCommand } from "./commands/resume";
    23	import { verifyLedgerCommand } from "./commands/verify-ledger";
    24	import { exportEvidenceCommand } from "./commands/export-evidence";
    25	import { closeCommand } from "./commands/close";
    26	import { joinCommand } from "./commands/join";
    27	import { roomCommand } from "./commands/room";
    28	import { leaveCommand } from "./commands/leave";
    29	import { followCommand } from "./commands/follow";
    30	import { roomsCommand } from "./commands/rooms";
    31
    32	export interface CliResult {
    33	  exitCode: number;
    34	  stdout: string;
    35	  stderr: string;
    36	}
    37
    38	export interface CliContext {
    39	  stdin: string;
    40	  cwd: string;
    41	}
    42
    43	const COMMANDS = new Set([
    44	  "init", "doctor", "start", "status", "pause",
    45	  "resume", "verify-ledger", "export-evidence", "close",
    46	  // Room Runtime Phase 1 frozen attach verbs (r3 §9).
    47	  "join", "leave", "follow", "rooms",
    48	  // Founder-ruled addition (2026-09-20): production room-create front-end.
    49	  "room",
    50	]);
    51
    52	const HELP_TEXT = `madv-tui — MadBridge governance CLI
    53
    54	Usage: madv-tui <command> [options]
    55
    56	Commands:
    57	  init              Preview and create the host storage root (no repository writes)
    58	  doctor            Read-only environment health checks
    59	  start             Present but not certified — live startup requires Phase 3B
    60	  status            Reserved external-control name — no external control plane
    61	  pause             Reserved external-control name — no external control plane
    62	  resume            Reserved external-control name — no external control plane
    63	  close             Reserved external-control name — no external control plane
    64	  verify-ledger     Perform complete-chain verification
    65	  export-evidence   Write sanitized evidence package
    66	  join              Attach to a Gateway room as a viewer (--room <room_id>)
    67	  leave             Detach this viewer (occupancy untouched)
    68	  follow            Observe projection streams read-only (--json)
    69	  rooms             List Gateway-provided room facts (--json)
    70	  room create       Request a live room; the Gateway mints the room_id
    71
    72	Global options:
    73	  --json            Output JSON on stdout
    74	  --help            Show this help
    75	`;
    76
    77	function parseArgs(args: string[]): {
    78	  command: string | null;
    79	  flags: Record<string, string | boolean>;
    80	  positional: string[];
    81	} {
    82	  if (args.length === 0) {
    83	    return { command: null, flags: {}, positional: [] };
    84	  }
    85
    86	  const command = args[0]!;
    87	  const rest = args.slice(1);
    88	  const flags: Record<string, string | boolean> = {};
    89	  const positional: string[] = [];
    90
    91	  let i = 0;
    92	  while (i < rest.length) {
    93	    const arg = rest[i]!;
    94	    if (arg.startsWith("--")) {
    95	      const key = arg.slice(2);
    96	      // Check if next arg is a value (not a flag)
    97	      if (i + 1 < rest.length && !rest[i + 1]!.startsWith("--")) {
    98	        flags[key] = rest[i + 1]!;
    99	        // Consume exactly the pair. (Phase 1 fix: the previous `i += 2` was
   100	        // followed by the loop's `i++`, silently dropping the flag after any
   101	        // valued flag — `join --room <id> --json` lost `--json`.)
   102	        i += 2;
   103	        continue;
   104	      }
   105	      flags[key] = true;
   106	    } else {
   107	      positional.push(arg);
   108	    }
   109	    i++;
   110	  }
   111
   112	  return { command, flags, positional };
   113	}
   114
   115	export async function runCli(args: string[], ctx: CliContext): Promise<CliResult> {
   116	  const { command, flags, positional } = parseArgs(args);
   117
   118	  if (!command) {
   119	    return {
   120	      exitCode: 1,
   121	      stdout: "",
   122	      stderr: HELP_TEXT,
   123	    };
   124	  }
   125
   126	  if (command === "--help" || command === "-h") {
   127	    return {
   128	      exitCode: 0,
   129	      stdout: HELP_TEXT,
   130	      stderr: "",
   131	    };
   132	  }
   133
   134	  if (!COMMANDS.has(command)) {
   135	    if (flags["json"]) {
   136	      return {
   137	        exitCode: 2,
   138	        stdout: JSON.stringify({ error: `unknown command: ${command}`, ok: false }),
   139	        stderr: "",
   140	      };
   141	    }
   142	    return {
   143	      exitCode: 2,
   144	      stdout: "",
   145	      stderr: `unknown command: ${command}\n\n${HELP_TEXT}`,
   146	    };
   147	  }
   148
   149	  const json = flags["json"] === true;
   150
   151	  try {
   152	    switch (command) {
   153	      case "init":
   154	        return await initCommand(flags, { ...ctx, json });
   155	      case "doctor":
   156	        return await doctorCommand(flags, { ...ctx, json });
   157	      case "start":
   158	        return await startCommand(flags, { ...ctx, json });
   159	      case "status":
   160	        return await statusCommand(flags, { ...ctx, json });
   161	      case "pause":
   162	        return await pauseCommand(flags, { ...ctx, json });
   163	      case "resume":
   164	        return await resumeCommand(flags, { ...ctx, json });
   165	      case "verify-ledger":
   166	        return await verifyLedgerCommand(flags, { ...ctx, json });
   167	      case "export-evidence":
   168	        return await exportEvidenceCommand(flags, { ...ctx, json });
   169	      case "close":
   170	        return await closeCommand(flags, { ...ctx, json });
   171	      case "join":
   172	        return await joinCommand(flags, { ...ctx, json });
   173	      case "leave":
   174	        return await leaveCommand(flags, { ...ctx, json });
   175	      case "follow":
   176	        return await followCommand(flags, { ...ctx, json });
   177	      case "rooms":
   178	        return await roomsCommand(flags, { ...ctx, json });
   179	      case "room":
   180	        return await roomCommand(flags, positional, { ...ctx, json });
   181	      default: {
   182	        // exhaustiveness check — should never reach here because
   183	        // COMMANDS.has() already filtered unknown commands above
   184	        return {
   185	          exitCode: 99,
   186	          stdout: "",
   187	          stderr: `internal error: unhandled command ${command}`,
   188	        };
   189	      }
   190	    }
   191	  } catch (err) {
   192	    const message = err instanceof Error ? err.message : String(err);
   193	    if (json) {
   194	      return {
   195	        exitCode: 1,
   196	        stdout: JSON.stringify({ error: message, ok: false }),
   197	        stderr: "",
   198	      };
   199	    }
   200	    return {
   201	      exitCode: 1,
   202	      stdout: "",
   203	      stderr: `error: ${message}\n`,
   204	    };
   205	  }
   206	}
   207
   208	// ─── Main entry point ───
   209
   210	async function main() {
   211	  const args = process.argv.slice(2);
   212	  const ctx: CliContext = {
   213	    stdin: "",
   214	    cwd: process.cwd(),
   215	  };
   216
   217	  // Read stdin if available (for init confirmation)
   218	  try {
   219	    if (process.stdin && !process.stdin.isTTY) {
   220	      const chunks: Buffer[] = [];
   221	      for await (const chunk of process.stdin) {
   222	        chunks.push(Buffer.isBuffer(chunk) ? chunk : Buffer.from(chunk));
   223	      }
   224	      ctx.stdin = Buffer.concat(chunks).toString().trim();
   225	    }
   226	  } catch {
   227	    // stdin may not be available
   228	  }
   229
   230	  const result = await runCli(args, ctx);
   231	  // Preserve command-returned output bytes: append a newline only when a
   232	  // non-empty stream does not already end in one. Commands already return
   233	  // trailing-newline output (e.g. `${HUMAN_LINE}\n`); appending again would
   234	  // emit a double newline from the shipped entrypoint.
   235	  if (result.stdout) {
   236	    process.stdout.write(result.stdout.endsWith("\n") ? result.stdout : `${result.stdout}\n`);
   237	  }
   238	  if (result.stderr) {
   239	    process.stderr.write(result.stderr.endsWith("\n") ? result.stderr : `${result.stderr}\n`);
   240	  }
   241	  process.exit(result.exitCode);
   242	}
   243
   244	// Run only if invoked directly (not imported by tests)
   245	const isMain = typeof Bun !== "undefined" && Bun.main === import.meta.path;
   246	if (isMain) {
   247	  main();
   248	}
apps/madbridge/src/tui/live/composition.ts
     1	import { scheduler } from "node:timers/promises";
     2	import type { BrokerClient } from "@madventures/broker";
     3	import { parseTaskEnvelope, type TaskEnvelopeV1 } from "@madventures/protocol";
     4	import { attestClaudeSession } from "@madventures/adapter-claude-code";
     5	import { attestMadvSession } from "../../../../../packages/adapter-madv-surface/src/index";
     6	import { rollbackBuild, runLiveTransactionalBuild, runPurePreflight, type LiveBuildInput,
     7	  type PartialBuildState, type PreflightInput } from "../../../../../packages/supervisor/src/index";
     8	import { settingsSources } from "./settings-sources";
     9
    10	interface Start {
    11	  envelope: TaskEnvelopeV1;
    12	  preflight: Omit<PreflightInput, "envelope" | "settingsSources">;
    13	  workingDirectory: string;
    14	  configFolder: string;
    15	  managedFolder?: string;
    16	  present(client: BrokerClient): void | Promise<void>;
    17	}
    18	type Result = { exitCode: 0; close(): Promise<void> } | { exitCode: 1; component: string; detail: string };
    19
    20	function failed(component: string, detail: string = component): Result {
    21	  return { exitCode: 1, component, detail };
    22	}
    23
    24	// The registered identity and auth probes have both passed when the build
    25	// asks for an attester. Count each subsequent write before sending its frame.
    26	function writeBudget(): () => boolean {
    27	  let calls = 2;
    28	  return () => {
    29	    if (calls >= 3) return false;
    30	    calls++;
    31	    return true;
    32	  };
    33	}
    34
    35	export function createStartAttesters(): LiveBuildInput["attesterFor"] {
    36	  const claudeBudget = writeBudget(), madvBudget = writeBudget();
    37	  return surface => {
    38	    if (surface === "claude-code") return input => attestClaudeSession(input, claudeBudget);
    39	    if (surface === "madv-surface") return input => attestMadvSession(input, madvBudget);
    40	    return undefined;
    41	  };
    42	}
    43
    44	export async function closeActive(state: PartialBuildState): Promise<void> {
    45	  let closeInFlight = false;
    46	  try {
    47	    try {
    48	      const phase = (await state.client!.getSnapshot()).phase;
    49	      closeInFlight = phase === "interrupted" || phase === "closing";
    50	      if (phase === "active" || phase === "paused") await state.broker!.founderClose(crypto.randomUUID());
    51	    } finally {
    52	      const controller = new AbortController();
    53	      try {
    54	        const drained = Promise.all(state.hosts.map(async host => {
    55	          for await (const _ of host.handle.facts()) { /* Drain until the host finishes. */ }
    56	        }));
    57	        let waitingForClosed = false;
    58	        const waitForClosed = async () => {
    59	          waitingForClosed = true;
    60	          for (;;) {
    61	            controller.signal.throwIfAborted();
    62	            if ((await state.client!.getSnapshot()).phase === "closed") return;
    63	            await scheduler.wait(10, { signal: controller.signal });
    64	          }
    65	        };
    66	        // HOST_DEADLINES_MS.outerBound in packages/pty-host/src/signals.ts.
    67	        const deadline = scheduler.wait(5000, { signal: controller.signal }).then(() => {
    68	          throw new Error(waitingForClosed ? "session close deadline" : "host fact drain deadline");
    69	        });
    70	        await Promise.race([closeInFlight ? drained.finally(waitForClosed) : drained, deadline]);
    71	      } finally { controller.abort(); }
    72	    }
    73	  } finally {
    74	    const releases = await Promise.allSettled(state.adapters.map(async adapter => adapter.disconnect()));
    75	    try { await state.client?.close(); } finally { state.ledger?.close(); }
    76	    for (const release of releases) if (release.status === "rejected") throw release.reason;
    77	  }
    78	}
    79
    80	export async function composeLiveSession(start: Start): Promise<Result> {
    81	  const sources = settingsSources(start.workingDirectory, start.configFolder, start.managedFolder, process.platform);
    82	  if (!sources.ok) return failed(sources.cause);
    83	  let envelope: TaskEnvelopeV1;
    84	  try { envelope = parseTaskEnvelope(structuredClone({ ...start.envelope })); }
    85	  catch { return failed("preflight", "envelope_invalid"); }
    86	  const controller = new AbortController();
    87	  const abort = () => controller.abort();
    88	  const caller = start.preflight.signal;
    89	  caller.addEventListener("abort", abort, { once: true });
    90	  process.once("SIGINT", abort);
    91	  process.once("SIGTERM", abort);
    92	  if (caller.aborted) abort();
    93
    94	  try {
    95	    const preflight = await runPurePreflight({ ...start.preflight, envelope: { ...envelope },
    96	      settingsSources: sources.paths, signal: controller.signal });
    97	    if (!preflight.ok) return failed("preflight", preflight.failure);
    98	    const built = await runLiveTransactionalBuild({ sessionId: crypto.randomUUID(), envelope, plan: preflight.plan,
    99	      signal: controller.signal, attesterFor: createStartAttesters() });
   100	    if (!built.ok) {
   101	      await rollbackBuild(built.partialState);
   102	      return failed(built.failedStep, built.detail);
   103	    }
   104	    let closing: Promise<void> | undefined;
   105	    const close = () => closing ??= closeActive(built.state);
   106	    if (!built.state.client || built.snapshot.phase !== "active") {
   107	      await close().catch(() => {});
   108	      return failed("activate");
   109	    }
   110	    try { await start.present(built.state.client); }
   111	    catch { await close().catch(() => {}); return failed("present"); }
   112	    return { exitCode: 0, close };
   113	  } finally {
   114	    caller.removeEventListener("abort", abort);
   115	    process.removeListener("SIGINT", abort);
   116	    process.removeListener("SIGTERM", abort);
   117	  }
   118	}
apps/madbridge/src/tui/main.tsx
     1	// apps/madbridge/src/tui/main.tsx
     2	// Real OpenTUI entry point.
     3	// In --fixture mode, renders the TUI with demo data for visual inspection.
     4	// The fixture banner permanently shows: FIXTURE DATA — NOT A LIVE SESSION.
     5	// No live broker snapshot wiring in this phase.
     6
     7	import { createCliRenderer } from "@opentui/core";
     8	import { createRoot } from "@opentui/react";
     9	import type { ReactNode } from "react";
    10	import { App } from "./App";
    11	import type { BrokerSnapshot } from "./types";
    12	import {
    13	  isHarnessStreamEnabled,
    14	  makeStreamingFixtureSubscribe,
    15	  withHarnessApprovalQueue,
    16	} from "../fixture/harness";
    17	import { parseSurfaceId, type ExecutionIdentity, type RepositoryFingerprint, type TaskEnvelopeV1 } from "@madventures/protocol";
    18
    19	/**
    20	 * Fixture snapshot for demo mode.
    21	 * This is explicitly labeled data — it does NOT represent a live session.
    22	 * No live broker wiring connects this data in Phase 0.
    23	 */
    24	export function makeFixtureSnapshot(): BrokerSnapshot {
    25	  const fp: RepositoryFingerprint = {
    26	    kind: "commit",
    27	    sha256: "a".repeat(64),
    28	    git_sha: "abcdef1234567890abcdef1234567890abcdef12",
    29	  };
    30
    31	  const claude: ExecutionIdentity = {
    32	    execution_id: "exec-claude-code",
    33	    role: "builder",
    34	    surface: parseSurfaceId("claude-code"),
    35	    model: "claude-sonnet-4",
    36	    provider: "anthropic",
    37	    independence_domain: "fixture-builder-control",
    38	    effort: "medium",
    39	  };
    40
    41	  const madv: ExecutionIdentity = {
    42	    execution_id: "exec-antigravity",
    43	    role: "independent-reviewer",
    44	    surface: parseSurfaceId("madv-surface"),
    45	    model: "MiniMax-M3.1-Flash",
    46	    provider: "minimax",
    47	    independence_domain: "fixture-review-control",
    48	    effort: "medium",
    49	  };
    50
    51	  const task: TaskEnvelopeV1 = {
    52	    protocol_version: "madbridge-protocol/v1",
    53	    task_id: "task-fixture-001",
    54	    authorization_reference: "fixture-auth-ref",
    55	    repository: "https://github.com/MADVenturesLLC/example",
    56	    branch: "main",
    57	    worktree: "/tmp/fixture-worktree",
    58	    repository_fingerprint: fp,
    59	    executions: [claude, madv],
    60	    initial_writer: "exec-claude-code",
    61	    scope: {
    62	      allowedReadPaths: ["./src"],
    63	      allowedWritePaths: ["./src"],
    64	      allowedCommandCategories: ["read", "write", "test"],
    65	      allowedArtifactCategories: ["code", "diff"],
    66	      maxArtifactSizeBytes: 1048576,
    67	      dataClass: "internal",
    68	      allowedEgressDestinations: [],
    69	    },
    70	    pair_constraints: {
    71	      required_roles: ["builder", "independent-reviewer"],
    72	      require_distinct_providers: true,
    73	      require_distinct_independence_domains: true,
    74	      prohibit_self_review: true,
    75	    },
    76	    expires_at: "2026-12-31T23:59:59Z",
    77	    created_at: "2026-08-08T12:00:00Z",
    78	    envelope_hash: "fixture-hash-001",
    79	  };
    80
    81	  return {
    82	    connected: true,
    83	    sessionState: "active",
    84	    ownershipState: "owned",
    85	    activeWriter: "exec-claude-code",
    86	    fencingToken: 3,
    87	    task,
    88	    executions: [claude, madv],
    89	    repositoryFingerprint: fp,
    90	    pendingApprovals: [],
    91	    pendingTransfers: [],
    92	    permissionSummary: {
    93	      allowedReadPaths: ["./src"],
    94	      allowedWritePaths: ["./src"],
    95	      allowedCommandCategories: ["read", "write", "test"],
    96	      allowedEgressDestinations: [],
    97	      dataClass: "internal",
    98	    },
    99	    transferPhase: null,
   100	    verificationStatus: {
   101	      result: "pass",
   102	      detail: "Fixture verification result",
   103	      verifiedBy: "exec-claude-code",
   104	      timestamp: "2026-08-08T12:30:00Z",
   105	    },
   106	    reviewStatus: null,
   107	    incident: null,
   108	    eventLog: [
   109	      {
   110	        seq: 1,
   111	        type: "session-start",
   112	        actor: "claude-code",
   113	        fencingToken: 1,
   114	        hash: "abc123def456",
   115	        timestamp: "2026-08-08T12:00:00Z",
   116	      },
   117	      {
   118	        seq: 2,
   119	        type: "message",
   120	        actor: "exec-claude-code",
   121	        fencingToken: 1,
   122	        hash: "def789abc012",
   123	        timestamp: "2026-08-08T12:05:00Z",
   124	      },
   125	      {
   126	        seq: 3,
   127	        type: "ownership_accept",
   128	        actor: "exec-claude-code",
   129	        fencingToken: 3,
   130	        hash: "ghi345def678",
   131	        timestamp: "2026-08-08T12:10:00Z",
   132	      },
   133	    ],
   134	    queueDepth: 0,
   135	  };
   136	}
   137
   138	// ─── tui-chaos harness seams (PILLAR-1 headless acceptance) ───
   139	// The seam implementations live in src/fixture/harness.ts (outside src/tui/,
   140	// which is under a standing no-timer governance scan) and are DEAD unless
   141	// the MADV_TUI_FIXTURE / MADV_TUI_FIXTURE_STREAM env gates are set to "1".
   142
   143	async function main(): Promise<void> {
   144	  const isFixture = process.argv.includes("--fixture");
   145
   146	  const renderer = await createCliRenderer();
   147	  const root = createRoot(renderer);
   148
   149	  if (isFixture) {
   150	    // Fixture mode — render with demo data, no live broker connection.
   151	    // The fixture banner is permanently visible inside App via the fixture prop.
   152	    const base = makeFixtureSnapshot();
   153	    const fixtureSnapshot = withHarnessApprovalQueue(base);
   154	    const fixtureSubscribe = isHarnessStreamEnabled()
   155	      ? makeStreamingFixtureSubscribe(fixtureSnapshot)
   156	      : (listener: (snapshot: BrokerSnapshot) => void): (() => void) => {
   157	          listener(fixtureSnapshot);
   158	          return () => {};
   159	        };
   160
   161	    root.render(
   162	      <App
   163	        subscribe={fixtureSubscribe}
   164	        fixture={true}
   165	      /> as ReactNode,
   166	    );
   167	  } else {
   168	    // Live mode — no broker wiring in Phase 0.
   169	    // App renders with no subscription (shows NOT CONNECTED).
   170	    root.render(<App /> as ReactNode);
   171	  }
   172	}
   173
   174	main().catch((err) => {
   175	  console.error("Fatal:", err);
   176	  process.exit(1);
   177	});
(lines omitted)
packages/supervisor/src/build.ts
   321	    const facts = (async () => {
   322	      for await (const fact of host.handle.facts()) {
   323	        if (fact.kind === "launched") {
   324	          pgid = fact.pgid;
   325	          localChildren.add(fact.childPid);
   326	          childPids.add(fact.childPid);
   327	          if (bypassed) host.handle.killPgid();
   328	        }
   329	      }
   330	    })().catch(error => { errors.push(error); }).finally(() => { settled = true; });
(lines omitted)
   465	  const iterator = host.handle.facts()[Symbol.asyncIterator]();
(lines omitted)
   562	export async function terminateLiveGovernedProcesses(
   563	  hosts: readonly BuildHostResource[],
   564	  children: readonly BuildChildResource[],
   565	): Promise<void> {
   566	  const deadline = performance.now() + HOST_DEADLINES_MS.outerBound;
   567	  const incomplete = new Error("live host containment incomplete");
   568	  const results = await Promise.allSettled(hosts.map(async host => {
   569	    const errors: unknown[] = [];
   570	    const attempt = (action: () => void): void => {
   571	      try { action(); } catch (error) { errors.push(error); }
   572	    };
   573	    const killGroup = () => attempt(() => host.handle.killPgid());
   574	    const child = children.find(resource => resource.executionId === host.executionId);
   575	    const pids = new Set([host.hostPid]);
   576	    const groups = new Set<number>();
   577	    if (child?.childPid != null) pids.add(child.childPid);
   578	    if (child?.pgid != null) groups.add(child.pgid);
   579
(lines omitted)
   580	    let ended = false;
   581	    let bypassed = false;
   582	    const drain = async () => {
   583	      for await (const fact of host.handle.facts()) {
   584	        if (fact.kind !== "launched") continue;
   585	        pids.add(fact.childPid);
   586	        groups.add(fact.pgid);
   587	        if (bypassed) killGroup();
   588	      }
   589	    };
   590	    // A failed pump is terminal too. Neither stream outcome proves PID absence.
   591	    void drain().then(() => { ended = true; }, () => { ended = true; });
   592	    const pgid = child?.pgid ?? 0;
   593	    let delegated = false;
   594	    try {
   595	      const outcome = await escalateWedgedHost(host.handle, pgid, host.hostPid);
   596	      delegated = outcome.state === "S1";
   597	    } catch (error) {
   598	      errors.push(error);
   599	    }
   600	    bypassed = !delegated;
   601	    attempt(() => host.handle.closeStdin());
   602	    if (bypassed) killGroup();
   603
(lines omitted)
   604	    while (performance.now() < deadline) {
   605	      if (ended && [...pids].every(pid => !(pid > 0 && rollbackProcessAlive(pid)))
   606	        && [...groups].every(group => !(group > 1 && rollbackProcessAlive(-group)))) {
   607	        if (errors.length > 0) throw new AggregateError(errors, "live host containment failed");
   608	        return;
   609	      }
   610	      await Bun.sleep(Math.min(10, Math.max(1, deadline - performance.now())));
   611	    }
   612	    // A delegated ladder that exhausted its completion bound permits bypass.
   613	    bypassed = true;
   614	    if (delegated) {
   615	      try { await escalateWedgedHost(host.handle, pgid, host.hostPid); }
   616	      catch (error) { errors.push(error); }
   617	    }
   618	    killGroup();
   619	    throw incomplete;
   620	  }));
   621	  const failures = results.flatMap(result => result.status === "rejected" ? [result.reason] : []);
   622	  if (failures.length === 0) return;
   623	  if (failures.every(error => error === incomplete)) throw incomplete;
   624	  if (failures.length === 1) throw failures[0];
   625	  throw new AggregateError(failures, "live host containment failed");
   626	}
(lines omitted)
   757	  const makeBrokerDeps = (ledgerInstance: Ledger): RuntimeBrokerDeps => ({
   758	    ledger: ledgerInstance,
   759	    provenance: {
   760	      taskEnvelopeHash: envelope.envelope_hash,
   761	      repositoryFingerprint: envelope.repository_fingerprint,
   762	    },
   763	    sources,
   764	    terminateGovernedProcesses:
   765	      terminateGovernedProcesses ??
   766	      (live ? () => terminateLiveGovernedProcesses(hosts, children) : undefined) ??
   767	      (async () => {
   768	        for (const host of hosts) {
   769	          try {
   770	            host.handle.closeStdin();
   771	          } catch {}
   772	          try {
   773	            host.handle.killPgid();
   774	          } catch {}
   775	        }
   776	      }),
   777	    observe: (obs) => {
   778	      observeLifecycle?.(obs);
   779	    },
   780	  });
packages/broker/src/pty-host-supervisor.ts
    74	export interface PtyHostHandle {
    75	  readonly hostPid: number;
    76	  send(f: HostCommandFrame): void;
    77	  facts(): AsyncIterable<HostFactFrame>;
    78	  closeStdin(): void;
    79	  killPgid(): void;
    80	}
(lines omitted)
   664	  const facts = async function* (): AsyncGenerator<HostFactFrame> {
(lines omitted)
   751	      const wake = await new Promise<boolean>((resolve) => {
   752	        let timer: ReturnType<typeof setTimeout> | undefined;
   753	        const waiter = (receivedDone: boolean): void => {
   754	          if (timer !== undefined) clearTimeout(timer);
   755	          queue.waiters.delete(waiter);
   756	          resolve(receivedDone);
   757	        };
   758	        timer = setTimeout(() => {
   759	          queue.waiters.delete(waiter);
   760	          resolve(false);
   761	        }, hangNetMs);
   762	        queue.waiters.add(waiter);
   763	      });
   764	      if (wake && queue.items.length === 0) {
   765	        if (pumpError !== null) throw pumpError;
   766	        return;
   767	      }
   768	    }
   769	    } finally {
   770	      // T7-CR (CodeRabbit Major at 1bd9679): remove the subscriber queue
   771	      // when the iterator ends — normal return, early termination via
   772	      // iterator.return(), or a throw. An abandoned queue would otherwise
   773	      // stay in `subscribers` and accumulate every later fact in
   774	      // `queue.items`: unbounded broker memory growth for a long-running
   775	      // host. Settle and clear waiters so no pending 5-minute-net waiter
   776	      // is left dangling.
   777	      subscribers.delete(queue);
   778	      queue.closed = true;
   779	      for (const w of queue.waiters) w(true);
   780	      queue.waiters.clear();
   781	    }
(lines omitted)
   789	    killPgid: () => {
   790	      if (reportedPgid !== null) {
   791	        try {
   792	          process.kill(-reportedPgid, "SIGKILL");
   793	        } catch {
   794	          // Group already gone.
   795	        }
   796	      }
   797	    },
packages/broker/src/in-process-client.ts
   199	export function createInProcessBrokerClient(
   200	  broker: RuntimeBroker,
   201	  principal: ClientPrincipal,
   202	): InProcessBrokerClient {
   203	  return bindClient(broker, principal).client;
   204	}
   205
(lines omitted)
   206	/** The live build keeps the delivery function separate from the client it presents. */
   207	export function createLiveFounderClient(broker: RuntimeBroker, bridges: ReadonlyMap<string, HostBridge>) {
   208	  return bindClient(broker, { kind: "founder_tui" }, bridges);
   209	}
   210
(lines omitted)
   211	type PtyCommand = Extract<BrokerCommand, { kind: "pty_input" | "pty_resize" }>;
   212	export type HostBridge = (command: PtyCommand) => Promise<boolean>;
   213
(lines omitted)
   214	function bindClient(broker: RuntimeBroker, principal: ClientPrincipal, bridges?: ReadonlyMap<string, HostBridge>) {
   215	  const inFlight = new Map<string, Promise<BrokerResult>>();
   216	  // The principal request() evaluates under never leaves this closure; the
   217	  // one callers can read is a separate frozen copy.
   218	  const evaluatedPrincipal = bindPrincipal(principal);
   219	  const readablePrincipal = bindPrincipal(evaluatedPrincipal);
   220
(lines omitted)
   221	  let closed = false;
   222	  // The last accepted snapshotSeq (DEC-20260930-02 B1).
   223	  let deliveredSeq = 0;
   224	  // One FIFO queue and one outputSeq per execution. outputSeq starts at 1 and
   225	  // increases by exactly one per frame; outputSeqs holds the last accepted one.
   226	  const outputQueues = new Map<string, OutputFrame[]>();
   227	  const outputSeqs = new Map<string, number>();
   228	  const outputWaiters = new Set<OutputWaiter>();
   229
(lines omitted)
   230	  /**
(lines omitted)
   375	        }
   376	        return { ok: true, commandId, acceptedSnapshotSeq: deliveredSeq };
   377	      };
   378	      const previous = inFlight.get(executionId);
   379	      const next = previous ? previous.then(dispatch, dispatch) : dispatch();
   380	      inFlight.set(executionId, next);
   381	      try { return await next; }
   382	      finally { if (inFlight.get(executionId) === next) inFlight.delete(executionId); }
   383	    }
   384	    switch (captured.kind) {
   385	      case "pty_terminate":
   386	        return { ok: false, commandId, error: "invariant_failure", detail: "pty termination unavailable" };
   387	      case "approval_resolve": {
   388	        if (!snapshot.pendingApprovals.some(approval => approval.id === captured.approvalId)) {
   389	          return { ok: false, commandId, error: "approval_not_pending", detail: "approval is not pending" };
   390	        }
   391	        return { ok: false, commandId, error: "invariant_failure", detail: "approval resolution unavailable" };
   392	      }
   393	      case "session_pause":
   394	        await broker.pause(commandId);
   395	        break;
   396	      case "session_resume":
   397	        await broker.resume(commandId);
   398	        break;
   399	      case "session_close":
   400	        await broker.founderClose(commandId);
   401	        break;
   402	    }
   403	    return { ok: true, commandId, acceptedSnapshotSeq: deliveredSeq };
   404	  }
   405
packages/supervisor/src/preflight.ts
    19	export interface PreflightInput {
    20	  envelope: Record<string, unknown>;
    21	  repositoryRoot: string;
    22	  worktree: string;
    23	  ambient: Record<string, string | undefined>;
    24	  installation: { installation_uid: number; passwd_home: string; approved_path: string; claude_config_dir?: string };
    25	  invocationArguments: readonly string[];
    26	  settingsSources: readonly string[];
    27	  storageRootOverride?: string;
    28	  hostCapabilities: { pty: boolean; processGroups: boolean; termination: boolean; timing: boolean };
    29	  observedHostFacts: Readonly<Partial<Record<SurfaceId, ObservedSurfaceFacts>>>;
    30	  now: string;
    31	  signal: AbortSignal;
    32	}
(lines omitted)
   222	    storageRoot = proposeStorageRoot(input.storageRootOverride === undefined ? {} : { MADV_STORAGE_DIR: input.storageRootOverride }, repo.root, repo.worktree);
apps/madbridge/src/commands/init.ts
    31	  const root = proposeStorageRoot(process.env, ctx.cwd, ctx.cwd);
apps/madbridge/src/tui/App.tsx
   124	interface AppProps {
   125	  /** Client and its externally bound projection subscription. */
   126	  client?: PaneClient;
   127	  /** External subscribe function to receive immutable broker snapshots. */
   128	  subscribe?: (listener: (snapshot: BrokerSnapshot) => void) => () => void;
   129	  /** PTY write callback — bytes go to the focused PTY. */
   130	  onPtyWrite?: (data: string) => void;
   131	  /** Approval resolution callback — sends typed event to broker. */
   132	  onApprovalResolve?: (event: ApprovalRequestEvent) => void;
   133	  /** Quit callback. */
   134	  onQuit?: () => void;
   135	  /** Fixture mode — permanently labels the view as fixture data. */
   136	  fixture?: boolean;
   137	  /** OMP catalog loader override (tests inject a deterministic stub; the
   138	   * production default shells out to the public `omp models ls --json`
   139	   * CLI once at mount). LOCAL UI data only. */
   140	  catalogLoader?: typeof loadOmpCatalog;
   141	}
   142
(lines omitted)
   143	export function App({ client, subscribe, onPtyWrite, onApprovalResolve, onQuit, fixture = false, catalogLoader }: AppProps) {
test/phase3a/harness-separation.test.ts
    19	// Exact-byte exceptions approved in the Task 48 supplement (SHA-256 1a89df93b328362159825b3c3c8e1d578924763dc94c5e0d5791991096ed136d).
    20	// Drift requires review; these are expression exceptions, never file exclusions.
    21	const EXCEPTIONS: Readonly<Record<string, { sha256: string; call?: string }>> = {
    22	  [ROUTER_IMPORTER]: { sha256: "2faefe54d7c9be2051bce621629203072515263d58bc69b31bd2fe927faedb01" },
    23	  "packages/protocol/src/adapter-registry.ts": {
    24	    sha256: "6d96ef306ae724f0f6a8e2979c1c89388b0a3c9e10ea99f1842be6387bd8c5b4", call: "source[Symbol.iterator]()",
    25	  },
    26	  "packages/protocol/src/lifecycle-events.ts": {
    27	    sha256: "9210012a505848a7379ab7b9cf9d840f33197de58f85b23c359653760479c603", call: "PAYLOAD_SHAPE[knownType](payload)",
    28	  },
    29	  "packages/supervisor/src/build.ts": {
    30	    sha256: "6008fbf34221558b40698831460c34dd516c1580ce7d9cacc49d298b3c7f7287", call: "host.handle.facts()[Symbol.asyncIterator]()",
    31	  },
    32	};
(lines omitted)
   201	  function visit(node: ts.Node): void {
   202	    if ((ts.isImportDeclaration(node) || ts.isExportDeclaration(node)) && node.moduleSpecifier
   203	      && ts.isStringLiteral(node.moduleSpecifier) && MARKER.test(node.moduleSpecifier.text) && !permittedRouter(node)) report("static-import", node);
   204	    if (ts.isImportEqualsDeclaration(node) && ts.isExternalModuleReference(node.moduleReference)
   205	      && node.moduleReference.expression && hasMarker(node.moduleReference.expression)) report("static-import", node);
   206	    if (ts.isImportTypeNode(node) && hasMarker(node.argument)) report("static-import", node);
   207	    if (ts.isCallExpression(node)) {
   208	      const callee = unwrap(node.expression), name = reference(callee);
   209	      const declaration = ts.isIdentifier(callee) ? binding(callee) : undefined;
   210	      const method = ts.isPropertyAccessExpression(callee) ? callee.name.text
   211	        : (declaration == null ? undefined : methods.get(declaration)?.method) ?? name?.split(".").at(-1);
   212	      if (callee.kind === ts.SyntaxKind.ImportKeyword || (ts.isIdentifier(callee) && callee.text === "require") || name === "require") {
   213	        const target = node.arguments[0] === undefined ? undefined : stringValue(node.arguments[0]);
   214	        if (target === undefined) report("dynamic-import-unresolvable", node);
   215	        else if (MARKER.test(target)) report("dynamic-import", node);
   216	      }
   217	      const marked = node.arguments.some(argument => hasMarker(argument));
   218	      if (marked && method !== undefined && dispatch.has(method)) report("command-dispatch", node);
   219	      if (marked && (method === "join" || method === "resolve")) report("path-construction", node);
   220	      if (ts.isElementAccessExpression(callee)) {
   221	        if (!ts.isStringLiteral(callee.argumentExpression)) {
   222	          if (!(pinned && exception?.call === node.getText(tree))) report("computed-dispatch-unresolvable", node);
   223	        } else if (["join", "resolve"].includes(callee.argumentExpression.text) && marked) report("path-construction", node);
   224	      }
   225	    }
   226	    if (ts.isTaggedTemplateExpression(node)) {
   227	      const tag = reference(node.tag);
   228	      if ((tag === "$" || tag === "bun.$") && hasMarker(node.template)) report("command-dispatch", node);
   229	    }
   230	    if ((ts.isBinaryExpression(node) && node.operatorToken.kind === ts.SyntaxKind.PlusToken || ts.isTemplateExpression(node))
   231	      && hasMarker(node)) report("path-construction", node);
   232	    const gated = ts.isIfStatement(node) ? hasMarker(node.thenStatement) || (node.elseStatement !== undefined && hasMarker(node.elseStatement))
   233	      : ts.isConditionalExpression(node) ? hasMarker(node.whenTrue) || hasMarker(node.whenFalse)
   234	      : ts.isSwitchStatement(node) ? hasMarker(node.caseBlock)
   235	      : ts.isBinaryExpression(node) && logical.has(node.operatorToken.kind) && hasMarker(node);
   236	    if (gated) {
   237	      report("control-flow-gate", node);
   238	      if (hasEnvironment(node)) report("environment-gate", node);
   239	    }
   240	    ts.forEachChild(node, visit);
   241	  }
(lines omitted)
   370	  for (const [file, exception] of Object.entries(EXCEPTIONS)) {
   371	    if (exception.call === undefined) continue;
   372	    const source = readFileSync(join(ROOT, file), "utf8"), call = exception.call;
   373	    expect(source.split(call).length).toBe(2);
   374	    expect(analyze(file, source)).toEqual([]);
   375	    detects("exception-drift", source + "\n// changed bytes\n", file);
   376	    for (const mutated of [
   377	      call.replace(/^[^[]+/, "differentReceiver"),
   378	      call.replace(/\[[^\]]+\]/, "[differentKey]"),
   379	      call.replace(/\([^()]*\)$/, '("unexpected")'),
   380	    ]) detects("computed-dispatch-unresolvable", source.replace(call, mutated), file, mutated);
test/phase3a/architecture-phase3a.test.ts
  1501	const START_JSON_BODY =
  1502	  '{"ok":false,"error":"live_runtime_not_certified","hint":"Phase 3A runtime foundation is present; live startup requires Phase 3B certification."}';
  1503
(lines omitted)
  1504	function socketAbsent(path: string): boolean {
(lines omitted)
  1728	function assertCliOutcome(r: ChildOutcome): void {
  1729	  expect(r.error).toBeNull();
  1730	  expect(r.timedOut).toBe(false);
  1731	  expect(r.overflowed).toBe(false);
  1732	  expect(r.code).toBe(78);
  1733	  // Exactly one trailing newline tolerated; bytes otherwise exact.
  1734	  const body = r.stdout.endsWith("\n") ? r.stdout.slice(0, -1) : r.stdout;
  1735	  expect(body).toBe(START_JSON_BODY);
  1736	}
(lines omitted)
  1785	  test("launching every production entry point in bounded isolated processes creates no broker.sock", async () => {
  1786	    // ── CLI path: `start --json` must fail closed with the exact gate body.
  1787	    await runEntryPath({
  1788	      args: ["apps/madbridge/src/cli.ts", "start", "--json"],
  1789	      assertOutcome: assertCliOutcome,
  1790	    });
  1791
(lines omitted)
  1792	    // ── TUI path (default production form, no --fixture): readiness is the
  1793	    // StatusBar's honest disconnected word. DEVIATION FROM PLAN LITERAL
  1794	    // (disclosed): Step 1 names wide-form "NOT CONNECTED"; at this base the
  1795	    // piped renderer emits the medium-format token "NOCONN" (same fact,
  1796	    // same buildStatusLine path), empirically probed at the task base.
  1797	    // The TUI is terminated by the runner (SIGTERM/SIGKILL discipline);
  1798	    // those are expected cleanup outcomes, not unexpected signals.
  1799	    await runEntryPath({
  1800	      args: ["apps/madbridge/src/tui/main.tsx"],
  1801	      readiness: (out) => out.includes("NOCONN"),
  1802	      assertOutcome: (r) => expect(tuiPathFailures(r)).toEqual([]),
  1803	    });
  1804	  }, 15_000);
  1805
(lines omitted)
  1806	  test("no production workspace manifest or bun.lock workspace block declares node-pty or node-addon-api, and tui-chaos is the only exempt workspace", () => {
  1807	    // FOUNDER-ACT-20261002-M14-TASK34 B2 reads PLAN-OPEN-4 as follows: its aim
  1808	    // (spec §9.7, node-pty is not an implementation choice for the PRODUCTION
  1809	    // runtime) stands; node-pty is permitted in packages/tui-chaos, a private
  1810	    // acceptance harness whose pty bridge (src/pty/bridge.mjs) live-imports it,
  1811	    // and in the root trustedDependencies entry that supports it, and nowhere
  1812	    // else. The resolved node-pty@1.1.0 and node-addon-api@7.1.1 entries in
  1813	    // bun.lock stay while tui-chaos needs them. This test enforces that ruling
  1814	    // as a rule, not only as a skipped directory: every production manifest and
  1815	    // every bun.lock workspace block other than the one exempt workspace must
(lines omitted)
  2130	  test("V3: when a child leaves broker.sock and fails its outcome, the socket-absence assertion runs before the outcome assertion and the runtime directory is removed only after it", async () => {
  2131	    const parentDir = mkdtempSync(join(tmpdir(), "task34-c2-"));
  2132	    try {
  2133	      let failure = "";
  2134	      await runEntryPath({
  2135	        // Leaves broker.sock and exits 1, so the CLI outcome (code 78) fails too.
  2136	        args: [
  2137	          "-e",
  2138	          "require('node:fs').writeFileSync(require('node:path').join(process.env.MADV_RUNTIME_DIR, 'broker.sock'), ''); process.exit(1);",
  2139	        ],
  2140	        assertOutcome: assertCliOutcome,
  2141	        parentDir,
  2142	      }).catch((err: unknown) => {
  2143	        failure = String(err);
  2144	      });
  2145	      // The socket inside the runtime directory was seen, so the directory
  2146	      // still existed at that assertion; it is gone now.
  2147	      expect(failure).toContain("broker.sock present at end");
  2148	      expect(readdirSync(parentDir)).toEqual([]);
(lines omitted)
  2528	  test("merge gate item 14: external-control placeholders return their stable typed errors and inspect no runtime state", async () => {
  2529	    for (const { name, line, json } of PLACEHOLDERS) {
  2530	      // The production dispatch, in process: exit 69 and the exact output.
  2531	      expect(await runCli([name], IN_REPO)).toEqual({ exitCode: 69, stdout: "", stderr: `${line}\n` });
  2532	      expect(await runCli([name, "--json"], IN_REPO)).toEqual({ exitCode: 69, stdout: json, stderr: "" });
  2533	      expect(JSON.parse(json).error).toBe("external_control_unavailable");
  2534	      // Structure: the module imports types only and names no host global,
  2535	      // so it has no means to probe a socket, PID, file, ledger or variable.
  2536	      const reach = moduleReach(join(COMMANDS_DIR, `${name}.ts`));
  2537	      expect({ name, ...reach }).toEqual({
  2538	        name,
  2539	        imports: [{ specifier: "./types", typeOnly: true }],
  2540	        dynamic: [],
  2541	        hostGlobals: [],
  2542	      });
  2543	    }
  2544
(lines omitted)
  2545	    // Behavior: with a live broker.sock listening where the Phase 2 commands
  2546	    // looked for one, the shipped entry point still returns each exact
  2547	    // placeholder, and nothing connects to the socket or writes beside it.
  2548	    const runtimeDir = mkdtempSync(join(tmpdir(), "merge-gate-14-"));
  2549	    const server = await listenUnix(join(runtimeDir, "broker.sock"));
  2550	    let connections = 0;
  2551	    server.on("connection", (socket: net.Socket) => {
  2552	      connections += 1;
  2553	      socket.destroy();
  2554	    });
  2555	    try {
  2556	      for (const { name, json } of PLACEHOLDERS) {
  2557	        const r = await runBoundedChild(process.execPath, [CLI_ENTRY, name, "--json"], {
  2558	          ...CHILD_ENV,
  2559	          MADV_RUNTIME_DIR: runtimeDir,
  2560	          MADV_STORAGE_DIR: runtimeDir,
  2561	        });
  2562	        expect({
  2563	          name,
  2564	          error: r.error,
  2565	          timedOut: r.timedOut,
  2566	          overflowed: r.overflowed,
  2567	          code: r.code,
  2568	          stdout: r.stdout,
  2569	          stderr: r.stderr,
  2570	        }).toEqual({ name, error: null, timedOut: false, overflowed: false, code: 69, stdout: `${json}\n`, stderr: "" });
  2571	      }
  2572	      expect({ connections, entries: readdirSync(runtimeDir) }).toEqual({ connections: 0, entries: ["broker.sock"] });
  2573	    } finally {
  2574	      server.close();
  2575	      rmSync(runtimeDir, { recursive: true, force: true });
  2576	    }
  2577	  }, 15_000);
  2578
(lines omitted)
  2579	  test("merge gate item 15: no production or harness path creates broker.sock", async () => {
  2580	    // The dormant socket module, the only code that binds broker.sock, has
  2581	    // no production or harness importer.
  2582	    expect(findModuleSpecifierImporters(REPO_ROOT, "socket")).toEqual(["packages/broker/test/socket.test.ts"]);
  2583
(lines omitted)
  2584	    // Both production entry points, in bounded isolated processes, create no
  2585	    // broker.sock at the legacy path or under MADV_RUNTIME_DIR.
  2586	    await runEntryPath({ args: [CLI_ENTRY, "start", "--json"], assertOutcome: assertCliOutcome });
  2587	    await runEntryPath({
  2588	      args: ["apps/madbridge/src/tui/main.tsx"],
  2589	      readiness: TUI_READY,
  2590	      assertOutcome: (r) => expect(tuiPathFailures(r)).toEqual([]),
  2591	    });
  2592
(lines omitted)
  2593	    // A fixture session through the test-only harness creates none under its
  2594	    // own storage, the legacy root or the worktree, while active or after close.
  2595	    const sockets = (fixtureRoot: string): string[] =>
  2596	      [fixtureRoot, dirname(LEGACY_SOCKET), REPO_ROOT].flatMap((root) => {
  2597	        const result = sweep(root);
  2598	        expect(result.errors, "broker.sock sweep errors under " + root).toEqual([]);
  2599	        return result.matches;
  2600	      });
  2601	    const session = await mergeGateHarness.startFixtureSession();
  2602	    const fixtureRoot = dirname(session.storage.root);
  2603	    let whileActive: string[] = [];
  2604	    try {
  2605	      expect((await session.client.getSnapshot()).phase).toBe("active");
  2606	      whileActive = sockets(fixtureRoot);
  2607	    } finally {
  2608	      await session.close();
  2609	    }
  2610	    expect({ whileActive, afterClose: sockets(fixtureRoot), fixtureRootRemoved: !existsSync(fixtureRoot) }).toEqual({
apps/madbridge/test/cli-gate.test.ts
    19	const HUMAN_LINE =
    20	  "Live runtime not certified. Phase 3A runtime foundation is present; live startup requires Phase 3B certification.";
    21
(lines omitted)
    22	const JSON_LINE =
    23	  '{"ok":false,"error":"live_runtime_not_certified","hint":"Phase 3A runtime foundation is present; live startup requires Phase 3B certification."}';
    24
(lines omitted)
    25	const START_SOURCE = join(import.meta.dir, "..", "src", "commands", "start.ts");
    26
(lines omitted)
    27	async function cli(args: string[], cwd: string = process.cwd()): Promise<CliResult> {
    28	  return runCli(args, { stdin: "", cwd });
    29	}
    30
(lines omitted)
    31	// ─── Tests ───
    32
(lines omitted)
    33	describe("production start gate", () => {
    34	  test("start exits 78 with the exact human line", async () => {
    35	    const result = await cli(["start"]);
    36	    expect(result.exitCode).toBe(78);
    37	    expect(result.stderr).toBe(`${HUMAN_LINE}\n`);
    38	    expect(result.stdout).toBe("");
    39	  });
    40
(lines omitted)
    41	  test("start --json emits the exact object and key order", async () => {
    42	    const result = await cli(["start", "--json"]);
    43	    expect(result.exitCode).toBe(78);
    44	    expect(result.stdout).toBe(JSON_LINE);
    45	    expect(result.stderr).toBe("");
    46	    expect(Object.keys(JSON.parse(result.stdout))).toEqual(["ok", "error", "hint"]);
    47	  });
    48
(lines omitted)
    49	  test("start ignores every flag and argument", async () => {
    50	    const textBaseline = await cli(["start"]);
    51	    const jsonBaseline = await cli(["start", "--json"]);
    52
(lines omitted)
    53	    // Text mode: every flag, alternate argument path, and positional argument
    54	    // produces byte-identical output.
    55	    for (const args of [
    56	      ["start", "--envelope", "x"],
    57	      ["start", "--force"],
    58	      ["start", "--dev"],
    59	      ["start", "--live"],
    60	      ["start", "some-positional-argument"],
    61	    ]) {
    62	      expect(await cli(args)).toEqual(textBaseline);
    63	    }
    64
(lines omitted)
    65	    // JSON mode is likewise unaffected by any accompanying argument.
    66	    expect(await cli(["start", "--json", "--envelope", "x"])).toEqual(jsonBaseline);
    67	  });
    68
(lines omitted)
    69	  test("start performs no filesystem read", async () => {
    70	    const tempDir = mkdtempSync(join(tmpdir(), "madv-gate-"));
    71	    const blockedDir = join(tempDir, "blocked");
    72	    mkdirSync(blockedDir);
    73	    try {
    74	      const before = readdirSync(tempDir).sort();
    75	      // Mode 0000 makes the parent unsearchable: any probe of the envelope
    76	      // path below would raise EACCES rather than return the gate output.
    77	      chmodSync(blockedDir, 0o000);
    78	      const result = await runCli(
    79	        ["start", "--envelope", join(blockedDir, "envelope.json")],
    80	        { stdin: "", cwd: tempDir },
    81	      );
    82	      expect(result.exitCode).toBe(78);
    83	      expect(result.stderr).toBe(`${HUMAN_LINE}\n`);
    84	      chmodSync(blockedDir, 0o700);
    85	      // The working directory is untouched: nothing read, nothing written.
    86	      expect(readdirSync(tempDir).sort()).toEqual(before);
    87	    } finally {
    88	      chmodSync(blockedDir, 0o700);
    89	      rmSync(tempDir, { recursive: true, force: true });
    90	    }
    91	  });
    92
(lines omitted)
    93	  test("start.ts imports no runtime module", () => {
    94	    const source = readFileSync(START_SOURCE, "utf8");
    95	    expect(source).not.toMatch(/@madventures\/(broker|ledger|storage|supervisor|pty-host)/);
    96	    expect(source).not.toMatch(/import\s*\(/);
    97	  });
    98	});
    99
(lines omitted)
   100	describe("help truth surface", () => {
   101	  test("help does not claim start launches a session", async () => {
   102	    const result = await cli(["--help"]);
   103	    expect(result.exitCode).toBe(0);
   104	    expect(result.stdout).not.toMatch(/launch a governed session/i);
   105	  });
   106
(lines omitted)
   107	  test("help names the four reserved external-control commands", async () => {
   108	    const result = await cli(["--help"]);
   109	    for (const line of [
   110	      "status            Reserved external-control name — no external control plane",
   111	      "pause             Reserved external-control name — no external control plane",
   112	      "resume            Reserved external-control name — no external control plane",
   113	      "close             Reserved external-control name — no external control plane",
   114	    ]) {
   115	      expect(result.stdout).toContain(line);
   116	    }
   117	  });
   118
(lines omitted)
   119	  test("help mentions no socket, broker daemon, or runtime directory", async () => {
   120	    const result = await cli(["--help"]);
   121	    expect(result.stdout).not.toMatch(/socket|daemon|\.madv-runtime|broker\.sock/i);
   122	  });
   123	});
apps/madbridge/test/cli.test.ts
   154	describe("start command — Phase 3A gate", () => {
   155	  test("start exits 78 whether or not an envelope is supplied", async () => {
   156	    const bare = await cli(["start"]);
   157	    const withEnvelope = await cli(["start", "--envelope", "/nonexistent/envelope.json"]);
   158	    expect(bare.exitCode).toBe(78);
   159	    expect(withEnvelope.exitCode).toBe(78);
   160	    expect(withEnvelope.stderr).toBe(bare.stderr);
   161	  });
   162
(lines omitted)
   163	  test("start with --json reports live_runtime_not_certified", async () => {
   164	    const { result, json } = await cliJson(["start"]);
   165	    expect(result.exitCode).toBe(78);
   166	    expect(json).not.toBeNull();
   167	    expect(json.error).toBe("live_runtime_not_certified");
   168	  });
   169
(lines omitted)
   170	  test("start creates no runtime directory", async () => {
   171	    const tempDir = mkdtempSync(join(tmpdir(), "madv-start-"));
   172	    try {
   173	      const result = await runCli(
   174	        ["start", "--envelope", "/nonexistent/envelope.json"],
   175	        { stdin: "", cwd: tempDir },
   176	      );
   177	      expect(result.exitCode).toBe(78);
   178	      expect(existsSync(join(tempDir, ".madv-runtime"))).toBe(false);
   179	    } finally {
   180	      rmSync(tempDir, { recursive: true, force: true });
   181	    }
   182	  });
   183	});
(lines omitted)
   341	  test("start (text) emits exactly one trailing newline on stderr", async () => {
   342	    const { exitCode, stdout, stderr } = await runEntrypoint(["start"]);
   343	    expect(exitCode).toBe(78);
   344	    expect(stdout).toBe("");
   345	    assertSingleTrailingNewline(stderr, "stderr");
   346	  });
   347
(lines omitted)
   348	  test("start --json emits exactly one trailing newline on stdout", async () => {
   349	    const { exitCode, stdout, stderr } = await runEntrypoint(["start", "--json"]);
   350	    expect(exitCode).toBe(78);
   351	    expect(stderr).toBe("");
   352	    assertSingleTrailingNewline(stdout, "stdout");
   353	    expect(() => JSON.parse(stdout)).not.toThrow();
   354	  });
   355
(lines omitted)
   356	  test("status (text) emits exactly one trailing newline on stderr", async () => {
   357	    const { exitCode, stdout, stderr } = await runEntrypoint(["status"]);
   358	    expect(exitCode).toBe(69);
   359	    expect(stdout).toBe("");
   360	    assertSingleTrailingNewline(stderr, "stderr");
test/phase3b/m4-finding-helpers.ts
     1	import { existsSync, readFileSync, renameSync, statSync, writeFileSync } from "node:fs";
     2	import { dirname, join, resolve } from "node:path";
     3	import { fileURLToPath } from "node:url";
     4	import ts from "typescript";
     5	import { spyOn } from "bun:test";
     6	import * as supervisor from "../../packages/broker/src/pty-host-supervisor";
     7	import { encodedLine } from "./dispatch-observation";
     8	import { openTransport } from "./transport";
     9
(lines omitted)
    10	export function reachableFromCli() {
    11	  const root = fileURLToPath(new URL("../../", import.meta.url));
    12	  const aliases: Record<string, string[]> = JSON.parse(readFileSync(join(root, "tsconfig.json"), "utf8")).compilerOptions.paths;
    13	  const pending = [join(root, "apps/madbridge/src/cli.ts")];
    14	  const visited = new Set<string>();
    15	  while (pending.length) {
    16	    const path = pending.pop()!;
    17	    if (visited.has(path)) continue;
    18	    visited.add(path);
    19	    const code = readFileSync(path, "utf8");
    20	    for (const entry of ts.preProcessFile(code, true, true).importedFiles) {
    21	      const spec = entry.fileName;
    22	      const relative = spec.startsWith(".");
    23	      const candidates = relative ? [resolve(dirname(path), spec)] : (aliases[spec] ?? []).map(p => resolve(root, p));
    24	      for (const candidate of candidates) {
    25	        if (!candidate.startsWith(root)) throw new Error("Import points outside checkout");
    26	        const paths = [candidate, candidate + ".ts", candidate + ".tsx", join(candidate, "index.ts"), join(candidate, "index.tsx")];
    27	        const found = paths.find(file => existsSync(file) && statSync(file).isFile());
    28	        if (found) pending.push(found);
    29	      }
    30	    }
    31	  }
    32	  return [...visited].map(file => file.slice(root.length));
    33	}
    34
(lines omitted)
    35	export async function observeSerializedCommands() {
    36	  const t = await openTransport("claude-code");
    37	  let restore = () => {};
    38	  try {
    39	    const host = t.build.state.hosts.find(item => item.executionId === t.writer.execution_id)!.handle;
    40	    const wire = host.send;
    41	    const writes: string[] = [];
    42	    const order: string[] = [];
    43	    const acknowledged = supervisor.sendAcknowledgedCommand;
    44	    let answers = 0;
    45	    // The host pump settles the bridge before it wakes fact subscribers.
    46	    // Record that settlement in the actual bridge; count wire facts separately.
    47	    const probe = spyOn(supervisor, "sendAcknowledgedCommand").mockImplementation(async (...args) => {
    48	      const accepted = await acknowledged(...args);
    49	      if (accepted && args[0] === host && args[2] === "input") order.push("answer " + ++answers);
    50	      return accepted;
    51	    });
    52	    restore = () => { probe.mockRestore(); host.send = wire; };
    53	    const firstSeen = Promise.withResolvers<void>();
    54	    let held: Parameters<typeof wire>[0] | undefined;
    55	    host.send = frame => {
    56	      if (frame.kind === "input") {
    57	        const label = JSON.parse(new TextDecoder().decode(frame.bytes)).message.content as string;
    58	        writes.push(label);
    59	        order.push("write " + label);
    60	        if (label === "first") { held = frame; firstSeen.resolve(); return; }
    61	      }
    62	      wire(frame);
    63	    };
    64	    const subscribed = Promise.withResolvers<void>();
    65	    const firstAck = Promise.withResolvers<void>();
    66	    let seenAcks = 0;
    67	    const observer = (async () => {
    68	      let live = false;
    69	      for await (const fact of host.facts()) {
    70	        if (fact.kind === "output" && new TextDecoder().decode(fact.bytes).includes(" \t \t")) {
    71	          live = true;
    72	          subscribed.resolve();
    73	        }
    74	        if (live && fact.kind === "ack" && fact.ofKind === "input") {
    75	          seenAcks++;
    76	          if (seenAcks === 1) firstAck.resolve();
    77	          if (seenAcks === 2) break;
    78	        }
    79	      }
    80	    })();
    81	    const marker = join(t.root, "claude-code-output-1");
    82	    writeFileSync(marker + ".tmp", " \t \t");
    83	    renameSync(marker + ".tmp", marker);
    84	    await subscribed.promise;
    85	    const snapshot = await t.client.getSnapshot();
    86	    const submit = (word: string) => t.client.request({ kind: "pty_input", commandId: crypto.randomUUID(),
    87	      sessionId: snapshot.sessionId, executionId: t.writer.execution_id, fencingToken: snapshot.fencingToken!,
    88	      bytes: encodedLine("claude-code", word) });
    89	    const first = submit("first");
    90	    await firstSeen.promise;
    91	    const second = submit("second");
    92	    const beforeRelease = [...writes];
    93	    if (!held) throw new Error("Expected first write");
    94	    wire(held);
    95	    const results = await Promise.all([first, second]);
test/phase3b/m4-runtime.ts
    32	    const result = await composeLiveSession({ ...f.start, envelope: f.envelope, present() { presented = true; } });
test/phase3b/child-end.ts
    91	      const built = await composeLiveSession({ ...f.start, present: client => observeActive(client) });
test/phase3b/scenarios.ts
    58	      outcome = await composeLiveSession({ envelope: f.envelope, preflight: { ...f.input, signal: controller.signal },
(lines omitted)
   124	    const starting = composeLiveSession({
   125	      envelope: f.envelope, preflight: { ...f.input, signal: controller.signal },
   126	      workingDirectory: f.work, configFolder: f.config, managedFolder: f.managed,
   127	      present() { presented = true; },
   128	    });
   129	    // Composition installs its once listener synchronously before preflight.
   130	    const installed = process.listeners(signal);
   131	    let countAtRaise = 0, soleCompositionListener = false, emitted = false;
test/phase3b/m4-barrier.ts
    11	    const result = await composeLiveSession({ ...fixture.start, present() { presented = true; } });
test/phase3b/m4-admission.ts
    41	    const outcome = await composeLiveSession({ ...f.start, preflight,
    42	      envelope: { ...body, envelope_hash: sha256CanonicalSync(body) }, present() { presented = true; } });
    43	    if (outcome.exitCode === 0) await outcome.close();
scripts/phase3b/h3-evidence.ts
    23	    const session = await composeLiveSession({ ...fixture.start, async present(client) {
scripts/phase3b/recorded-frames.tsx
    17	    const outcome = await composeLiveSession({ ...f.start, async present(presented) {
test/phase3b/h3-composition-child.ts
    41	        const result = await composeLiveSession(start);
test/phase3a/runtime-harness.ts
   318	  // A private disposable home child also satisfies the shared-/tmp exclusion on Linux.
   319	  const root = mkdtempSync(join(realpathSync(user.homedir), ".madbridge-task48-"));
test/phase3b/m4-export.ts
    16	    const child = Bun.spawn([process.execPath, "--no-env-file", path, state.ledgerPath!, join(runtime.root, "artifacts"), exported],
    17	      { cwd: join(runtime.root, "work"), env: { HOME: runtime.root, PATH: join(runtime.root, "bin"),
    18	        TERM: "xterm-256color", TMPDIR: join(runtime.root, "temp"), MADV_STORAGE_DIR: join(runtime.root, "storage"),
    19	        MINIMAX_API_KEY: canary }, stdout: "ignore", stderr: "ignore" });
test/phase3b/separation.test.ts
     8	const apps = join(import.meta.dir, "../../apps");
     9	const seams = new Set(["runTransactionalBuildWithDependencies", "runPurePreflightWithDependencies"]);
    10	const internalModule = /(?:^|\/)supervisor\/src\/(?:build|preflight)(?:\.[cm]?[jt]s)?$/;
    11
(lines omitted)
    12	function* appSources(directory: string): Generator<string> {
    13	  for (const entry of readdirSync(directory, { withFileTypes: true })) {
    14	    const path = join(directory, entry.name);
    15	    if (entry.isDirectory() && entry.name !== "node_modules") yield* appSources(path);
    16	    if (entry.isFile() && /\.[cm]?[jt]sx?$/.test(entry.name)) yield path;
    17	  }
(lines omitted)
    39	test("application code imports neither internal supervisor seam", () => {
    40	  const imports: string[] = [];
    41	  for (const path of appSources(apps)) {
    42	    const text = readFileSync(path, "utf8");
    43	    if (!text.includes("WithDependencies") && !text.includes("supervisor/src/")) continue;
    44	    if (usesSeam(ts.createSourceFile(path, text, ts.ScriptTarget.Latest))) imports.push(path);
    45	  }
    46	  expect(imports).toEqual([]);
    47	});
apps/madbridge/test/tui-writers-stage.test.tsx
   968	describe("12. No new timer, animation, or timeline imports exist under src/tui/", () => {
   969	  function listSourceFiles(dir: string): string[] {
   970	    if (!existsSync(dir)) return [];
   971	    const results: string[] = [];
   972	    for (const entry of readdirSync(dir, { withFileTypes: true })) {
   973	      const fullPath = join(dir, entry.name);
   974	      if (entry.isDirectory()) {
   975	        results.push(...listSourceFiles(fullPath));
   976	      } else if (entry.name.endsWith(".ts") || entry.name.endsWith(".tsx")) {
   977	        results.push(fullPath);
   978	      }
   979	    }
   980	    return results;
   981	  }
   982
(lines omitted)
   983	  test("no setTimeout/setInterval/requestAnimationFrame/spinner imports", () => {
   984	    const tuiDir = join(process.cwd(), "apps/madbridge/src/tui");
   985	    const files = listSourceFiles(tuiDir);
   986	    expect(files.length).toBeGreaterThan(0);
   987
(lines omitted)
   988	    const forbidden = [
   989	      /\bsetTimeout\b/,
   990	      /\bsetInterval\b/,
   991	      /\brequestAnimationFrame\b/,
   992	      /\bclearTimeout\b/,
   993	      /\bclearInterval\b/,
   994	      // Animation/spinner libraries
   995	      /from\s+["'].*spinner/i,
   996	      /from\s+["'].*animate/i,
   997	      /from\s+["'].*marquee/i,
   998	    ];
   999
(lines omitted)
  1000	    for (const file of files) {
  1001	      const source = readFileSync(file, "utf8");
  1002	      for (const pattern of forbidden) {
  1003	        if (pattern.test(source)) {
  1004	          // tslint:disable-next-line: no-console
  1005	          throw new Error(`Forbidden pattern ${String(pattern)} found in ${file}`);
  1006	        }
  1007	      }
  1008	    }
  1009	  });
  1010	});
apps/madbridge/test/tui-governance-surfaces.test.tsx
   974	  test("43. No timer, animation, spinner, or timeline mechanism is introduced", () => {
   975	    // Re-use the Phase 1 static-source scan. This test fails if any forbidden
   976	    // timer/animation mechanism is added under src/tui/.
   977	    const { existsSync, readFileSync, readdirSync } = require("node:fs");
   978	    const { join } = require("node:path");
   979	    function listSourceFiles(dir: string): string[] {
   980	      if (!existsSync(dir)) return [];
   981	      const results: string[] = [];
   982	      for (const entry of readdirSync(dir, { withFileTypes: true })) {
   983	        const fullPath = join(dir, entry.name);
   984	        if (entry.isDirectory()) {
   985	          results.push(...listSourceFiles(fullPath));
   986	        } else if (entry.name.endsWith(".ts") || entry.name.endsWith(".tsx")) {
   987	          results.push(fullPath);
   988	        }
   989	      }
   990	      return results;
   991	    }
   992	    const tuiDir = join(process.cwd(), "apps/madbridge/src/tui");
   993	    const files = listSourceFiles(tuiDir);
   994	    expect(files.length).toBeGreaterThan(0);
   995	    const forbidden = [
   996	      /\bsetTimeout\b/,
   997	      /\bsetInterval\b/,
   998	      /\brequestAnimationFrame\b/,
   999	      /\bclearTimeout\b/,
  1000	      /\bclearInterval\b/,
  1001	      /from\s+["'].*spinner/i,
  1002	      /from\s+["'].*animate/i,
  1003	      /from\s+["'].*marquee/i,
  1004	    ];
  1005	    for (const file of files) {
  1006	      const source = readFileSync(file, "utf8");
  1007	      for (const pattern of forbidden) {
  1008	        if (pattern.test(source)) {
  1009	          throw new Error(`Forbidden pattern ${String(pattern)} found in ${file}`);
  1010	        }
  1011	      }
  1012	    }
  1013	  });
(lines omitted)
   321	    const facts = (async () => {
   322	      for await (const fact of host.handle.facts()) {
   323	        if (fact.kind === "launched") {
   324	          pgid = fact.pgid;
   325	          localChildren.add(fact.childPid);
   326	          childPids.add(fact.childPid);
   327	          if (bypassed) host.handle.killPgid();
   328	        }
   329	      }
   330	    })().catch(error => { errors.push(error); }).finally(() => { settled = true; });
   331	    const started = performance.now();
   332	    let delegated = false;
   333	    await attempt(async () => {
   334	      delegated = (await escalateWedgedHost(host.handle, pgid, host.hostPid)).state === "S1";
   335	      bypassed = !delegated;
   336	      if (bypassed) host.handle.killPgid();
   337	    });
   338	    const lifeline = state.lifelines.find(line => line.executionId === host.executionId);
   339	    await attempt(() => {
   340	      if (lifeline !== undefined) {
   341	        lifeline.close(); closedLifelines.add(lifeline); descriptorsClosed += 1;
   342	      } else host.handle.closeStdin();
   343	    });
(lines omitted)
   562	export async function terminateLiveGovernedProcesses(
   563	  hosts: readonly BuildHostResource[],
   564	  children: readonly BuildChildResource[],
   565	): Promise<void> {
   566	  const deadline = performance.now() + HOST_DEADLINES_MS.outerBound;
   567	  const incomplete = new Error("live host containment incomplete");
   568	  const results = await Promise.allSettled(hosts.map(async host => {
   569	    const errors: unknown[] = [];
   570	    const attempt = (action: () => void): void => {
   571	      try { action(); } catch (error) { errors.push(error); }
   572	    };
   573	    const killGroup = () => attempt(() => host.handle.killPgid());
   574	    const child = children.find(resource => resource.executionId === host.executionId);
   575	    const pids = new Set([host.hostPid]);
   576	    const groups = new Set<number>();
   577	    if (child?.childPid != null) pids.add(child.childPid);
   578	    if (child?.pgid != null) groups.add(child.pgid);
   579
(lines omitted)
   580	    let ended = false;
   581	    let bypassed = false;
   582	    const drain = async () => {
   583	      for await (const fact of host.handle.facts()) {
   584	        if (fact.kind !== "launched") continue;
   585	        pids.add(fact.childPid);
   586	        groups.add(fact.pgid);
   587	        if (bypassed) killGroup();
   588	      }
   589	    };
   590	    // A failed pump is terminal too. Neither stream outcome proves PID absence.
   591	    void drain().then(() => { ended = true; }, () => { ended = true; });
   592	    const pgid = child?.pgid ?? 0;
   593	    let delegated = false;
   594	    try {
   595	      const outcome = await escalateWedgedHost(host.handle, pgid, host.hostPid);
   596	      delegated = outcome.state === "S1";
   597	    } catch (error) {
   598	      errors.push(error);
   599	    }
   600	    bypassed = !delegated;
   601	    attempt(() => host.handle.closeStdin());
   602	    if (bypassed) killGroup();
   603
(lines omitted)
   604	    while (performance.now() < deadline) {
   605	      if (ended && [...pids].every(pid => !(pid > 0 && rollbackProcessAlive(pid)))
   606	        && [...groups].every(group => !(group > 1 && rollbackProcessAlive(-group)))) {
   607	        if (errors.length > 0) throw new AggregateError(errors, "live host containment failed");
   608	        return;
   609	      }
   610	      await Bun.sleep(Math.min(10, Math.max(1, deadline - performance.now())));
   611	    }
   612	    // A delegated ladder that exhausted its completion bound permits bypass.
   613	    bypassed = true;
   614	    if (delegated) {
   615	      try { await escalateWedgedHost(host.handle, pgid, host.hostPid); }
   616	      catch (error) { errors.push(error); }
   617	    }
   618	    killGroup();
   619	    throw incomplete;
   620	  }));
   621	  const failures = results.flatMap(result => result.status === "rejected" ? [result.reason] : []);
   622	  if (failures.length === 0) return;
   623	  if (failures.every(error => error === incomplete)) throw incomplete;
   624	  if (failures.length === 1) throw failures[0];
   625	  throw new AggregateError(failures, "live host containment failed");
   626	}
   627
(lines omitted)
   628	export function runLiveTransactionalBuild(input: LiveBuildInput): Promise<BuildResult> {
(lines omitted)
  1728	function assertCliOutcome(r: ChildOutcome): void {
  1729	  expect(r.error).toBeNull();
  1730	  expect(r.timedOut).toBe(false);
  1731	  expect(r.overflowed).toBe(false);
  1732	  expect(r.code).toBe(78);
  1733	  // Exactly one trailing newline tolerated; bytes otherwise exact.
  1734	  const body = r.stdout.endsWith("\n") ? r.stdout.slice(0, -1) : r.stdout;
  1735	  expect(body).toBe(START_JSON_BODY);
  1736	}
(lines omitted)
  1785	  test("launching every production entry point in bounded isolated processes creates no broker.sock", async () => {
  1786	    // ── CLI path: `start --json` must fail closed with the exact gate body.
  1787	    await runEntryPath({
  1788	      args: ["apps/madbridge/src/cli.ts", "start", "--json"],
  1789	      assertOutcome: assertCliOutcome,
  1790	    });
  1791
(lines omitted)
  1792	    // ── TUI path (default production form, no --fixture): readiness is the
  1793	    // StatusBar's honest disconnected word. DEVIATION FROM PLAN LITERAL
  1794	    // (disclosed): Step 1 names wide-form "NOT CONNECTED"; at this base the
  1795	    // piped renderer emits the medium-format token "NOCONN" (same fact,
  1796	    // same buildStatusLine path), empirically probed at the task base.
  1797	    // The TUI is terminated by the runner (SIGTERM/SIGKILL discipline);
  1798	    // those are expected cleanup outcomes, not unexpected signals.
  1799	    await runEntryPath({
  1800	      args: ["apps/madbridge/src/tui/main.tsx"],
  1801	      readiness: (out) => out.includes("NOCONN"),
  1802	      assertOutcome: (r) => expect(tuiPathFailures(r)).toEqual([]),
  1803	    });
  1804	  }, 15_000);
(lines omitted)
  2130	  test("V3: when a child leaves broker.sock and fails its outcome, the socket-absence assertion runs before the outcome assertion and the runtime directory is removed only after it", async () => {
  2131	    const parentDir = mkdtempSync(join(tmpdir(), "task34-c2-"));
  2132	    try {
  2133	      let failure = "";
  2134	      await runEntryPath({
  2135	        // Leaves broker.sock and exits 1, so the CLI outcome (code 78) fails too.
  2136	        args: [
  2137	          "-e",
  2138	          "require('node:fs').writeFileSync(require('node:path').join(process.env.MADV_RUNTIME_DIR, 'broker.sock'), ''); process.exit(1);",
  2139	        ],
  2140	        assertOutcome: assertCliOutcome,
  2141	        parentDir,
  2142	      }).catch((err: unknown) => {
  2143	        failure = String(err);
  2144	      });
  2145	      // The socket inside the runtime directory was seen, so the directory
  2146	      // still existed at that assertion; it is gone now.
  2147	      expect(failure).toContain("broker.sock present at end");
  2148	      expect(readdirSync(parentDir)).toEqual([]);
  2149	    } finally {
  2150	      rmSync(parentDir, { recursive: true, force: true });
  2151	    }
(lines omitted)
  2214	  const START_HUMAN_LINE =
  2215	    "Live runtime not certified. Phase 3A runtime foundation is present; live startup requires Phase 3B certification.";
  2216	  const SHARED_PLACEHOLDER_LINE = "External control unavailable. Use the certified TUI governance controls.";
  2217	  const CLOSE_PLACEHOLDER_LINE =
  2218	    "External control unavailable. Use the certified TUI governance controls. If the TUI is unresponsive during an incident, terminate the foreground supervisor process; supervisor exit terminates all governed children fail-closed.";
  2219	  const SHARED_PLACEHOLDER_JSON =
(lines omitted)
  2248	  function moduleReach(file: string): ModuleReach {
  2249	    const sourceFile = ts.createSourceFile(
  2250	      file,
  2251	      readFileSync(file, "utf8"),
  2252	      ts.ScriptTarget.Latest,
  2253	      /* setParentNodes */ true,
  2254	      scriptKindFor(file),
  2255	    );
  2256	    const reach: ModuleReach = { imports: [], dynamic: [], hostGlobals: [] };
  2257	    const isModuleBuiltin = (specifier: string) => specifier === "node:module" || specifier === "module";
  2258	    const grantsLoader = (element: ts.ImportSpecifier | ts.ExportSpecifier) =>
  2259	      !element.isTypeOnly && ["createRequire", "default", "Module"].includes((element.propertyName ?? element.name).text);
  2260	    const visit = (node: ts.Node): void => {
  2261	      if (ts.isImportDeclaration(node) && ts.isStringLiteral(node.moduleSpecifier)) {
  2262	        const clause = node.importClause;
  2263	        const named = clause?.namedBindings;
  2264	        const typeOnly =
  2265	          clause !== undefined &&
  2266	          (clause.isTypeOnly ||
  2267	            (clause.name === undefined &&
  2268	              named !== undefined &&
  2269	              ts.isNamedImports(named) &&
  2270	              named.elements.length > 0 &&
  2271	              named.elements.every((element) => element.isTypeOnly)));
  2272	        const specifier = node.moduleSpecifier.text;
  2273	        reach.imports.push({ specifier, typeOnly });
  2274	        // The factory can be aliased or passed on. Track the runtime binding at its source.
  2275	        if (isModuleBuiltin(specifier) && !typeOnly && clause &&
  2276	            (clause.name || (named && (ts.isNamespaceImport(named) || named.elements.some(grantsLoader))))) {
  2277	          reach.dynamic.push(node.getText(sourceFile));
  2278	        }
  2279	      } else if (ts.isExportDeclaration(node) && node.moduleSpecifier && ts.isStringLiteral(node.moduleSpecifier)) {
  2280	        const specifier = node.moduleSpecifier.text;
  2281	        reach.imports.push({ specifier, typeOnly: node.isTypeOnly });
  2282	        const bindings = node.exportClause;
  2283	        if (isModuleBuiltin(specifier) && !node.isTypeOnly &&
  2284	            (!bindings || ts.isNamespaceExport(bindings) || bindings.elements.some(grantsLoader))) {
  2285	          reach.dynamic.push(node.getText(sourceFile));
  2286	        }
  2287	      } else if (
  2288	        ts.isImportEqualsDeclaration(node) ||
  2289	        (ts.isCallExpression(node) &&
  2290	          (node.expression.kind === ts.SyntaxKind.ImportKeyword ||
  2291	            (ts.isIdentifier(node.expression) && node.expression.text === "require")))
  2292	      ) {
  2293	        reach.dynamic.push(node.getText(sourceFile));
  2294	      } else if (
  2295	        ts.isIdentifier(node) &&
  2296	        HOST_GLOBALS.has(node.text) &&
  2297	        !(ts.isPropertyAccessExpression(node.parent) && node.parent.name === node)
  2298	      ) {
  2299	        reach.hostGlobals.push(node.text);
  2300	      }
  2301	      node.forEachChild(visit);
  2302	    };
  2303	    visit(sourceFile);
  2304	    return reach;
  2305	  }
  2306
(lines omitted)
  2307	  /** Walk every run-time repository import; list external modules without following them. */
  2308	  function runtimeModuleSet(entry: string) {
  2309	    const config = ts.readConfigFile(join(REPO_ROOT, "tsconfig.json"), ts.sys.readFile);
  2310	    if (config.error) throw new Error(ts.flattenDiagnosticMessageText(config.error.messageText, "\n"));
  2311	    const converted = ts.parseJsonConfigFileContent(config.config, ts.sys, REPO_ROOT);
  2312	    if (converted.errors.length) throw new Error("CLI walk: invalid compiler options");
  2313	    const workspaceNames = ["packages", "apps"].flatMap((dir) =>
  2314	      readdirSync(join(REPO_ROOT, dir)).flatMap((name) => {
  2315	        const manifest = join(REPO_ROOT, dir, name, "package.json");
  2316	        return existsSync(manifest) ? [JSON.parse(readFileSync(manifest, "utf8")).name as string] : [];
  2317	      }),
  2318	    );
  2319	    const reached = new Map<string, ModuleReach>();
  2320	    const external = new Set<string>(), unresolved: string[] = [];
  2321	    const pending = [entry];
  2322	    while (pending.length > 0) {
  2323	      const file = pending.pop()!;
  2324	      if (reached.has(file)) continue;
  2325	      const reach = moduleReach(file);
  2326	      reached.set(file, reach);
  2327	      for (const { specifier, typeOnly } of reach.imports) {
  2328	        if (typeOnly) continue;
  2329	        const repositorySpecifier = specifier.startsWith(".") || specifier.startsWith("/") ||
  2330	          workspaceNames.some((name) => specifier === name || specifier.startsWith(name + "/"));
  2331	        if (!repositorySpecifier) {
  2332	          external.add(specifier);
  2333	          continue;
  2334	        }
  2335	        const target = ts.resolveModuleName(specifier, file, converted.options, ts.sys).resolvedModule?.resolvedFileName;
  2336	        const path = target === undefined ? null : toPortablePath(relative(REPO_ROOT, target));
  2337	        if (path === null || path.startsWith("../") || path.startsWith("node_modules/") || path.includes("/node_modules/")) {
  2338	          unresolved.push(toPortablePath(relative(REPO_ROOT, file)) + ": " + specifier);
  2339	        } else {
  2340	          pending.push(target!);
  2341	        }
  2342	      }
  2343	    }
  2344	    return {
  2345	      files: [...reached.keys()].map((file) => toPortablePath(relative(REPO_ROOT, file))).sort(),
  2346	      external: [...external].sort(),
  2347	      unresolved,
  2348	      dynamic: [...reached.values()].flatMap((reach) => reach.dynamic),
  2349	      harness: [...reached].flatMap(([file, reach]) =>
  2350	        [toPortablePath(relative(REPO_ROOT, file)), ...reach.imports.map((edge) => edge.specifier)]
  2351	          .filter((value) => HARNESS_MARKER.test(value))),
  2352	    };
(lines omitted)
  2389	  test("merge gate item 12: production start still returns live_runtime_not_certified", async () => {
  2390	    // The production dispatch, in process.
  2391	    expect(await runCli(["start"], IN_REPO)).toEqual({ exitCode: 78, stdout: "", stderr: `${START_HUMAN_LINE}\n` });
  2392	    const json = await runCli(["start", "--json"], IN_REPO);
  2393	    expect(json).toEqual({ exitCode: 78, stdout: START_JSON_BODY, stderr: "" });
  2394	    expect(JSON.parse(json.stdout)).toEqual({
  2395	      ok: false,
  2396	      error: "live_runtime_not_certified",
  2397	      hint: "Phase 3A runtime foundation is present; live startup requires Phase 3B certification.",
  2398	    });
  2399
(lines omitted)
  2400	    // The shipped entry point, in bounded isolated processes.
  2401	    const jsonChild = await runBoundedChild(process.execPath, [CLI_ENTRY, "start", "--json"], CHILD_ENV);
  2402	    assertCliOutcome(jsonChild);
  2403	    expect(jsonChild.stderr).toBe("");
  2404	    const humanChild = await runBoundedChild(process.execPath, [CLI_ENTRY, "start"], CHILD_ENV);
  2405	    expect({
  2406	      error: humanChild.error,
  2407	      timedOut: humanChild.timedOut,
  2408	      code: humanChild.code,
  2409	      stdout: humanChild.stdout,
  2410	      stderr: humanChild.stderr,
  2411	    }).toEqual({ error: null, timedOut: false, code: 78, stdout: "", stderr: `${START_HUMAN_LINE}\n` });
  2412	  }, 15_000);
  2413
(lines omitted)
  2414	  test("merge gate item 13: production start is structurally unable to reach the runtime or harness", async () => {
  2415	    // The CLI routes `start` to startCommand and to nothing else.
  2416	    const cliSource = ts.createSourceFile(
  2417	      CLI_ENTRY,
  2418	      readFileSync(join(REPO_ROOT, CLI_ENTRY), "utf8"),
  2419	      ts.ScriptTarget.Latest,
  2420	      /* setParentNodes */ true,
  2421	      ts.ScriptKind.TS,
  2422	    );
  2423	    const startCases: string[][] = [];
  2424	    const findStartCases = (node: ts.Node): void => {
  2425	      if (ts.isCaseClause(node) && ts.isStringLiteral(node.expression) && node.expression.text === "start") {
  2426	        const callees: string[] = [];
  2427	        const collect = (inner: ts.Node): void => {
  2428	          if (ts.isCallExpression(inner)) callees.push(inner.expression.getText(cliSource));
  2429	          inner.forEachChild(collect);
  2430	        };
  2431	        node.statements.forEach(collect);
  2432	        startCases.push(callees);
  2433	      }
  2434	      node.forEachChild(findStartCases);
  2435	    };
  2436	    findStartCases(cliSource);
  2437	    expect(startCases).toEqual([["startCommand"]]);
  2438	    expect(moduleReach(join(REPO_ROOT, CLI_ENTRY)).imports).toContainEqual({
  2439	      specifier: "./commands/start",
  2440	      typeOnly: false,
  2441	    });
  2442
(lines omitted)
  2443	    // Everything start.ts can reach, following every import and re-export:
  2444	    // two files, no package, no dynamic load, no host global, and nothing
  2445	    // loaded at run time.
  2446	    const reached = new Map<string, ModuleReach>();
  2447	    const unresolved: string[] = [];
  2448	    const pending = [join(COMMANDS_DIR, "start.ts")];
  2449	    while (pending.length > 0) {
  2450	      const file = pending.pop()!;
  2451	      if (reached.has(file)) continue;
  2452	      const reach = moduleReach(file);
  2453	      reached.set(file, reach);
  2454	      for (const { specifier } of reach.imports) {
  2455	        const target = resolveRelativeSpecifier(file, specifier);
  2456	        if (target === null) unresolved.push(specifier);
  2457	        else pending.push(target);
  2458	      }
  2459	    }
  2460	    const reaches = [...reached.values()];
  2461	    expect({
  2462	      files: [...reached.keys()].map((file) => toPortablePath(relative(REPO_ROOT, file))).sort(),
  2463	      packageOrUnresolved: unresolved,
  2464	      loadedAtRunTime: reaches.flatMap((r) => r.imports.filter((i) => !i.typeOnly).map((i) => i.specifier)),
  2465	      runtimeOrHarness: reaches
  2466	        .flatMap((r) => r.imports.map((i) => i.specifier))
  2467	        .filter((specifier) => RUNTIME_MODULE.test(specifier) || HARNESS_MARKER.test(specifier)),
  2468	      dynamicLoads: reaches.flatMap((r) => r.dynamic),
  2469	      hostGlobals: reaches.flatMap((r) => r.hostGlobals),
  2470	    }).toEqual({
  2471	      files: ["apps/madbridge/src/commands/start.ts", "apps/madbridge/src/commands/types.ts"],
  2472	      packageOrUnresolved: [],
  2473	      loadedAtRunTime: [],
  2474	      runtimeOrHarness: [],
  2475	      dynamicLoads: [],
  2476	      hostGlobals: [],
  2477	    });
  2478
(lines omitted)
  2479	    // cli.ts imports every command before dispatch, so follow its whole
  2480	    // run-time module set as well as the stricter start.ts walk above.
  2481	    const runtime = runtimeModuleSet(join(REPO_ROOT, CLI_ENTRY));
  2482	    console.info("merge gate item 13 external modules: " + runtime.external.join(", "));
  2483	    expect(runtime.files).toContain(CLI_ENTRY);
  2484	    expect({
  2485	      forbiddenFiles: runtime.files.filter((file) =>
  2486	        /^packages\/(broker|pty-host)\//.test(file) ||
  2487	        (file.startsWith("packages/supervisor/") && file !== "packages/supervisor/src/environment.ts")),
  2488	      unresolved: runtime.unresolved,
  2489	      dynamicLoads: runtime.dynamic,
  2490	      harness: runtime.harness,
  2491	    }).toEqual({ forbiddenFiles: [], unresolved: [], dynamicLoads: [], harness: [] });
  2492
(lines omitted)
  2493	    // No production file names the test-only harness tree in an import,
  2494	    // re-export or dynamic load.
  2495	    const harnessEdges = enumerateProductionFiles(REPO_ROOT).flatMap((file) => {
  2496	      const reach = moduleReach(file);
  2497	      const rel = toPortablePath(relative(REPO_ROOT, file));
  2498	      return [...reach.imports.map((i) => i.specifier), ...reach.dynamic]
  2499	        .filter((edge) => HARNESS_MARKER.test(edge))
  2500	        .map((edge) => `${rel}: ${edge}`);
  2501	    });
  2502	    expect(harnessEdges).toEqual([]);
  2503
(lines omitted)
  2504	    // No argument or environment variable opens another path: the shipped
  2505	    // entry point still fails closed and touches nothing it is pointed at.
  2506	    const runtimeDir = mkdtempSync(join(tmpdir(), "merge-gate-13-"));
  2507	    try {
  2508	      const r = await runBoundedChild(
  2509	        process.execPath,
  2510	        [CLI_ENTRY, "start", "--json", "--fixture", "--harness", "--live", "--envelope", join(runtimeDir, "envelope.json")],
  2511	        {
  2512	          ...CHILD_ENV,
  2513	          MADV_RUNTIME_DIR: runtimeDir,
  2514	          MADV_STORAGE_DIR: runtimeDir,
  2515	          MADV_FIXTURE: "1",
  2516	          MADV_HARNESS: "1",
  2517	          MADV_LIVE: "1",
  2518	          DEBUG: "1",
  2519	        },
  2520	      );
  2521	      assertCliOutcome(r);
  2522	      expect(readdirSync(runtimeDir)).toEqual([]);
  2523	    } finally {
  2524	      rmSync(runtimeDir, { recursive: true, force: true });
  2525	    }
  2526	  }, 15_000);
  2527
(lines omitted)
  2528	  test("merge gate item 14: external-control placeholders return their stable typed errors and inspect no runtime state", async () => {
  2529	    for (const { name, line, json } of PLACEHOLDERS) {
  2530	      // The production dispatch, in process: exit 69 and the exact output.
  2531	      expect(await runCli([name], IN_REPO)).toEqual({ exitCode: 69, stdout: "", stderr: `${line}\n` });
  2532	      expect(await runCli([name, "--json"], IN_REPO)).toEqual({ exitCode: 69, stdout: json, stderr: "" });
  2533	      expect(JSON.parse(json).error).toBe("external_control_unavailable");
  2534	      // Structure: the module imports types only and names no host global,
  2535	      // so it has no means to probe a socket, PID, file, ledger or variable.
  2536	      const reach = moduleReach(join(COMMANDS_DIR, `${name}.ts`));
  2537	      expect({ name, ...reach }).toEqual({
  2538	        name,
  2539	        imports: [{ specifier: "./types", typeOnly: true }],
  2540	        dynamic: [],
  2541	        hostGlobals: [],
  2542	      });
  2543	    }
  2544
(lines omitted)
  2545	    // Behavior: with a live broker.sock listening where the Phase 2 commands
  2546	    // looked for one, the shipped entry point still returns each exact
  2547	    // placeholder, and nothing connects to the socket or writes beside it.
  2548	    const runtimeDir = mkdtempSync(join(tmpdir(), "merge-gate-14-"));
  2549	    const server = await listenUnix(join(runtimeDir, "broker.sock"));
  2550	    let connections = 0;
  2551	    server.on("connection", (socket: net.Socket) => {
  2552	      connections += 1;
  2553	      socket.destroy();
  2554	    });
  2555	    try {
  2556	      for (const { name, json } of PLACEHOLDERS) {
  2557	        const r = await runBoundedChild(process.execPath, [CLI_ENTRY, name, "--json"], {
  2558	          ...CHILD_ENV,
  2559	          MADV_RUNTIME_DIR: runtimeDir,
  2560	          MADV_STORAGE_DIR: runtimeDir,
  2561	        });
  2562	        expect({
  2563	          name,
  2564	          error: r.error,
  2565	          timedOut: r.timedOut,
  2566	          overflowed: r.overflowed,
  2567	          code: r.code,
  2568	          stdout: r.stdout,
  2569	          stderr: r.stderr,
  2570	        }).toEqual({ name, error: null, timedOut: false, overflowed: false, code: 69, stdout: `${json}\n`, stderr: "" });
  2571	      }
  2572	      expect({ connections, entries: readdirSync(runtimeDir) }).toEqual({ connections: 0, entries: ["broker.sock"] });
  2573	    } finally {
  2574	      server.close();
  2575	      rmSync(runtimeDir, { recursive: true, force: true });
  2576	    }
  2577	  }, 15_000);
  2578
(lines omitted)
  2579	  test("merge gate item 15: no production or harness path creates broker.sock", async () => {
  2580	    // The dormant socket module, the only code that binds broker.sock, has
  2581	    // no production or harness importer.
  2582	    expect(findModuleSpecifierImporters(REPO_ROOT, "socket")).toEqual(["packages/broker/test/socket.test.ts"]);
  2583
(lines omitted)
  2584	    // Both production entry points, in bounded isolated processes, create no
  2585	    // broker.sock at the legacy path or under MADV_RUNTIME_DIR.
  2586	    await runEntryPath({ args: [CLI_ENTRY, "start", "--json"], assertOutcome: assertCliOutcome });
  2587	    await runEntryPath({
  2588	      args: ["apps/madbridge/src/tui/main.tsx"],
  2589	      readiness: TUI_READY,
  2590	      assertOutcome: (r) => expect(tuiPathFailures(r)).toEqual([]),
  2591	    });
  2592
(lines omitted)
  2593	    // A fixture session through the test-only harness creates none under its
  2594	    // own storage, the legacy root or the worktree, while active or after close.
  2595	    const sockets = (fixtureRoot: string): string[] =>
  2596	      [fixtureRoot, dirname(LEGACY_SOCKET), REPO_ROOT].flatMap((root) => {
  2597	        const result = sweep(root);
  2598	        expect(result.errors, "broker.sock sweep errors under " + root).toEqual([]);
  2599	        return result.matches;
  2600	      });
  2601	    const session = await mergeGateHarness.startFixtureSession();
  2602	    const fixtureRoot = dirname(session.storage.root);
  2603	    let whileActive: string[] = [];
  2604	    try {
  2605	      expect((await session.client.getSnapshot()).phase).toBe("active");
  2606	      whileActive = sockets(fixtureRoot);
  2607	    } finally {
  2608	      await session.close();
  2609	    }
  2610	    expect({ whileActive, afterClose: sockets(fixtureRoot), fixtureRootRemoved: !existsSync(fixtureRoot) }).toEqual({
  2611	      whileActive: [],
  2612	      afterClose: [],
  2613	      fixtureRootRemoved: true,
  2614	    });
  2615	  }, 30_000);
  2616
(lines omitted)
  2617	  test("merge gate item 16: no residual child, descendant, PTY host, descriptor, open session record, or valid token remains after tests", async () => {
  2618	    // This test runs and closes fixture sessions of its own, so its verdict
  2619	    // does not depend on which files Bun ran before it.
  2620	    const before = mergeGateHarness.fixtureResidualReport();
  2621	    const sessionIds: string[] = [];
  2622	    const processes: number[] = [];
  2623	    const observe = async (session: mergeGateHarness.HarnessSession): Promise<void> => {
  2624	      const snapshot = await session.client.getSnapshot();
  2625	      expect({ phase: snapshot.phase, tokenState: snapshot.tokenState }).toEqual({ phase: "active", tokenState: "valid" });
  2626	      sessionIds.push(snapshot.sessionId);
(lines omitted)
     1	// apps/madbridge/src/tui/main.tsx
     2	// Real OpenTUI entry point.
     3	// In --fixture mode, renders the TUI with demo data for visual inspection.
     4	// The fixture banner permanently shows: FIXTURE DATA — NOT A LIVE SESSION.
     5	// No live broker snapshot wiring in this phase.
     6
(lines omitted)
     7	import { createCliRenderer } from "@opentui/core";
     8	import { createRoot } from "@opentui/react";
     9	import type { ReactNode } from "react";
    10	import { App } from "./App";
    11	import type { BrokerSnapshot } from "./types";
    12	import {
    13	  isHarnessStreamEnabled,
    14	  makeStreamingFixtureSubscribe,
    15	  withHarnessApprovalQueue,
    16	} from "../fixture/harness";
    17	import { parseSurfaceId, type ExecutionIdentity, type RepositoryFingerprint, type TaskEnvelopeV1 } from "@madventures/protocol";
    18
(lines omitted)
    19	/**
(lines omitted)
   143	async function main(): Promise<void> {
   144	  const isFixture = process.argv.includes("--fixture");
   145
(lines omitted)
   146	  const renderer = await createCliRenderer();
   147	  const root = createRoot(renderer);
   148
(lines omitted)
   149	  if (isFixture) {
   150	    // Fixture mode — render with demo data, no live broker connection.
   151	    // The fixture banner is permanently visible inside App via the fixture prop.
   152	    const base = makeFixtureSnapshot();
   153	    const fixtureSnapshot = withHarnessApprovalQueue(base);
   154	    const fixtureSubscribe = isHarnessStreamEnabled()
   155	      ? makeStreamingFixtureSubscribe(fixtureSnapshot)
   156	      : (listener: (snapshot: BrokerSnapshot) => void): (() => void) => {
   157	          listener(fixtureSnapshot);
   158	          return () => {};
   159	        };
   160
(lines omitted)
   161	    root.render(
   162	      <App
   163	        subscribe={fixtureSubscribe}
   164	        fixture={true}
   165	      /> as ReactNode,
   166	    );
   167	  } else {
   168	    // Live mode — no broker wiring in Phase 0.
   169	    // App renders with no subscription (shows NOT CONNECTED).
   170	    root.render(<App /> as ReactNode);
   171	  }
   172	}
   173
(lines omitted)
   174	main().catch((err) => {
   175	  console.error("Fatal:", err);
   176	  process.exit(1);
   177	});
~~~

## Closing record

The B25 candidate commit is fb08c6fce2516fd2a96bf9f15b894fcda1d8bfe9.
The full run that passed is at 769e86d3b66e3b939f7036d8c00a53c755448957,
after the one-line Addendum 4 B1 commit. Main and the binding base
remain the refs recorded above. This part appends to the opening.

### Changes and offline proof

- **B21, R1.** In composition.ts, closeActive waits for all fact drains
  under its existing 5,000 ms outer bound. It rethrows one original
  rejection or an AggregateError in host order. If close is in flight,
  phase polling follows drain settlement under the same AbortController.
  Both adapters, the broker client and ledger are released in the finally.
  The offline observer holds a synthetic peer stream open past the first
  rejection and records settlement and all release events. The 6,500 ms
  ceiling remains in the test.
- **B22, R2.** terminateLiveGovernedProcesses records the stream failure
  before marking the drain ended. Process absence, the stdin close and
  the incomplete-containment error retain their previous semantics.
  The stand-in supplies the IDs of its own detached child, waits for the
  exit and throws the synthetic fact error. A separate broker run reads
  durable session_closing without session_closed. Under Addendum 3 the
  existing malformed host observer waits on settlement of the actual
  broker interrupt method, delegated on the actual receiver. That method
  returns after successful close and records session_closed before return.
  After an unsuccessful close it returns with durable session_closing.
  The observer cannot accept the intermediate closing phase before then.
  It retains the original facts drains, process-absence check and
  releases. Its cleanup avoids a second founder close from closing.
- **B23, R3.** The live terminator retains the facts iterable and requests
  return once before the second escalation when the bound expires. The
  optional structural member is called with the original object as
  receiver. A synchronous throw and an asynchronous rejection are
  contained without awaiting the request or changing the rejection at
  the bound. The synthetic pending iterator records the call and the
  elapsed time under the 6,500 ms ceiling. The real generator can release
  its subscriber only on a later fact or a settled pump.
- **B24, R4.** The added tests exercise late launched facts after bypass,
  adapter rejection after client and ledger release, the group kill and
  bound rejection after a throwing second escalation, and legal
  pty_terminate refusals through both founder clients in active and
  paused. The two client tests assert invariant_failure with
  pty termination unavailable, with identical ledger rows and phase and
  no host frame. The escalation stand-in uses the real offline host pump
  with a stand-in executable and records attempts against its own
  process group.
- **B30, R5.** The offline script uses the R1 through R3 observers and
  records three source transcripts. The packet states the excerpt
  handling, Track 4 custody and real-host limitations.
- **B25, R6.** start.ts validates the explicit flags and named files and
  folders before its host reads. host-facts.ts provides the typed
  platform reader and pure parser authorized by DEC-20261212-01. Start
  resolves and hashes the executable and binds the selected capability
  record's version to it before calling the composition. The renderer
  is imported in the health-barrier presentation callback, publishes
  App against the composed client, resolves on renderer destruction
  and is followed by the composed close. The CLI help line names every
  required flag. The architecture walk follows static module edges and
  the literal lazy presenter edge. It checks that startup reaches the
  composition and never the harness, test tree or test-only seams,
  while the socket checks still exercise preflight refusal only.
- **Addendum 4, B1.** The exact allowed caller list at
  test/phase3a/evidence-pipeline.test.ts line 935 now includes start.ts.
  The identity and auth probe order and all stale or ineligible record
  assertions are retained. The change occupies its own commit after
  B25.

### Four Founder rulings and deviations

1. The first halt report is `pr/m6-halt-1-report.md`, SHA-256
   3c98ae82d4b40dfe45086108152f8987542d0ddfe4b70b9b55d5199ff4bd3d59.
   The host branch needed express authority. DEC-20261212-01, SHA-256
   72e5bb1c3a2133b81eea4997864ddf422f9b3caba30cffc4d0a8fd563e5d5236,
   amended B25 and B29 for that reader and ordered the late-launch
   check repeated before R2.
2. The second halt report is `pr/m6-halt-2-report.md`, SHA-256
   b599371448d1342460c39df174502751fc978283f76a1de6a64e431c40929873.
   Log 215 stopped at the unexplained readlink check. Logs 216 and 217
   observed the symlink without starting Bun. The ruled diagnostic
   check in 235 passed. The subsequent pinned checks log their command
   steps, each prerequisite output and status and start and end times.
3. The third halt report is `pr/m6-halt-3-report.md`, SHA-256
   b04c4cc125622629b9ece3096ab8649d071e4b3bb58e1799f6d5345549e0f80e.
   An unchanged malformed-host test in log 238 expected closed when
   the B22 terminator correctly retained closing. Addendum 3, SHA-256
   c03f650ab551c8146179d41d4cb13dc94716096b13aecf331ccc8f0a65ae5151,
   authorized the exact test and observer changes, both targets of
   break 2a and the pre-R2 bare suite in log 273.
4. The fourth halt report is `pr/m6-halt-4-report.md`, SHA-256
   0137db10134e617ed6b90418f614e921c9c68614626b8d9496776e5e5f0c1b9d.
   The B25 full run in log 436 recorded 2,262 pass and two failures.
   The capability reader guard refused start.ts at line 935 and the
   unchanged adapter case madv code 42 gives provider_error before
   activation raised ENOTCONN at pty-host-supervisor.ts line 487 during
   rollback through build.ts line 334 and offline.ts line 73. Addendum 4,
   SHA-256 ae43e5da5d5429f2f7cbae6997ec8891c03a4738c210c6c9f5e5d181d4a50f8e,
   authorized the line 935 amendment, the independent measurement and
   the fresh full run. The prior failure remains in the record.
   B3 measured zero failed runs out of twenty. B6 carries the existing
   rollback race to the M7 act. No production rollback code changed.

All four halts were upheld without a verdict or a counted round.
The third and fourth resumption logs show the same declared Codex
OpenAI GPT-6 family, with exact variant and effort not shown,
workspace-write, on-request approval and no loaded MCP server.
The six names of Addendum 2 B4 are named by that phrase in written
reports. The version command's PATH-alias warning was recorded under
the prompt's allowance.

### Standing rulings and corrections

- B16 extends H3 ruling 1. Composition retains its one bound and
  existing signal-bound polling and imports. The name-based scans
  cannot see those scheduler waits. The new presenter uses the
  renderer lifecycle and adds no timer. There are no golden edits.
- DEC-20261129-01 B11 items 1 and 3 apply to M6's own defects and load.
  The runtime/load wrapper runs its wait and the single prescribed
  test or evidence command together under one approval, with distinct
  wait and result logs. Load waits used the below-2.0 rule. The three
  DEC-20261201-01 B26 timing tests passed in the amended full suite.
- The pre-R2 special suite passed 2,229 tests in 200 files with zero
  failures. The revised observation strategy and its deterministic
  boundary were recorded before the Addendum 3 changes in log 261.
- The R6 first target run 360 exposed the exact preflight import that
  the architecture seam assertion needed to admit, the filesystem
  comparison's inclusion of Bun initialization, and the synthetic
  record's incorrect one-day horizon. In the uncommitted requirement,
  the exception was restricted to the existing preflight import,
  filesystem observation was moved around runCli within the process
  while retaining parent runtime and socket checks, and the fixture
  now follows the 30-day horizon. Logs 362 and 365 show these edits.
  Log 370 passed the changed targets with 133 pass and zero fail.
- The typecheck in 363 also showed the need to type the OS host shape
  against the existing partial vocabulary and retain the literal phase
  union in the committed R4 expectation. The R6 annotation was fixed
  before B25. R4 has its own B11 item 1 correction
  1022986a0cd9035b2c7cbcaff5076116770de9cb. The only diff is literal
  typing and the assertions on frames, rows and phase are the same.
  Logs 365 through 367 record the correction. Log 374 passed the
  typecheck and the amended full suite included the corrected R4 test.
- B11 item 4 governed every deliberate break below. Break 5h groups
  the remaining typed-refusal cases so their assertions fail with
  each original refusal still in place. Every break was restored.
  The Addendum 3 exception tested both target files in one 2a run.
  There were no declined breaks. The first 4.1 check was interrupted
  by the first halt. Its partial results were excluded and it was
  completed anew under DEC-20261212-01 B7.
- B11 item 5 applies to the failed patch attempt in 262, the zsh
  reserved variable in 266, the mistyped wait log prefix stopped
  before Bun in log 357, and the incomplete citation check in 375
  replaced by 376. The command logs retain their original bytes.
  The known install mode change was confirmed and restored after
  each affected frozen install.
- Addendum 4 authorized the guard change as a Founder ruling. Its isolated file ended 36 pass and 0 fail.
  The measurement used one logged load wait and one measurement
  command, with the runtime pinned before each of its twenty runs.
  No base checkout was used to repeat it.

### Source records for the rulings
- 131-installation-and-registration.log, SHA-256 befc6ce0dc39860d6f9c0b29dd362ec2f073afed21d03cf9d558a1b1f90acfcd
- 132-host-branch-authority.log, SHA-256 f0c4fe92ea798c3f97c58e95e7f8e96461ff7cdd90819dc84a603b79186563e6
- 133-current-host-readers.log, SHA-256 4bc0ba503a5b7aa119ee146f4d96a86e2f084da5c55329a4b49a42dad4e9e0b5
- 134-os-branch-rule.log, SHA-256 bf30bd1e77a0d095a0ea3ecfb4af116e73ab6c38ef119bee78666bc4910866e8
- 135-linux-rule-path.log, SHA-256 b86f7f6e2c9a8e7e74272aaf34032858e2ccb09c7bc5e33770e2ced0add60d20
- 136-linux-host-scope.log, SHA-256 83f19e56bd1de2b6cded21002a37d740b6d90556029b1a487470e3b1386c3611
- 137-host-branch-conflict.log, SHA-256 7312c84f8bfa40b2e0faaf23b5b3a6f64964b75586169bc5fc7426ec486b9024
- 138-host-reader-alternatives.log, SHA-256 eaeacc76d88a2701228fecb80ddd95d8ff6ebda6400a2af14f5a179cbe803d9b
- 139-break-41-restore-and-state.log, SHA-256 eab0f047366046842229eb4c7565062281a574f7b814aa3699be53fc9c1561c2
- 157-host-facts-act.log, SHA-256 4e5b6727c2ad119b1900f4922139eab6bef76161dde2ddaf1d65504f74612f9a
- 215-r2-runtime.log, SHA-256 42c6c303f6e266962bd6f658229fdd6d385f2fa90856d034de0580b076a427e2
- 216-runtime-entry-inspection.log, SHA-256 0ff1a41c4ff4c7831d47172383a44373aabec21962ec87961f57d358307f2bdf
- 217-readlink-diagnosis.log, SHA-256 5951981d09a3fd14826ccb16a18b7e29b4ffd03b2b4186f283a4c49b970c340e
- 218-second-halt-state.log, SHA-256 1358a80d15ececf7d71b8799c380cb004c0c9fae4ee747d6c6b91a448f6664f3
- 219-second-halt-report.log, SHA-256 ad2377e3dff4c80f853d4a824b5e20255a34f0960618b39ec3a3b50c50f735c9
- 235-resume-runtime-diagnostic.log, SHA-256 1cc0fafce2a0789aa41cdfec46a044884654655263d42694f5d8601322f0f292
- 238-r2-and-malformed-host-test.log, SHA-256 83924cc92fb2082f6006da7e8fa1dfec184293d407eb3f09e4da55278af47129
- 239-r2-source-trace.log, SHA-256 b77efab1cd31e03a5a6c29ecc365af3beaf0c33331566a0b6c68ee629b35e5c4
- 240-third-halt-state.log, SHA-256 ab62e4685b0555b45ab1e4f03bc0a94bb41b74249db1907fbbbbfb0c8ffb960a
- 241-third-halt-report.log, SHA-256 620adb6bb4f588c3aba14c446c82c26a6c200621ff9b731210d8b219280bf950
- 261-addendum-3-task-detail.log, SHA-256 86c6a9e3856556bb5b1a5bf3e68baa33138e111c167c53f66b224d6c30acc04a
- 263-addendum-3-diff.log, SHA-256 e3582044e5c3c0fa13b13d65a6c415c9d4d0844524278eba334cf23d4f0282d0
- 267-r2-revised-wait.log, SHA-256 e46806306c46aa7eaaf015a0caa1cb731e581950442622051fb94c353d910d47
- 269-r2-changed-tests.log, SHA-256 f65896f224e28a14ba5b8b1fb76125a8e29be3604a14cf9326d8a61309f292d0
- 270-addendum-3-suite-runtime.log, SHA-256 ff8e9add51732c1535310fc7b11d3999845fdc0aa0f8e1167d1724409845ffc8
- 271-addendum-3-suite-wait.log, SHA-256 b896ba5057ad790867505bd886fc404d3b107e3db20f1d22d88acc414ccbd49b
- 273-addendum-3-suite.log, SHA-256 a30822d2144eaffcef6402c5df419d8a362f5a7683b9075ff94e5903510b1d3f
- 346-r6-task-detail.log, SHA-256 22e6623ff0a4630c4e855845144e83f5551b58b2cae571f17de8386b7fd4c87c
- 357-r6-wrapper-correction.log, SHA-256 71c37f7f302193bd9deafd458efce6e23e1398a8220c16e5c34cefe9dd89eb5a
- 360-r6-targeted.log, SHA-256 27f656cf5853adf3407012900553bd69477aac9f0dcfe83fa72f3213c1027cbb
- 362-r6-test-corrections.log, SHA-256 2e4d1c0da5ed8859367f636c5fa6510ec42d9e4ad5979bcf1e6d2dcf7960bdad
- 363-r6-typecheck.log, SHA-256 3c65ddb90b0b16ed4c1d13e9083bbdfcc1c8c8eefbfbbda6576c7dd1b62de294
- 365-type-corrections.log, SHA-256 4af1fd04a7c7cdf537916783e6eb6c9cff6121aa5bd344f02019b48f08314160
- 366-r4-correction-message.log, SHA-256 4ff4ed0908886657ea4a06f7ff0801ab71c94429194f0fcebc5b5c76863e16c7
- 367-r4-correction-commit.log, SHA-256 4e486bb9c8992a41816a36686f04a07ef403722d1a18d439a6ada53c47f704c6
- 370-r6-targeted-retest.log, SHA-256 55ec06266cc2608997a0443b7c399871a2dd6285bc0f2b71417431fa43fa0473
- 374-r6-typecheck-corrected.log, SHA-256 8b56032e6f183b56055772bc2911bbb09aee102099c9ee64b95f5ef5bd5ba401
- 375-r6-candidate-message.log, SHA-256 b12f1b9dd6bd6cab78b7f5e2d8e973da2be5abe7102e0169dfacc65c10d4422b
- 376-r6-candidate-message-verified.log, SHA-256 f47abd5389b1a64e56313e0b92fa85a8b869ccc642ef9768762a32d15e49a75c
- 436-candidate-full-suite.log, SHA-256 c68da5ff6e6080ccaf866326353d38e22458f81150a906f60c43053c2c0b5b9d
- 437-candidate-suite-failure-scope.log, SHA-256 5bcd2b55d56aac4a6849c13e677ad1c132c422dc23710f426268c5e5dc6892ac
- 438-fourth-halt-cause.log, SHA-256 e37fc9532b16748f4163b4d9760d263d422d277b1b3969e86b634b0070794950
- 439-fourth-halt-state.log, SHA-256 1046fd6d8b517c29cf89c2ae6a44e1b3e5eda4a69b6169abf7211cec589cb05b
- 440-fourth-halt-report.log, SHA-256 f237d50b3c313ce12184acd142420bfeed0f7f4af40d68fc591b49ae7d9d7bf1
- 453-resume-pinned-runtime.log, SHA-256 2aab753a5ff783caeb186646fe4ed3fc1433ce9539d8d40086bb748c7d5f6021
- 454-preserve-fourth-halt.log, SHA-256 481902a3233b692d54b352ecc3aa783571b849398dcbd2cdf06d780939dcaf33
- 455-addendum-4-guard-diff.log, SHA-256 85e3e3dbc316b1ab400b727c5b0e27492f2a7de8659fdd9218159b6d0fe08d24
- 456-guard-wait.log, SHA-256 76f686988fa9f1df11cdd9d4d515d625a0f7885af1be1f359c1e555a383fa68c
- 458-addendum-4-guard-test.log, SHA-256 92f8b442e638c03666268d970893bdb9afa84ef8d4c8b8f2739c185ecab653f5
- 459-addendum-4-guard-message.log, SHA-256 3defa93b2fcbb54dce1cb7243a5072864b03e9dd4df608f80a73799b67cc225d
- 460-addendum-4-guard-commit.log, SHA-256 2fd17696032cae641d3bfbb6698ec82f4e9bf054354c60ad8c912925667ae081
- 461-rollback-runtime.log, SHA-256 1156590e53fc3d46d8e74f8e691245d58ae2fbbab253cd42bcc9338c83d15ffb
- 462-rollback-measure-wait.log, SHA-256 a7273116c144c725f5a2554487b106add328eeb103a1a0906917eb7a00ca8c1e
- 464-rollback-measurement.log, SHA-256 0600a01d7a6f1bcb78235a96e14dab7a0de9a53823f14e05fd6b1176fe4790e1

Task detail. 261-addendum-3-task-detail.log, SHA-256 86c6a9e3856556bb5b1a5bf3e68baa33138e111c167c53f66b224d6c30acc04a

~~~~~text
Record Addendum 3 B1 task detail before editing either file
14:00  9 users, load averages: 0.83 1.76 2.31
Observe the concrete RuntimeBroker interruption promise for this fixture's
session, reported execution and identity_mismatch reason. The build's
broker delegate is frozen and inherits RuntimeBroker.prototype. Temporarily
wrap the inherited interrupt method on that prototype in the helper body,
delegate to the actual implementation with the same receiver and arguments,
and restore the method in the existing finally. The wrapper changes no
outcome and resolves a fixture-local settlement promise from its finally.
The host-fault observer waits for that promise before reading the phase.
RuntimeBroker.interrupt awaits the terminator and appends session_closed
before resolving. If it rejects, its durable closing prefix has already
been written. A prior phase observation, host notification or cleanup step
cannot settle the promise. Under break 2a the original interruption has
already appended session_closed when the wrapper signals, so line 15
receives closed and fails. The wait continues to use the existing watchdog.
Read the ledger event types before closing its handle. When cleaning up,
call founderClose only from active and retain all existing drain,
process-absence and resource-release steps. Leave the existing import
unchanged because the existing broker delegate provides the observation.
Exit status: 0
~~~~~

Task detail. 346-r6-task-detail.log, SHA-256 22e6623ff0a4630c4e855845144e83f5551b58b2cae571f17de8386b7fd4c87c

~~~~~text
Command: record R6 task detail before any candidate edits
15:43  9 users, load averages: 1.81 1.92 1.97
R6 task detail under DEC-20261210-01 B25 and B28 item 5 and DEC-20261212-01 B2 to B5.
startCommand accepts --envelope, --repository-root, --worktree, --working-directory, --config-folder, --managed-folder and --approved-path. Each is required. --json is the output switch. The help names all seven arguments. Flags outside that set are refused. Required flags are checked in the listed order for presence and then syntax before any input read. Paths must be absolute, normalized and contain no NUL. Approved PATH is nonempty and every colon-delimited entry meets the path check. The envelope must be a regular readable file and parse as a signed-shape TaskEnvelopeV1 under the existing parser. Each folder and approved PATH entry must be a readable, searchable directory. Files and folders are validated in the listed order, before the environment and host. Paths and underlying exception text do not appear in typed failures.
repositoryRoot and worktree are the approved real paths; workingDirectory, configFolder and managedFolder are explicit folders passed to composition. composeLiveSession supplies envelope and settingsSources. invocationArguments starts with start and appends the parsed flags in insertion order, each as two arguments if it has a value. The command parser keeps the last value for repeated flags and does not supply positionals. start owns an AbortController and handles SIGINT and SIGTERM until session close; compose links it to its own controller during build. ambient is the whole process environment; MADV_STORAGE_DIR alone selects the storage override. The passwd UID and home from userInfo supply installation_uid and passwd_home. The approved path and config folder explicitly supply approved_path and claude_config_dir, with no environment read for installation. now comes from new Date().toISOString().
observeHostFacts(platform, environment) returns shared facts and four asserted capabilities for darwin and linux, and undefined without reading on any other platform. HostFactError names the failed field, with fixed text. TERM and SHELL are required and verbatim. arch(), Bun.version, realpathSync(process.execPath) and its byte hash supply the remaining common fields. Darwin macos_version and macos_build are the trimmed outputs from the authorized absolute sw_vers calls at status zero. Linux os_name and os_version use parseOsRelease over /etc/os-release and kernel_release comes from release(). parseOsRelease takes each last exact assignment, removes one double quote at each end, preserves other text and rejects missing or empty fields. These functions and their error type are the only new host-facts module responsibilities.
After argument, then file/folder checks, start passes ambient and process.platform to observeHostFacts, resolves the first executable regular file for each admitted surface on explicit approved PATH and hashes its bytes. The root is proposed from MADV_STORAGE_DIR as in preflight. readCapabilityRecords returns the store order. Darwin selects the first record, as in preflight. Linux selects the first whose hash and three Linux fields equal the observations. Absence and unequal hash are separate typed errors on the capability record, and the selected record alone supplies cli_version. The version repeats a record fact bound to that hash. No executable runs during this selection. No record is written. Typed start errors are start_argument_missing, start_argument_invalid, start_envelope_invalid, start_folder_invalid, start_host_facts_unavailable, start_executable_unresolved, start_capability_record_unavailable, start_capability_record_mismatch and start_storage_root_invalid. The fixed component names identify the flag, host field, root or surface and artifact that failed. Composition failure uses start_component_failed and its component; failure to close uses start_component_failed with close. Start validation exits 78 and composition failures exit 1.
composeLiveSession alone controls the health barrier and invokes the presenter after activation. The literal presenter import is inside that callback. present.tsx makes the renderer and React root, passes App the composed client and its projection subscriber, and resolves the UI completion on renderer destruction. Quit and caller abort destroy the renderer. Once the UI ends, start awaits the idempotent close returned by composition. Display components and goldens are outside this change. The architecture test follows the singleton audited literal presenter edge and its runtime imports in addition to static CLI/start edges, and rejects other dynamic loading, test-tree edges or imports of known test-only seams. The existing M4 source walk enumerates the live modules reachable from the CLI.
New tests under test/phase3b/m6-host-facts.test.ts directly assert running-platform host fields and hash, unsupported platform without reads, and parser handling of quote styles, comments, blank lines, duplicate keys, VERSION alongside VERSION_ID and missing or empty NAME and VERSION_ID. Test names are Running-platform host facts use the Bun binary and the correct OS sources, Unsupported host platform returns no facts and reads nothing, and The os-release parser preserves the last exact assignments and rejects missing fields. B28 item 5 and DEC-20261212-01 B5 items 1 and 2 apply.
New test/phase3b/m6-start-inputs.test.ts covers each missing and malformed required flag as its own test, malformed or unreadable envelope, invalid directory for each folder, missing TERM, unresolved executable, no record and mismatched record. Test names identify each refused input. test/phase3b/m6-start-child.ts records unexpected spawn attempts and observes no runtime directory and no broker.sock, including the case under break 5g. test/phase3b/m6-start-fixture.ts supplies only disposable roots, synthetic flags and environment, stand-in files and synthetic records. The child runs with process.execPath and --no-env-file. Each filesystem and record test has either a later invalid input or unvalidated disposable managed settings as a second independent safety stop. The supported host test checks macOS product version and build by shape without running a second host command. New tests use workspace aliases or relative paths within apps and test trees. No new relative package-source import is planned.
Break 5a restores only start.ts to 998bf121e7b83aeca6ed9c84618ccc632760dc82 and is caught by merge gate item 12 and M4's live module walk. Break 5b adds only the unused harness import to start.ts and is caught by merge gate item 13. Break 5c swaps the arguments of the two sw_vers calls in host-facts.ts; break 5d reads VERSION instead of VERSION_ID there; break 5e routes other non-Linux platforms to Darwin there. Those breaks target the direct host-facts tests. Break 5f changes the missing TERM component in start.ts while preserving the early return. Break 5g omits the selected record digest comparison in start.ts. Every 5g start case has managed-mcp.json in its disposable managed folder. Under 5g, the mismatch case proceeds to settingsSources, which independently refuses it before preflight. The test must fail on its typed capability record assertion. Other new input tests are broken in groups by changing only their typed error code while retaining the stop. Break 5d also serves the parser errors; all parser checks are one test. No test drives start to preflight, including under a break.
exit status: 0
~~~~~

#### resume-m6-1-host-facts.md

Signed message as received, in full. SHA-256 72ebf53afda8cd2577ab8c2d6f7769af5fe43a4e4825eb59247b75d58748ca1f.

~~~~~text
FIRST RESUME MESSAGE OF M6: a message from the Founder to M6's builder session, session:codex/3b-m6-r1, under the builder prompt builder-prompt-m6-codex-macbook.md, SHA-256 e83adc1506ee0ab713a87ac6f1fba63bf4004c675ce81f3c560200611ef3b9f3, as commit 7a8c70b261c6b3bbb57200d0dbd3634e623d681c of the transfer branch of MADVenturesLLC/madventures-tui holds it, under DEC-20261210-01 and its Addenda 1 and 2, and DEC-20261212-01, SHA-256 72e5bb1c3a2133b81eea4997864ddf422f9b3caba30cffc4d0a8fd563e5d5236. Your prompt/ holds DEC-20261210-01, its Addendum 1 and Addendum 1 of DEC-20261201-01, as my setup command placed them; it does not hold Addendum 2 of DEC-20261210-01, SHA-256 826c527540e7682ce257491ab90579b88cb8240d247f1221b43300a3b278fbbd, which rules on my setup command, my governed configuration and Hermes, and asks nothing of you.

1. Your halt is upheld. At ec243635dc7bbb28e57114c97e9abaa650f7277a you found that B25 item 1 of DEC-20261210-01 requires start to read observedHostFacts and hostCapabilities from the host; that the freshness check compares, for a macOS record, arch, macos_version, macos_build, bun_version, bun_path, bun_sha256, term and shell, and for a Linux record, os_name, os_version and kernel_release (packages/protocol/src/capability-record.ts lines 135 to 148 and 409 to 433); that no production code observes them for preflight or supplies observedHostFacts; that reading the operating-system version is a branch on the operating system, which the closed table of Phase 3A design section 1.5 does not list; and that B29 allows the candidate no production file for it (logs 131 to 138). Your report, pr/m6-report.md, has SHA-256 3c98ae82d4b40dfe45086108152f8987542d0ddfe4b70b9b55d5199ff4bd3d59. The halt is not a verdict and adds no round. Your commits 4695d61c447ec64e278909dd4ba78fbc5f96649f and ec243635dc7bbb28e57114c97e9abaa650f7277a, the test of R1 and break 1a stand.
2. My ruling is DEC-20261212-01, which binds you from my signature (its B1), although it is not on main and the design on your branch does not hold its row: it is filed later, with the act that records M6's verdict (its C1). My command has placed it in prompt/ as DEC-20261212-01-host-facts-branch.md, SHA-256 72e5bb1c3a2133b81eea4997864ddf422f9b3caba30cffc4d0a8fd563e5d5236, and added its line to prompt/SHA256.txt; you read it there, in full, before your next change of code or tests. In short, and the act governs where this summary is shorter: its B1 adds row 9 to the table of section 1.5, apps/madbridge/src/commands/host-facts.ts, observeHostFacts, production; its B2 sets out that function, which takes each host fact from the source my record scripts take it from: its inputs, what it reads on darwin and on linux, NAME and VERSION_ID among them, its parser of /etc/os-release as a pure function of the file's text, the four host capabilities, which it asserts from the platform, and its typed error, a missing TERM or SHELL among the errors; its B3 has start resolve and hash each surface's executable as preflight does and take the cli_version it supplies from the capability record latestFreshRecord would select, when that record's binary_sha256 is that hash, so that start runs and probes no surface executable; its B4 lets the candidate commit add host-facts.ts besides the one file of B29 item 3, and changes no other path; its B5 sets the tests, among them one for each fail-closed case of its B3, and the breaks 5c to 5g, which you make on this MacBook; and its B7 has you repeat the check of B24 item 1 from the start. The runs and reads its B5 item 6 names, /usr/bin/sw_vers with -productVersion and with -buildVersion only, by the tests of the candidate commit that call observeHostFacts, directly or through start as B27 allows (B5 of the act and B28 item 5 of DEC-20261210-01), and by no other run, and the runtime at process.execPath, are allowed by B5 item 6 of the act, which reads WHERE YOU WORK and precondition 5 so. Do not change prompt/.
3. Before any command, report the model, the reasoning effort, the sandbox and approval settings your harness shows now and every MCP server it has loaded, recording a setting it does not show as not shown. If any differs from what FIRST of the builder prompt requires, stop and report. Then, from /Users/michaeldaley/builds/m6-r1, each logged with your next log numbers, continuing from 142: run (cd prompt && shasum -a 256 -c SHA256.txt), whose five lines must pass; shasum -a 256 prompt/DEC-20261212-01-host-facts-branch.md, which must print 72e5bb1c3a2133b81eea4997864ddf422f9b3caba30cffc4d0a8fd563e5d5236; and ls -A prompt, which must list exactly the four texts your setup put there, DEC-20261212-01-host-facts-branch.md and SHA256.txt. Then check, each logged: the governed build's --version prints codex-cli 0.167.0 as its last line; git -C tui rev-parse HEAD prints ec243635dc7bbb28e57114c97e9abaa650f7277a on build/3b-m6-r1, and git -C tui rev-parse origin/main prints b8e39d52dcf85839332acfc612ebe8e6dcc109e5; git -C tui status --porcelain --untracked-files=all prints nothing and there is no stash; pr/ holds exactly m6-report.md, at 3c98ae82d4b40dfe45086108152f8987542d0ddfe4b70b9b55d5199ff4bd3d59; logs/ holds logs 001 to 141 but the forty-nine numbers your report lists as unused, 027, 064, 071, 078, 083 and 086 to 129, each number once, with 140-halt-log-digests.log at 1725efefc7f80991893b6aac779e98d14413329bf109d12f32efafd48c683f75 and 141-halt-report.log at 4e461f574f98e7f377c4c309bca9a1ec492596f60bf7790f93e0c9225251f5b2, and no other log but those of this item, from 142; evidence/ is empty; and the runtime check of THE TEST RUNTIME passes. Any difference is a stop. Then rename pr/m6-report.md, unchanged, to pr/m6-halt-1-report.md, in a logged command that shows its SHA-256 before and after, so that your final report can take the name DELIVERABLES gives it.
4. Then go on from the halt as THE ORDER of the builder prompt says. First the check of B24 item 1, under R4 item 1, as B7 of DEC-20261212-01 rules: with build.ts as at the base, make break 4.1 again, with its diff, and run alone, each under THE LOAD, each existing test file your task detail names for it, packages/supervisor/test/h3-termination.test.ts and test/phase3b/h3-founder-close.test.ts among them; restore and verify as the procedure for breaks says; all before your change of R2. If none fails at an assertion, the test R4 item 1 names is added in R4, as THE ORDER places it. Your interrupted run, logs 075 to 085 and 139, stays as it is, and none of its results counts for this check. Then R2, R3, R4, R5 and R6 in their order, each with its breaks, with host-facts.ts in the candidate commit of R6 under B1 to B5 of DEC-20261212-01. Before your first change for R6, write your task detail for the reader, as those rulings leave it to you, into a log of its own by a logged command: the names, the typed error, where start calls observeHostFacts in the order R6 sets and how it finds the record of B3, the tests, and the breaks 5c to 5g with the files each may touch. The opening of the build log is not amended. Then the full run, the closing part of the build log, the gates of B31, the pull request's title and body, and the final report.
5. The closing part of the build log records this halt, with your report of it, renamed pr/m6-halt-1-report.md, by its SHA-256; DEC-20261212-01 by its SHA-256 as prompt/SHA256.txt holds it; this message, which you quote in full; the repeated check of B24 item 1, with the interrupted run as the halt left it; and the log of your task detail for the reader, by its SHA-256, which it quotes. Your final report and the pull request body list this halt, DEC-20261212-01 and its amendment of B25 and B29 among the deviations, and, under item 4 of FINAL REPORT, both the interrupted and the repeated check of B24 item 1. This message is not placed in prompt/. The act that records M6's verdict records it by its SHA-256, as the transfer branch holds it.
6. Everything else is as the builder prompt and the acts it names say, with DEC-20261212-01.

Signed: Michael Daley, 2026-12-12
~~~~~

#### resume-m6-2-runtime-check.md

Signed message as received, in full. SHA-256 3e47007e1d7cb6b91a60c2795412974596bbf479804da1808537fdbdd7753a60.

~~~~~text
SECOND RESUME MESSAGE OF M6: a message from the Founder to M6's builder session, session:codex/3b-m6-r1, under the builder prompt builder-prompt-m6-codex-macbook.md, SHA-256 e83adc1506ee0ab713a87ac6f1fba63bf4004c675ce81f3c560200611ef3b9f3, DEC-20261212-01, SHA-256 72e5bb1c3a2133b81eea4997864ddf422f9b3caba30cffc4d0a8fd563e5d5236, and my first resume message, resume-m6-1-host-facts.md, SHA-256 72ebf53afda8cd2577ab8c2d6f7769af5fe43a4e4825eb59247b75d58748ca1f, as commit a5bdcd60df6db13d010ff1b25991616401b80808 of the transfer branch of MADVenturesLLC/madventures-tui holds them.

1. Your halt is upheld. As your report says, the check of log 215 exited 1 in its prerequisite chain after printing the two expected command paths, its readlink step printed no target, and it reached neither the digest, the version nor the revision; your follow-up of logs 216 and 217, which started no Bun, saw /Users/michaeldaley/.bun/bin/bunx a symbolic link to bun. The cause of log 215's failure is not established. I record it as an unexplained failure of a check of THE TEST RUNTIME: it is not a failure of a test, of your work or of a gate, it is not a verdict, and it adds no round. The check of B24 item 1 that B7 of DEC-20261212-01 had you repeat is complete as logs 158 to 211 record it, and the test R4 item 1 names is required.

2. Before any command, report the model, the reasoning effort, the sandbox and approval settings your harness shows now and every MCP server it has loaded, recording a setting it does not show as not shown. If a sandbox, an approval setting or an MCP server differs from what FIRST of the builder prompt requires, stop and report; a change of model or effort is recorded and is not a stop. Then, from /Users/michaeldaley/builds/m6-r1, each logged with your next log numbers, continuing from 220: run (cd prompt && shasum -a 256 -c SHA256.txt), whose five lines must pass; shasum -a 256 prompt/DEC-20261212-01-host-facts-branch.md, which must print 72e5bb1c3a2133b81eea4997864ddf422f9b3caba30cffc4d0a8fd563e5d5236; and ls -A prompt, which must list exactly the six entries it listed when you resumed the first time. Then check, each logged: the governed build's --version prints codex-cli 0.167.0 as its last line; git -C tui rev-parse HEAD prints ec243635dc7bbb28e57114c97e9abaa650f7277a on build/3b-m6-r1, git -C tui rev-parse origin/main prints b8e39d52dcf85839332acfc612ebe8e6dcc109e5, and there is no stash; git -C tui status --porcelain --untracked-files=all lists exactly the two modified files packages/supervisor/src/build.ts and test/phase3a/harness-separation.test.ts and the three untracked files test/phase3b/m6-process.ts, test/phase3b/m6-termination-observation.ts and test/phase3b/m6-termination.test.ts, and those five files have, in that order, the SHA-256 values log 218 records, c66967631900251b96cce3aa398de294679ef71f7984f6c86d849701e1976799, f2b9c6c68a3fbfbe4689716cab85e7b1ce310768214ca51cb7c3e8002b725e1a, 941086d1dd1260be2229158ce72edec6388fac9f50a1897baf875e75a49d1953, f6cfadcdb31fddbb0b48f5e00d8b0844b594e54bf3225a8fc207a2927fd05152 and ab2de61f07b853b969f3ebaa186e6db95e771c8e17add5d3f48f89d5127f8674; pr/ holds exactly m6-halt-1-report.md, at 3c98ae82d4b40dfe45086108152f8987542d0ddfe4b70b9b55d5199ff4bd3d59, and m6-report.md, at b599371448d1342460c39df174502751fc978283f76a1de6a64e431c40929873; logs/ holds logs 001 to 219, each number once, but the sixty-six numbers your two halt reports list as unused, 027, 064, 071, 078, 083, 086 to 129, and 161, 164, 167, 170, 173, 176, 179, 182, 185, 188, 191, 194, 197, 200, 203, 206 and 209, with 218-second-halt-state.log at 1358a80d15ececf7d71b8799c380cb004c0c9fae4ee747d6c6b91a448f6664f3 and 219-second-halt-report.log at ad2377e3dff4c80f853d4a824b5e20255a34f0960618b39ec3a3b50c50f735c9, and no other log but those of this message, from 220; and evidence/ is empty. Any difference is a stop. Then rename pr/m6-report.md, unchanged, to pr/m6-halt-2-report.md, in a logged command that shows its SHA-256 before and after, so that your final report can take the name DELIVERABLES gives it. In place of the runtime check that the checks after a resumption include, run the check of item 3.

3. The check of log 215 is not run again unchanged (DEC-20261023-01 B5). Its purpose is to show, in a form that makes any recurrence diagnosable, whether the runtime is as THE TEST RUNTIME requires; it is run once, and not to obtain a pass. With your next log number, run it as one command, escalated with my approval for that command alone, in the one shell that exec starts for it, written out in full in its exec input, as THE TEST RUNTIME requires of every command that starts Bun. Its log holds, before any output, the text of the command's steps, as a quoted copy that the command writes before its first step, with the uptime reading and times TEST OUTPUT requires. In order:
(a) it exports PATH="/Users/michaeldaley/.bun/bin:$PATH", exactly as THE TEST RUNTIME writes it;
(b) it runs every one of these steps, whatever an earlier one prints or returns, each on its own and each followed in the log by its output and its exit status: command -v bun, which must print /Users/michaeldaley/.bun/bin/bun; command -v bunx, which must print /Users/michaeldaley/.bun/bin/bunx; /bin/ls -l /Users/michaeldaley/.bun/bin/bunx; /usr/bin/readlink /Users/michaeldaley/.bun/bin/bunx, which must print bun; and /usr/bin/shasum -a 256 /Users/michaeldaley/.bun/bin/bun, the file command -v bun must print, which must print 35d20dd0263e5c950194434b925454fdfa9ba6e4467da960410fa05b08a7a5b5;
(c) if any of (b) differs or exits other than 0, it exits nonzero before Bun starts;
(d) only then does it run /Users/michaeldaley/.bun/bin/bun --version, which must print 1.4.2, and /Users/michaeldaley/.bun/bin/bun -e 'process.stdout.write(Bun.revision)', which must print 744846f844374847c902b5e7fd59b4342a51ef99, each followed in the log by its exit status.
Apart from the $PATH that (a) extends, it uses no shell variable set by an earlier command of yours, in an earlier exec; $? and the variables the command sets itself are allowed. It starts no shell by name. It needs no logged wait: it runs no test and no evidence script. If it exits other than 0, or any output differs, stop and report FOUNDER_DECISION_REQUIRED with its log; do not run it a second time.

4. From here on, the runtime check, and the checks that each command of yours that starts Bun makes before Bun, are written so: the log holds the text of the command's steps, as a quoted copy the command writes before its first step; the command uses no shell variable set by an earlier command of yours, in an earlier exec, but the $PATH of the export, while $? and the variables it sets itself are allowed; and the log records the output and exit status of each step of the prerequisite chain. command -v bun and command -v bunx keep the bare names THE TEST RUNTIME gives them. This binds every such command, those that run a logged wait and tests as one among them. Nothing else in THE TEST RUNTIME changes.

5. If the check of item 3 passes, go on with R2 from the worktree item 2 verified, as the builder prompt, DEC-20261212-01 and my first resume message order it. The check of item 3 stands as the runtime check before R2's first test run. Run, among R2's tests, the existing malformed-host test that your report flags for its wait for closed and its helper's cleanup, which logs 212 and 213 bear on, and record its result by file and name.

6. The closing part of the build log records this halt, with your report of it, renamed pr/m6-halt-2-report.md, by its SHA-256; logs 215 to 219 by their SHA-256; the check of item 3 by its log's SHA-256; and this message, which it quotes in full. Your final report and the pull request body list among the deviations this halt, the unexplained failure of log 215, the changed check of item 3 and the rule of item 4. This message is not placed in prompt/. The act that records M6's verdict records it by its SHA-256, as the transfer branch holds it.

7. Everything else is as the builder prompt, DEC-20261212-01 and my first resume message say.

Signed: Michael Daley, 2026-12-12
~~~~~

#### resume-m6-3-closing.md

Signed message as received, in full. SHA-256 854e3ead0953ac5b320cb37db54af774d99850566b63be0b222d74a0b92a23a0.

~~~~~text
THIRD RESUME MESSAGE OF M6: a message from the Founder to M6's builder session, session:codex/3b-m6-r1, under the builder prompt builder-prompt-m6-codex-macbook.md, SHA-256 e83adc1506ee0ab713a87ac6f1fba63bf4004c675ce81f3c560200611ef3b9f3, DEC-20261212-01, SHA-256 72e5bb1c3a2133b81eea4997864ddf422f9b3caba30cffc4d0a8fd563e5d5236, my first resume message, resume-m6-1-host-facts.md, SHA-256 72ebf53afda8cd2577ab8c2d6f7769af5fe43a4e4825eb59247b75d58748ca1f, and my second, resume-m6-2-runtime-check.md, SHA-256 3e47007e1d7cb6b91a60c2795412974596bbf479804da1808537fdbdd7753a60, as commit 90fccef27f434c239a42b2feea68a8e8d5d9cc89 of the transfer branch of MADVenturesLLC/madventures-tui holds them, and under Addendum 3 of DEC-20261210-01, DEC-20261210-01-addendum-3-closing-after-failed-stream.md, SHA-256 c03f650ab551c8146179d41d4cb13dc94716096b13aecf331ccc8f0a65ae5151, which the transfer branch holds and your prompt/ does not.

1. Your halt is upheld. At the uncommitted change of B22, the existing test "malformed payloads and unknown tags interrupt each live monitor without client bytes" of test/phase3b/malformed-host.test.ts failed in log 238 because B22 leaves that session at durable session_closing while the test and its helper expect closed and make a founder close at closing, which asks the ledger for a second session_closing; B29 and EXISTING TESTS did not let you change them, and B33 made that a halt. This is not a defect of your work, it is not a verdict, and it adds no round. My ruling is Addendum 3 of DEC-20261210-01, which binds you from my signature. Its rulings B1 to B4 read in full:

B1. **The two files.** B29 also lets M6 change these two files, in the commit of B22 and for B22 alone, and only so:
1. in `test/phase3b/malformed-host.test.ts`: line 15, so that it expects the phase at the end to be `closing`; and, as new assertions after it, that the ledger's event types that the helper returns include `session_closing` and do not include `session_closed`;
2. in `test/phase3b/malformed-observation.ts`, within line 5, `observeHostFault` (lines 38 to 59), the body of lines 85 to 108, and line 64, and nowhere else:
   (a) line 5, so that it also imports, from the same module, existing hooks for tests that the observation of (b) needs;
   (b) the observation of the close, so that it ends only when the close has settled: either the phase is `closed`, as at the base, or the phase is `closing` and the terminator has returned, by an observation that is deterministic, that no earlier step of the terminator can satisfy, and that, under the break of B2, cannot accept `closing` before `session_closed` is written; the builder's task detail names it and why it is deterministic, and the build log shows it;
   (c) a read of the event types of `t.build.state.ledger!.readAfter(0)` before the cleanup closes the ledger, and their return by the helper;
   (d) line 64, so that the cleanup makes no founder close when the phase is `closing`, and makes it, as at the base, when the session is active.
Every other assertion of the test, and every other step of the helper, the drain of every host's facts, the check that the host's process is gone and the releases of its `finally` among them, stays as at the binding base. If no observation with the properties of item 2(b) can be made within those lines, the build halts and does not wait otherwise. The build log lists each change with its diff. I rule that these changes do not weaken the test: a close settled at `closing` within the deadline shows, as `closed` did at the base, that the terminator returned only after the processes were gone, and the test now also asserts that no `session_closed` was written.

B2. **Its break.** The builder prompt's break 2a, the handler of `build.ts` line 591 that records no error, must also fail the test of B1, at the assertion of line 15, as well as the test of B28 item 2. Under that break the close settles at `closed`, which item 2(b) accepts, and which it may not anticipate by accepting `closing` before `session_closed` is written, so the run reaches that assertion.

B3. **Other existing tests.** Before the commit of B22, at the change of B22 with the changes of B1, the builder runs bare `bun test` once, under the builder prompt's THE LOAD and THE TEST RUNTIME, logged. If any test of the binding base other than the test of B1 fails, the build halts and reports each such test by file and name with its failure, before the commit; I rule on all of them at once; this is stricter than B33 and YOUR OWN DEFECTS, under which a failure your own change causes is yours to correct, and it holds for this run alone. This run is not the full run of THE FULL RUN AND THE GATES, which stays where it is.

B4. **The builder prompt's checks.** For M6, my builder prompt is read with B1 and with `DEC-20261212-01` B4:
1. THE WORK's rule that no other existing file gains an import admits the import of B1 item 2(a); EXISTING TESTS keeps the two files of B1 byte-identical but for the changes B1 allows;
2. in THE FULL RUN AND THE GATES, the files it lets M6 modify include the two files of B1; its exclude pathspec covers them; its list of modified test files may hold `test/phase3b/malformed-host.test.ts` besides the five of EXISTING TESTS; its check of each modified file's diff checks each of the two files against B1; and both its `git diff --name-status B HEAD` check of the files M6 adds and its check of files added under `apps/madbridge/src` admit `apps/madbridge/src/commands/host-facts.ts` besides at most one file under `apps/madbridge/src/tui/live/`;
3. for break 2a, the procedure for breaks runs both files that must catch it in one run, as log 238 ran them;
4. THE BUILD LOG's closing part and FINAL REPORT list the changes of B1 and the file of `DEC-20261212-01` B4 among the changes of existing files and the files added.

2. Before any command, report the model, the reasoning effort, the sandbox and approval settings your harness shows now and every MCP server it has loaded, recording a setting it does not show as not shown. If a sandbox, an approval setting or an MCP server differs from what FIRST of the builder prompt requires, stop and report; a change of model or effort is recorded and is not a stop. Then, from /Users/michaeldaley/builds/m6-r1, each logged with your next log numbers, continuing from 242: run (cd prompt && shasum -a 256 -c SHA256.txt), whose five lines must pass; shasum -a 256 prompt/DEC-20261212-01-host-facts-branch.md, which must print 72e5bb1c3a2133b81eea4997864ddf422f9b3caba30cffc4d0a8fd563e5d5236; and ls -A prompt, which must list exactly the same six entries as before. Then check, each logged: the governed build's --version prints codex-cli 0.167.0 as its last line; git -C tui rev-parse HEAD prints ec243635dc7bbb28e57114c97e9abaa650f7277a on build/3b-m6-r1, git -C tui rev-parse origin/main prints b8e39d52dcf85839332acfc612ebe8e6dcc109e5, and there is no stash; git -C tui status --porcelain --untracked-files=all lists exactly the same two modified and three untracked files as my second resume message, item 2, lists, with the same five SHA-256 values in the same order; pr/ holds exactly m6-halt-1-report.md, at 3c98ae82d4b40dfe45086108152f8987542d0ddfe4b70b9b55d5199ff4bd3d59, m6-halt-2-report.md, at b599371448d1342460c39df174502751fc978283f76a1de6a64e431c40929873, and m6-report.md, at b04c4cc125622629b9ece3096ab8649d071e4b3bb58e1799f6d5345549e0f80e; logs/ holds logs 001 to 241, each number once, but the sixty-seven numbers your three halt reports list as unused, the sixty-six my second resume message, item 2, lists and 237, with 240-third-halt-state.log at ab62e4685b0555b45ab1e4f03bc0a94bb41b74249db1907fbbbbfb0c8ffb960a and 241-third-halt-report.log at 620adb6bb4f588c3aba14c446c82c26a6c200621ff9b731210d8b219280bf950, and no other log but those of this message, from 242; evidence/ is empty; and the runtime check of THE TEST RUNTIME passes, written as my second resume message, item 4, says. Any difference is a stop. Then rename pr/m6-report.md, unchanged, to pr/m6-halt-3-report.md, in a logged command that shows its SHA-256 before and after, so that your final report can take the name DELIVERABLES gives it.

3. Then, before your first change for them, write your task detail for the changes of B1 of Addendum 3, the observation of its item 2(b) and why it is deterministic among it, into a log of its own by a logged command. Then make those changes in your worktree, before your first commit of R2. Run R2's tests at the changed code, test/phase3b/m6-termination.test.ts and test/phase3b/malformed-host.test.ts in one run, as log 238 ran them, under THE LOAD and THE TEST RUNTIME; that is a run at changed code, not the run of log 238 again unchanged. Then run bare bun test once, as B3 of Addendum 3 says, and stop and report as it says if any other test of the binding base fails. Then commit R2, the change of B22 with its tests, line 30 of test/phase3a/harness-separation.test.ts and the changes of B1, with a message that names B1 of Addendum 3. Then make break 2a, run both target files in one run, as log 238 ran them, under THE LOAD and THE TEST RUNTIME, where it must fail the test of B28 item 2 and the test of B1 as B2 of Addendum 3 says, restore and verify it as the procedure for breaks says, and go on with R3 and the rest as the builder prompt, DEC-20261212-01, my first and second resume messages and B4 of Addendum 3 order it.

4. The closing part of the build log records this halt, with your report of it, renamed pr/m6-halt-3-report.md, by its SHA-256; logs 238 to 241 by their SHA-256; Addendum 3 by its SHA-256; each change it allowed, with its diff; the log of your task detail of item 3 and the log of the run of its B3, by their SHA-256; and this message, which it quotes in full. Your final report and the pull request body list this halt, Addendum 3 and the two files changed under it among the deviations. This message is not placed in prompt/. The act that records M6's verdict records it by its SHA-256, as the transfer branch holds it.

5. Everything else is as the builder prompt, DEC-20261212-01 and my first and second resume messages say, read with Addendum 3.

Signed: Michael Daley, 2026-12-13
~~~~~

#### resume-m6-4-record-reader.md

Signed message as received, in full. SHA-256 3064be8061671ce5b816120848bb3ad8ba29c166317320bf430ca6984c616576.

~~~~~text
FOURTH RESUME MESSAGE OF M6: a message from the Founder to M6's builder session, session:codex/3b-m6-r1, under the builder prompt builder-prompt-m6-codex-macbook.md, SHA-256 e83adc1506ee0ab713a87ac6f1fba63bf4004c675ce81f3c560200611ef3b9f3, DEC-20261212-01, SHA-256 72e5bb1c3a2133b81eea4997864ddf422f9b3caba30cffc4d0a8fd563e5d5236, my first, second and third resume messages, resume-m6-1-host-facts.md, SHA-256 72ebf53afda8cd2577ab8c2d6f7769af5fe43a4e4825eb59247b75d58748ca1f, resume-m6-2-runtime-check.md, SHA-256 3e47007e1d7cb6b91a60c2795412974596bbf479804da1808537fdbdd7753a60, and resume-m6-3-closing.md, SHA-256 854e3ead0953ac5b320cb37db54af774d99850566b63be0b222d74a0b92a23a0, and Addendum 3 of DEC-20261210-01, SHA-256 c03f650ab551c8146179d41d4cb13dc94716096b13aecf331ccc8f0a65ae5151, as commit 40e89c896af3d8f19f83ee57cf1a3351cb514545 of the transfer branch of MADVenturesLLC/madventures-tui holds them, and under Addendum 4 of DEC-20261210-01, DEC-20261210-01-addendum-4-record-reader-and-rollback-race.md, SHA-256 ae43e5da5d5429f2f7cbae6997ec8891c03a4738c210c6c9f5e5d181d4a50f8e, which the transfer branch holds and your prompt/ does not.

1. Your halt is upheld. At your candidate commit fb08c6fce2516fd2a96bf9f15b894fcda1d8bfe9, the full run of log 436 ended 2,262 pass and 2 fail. The guard of test/phase3a/evidence-pipeline.test.ts line 935 refused start.ts, which reads a capability record as DEC-20261212-01 B3 requires and which B29 did not let you add to it; and the test "madv code 42 gives provider_error before activation" failed with ENOTCONN in a rollback path M6 did not change. Neither is treated as a defect of your work; this halt is not a verdict and adds no round. My ruling is Addendum 4 of DEC-20261210-01, which binds you from my signature. Its rulings B1 to B6 read in full:

B1. **The guard.** B29 also lets M6 change line 935 of `test/phase3a/evidence-pipeline.test.ts`, and nothing else in that file. The change makes the expected list `["apps/madbridge/src/commands/start.ts", "packages/storage/src/capability-store.ts", "packages/supervisor/src/preflight.ts"]`.
- **The commit:** the builder makes the change, runs that file alone at the change, and then commits it. The commit is its own, after the candidate commit, where YOUR OWN DEFECTS places a correction. Its message names B1 of this addendum, and the build log lists it with its diff.
- **Not a gate test:** that test is not a test that asserts the gate under B26 and YOUR OWN DEFECTS.
- **Not a weakening.** I rule that the change does not weaken the test:
  1. it still names every caller exactly;
  2. `start.ts` reads a record only to supply the `cli_version` of `DEC-20261212-01` B3, and that reading can only refuse a start;
  3. the rest of the test is unchanged: its order of probes, its refusals on identity and authentication, and its refusals of a missing, failing or ineligible record.

B2. **No other change for the guard.** If any other test fails because of the reader of `DEC-20261212-01` B3, the build halts and reports it.

B3. **The rollback failure: a measurement.** The failure of the test "madv code 42 gives provider_error before activation" in log 436 is treated as an unexplained failure of a test of the binding base, in code M6 did not change. Its path: `closeOfflineBuild` at `test/phase3b/offline.ts` line 73, then `rollbackBuild`, then the escalation at `packages/supervisor/src/build.ts` line 334, then `ENOTCONN` at `packages/broker/src/pty-host-supervisor.ts` line 487. It is not treated as a failure of M6's work. It is not a verdict, and it adds no round.

After the commit of B1, and before the next full run, the builder measures it:
1. **The runs:** after one logged wait under THE LOAD, and with the runtime check of THE TEST RUNTIME, the builder runs `packages/adapter-madv-surface/test/exit-causes.test.ts` alone at least twenty times, one run after another, in one logged command. That command records each run's summary lines and, for a failing run, its error lines. This is the form YOUR OWN DEFECTS gives for an intermittent failure.
2. **What they are:** these runs measure how often the failure occurs. They are not a rerun to obtain a pass. Their results do not clear the failure of log 436, which stands as recorded. `DEC-20261023-01` B5 is read so for these runs alone.
3. **A failure in them:** a failure of any test of that file with `ENOTCONN` on that path is recorded, is not a halt, and the runs continue. Any other failure halts as B33 says.
4. **What the build log records:** how many runs failed, whatever the count, which is neither a pass nor a halt.
5. **No base runs:** the files on that path are byte-identical to the binding base (log 438), but for `packages/supervisor/src/build.ts`, whose changes by M6 lie in `terminateLiveGovernedProcesses` alone, outside `rollbackBuild`. So no runs at the binding base are made.

B4. **The next full run, and the gates.** After B3, the full run of THE FULL RUN AND THE GATES runs at the head as that section says. B31 is unchanged: bare `bun test` must end with 0 fail.
1. If the full run or a gate fails only by tests of that file, with `ENOTCONN` on the path of B3, the build halts and reports the count of B3. I rule then.
2. Any other failure is as B33 and YOUR OWN DEFECTS say.

B5. **The builder prompt's checks.** For M6 my builder prompt is read with B1 to B4:
1. EXISTING TESTS keeps `test/phase3a/evidence-pipeline.test.ts` byte-identical, but for line 935 as B1 allows.
2. In THE FULL RUN AND THE GATES:
   - the files M6 may modify include that file, and the exclude pathspec covers it;
   - the list of modified test files may hold it, besides the five of EXISTING TESTS and the test of Addendum 3 B1;
   - its diff is checked against B1;
   - the order of the commits admits the commit of B1 after the candidate commit.
3. THE BUILD LOG's closing part and FINAL REPORT list the change of B1, the log of its run, the count of B3 and this halt.

B6. **Carried to M7's act.** The failure of B3, and the race I read in it, is carried as a finding to the act that commissions M7. The rollback writes a terminate command to a PTY host whose standard input may no longer be connected, and `send` tolerates `EPIPE` but rethrows `ENOTCONN`. This addendum changes no production file for it.

2. Before any command, report the model, the reasoning effort, the sandbox and approval settings your harness shows now and every MCP server it has loaded, recording a setting it does not show as not shown. If a sandbox, an approval setting or an MCP server differs from what FIRST of the builder prompt requires, stop and report; a change of model or effort is recorded and is not a stop. Then, from /Users/michaeldaley/builds/m6-r1, each logged with your next log numbers, continuing from 441: run (cd prompt && shasum -a 256 -c SHA256.txt), whose five lines must pass; shasum -a 256 prompt/DEC-20261212-01-host-facts-branch.md, which must print 72e5bb1c3a2133b81eea4997864ddf422f9b3caba30cffc4d0a8fd563e5d5236; and ls -A prompt, which must list exactly the same six entries as before. Then check, each logged: the governed build's --version prints codex-cli 0.167.0 as its last line; git -C tui rev-parse HEAD prints fb08c6fce2516fd2a96bf9f15b894fcda1d8bfe9 on build/3b-m6-r1, git -C tui rev-parse origin/main prints b8e39d52dcf85839332acfc612ebe8e6dcc109e5, git -C tui status --porcelain --untracked-files=all prints nothing, and there is no stash; pr/ holds exactly m6-halt-1-report.md, at 3c98ae82d4b40dfe45086108152f8987542d0ddfe4b70b9b55d5199ff4bd3d59, m6-halt-2-report.md, at b599371448d1342460c39df174502751fc978283f76a1de6a64e431c40929873, m6-halt-3-report.md, at b04c4cc125622629b9ece3096ab8649d071e4b3bb58e1799f6d5345549e0f80e, and m6-report.md, at 0137db10134e617ed6b90418f614e921c9c68614626b8d9496776e5e5f0c1b9d; logs/ holds logs 001 to 440, each number once, but the ninety-three numbers your four halt reports and log 439 list as unused, 027, 064, 071, 078, 083, 086 to 129, 161, 164, 167, 170, 173, 176, 179, 182, 185, 188, 191, 194, 197, 200, 203, 206, 209, 237, 265, 268, 272, 281, 287, 294, 301, 308, 314, 320, 326, 332, 354, 355, 356, 359, 369, 381, 384, 390, 402, 408, 414, 420, 426 and 435, with 439-fourth-halt-state.log at 1046fd6d8b517c29cf89c2ae6a44e1b3e5eda4a69b6169abf7211cec589cb05b and 440-fourth-halt-report.log at f237d50b3c313ce12184acd142420bfeed0f7f4af40d68fc591b49ae7d9d7bf1, and no other log but those of this message, from 441; evidence/ holds exactly SHA256.txt, at 2348cf8ee09409c81f1ef93c48b694a5369cf755785c3846d0477aee5766119f, close-active-drains.json, at 113cf9de9d7bf747e4dc6c1598ffb014e8776f12e8fbefa0e79ea6bb8672572c, terminator-iterator-close.json, at ea628f5aa84cf0d346c349dd0b73e3f4f17937e8dbde5394ee97830dbdc194e1, and terminator-stream-rejection.json, at 2bdccce1a853c9ee29bbd50c233f94161645c8cd51722bdf4878c2d86b5cfd5e, and its SHA256.txt passes; and the runtime check of THE TEST RUNTIME passes, written as my second resume message, item 4, says. Any difference is a stop. Then rename pr/m6-report.md, unchanged, to pr/m6-halt-4-report.md, in a logged command that shows its SHA-256 before and after, so that your final report can take the name DELIVERABLES gives it.

3. Then make the change of B1 of Addendum 4 in your worktree, run test/phase3a/evidence-pipeline.test.ts alone at that change under THE LOAD and THE TEST RUNTIME, logged, and then commit the change in its own commit, with a message that names B1 of Addendum 4. Then make the measurement of its B3, at that commit, as B3 says. Then the full run, the closing part of the build log, the gates of B31, the pull request's title and body and the final report, as the builder prompt, DEC-20261212-01, my first three resume messages and Addenda 3 and 4 order them; B4 of Addendum 4 governs a recurrence of the failure of its B3.

4. The closing part of the build log records this halt, with your report of it, renamed pr/m6-halt-4-report.md, by its SHA-256; logs 436 to 440 by their SHA-256; Addendum 4 by its SHA-256; the change of its B1, with its diff, and the logs of the run of item 3 at that change, by the SHA-256 of each, the wait's among them; the measurement of its B3, by the SHA-256 of each of its logs, the wait's among them, with the count of failed runs; and this message, which it quotes in full. Your final report and the pull request body list this halt, Addendum 4, the change of its B1, the failure of log 436 and the count of its B3 among the deviations. This message is not placed in prompt/. The act that records M6's verdict records it by its SHA-256, as the transfer branch holds it.

5. Everything else is as the builder prompt, DEC-20261212-01 and my first three resume messages say, read with Addenda 3 and 4.

Signed: Michael Daley, 2026-12-13
~~~~~

### Deliberate breaks and restoration

All quoted diffs have trailing whitespace removed. Full results and timing are in the cited logs.

The interrupted B24 item 1 check used the base build.ts. The first two files passed. The next wait was interrupted before Bun and the source was restored. The repeated check ran 17 files with 90 passing tests and no assertion failure. The late-launch test was then added to R4.

- 055-live-close-test-files.log, SHA-256 fc58edfe0e56d148385b7944484d6fa25f6b95b526925b98c4b18a2c0d21b3ef
- 075-break-41-diff.log, SHA-256 6c71a66fcddb564becc3f773a5748184f45e019b48acc4526f2440537e3e409f
- 076-break-41-runtime.log, SHA-256 5c82251861869dc5c858f20102d2e63f64a830bd55b12aaa57abaf22d9a9d647
- 077-break-41-termination-wait.log, SHA-256 5ce82d4e46ad368d4ce7675617554072649428bb9286ee23bf38ef8ed4deea93
- 079-break-41-termination-test.log, SHA-256 18dca5cbc9323deff0fda6bee6961914117fc4243d2e3f8eec93f07977df07f4
- 080-break-41-file-inventory.log, SHA-256 9e306ce234c1a6377a3f5ad5113eebf6a33836d009d3116d9e632407a1c87187
- 081-same-shell-logging.log, SHA-256 19bc675b0e7d58d73f510d592348f9d43f178fed9faf3f547250be9a9c17ca71
- 082-break-41-founder-close-wait.log, SHA-256 ed69e0da02fcf4dbf0e717e07466824a545eb1ebebc262b65b22e2d82f81b798
- 084-break-41-founder-close-test.log, SHA-256 830516b30adeda45341204e9ce9df104cb3c0f3bd05e831b7946bd244b675798
- 085-break-41-exit-causes-wait.log, SHA-256 c5a68175c4da0919df623ef6d40f8ba71b3b24e981273fc11d79a9453c0480b8
- 139-break-41-restore-and-state.log, SHA-256 eab0f047366046842229eb4c7565062281a574f7b814aa3699be53fc9c1561c2
- 158-repeat-break-41-diff.log, SHA-256 6579d7c198b8fcb74e9d59bc1b216db26b9ecb490082e4f5481547dee2d0c6cd
- 159-repeat-break-41-runtime.log, SHA-256 96a3b8aff7206e33289a86509d1a3dafa516c1a0122d8fe98730dd2d0d80d355
- 160-repeat-41-termination-wait.log, SHA-256 3cb85b3bf84c6bb82b88d2e25b2245d0c1de2feaf3d130474423671e325fec23
- 162-repeat-41-termination-test.log, SHA-256 49c98ce9de2071b2ee0ea89b6b3b6a0f240fb74e762a0552286958d3624a0517
- 163-repeat-41-founder-close-wait.log, SHA-256 873336f10d878365a36f318da1986f26d663d0008b835896ef6f63c9ca268f81
- 165-repeat-41-founder-close-test.log, SHA-256 79edc13bf3c3abf0fd6c5d226f8d1f589794213702f96dd6efd54fecd318f61b
- 166-repeat-41-exit-causes-wait.log, SHA-256 873336f10d878365a36f318da1986f26d663d0008b835896ef6f63c9ca268f81
- 168-repeat-41-exit-causes-test.log, SHA-256 6e0d0f3e4746e4b7ece88d9e63fd4b00ff8f3fb772763b4fcb4012416f63ecad
- 169-repeat-41-live-port-wait.log, SHA-256 18548ca827a3f4180b91c33758c486be8b359bb1223412448786882e463c91ef
- 171-repeat-41-live-port-test.log, SHA-256 0e50316c371af6be0cf23c1baf3a2983bf8c0e47fdabd77a355443c0e29c9a08
- 172-repeat-41-child-end-wait.log, SHA-256 18548ca827a3f4180b91c33758c486be8b359bb1223412448786882e463c91ef
- 174-repeat-41-child-end-test.log, SHA-256 d67441f5c300bc6ffcb3f71a27ef7f56c42fd6bd55be0fa88581a6200285b26b
- 175-repeat-41-composition-wait.log, SHA-256 222ab6bc351408e1dcfc830a6fa85f9ea73b1f82e54a4c5392b34b58a7964f0d
- 177-repeat-41-composition-test.log, SHA-256 83f597308e887f3c24e22eadf6da7f6199a0eb4dea913219aae31480cbbbb4d4
- 178-repeat-41-dispatch-wait.log, SHA-256 c2a2728634ee05b85ce9cdc9951943b4ff549d88346db839e97da88eb12123d3
- 180-repeat-41-dispatch-test.log, SHA-256 5b6e22ecb48cce9b7bda4c42c31b00a43d41db1fe3da7f62cab2b005de6ad955
- 181-repeat-41-pty-terminate-wait.log, SHA-256 6757a1b00050b2eb967ee03753371a9759b901a18e21d637a0245876a2f78d1f
- 183-repeat-41-pty-terminate-test.log, SHA-256 3b329b37df125083e5cfe6450db7938ab2692a4800d272dfd7c33a6317f8eb50
- 184-repeat-41-controls-wait.log, SHA-256 dc73bd8940749165a7c87f04819ef2cc73db2951cd8df607df37b89f61f76817
- 186-repeat-41-controls-test.log, SHA-256 c3a4ad9df2cf62d509e39af1b4751bb59ef39202cdeff9e22c8581ab95ca9808
- 187-repeat-41-findings-wait.log, SHA-256 dc73bd8940749165a7c87f04819ef2cc73db2951cd8df607df37b89f61f76817
- 189-repeat-41-findings-test.log, SHA-256 a4829ffa7f36c0f681e6d070b7defd302a44701fe22a7b456370e5d8f868095f
- 190-repeat-41-identity-wait.log, SHA-256 1a43913b6c3a3cfa9a32583080a75c596360831e4ba75d5c0f22222c843ec738
- 192-repeat-41-identity-test.log, SHA-256 19daad277791d365acd97a5b277ec7d4683087cede413213ed2131cab46e3d4a
- 193-repeat-41-results-wait.log, SHA-256 1a43913b6c3a3cfa9a32583080a75c596360831e4ba75d5c0f22222c843ec738
- 195-repeat-41-results-test.log, SHA-256 f8473962e4e952e3704008e1625152671b5c015aaa60e923aef2aae86e115327
- 196-repeat-41-malformed-wait.log, SHA-256 cb921ac3cd452f3cf8d57131413f715eef423ffb0c3ead2aea4ba9e86dc0d49c
- 198-repeat-41-malformed-test.log, SHA-256 90102bdab6a4bcb5b2784d3bffe57ad05ff5e106c9e880c256379f1c8981e166
- 199-repeat-41-producer-wait.log, SHA-256 cb921ac3cd452f3cf8d57131413f715eef423ffb0c3ead2aea4ba9e86dc0d49c
- 201-repeat-41-producer-test.log, SHA-256 c8c99626cf0dc132440b866dd1a3c514ebd8b0644fe21cb428685ea72327e896
- 202-repeat-41-frames-wait.log, SHA-256 26224efb8b2ed1102c7e4c49f806cc7658a6b9ea87cc79edb091e385412fd2dc
- 204-repeat-41-frames-test.log, SHA-256 bb07036bf4d3516bb3138a827a097628b7f827d2685aa9fb60d2f0dc95beec88
- 205-repeat-41-separation-wait.log, SHA-256 9cc5a6e382e0e6e3f4bd3d5e5fa077314bad48b2d393a4e96b8511adaa870674
- 207-repeat-41-separation-test.log, SHA-256 f69259b5e49c09fac759df1d728207becde2b923df2c5334740f77915489c557
- 208-repeat-41-usable-input-wait.log, SHA-256 9cc5a6e382e0e6e3f4bd3d5e5fa077314bad48b2d393a4e96b8511adaa870674
- 210-repeat-41-usable-input-test.log, SHA-256 e36f394d268c0511ff74fd57eff5a45db86b0cf2e35e5dcf1dd6f20d8b5e69c1
- 211-repeat-break-41-restore.log, SHA-256 2c2b3f56abef24db6413ced7a3e28d0e54a419878744d980b4080db40293d6a7

075-break-41-diff.log, SHA-256 6c71a66fcddb564becc3f773a5748184f45e019b48acc4526f2440537e3e409f

~~~~~text
Break 4.1: remove the late-launched group kill at the base build.ts and show the diff
12:11  9 users, load averages: 2.14 2.24 2.02
27:      at <anonymous> (/Users/michaeldaley/builds/m6-r1/tui/test/phase3b/m6-close-active.test.ts:7:41)
patching file 'packages/supervisor/src/build.ts'
diff --git a/packages/supervisor/src/build.ts b/packages/supervisor/src/build.ts
index 8c58faf..36e5556 100644
--- a/packages/supervisor/src/build.ts
+++ b/packages/supervisor/src/build.ts
@@ -584,7 +584,6 @@ export async function terminateLiveGovernedProcesses(
         if (fact.kind !== "launched") continue;
         pids.add(fact.childPid);
         groups.add(fact.pgid);
-        if (bypassed) killGroup();
       }
     };
     // A failed pump is terminal too. Neither stream outcome proves PID absence.
Exit status: 0
~~~~~

158-repeat-break-41-diff.log, SHA-256 6579d7c198b8fcb74e9d59bc1b216db26b9ecb490082e4f5481547dee2d0c6cd

~~~~~text
Repeat break 4.1 at the base digest and show its sole change
17:14  9 users, load averages: 2.22 1.81 1.71
6008fbf34221558b40698831460c34dd516c1580ce7d9cacc49d298b3c7f7287  tui/packages/supervisor/src/build.ts
diff --git a/packages/supervisor/src/build.ts b/packages/supervisor/src/build.ts
index 8c58faf..36e5556 100644
--- a/packages/supervisor/src/build.ts
+++ b/packages/supervisor/src/build.ts
@@ -584,7 +584,6 @@ export async function terminateLiveGovernedProcesses(
         if (fact.kind !== "launched") continue;
         pids.add(fact.childPid);
         groups.add(fact.pgid);
-        if (bypassed) killGroup();
       }
     };
     // A failed pump is terminal too. Neither stream outcome proves PID absence.
Exit status: 0
~~~~~

#### Break 1a

- 068-break-1a-diff.log, SHA-256 7498d30fa77c4aff1c09058c1c806c06bd3c2864779ac1b621279d12c78e4163
- 069-break-1a-runtime.log, SHA-256 c0a3a69feff31ddbcf4254ae529fbf42914811a1e189daea91de07e63f902ad7
- 070-break-1a-wait.log, SHA-256 7d392396e365b3ca4f6f281d52e2e4a79e2c7e4cf2a8cffb206ccf4d8f15d128
- 072-break-1a-test.log, SHA-256 30ed430202c8fcb42fac7cd4f20924cba4198bec9685688c038819b6ff796131
- 073-break-1a-restore.log, SHA-256 10115a06971af995a662342af28d7ced0f840bc6f6d915909ee9a0cd216a825e

~~~~~text
Break 1a: replace the closeActive all-settled wait with Promise.all and show the diff
12:09  9 users, load averages: 1.87 2.28 2.02
patching file 'apps/madbridge/src/tui/live/composition.ts'
diff --git a/apps/madbridge/src/tui/live/composition.ts b/apps/madbridge/src/tui/live/composition.ts
index d1ebb7f..63fc02c 100644
--- a/apps/madbridge/src/tui/live/composition.ts
+++ b/apps/madbridge/src/tui/live/composition.ts
@@ -51,7 +51,7 @@ export async function closeActive(state: PartialBuildState): Promise<void> {
     } finally {
       const controller = new AbortController();
       try {
-        const drained = Promise.allSettled(state.hosts.map(async host => {
+        const drained = Promise.all(state.hosts.map(async host => {
           for await (const _ of host.handle.facts()) { /* Drain until the host finishes. */ }
         }));
         let waitingForClosed = false;
Exit status: 0
~~~~~

072-break-1a-test.log, SHA-256 30ed430202c8fcb42fac7cd4f20924cba4198bec9685688c038819b6ff796131

~~~~~text
(lines omitted)
test/phase3b/m6-close-active.test.ts:
2 | import { observeAllHostDrains } from "./m6-close-observation";
3 |
4 | test("closeActive releases every resource after the last host stream settles despite a rejected peer", async () => {
5 |   const observation = await observeAllHostDrains();
6 |   expect(observation.outcome).not.toBe("ceiling");
7 |   expect(observation.beforePeerSettled).toEqual(["stream rejected"]);
                                            ^
error: expect(received).toEqual(expected)

  [
    "stream rejected",
+   "builder adapter",
+   "reviewer adapter",
+   "client",
+   "ledger",
  ]

- Expected  - 0
+ Received  + 4

      at <anonymous> (/Users/michaeldaley/builds/m6-r1/tui/test/phase3b/m6-close-active.test.ts:7:41)
(fail) closeActive releases every resource after the last host stream settles despite a rejected peer [11.75ms]
(lines omitted)
 0 pass
 1 fail
 2 expect() calls
Ran 1 test across 1 file. [29.00ms]
(lines omitted)
Exit status: 1
~~~~~

073-break-1a-restore.log, SHA-256 10115a06971af995a662342af28d7ced0f840bc6f6d915909ee9a0cd216a825e

~~~~~text
Confirm the break 1a guarded assertion failed, then restore and verify composition.ts
12:10  9 users, load averages: 1.63 2.17 1.99
27:      at <anonymous> (/Users/michaeldaley/builds/m6-r1/tui/test/phase3b/m6-close-active.test.ts:7:41)
28:(fail) closeActive releases every resource after the last host stream settles despite a rejected peer [11.75ms]
b3db5116edbbc4ab1730fca70dd9bd14d74f40fd4ad290000c7da9b4dd759056  - b3db5116edbbc4ab1730fca70dd9bd14d74f40fd4ad290000c7da9b4dd759056  tui/apps/madbridge/src/tui/live/composition.ts
Exit status: 0
~~~~~

#### Break 2a

- 278-break-2a-diff.log, SHA-256 b4cd6041b159e6f369a46f1705d8b899ae8c204f891239f2d804986bed0755d3
- 279-break-2a-runtime.log, SHA-256 636422e9904a39ef125ecccb45a61f0a3e2dd0a4c20d34dc2be192037511cae8
- 280-break-2a-wait.log, SHA-256 c4544d962653fd3fb87e26504fbf8e4955b948fc29d17d156c543b963ed7f4a6
- 282-break-2a-test.log, SHA-256 26fb5d9659280908b9a312c967d0b7028d107f638f9f024d0ac2222a3f8debee
- 283-break-2a-restore.log, SHA-256 7d9cf4a694c38c4cbe91acca4a0c4196468d1318cbdabe145aa901c63293d12a

~~~~~text
Break 2a: confirm prior break 1a and restore the old drain rejection handler in the worktree
14:40  9 users, load averages: 2.22 2.21 2.08
27:      at <anonymous> (/Users/michaeldaley/builds/m6-r1/tui/test/phase3b/m6-close-active.test.ts:7:41)
diff --git a/packages/supervisor/src/build.ts b/packages/supervisor/src/build.ts
index 58a5743..8c58faf 100644
--- a/packages/supervisor/src/build.ts
+++ b/packages/supervisor/src/build.ts
@@ -588,10 +588,7 @@ export async function terminateLiveGovernedProcesses(
       }
     };
     // A failed pump is terminal too. Neither stream outcome proves PID absence.
-    void drain().then(() => { ended = true; }, error => {
-      errors.push(error);
-      ended = true;
-    });
+    void drain().then(() => { ended = true; }, () => { ended = true; });
     const pgid = child?.pgid ?? 0;
     let delegated = false;
     try {
Exit status: 0
~~~~~

282-break-2a-test.log, SHA-256 26fb5d9659280908b9a312c967d0b7028d107f638f9f024d0ac2222a3f8debee

~~~~~text
(lines omitted)
test/phase3b/m6-termination.test.ts:
1 | import { expect, test } from "bun:test";
2 | import { observeFailedDrain } from "./m6-termination-observation";
3 |
4 | test("the live terminator rejects a failed fact stream after its processes exit", async () => {
5 |   const observed = await observeFailedDrain("direct");
6 |   expect(observed.outcome).toBe("Synthetic fact stream rejection.");
                               ^
error: expect(received).toBe(expected)

Expected: "Synthetic fact stream rejection."
Received: "returned"

      at <anonymous> (/Users/michaeldaley/builds/m6-r1/tui/test/phase3b/m6-termination.test.ts:6:28)
(fail) the live terminator rejects a failed fact stream after its processes exit [269.63ms]
 8 |     .toEqual(["launched", "process exited", "fact stream rejected"]);
 9 | }, 10_000);
10 |
11 | test("a failed fact stream leaves founder close at durable session_closing", async () => {
12 |   const observed = await observeFailedDrain("founder");
13 |   expect(observed.outcome).toBe("Synthetic fact stream rejection.");
                                ^
error: expect(received).toBe(expected)

Expected: "Synthetic fact stream rejection."
Received: "returned"

      at <anonymous> (/Users/michaeldaley/builds/m6-r1/tui/test/phase3b/m6-termination.test.ts:13:28)
(fail) a failed fact stream leaves founder close at durable session_closing [292.95ms]
(lines omitted)
test/phase3b/malformed-host.test.ts:
10 |       expect(result.decodeError).toBe(fault === "payload"
11 |         ? "MalformedFrameError: ready carries no payload" : "MalformedFrameError: unknown fact tag 255");
12 |       expect(result.cause).toBe(surface + (surface === "claude-code" ? " attestation_malformed" : " identity_mismatch"));
13 |       if (surface === "madv-surface") expect(result.parserReason).toBe("malformed_stream");
14 |       expect(result.interruptions).toEqual(["identity_mismatch"]);
15 |       expect(result.endPhase).toBe("closing");
                                   ^
error: expect(received).toBe(expected)

Expected: "closing"
Received: "closed"

      at <anonymous> (/Users/michaeldaley/builds/m6-r1/tui/test/phase3b/malformed-host.test.ts:15:31)
(fail) malformed payloads and unknown tags interrupt each live monitor without client bytes [412.55ms]
(lines omitted)
 0 pass
 3 fail
 7 expect() calls
Ran 3 tests across 2 files. [993.00ms]
(lines omitted)
Exit status: 1
~~~~~

283-break-2a-restore.log, SHA-256 7d9cf4a694c38c4cbe91acca4a0c4196468d1318cbdabe145aa901c63293d12a

~~~~~text
Verify the three guarded break 2a assertions and restore committed build.ts
14:45  9 users, load averages: 1.82 2.02 2.03
38:      at <anonymous> (/Users/michaeldaley/builds/m6-r1/tui/test/phase3b/m6-termination.test.ts:6:28)
52:      at <anonymous> (/Users/michaeldaley/builds/m6-r1/tui/test/phase3b/m6-termination.test.ts:13:28)
68:      at <anonymous> (/Users/michaeldaley/builds/m6-r1/tui/test/phase3b/malformed-host.test.ts:15:31)
c66967631900251b96cce3aa398de294679ef71f7984f6c86d849701e1976799  -
c66967631900251b96cce3aa398de294679ef71f7984f6c86d849701e1976799  tui/packages/supervisor/src/build.ts
Exit status: 0
~~~~~

#### Break 3a

- 291-break-3a-diff.log, SHA-256 3198bc59a7e0c1af7cb42f64625810e9ddfc785816726322fd01800d545c9e7e
- 292-break-3a-runtime.log, SHA-256 45da20f18949577bd598488604e47ca3c21c65beb8f0016a856910ad8ff247db
- 293-break-3a-wait.log, SHA-256 27f4e0d5669b54344fcfdcff0bd8a1bae16b2c8d74d0b34f94a32769800552a4
- 295-break-3a-test.log, SHA-256 1cb8bed9fe2e94d8e9d00b4bb64fc5962229a8178cd5c9d3e33c7657ebb16959
- 296-break-3a-restore.log, SHA-256 31b1ae90339fe47e2e855c74a62fc8a7eec4677324ee5a4333196e1fcac21cbf

~~~~~text
Break 3a: remove the iterator return request and show the diff
14:48  9 users, load averages: 1.91 1.91 1.98
38:      at <anonymous> (/Users/michaeldaley/builds/m6-r1/tui/test/phase3b/m6-termination.test.ts:6:28)
52:      at <anonymous> (/Users/michaeldaley/builds/m6-r1/tui/test/phase3b/m6-termination.test.ts:13:28)
68:      at <anonymous> (/Users/michaeldaley/builds/m6-r1/tui/test/phase3b/malformed-host.test.ts:15:31)
diff --git a/packages/supervisor/src/build.ts b/packages/supervisor/src/build.ts
index 9537be4..c85ea5a 100644
--- a/packages/supervisor/src/build.ts
+++ b/packages/supervisor/src/build.ts
@@ -616,11 +616,6 @@ export async function terminateLiveGovernedProcesses(
     }
     // A delegated ladder that exhausted its completion bound permits bypass.
     bypassed = true;
-    if (!ended) {
-      // A pending read can delay the generator's return beyond containment.
-      try { void facts?.return?.().catch(() => {}); }
-      catch { /* Preserve the containment error at the bound. */ }
-    }
     if (delegated) {
       try { await escalateWedgedHost(host.handle, pgid, host.hostPid); }
       catch (error) { errors.push(error); }
Exit status: 0
~~~~~

295-break-3a-test.log, SHA-256 1cb8bed9fe2e94d8e9d00b4bb64fc5962229a8178cd5c9d3e33c7657ebb16959

~~~~~text
(lines omitted)
test/phase3b/m6-iterator-close.test.ts:
4 |
5 | test("the live terminator requests its pending drain close once at the bound without awaiting it", async () => {
6 |   const observation = await observeBoundedIteratorClose();
7 |   expect(observation.outcome).toBe("live host containment incomplete");
8 |   expect(observation.iterators).toBe(1);
9 |   expect(observation.requestedAt).toHaveLength(1);
                                      ^
error: expect(received).toHaveLength(expected)

Expected length: 1
Received length: 0

      at <anonymous> (/Users/michaeldaley/builds/m6-r1/tui/test/phase3b/m6-iterator-close.test.ts:9:35)
(fail) the live terminator requests its pending drain close once at the bound without awaiting it [5021.73ms]
(lines omitted)
 0 pass
 1 fail
 3 expect() calls
Ran 1 test across 1 file. [5.04s]
(lines omitted)
Exit status: 1
~~~~~

296-break-3a-restore.log, SHA-256 31b1ae90339fe47e2e855c74a62fc8a7eec4677324ee5a4333196e1fcac21cbf

~~~~~text
Verify break 3a failed at the count assertion and restore build.ts
14:53  9 users, load averages: 1.73 1.94 1.97
38:      at <anonymous> (/Users/michaeldaley/builds/m6-r1/tui/test/phase3b/m6-iterator-close.test.ts:9:35)
210ba11211e152c6de15ba6210e3a39a464e1e2166072fa6f697de18b989854f  -
210ba11211e152c6de15ba6210e3a39a464e1e2166072fa6f697de18b989854f  tui/packages/supervisor/src/build.ts
Exit status: 0
~~~~~

#### Break 4.1

- 305-r4-break-41-diff.log, SHA-256 39fad9cc534dd2d929a7c9343b9def29f9527a3365b39067581abe752658d08f
- 306-r4-break-41-runtime.log, SHA-256 ae83230d6851042decd3c0a96e78b6f15dbe8827f13b43c92db67660e2010db6
- 307-r4-break-41-wait.log, SHA-256 8c5a39f59ec862888316cd663340fba3d8e895c794013183b544a7328abba64b
- 309-r4-break-41-test.log, SHA-256 91d9857bd38f0065141a7a5708ac5f1feedcdfd0738a14d292d0df55b5def605
- 310-r4-break-41-restore.log, SHA-256 c5068ed746f73bb3b52b7813762c91cf886bb98520cd0fcfefbe8e15c219c3ec

~~~~~text
Break 4.1: remove the group kill on late launched facts
14:57  9 users, load averages: 1.69 1.93 1.97
38:      at <anonymous> (/Users/michaeldaley/builds/m6-r1/tui/test/phase3b/m6-iterator-close.test.ts:9:35)
diff --git a/packages/supervisor/src/build.ts b/packages/supervisor/src/build.ts
index 9537be4..2cd505c 100644
--- a/packages/supervisor/src/build.ts
+++ b/packages/supervisor/src/build.ts
@@ -586,7 +586,6 @@ export async function terminateLiveGovernedProcesses(
         if (fact.kind !== "launched") continue;
         pids.add(fact.childPid);
         groups.add(fact.pgid);
-        if (bypassed) killGroup();
       }
     };
     // A failed pump is terminal too. Neither stream outcome proves PID absence.
Exit status: 0
~~~~~

309-r4-break-41-test.log, SHA-256 91d9857bd38f0065141a7a5708ac5f1feedcdfd0738a14d292d0df55b5def605

~~~~~text
(lines omitted)
test/phase3b/m6-findings.test.ts:
3 | import { observeLateLaunchedGroup, observePausedPtyRefusal, observeThrowingSecondEscalation } from "./m6-finding-observations";
4 |
5 | test("late launched facts after escalation bypass kill the reported process group", async () => {
6 |   const result = await observeLateLaunchedGroup();
7 |   expect(result.outcome).toBe("live host containment failed");
8 |   expect(result.order).toEqual(["killPgid", "launched", "killPgid"]);
                           ^
error: expect(received).toEqual(expected)

  [
    "killPgid",
    "launched",
-   "killPgid",
  ]

- Expected  - 1
+ Received  + 0

      at <anonymous> (/Users/michaeldaley/builds/m6-r1/tui/test/phase3b/m6-findings.test.ts:8:24)
(fail) late launched facts after escalation bypass kill the reported process group [27.15ms]
(pass) closeActive rethrows adapter disconnect failure after client and ledger release [8.39ms]
(pass) a throwing second escalation still attempts the group kill and rejects at the outer bound [5086.44ms]
(pass) the in-process founder client refuses legal PTY termination in active and paused [10.41ms]
(pass) the live founder client refuses legal PTY termination in active and paused [6.43ms]
(lines omitted)
 4 pass
 1 fail
 10 expect() calls
Ran 5 tests across 1 file. [5.15s]
(lines omitted)
Exit status: 1
~~~~~

310-r4-break-41-restore.log, SHA-256 c5068ed746f73bb3b52b7813762c91cf886bb98520cd0fcfefbe8e15c219c3ec

~~~~~text
Confirm the guarded assertion and result counts, then restore the committed source
14:59  9 users, load averages: 1.56 1.83 1.92
      at <anonymous> (/Users/michaeldaley/builds/m6-r1/tui/test/phase3b/m6-findings.test.ts:8:24)
 4 pass
 1 fail
210ba11211e152c6de15ba6210e3a39a464e1e2166072fa6f697de18b989854f  -
210ba11211e152c6de15ba6210e3a39a464e1e2166072fa6f697de18b989854f  tui/packages/supervisor/src/build.ts
Exit status: 0
~~~~~

#### Break 4.2

- 311-r4-break-42-diff.log, SHA-256 1d4e01ddb0549115d83f988a4a0bd42a4b3b56f8acefc1f9c83a0b284c7df895
- 312-r4-break-42-runtime.log, SHA-256 9cd3f59f38d7fbd533ecce7856e04bfa31839e99632b51287701397795c8f769
- 313-r4-break-42-wait.log, SHA-256 9f819d1819ab3a8d24f4cdc3658395239660272342e9285419fe103f1224c225
- 315-r4-break-42-test.log, SHA-256 aa19830a46f2d757fc8c2394fb482afc3ce788729e2ce9081faa69baffaeef7e
- 316-r4-break-42-restore.log, SHA-256 88e52cc2c0e3e5d1c3b96d3d874c831cd587db67969d296bfccadfab3569446e

~~~~~text
Apply break 4.2 to apps/madbridge/src/tui/live/composition.ts and show the diff
14:59  9 users, load averages: 2.08 1.94 1.96
diff --git a/apps/madbridge/src/tui/live/composition.ts b/apps/madbridge/src/tui/live/composition.ts
index d1ebb7f..21c70c4 100644
--- a/apps/madbridge/src/tui/live/composition.ts
+++ b/apps/madbridge/src/tui/live/composition.ts
@@ -80,7 +80,6 @@ export async function closeActive(state: PartialBuildState): Promise<void> {
   } finally {
     const releases = await Promise.allSettled(state.adapters.map(async adapter => adapter.disconnect()));
     try { await state.client?.close(); } finally { state.ledger?.close(); }
-    for (const release of releases) if (release.status === "rejected") throw release.reason;
   }
 }

Exit status: 0
~~~~~

315-r4-break-42-test.log, SHA-256 aa19830a46f2d757fc8c2394fb482afc3ce788729e2ce9081faa69baffaeef7e

~~~~~text
(lines omitted)
(pass) late launched facts after escalation bypass kill the reported process group [27.37ms]
 9 | }, 10_000);
10 |
11 | test("closeActive rethrows adapter disconnect failure after client and ledger release", async () => {
12 |   const result = await observeAllHostDrains("adapter");
13 |   expect(result.order).toEqual(["stream settled", "peer settled", "builder adapter", "reviewer adapter", "client", "ledger"]);
14 |   expect(result.outcome).toBe("Synthetic adapter disconnect failure.");
                              ^
error: expect(received).toBe(expected)

Expected: "Synthetic adapter disconnect failure."
Received: "returned"

      at <anonymous> (/Users/michaeldaley/builds/m6-r1/tui/test/phase3b/m6-findings.test.ts:14:26)
(fail) closeActive rethrows adapter disconnect failure after client and ledger release [9.15ms]
(pass) a throwing second escalation still attempts the group kill and rejects at the outer bound [5088.82ms]
(pass) the in-process founder client refuses legal PTY termination in active and paused [23.59ms]
(pass) the live founder client refuses legal PTY termination in active and paused [7.11ms]
(lines omitted)
 4 pass
 1 fail
 10 expect() calls
Ran 5 tests across 1 file. [5.17s]
(lines omitted)
Exit status: 1
~~~~~

316-r4-break-42-restore.log, SHA-256 88e52cc2c0e3e5d1c3b96d3d874c831cd587db67969d296bfccadfab3569446e

~~~~~text
Confirm the guarded assertion and result counts, then restore the committed source
15:01  9 users, load averages: 1.79 1.87 1.93
      at <anonymous> (/Users/michaeldaley/builds/m6-r1/tui/test/phase3b/m6-findings.test.ts:14:26)
 4 pass
 1 fail
b3db5116edbbc4ab1730fca70dd9bd14d74f40fd4ad290000c7da9b4dd759056  -
b3db5116edbbc4ab1730fca70dd9bd14d74f40fd4ad290000c7da9b4dd759056  tui/apps/madbridge/src/tui/live/composition.ts
Exit status: 0
~~~~~

#### Break 4.3

- 317-r4-break-43-diff.log, SHA-256 3019429efdc10cde7d65de5f14dc112149d79fb066789dc3dafcb905d683125e
- 318-r4-break-43-runtime.log, SHA-256 1b5c4735072751a31d0c08273b0c74e431b2c0b47d6119bdd9e57e273ed4f75b
- 319-r4-break-43-wait.log, SHA-256 7dc2a85b8a79e427e80bb7851e3ab491a4f32dd639dfbd4c742efcf39e3f1de7
- 321-r4-break-43-test.log, SHA-256 7ff1bf0ec9eeb530664b8e628ff0168745a1da7e4b165ac72bce625608d3a336
- 322-r4-break-43-restore.log, SHA-256 a9c8a0efefb9036cec72c463f32a894fd5db917a5978b48173988f39e9fe4a42

~~~~~text
Apply break 4.3 to packages/supervisor/src/build.ts and show the diff
15:01  9 users, load averages: 1.79 1.87 1.93
diff --git a/packages/supervisor/src/build.ts b/packages/supervisor/src/build.ts
index 9537be4..4b19bd0 100644
--- a/packages/supervisor/src/build.ts
+++ b/packages/supervisor/src/build.ts
@@ -622,8 +622,7 @@ export async function terminateLiveGovernedProcesses(
       catch { /* Preserve the containment error at the bound. */ }
     }
     if (delegated) {
-      try { await escalateWedgedHost(host.handle, pgid, host.hostPid); }
-      catch (error) { errors.push(error); }
+      await escalateWedgedHost(host.handle, pgid, host.hostPid);
     }
     killGroup();
     throw incomplete;
Exit status: 0
~~~~~

321-r4-break-43-test.log, SHA-256 7ff1bf0ec9eeb530664b8e628ff0168745a1da7e4b165ac72bce625608d3a336

~~~~~text
(lines omitted)
(pass) late launched facts after escalation bypass kill the reported process group [27.70ms]
(pass) closeActive rethrows adapter disconnect failure after client and ledger release [9.43ms]
16 |
17 | test("a throwing second escalation still attempts the group kill and rejects at the outer bound", async () => {
18 |   const result = await observeThrowingSecondEscalation();
19 |   expect(result.elapsed).toBeGreaterThanOrEqual(5000);
20 |   expect(result.elapsed).toBeLessThan(M6_CLOSE_CEILING_MS);
21 |   expect(result.order.filter(call => call === "killPgid")).toHaveLength(2);
                                                                ^
error: expect(received).toHaveLength(expected)

Expected length: 2
Received length: 1

      at <anonymous> (/Users/michaeldaley/builds/m6-r1/tui/test/phase3b/m6-findings.test.ts:21:60)
(fail) a throwing second escalation still attempts the group kill and rejects at the outer bound [5084.20ms]
(pass) the in-process founder client refuses legal PTY termination in active and paused [5.84ms]
(pass) the live founder client refuses legal PTY termination in active and paused [4.25ms]
(lines omitted)
 4 pass
 1 fail
 9 expect() calls
Ran 5 tests across 1 file. [5.15s]
(lines omitted)
Exit status: 1
~~~~~

322-r4-break-43-restore.log, SHA-256 a9c8a0efefb9036cec72c463f32a894fd5db917a5978b48173988f39e9fe4a42

~~~~~text
Confirm the guarded assertion and result counts, then restore the committed source
15:35  9 users, load averages: 3.86 2.38 2.12
      at <anonymous> (/Users/michaeldaley/builds/m6-r1/tui/test/phase3b/m6-findings.test.ts:21:60)
 4 pass
 1 fail
210ba11211e152c6de15ba6210e3a39a464e1e2166072fa6f697de18b989854f  -
210ba11211e152c6de15ba6210e3a39a464e1e2166072fa6f697de18b989854f  tui/packages/supervisor/src/build.ts
Exit status: 0
~~~~~

#### Break 4.4

- 323-r4-break-44-diff.log, SHA-256 497fb5b832a88500107b5fa15e5a41bd871da2f99727adca250080a201097fba
- 324-r4-break-44-runtime.log, SHA-256 92d8f61a3717281262d095eba529151ac80449f63f2e548eb4133400c186c41f
- 325-r4-break-44-wait.log, SHA-256 e552e678e61af3ddc4a2b4db5b17e3e43cc8e32e4db9fc58a7bd9f9231491c28
- 327-r4-break-44-test.log, SHA-256 ab618cbca9d9da91efe4eeceb3b9991c161eba7748ac3129c100af66d865668d
- 328-r4-break-44-restore.log, SHA-256 70063755cdcee52b67f20d27b3613b57ce94a306d8db7eca9d444386332d8f24

~~~~~text
Apply break 4.4 to packages/broker/src/in-process-client.ts and show the diff
15:35  9 users, load averages: 3.86 2.38 2.12
diff --git a/packages/broker/src/in-process-client.ts b/packages/broker/src/in-process-client.ts
index 7b87ef8..d838969 100644
--- a/packages/broker/src/in-process-client.ts
+++ b/packages/broker/src/in-process-client.ts
@@ -383,6 +383,7 @@ function bindClient(broker: RuntimeBroker, principal: ClientPrincipal, bridges?:
     }
     switch (captured.kind) {
       case "pty_terminate":
+        if (snapshot.phase === "paused") return { ok: true, commandId, acceptedSnapshotSeq: deliveredSeq };
         return { ok: false, commandId, error: "invariant_failure", detail: "pty termination unavailable" };
       case "approval_resolve": {
         if (!snapshot.pendingApprovals.some(approval => approval.id === captured.approvalId)) {
Exit status: 0
~~~~~

327-r4-break-44-test.log, SHA-256 ab618cbca9d9da91efe4eeceb3b9991c161eba7748ac3129c100af66d865668d

~~~~~text
(lines omitted)
(pass) late launched facts after escalation bypass kill the reported process group [26.42ms]
(pass) closeActive rethrows adapter disconnect failure after client and ledger release [8.34ms]
(pass) a throwing second escalation still attempts the group kill and rejects at the outer bound [5088.98ms]
23 | }, 10_000);
24 |
25 | for (const kind of ["in-process", "live"] as const) {
26 |   test(`the ${kind} founder client refuses legal PTY termination in active and paused`, async () => {
27 |     const observations = await observePausedPtyRefusal(kind);
28 |     expect(observations).toEqual(["active", "paused"].map(phase => ({
                              ^
error: expect(received).toEqual(expected)

  [
    {
      "frames": [],
      "phaseAfter": "active",
      "phaseBefore": "active",
      "result": {
        "commandId": "offline-active",
        "detail": "pty termination unavailable",
        "error": "invariant_failure",
        "ok": false,
      },
      "unchangedRows": true,
    },
    {
      "frames": [],
      "phaseAfter": "paused",
      "phaseBefore": "paused",
      "result": {
+       "acceptedSnapshotSeq": 3,
        "commandId": "offline-paused",
-       "detail": "pty termination unavailable",
-       "error": "invariant_failure",
-       "ok": false,
+       "ok": true,
      },
      "unchangedRows": true,
    },
  ]

- Expected  - 3
+ Received  + 2

      at <anonymous> (/Users/michaeldaley/builds/m6-r1/tui/test/phase3b/m6-findings.test.ts:28:26)
(fail) the in-process founder client refuses legal PTY termination in active and paused [9.59ms]
23 | }, 10_000);
24 |
25 | for (const kind of ["in-process", "live"] as const) {
26 |   test(`the ${kind} founder client refuses legal PTY termination in active and paused`, async () => {
27 |     const observations = await observePausedPtyRefusal(kind);
28 |     expect(observations).toEqual(["active", "paused"].map(phase => ({
                              ^
error: expect(received).toEqual(expected)

  [
    {
      "frames": [],
      "phaseAfter": "active",
      "phaseBefore": "active",
      "result": {
        "commandId": "offline-active",
        "detail": "pty termination unavailable",
        "error": "invariant_failure",
        "ok": false,
      },
      "unchangedRows": true,
    },
    {
      "frames": [],
      "phaseAfter": "paused",
      "phaseBefore": "paused",
      "result": {
+       "acceptedSnapshotSeq": 3,
        "commandId": "offline-paused",
-       "detail": "pty termination unavailable",
-       "error": "invariant_failure",
-       "ok": false,
+       "ok": true,
      },
      "unchangedRows": true,
    },
  ]

- Expected  - 3
+ Received  + 2

      at <anonymous> (/Users/michaeldaley/builds/m6-r1/tui/test/phase3b/m6-findings.test.ts:28:26)
(fail) the live founder client refuses legal PTY termination in active and paused [4.20ms]
(lines omitted)
 3 pass
 2 fail
 10 expect() calls
Ran 5 tests across 1 file. [5.15s]
(lines omitted)
Exit status: 1
~~~~~

328-r4-break-44-restore.log, SHA-256 70063755cdcee52b67f20d27b3613b57ce94a306d8db7eca9d444386332d8f24

~~~~~text
Confirm the guarded assertion and result counts, then restore the committed source
15:39  9 users, load averages: 1.60 2.03 2.03
      at <anonymous> (/Users/michaeldaley/builds/m6-r1/tui/test/phase3b/m6-findings.test.ts:28:26)
      at <anonymous> (/Users/michaeldaley/builds/m6-r1/tui/test/phase3b/m6-findings.test.ts:28:26)
 3 pass
 2 fail
92788b825a891d447f7c8e7f32387e759c3a9c593eafa05e784bf9587cae67c9  -
92788b825a891d447f7c8e7f32387e759c3a9c593eafa05e784bf9587cae67c9  tui/packages/broker/src/in-process-client.ts
Exit status: 0
~~~~~

#### Break 5a

- 378-break-5a-diff.log, SHA-256 bd846e84c6e98b963ec835ffd2b6c980a5ff9ff1db4f939437ffdc29cf3726f7
- 379-break-5a-runtime.log, SHA-256 274a9e46f81c2b544ae4f9ad7f079df6a3fe0ea9cac323074c75c0e469970812
- 380-break-5a-architecture-wait.log, SHA-256 a4188d2a4214c79c9f5f3db274680606a408f69976ac59e24d6afd361a47652b
- 382-break-5a-architecture.log, SHA-256 184a46b4ee31cca0c367886d5d97c4493a4b30b12b7747329500f42b3f615867
- 383-break-5a-m4-wait.log, SHA-256 1d8c7ab16e07bea2be0f6b97f3e8b32fe96a391bef9bbe116fc78f26447069bc
- 385-break-5a-m4.log, SHA-256 3d87a38dd9e5d338f65ca533eb04bbd670fdf661bfd74962214b24825dd92dc1
- 386-break-5a-restore.log, SHA-256 27101ef6831c782356c0aef49fc42474f91edc6ee15ee32c3cd80992f626fea5

~~~~~text
Command: apply break 5a by restoring exactly the base start placeholder
16:36  9 users, load averages: 1.87 2.09 1.84
768083737e6890a3335ada367577e191d0e330386f06a9ed1a63a19afc79fa49  tui/apps/madbridge/src/commands/start.ts
diff --git a/apps/madbridge/src/commands/start.ts b/apps/madbridge/src/commands/start.ts
index cb767f7..fe64446 100644
--- a/apps/madbridge/src/commands/start.ts
+++ b/apps/madbridge/src/commands/start.ts
@@ -1,157 +1,28 @@
-import { accessSync, closeSync, constants, fstatSync, openSync, readFileSync, realpathSync, statSync } from "node:fs";
-import { userInfo } from "node:os";
-import { isAbsolute, join, resolve } from "node:path";
-import { ADAPTER_REGISTRY, parseTaskEnvelope, type ObservedSurfaceFacts, type SurfaceId } from "@madventures/protocol";
-import { proposeStorageRoot, readCapabilityRecords } from "@madventures/storage";
-import { composeLiveSession } from "../tui/live/composition";
-import { HostFactError, observeHostFacts } from "./host-facts";
-import type { CommandFlags, CommandContext, CommandResult } from "./types";
-
-const requiredFlags = ["envelope", "repository-root", "worktree", "working-directory", "config-folder", "managed-folder", "approved-path"] as const;
-const folderFlags = ["repository-root", "worktree", "working-directory", "config-folder", "managed-folder"] as const;
-type StartFailure = "start_argument_missing" | "start_argument_invalid" | "start_envelope_invalid" | "start_folder_invalid"
-  | "start_host_facts_unavailable" | "start_executable_unresolved" | "start_capability_record_unavailable"
-  | "start_capability_record_mismatch" | "start_storage_root_invalid" | "start_component_failed";
-
-function cleanAbsolute(path: string): boolean {
-  return isAbsolute(path) && resolve(path) === path && !path.includes("\0");
-}
-
-function readEnvelope(path: string) {
-  const fd = openSync(path, constants.O_RDONLY | constants.O_NONBLOCK);
-  try {
-    if (!fstatSync(fd).isFile()) throw new Error("expected an envelope file");
-    return parseTaskEnvelope(JSON.parse(readFileSync(fd, "utf8")));
-  } finally { closeSync(fd); }
-}
-
-function directory(path: string): string {
-  const target = realpathSync(path);
-  if (!statSync(target).isDirectory()) throw new Error("expected a folder");
-  accessSync(target, constants.R_OK | constants.X_OK);
-  return target;
-}
+// apps/madbridge/src/commands/start.ts
+// start — the Phase 3A production gate (spec section 4.2).
+//
+// Production `start` contains no path to the live runtime. It is a constant:
+// no flag, positional argument, environment variable, debug branch, dynamic
+// import, or alternate argument path reaches a runtime, and the command
+// performs no filesystem inspection and imports no runtime module.
+//
+// Removing this gate is a Phase 3B certification event, not an incidental
+// edit. See spec section 4.2 for the evidence the certification commit cites.

-function executableDigest(approvedPath: string, executable: string): string | undefined {
-  let found: string | undefined;
-  for (const entry of approvedPath.split(":")) {
-    try {
-      const path = realpathSync(join(entry, executable));
-      if (!isAbsolute(path) || !statSync(path).isFile()) continue;
-      accessSync(path, constants.X_OK);
-      found = path;
-      break;
-    } catch { /* Search only the approved PATH. */ }
-  }
-  if (found !== undefined) return new Bun.CryptoHasher("sha256").update(readFileSync(found)).digest("hex");
-}
-
-export async function startCommand(flags: CommandFlags, ctx: CommandContext): Promise<CommandResult> {
-  const fail = (error: StartFailure, component: string, exitCode = 78): CommandResult => ctx.json
-    ? { exitCode, stdout: JSON.stringify({ ok: false, error, component }), stderr: "" }
-    : { exitCode, stdout: "", stderr: `Start failed (${error}): ${component}.\n` };
-  const paths = new Map<string, string>();
-  for (const key of requiredFlags) {
-    if (!Object.hasOwn(flags, key)) return fail("start_argument_missing", key);
-    const value = flags[key];
-    if (typeof value !== "string" || !(key === "approved-path" ? value.split(":") : [value]).every(cleanAbsolute)) {
-      return fail("start_argument_invalid", key);
-    }
-    paths.set(key, value);
-  }
-  const allowedFlags = new Set<string>([...requiredFlags, "json"]);
-  if (Object.keys(flags).some(key => !allowedFlags.has(key)) || (Object.hasOwn(flags, "json") && flags.json !== true)) {
-    return fail("start_argument_invalid", "options");
-  }
-
-  let envelope;
-  try { envelope = readEnvelope(paths.get("envelope")!); }
-  catch { return fail("start_envelope_invalid", "envelope"); }
-  for (const key of folderFlags) {
-    try { paths.set(key, directory(paths.get(key)!)); }
-    catch { return fail("start_folder_invalid", key); }
-  }
-  const approvedPath = paths.get("approved-path")!;
-  try { for (const entry of approvedPath.split(":")) directory(entry); }
-  catch { return fail("start_folder_invalid", "approved-path"); }
-  const repositoryRoot = paths.get("repository-root")!;
-  const worktree = paths.get("worktree")!;
-  const workingDirectory = paths.get("working-directory")!;
-  const configFolder = paths.get("config-folder")!;
-  const managedFolder = paths.get("managed-folder")!;
+import type { CommandFlags, CommandContext, CommandResult } from "./types";

-  const ambient = process.env;
-  const storageRootOverride = ambient.MADV_STORAGE_DIR;
-  let observed;
-  let user;
-  try {
-    observed = observeHostFacts(process.platform, ambient);
-    if (observed === undefined) return fail("start_host_facts_unavailable", "platform");
-    user = userInfo();
-  } catch (error) {
-    return fail("start_host_facts_unavailable", error instanceof HostFactError ? error.field : "installation");
-  }
-  const { host, hostCapabilities } = observed;
-  const now = new Date().toISOString();
-  const binaryDigests = new Map<SurfaceId, string>();
-  for (const { surface } of envelope.executions) {
-    const registration = ADAPTER_REGISTRY.get(surface);
-    let digest;
-    try { if (registration) digest = executableDigest(approvedPath, registration.executable_name); }
-    catch { /* An unreadable executable cannot supply its digest. */ }
-    if (digest === undefined) return fail("start_executable_unresolved", `${surface}.executable`);
-    binaryDigests.set(surface, digest);
-  }
+const HUMAN_LINE =
+  "Live runtime not certified. Phase 3A runtime foundation is present; live startup requires Phase 3B certification.";

-  let storageRoot;
-  try {
-    storageRoot = proposeStorageRoot(storageRootOverride === undefined ? {} : { MADV_STORAGE_DIR: storageRootOverride }, repositoryRoot, worktree);
-    if (!cleanAbsolute(storageRoot)) return fail("start_storage_root_invalid", "storage-root");
-  } catch { return fail("start_storage_root_invalid", "storage-root"); }
-  const observedHostFacts: Partial<Record<SurfaceId, ObservedSurfaceFacts>> = {};
-  for (const [surface, binary_sha256] of binaryDigests) {
-    const component = `${surface}.capability-record`;
-    try {
-      const records = readCapabilityRecords(storageRoot, repositoryRoot, worktree, surface);
-      const record = host.os_name === undefined ? records[0] : records.find(item =>
-        item.binary_sha256 === binary_sha256 && item.host.os_name === host.os_name
-        && item.host.os_version === host.os_version && item.host.kernel_release === host.kernel_release);
-      if (record === undefined) return fail("start_capability_record_unavailable", component);
-      if (record.binary_sha256 !== binary_sha256) return fail("start_capability_record_mismatch", component);
-      observedHostFacts[surface] = { binary_sha256, cli_version: record.cli_version, host };
-    } catch { return fail("start_capability_record_unavailable", component); }
-  }
+const JSON_BODY =
+  '{"ok":false,"error":"live_runtime_not_certified","hint":"Phase 3A runtime foundation is present; live startup requires Phase 3B certification."}';

-  const controller = new AbortController();
-  const signal = controller.signal;
-  const abort = () => controller.abort();
-  process.once("SIGINT", abort);
-  process.once("SIGTERM", abort);
-  try {
-    let uiDone: Promise<void> | undefined;
-    const composed = await composeLiveSession({
-      envelope, workingDirectory, configFolder, managedFolder,
-      preflight: {
-        repositoryRoot, worktree, ambient, hostCapabilities, observedHostFacts, now, signal,
-        ...(storageRootOverride === undefined ? {} : { storageRootOverride }),
-        installation: { installation_uid: user.uid, passwd_home: user.homedir, approved_path: approvedPath, claude_config_dir: configFolder },
-        invocationArguments: ["start", ...Object.entries(flags).flatMap(([key, value]) =>
-          typeof value === "string" ? [`--${key}`, value] : [`--${key}`])],
-      },
-      async present(client) {
-        const { presentLiveSession } = await import("../tui/live/present");
-        const ui = await presentLiveSession(client, signal);
-        uiDone = ui.done;
-      },
-    }).catch(() => undefined);
-    if (composed === undefined) return fail("start_component_failed", "composition", 1);
-    if (composed.exitCode !== 0) return fail("start_component_failed", composed.component, 1);
-    try { await uiDone; }
-    finally { await composed.close(); }
-    return { exitCode: 0, stdout: "", stderr: "" };
-  } catch { return fail("start_component_failed", "close", 1); }
-  finally {
-    process.removeListener("SIGINT", abort);
-    process.removeListener("SIGTERM", abort);
+export async function startCommand(
+  _flags: CommandFlags,
+  ctx: CommandContext,
+): Promise<CommandResult> {
+  if (ctx.json) {
+    return { exitCode: 78, stdout: JSON_BODY, stderr: "" };
   }
+  return { exitCode: 78, stdout: "", stderr: `${HUMAN_LINE}\n` };
 }
exit status: 0
~~~~~

382-break-5a-architecture.log, SHA-256 184a46b4ee31cca0c367886d5d97c4493a4b30b12b7747329500f42b3f615867

~~~~~text
(lines omitted)
(pass) Phase 3A baseline floor > no required test file uses test.skip or describe.skip without a disposition marker [233.78ms]
(pass) Phase 3A baseline floor > no source file marks a test .only [163.55ms]
(pass) Phase 3A baseline floor > detects spaced skip and only calls for test, describe, and it [0.53ms]
(pass) Phase 3A baseline floor > detects multiline skip and only calls and maps them to their starting line [0.07ms]
(pass) Phase 3A baseline floor > ignores call-like text in comments and string literals [0.05ms]
(pass) Phase 3A baseline floor > an indented disposition comment immediately above a skip allows it [0.04ms]
(pass) Phase 3A baseline floor > marker text inside a string or later in a non-comment line does not authorize a skip [0.06ms]
(pass) Phase 3A baseline floor > a blank line between the valid marker and the skip fails [0.03ms]
(pass) Phase 3A baseline floor > .only with a valid disposition marker still fails [0.03ms]
(pass) Phase 3A baseline floor > repository root is derived from the module location, not the working directory [0.27ms]
(pass) Phase 3A baseline floor > scan still detects a planted violation when run from a non-root working directory [1.51ms]
(pass) Phase 3A baseline floor > scan fails closed when the required top-level test root is missing [0.35ms]
(pass) Phase 3A baseline floor > governed enumeration covers nested packages and apps test roots and tsx sources [2.55ms]
(pass) Phase 3A admission authority > adapter-registry.ts is the only production admission source [107.04ms]
(pass) Phase 3A admission authority > admission-source scanner detects a planted surface-admission list and scopes its exclusions exactly [4.38ms]
(pass) Phase 3A admission authority > path exclusions normalize Windows-style backslash separators identically to POSIX [0.07ms]
(pass) Phase 3A admission authority > admission-source scanner detects registered SurfaceIds written into mutable collections [2.85ms]
(pass) Phase 3A admission authority > admission-source scanner treats Map keys and .set() argument 0 as admission authorities [4.19ms]
(pass) Phase 3A admission authority > admission-source scanner unwraps transparent AST wrappers around Map structure [3.63ms]
(pass) Phase 3A pty-host isolation > the pty-host package imports no application authority module [0.47ms]
(pass) Phase 3A pty-host isolation > the isolation scan detects a planted forbidden import [1.02ms]
(pass) Phase 3A surface cardinality > no production module encodes surface cardinality outside MAX_ACTIVE_SURFACES_V1 [14.19ms]
(pass) Phase 3A surface cardinality > the cardinality pattern detects every literal comparison against two [0.09ms]
(pass) Phase 3A lifecycle transition authority > only one production module defines a lifecycle transition table [10.17ms]
(pass) Phase 3A lifecycle transition authority > the authority scan counts a planted second reducer and a planted resumeSession [1.15ms]
(pass) Task 33 — socket, MCP, and PtyManager quarantine from production reach > the broker package index exports no socket, MCP, or PtyManager symbol [0.47ms]
(pass) Task 33 — socket, MCP, and PtyManager quarantine from production reach > no production or harness file imports socket.ts [243.11ms]
(pass) Task 33 — socket, MCP, and PtyManager quarantine from production reach > no production file constructs a unix:// URL [12.00ms]
(pass) Task 33 — socket, MCP, and PtyManager quarantine from production reach > quarantined modules admit only their sanctioned importers: mcp-server one edge, pty-manager none, both mcp-config none [1404.81ms]
(pass) Task 33 — socket, MCP, and PtyManager quarantine from production reach > the quarantine guard detects a planted pty-manager import [2.12ms]
(pass) Task 33 — socket, MCP, and PtyManager quarantine from production reach > the quarantine guard detects a planted import of the claude-code mcp-config [1.43ms]
(pass) Task 33 — socket, MCP, and PtyManager quarantine from production reach > the quarantine guard detects a planted import of the antigravity mcp-config [1.35ms]
(pass) Task 33 — socket, MCP, and PtyManager quarantine from production reach > the export-identifier scan follows a bare wildcard re-export to its target's exports [1.68ms]
(pass) Task 33 — socket, MCP, and PtyManager quarantine from production reach > the export-identifier scan does not follow a namespace wildcard re-export [1.19ms]
(pass) Task 33 — socket, MCP, and PtyManager quarantine from production reach > the quarantine guard detects a second mcp-server importer beside the sanctioned edge [2.29ms]
1730 |   expect(r.timedOut).toBe(false);
1731 |   expect(r.overflowed).toBe(false);
1732 |   expect(r.code).toBe(78);
1733 |   // Exactly one trailing newline tolerated; bytes otherwise exact.
1734 |   const body = r.stdout.endsWith("\n") ? r.stdout.slice(0, -1) : r.stdout;
1735 |   expect(body).toBe(START_JSON_BODY);
                      ^
error: expect(received).toBe(expected)

Expected: "{"ok":false,"error":"start_argument_missing","component":"envelope"}"
Received: "{"ok":false,"error":"live_runtime_not_certified","hint":"Phase 3A runtime foundation is present; live startup requires Phase 3B certification."}"

      at assertCliOutcome (/Users/michaeldaley/builds/m6-r1/tui/test/phase3a/architecture-phase3a.test.ts:1735:16)
      at runEntryPath (/Users/michaeldaley/builds/m6-r1/tui/test/phase3a/architecture-phase3a.test.ts:1721:10)
      at async <anonymous> (/Users/michaeldaley/builds/m6-r1/tui/test/phase3a/architecture-phase3a.test.ts:1787:11)
(fail) Task 34: no broker.sock path is reachable > launching every production entry point in bounded isolated processes creates no broker.sock [34.76ms]
(pass) Task 34: no broker.sock path is reachable > no production workspace manifest or bun.lock workspace block declares node-pty or node-addon-api, and tui-chaos is the only exempt workspace [2.00ms]
(pass) Task 34: no broker.sock path is reachable > root package.json exposes no quarantined script key [0.06ms]
(pass) Task 34: no broker.sock path is reachable > the negative control detects a seeded broker.sock and exits 1 [43.13ms]
(pass) Task 34: no broker.sock path is reachable > the negative control respects its depth bound [91.31ms]
(pass) Task 34: no broker.sock path is reachable > the negative control never reads MADV_RUNTIME_DIR [43.06ms]
(pass) Task 34 correction C2: the Step 1 runner, entry-path checks and negative-control sweep > the bounded child runner keeps the Step 1 production limits: 5,000 ms deadline, 500 ms grace, 65,536-byte cap [0.07ms]
(pass) Task 34 correction C2: the Step 1 runner, entry-path checks and negative-control sweep > V1: the runner caps stdout and stderr by bytes, each separately, including output written after readiness and the test's SIGTERM [62.65ms]
(pass) Task 34 correction C2: the Step 1 runner, entry-path checks and negative-control sweep > V1: the runner decodes the collected bytes once, so a two-byte character split across two chunks is returned intact [118.23ms]
(pass) Task 34 correction C2: the Step 1 runner, entry-path checks and negative-control sweep > V2: the TUI-path acceptance rejects exit code 0 without readiness, a token that arrives only after the child exited 0, and a SIGTERM-ignoring child whose readiness token arrives only after the 5,000 ms deadline [5738.51ms]
(pass) Task 34 correction C2: the Step 1 runner, entry-path checks and negative-control sweep > V3: the runner resolves only after stdout and stderr close, so output a descendant writes after the child exits is still captured [320.48ms]
(pass) Task 34 correction C2: the Step 1 runner, entry-path checks and negative-control sweep > V3: a TUI-path child that creates broker.sock before readiness and removes it on SIGTERM fails at the readiness checkpoint, and its runtime directory is removed afterward [29.06ms]
(pass) Task 34 correction C2: the Step 1 runner, entry-path checks and negative-control sweep > V3: when a child leaves broker.sock and fails its outcome, the socket-absence assertion runs before the outcome assertion and the runtime directory is removed only after it [12.23ms]
(pass) Task 34 correction C2: the Step 1 runner, entry-path checks and negative-control sweep > V4: the sweep records a non-ENOENT lstat failure in its errors list, still reports every broker.sock match, and ignores a vanished path [1.77ms]
2386 |     };
2387 |   }
2388 |
2389 |   test("merge gate item 12: production start reaches composition and refuses missing input", async () => {
2390 |     // The production dispatch, in process.
2391 |     expect(await runCli(["start"], IN_REPO)).toEqual({ exitCode: 78, stdout: "", stderr: `${START_HUMAN_LINE}\n` });
                                                    ^
error: expect(received).toEqual(expected)

  {
    "exitCode": 78,
    "stderr":
- "Start failed (start_argument_missing): envelope.
+ "Live runtime not certified. Phase 3A runtime foundation is present; live startup requires Phase 3B certification.
  "
  ,
    "stdout": "",
  }

- Expected  - 1
+ Received  + 1

      at <anonymous> (/Users/michaeldaley/builds/m6-r1/tui/test/phase3a/architecture-phase3a.test.ts:2391:46)
(fail) Phase 3A merge gate > merge gate item 12: production start reaches composition and refuses missing input [0.77ms]
2451 |     const runtime = runtimeModuleSet(join(REPO_ROOT, CLI_ENTRY));
2452 |     const presenter = "apps/madbridge/src/tui/live/present.tsx";
2453 |     const presentation = runtimeModuleSet(join(REPO_ROOT, presenter));
2454 |     const graphs = [startRuntime, runtime, presentation];
2455 |     const composition = "apps/madbridge/src/tui/live/composition.ts";
2456 |     expect(startRuntime.files).toContain(composition);
                                      ^
error: expect(received).toContain(expected)

Expected to contain: "apps/madbridge/src/tui/live/composition.ts"
Received: [ "apps/madbridge/src/commands/start.ts" ]

      at <anonymous> (/Users/michaeldaley/builds/m6-r1/tui/test/phase3a/architecture-phase3a.test.ts:2456:32)
(fail) Phase 3A merge gate > merge gate item 13: production start reaches only production runtime modules [88.42ms]
(pass) Phase 3A merge gate > merge gate item 14: external-control placeholders return their stable typed errors and inspect no runtime state [119.27ms]
1730 |   expect(r.timedOut).toBe(false);
1731 |   expect(r.overflowed).toBe(false);
1732 |   expect(r.code).toBe(78);
1733 |   // Exactly one trailing newline tolerated; bytes otherwise exact.
1734 |   const body = r.stdout.endsWith("\n") ? r.stdout.slice(0, -1) : r.stdout;
1735 |   expect(body).toBe(START_JSON_BODY);
                      ^
error: expect(received).toBe(expected)

Expected: "{"ok":false,"error":"start_argument_missing","component":"envelope"}"
Received: "{"ok":false,"error":"live_runtime_not_certified","hint":"Phase 3A runtime foundation is present; live startup requires Phase 3B certification."}"

      at assertCliOutcome (/Users/michaeldaley/builds/m6-r1/tui/test/phase3a/architecture-phase3a.test.ts:1735:16)
      at runEntryPath (/Users/michaeldaley/builds/m6-r1/tui/test/phase3a/architecture-phase3a.test.ts:1721:10)
      at async <anonymous> (/Users/michaeldaley/builds/m6-r1/tui/test/phase3a/architecture-phase3a.test.ts:2577:11)
(fail) Phase 3A merge gate > merge gate item 15: no production or harness path creates broker.sock [268.40ms]
(pass) Phase 3A merge gate > merge gate item 16: no residual child, descendant, PTY host, descriptor, open session record, or valid token remains after tests [729.06ms]
(pass) Phase 3A merge gate > merge gate item 1: the suite has not regressed below the Phase 2 floor [0.88ms]
(lines omitted)
(fail) Task 34: no broker.sock path is reachable > launching every production entry point in bounded isolated processes creates no broker.sock [34.76ms]
(fail) Phase 3A merge gate > merge gate item 12: production start reaches composition and refuses missing input [0.77ms]
(fail) Phase 3A merge gate > merge gate item 13: production start reaches only production runtime modules [88.42ms]
(fail) Phase 3A merge gate > merge gate item 15: no production or harness path creates broker.sock [268.40ms]
(lines omitted)
 51 pass
 4 fail
 587 expect() calls
Ran 55 tests across 1 file. [10.06s]
(lines omitted)
Exit status: 1
~~~~~

385-break-5a-m4.log, SHA-256 3d87a38dd9e5d338f65ca533eb04bbd670fdf661bfd74962214b24825dd92dc1

~~~~~text
(lines omitted)
(pass) A connected client isolates every focus from the legacy byte callback [245.79ms]
24 | test("Only the candidate live TUI modules are reachable from the command entry point", () => {
25 |   const visited = new Set(reachableFromCli());
26 |   expect(visited.has("apps/madbridge/src/commands/start.ts")).toBe(true);
27 |   const directory = "apps/madbridge/src/tui/live/";
28 |   const modules = readdirSync(new URL("../../" + directory, import.meta.url)).map(name => directory + name);
29 |   expect(modules.filter(module => visited.has(module)).sort()).toEqual([
                                                                    ^
error: expect(received).toEqual(expected)

- [
-   "apps/madbridge/src/tui/live/composition.ts",
-   "apps/madbridge/src/tui/live/line-buffer.ts",
-   "apps/madbridge/src/tui/live/managed-settings.ts",
-   "apps/madbridge/src/tui/live/present.tsx",
-   "apps/madbridge/src/tui/live/projection.ts",
-   "apps/madbridge/src/tui/live/retention.ts",
-   "apps/madbridge/src/tui/live/session-control.ts",
-   "apps/madbridge/src/tui/live/settings-sources.ts",
-   "apps/madbridge/src/tui/live/subscribe.ts",
- ]
+ []

- Expected  - 11
+ Received  + 1

      at <anonymous> (/Users/michaeldaley/builds/m6-r1/tui/test/phase3b/m4-findings.test.tsx:29:64)
(fail) Only the candidate live TUI modules are reachable from the command entry point [17.78ms]
(pass) Both monitors parse the output fact before forwarding its bytes [841.12ms]
(pass) A lone carriage return separates retained lines across frames [1.02ms]
(pass) Disconnected edits and resizes ignore a retained token and show liveness [0.30ms]
(pass) Concurrent commands for one host serialize at its acknowledgement [387.56ms]
(lines omitted)
(pass) Ended non-owned projections show no current owner, writer or token [331.13ms]
(lines omitted)
 6 pass
 1 fail
 47 expect() calls
Ran 7 tests across 1 file. [2.02s]
(lines omitted)
Exit status: 1
~~~~~

386-break-5a-restore.log, SHA-256 27101ef6831c782356c0aef49fc42474f91edc6ee15ee32c3cd80992f626fea5

~~~~~text
Command: verify 5a target failures and restore exact candidate start bytes
16:57  9 users, load averages: 1.54 1.44 1.51
95:2391 |     expect(await runCli(["start"], IN_REPO)).toEqual({ exitCode: 78, stdout: "", stderr: `${START_HUMAN_LINE}\n` });
113:(fail) Phase 3A merge gate > merge gate item 12: production start reaches composition and refuses missing input [0.77ms]
150:(fail) Phase 3A merge gate > merge gate item 12: production start reaches composition and refuses missing input [0.77ms]
157:Ran 55 tests across 1 file. [10.06s]
42:29 |   expect(modules.filter(module => visited.has(module)).sort()).toEqual([
63:(fail) Only the candidate live TUI modules are reachable from the command entry point [17.78ms]
133:Ran 7 tests across 1 file. [2.02s]
35e68ebcc89c5e700c7b48670ed65c8eb06f71a8c28a756233626e92d6c7f0fa  tui/apps/madbridge/src/commands/start.ts
35e68ebcc89c5e700c7b48670ed65c8eb06f71a8c28a756233626e92d6c7f0fa  -
exit status: 0
~~~~~

#### Break 5b

- 387-break-5b-diff.log, SHA-256 5a3e32d9a49d94b4786458d55779635916c1ab7b9b3b87b40101084a3a54b163
- 388-break-5b-runtime.log, SHA-256 dd7d7ffb2012304a82c13521aaa362457dc731e1219eae06eab2b41d2a860981
- 389-break-5b-wait.log, SHA-256 0a27c912f372fce4bedf61d74f7a1c27ad52fd93eed3f3679d350cfb55164df1
- 391-break-5b-test.log, SHA-256 fc085a2b67ba07d1e7f528b68bcbe5e3d5b16c163b5498c3a7617902c8a21187
- 392-break-5b-restore.log, SHA-256 54bdd6a1d6ca7807836015bff15f3a8de0af77267a6e290d9dec20843a692923

~~~~~text
Command: show the previous break verification and apply only break 5b to apps/madbridge/src/commands/start.ts
16:59  9 users, load averages: 2.07 1.57 1.55
exit status: 0
diff --git a/apps/madbridge/src/commands/start.ts b/apps/madbridge/src/commands/start.ts
index cb767f7..d40b4c0 100644
--- a/apps/madbridge/src/commands/start.ts
+++ b/apps/madbridge/src/commands/start.ts
@@ -1,3 +1,4 @@
+import "../../../../test/phase3a/runtime-harness";
 import { accessSync, closeSync, constants, fstatSync, openSync, readFileSync, realpathSync, statSync } from "node:fs";
 import { userInfo } from "node:os";
 import { isAbsolute, join, resolve } from "node:path";
exit status: 0
~~~~~

391-break-5b-test.log, SHA-256 fc085a2b67ba07d1e7f528b68bcbe5e3d5b16c163b5498c3a7617902c8a21187

~~~~~text
(lines omitted)
(pass) Phase 3A baseline floor > no required test file uses test.skip or describe.skip without a disposition marker [238.00ms]
(pass) Phase 3A baseline floor > no source file marks a test .only [161.84ms]
(pass) Phase 3A baseline floor > detects spaced skip and only calls for test, describe, and it [0.55ms]
(pass) Phase 3A baseline floor > detects multiline skip and only calls and maps them to their starting line [0.09ms]
(pass) Phase 3A baseline floor > ignores call-like text in comments and string literals [0.06ms]
(pass) Phase 3A baseline floor > an indented disposition comment immediately above a skip allows it [0.04ms]
(pass) Phase 3A baseline floor > marker text inside a string or later in a non-comment line does not authorize a skip [0.07ms]
(pass) Phase 3A baseline floor > a blank line between the valid marker and the skip fails [0.52ms]
(pass) Phase 3A baseline floor > .only with a valid disposition marker still fails [1.20ms]
(pass) Phase 3A baseline floor > repository root is derived from the module location, not the working directory [0.23ms]
(pass) Phase 3A baseline floor > scan still detects a planted violation when run from a non-root working directory [1.55ms]
(pass) Phase 3A baseline floor > scan fails closed when the required top-level test root is missing [0.35ms]
(pass) Phase 3A baseline floor > governed enumeration covers nested packages and apps test roots and tsx sources [2.58ms]
(pass) Phase 3A admission authority > adapter-registry.ts is the only production admission source [110.04ms]
(pass) Phase 3A admission authority > admission-source scanner detects a planted surface-admission list and scopes its exclusions exactly [5.24ms]
(pass) Phase 3A admission authority > path exclusions normalize Windows-style backslash separators identically to POSIX [0.08ms]
(pass) Phase 3A admission authority > admission-source scanner detects registered SurfaceIds written into mutable collections [2.98ms]
(pass) Phase 3A admission authority > admission-source scanner treats Map keys and .set() argument 0 as admission authorities [4.64ms]
(pass) Phase 3A admission authority > admission-source scanner unwraps transparent AST wrappers around Map structure [3.99ms]
(pass) Phase 3A pty-host isolation > the pty-host package imports no application authority module [0.50ms]
(pass) Phase 3A pty-host isolation > the isolation scan detects a planted forbidden import [1.07ms]
(pass) Phase 3A surface cardinality > no production module encodes surface cardinality outside MAX_ACTIVE_SURFACES_V1 [15.70ms]
(pass) Phase 3A surface cardinality > the cardinality pattern detects every literal comparison against two [0.11ms]
(pass) Phase 3A lifecycle transition authority > only one production module defines a lifecycle transition table [11.69ms]
(pass) Phase 3A lifecycle transition authority > the authority scan counts a planted second reducer and a planted resumeSession [1.27ms]
(pass) Task 33 — socket, MCP, and PtyManager quarantine from production reach > the broker package index exports no socket, MCP, or PtyManager symbol [0.68ms]
(pass) Task 33 — socket, MCP, and PtyManager quarantine from production reach > no production or harness file imports socket.ts [253.84ms]
(pass) Task 33 — socket, MCP, and PtyManager quarantine from production reach > no production file constructs a unix:// URL [10.37ms]
(pass) Task 33 — socket, MCP, and PtyManager quarantine from production reach > quarantined modules admit only their sanctioned importers: mcp-server one edge, pty-manager none, both mcp-config none [1441.04ms]
(pass) Task 33 — socket, MCP, and PtyManager quarantine from production reach > the quarantine guard detects a planted pty-manager import [1.58ms]
(pass) Task 33 — socket, MCP, and PtyManager quarantine from production reach > the quarantine guard detects a planted import of the claude-code mcp-config [1.30ms]
(pass) Task 33 — socket, MCP, and PtyManager quarantine from production reach > the quarantine guard detects a planted import of the antigravity mcp-config [1.30ms]
(pass) Task 33 — socket, MCP, and PtyManager quarantine from production reach > the export-identifier scan follows a bare wildcard re-export to its target's exports [1.47ms]
(pass) Task 33 — socket, MCP, and PtyManager quarantine from production reach > the export-identifier scan does not follow a namespace wildcard re-export [1.64ms]
(pass) Task 33 — socket, MCP, and PtyManager quarantine from production reach > the quarantine guard detects a second mcp-server importer beside the sanctioned edge [2.84ms]
(pass) Task 34: no broker.sock path is reachable > launching every production entry point in bounded isolated processes creates no broker.sock [667.60ms]
(pass) Task 34: no broker.sock path is reachable > no production workspace manifest or bun.lock workspace block declares node-pty or node-addon-api, and tui-chaos is the only exempt workspace [2.56ms]
(pass) Task 34: no broker.sock path is reachable > root package.json exposes no quarantined script key [0.06ms]
(pass) Task 34: no broker.sock path is reachable > the negative control detects a seeded broker.sock and exits 1 [49.52ms]
(pass) Task 34: no broker.sock path is reachable > the negative control respects its depth bound [95.23ms]
(pass) Task 34: no broker.sock path is reachable > the negative control never reads MADV_RUNTIME_DIR [43.88ms]
(pass) Task 34 correction C2: the Step 1 runner, entry-path checks and negative-control sweep > the bounded child runner keeps the Step 1 production limits: 5,000 ms deadline, 500 ms grace, 65,536-byte cap [0.05ms]
(pass) Task 34 correction C2: the Step 1 runner, entry-path checks and negative-control sweep > V1: the runner caps stdout and stderr by bytes, each separately, including output written after readiness and the test's SIGTERM [65.96ms]
(pass) Task 34 correction C2: the Step 1 runner, entry-path checks and negative-control sweep > V1: the runner decodes the collected bytes once, so a two-byte character split across two chunks is returned intact [118.28ms]
(pass) Task 34 correction C2: the Step 1 runner, entry-path checks and negative-control sweep > V2: the TUI-path acceptance rejects exit code 0 without readiness, a token that arrives only after the child exited 0, and a SIGTERM-ignoring child whose readiness token arrives only after the 5,000 ms deadline [5739.04ms]
(pass) Task 34 correction C2: the Step 1 runner, entry-path checks and negative-control sweep > V3: the runner resolves only after stdout and stderr close, so output a descendant writes after the child exits is still captured [322.27ms]
(pass) Task 34 correction C2: the Step 1 runner, entry-path checks and negative-control sweep > V3: a TUI-path child that creates broker.sock before readiness and removes it on SIGTERM fails at the readiness checkpoint, and its runtime directory is removed afterward [36.28ms]
(pass) Task 34 correction C2: the Step 1 runner, entry-path checks and negative-control sweep > V3: when a child leaves broker.sock and fails its outcome, the socket-absence assertion runs before the outcome assertion and the runtime directory is removed only after it [13.63ms]
(pass) Task 34 correction C2: the Step 1 runner, entry-path checks and negative-control sweep > V4: the sweep records a non-ENOENT lstat failure in its errors list, still reports every broker.sock match, and ignores a vanished path [1.86ms]
2397 |       component: "envelope",
2398 |     });
2399 |
2400 |     const runtime = runtimeModuleSet(join(COMMANDS_DIR, "start.ts"));
2401 |     expect(runtime.files).toContain("apps/madbridge/src/tui/live/composition.ts");
2402 |     expect(runtime.files.filter((file) => /(^|\/)(test|testdata)(\/|$)/.test(file))).toEqual([]);
                                                                                            ^
error: expect(received).toEqual(expected)

- []
+ [
+   "test/phase3a/fixture-adapters.ts",
+   "test/phase3a/runtime-harness.ts",
+ ]

- Expected  - 1
+ Received  + 4

      at <anonymous> (/Users/michaeldaley/builds/m6-r1/tui/test/phase3a/architecture-phase3a.test.ts:2402:86)
(fail) Phase 3A merge gate > merge gate item 12: production start reaches composition and refuses missing input [54.17ms]
2463 |     const files = new Set(graphs.flatMap((graph) => graph.files));
2464 |     expect({
2465 |       testFiles: [...files].filter((file) => /(^|\/)(test|testdata)(\/|$)|\.test\.tsx?$/.test(file)),
2466 |       unresolved: graphs.flatMap((graph) => graph.unresolved),
2467 |       harness: graphs.flatMap((graph) => graph.harness),
2468 |     }).toEqual({ testFiles: [], unresolved: [], harness: [] });
              ^
error: expect(received).toEqual(expected)

  {
-   "harness": [],
-   "testFiles": [],
+   "harness": [
+     "../../../../test/phase3a/runtime-harness",
+     "test/phase3a/runtime-harness.ts",
+     "test/phase3a/fixture-adapters.ts",
+     "../../../../test/phase3a/runtime-harness",
+     "test/phase3a/runtime-harness.ts",
+     "test/phase3a/fixture-adapters.ts",
+   ],
+   "testFiles": [
+     "test/phase3a/fixture-adapters.ts",
+     "test/phase3a/runtime-harness.ts",
+   ],
    "unresolved": [],
  }

- Expected  - 2
+ Received  + 12

      at <anonymous> (/Users/michaeldaley/builds/m6-r1/tui/test/phase3a/architecture-phase3a.test.ts:2468:8)
(fail) Phase 3A merge gate > merge gate item 13: production start reaches only production runtime modules [139.65ms]
(pass) Phase 3A merge gate > merge gate item 14: external-control placeholders return their stable typed errors and inspect no runtime state [149.66ms]
(pass) Phase 3A merge gate > merge gate item 15: no production or harness path creates broker.sock [1315.09ms]
(pass) Phase 3A merge gate > merge gate item 16: no residual child, descendant, PTY host, descriptor, open session record, or valid token remains after tests [598.82ms]
(pass) Phase 3A merge gate > merge gate item 1: the suite has not regressed below the Phase 2 floor [0.79ms]
(lines omitted)
(fail) Phase 3A merge gate > merge gate item 12: production start reaches composition and refuses missing input [54.17ms]
(fail) Phase 3A merge gate > merge gate item 13: production start reaches only production runtime modules [139.65ms]
(lines omitted)
 53 pass
 2 fail
 608 expect() calls
Ran 55 tests across 1 file. [11.85s]
(lines omitted)
Exit status: 1
~~~~~

392-break-5b-restore.log, SHA-256 54bdd6a1d6ca7807836015bff15f3a8de0af77267a6e290d9dec20843a692923

~~~~~text
Command: verify break 5b failed at its target assertion and restore apps/madbridge/src/commands/start.ts
17:14  9 users, load averages: 2.18 2.38 2.09
(fail) Phase 3A merge gate > merge gate item 13: production start reaches only production runtime modules [139.65ms]
(fail) Phase 3A merge gate > merge gate item 13: production start reaches only production runtime modules [139.65ms]
+   "test/phase3a/runtime-harness.ts",
+     "../../../../test/phase3a/runtime-harness",
+     "test/phase3a/runtime-harness.ts",
+     "../../../../test/phase3a/runtime-harness",
+     "test/phase3a/runtime-harness.ts",
+     "test/phase3a/runtime-harness.ts",
 53 pass
 2 fail
Ran 55 tests across 1 file. [11.85s]
Exit status: 1
35e68ebcc89c5e700c7b48670ed65c8eb06f71a8c28a756233626e92d6c7f0fa  tui/apps/madbridge/src/commands/start.ts
35e68ebcc89c5e700c7b48670ed65c8eb06f71a8c28a756233626e92d6c7f0fa  -
exit status: 0
~~~~~

#### Break 5c

- 393-break-5c-diff.log, SHA-256 0bcbef10e18c044e5395d993c52e3a16befb83faee377159f3f11a97c8bbcb9a
- 394-break-5c-runtime.log, SHA-256 823dc637dbf8ad6a7ac90c40657ae91767e2e199ba0aedab491bfcc52bbd40e6
- 395-break-5c-wait.log, SHA-256 04d0a1d225eb954dd85aa05af9d4051789c7aa0d816ec9c780a1f41c0b026c82
- 396-break-5c-wait-2.log, SHA-256 12169e2f8c356923c2cfcd2361ace565394155d0b2ac8481b1098f437ca861b5
- 397-break-5c-test.log, SHA-256 7f05421b34c0172d6b880dc73a0987ecd42aefe0bdc7436cf26d2b8e8e707f53
- 398-break-5c-restore.log, SHA-256 d6bc26e429ebf2cb7a0567ebcae112b8abbb079d404598795eba38a9751dc6e8

~~~~~text
Command: show the previous break verification and apply only break 5c to apps/madbridge/src/commands/host-facts.ts
17:14  9 users, load averages: 2.18 2.38 2.09
exit status: 0
diff --git a/apps/madbridge/src/commands/host-facts.ts b/apps/madbridge/src/commands/host-facts.ts
index be10e27..25549dd 100644
--- a/apps/madbridge/src/commands/host-facts.ts
+++ b/apps/madbridge/src/commands/host-facts.ts
@@ -52,8 +52,8 @@ export function observeHostFacts(platform: string, environment: Record<string, s
   };
   const host: ObservedSurfaceFacts["host"] = platform === "darwin" ? {
     ...common,
-    macos_version: macVersion("macos_version", "-productVersion"),
-    macos_build: macVersion("macos_build", "-buildVersion"),
+    macos_version: macVersion("macos_version", "-buildVersion"),
+    macos_build: macVersion("macos_build", "-productVersion"),
   } : {
     ...common,
     ...parseOsRelease(required("os_name", () => readFileSync("/etc/os-release", "utf8"))),
exit status: 0
~~~~~

397-break-5c-test.log, SHA-256 7f05421b34c0172d6b880dc73a0987ecd42aefe0bdc7436cf26d2b8e8e707f53

~~~~~text
(lines omitted)
test/phase3b/m6-host-facts.test.ts:
22 |     expect(field).toBe(field!.trim());
23 |   };
24 |   if (process.platform === "darwin") {
25 |     nonempty(host.macos_version);
26 |     nonempty(host.macos_build);
27 |     expect(host.macos_version).toMatch(/^\d+\.\d+(?:\.\d+)?$/);
                                    ^
error: expect(received).toMatch(expected)

Expected substring or pattern: /^\d+\.\d+(?:\.\d+)?$/
Received: "26B131"

      at <anonymous> (/Users/michaeldaley/builds/m6-r1/tui/test/phase3b/m6-host-facts.test.ts:27:32)
(fail) Running-platform host facts use the Bun binary and the correct OS sources [120.03ms]
(pass) Unsupported host platform returns no facts and reads nothing [0.06ms]
(pass) The os-release parser preserves the last exact assignments and rejects missing fields [1.04ms]
(lines omitted)
 2 pass
 1 fail
 22 expect() calls
Ran 3 tests across 1 file. [141.00ms]
(lines omitted)
Exit status: 1
~~~~~

398-break-5c-restore.log, SHA-256 d6bc26e429ebf2cb7a0567ebcae112b8abbb079d404598795eba38a9751dc6e8

~~~~~text
Command: verify break 5c failed at its target assertion and restore apps/madbridge/src/commands/host-facts.ts
17:55  9 users, load averages: 1.89 2.57 2.71
(fail) Running-platform host facts use the Bun binary and the correct OS sources [120.03ms]
27 |     expect(host.macos_version).toMatch(/^\d+\.\d+(?:\.\d+)?$/);
 2 pass
 1 fail
Ran 3 tests across 1 file. [141.00ms]
Exit status: 1
715e41fefde894ca505f4cc2508e436134b927d88cb2816e5b0624d9448a8706  tui/apps/madbridge/src/commands/host-facts.ts
715e41fefde894ca505f4cc2508e436134b927d88cb2816e5b0624d9448a8706  -
exit status: 0
~~~~~

#### Break 5d

- 399-break-5d-diff.log, SHA-256 5ed1fd082011dda01f76af2e36616f8ffe9a6fee6e396381e96daf524330542a
- 400-break-5d-runtime.log, SHA-256 7f066b571ab98ddfbd13081e5df97ca31801e07875b58655a0350e22752cfe6d
- 401-break-5d-wait.log, SHA-256 fbf9c03f9a0af7bf3f1f0cac9422ef3bc7567c0aed5c405a7df27fefe1f88cc3
- 403-break-5d-test.log, SHA-256 c9ca01c22c1a68b801c475e858f170b883c889bd27e3e2fe6f03d8cc2055a6a4
- 404-break-5d-restore.log, SHA-256 c55db6a7da8b290da0e8786a2bd2cf2c2ebad8aac7afe070dd21b60f880e5a83

~~~~~text
Command: show the previous break verification and apply only break 5d to apps/madbridge/src/commands/host-facts.ts
17:55  9 users, load averages: 1.89 2.57 2.71
exit status: 0
diff --git a/apps/madbridge/src/commands/host-facts.ts b/apps/madbridge/src/commands/host-facts.ts
index be10e27..f05435e 100644
--- a/apps/madbridge/src/commands/host-facts.ts
+++ b/apps/madbridge/src/commands/host-facts.ts
@@ -23,13 +23,13 @@ export function parseOsRelease(text: string) {
     const separator = line.indexOf("=");
     if (separator < 0) continue;
     const key = line.slice(0, separator);
-    if (key === "NAME" || key === "VERSION_ID") {
+    if (key === "NAME" || key === "VERSION") {
       fields.set(key, line.slice(separator + 1).replace(/^"/, "").replace(/"$/, ""));
     }
   }
   return {
     os_name: required("os_name", () => fields.get("NAME")),
-    os_version: required("os_version", () => fields.get("VERSION_ID")),
+    os_version: required("os_version", () => fields.get("VERSION")),
   };
 }

exit status: 0
~~~~~

403-break-5d-test.log, SHA-256 c9ca01c22c1a68b801c475e858f170b883c889bd27e3e2fe6f03d8cc2055a6a4

~~~~~text
(lines omitted)
(pass) Running-platform host facts use the Bun binary and the correct OS sources [113.02ms]
(pass) Unsupported host platform returns no facts and reads nothing [0.04ms]
50 |
51 | test("The os-release parser preserves the last exact assignments and rejects missing fields", () => {
52 |   expect(parseOsRelease([
53 |     "# synthetic fixture", "", "NAME=first", "VERSION_ID=1", "VERSION=ignored",
54 |     'NAME="second = name"', 'VERSION_ID="2.0"', "",
55 |   ].join("\n"))).toEqual({ os_name: "second = name", os_version: "2.0" });
                      ^
error: expect(received).toEqual(expected)

  {
    "os_name": "second = name",
-   "os_version": "2.0",
+   "os_version": "ignored",
  }

- Expected  - 1
+ Received  + 1

      at <anonymous> (/Users/michaeldaley/builds/m6-r1/tui/test/phase3b/m6-host-facts.test.ts:55:18)
(fail) The os-release parser preserves the last exact assignments and rejects missing fields [1.11ms]
(lines omitted)
 2 pass
 1 fail
 17 expect() calls
Ran 3 tests across 1 file. [125.00ms]
(lines omitted)
Exit status: 1
~~~~~

404-break-5d-restore.log, SHA-256 c55db6a7da8b290da0e8786a2bd2cf2c2ebad8aac7afe070dd21b60f880e5a83

~~~~~text
Command: verify break 5d failed at its target assertion and restore apps/madbridge/src/commands/host-facts.ts
17:57  9 users, load averages: 1.35 2.07 2.48
(fail) The os-release parser preserves the last exact assignments and rejects missing fields [1.11ms]
55 |   ].join("\n"))).toEqual({ os_name: "second = name", os_version: "2.0" });
-   "os_version": "2.0",
+   "os_version": "ignored",
 2 pass
 1 fail
Ran 3 tests across 1 file. [125.00ms]
Exit status: 1
715e41fefde894ca505f4cc2508e436134b927d88cb2816e5b0624d9448a8706  tui/apps/madbridge/src/commands/host-facts.ts
715e41fefde894ca505f4cc2508e436134b927d88cb2816e5b0624d9448a8706  -
exit status: 0
~~~~~

#### Break 5e

- 405-break-5e-diff.log, SHA-256 80bcebd571e3a0f359ee03c52eb2de587bce032033960f78eefdc3f9d8cd6feb
- 406-break-5e-runtime.log, SHA-256 79d9e1fef1762e3d70e2d42bd50d8810ccc068ba53c1a1cfff0a0fadada74a98
- 407-break-5e-wait.log, SHA-256 63a86a4f9ea843657fc5e9098f26436203df277f92a25b06c475e0860008ebe7
- 409-break-5e-test.log, SHA-256 bb6e4cf606720da8fe9a7249b4b8fdb7b6ddc923ed5fe9f2962544feae4dd079
- 410-break-5e-restore.log, SHA-256 43ae5bad647db4e0892a566415ac4f8df0759649245cd862c68c5281e97cb81f

~~~~~text
Command: show the previous break verification and apply only break 5e to apps/madbridge/src/commands/host-facts.ts
17:57  9 users, load averages: 1.35 2.07 2.48
exit status: 0
diff --git a/apps/madbridge/src/commands/host-facts.ts b/apps/madbridge/src/commands/host-facts.ts
index be10e27..63576c5 100644
--- a/apps/madbridge/src/commands/host-facts.ts
+++ b/apps/madbridge/src/commands/host-facts.ts
@@ -41,7 +41,6 @@ function macVersion(field: string, flag: "-productVersion" | "-buildVersion"): s
 }

 export function observeHostFacts(platform: string, environment: Record<string, string | undefined>) {
-  if (platform !== "darwin" && platform !== "linux") return undefined;
   const term = required("term", () => environment.TERM);
   const shell = required("shell", () => environment.SHELL);
   const bun_path = required("bun_path", () => realpathSync(process.execPath));
@@ -50,7 +49,7 @@ export function observeHostFacts(platform: string, environment: Record<string, s
     bun_path, bun_sha256: required("bun_sha256", () => new Bun.CryptoHasher("sha256").update(readFileSync(bun_path)).digest("hex")),
     term, shell,
   };
-  const host: ObservedSurfaceFacts["host"] = platform === "darwin" ? {
+  const host: ObservedSurfaceFacts["host"] = platform !== "linux" ? {
     ...common,
     macos_version: macVersion("macos_version", "-productVersion"),
     macos_build: macVersion("macos_build", "-buildVersion"),
exit status: 0
~~~~~

409-break-5e-test.log, SHA-256 bb6e4cf606720da8fe9a7249b4b8fdb7b6ddc923ed5fe9f2962544feae4dd079

~~~~~text
(lines omitted)
(pass) Running-platform host facts use the Bun binary and the correct OS sources [113.27ms]
39 |     expect(host.macos_build).toBeUndefined();
40 |   }
41 | });
42 |
43 | test("Unsupported host platform returns no facts and reads nothing", () => {
44 |   expect(observeHostFacts("unsupported", environment)).toBeUndefined();
                                                            ^
error: expect(received).toBeUndefined()

Received: {
  host: {
    arch: "arm64",
    bun_version: "1.4.2",
    bun_path: "/Users/michaeldaley/.bun/bin/bun",
    bun_sha256: "35d20dd0263e5c950194434b925454fdfa9ba6e4467da960410fa05b08a7a5b5",
    term: "synthetic-terminal",
    shell: "/synthetic/shell",
    macos_version: "27.2.1",
    macos_build: "26B131",
  },
  hostCapabilities: {
    pty: true,
    processGroups: true,
    termination: true,
    timing: true,
  },
}

      at <anonymous> (/Users/michaeldaley/builds/m6-r1/tui/test/phase3b/m6-host-facts.test.ts:44:56)
(fail) Unsupported host platform returns no facts and reads nothing [66.38ms]
(pass) The os-release parser preserves the last exact assignments and rejects missing fields [0.59ms]
(lines omitted)
 2 pass
 1 fail
 25 expect() calls
Ran 3 tests across 1 file. [192.00ms]
(lines omitted)
Exit status: 1
~~~~~

410-break-5e-restore.log, SHA-256 43ae5bad647db4e0892a566415ac4f8df0759649245cd862c68c5281e97cb81f

~~~~~text
Command: verify break 5e failed at its target assertion and restore apps/madbridge/src/commands/host-facts.ts
18:01  9 users, load averages: 1.74 1.92 2.31
(fail) Unsupported host platform returns no facts and reads nothing [66.38ms]
39 |     expect(host.macos_build).toBeUndefined();
44 |   expect(observeHostFacts("unsupported", environment)).toBeUndefined();
error: expect(received).toBeUndefined()
 2 pass
 1 fail
Ran 3 tests across 1 file. [192.00ms]
Exit status: 1
715e41fefde894ca505f4cc2508e436134b927d88cb2816e5b0624d9448a8706  tui/apps/madbridge/src/commands/host-facts.ts
715e41fefde894ca505f4cc2508e436134b927d88cb2816e5b0624d9448a8706  -
exit status: 0
~~~~~

#### Break 5f

- 411-break-5f-diff.log, SHA-256 5bc2ca07a22e0dafce8945b3921ceec1cf6e13f2f00ca99d8bb1416fb6442efb
- 412-break-5f-runtime.log, SHA-256 e75e361c1f45aa6fb608eebc410fc6ffe3b35c52ebc6d9fedac68f960b0f4268
- 413-break-5f-wait.log, SHA-256 63a86a4f9ea843657fc5e9098f26436203df277f92a25b06c475e0860008ebe7
- 415-break-5f-test.log, SHA-256 00017a01f5ffa4c41a79e4a720cc0a86a18d37ec3e90ecc737e1e7841e48655d
- 416-break-5f-restore.log, SHA-256 5cb3d45563576c1b1bdee20a1c712c6c096e918452094beee90ba44733070d95

~~~~~text
Command: show the previous break verification and apply only break 5f to apps/madbridge/src/commands/start.ts
18:01  9 users, load averages: 1.74 1.92 2.31
exit status: 0
diff --git a/apps/madbridge/src/commands/start.ts b/apps/madbridge/src/commands/start.ts
index cb767f7..cc5da6b 100644
--- a/apps/madbridge/src/commands/start.ts
+++ b/apps/madbridge/src/commands/start.ts
@@ -89,7 +89,7 @@ export async function startCommand(flags: CommandFlags, ctx: CommandContext): Pr
     if (observed === undefined) return fail("start_host_facts_unavailable", "platform");
     user = userInfo();
   } catch (error) {
-    return fail("start_host_facts_unavailable", error instanceof HostFactError ? error.field : "installation");
+    return fail("start_host_facts_unavailable", error instanceof HostFactError ? (error.field === "term" ? "shell" : error.field) : "installation");
   }
   const { host, hostCapabilities } = observed;
   const now = new Date().toISOString();
exit status: 0
~~~~~

415-break-5f-test.log, SHA-256 00017a01f5ffa4c41a79e4a720cc0a86a18d37ec3e90ecc737e1e7841e48655d

~~~~~text
(lines omitted)
(pass) start refuses missing --envelope before preflight [119.76ms]
(pass) start refuses malformed --envelope before preflight [114.11ms]
(pass) start refuses missing --repository-root before preflight [110.58ms]
(pass) start refuses malformed --repository-root before preflight [109.66ms]
(pass) start refuses a file as --repository-root before preflight [112.64ms]
(pass) start refuses missing --worktree before preflight [107.12ms]
(pass) start refuses malformed --worktree before preflight [109.16ms]
(pass) start refuses a file as --worktree before preflight [106.47ms]
(pass) start refuses missing --working-directory before preflight [107.61ms]
(pass) start refuses malformed --working-directory before preflight [106.33ms]
(pass) start refuses a file as --working-directory before preflight [109.73ms]
(pass) start refuses missing --config-folder before preflight [110.85ms]
(pass) start refuses malformed --config-folder before preflight [107.92ms]
(pass) start refuses a file as --config-folder before preflight [111.18ms]
(pass) start refuses missing --managed-folder before preflight [107.17ms]
(pass) start refuses malformed --managed-folder before preflight [108.51ms]
(pass) start refuses a file as --managed-folder before preflight [113.85ms]
(pass) start refuses missing --approved-path before preflight [109.26ms]
(pass) start refuses malformed --approved-path before preflight [111.28ms]
(pass) start refuses a file as --approved-path before preflight [111.55ms]
(pass) start refuses a missing envelope file before preflight [110.96ms]
(pass) start refuses a malformed envelope before preflight [110.11ms]
1 | import { expect, test } from "bun:test";
2 | import { observeStartInput, startFlags, type StartCase } from "./m6-start-fixture";
3 |
4 | function refused(scenario: StartCase, error: string, component: string): void {
5 |   const outcome = observeStartInput(scenario);
6 |   expect(outcome).toEqual({
                      ^
error: expect(received).toEqual(expected)

  {
    "pathsChanged": false,
    "result": {
      "exitCode": 78,
      "stderr": "",
-     "stdout": "{"ok":false,"error":"start_host_facts_unavailable","component":"term"}",
+     "stdout": "{"ok":false,"error":"start_host_facts_unavailable","component":"shell"}",
    },
    "runtimeCreated": false,
    "socketCreated": false,
    "unexpectedSpawns": 0,
  }

- Expected  - 1
+ Received  + 1

      at refused (/Users/michaeldaley/builds/m6-r1/tui/test/phase3b/m6-start-inputs.test.ts:6:19)
      at <anonymous> (/Users/michaeldaley/builds/m6-r1/tui/test/phase3b/m6-start-inputs.test.ts:33:3)
(fail) start refuses a missing TERM before composition [115.91ms]
(pass) start refuses an unresolved surface executable before composition [179.11ms]
(pass) start refuses an empty capability store before composition [176.49ms]
(pass) start refuses a capability record for a different binary before composition [182.59ms]
(lines omitted)
(fail) start refuses a missing TERM before composition [115.91ms]
(lines omitted)
 25 pass
 1 fail
 26 expect() calls
Ran 26 tests across 1 file. [3.10s]
(lines omitted)
Exit status: 1
~~~~~

416-break-5f-restore.log, SHA-256 5cb3d45563576c1b1bdee20a1c712c6c096e918452094beee90ba44733070d95

~~~~~text
Command: verify break 5f failed at its target assertion and restore apps/madbridge/src/commands/start.ts
18:01  9 users, load averages: 1.76 1.92 2.31
(fail) start refuses a missing TERM before composition [115.91ms]
(fail) start refuses a missing TERM before composition [115.91ms]
6 |   expect(outcome).toEqual({
 25 pass
 1 fail
Ran 26 tests across 1 file. [3.10s]
Exit status: 1
35e68ebcc89c5e700c7b48670ed65c8eb06f71a8c28a756233626e92d6c7f0fa  tui/apps/madbridge/src/commands/start.ts
35e68ebcc89c5e700c7b48670ed65c8eb06f71a8c28a756233626e92d6c7f0fa  -
exit status: 0
~~~~~

#### Break 5g

- 417-break-5g-diff.log, SHA-256 319012851c9c61bf1ed5230518770e7693247f2aca7fd6fdbddca13a5cfb8b9c
- 418-break-5g-runtime.log, SHA-256 ac7bdb4e4a96214baf2f983d3a504782445f2b9a4b9d9d171bc5e94e44080d1e
- 419-break-5g-wait.log, SHA-256 a08afd1ee13124ec1fbcb73e14b99b8ee3466f36681c74c42b10a2f37dac4b48
- 421-break-5g-test.log, SHA-256 669da6c50cde67efd6434007fc087d50727f8e3ee529c37db62c9ffc85df40dd
- 422-break-5g-restore.log, SHA-256 0d70dd0918d8ec5f5f3e10b758f9b85be29ae27fe2ac17c8a7fd1ac150f16d24

~~~~~text
Command: show the previous break verification and apply only break 5g to apps/madbridge/src/commands/start.ts
18:01  9 users, load averages: 1.76 1.92 2.31
exit status: 0
diff --git a/apps/madbridge/src/commands/start.ts b/apps/madbridge/src/commands/start.ts
index cb767f7..604e92c 100644
--- a/apps/madbridge/src/commands/start.ts
+++ b/apps/madbridge/src/commands/start.ts
@@ -117,7 +117,6 @@ export async function startCommand(flags: CommandFlags, ctx: CommandContext): Pr
         item.binary_sha256 === binary_sha256 && item.host.os_name === host.os_name
         && item.host.os_version === host.os_version && item.host.kernel_release === host.kernel_release);
       if (record === undefined) return fail("start_capability_record_unavailable", component);
-      if (record.binary_sha256 !== binary_sha256) return fail("start_capability_record_mismatch", component);
       observedHostFacts[surface] = { binary_sha256, cli_version: record.cli_version, host };
     } catch { return fail("start_capability_record_unavailable", component); }
   }
exit status: 0
~~~~~

421-break-5g-test.log, SHA-256 669da6c50cde67efd6434007fc087d50727f8e3ee529c37db62c9ffc85df40dd

~~~~~text
(lines omitted)
(pass) start refuses missing --envelope before preflight [113.41ms]
(pass) start refuses malformed --envelope before preflight [108.68ms]
(pass) start refuses missing --repository-root before preflight [112.16ms]
(pass) start refuses malformed --repository-root before preflight [109.46ms]
(pass) start refuses a file as --repository-root before preflight [113.41ms]
(pass) start refuses missing --worktree before preflight [109.69ms]
(pass) start refuses malformed --worktree before preflight [109.34ms]
(pass) start refuses a file as --worktree before preflight [106.45ms]
(pass) start refuses missing --working-directory before preflight [105.69ms]
(pass) start refuses malformed --working-directory before preflight [106.57ms]
(pass) start refuses a file as --working-directory before preflight [116.66ms]
(pass) start refuses missing --config-folder before preflight [105.19ms]
(pass) start refuses malformed --config-folder before preflight [111.36ms]
(pass) start refuses a file as --config-folder before preflight [116.20ms]
(pass) start refuses missing --managed-folder before preflight [107.79ms]
(pass) start refuses malformed --managed-folder before preflight [107.28ms]
(pass) start refuses a file as --managed-folder before preflight [116.22ms]
(pass) start refuses missing --approved-path before preflight [114.42ms]
(pass) start refuses malformed --approved-path before preflight [109.85ms]
(pass) start refuses a file as --approved-path before preflight [112.26ms]
(pass) start refuses a missing envelope file before preflight [109.46ms]
(pass) start refuses a malformed envelope before preflight [109.91ms]
(pass) start refuses a missing TERM before composition [112.28ms]
(pass) start refuses an unresolved surface executable before composition [175.24ms]
(pass) start refuses an empty capability store before composition [179.90ms]
1 | import { expect, test } from "bun:test";
2 | import { observeStartInput, startFlags, type StartCase } from "./m6-start-fixture";
3 |
4 | function refused(scenario: StartCase, error: string, component: string): void {
5 |   const outcome = observeStartInput(scenario);
6 |   expect(outcome).toEqual({
                      ^
error: expect(received).toEqual(expected)

  {
    "pathsChanged": false,
    "result": {
-     "exitCode": 78,
+     "exitCode": 1,
      "stderr": "",
-     "stdout": "{"ok":false,"error":"start_capability_record_mismatch","component":"claude-code.capability-record"}",
+     "stdout": "{"ok":false,"error":"start_component_failed","component":"managed_settings_unvalidated_source"}",
    },
    "runtimeCreated": false,
    "socketCreated": false,
    "unexpectedSpawns": 0,
  }

- Expected  - 2
+ Received  + 2

      at refused (/Users/michaeldaley/builds/m6-r1/tui/test/phase3b/m6-start-inputs.test.ts:6:19)
      at <anonymous> (/Users/michaeldaley/builds/m6-r1/tui/test/phase3b/m6-start-inputs.test.ts:45:3)
(fail) start refuses a capability record for a different binary before composition [188.46ms]
(lines omitted)
(fail) start refuses a capability record for a different binary before composition [188.46ms]
(lines omitted)
 25 pass
 1 fail
 26 expect() calls
Ran 26 tests across 1 file. [3.11s]
(lines omitted)
Exit status: 1
~~~~~

422-break-5g-restore.log, SHA-256 0d70dd0918d8ec5f5f3e10b758f9b85be29ae27fe2ac17c8a7fd1ac150f16d24

~~~~~text
Command: verify break 5g failed at its target assertion and restore apps/madbridge/src/commands/start.ts
18:01  9 users, load averages: 1.70 1.90 2.30
(fail) start refuses a capability record for a different binary before composition [188.46ms]
(fail) start refuses a capability record for a different binary before composition [188.46ms]
+     "stdout": "{"ok":false,"error":"start_component_failed","component":"managed_settings_unvalidated_source"}",
 25 pass
 1 fail
Ran 26 tests across 1 file. [3.11s]
Exit status: 1
35e68ebcc89c5e700c7b48670ed65c8eb06f71a8c28a756233626e92d6c7f0fa  tui/apps/madbridge/src/commands/start.ts
35e68ebcc89c5e700c7b48670ed65c8eb06f71a8c28a756233626e92d6c7f0fa  -
exit status: 0
~~~~~

#### Break 5h

- 423-break-5h-diff.log, SHA-256 59c737521d14a2ba5e069f0879e0e24f10c55286abc5d03b935abaa32d82898f
- 424-break-5h-runtime.log, SHA-256 828b030b699d1b1a6204179c77d615ca92e31474ec19c424fddd1ff5bedfedbf
- 425-break-5h-wait.log, SHA-256 6d1f1f501094087f4beba943817bfa72eb1cf207f9816d95dbb2b76c1239ef1c
- 427-break-5h-test.log, SHA-256 bdca99f1f8291f5eafa558da7414139177fee31ca51b91e1936e55f6d0fb00a6
- 428-break-5h-restore.log, SHA-256 676e02e659a4234bf382e85d9bca2b300e180d4d332e07fe68ec55eb6a9e5e5c

~~~~~text
Command: show the previous break verification and apply only break 5h to apps/madbridge/src/commands/start.ts
18:01  9 users, load averages: 1.70 1.90 2.30
exit status: 0
diff --git a/apps/madbridge/src/commands/start.ts b/apps/madbridge/src/commands/start.ts
index cb767f7..d7b4056 100644
--- a/apps/madbridge/src/commands/start.ts
+++ b/apps/madbridge/src/commands/start.ts
@@ -52,28 +52,28 @@ export async function startCommand(flags: CommandFlags, ctx: CommandContext): Pr
     : { exitCode, stdout: "", stderr: `Start failed (${error}): ${component}.\n` };
   const paths = new Map<string, string>();
   for (const key of requiredFlags) {
-    if (!Object.hasOwn(flags, key)) return fail("start_argument_missing", key);
+    if (!Object.hasOwn(flags, key)) return fail("start_component_failed", key);
     const value = flags[key];
     if (typeof value !== "string" || !(key === "approved-path" ? value.split(":") : [value]).every(cleanAbsolute)) {
-      return fail("start_argument_invalid", key);
+      return fail("start_component_failed", key);
     }
     paths.set(key, value);
   }
   const allowedFlags = new Set<string>([...requiredFlags, "json"]);
   if (Object.keys(flags).some(key => !allowedFlags.has(key)) || (Object.hasOwn(flags, "json") && flags.json !== true)) {
-    return fail("start_argument_invalid", "options");
+    return fail("start_component_failed", "options");
   }

   let envelope;
   try { envelope = readEnvelope(paths.get("envelope")!); }
-  catch { return fail("start_envelope_invalid", "envelope"); }
+  catch { return fail("start_component_failed", "envelope"); }
   for (const key of folderFlags) {
     try { paths.set(key, directory(paths.get(key)!)); }
-    catch { return fail("start_folder_invalid", key); }
+    catch { return fail("start_component_failed", key); }
   }
   const approvedPath = paths.get("approved-path")!;
   try { for (const entry of approvedPath.split(":")) directory(entry); }
-  catch { return fail("start_folder_invalid", "approved-path"); }
+  catch { return fail("start_component_failed", "approved-path"); }
   const repositoryRoot = paths.get("repository-root")!;
   const worktree = paths.get("worktree")!;
   const workingDirectory = paths.get("working-directory")!;
@@ -99,7 +99,7 @@ export async function startCommand(flags: CommandFlags, ctx: CommandContext): Pr
     let digest;
     try { if (registration) digest = executableDigest(approvedPath, registration.executable_name); }
     catch { /* An unreadable executable cannot supply its digest. */ }
-    if (digest === undefined) return fail("start_executable_unresolved", `${surface}.executable`);
+    if (digest === undefined) return fail("start_component_failed", `${surface}.executable`);
     binaryDigests.set(surface, digest);
   }

@@ -116,10 +116,10 @@ export async function startCommand(flags: CommandFlags, ctx: CommandContext): Pr
       const record = host.os_name === undefined ? records[0] : records.find(item =>
         item.binary_sha256 === binary_sha256 && item.host.os_name === host.os_name
         && item.host.os_version === host.os_version && item.host.kernel_release === host.kernel_release);
-      if (record === undefined) return fail("start_capability_record_unavailable", component);
+      if (record === undefined) return fail("start_component_failed", component);
       if (record.binary_sha256 !== binary_sha256) return fail("start_capability_record_mismatch", component);
       observedHostFacts[surface] = { binary_sha256, cli_version: record.cli_version, host };
-    } catch { return fail("start_capability_record_unavailable", component); }
+    } catch { return fail("start_component_failed", component); }
   }

   const controller = new AbortController();
exit status: 0
~~~~~

427-break-5h-test.log, SHA-256 bdca99f1f8291f5eafa558da7414139177fee31ca51b91e1936e55f6d0fb00a6

~~~~~text
(lines omitted)
test/phase3b/m6-start-inputs.test.ts:
1 | import { expect, test } from "bun:test";
2 | import { observeStartInput, startFlags, type StartCase } from "./m6-start-fixture";
3 |
4 | function refused(scenario: StartCase, error: string, component: string): void {
5 |   const outcome = observeStartInput(scenario);
6 |   expect(outcome).toEqual({
                      ^
error: expect(received).toEqual(expected)

  {
    "pathsChanged": false,
    "result": {
      "exitCode": 78,
      "stderr": "",
-     "stdout": "{"ok":false,"error":"start_argument_missing","component":"envelope"}",
+     "stdout": "{"ok":false,"error":"start_component_failed","component":"envelope"}",
    },
    "runtimeCreated": false,
    "socketCreated": false,
    "unexpectedSpawns": 0,
  }

- Expected  - 1
+ Received  + 1

      at refused (/Users/michaeldaley/builds/m6-r1/tui/test/phase3b/m6-start-inputs.test.ts:6:19)
      at <anonymous> (/Users/michaeldaley/builds/m6-r1/tui/test/phase3b/m6-start-inputs.test.ts:14:5)
(fail) start refuses missing --envelope before preflight [120.91ms]
1 | import { expect, test } from "bun:test";
2 | import { observeStartInput, startFlags, type StartCase } from "./m6-start-fixture";
3 |
4 | function refused(scenario: StartCase, error: string, component: string): void {
5 |   const outcome = observeStartInput(scenario);
6 |   expect(outcome).toEqual({
                      ^
error: expect(received).toEqual(expected)

  {
    "pathsChanged": false,
    "result": {
      "exitCode": 78,
      "stderr": "",
-     "stdout": "{"ok":false,"error":"start_argument_invalid","component":"envelope"}",
+     "stdout": "{"ok":false,"error":"start_component_failed","component":"envelope"}",
    },
    "runtimeCreated": false,
    "socketCreated": false,
    "unexpectedSpawns": 0,
  }

- Expected  - 1
+ Received  + 1

      at refused (/Users/michaeldaley/builds/m6-r1/tui/test/phase3b/m6-start-inputs.test.ts:6:19)
      at <anonymous> (/Users/michaeldaley/builds/m6-r1/tui/test/phase3b/m6-start-inputs.test.ts:17:5)
(fail) start refuses malformed --envelope before preflight [112.40ms]
1 | import { expect, test } from "bun:test";
2 | import { observeStartInput, startFlags, type StartCase } from "./m6-start-fixture";
3 |
4 | function refused(scenario: StartCase, error: string, component: string): void {
5 |   const outcome = observeStartInput(scenario);
6 |   expect(outcome).toEqual({
                      ^
error: expect(received).toEqual(expected)

  {
    "pathsChanged": false,
    "result": {
      "exitCode": 78,
      "stderr": "",
-     "stdout": "{"ok":false,"error":"start_argument_missing","component":"repository-root"}",
+     "stdout": "{"ok":false,"error":"start_component_failed","component":"repository-root"}",
    },
    "runtimeCreated": false,
    "socketCreated": false,
    "unexpectedSpawns": 0,
  }

- Expected  - 1
+ Received  + 1

      at refused (/Users/michaeldaley/builds/m6-r1/tui/test/phase3b/m6-start-inputs.test.ts:6:19)
      at <anonymous> (/Users/michaeldaley/builds/m6-r1/tui/test/phase3b/m6-start-inputs.test.ts:14:5)
(fail) start refuses missing --repository-root before preflight [111.19ms]
1 | import { expect, test } from "bun:test";
2 | import { observeStartInput, startFlags, type StartCase } from "./m6-start-fixture";
3 |
4 | function refused(scenario: StartCase, error: string, component: string): void {
5 |   const outcome = observeStartInput(scenario);
6 |   expect(outcome).toEqual({
                      ^
error: expect(received).toEqual(expected)

  {
    "pathsChanged": false,
    "result": {
      "exitCode": 78,
      "stderr": "",
-     "stdout": "{"ok":false,"error":"start_argument_invalid","component":"repository-root"}",
+     "stdout": "{"ok":false,"error":"start_component_failed","component":"repository-root"}",
    },
    "runtimeCreated": false,
    "socketCreated": false,
    "unexpectedSpawns": 0,
  }

- Expected  - 1
+ Received  + 1

      at refused (/Users/michaeldaley/builds/m6-r1/tui/test/phase3b/m6-start-inputs.test.ts:6:19)
      at <anonymous> (/Users/michaeldaley/builds/m6-r1/tui/test/phase3b/m6-start-inputs.test.ts:17:5)
(fail) start refuses malformed --repository-root before preflight [110.22ms]
1 | import { expect, test } from "bun:test";
2 | import { observeStartInput, startFlags, type StartCase } from "./m6-start-fixture";
3 |
4 | function refused(scenario: StartCase, error: string, component: string): void {
5 |   const outcome = observeStartInput(scenario);
6 |   expect(outcome).toEqual({
                      ^
error: expect(received).toEqual(expected)

  {
    "pathsChanged": false,
    "result": {
      "exitCode": 78,
      "stderr": "",
-     "stdout": "{"ok":false,"error":"start_folder_invalid","component":"repository-root"}",
+     "stdout": "{"ok":false,"error":"start_component_failed","component":"repository-root"}",
    },
    "runtimeCreated": false,
    "socketCreated": false,
    "unexpectedSpawns": 0,
  }

- Expected  - 1
+ Received  + 1

      at refused (/Users/michaeldaley/builds/m6-r1/tui/test/phase3b/m6-start-inputs.test.ts:6:19)
      at <anonymous> (/Users/michaeldaley/builds/m6-r1/tui/test/phase3b/m6-start-inputs.test.ts:20:5)
(fail) start refuses a file as --repository-root before preflight [113.15ms]
1 | import { expect, test } from "bun:test";
2 | import { observeStartInput, startFlags, type StartCase } from "./m6-start-fixture";
3 |
4 | function refused(scenario: StartCase, error: string, component: string): void {
5 |   const outcome = observeStartInput(scenario);
6 |   expect(outcome).toEqual({
                      ^
error: expect(received).toEqual(expected)

  {
    "pathsChanged": false,
    "result": {
      "exitCode": 78,
      "stderr": "",
-     "stdout": "{"ok":false,"error":"start_argument_missing","component":"worktree"}",
+     "stdout": "{"ok":false,"error":"start_component_failed","component":"worktree"}",
    },
    "runtimeCreated": false,
    "socketCreated": false,
    "unexpectedSpawns": 0,
  }

- Expected  - 1
+ Received  + 1

      at refused (/Users/michaeldaley/builds/m6-r1/tui/test/phase3b/m6-start-inputs.test.ts:6:19)
      at <anonymous> (/Users/michaeldaley/builds/m6-r1/tui/test/phase3b/m6-start-inputs.test.ts:14:5)
(fail) start refuses missing --worktree before preflight [111.80ms]
1 | import { expect, test } from "bun:test";
2 | import { observeStartInput, startFlags, type StartCase } from "./m6-start-fixture";
3 |
4 | function refused(scenario: StartCase, error: string, component: string): void {
5 |   const outcome = observeStartInput(scenario);
6 |   expect(outcome).toEqual({
                      ^
error: expect(received).toEqual(expected)

  {
    "pathsChanged": false,
    "result": {
      "exitCode": 78,
      "stderr": "",
-     "stdout": "{"ok":false,"error":"start_argument_invalid","component":"worktree"}",
+     "stdout": "{"ok":false,"error":"start_component_failed","component":"worktree"}",
    },
    "runtimeCreated": false,
    "socketCreated": false,
    "unexpectedSpawns": 0,
  }

- Expected  - 1
+ Received  + 1

      at refused (/Users/michaeldaley/builds/m6-r1/tui/test/phase3b/m6-start-inputs.test.ts:6:19)
      at <anonymous> (/Users/michaeldaley/builds/m6-r1/tui/test/phase3b/m6-start-inputs.test.ts:17:5)
(fail) start refuses malformed --worktree before preflight [112.44ms]
1 | import { expect, test } from "bun:test";
2 | import { observeStartInput, startFlags, type StartCase } from "./m6-start-fixture";
3 |
4 | function refused(scenario: StartCase, error: string, component: string): void {
5 |   const outcome = observeStartInput(scenario);
6 |   expect(outcome).toEqual({
                      ^
error: expect(received).toEqual(expected)

  {
    "pathsChanged": false,
    "result": {
      "exitCode": 78,
      "stderr": "",
-     "stdout": "{"ok":false,"error":"start_folder_invalid","component":"worktree"}",
+     "stdout": "{"ok":false,"error":"start_component_failed","component":"worktree"}",
    },
    "runtimeCreated": false,
    "socketCreated": false,
    "unexpectedSpawns": 0,
  }

- Expected  - 1
+ Received  + 1

      at refused (/Users/michaeldaley/builds/m6-r1/tui/test/phase3b/m6-start-inputs.test.ts:6:19)
      at <anonymous> (/Users/michaeldaley/builds/m6-r1/tui/test/phase3b/m6-start-inputs.test.ts:20:5)
(fail) start refuses a file as --worktree before preflight [113.78ms]
1 | import { expect, test } from "bun:test";
2 | import { observeStartInput, startFlags, type StartCase } from "./m6-start-fixture";
3 |
4 | function refused(scenario: StartCase, error: string, component: string): void {
5 |   const outcome = observeStartInput(scenario);
6 |   expect(outcome).toEqual({
                      ^
error: expect(received).toEqual(expected)

  {
    "pathsChanged": false,
    "result": {
      "exitCode": 78,
      "stderr": "",
-     "stdout": "{"ok":false,"error":"start_argument_missing","component":"working-directory"}",
+     "stdout": "{"ok":false,"error":"start_component_failed","component":"working-directory"}",
    },
    "runtimeCreated": false,
    "socketCreated": false,
    "unexpectedSpawns": 0,
  }

- Expected  - 1
+ Received  + 1

      at refused (/Users/michaeldaley/builds/m6-r1/tui/test/phase3b/m6-start-inputs.test.ts:6:19)
      at <anonymous> (/Users/michaeldaley/builds/m6-r1/tui/test/phase3b/m6-start-inputs.test.ts:14:5)
(fail) start refuses missing --working-directory before preflight [111.55ms]
1 | import { expect, test } from "bun:test";
2 | import { observeStartInput, startFlags, type StartCase } from "./m6-start-fixture";
3 |
4 | function refused(scenario: StartCase, error: string, component: string): void {
5 |   const outcome = observeStartInput(scenario);
6 |   expect(outcome).toEqual({
                      ^
error: expect(received).toEqual(expected)

  {
    "pathsChanged": false,
    "result": {
      "exitCode": 78,
      "stderr": "",
-     "stdout": "{"ok":false,"error":"start_argument_invalid","component":"working-directory"}",
+     "stdout": "{"ok":false,"error":"start_component_failed","component":"working-directory"}",
    },
    "runtimeCreated": false,
    "socketCreated": false,
    "unexpectedSpawns": 0,
  }

- Expected  - 1
+ Received  + 1

      at refused (/Users/michaeldaley/builds/m6-r1/tui/test/phase3b/m6-start-inputs.test.ts:6:19)
      at <anonymous> (/Users/michaeldaley/builds/m6-r1/tui/test/phase3b/m6-start-inputs.test.ts:17:5)
(fail) start refuses malformed --working-directory before preflight [113.04ms]
1 | import { expect, test } from "bun:test";
2 | import { observeStartInput, startFlags, type StartCase } from "./m6-start-fixture";
3 |
4 | function refused(scenario: StartCase, error: string, component: string): void {
5 |   const outcome = observeStartInput(scenario);
6 |   expect(outcome).toEqual({
                      ^
error: expect(received).toEqual(expected)

  {
    "pathsChanged": false,
    "result": {
      "exitCode": 78,
      "stderr": "",
-     "stdout": "{"ok":false,"error":"start_folder_invalid","component":"working-directory"}",
+     "stdout": "{"ok":false,"error":"start_component_failed","component":"working-directory"}",
    },
    "runtimeCreated": false,
    "socketCreated": false,
    "unexpectedSpawns": 0,
  }

- Expected  - 1
+ Received  + 1

      at refused (/Users/michaeldaley/builds/m6-r1/tui/test/phase3b/m6-start-inputs.test.ts:6:19)
      at <anonymous> (/Users/michaeldaley/builds/m6-r1/tui/test/phase3b/m6-start-inputs.test.ts:20:5)
(fail) start refuses a file as --working-directory before preflight [108.71ms]
1 | import { expect, test } from "bun:test";
2 | import { observeStartInput, startFlags, type StartCase } from "./m6-start-fixture";
3 |
4 | function refused(scenario: StartCase, error: string, component: string): void {
5 |   const outcome = observeStartInput(scenario);
6 |   expect(outcome).toEqual({
                      ^
error: expect(received).toEqual(expected)

  {
    "pathsChanged": false,
    "result": {
      "exitCode": 78,
      "stderr": "",
-     "stdout": "{"ok":false,"error":"start_argument_missing","component":"config-folder"}",
+     "stdout": "{"ok":false,"error":"start_component_failed","component":"config-folder"}",
    },
    "runtimeCreated": false,
    "socketCreated": false,
    "unexpectedSpawns": 0,
  }

- Expected  - 1
+ Received  + 1

      at refused (/Users/michaeldaley/builds/m6-r1/tui/test/phase3b/m6-start-inputs.test.ts:6:19)
      at <anonymous> (/Users/michaeldaley/builds/m6-r1/tui/test/phase3b/m6-start-inputs.test.ts:14:5)
(fail) start refuses missing --config-folder before preflight [112.08ms]
1 | import { expect, test } from "bun:test";
2 | import { observeStartInput, startFlags, type StartCase } from "./m6-start-fixture";
3 |
4 | function refused(scenario: StartCase, error: string, component: string): void {
5 |   const outcome = observeStartInput(scenario);
6 |   expect(outcome).toEqual({
                      ^
error: expect(received).toEqual(expected)

  {
    "pathsChanged": false,
    "result": {
      "exitCode": 78,
      "stderr": "",
-     "stdout": "{"ok":false,"error":"start_argument_invalid","component":"config-folder"}",
+     "stdout": "{"ok":false,"error":"start_component_failed","component":"config-folder"}",
    },
    "runtimeCreated": false,
    "socketCreated": false,
    "unexpectedSpawns": 0,
  }

- Expected  - 1
+ Received  + 1

      at refused (/Users/michaeldaley/builds/m6-r1/tui/test/phase3b/m6-start-inputs.test.ts:6:19)
      at <anonymous> (/Users/michaeldaley/builds/m6-r1/tui/test/phase3b/m6-start-inputs.test.ts:17:5)
(fail) start refuses malformed --config-folder before preflight [109.56ms]
1 | import { expect, test } from "bun:test";
2 | import { observeStartInput, startFlags, type StartCase } from "./m6-start-fixture";
3 |
4 | function refused(scenario: StartCase, error: string, component: string): void {
5 |   const outcome = observeStartInput(scenario);
6 |   expect(outcome).toEqual({
                      ^
error: expect(received).toEqual(expected)

  {
    "pathsChanged": false,
    "result": {
      "exitCode": 78,
      "stderr": "",
-     "stdout": "{"ok":false,"error":"start_folder_invalid","component":"config-folder"}",
+     "stdout": "{"ok":false,"error":"start_component_failed","component":"config-folder"}",
    },
    "runtimeCreated": false,
    "socketCreated": false,
    "unexpectedSpawns": 0,
  }

- Expected  - 1
+ Received  + 1

      at refused (/Users/michaeldaley/builds/m6-r1/tui/test/phase3b/m6-start-inputs.test.ts:6:19)
      at <anonymous> (/Users/michaeldaley/builds/m6-r1/tui/test/phase3b/m6-start-inputs.test.ts:20:5)
(fail) start refuses a file as --config-folder before preflight [114.26ms]
1 | import { expect, test } from "bun:test";
2 | import { observeStartInput, startFlags, type StartCase } from "./m6-start-fixture";
3 |
4 | function refused(scenario: StartCase, error: string, component: string): void {
5 |   const outcome = observeStartInput(scenario);
6 |   expect(outcome).toEqual({
                      ^
error: expect(received).toEqual(expected)

  {
    "pathsChanged": false,
    "result": {
      "exitCode": 78,
      "stderr": "",
-     "stdout": "{"ok":false,"error":"start_argument_missing","component":"managed-folder"}",
+     "stdout": "{"ok":false,"error":"start_component_failed","component":"managed-folder"}",
    },
    "runtimeCreated": false,
    "socketCreated": false,
    "unexpectedSpawns": 0,
  }

- Expected  - 1
+ Received  + 1

      at refused (/Users/michaeldaley/builds/m6-r1/tui/test/phase3b/m6-start-inputs.test.ts:6:19)
      at <anonymous> (/Users/michaeldaley/builds/m6-r1/tui/test/phase3b/m6-start-inputs.test.ts:14:5)
(fail) start refuses missing --managed-folder before preflight [111.85ms]
1 | import { expect, test } from "bun:test";
2 | import { observeStartInput, startFlags, type StartCase } from "./m6-start-fixture";
3 |
4 | function refused(scenario: StartCase, error: string, component: string): void {
5 |   const outcome = observeStartInput(scenario);
6 |   expect(outcome).toEqual({
                      ^
error: expect(received).toEqual(expected)

  {
    "pathsChanged": false,
    "result": {
      "exitCode": 78,
      "stderr": "",
-     "stdout": "{"ok":false,"error":"start_argument_invalid","component":"managed-folder"}",
+     "stdout": "{"ok":false,"error":"start_component_failed","component":"managed-folder"}",
    },
    "runtimeCreated": false,
    "socketCreated": false,
    "unexpectedSpawns": 0,
  }

- Expected  - 1
+ Received  + 1

      at refused (/Users/michaeldaley/builds/m6-r1/tui/test/phase3b/m6-start-inputs.test.ts:6:19)
      at <anonymous> (/Users/michaeldaley/builds/m6-r1/tui/test/phase3b/m6-start-inputs.test.ts:17:5)
(fail) start refuses malformed --managed-folder before preflight [113.16ms]
1 | import { expect, test } from "bun:test";
2 | import { observeStartInput, startFlags, type StartCase } from "./m6-start-fixture";
3 |
4 | function refused(scenario: StartCase, error: string, component: string): void {
5 |   const outcome = observeStartInput(scenario);
6 |   expect(outcome).toEqual({
                      ^
error: expect(received).toEqual(expected)

  {
    "pathsChanged": false,
    "result": {
      "exitCode": 78,
      "stderr": "",
-     "stdout": "{"ok":false,"error":"start_folder_invalid","component":"managed-folder"}",
+     "stdout": "{"ok":false,"error":"start_component_failed","component":"managed-folder"}",
    },
    "runtimeCreated": false,
    "socketCreated": false,
    "unexpectedSpawns": 0,
  }

- Expected  - 1
+ Received  + 1

      at refused (/Users/michaeldaley/builds/m6-r1/tui/test/phase3b/m6-start-inputs.test.ts:6:19)
      at <anonymous> (/Users/michaeldaley/builds/m6-r1/tui/test/phase3b/m6-start-inputs.test.ts:20:5)
(fail) start refuses a file as --managed-folder before preflight [114.02ms]
1 | import { expect, test } from "bun:test";
2 | import { observeStartInput, startFlags, type StartCase } from "./m6-start-fixture";
3 |
4 | function refused(scenario: StartCase, error: string, component: string): void {
5 |   const outcome = observeStartInput(scenario);
6 |   expect(outcome).toEqual({
                      ^
error: expect(received).toEqual(expected)

  {
    "pathsChanged": false,
    "result": {
      "exitCode": 78,
      "stderr": "",
-     "stdout": "{"ok":false,"error":"start_argument_missing","component":"approved-path"}",
+     "stdout": "{"ok":false,"error":"start_component_failed","component":"approved-path"}",
    },
    "runtimeCreated": false,
    "socketCreated": false,
    "unexpectedSpawns": 0,
  }

- Expected  - 1
+ Received  + 1

      at refused (/Users/michaeldaley/builds/m6-r1/tui/test/phase3b/m6-start-inputs.test.ts:6:19)
      at <anonymous> (/Users/michaeldaley/builds/m6-r1/tui/test/phase3b/m6-start-inputs.test.ts:14:5)
(fail) start refuses missing --approved-path before preflight [113.62ms]
1 | import { expect, test } from "bun:test";
2 | import { observeStartInput, startFlags, type StartCase } from "./m6-start-fixture";
3 |
4 | function refused(scenario: StartCase, error: string, component: string): void {
5 |   const outcome = observeStartInput(scenario);
6 |   expect(outcome).toEqual({
                      ^
error: expect(received).toEqual(expected)

  {
    "pathsChanged": false,
    "result": {
      "exitCode": 78,
      "stderr": "",
-     "stdout": "{"ok":false,"error":"start_argument_invalid","component":"approved-path"}",
+     "stdout": "{"ok":false,"error":"start_component_failed","component":"approved-path"}",
    },
    "runtimeCreated": false,
    "socketCreated": false,
    "unexpectedSpawns": 0,
  }

- Expected  - 1
+ Received  + 1

      at refused (/Users/michaeldaley/builds/m6-r1/tui/test/phase3b/m6-start-inputs.test.ts:6:19)
      at <anonymous> (/Users/michaeldaley/builds/m6-r1/tui/test/phase3b/m6-start-inputs.test.ts:17:5)
(fail) start refuses malformed --approved-path before preflight [110.63ms]
1 | import { expect, test } from "bun:test";
2 | import { observeStartInput, startFlags, type StartCase } from "./m6-start-fixture";
3 |
4 | function refused(scenario: StartCase, error: string, component: string): void {
5 |   const outcome = observeStartInput(scenario);
6 |   expect(outcome).toEqual({
                      ^
error: expect(received).toEqual(expected)

  {
    "pathsChanged": false,
    "result": {
      "exitCode": 78,
      "stderr": "",
-     "stdout": "{"ok":false,"error":"start_folder_invalid","component":"approved-path"}",
+     "stdout": "{"ok":false,"error":"start_component_failed","component":"approved-path"}",
    },
    "runtimeCreated": false,
    "socketCreated": false,
    "unexpectedSpawns": 0,
  }

- Expected  - 1
+ Received  + 1

      at refused (/Users/michaeldaley/builds/m6-r1/tui/test/phase3b/m6-start-inputs.test.ts:6:19)
      at <anonymous> (/Users/michaeldaley/builds/m6-r1/tui/test/phase3b/m6-start-inputs.test.ts:20:5)
(fail) start refuses a file as --approved-path before preflight [112.15ms]
1 | import { expect, test } from "bun:test";
2 | import { observeStartInput, startFlags, type StartCase } from "./m6-start-fixture";
3 |
4 | function refused(scenario: StartCase, error: string, component: string): void {
5 |   const outcome = observeStartInput(scenario);
6 |   expect(outcome).toEqual({
                      ^
error: expect(received).toEqual(expected)

  {
    "pathsChanged": false,
    "result": {
      "exitCode": 78,
      "stderr": "",
-     "stdout": "{"ok":false,"error":"start_envelope_invalid","component":"envelope"}",
+     "stdout": "{"ok":false,"error":"start_component_failed","component":"envelope"}",
    },
    "runtimeCreated": false,
    "socketCreated": false,
    "unexpectedSpawns": 0,
  }

- Expected  - 1
+ Received  + 1

      at refused (/Users/michaeldaley/builds/m6-r1/tui/test/phase3b/m6-start-inputs.test.ts:6:19)
      at <anonymous> (/Users/michaeldaley/builds/m6-r1/tui/test/phase3b/m6-start-inputs.test.ts:25:3)
(fail) start refuses a missing envelope file before preflight [108.60ms]
1 | import { expect, test } from "bun:test";
2 | import { observeStartInput, startFlags, type StartCase } from "./m6-start-fixture";
3 |
4 | function refused(scenario: StartCase, error: string, component: string): void {
5 |   const outcome = observeStartInput(scenario);
6 |   expect(outcome).toEqual({
                      ^
error: expect(received).toEqual(expected)

  {
    "pathsChanged": false,
    "result": {
      "exitCode": 78,
      "stderr": "",
-     "stdout": "{"ok":false,"error":"start_envelope_invalid","component":"envelope"}",
+     "stdout": "{"ok":false,"error":"start_component_failed","component":"envelope"}",
    },
    "runtimeCreated": false,
    "socketCreated": false,
    "unexpectedSpawns": 0,
  }

- Expected  - 1
+ Received  + 1

      at refused (/Users/michaeldaley/builds/m6-r1/tui/test/phase3b/m6-start-inputs.test.ts:6:19)
      at <anonymous> (/Users/michaeldaley/builds/m6-r1/tui/test/phase3b/m6-start-inputs.test.ts:29:3)
(fail) start refuses a malformed envelope before preflight [109.43ms]
(pass) start refuses a missing TERM before composition [114.91ms]
1 | import { expect, test } from "bun:test";
2 | import { observeStartInput, startFlags, type StartCase } from "./m6-start-fixture";
3 |
4 | function refused(scenario: StartCase, error: string, component: string): void {
5 |   const outcome = observeStartInput(scenario);
6 |   expect(outcome).toEqual({
                      ^
error: expect(received).toEqual(expected)

  {
    "pathsChanged": false,
    "result": {
      "exitCode": 78,
      "stderr": "",
-     "stdout": "{"ok":false,"error":"start_executable_unresolved","component":"claude-code.executable"}",
+     "stdout": "{"ok":false,"error":"start_component_failed","component":"claude-code.executable"}",
    },
    "runtimeCreated": false,
    "socketCreated": false,
    "unexpectedSpawns": 0,
  }

- Expected  - 1
+ Received  + 1

      at refused (/Users/michaeldaley/builds/m6-r1/tui/test/phase3b/m6-start-inputs.test.ts:6:19)
      at <anonymous> (/Users/michaeldaley/builds/m6-r1/tui/test/phase3b/m6-start-inputs.test.ts:37:3)
(fail) start refuses an unresolved surface executable before composition [173.35ms]
1 | import { expect, test } from "bun:test";
2 | import { observeStartInput, startFlags, type StartCase } from "./m6-start-fixture";
3 |
4 | function refused(scenario: StartCase, error: string, component: string): void {
5 |   const outcome = observeStartInput(scenario);
6 |   expect(outcome).toEqual({
                      ^
error: expect(received).toEqual(expected)

  {
    "pathsChanged": false,
    "result": {
      "exitCode": 78,
      "stderr": "",
-     "stdout": "{"ok":false,"error":"start_capability_record_unavailable","component":"claude-code.capability-record"}",
+     "stdout": "{"ok":false,"error":"start_component_failed","component":"claude-code.capability-record"}",
    },
    "runtimeCreated": false,
    "socketCreated": false,
    "unexpectedSpawns": 0,
  }

- Expected  - 1
+ Received  + 1

      at refused (/Users/michaeldaley/builds/m6-r1/tui/test/phase3b/m6-start-inputs.test.ts:6:19)
      at <anonymous> (/Users/michaeldaley/builds/m6-r1/tui/test/phase3b/m6-start-inputs.test.ts:41:3)
(fail) start refuses an empty capability store before composition [178.53ms]
(pass) start refuses a capability record for a different binary before composition [181.90ms]
(lines omitted)
 2 pass
 24 fail
 26 expect() calls
Ran 26 tests across 1 file. [3.14s]
(lines omitted)
Exit status: 1
~~~~~

428-break-5h-restore.log, SHA-256 676e02e659a4234bf382e85d9bca2b300e180d4d332e07fe68ec55eb6a9e5e5c

~~~~~text
Command: verify break 5h failed at its target assertion and restore apps/madbridge/src/commands/start.ts
18:02  9 users, load averages: 1.97 1.94 2.29
(fail) start refuses missing --envelope before preflight [120.91ms]
(fail) start refuses malformed --envelope before preflight [112.40ms]
(fail) start refuses missing --repository-root before preflight [111.19ms]
(fail) start refuses malformed --repository-root before preflight [110.22ms]
(fail) start refuses a file as --repository-root before preflight [113.15ms]
(fail) start refuses missing --worktree before preflight [111.80ms]
(fail) start refuses malformed --worktree before preflight [112.44ms]
(fail) start refuses a file as --worktree before preflight [113.78ms]
(fail) start refuses missing --working-directory before preflight [111.55ms]
(fail) start refuses malformed --working-directory before preflight [113.04ms]
(fail) start refuses a file as --working-directory before preflight [108.71ms]
(fail) start refuses missing --config-folder before preflight [112.08ms]
(fail) start refuses malformed --config-folder before preflight [109.56ms]
(fail) start refuses a file as --config-folder before preflight [114.26ms]
(fail) start refuses missing --managed-folder before preflight [111.85ms]
(fail) start refuses malformed --managed-folder before preflight [113.16ms]
(fail) start refuses a file as --managed-folder before preflight [114.02ms]
(fail) start refuses missing --approved-path before preflight [113.62ms]
(fail) start refuses malformed --approved-path before preflight [110.63ms]
(fail) start refuses a file as --approved-path before preflight [112.15ms]
(fail) start refuses a missing envelope file before preflight [108.60ms]
(fail) start refuses a malformed envelope before preflight [109.43ms]
(fail) start refuses an unresolved surface executable before composition [173.35ms]
(fail) start refuses an empty capability store before composition [178.53ms]
6 |   expect(outcome).toEqual({
6 |   expect(outcome).toEqual({
6 |   expect(outcome).toEqual({
6 |   expect(outcome).toEqual({
6 |   expect(outcome).toEqual({
6 |   expect(outcome).toEqual({
6 |   expect(outcome).toEqual({
6 |   expect(outcome).toEqual({
6 |   expect(outcome).toEqual({
6 |   expect(outcome).toEqual({
6 |   expect(outcome).toEqual({
6 |   expect(outcome).toEqual({
6 |   expect(outcome).toEqual({
6 |   expect(outcome).toEqual({
6 |   expect(outcome).toEqual({
6 |   expect(outcome).toEqual({
6 |   expect(outcome).toEqual({
6 |   expect(outcome).toEqual({
6 |   expect(outcome).toEqual({
6 |   expect(outcome).toEqual({
6 |   expect(outcome).toEqual({
6 |   expect(outcome).toEqual({
6 |   expect(outcome).toEqual({
6 |   expect(outcome).toEqual({
 2 pass
 24 fail
Ran 26 tests across 1 file. [3.14s]
Exit status: 1
35e68ebcc89c5e700c7b48670ed65c8eb06f71a8c28a756233626e92d6c7f0fa  tui/apps/madbridge/src/commands/start.ts
35e68ebcc89c5e700c7b48670ed65c8eb06f71a8c28a756233626e92d6c7f0fa  -
exit status: 0
~~~~~

### Existing files, pin changes and test inventory

All quoted diffs have trailing whitespace removed. The combined file diff is from 488-amended-existing-file-diffs.log, SHA-256 7baaf4ef857e8b15744884d0e7037749a7eda063aa5a0bf73f3669d4b8d6aec4.

~~~~~text
Command: amended-existing-file-diffs
19:05  9 users, load averages: 4.45 3.64 2.81
diff --git a/apps/madbridge/src/cli.ts b/apps/madbridge/src/cli.ts
index 8e71f49..2a6b1bb 100644
--- a/apps/madbridge/src/cli.ts
+++ b/apps/madbridge/src/cli.ts
@@ -56,7 +56,7 @@ Usage: madv-tui <command> [options]
 Commands:
   init              Preview and create the host storage root (no repository writes)
   doctor            Read-only environment health checks
-  start             Present but not certified — live startup requires Phase 3B
+  start             Launch a governed session and open its TUI (--envelope <file> --repository-root <dir> --worktree <dir> --working-directory <dir> --config-folder <dir> --managed-folder <dir> --approved-path <path>)
   status            Reserved external-control name — no external control plane
   pause             Reserved external-control name — no external control plane
   resume            Reserved external-control name — no external control plane
diff --git a/apps/madbridge/src/commands/start.ts b/apps/madbridge/src/commands/start.ts
index fe64446..cb767f7 100644
--- a/apps/madbridge/src/commands/start.ts
+++ b/apps/madbridge/src/commands/start.ts
@@ -1,28 +1,157 @@
-// apps/madbridge/src/commands/start.ts
-// start — the Phase 3A production gate (spec section 4.2).
-//
-// Production `start` contains no path to the live runtime. It is a constant:
-// no flag, positional argument, environment variable, debug branch, dynamic
-// import, or alternate argument path reaches a runtime, and the command
-// performs no filesystem inspection and imports no runtime module.
-//
-// Removing this gate is a Phase 3B certification event, not an incidental
-// edit. See spec section 4.2 for the evidence the certification commit cites.
-
+import { accessSync, closeSync, constants, fstatSync, openSync, readFileSync, realpathSync, statSync } from "node:fs";
+import { userInfo } from "node:os";
+import { isAbsolute, join, resolve } from "node:path";
+import { ADAPTER_REGISTRY, parseTaskEnvelope, type ObservedSurfaceFacts, type SurfaceId } from "@madventures/protocol";
+import { proposeStorageRoot, readCapabilityRecords } from "@madventures/storage";
+import { composeLiveSession } from "../tui/live/composition";
+import { HostFactError, observeHostFacts } from "./host-facts";
 import type { CommandFlags, CommandContext, CommandResult } from "./types";

-const HUMAN_LINE =
-  "Live runtime not certified. Phase 3A runtime foundation is present; live startup requires Phase 3B certification.";
+const requiredFlags = ["envelope", "repository-root", "worktree", "working-directory", "config-folder", "managed-folder", "approved-path"] as const;
+const folderFlags = ["repository-root", "worktree", "working-directory", "config-folder", "managed-folder"] as const;
+type StartFailure = "start_argument_missing" | "start_argument_invalid" | "start_envelope_invalid" | "start_folder_invalid"
+  | "start_host_facts_unavailable" | "start_executable_unresolved" | "start_capability_record_unavailable"
+  | "start_capability_record_mismatch" | "start_storage_root_invalid" | "start_component_failed";
+
+function cleanAbsolute(path: string): boolean {
+  return isAbsolute(path) && resolve(path) === path && !path.includes("\0");
+}
+
+function readEnvelope(path: string) {
+  const fd = openSync(path, constants.O_RDONLY | constants.O_NONBLOCK);
+  try {
+    if (!fstatSync(fd).isFile()) throw new Error("expected an envelope file");
+    return parseTaskEnvelope(JSON.parse(readFileSync(fd, "utf8")));
+  } finally { closeSync(fd); }
+}
+
+function directory(path: string): string {
+  const target = realpathSync(path);
+  if (!statSync(target).isDirectory()) throw new Error("expected a folder");
+  accessSync(target, constants.R_OK | constants.X_OK);
+  return target;
+}
+
+function executableDigest(approvedPath: string, executable: string): string | undefined {
+  let found: string | undefined;
+  for (const entry of approvedPath.split(":")) {
+    try {
+      const path = realpathSync(join(entry, executable));
+      if (!isAbsolute(path) || !statSync(path).isFile()) continue;
+      accessSync(path, constants.X_OK);
+      found = path;
+      break;
+    } catch { /* Search only the approved PATH. */ }
+  }
+  if (found !== undefined) return new Bun.CryptoHasher("sha256").update(readFileSync(found)).digest("hex");
+}

-const JSON_BODY =
-  '{"ok":false,"error":"live_runtime_not_certified","hint":"Phase 3A runtime foundation is present; live startup requires Phase 3B certification."}';
+export async function startCommand(flags: CommandFlags, ctx: CommandContext): Promise<CommandResult> {
+  const fail = (error: StartFailure, component: string, exitCode = 78): CommandResult => ctx.json
+    ? { exitCode, stdout: JSON.stringify({ ok: false, error, component }), stderr: "" }
+    : { exitCode, stdout: "", stderr: `Start failed (${error}): ${component}.\n` };
+  const paths = new Map<string, string>();
+  for (const key of requiredFlags) {
+    if (!Object.hasOwn(flags, key)) return fail("start_argument_missing", key);
+    const value = flags[key];
+    if (typeof value !== "string" || !(key === "approved-path" ? value.split(":") : [value]).every(cleanAbsolute)) {
+      return fail("start_argument_invalid", key);
+    }
+    paths.set(key, value);
+  }
+  const allowedFlags = new Set<string>([...requiredFlags, "json"]);
+  if (Object.keys(flags).some(key => !allowedFlags.has(key)) || (Object.hasOwn(flags, "json") && flags.json !== true)) {
+    return fail("start_argument_invalid", "options");
+  }
+
+  let envelope;
+  try { envelope = readEnvelope(paths.get("envelope")!); }
+  catch { return fail("start_envelope_invalid", "envelope"); }
+  for (const key of folderFlags) {
+    try { paths.set(key, directory(paths.get(key)!)); }
+    catch { return fail("start_folder_invalid", key); }
+  }
+  const approvedPath = paths.get("approved-path")!;
+  try { for (const entry of approvedPath.split(":")) directory(entry); }
+  catch { return fail("start_folder_invalid", "approved-path"); }
+  const repositoryRoot = paths.get("repository-root")!;
+  const worktree = paths.get("worktree")!;
+  const workingDirectory = paths.get("working-directory")!;
+  const configFolder = paths.get("config-folder")!;
+  const managedFolder = paths.get("managed-folder")!;
+
+  const ambient = process.env;
+  const storageRootOverride = ambient.MADV_STORAGE_DIR;
+  let observed;
+  let user;
+  try {
+    observed = observeHostFacts(process.platform, ambient);
+    if (observed === undefined) return fail("start_host_facts_unavailable", "platform");
+    user = userInfo();
+  } catch (error) {
+    return fail("start_host_facts_unavailable", error instanceof HostFactError ? error.field : "installation");
+  }
+  const { host, hostCapabilities } = observed;
+  const now = new Date().toISOString();
+  const binaryDigests = new Map<SurfaceId, string>();
+  for (const { surface } of envelope.executions) {
+    const registration = ADAPTER_REGISTRY.get(surface);
+    let digest;
+    try { if (registration) digest = executableDigest(approvedPath, registration.executable_name); }
+    catch { /* An unreadable executable cannot supply its digest. */ }
+    if (digest === undefined) return fail("start_executable_unresolved", `${surface}.executable`);
+    binaryDigests.set(surface, digest);
+  }
+
+  let storageRoot;
+  try {
+    storageRoot = proposeStorageRoot(storageRootOverride === undefined ? {} : { MADV_STORAGE_DIR: storageRootOverride }, repositoryRoot, worktree);
+    if (!cleanAbsolute(storageRoot)) return fail("start_storage_root_invalid", "storage-root");
+  } catch { return fail("start_storage_root_invalid", "storage-root"); }
+  const observedHostFacts: Partial<Record<SurfaceId, ObservedSurfaceFacts>> = {};
+  for (const [surface, binary_sha256] of binaryDigests) {
+    const component = `${surface}.capability-record`;
+    try {
+      const records = readCapabilityRecords(storageRoot, repositoryRoot, worktree, surface);
+      const record = host.os_name === undefined ? records[0] : records.find(item =>
+        item.binary_sha256 === binary_sha256 && item.host.os_name === host.os_name
+        && item.host.os_version === host.os_version && item.host.kernel_release === host.kernel_release);
+      if (record === undefined) return fail("start_capability_record_unavailable", component);
+      if (record.binary_sha256 !== binary_sha256) return fail("start_capability_record_mismatch", component);
+      observedHostFacts[surface] = { binary_sha256, cli_version: record.cli_version, host };
+    } catch { return fail("start_capability_record_unavailable", component); }
+  }

-export async function startCommand(
-  _flags: CommandFlags,
-  ctx: CommandContext,
-): Promise<CommandResult> {
-  if (ctx.json) {
-    return { exitCode: 78, stdout: JSON_BODY, stderr: "" };
+  const controller = new AbortController();
+  const signal = controller.signal;
+  const abort = () => controller.abort();
+  process.once("SIGINT", abort);
+  process.once("SIGTERM", abort);
+  try {
+    let uiDone: Promise<void> | undefined;
+    const composed = await composeLiveSession({
+      envelope, workingDirectory, configFolder, managedFolder,
+      preflight: {
+        repositoryRoot, worktree, ambient, hostCapabilities, observedHostFacts, now, signal,
+        ...(storageRootOverride === undefined ? {} : { storageRootOverride }),
+        installation: { installation_uid: user.uid, passwd_home: user.homedir, approved_path: approvedPath, claude_config_dir: configFolder },
+        invocationArguments: ["start", ...Object.entries(flags).flatMap(([key, value]) =>
+          typeof value === "string" ? [`--${key}`, value] : [`--${key}`])],
+      },
+      async present(client) {
+        const { presentLiveSession } = await import("../tui/live/present");
+        const ui = await presentLiveSession(client, signal);
+        uiDone = ui.done;
+      },
+    }).catch(() => undefined);
+    if (composed === undefined) return fail("start_component_failed", "composition", 1);
+    if (composed.exitCode !== 0) return fail("start_component_failed", composed.component, 1);
+    try { await uiDone; }
+    finally { await composed.close(); }
+    return { exitCode: 0, stdout: "", stderr: "" };
+  } catch { return fail("start_component_failed", "close", 1); }
+  finally {
+    process.removeListener("SIGINT", abort);
+    process.removeListener("SIGTERM", abort);
   }
-  return { exitCode: 78, stdout: "", stderr: `${HUMAN_LINE}\n` };
 }
diff --git a/apps/madbridge/src/tui/live/composition.ts b/apps/madbridge/src/tui/live/composition.ts
index 6976d42..d1ebb7f 100644
--- a/apps/madbridge/src/tui/live/composition.ts
+++ b/apps/madbridge/src/tui/live/composition.ts
@@ -51,7 +51,7 @@ export async function closeActive(state: PartialBuildState): Promise<void> {
     } finally {
       const controller = new AbortController();
       try {
-        const drained = Promise.all(state.hosts.map(async host => {
+        const drained = Promise.allSettled(state.hosts.map(async host => {
           for await (const _ of host.handle.facts()) { /* Drain until the host finishes. */ }
         }));
         let waitingForClosed = false;
@@ -67,7 +67,14 @@ export async function closeActive(state: PartialBuildState): Promise<void> {
         const deadline = scheduler.wait(5000, { signal: controller.signal }).then(() => {
           throw new Error(waitingForClosed ? "session close deadline" : "host fact drain deadline");
         });
-        await Promise.race([closeInFlight ? drained.finally(waitForClosed) : drained, deadline]);
+        const completed = closeInFlight ? drained.then(async results => {
+          await waitForClosed();
+          return results;
+        }) : drained;
+        const results = await Promise.race([completed, deadline]);
+        const failures = results.flatMap(result => result.status === "rejected" ? [result.reason] : []);
+        if (failures.length === 1) throw failures[0];
+        if (failures.length > 1) throw new AggregateError(failures, "host fact drains failed");
       } finally { controller.abort(); }
     }
   } finally {
diff --git a/apps/madbridge/test/cli-gate.test.ts b/apps/madbridge/test/cli-gate.test.ts
index ab6b3d2..b3d657a 100644
--- a/apps/madbridge/test/cli-gate.test.ts
+++ b/apps/madbridge/test/cli-gate.test.ts
@@ -17,10 +17,10 @@ import { runCli, type CliResult } from "../src/cli";
 // ─── Spec section 4.2 literals ───

 const HUMAN_LINE =
-  "Live runtime not certified. Phase 3A runtime foundation is present; live startup requires Phase 3B certification.";
+  "Start failed (start_argument_missing): envelope.";

 const JSON_LINE =
-  '{"ok":false,"error":"live_runtime_not_certified","hint":"Phase 3A runtime foundation is present; live startup requires Phase 3B certification."}';
+  '{"ok":false,"error":"start_argument_missing","component":"envelope"}';

 const START_SOURCE = join(import.meta.dir, "..", "src", "commands", "start.ts");

@@ -43,17 +43,12 @@ describe("production start gate", () => {
     expect(result.exitCode).toBe(78);
     expect(result.stdout).toBe(JSON_LINE);
     expect(result.stderr).toBe("");
-    expect(Object.keys(JSON.parse(result.stdout))).toEqual(["ok", "error", "hint"]);
+    expect(Object.keys(JSON.parse(result.stdout))).toEqual(["ok", "error", "component"]);
   });

-  test("start ignores every flag and argument", async () => {
+  test("start flags and positionals cannot bypass missing arguments", async () => {
     const textBaseline = await cli(["start"]);
-    const jsonBaseline = await cli(["start", "--json"]);
-
-    // Text mode: every flag, alternate argument path, and positional argument
-    // produces byte-identical output.
     for (const args of [
-      ["start", "--envelope", "x"],
       ["start", "--force"],
       ["start", "--dev"],
       ["start", "--live"],
@@ -61,12 +56,12 @@ describe("production start gate", () => {
     ]) {
       expect(await cli(args)).toEqual(textBaseline);
     }
-
-    // JSON mode is likewise unaffected by any accompanying argument.
-    expect(await cli(["start", "--json", "--envelope", "x"])).toEqual(jsonBaseline);
+    const invalid = await cli(["start", "--json", "--envelope", "relative"]);
+    expect(invalid.exitCode).toBe(78);
+    expect(JSON.parse(invalid.stdout)).toEqual({ ok: false, error: "start_argument_invalid", component: "envelope" });
   });

-  test("start performs no filesystem read", async () => {
+  test("start refuses missing arguments before inspecting any named file", async () => {
     const tempDir = mkdtempSync(join(tmpdir(), "madv-gate-"));
     const blockedDir = join(tempDir, "blocked");
     mkdirSync(blockedDir);
@@ -80,7 +75,7 @@ describe("production start gate", () => {
         { stdin: "", cwd: tempDir },
       );
       expect(result.exitCode).toBe(78);
-      expect(result.stderr).toBe(`${HUMAN_LINE}\n`);
+      expect(result.stderr).toBe("Start failed (start_argument_missing): repository-root.\n");
       chmodSync(blockedDir, 0o700);
       // The working directory is untouched: nothing read, nothing written.
       expect(readdirSync(tempDir).sort()).toEqual(before);
@@ -90,18 +85,23 @@ describe("production start gate", () => {
     }
   });

-  test("start.ts imports no runtime module", () => {
+  test("start.ts reaches composition and defers presentation", () => {
     const source = readFileSync(START_SOURCE, "utf8");
-    expect(source).not.toMatch(/@madventures\/(broker|ledger|storage|supervisor|pty-host)/);
-    expect(source).not.toMatch(/import\s*\(/);
+    expect(source).toContain('import { composeLiveSession } from "../tui/live/composition"');
+    expect(source).toContain('await import("../tui/live/present")');
+    expect(source).not.toMatch(/@madventures\/(broker|ledger|supervisor|pty-host)/);
   });
 });

 describe("help truth surface", () => {
-  test("help does not claim start launches a session", async () => {
+  test("help states what start launches and lists the required arguments", async () => {
     const result = await cli(["--help"]);
     expect(result.exitCode).toBe(0);
-    expect(result.stdout).not.toMatch(/launch a governed session/i);
+    const line = result.stdout.split("\n").find(value => /^  start\s/.test(value));
+    expect(line).toMatch(/launch a governed session and open its TUI/i);
+    for (const flag of ["envelope", "repository-root", "worktree", "working-directory", "config-folder", "managed-folder", "approved-path"]) {
+      expect(line).toContain(`--${flag} `);
+    }
   });

   test("help names the four reserved external-control commands", async () => {
diff --git a/apps/madbridge/test/cli.test.ts b/apps/madbridge/test/cli.test.ts
index b684e92..887617a 100644
--- a/apps/madbridge/test/cli.test.ts
+++ b/apps/madbridge/test/cli.test.ts
@@ -157,14 +157,16 @@ describe("start command — Phase 3A gate", () => {
     const withEnvelope = await cli(["start", "--envelope", "/nonexistent/envelope.json"]);
     expect(bare.exitCode).toBe(78);
     expect(withEnvelope.exitCode).toBe(78);
-    expect(withEnvelope.stderr).toBe(bare.stderr);
+    expect(bare.stderr).toBe("Start failed (start_argument_missing): envelope.\n");
+    expect(withEnvelope.stderr).toBe("Start failed (start_argument_missing): repository-root.\n");
   });

-  test("start with --json reports live_runtime_not_certified", async () => {
+  test("start with --json reports missing arguments", async () => {
     const { result, json } = await cliJson(["start"]);
     expect(result.exitCode).toBe(78);
     expect(json).not.toBeNull();
-    expect(json.error).toBe("live_runtime_not_certified");
+    expect(json.error).toBe("start_argument_missing");
+    expect(json.component).toBe("envelope");
   });

   test("start creates no runtime directory", async () => {
@@ -176,6 +178,7 @@ describe("start command — Phase 3A gate", () => {
       );
       expect(result.exitCode).toBe(78);
       expect(existsSync(join(tempDir, ".madv-runtime"))).toBe(false);
+      expect(existsSync(join(tempDir, "broker.sock"))).toBe(false);
     } finally {
       rmSync(tempDir, { recursive: true, force: true });
     }
@@ -343,6 +346,7 @@ describe("shipped entrypoint — process output", () => {
     expect(exitCode).toBe(78);
     expect(stdout).toBe("");
     assertSingleTrailingNewline(stderr, "stderr");
+    expect(stderr.trimEnd()).toBe("Start failed (start_argument_missing): envelope.");
   });

   test("start --json emits exactly one trailing newline on stdout", async () => {
@@ -351,6 +355,7 @@ describe("shipped entrypoint — process output", () => {
     expect(stderr).toBe("");
     assertSingleTrailingNewline(stdout, "stdout");
     expect(() => JSON.parse(stdout)).not.toThrow();
+    expect(JSON.parse(stdout)).toEqual({ ok: false, error: "start_argument_missing", component: "envelope" });
   });

   test("status (text) emits exactly one trailing newline on stderr", async () => {
diff --git a/packages/supervisor/src/build.ts b/packages/supervisor/src/build.ts
index 8c58faf..9537be4 100644
--- a/packages/supervisor/src/build.ts
+++ b/packages/supervisor/src/build.ts
@@ -579,8 +579,10 @@ export async function terminateLiveGovernedProcesses(

     let ended = false;
     let bypassed = false;
+    let facts: (ReturnType<PtyHostHandle["facts"]> & { return?(): Promise<unknown> }) | undefined;
     const drain = async () => {
-      for await (const fact of host.handle.facts()) {
+      facts = host.handle.facts();
+      for await (const fact of facts) {
         if (fact.kind !== "launched") continue;
         pids.add(fact.childPid);
         groups.add(fact.pgid);
@@ -588,7 +590,10 @@ export async function terminateLiveGovernedProcesses(
       }
     };
     // A failed pump is terminal too. Neither stream outcome proves PID absence.
-    void drain().then(() => { ended = true; }, () => { ended = true; });
+    void drain().then(() => { ended = true; }, error => {
+      errors.push(error);
+      ended = true;
+    });
     const pgid = child?.pgid ?? 0;
     let delegated = false;
     try {
@@ -611,6 +616,11 @@ export async function terminateLiveGovernedProcesses(
     }
     // A delegated ladder that exhausted its completion bound permits bypass.
     bypassed = true;
+    if (!ended) {
+      // A pending read can delay the generator's return beyond containment.
+      try { void facts?.return?.().catch(() => {}); }
+      catch { /* Preserve the containment error at the bound. */ }
+    }
     if (delegated) {
       try { await escalateWedgedHost(host.handle, pgid, host.hostPid); }
       catch (error) { errors.push(error); }
diff --git a/test/phase3a/architecture-phase3a.test.ts b/test/phase3a/architecture-phase3a.test.ts
index cbab61a..a13bd3c 100644
--- a/test/phase3a/architecture-phase3a.test.ts
+++ b/test/phase3a/architecture-phase3a.test.ts
@@ -1499,7 +1499,7 @@ const CHILD_DEADLINE_MS = 5_000;
 const CHILD_GRACE_MS = 500;
 const CHILD_CAP_BYTES = 65_536;
 const START_JSON_BODY =
-  '{"ok":false,"error":"live_runtime_not_certified","hint":"Phase 3A runtime foundation is present; live startup requires Phase 3B certification."}';
+  '{"ok":false,"error":"start_argument_missing","component":"envelope"}';

 function socketAbsent(path: string): boolean {
   return !existsSync(path);
@@ -1724,7 +1724,7 @@ async function runEntryPath(spec: EntryPathSpec): Promise<void> {
   }
 }

-/** CLI path: exit code 78 and the exact gate body; a spawn failure, signal, timeout or overflow fails it. */
+/** CLI path: exit code 78 and the exact missing-envelope body; a spawn failure, signal, timeout or overflow fails it. */
 function assertCliOutcome(r: ChildOutcome): void {
   expect(r.error).toBeNull();
   expect(r.timedOut).toBe(false);
@@ -1783,7 +1783,7 @@ describe("Task 34: no broker.sock path is reachable", () => {
   // 15s test budget: the plan's 5,000 ms deadline belongs to EACH child,
   // and this test launches two children in sequence (CLI + TUI).
   test("launching every production entry point in bounded isolated processes creates no broker.sock", async () => {
-    // ── CLI path: `start --json` must fail closed with the exact gate body.
+    // ── CLI path: `start --json` must fail closed with the exact missing-envelope body.
     await runEntryPath({
       args: ["apps/madbridge/src/cli.ts", "start", "--json"],
       assertOutcome: assertCliOutcome,
@@ -2132,7 +2132,7 @@ describe("Task 34 correction C2: the Step 1 runner, entry-path checks and negati
     try {
       let failure = "";
       await runEntryPath({
-        // Leaves broker.sock and exits 1, so the CLI outcome (code 78) fails too.
+        // Leaves broker.sock and exits 1, so the expected fail-closed outcome (code 78) fails too.
         args: [
           "-e",
           "require('node:fs').writeFileSync(require('node:path').join(process.env.MADV_RUNTIME_DIR, 'broker.sock'), ''); process.exit(1);",
@@ -2212,7 +2212,7 @@ describe("Phase 3A merge gate", () => {

   // Spec section 4.2 and 4.3 literals.
   const START_HUMAN_LINE =
-    "Live runtime not certified. Phase 3A runtime foundation is present; live startup requires Phase 3B certification.";
+    "Start failed (start_argument_missing): envelope.";
   const SHARED_PLACEHOLDER_LINE = "External control unavailable. Use the certified TUI governance controls.";
   const CLOSE_PLACEHOLDER_LINE =
     "External control unavailable. Use the certified TUI governance controls. If the TUI is unresponsive during an incident, terminate the foreground supervisor process; supervisor exit terminates all governed children fail-closed.";
@@ -2386,17 +2386,22 @@ describe("Phase 3A merge gate", () => {
     };
   }

-  test("merge gate item 12: production start still returns live_runtime_not_certified", async () => {
+  test("merge gate item 12: production start reaches composition and refuses missing input", async () => {
     // The production dispatch, in process.
     expect(await runCli(["start"], IN_REPO)).toEqual({ exitCode: 78, stdout: "", stderr: `${START_HUMAN_LINE}\n` });
     const json = await runCli(["start", "--json"], IN_REPO);
     expect(json).toEqual({ exitCode: 78, stdout: START_JSON_BODY, stderr: "" });
     expect(JSON.parse(json.stdout)).toEqual({
       ok: false,
-      error: "live_runtime_not_certified",
-      hint: "Phase 3A runtime foundation is present; live startup requires Phase 3B certification.",
+      error: "start_argument_missing",
+      component: "envelope",
     });

+    const runtime = runtimeModuleSet(join(COMMANDS_DIR, "start.ts"));
+    expect(runtime.files).toContain("apps/madbridge/src/tui/live/composition.ts");
+    expect(runtime.files.filter((file) => /(^|\/)(test|testdata)(\/|$)/.test(file))).toEqual([]);
+    expect(runtime.harness).toEqual([]);
+
     // The shipped entry point, in bounded isolated processes.
     const jsonChild = await runBoundedChild(process.execPath, [CLI_ENTRY, "start", "--json"], CHILD_ENV);
     assertCliOutcome(jsonChild);
@@ -2411,7 +2416,7 @@ describe("Phase 3A merge gate", () => {
     }).toEqual({ error: null, timedOut: false, code: 78, stdout: "", stderr: `${START_HUMAN_LINE}\n` });
   }, 15_000);

-  test("merge gate item 13: production start is structurally unable to reach the runtime or harness", async () => {
+  test("merge gate item 13: production start reaches only production runtime modules", async () => {
     // The CLI routes `start` to startCommand and to nothing else.
     const cliSource = ts.createSourceFile(
       CLI_ENTRY,
@@ -2440,55 +2445,40 @@ describe("Phase 3A merge gate", () => {
       typeOnly: false,
     });

-    // Everything start.ts can reach, following every import and re-export:
-    // two files, no package, no dynamic load, no host global, and nothing
-    // loaded at run time.
-    const reached = new Map<string, ModuleReach>();
-    const unresolved: string[] = [];
-    const pending = [join(COMMANDS_DIR, "start.ts")];
-    while (pending.length > 0) {
-      const file = pending.pop()!;
-      if (reached.has(file)) continue;
-      const reach = moduleReach(file);
-      reached.set(file, reach);
-      for (const { specifier } of reach.imports) {
-        const target = resolveRelativeSpecifier(file, specifier);
-        if (target === null) unresolved.push(specifier);
-        else pending.push(target);
-      }
-    }
-    const reaches = [...reached.values()];
-    expect({
-      files: [...reached.keys()].map((file) => toPortablePath(relative(REPO_ROOT, file))).sort(),
-      packageOrUnresolved: unresolved,
-      loadedAtRunTime: reaches.flatMap((r) => r.imports.filter((i) => !i.typeOnly).map((i) => i.specifier)),
-      runtimeOrHarness: reaches
-        .flatMap((r) => r.imports.map((i) => i.specifier))
-        .filter((specifier) => RUNTIME_MODULE.test(specifier) || HARNESS_MARKER.test(specifier)),
-      dynamicLoads: reaches.flatMap((r) => r.dynamic),
-      hostGlobals: reaches.flatMap((r) => r.hostGlobals),
-    }).toEqual({
-      files: ["apps/madbridge/src/commands/start.ts", "apps/madbridge/src/commands/types.ts"],
-      packageOrUnresolved: [],
-      loadedAtRunTime: [],
-      runtimeOrHarness: [],
-      dynamicLoads: [],
-      hostGlobals: [],
-    });
-
-    // cli.ts imports every command before dispatch, so follow its whole
-    // run-time module set as well as the stricter start.ts walk above.
+    // Walk static runtime edges from both entry points and from the literal
+    // lazy presenter. Permit only that lazy edge and the existing UI builtins.
+    const startRuntime = runtimeModuleSet(join(COMMANDS_DIR, "start.ts"));
     const runtime = runtimeModuleSet(join(REPO_ROOT, CLI_ENTRY));
-    console.info("merge gate item 13 external modules: " + runtime.external.join(", "));
+    const presenter = "apps/madbridge/src/tui/live/present.tsx";
+    const presentation = runtimeModuleSet(join(REPO_ROOT, presenter));
+    const graphs = [startRuntime, runtime, presentation];
+    const composition = "apps/madbridge/src/tui/live/composition.ts";
+    expect(startRuntime.files).toContain(composition);
+    expect(runtime.files).toContain(composition);
+    expect(presentation.files).toContain("apps/madbridge/src/tui/App.tsx");
     expect(runtime.files).toContain(CLI_ENTRY);
+    expect(startRuntime.dynamic).toEqual(['import("../tui/live/present")']);
+    expect(runtime.dynamic).toEqual(['import("../tui/live/present")']);
+    expect(presentation.dynamic.sort()).toEqual(['import("node:child_process")', 'import("node:util")']);
+    const files = new Set(graphs.flatMap((graph) => graph.files));
     expect({
-      forbiddenFiles: runtime.files.filter((file) =>
-        /^packages\/(broker|pty-host)\//.test(file) ||
-        (file.startsWith("packages/supervisor/") && file !== "packages/supervisor/src/environment.ts")),
-      unresolved: runtime.unresolved,
-      dynamicLoads: runtime.dynamic,
-      harness: runtime.harness,
-    }).toEqual({ forbiddenFiles: [], unresolved: [], dynamicLoads: [], harness: [] });
+      testFiles: [...files].filter((file) => /(^|\/)(test|testdata)(\/|$)|\.test\.tsx?$/.test(file)),
+      unresolved: graphs.flatMap((graph) => graph.unresolved),
+      harness: graphs.flatMap((graph) => graph.harness),
+    }).toEqual({ testFiles: [], unresolved: [], harness: [] });
+    const seamEdges = [...files].flatMap((file) => {
+      const source = ts.createSourceFile(file, readFileSync(join(REPO_ROOT, file), "utf8"),
+        ts.ScriptTarget.Latest, true, scriptKindFor(file));
+      return source.statements.flatMap((statement) => {
+        if (!ts.isImportDeclaration(statement)) return [];
+        const bindings = statement.importClause?.namedBindings;
+        if (!bindings || !ts.isNamedImports(bindings)) return [];
+        return bindings.elements.map((binding) => (binding.propertyName ?? binding.name).text)
+          .filter((name) => /WithDependencies$|^__.*[Tt]est/.test(name))
+          .filter((name) => file !== "packages/supervisor/src/preflight.ts" || name !== "evaluatePairEligibilityWithDependencies");
+      });
+    });
+    expect(seamEdges).toEqual([]);

     // No production file names the test-only harness tree in an import,
     // re-export or dynamic load.
@@ -2507,7 +2497,7 @@ describe("Phase 3A merge gate", () => {
     try {
       const r = await runBoundedChild(
         process.execPath,
-        [CLI_ENTRY, "start", "--json", "--fixture", "--harness", "--live", "--envelope", join(runtimeDir, "envelope.json")],
+        [CLI_ENTRY, "start", "--json", "--fixture", "--harness", "--live"],
         {
           ...CHILD_ENV,
           MADV_RUNTIME_DIR: runtimeDir,
@@ -2582,7 +2572,8 @@ describe("Phase 3A merge gate", () => {
     expect(findModuleSpecifierImporters(REPO_ROOT, "socket")).toEqual(["packages/broker/test/socket.test.ts"]);

     // Both production entry points, in bounded isolated processes, create no
-    // broker.sock at the legacy path or under MADV_RUNTIME_DIR.
+    // broker.sock at the legacy path or under MADV_RUNTIME_DIR. The CLI
+    // invocation refuses the missing envelope before reaching preflight.
     await runEntryPath({ args: [CLI_ENTRY, "start", "--json"], assertOutcome: assertCliOutcome });
     await runEntryPath({
       args: ["apps/madbridge/src/tui/main.tsx"],
diff --git a/test/phase3a/evidence-pipeline.test.ts b/test/phase3a/evidence-pipeline.test.ts
index 130aa53..5daf309 100644
--- a/test/phase3a/evidence-pipeline.test.ts
+++ b/test/phase3a/evidence-pipeline.test.ts
@@ -932,7 +932,7 @@ test("no capability record is treated as a live authorization", async () => {
       if (names.has(name) || name === "freshRecord") callers.add(path);
     });
   }
-  expect([...callers].sort()).toEqual(["packages/storage/src/capability-store.ts", "packages/supervisor/src/preflight.ts"]);
+  expect([...callers].sort()).toEqual(["apps/madbridge/src/commands/start.ts", "packages/storage/src/capability-store.ts", "packages/supervisor/src/preflight.ts"]);
   const passing = task57Preflight();
   expect((await passing.run()).ok).toBe(true);
   expect(passing.calls).toEqual(["identity", "auth", "identity", "auth", "record", "record"]);
diff --git a/test/phase3a/harness-separation.test.ts b/test/phase3a/harness-separation.test.ts
index a27bef8..4d99527 100644
--- a/test/phase3a/harness-separation.test.ts
+++ b/test/phase3a/harness-separation.test.ts
@@ -27,7 +27,7 @@ const EXCEPTIONS: Readonly<Record<string, { sha256: string; call?: string }>> =
     sha256: "9210012a505848a7379ab7b9cf9d840f33197de58f85b23c359653760479c603", call: "PAYLOAD_SHAPE[knownType](payload)",
   },
   "packages/supervisor/src/build.ts": {
-    sha256: "6008fbf34221558b40698831460c34dd516c1580ce7d9cacc49d298b3c7f7287", call: "host.handle.facts()[Symbol.asyncIterator]()",
+    sha256: "210ba11211e152c6de15ba6210e3a39a464e1e2166072fa6f697de18b989854f", call: "host.handle.facts()[Symbol.asyncIterator]()",
   },
 };

diff --git a/test/phase3b/m4-findings.test.tsx b/test/phase3b/m4-findings.test.tsx
index 917aa12..63e125d 100644
--- a/test/phase3b/m4-findings.test.tsx
+++ b/test/phase3b/m4-findings.test.tsx
@@ -21,12 +21,15 @@ test("A connected client isolates every focus from the legacy byte callback", as
   } finally { await view.close(); fixture.close(); }
 });

-test("No live TUI module is reachable from the command entry point", () => {
+test("Only the candidate live TUI modules are reachable from the command entry point", () => {
   const visited = new Set(reachableFromCli());
   expect(visited.has("apps/madbridge/src/commands/start.ts")).toBe(true);
   const directory = "apps/madbridge/src/tui/live/";
   const modules = readdirSync(new URL("../../" + directory, import.meta.url)).map(name => directory + name);
-  expect(modules.filter(module => visited.has(module))).toEqual([]);
+  expect(modules.filter(module => visited.has(module)).sort()).toEqual([
+    "composition.ts", "line-buffer.ts", "managed-settings.ts", "present.tsx", "projection.ts",
+    "retention.ts", "session-control.ts", "settings-sources.ts", "subscribe.ts",
+  ].map(name => directory + name));
 });

 test("Both monitors parse the output fact before forwarding its bytes", async () => {
diff --git a/test/phase3b/malformed-host.test.ts b/test/phase3b/malformed-host.test.ts
index 045c172..58a4537 100644
--- a/test/phase3b/malformed-host.test.ts
+++ b/test/phase3b/malformed-host.test.ts
@@ -12,7 +12,9 @@ test("malformed payloads and unknown tags interrupt each live monitor without cl
       expect(result.cause).toBe(surface + (surface === "claude-code" ? " attestation_malformed" : " identity_mismatch"));
       if (surface === "madv-surface") expect(result.parserReason).toBe("malformed_stream");
       expect(result.interruptions).toEqual(["identity_mismatch"]);
-      expect(result.endPhase).toBe("closed");
+      expect(result.endPhase).toBe("closing");
+      expect(result.eventTypes).toContain("session_closing");
+      expect(result.eventTypes).not.toContain("session_closed");
       expect(result.frames).toEqual([[32, 9]]);
     }
   }
diff --git a/test/phase3b/malformed-observation.ts b/test/phase3b/malformed-observation.ts
index 7b81fb6..b07a2b6 100644
--- a/test/phase3b/malformed-observation.ts
+++ b/test/phase3b/malformed-observation.ts
@@ -54,14 +54,14 @@ export async function malformedObservation(surface: Surface, fault: keyof typeof
     } catch (error) {
       if (!armed || !(error instanceof MalformedFrameError)) throw error;
       failure.decodeError = error.name + ": " + error.message;
-      await observed(async () => !observing || (await t.client.getSnapshot()).phase === "closed");
+      await interruptionSettled.promise;
     }
   }

   async function closeAndDrain(build: BuildResult) {
     if (!build.ok) throw new Error("expected active fixture");
     const state = build.state;
-    if ((await t.client.getSnapshot()).phase !== "closed") await state.broker!.founderClose("offline-close");
+    if ((await t.client.getSnapshot()).phase === "active") await state.broker!.founderClose("offline-close");
     try {
       for (const entry of state.hosts) {
         try {
@@ -84,7 +84,23 @@ export async function malformedObservation(surface: Surface, fault: keyof typeof

   let active = "", endPhase = "", cause: string | null = null;
   let interruptions: string[] = [];
+  let eventTypes: string[] = [];
   let watchdog: ReturnType<typeof setTimeout> | undefined;
+  const interruptionSettled = Promise.withResolvers<void>();
+  const broker = t.build.state.broker!;
+  const brokerPrototype = Object.getPrototypeOf(broker) as typeof broker;
+  const interrupt = brokerPrototype.interrupt;
+  brokerPrototype.interrupt = async function (...args) {
+    const matches = args[0] === "identity_mismatch" && args[5] === host.executionId
+      && this.snapshotProjectionInput().lifecycle.sessionId === t.build.state.sessionId;
+    try {
+      await interrupt.apply(this, args);
+    } finally {
+      // A resolve includes the durable closed row; a rejection has already
+      // returned from the terminator after recording the closing prefix.
+      if (matches) interruptionSettled.resolve();
+    }
+  };
   try {
     active = (await t.client.getSnapshot()).phase;
     // Publish the complete marker before the stand-in can open its file.
@@ -98,12 +114,15 @@ export async function malformedObservation(surface: Surface, fault: keyof typeof
     await Promise.race([observeHostFault(), deadline]);
     endPhase = (await t.client.getSnapshot()).phase;
     cause = t.failures.find(item => item.startsWith(surface + " ")) ?? null;
-    interruptions = t.build.state.ledger!.readAfter(0).map(row => JSON.parse(row.event_json))
+    const events = t.build.state.ledger!.readAfter(0).map(row => JSON.parse(row.event_json));
+    eventTypes = events.map(row => String(row.event_type));
+    interruptions = events
       .filter(row => row.event_type === "session_interrupted").map(row => String(row.reason_code));
   } finally {
     observing = false;
     clearTimeout(watchdog);
+    brokerPrototype.interrupt = interrupt;
     await t.close(closeAndDrain);
   }
-  return { surface, fault, active, endPhase, ...failure, cause, interruptions, frames };
+  return { surface, fault, active, endPhase, ...failure, cause, interruptions, frames, eventTypes };
 }
Exit status: 0
~~~~~

The individual pin transitions are in 499-bounded-files-and-pin-diffs.log, SHA-256 5ec99356039a4b924f066d1b7a498e9138a55e59f6868fd8f1acbda25be8a533.

~~~~~text
(lines omitted)
commit 5834978e82295eb4cb1359abbaab2b3356ef13ff
(lines omitted)
diff --git a/test/phase3a/harness-separation.test.ts b/test/phase3a/harness-separation.test.ts
index a27bef8..aee3f04 100644
--- a/test/phase3a/harness-separation.test.ts
+++ b/test/phase3a/harness-separation.test.ts
@@ -27,7 +27,7 @@ const EXCEPTIONS: Readonly<Record<string, { sha256: string; call?: string }>> =
(lines omitted)
-    sha256: "6008fbf34221558b40698831460c34dd516c1580ce7d9cacc49d298b3c7f7287", call: "host.handle.facts()[Symbol.asyncIterator]()",
+    sha256: "c66967631900251b96cce3aa398de294679ef71f7984f6c86d849701e1976799", call: "host.handle.facts()[Symbol.asyncIterator]()",
(lines omitted)
commit 36010ac6bb46c16fe07f36d31f30945e8c034a88
(lines omitted)
diff --git a/test/phase3a/harness-separation.test.ts b/test/phase3a/harness-separation.test.ts
index aee3f04..4d99527 100644
--- a/test/phase3a/harness-separation.test.ts
+++ b/test/phase3a/harness-separation.test.ts
@@ -27,7 +27,7 @@ const EXCEPTIONS: Readonly<Record<string, { sha256: string; call?: string }>> =
(lines omitted)
-    sha256: "c66967631900251b96cce3aa398de294679ef71f7984f6c86d849701e1976799", call: "host.handle.facts()[Symbol.asyncIterator]()",
+    sha256: "210ba11211e152c6de15ba6210e3a39a464e1e2166072fa6f697de18b989854f", call: "host.handle.facts()[Symbol.asyncIterator]()",
(lines omitted)
~~~~~

480-amended-test-comparison.log, SHA-256 fa4f677a27ba416890993b6f77b74ba1b83f65ad12471e7384b6f02e4d2e631b records all eight authorized renames and the complete list of 38 added tests.

| Test file | Full test name | B28 item |
| --- | --- | --- |
| test/phase3b/m6-close-active.test.ts | closeActive releases every resource after the last host stream settles despite a rejected peer | 1 |
| test/phase3b/m6-findings.test.ts | a throwing second escalation still attempts the group kill and rejects at the outer bound | 4 |
| test/phase3b/m6-findings.test.ts | closeActive rethrows adapter disconnect failure after client and ledger release | 4 |
| test/phase3b/m6-findings.test.ts | late launched facts after escalation bypass kill the reported process group | 4 |
| test/phase3b/m6-findings.test.ts | the in-process founder client refuses legal PTY termination in active and paused | 4 |
| test/phase3b/m6-findings.test.ts | the live founder client refuses legal PTY termination in active and paused | 4 |
| test/phase3b/m6-host-facts.test.ts | Running-platform host facts use the Bun binary and the correct OS sources | 5 |
| test/phase3b/m6-host-facts.test.ts | The os-release parser preserves the last exact assignments and rejects missing fields | 5 |
| test/phase3b/m6-host-facts.test.ts | Unsupported host platform returns no facts and reads nothing | 5 |
| test/phase3b/m6-iterator-close.test.ts | the live terminator requests its pending drain close once at the bound without awaiting it | 3 |
| test/phase3b/m6-start-inputs.test.ts | start refuses a capability record for a different binary before composition | 5 |
| test/phase3b/m6-start-inputs.test.ts | start refuses a file as --approved-path before preflight | 5 |
| test/phase3b/m6-start-inputs.test.ts | start refuses a file as --config-folder before preflight | 5 |
| test/phase3b/m6-start-inputs.test.ts | start refuses a file as --managed-folder before preflight | 5 |
| test/phase3b/m6-start-inputs.test.ts | start refuses a file as --repository-root before preflight | 5 |
| test/phase3b/m6-start-inputs.test.ts | start refuses a file as --working-directory before preflight | 5 |
| test/phase3b/m6-start-inputs.test.ts | start refuses a file as --worktree before preflight | 5 |
| test/phase3b/m6-start-inputs.test.ts | start refuses a malformed envelope before preflight | 5 |
| test/phase3b/m6-start-inputs.test.ts | start refuses a missing TERM before composition | 5 |
| test/phase3b/m6-start-inputs.test.ts | start refuses a missing envelope file before preflight | 5 |
| test/phase3b/m6-start-inputs.test.ts | start refuses an empty capability store before composition | 5 |
| test/phase3b/m6-start-inputs.test.ts | start refuses an unresolved surface executable before composition | 5 |
| test/phase3b/m6-start-inputs.test.ts | start refuses malformed --approved-path before preflight | 5 |
| test/phase3b/m6-start-inputs.test.ts | start refuses malformed --config-folder before preflight | 5 |
| test/phase3b/m6-start-inputs.test.ts | start refuses malformed --envelope before preflight | 5 |
| test/phase3b/m6-start-inputs.test.ts | start refuses malformed --managed-folder before preflight | 5 |
| test/phase3b/m6-start-inputs.test.ts | start refuses malformed --repository-root before preflight | 5 |
| test/phase3b/m6-start-inputs.test.ts | start refuses malformed --working-directory before preflight | 5 |
| test/phase3b/m6-start-inputs.test.ts | start refuses malformed --worktree before preflight | 5 |
| test/phase3b/m6-start-inputs.test.ts | start refuses missing --approved-path before preflight | 5 |
| test/phase3b/m6-start-inputs.test.ts | start refuses missing --config-folder before preflight | 5 |
| test/phase3b/m6-start-inputs.test.ts | start refuses missing --envelope before preflight | 5 |
| test/phase3b/m6-start-inputs.test.ts | start refuses missing --managed-folder before preflight | 5 |
| test/phase3b/m6-start-inputs.test.ts | start refuses missing --repository-root before preflight | 5 |
| test/phase3b/m6-start-inputs.test.ts | start refuses missing --working-directory before preflight | 5 |
| test/phase3b/m6-start-inputs.test.ts | start refuses missing --worktree before preflight | 5 |
| test/phase3b/m6-termination.test.ts | a failed fact stream leaves founder close at durable session_closing | 2 |
| test/phase3b/m6-termination.test.ts | the live terminator rejects a failed fact stream after its processes exit | 2 |

~~~~~text
(lines omitted)
Renamed	apps/madbridge/test/cli-gate.test.ts	production start gate > start ignores every flag and argument	production start gate > start flags and positionals cannot bypass missing arguments
Renamed	apps/madbridge/test/cli-gate.test.ts	production start gate > start performs no filesystem read	production start gate > start refuses missing arguments before inspecting any named file
Renamed	apps/madbridge/test/cli-gate.test.ts	production start gate > start.ts imports no runtime module	production start gate > start.ts reaches composition and defers presentation
Renamed	apps/madbridge/test/cli-gate.test.ts	help truth surface > help does not claim start launches a session	help truth surface > help states what start launches and lists the required arguments
Renamed	apps/madbridge/test/cli.test.ts	start command — Phase 3A gate > start with --json reports live_runtime_not_certified	start command — Phase 3A gate > start with --json reports missing arguments
Renamed	test/phase3a/architecture-phase3a.test.ts	Phase 3A merge gate > merge gate item 12: production start still returns live_runtime_not_certified	Phase 3A merge gate > merge gate item 12: production start reaches composition and refuses missing input
Renamed	test/phase3a/architecture-phase3a.test.ts	Phase 3A merge gate > merge gate item 13: production start is structurally unable to reach the runtime or harness	Phase 3A merge gate > merge gate item 13: production start reaches only production runtime modules
Renamed	test/phase3b/m4-findings.test.tsx	No live TUI module is reachable from the command entry point	Only the candidate live TUI modules are reachable from the command entry point
(lines omitted)
2226 baseline tests plus 38 added tests = 2264 passing tests
198 baseline files plus 6 added test files = 204 files
All baseline tests present and passing, with 8 authorized renames
Zero failed, skipped or todo tests
(lines omitted)
~~~~~

The existing malformed-host test belongs to item 2 with Addendum 3. Its shared 2a break failed at line 15 after a settled close. The guard amendment is authorized by Addendum 4 B1 and tested in its whole file.

### Evidence and relative source imports

- tui/scripts/phase3b/m6-evidence.ts, SHA-256 31c1a5d8e6891cf93769313ee86cea58fc0ece4ff3ccdd9b39aa5675762447f4.
- tui/docs/verification/phase-3b-m6-evidence.md, SHA-256 6346f7709ea408722a8d26d865a2cfece5b98e09f42875136b840ea7d6b931e7.
- evidence/SHA256.txt, SHA-256 2348cf8ee09409c81f1ef93c48b694a5369cf755785c3846d0477aee5766119f.
- evidence/close-active-drains.json, SHA-256 113cf9de9d7bf747e4dc6c1598ffb014e8776f12e8fbefa0e79ea6bb8672572c.
- evidence/terminator-iterator-close.json, SHA-256 ea628f5aa84cf0d346c349dd0b73e3f4f17937e8dbde5394ee97830dbdc194e1.
- evidence/terminator-stream-rejection.json, SHA-256 2bdccce1a853c9ee29bbd50c233f94161645c8cd51722bdf4878c2d86b5cfd5e.

- 329-r5-script.log, SHA-256 a35ffbcf3ae67051e099b900bd01e0e7dc809822984df0294a158d195c7649c1
- 330-r5-runtime.log, SHA-256 3eb9186176470b69ca7cd5e40fab684272e8359a16545c126e8dabeb2a1ea91e
- 331-r5-wait.log, SHA-256 2ed8fe2c8ddd5b1a0e6cffa91f74b9f9b3599b985bff755f312c422b48cecdc7
- 333-r5-evidence-run.log, SHA-256 a7fd1ccb172312720512f6d28d8def05a11a57a893e843348152ea514cba12a3
- 334-r5-transcripts.log, SHA-256 349109fc321282fabe838b72541270ac2f7199430490dcb20f244c3b9d83984d
- 335-r5-packet.log, SHA-256 e0e9a5f20e18ecfc79e7dc7f81ebebdd09de5f3a810521a2a251190f6af902c1
- 337-r5-commit.log, SHA-256 bd5cbb8037630f233b15d10203c52f3c47588b5f36dc8fba5859f9c0c35ac9bd
- 339-r5-verification.log, SHA-256 cc424d8d3e2fc23965ac402c8cc130a533894eacc205d00c5c6617a322fc32ba
The packet gives the H3 relative-source inheritance and the M6 observers and altered files. The final relative package-source list over changed files is below. The R6 and Addendum 4 production changes add no relative package-source dependency.

- apps/madbridge/src/tui/live/composition.ts
  - 5 import { attestMadvSession } from "../../../../../packages/adapter-madv-surface/src/index";
  - 7 type PartialBuildState, type PreflightInput } from "../../../../../packages/supervisor/src/index";
- packages/supervisor/src/build.ts
  - 23 import { invalidateToken, issueInitialToken } from "../../broker/src/fencing";
  - 24 import { HOST_DEADLINES_MS, terminateChildGroup } from "../../pty-host/src/signals";
  - 31 } from "../../broker/src/in-process-client";
  - 38 } from "../../broker/src/pty-host-supervisor";
  - 45 } from "../../broker/src/runtime-broker";
  - 46 import { projectSnapshot } from "../../broker/src/snapshot";
  - 47 import type { ExecutionSnapshot } from "../../broker/src/client";
- test/phase3a/architecture-phase3a.test.ts
  - 15 import { ADAPTER_REGISTRY } from "../../packages/protocol/src/adapter-registry";
  - 2205 import { runCli } from "../../apps/madbridge/src/cli";
- test/phase3a/evidence-pipeline.test.ts
  - 8 import { runCli } from "../../apps/madbridge/src/cli";
  - 9 import { exportEvidenceCommand } from "../../apps/madbridge/src/commands/export-evidence";
  - 756 import { parseAuthReadiness } from "../../packages/supervisor/src/attestation";
- test/phase3b/m4-findings.test.tsx
  - 3 import { PaneLine } from "../../apps/madbridge/src/tui/live/line-buffer";
  - 4 import { PaneRetention, MAX_PANE_LINES } from "../../apps/madbridge/src/tui/live/retention";
  - 5 import { clientSnapshotToProjection } from "../../apps/madbridge/src/tui/live/projection";
- test/phase3b/m6-close-observation.ts
  - 3 import type { PtyHostHandle } from "../../packages/broker/src/pty-host-supervisor";
  - 4 import type { PartialBuildState } from "../../packages/supervisor/src/build";
  - 5 import { closeActive } from "../../apps/madbridge/src/tui/live/composition";
- test/phase3b/m6-finding-observations.ts
  - 3 import { createInProcessBrokerClient, createLiveFounderClient } from "../../packages/broker/src/in-process-client";
  - 4 import { spawnPtyHost, type PtyHostHandle } from "../../packages/broker/src/pty-host-supervisor";
  - 5 import { terminateLiveGovernedProcesses } from "../../packages/supervisor/src/build";
- test/phase3b/m6-host-facts.test.ts
  - 4 import { HostFactError, observeHostFacts, parseOsRelease } from "../../apps/madbridge/src/commands/host-facts";
- test/phase3b/m6-iterator-observation.ts
  - 1 import type { PtyHostHandle } from "../../packages/broker/src/pty-host-supervisor";
  - 2 import type { HostFactFrame } from "../../packages/broker/src/pty-host-protocol";
  - 3 import { terminateLiveGovernedProcesses } from "../../packages/supervisor/src/build";
- test/phase3b/m6-start-child.ts
  - 3 import { runCli } from "../../apps/madbridge/src/cli";
- test/phase3b/m6-start-fixture.ts
  - 5 import { observeHostFacts } from "../../apps/madbridge/src/commands/host-facts";
- test/phase3b/m6-termination-observation.ts
  - 4 import type { PtyHostHandle } from "../../packages/broker/src/pty-host-supervisor";
  - 5 import { terminateLiveGovernedProcesses } from "../../packages/supervisor/src/build";
- test/phase3b/malformed-observation.ts
  - 3 import type { BuildResult } from "../../packages/supervisor/src/index";
  - 4 import { MalformedFrameError } from "../../packages/broker/src/pty-host-protocol";
  - 5 import { unsafeTestOnlyInjectHostOutput } from "../../packages/broker/src/pty-host-supervisor";
  - 17 const source = readFileSync(new URL("../../packages/adapter-madv-surface/src/live.ts", import.meta.url), "utf8").split("\n");

### Full run at the amended head

The frozen lock retained the baseline SHA-256
a4456b4e2133404912b477ccf0196e4cfa41aed132f117d5ef85d4a25ce99830.
Log 467 records the known mode-only restore and the clean tree. TypeScript
printed no diagnostics. After the recorded load wait, bare Bun started
at load 1.91. The full suite has the baseline plus 38 tests and six files,
with all original results passing in the same file under the same or
authorized renamed test names. It exceeds the B31 floor. The final-head
gates follow the closing commit and their results belong in the delivery
report and draft PR body.
- 465-amended-full-runtime.log, SHA-256 ed60bd54a7e8915489fd3355b3f2639d271c4c08985870d3a089685589508036
- 466-amended-frozen-install.log, SHA-256 4632dc36122570f4de96c2084ab57c6e5e9a813b4f1f5de7c321b49b1c7ae649
- 467-amended-frozen-lock.log, SHA-256 6abd92ecea36f0a4ea6f8afa24a025971f29083eb8742da873936d0ee3e88b30
- 468-amended-typecheck.log, SHA-256 a75ab1841c3e4d1221113b6867cd6d1c39cb1b5f7056cdbc26c9dd5a13b4d90d
- 469-amended-suite-runtime.log, SHA-256 72e994efc419622c584a7aa3e601bac7d4cd6d0f26268ee88ff61ffe7e4a274d
- 470-amended-suite-wait.log, SHA-256 0d9a6538ae23d6f52c73fb9bde3b207e08ebee2e80f3c68dce8efd7b93f1418f
- 472-amended-full-suite.log, SHA-256 8f0deb17d4135835877a16ebb4e47031b9c877364683e9f1494a1421eef7fdaa
- 479-amended-test-list.log, SHA-256 fa06068f66853407663322cce84cc37b6e4f67dc9b8b06ad7df550aee9ee7302
- 480-amended-test-comparison.log, SHA-256 fa4f677a27ba416890993b6f77b74ba1b83f65ad12471e7384b6f02e4d2e631b

~~~~~text
(lines omitted)
 2264 pass
 0 fail
 29384 expect() calls
Ran 2264 tests across 204 files. [400.11s]
(lines omitted)
Exit status: 0
~~~~~

The changed-path declarations, diff checks, per-commit stats and authority scans are retained at these logs.

- 481-amended-diff-check.log, SHA-256 9472095ff6412b3c25f7d829c14b8387e6d17194200cdff5ca1c11dd8994fc0d
- 482-amended-name-status.log, SHA-256 cf07cc38f02bfe64a1683d44a32105da3bbd3df967389b8842988b199c9b01a4
- 483-amended-no-extra-modifications.log, SHA-256 e0360079c8d092cf9c19003864650344f35a4c822e9a5621e8d0f75c0a7e8c36
- 484-amended-pinned-paths.log, SHA-256 9382f357115ad4a23b21d49318fde7ae5d85ca452f55381a2c484a080844f04f
- 485-amended-app-additions.log, SHA-256 d498069abb78cd6954ba06ea9c4c61d6d787c4d0201b767032cd947e87d55a00
- 486-amended-package-additions.log, SHA-256 adab1b132718396f6fe7483fb2c9cda404c853245fd8745f4d0baeba0b3a0985
- 487-amended-modified-tests.log, SHA-256 187330d6ef293cd842e360d31604ebfc93b7de1a6e973762fdff6a310e4c55ae
- 488-amended-existing-file-diffs.log, SHA-256 7baaf4ef857e8b15744884d0e7037749a7eda063aa5a0bf73f3669d4b8d6aec4
- 489-amended-commit-order.log, SHA-256 dd64a73e279616749b326ec5cdca3d7b86a638bca03a0a0f0dce8a94380d4f96
- 490-amended-composition-imports-and-calls.log, SHA-256 9d0abb6c485fad1f1832591bed9c3f0cdf84d917300534f0cda57612ea999c14
- 491-amended-module-stand-in.log, SHA-256 848b0af6f1263a4b741aee5a4914aff162489f419c321e33c443e332490aa942
- 492-amended-tui-timer-scan.log, SHA-256 b9a1b9d079341f8a89656c1b6c20046a3b3c56203395625da7cb988c91ad49ae
- 493-amended-supervisor-build-imports.log, SHA-256 3010104d0995f4f5630c5ca32701ac45a4f584b4cf3c48cf26654112abcf9948
- 494-amended-app-harness-reference-comparison.log, SHA-256 d7c4529ccf4dac53d4febd9c8e08fca5e27c424ee111c7cf4dbf300fb8bdc0a3
- 495-amended-branch-status.log, SHA-256 c504792797e98a2b098019efda53ea83785ba2adc86a766d3c2658b3e97bff5e
- 496-amended-untracked-files.log, SHA-256 d118e66ecbc5117ee321bc1f9c5d9dfe34c40db970ee7679c937482c4959ef81
- 497-amended-diff-stat-and-full-diff.log, SHA-256 e41cf6aa497b1afce4b61175150721933c4173d8ac576ebbd8ec3c7aada27e49
- 498-closure-reference-check.log, SHA-256 a6112cbea382ea2ab9c46e8ffd31c3ab768fb5d445ac8faced4a1a86778fbacf
- 499-bounded-files-and-pin-diffs.log, SHA-256 5ec99356039a4b924f066d1b7a498e9138a55e59f6868fd8f1acbda25be8a533

~~~~~text
Command: amended-name-status
19:05  9 users, load averages: 4.45 3.64 2.81
M	apps/madbridge/src/cli.ts
A	apps/madbridge/src/commands/host-facts.ts
M	apps/madbridge/src/commands/start.ts
M	apps/madbridge/src/tui/live/composition.ts
A	apps/madbridge/src/tui/live/present.tsx
M	apps/madbridge/test/cli-gate.test.ts
M	apps/madbridge/test/cli.test.ts
A	docs/verification/phase-3b-m6-build-log.md
A	docs/verification/phase-3b-m6-evidence.md
M	packages/supervisor/src/build.ts
A	scripts/phase3b/m6-evidence.ts
M	test/phase3a/architecture-phase3a.test.ts
M	test/phase3a/evidence-pipeline.test.ts
M	test/phase3a/harness-separation.test.ts
M	test/phase3b/m4-findings.test.tsx
A	test/phase3b/m6-close-active.test.ts
A	test/phase3b/m6-close-observation.ts
A	test/phase3b/m6-finding-observations.ts
A	test/phase3b/m6-findings.test.ts
A	test/phase3b/m6-host-facts.test.ts
A	test/phase3b/m6-iterator-close.test.ts
A	test/phase3b/m6-iterator-observation.ts
A	test/phase3b/m6-process.ts
A	test/phase3b/m6-start-child.ts
A	test/phase3b/m6-start-fixture.ts
A	test/phase3b/m6-start-inputs.test.ts
A	test/phase3b/m6-termination-observation.ts
A	test/phase3b/m6-termination.test.ts
M	test/phase3b/malformed-host.test.ts
M	test/phase3b/malformed-observation.ts
Modified, added and test paths verified against B29 and Addenda 3 and 4.
Exit status: 0
~~~~~

### Execution boundaries and pending Founder work

Execution stayed offline. All tests invoking start stopped before
runPurePreflight. The tests and evidence used disposable folders and
stand-ins. Real surface executables, real provider keys and the
Founder's configuration folders were outside the run. The measurement
exercised an existing offline rollback test only. Tests addressed
only process identities they spawned or received from the governed
stand-ins. Signal 0 probes and real signals sent by escalation,
containment, rollback and close are identified as such in the
observers and logs. M6 added no approval source or module stand-in.
Capability evidence was written only in disposable roots. Network
authorization was limited to package downloads of the frozen Bun
install. There were no GitHub calls, pushes, PR creation actions or
Ubuntu runs. The existing one-bound composition timer and its named
scan limitation remain as stated in the packet.

Founder delivery under B17 includes the session-record check, both
certification hosts, the draft PR, and transfer of the delivery record.
B32 reserves exact-head Tier-2 review. The PR stays a draft in M6.
Live exercises, authentic capability records, Track 4 evidence and
merge authorization remain in the M7 process.

### Command custody after the baseline

The rows give each command log by SHA-256, time, uptime and recorded status. A combined wait uses its own row immediately before its test or evidence command. Each subsequent run records the runtime prerequisite results. The outputs are preserved in the named uncompressed logs.

- 058-build-log-opening.log — 1a04626c45706d0d1565b6cc9ce23d97033c28e12a8840ff1eb25154a1604413.
  Write docs/verification/phase-3b-m6-build-log.md with the commissioning checks, baseline and task detail
  uptime time below. 12:02  9 users, load averages: 2.60 2.18 1.76. Exit status: 0.
- 059-opening-message.log — 1aab144fa7d498a3a976e6e39ab0b9a6c4193dfba1e511471c07624ad86c4685.
  Create an isolated commit-message directory and check the opening message width and attribution
  uptime time below. 12:02  9 users, load averages: 2.83 2.24 1.79. Exit status: 0.
- 060-opening-commit.log — 52c8f3f8fd67234b98776f39dfe75f4af8faa76ba7fcae44d1a823129be579cd.
  Stage and commit the M6 build log alone using the checked message
  uptime time below. 12:02  9 users, load averages: 3.02 2.31 1.82. Exit status: 0.
- 061-r1-edit.log — 1a5692f8b1594fbbc3a99be8b0e51ac2dfde107acc455451e47b924d29d19121.
  Implement the all-host drain in closeActive and add its offline observer and B28 test
  uptime time below. 12:03  9 users, load averages: 2.50 2.26 1.82. Exit status: 0.
- 062-r1-runtime.log — 359c3918b2bc73549b82af6e40e5014f496fa469866926db3018a75fb6c00168.
  Check Bun and bunx locations, link and digest, then run bun --version and the Bun revision expression
  Sat Dec 12 17:06:52 UTC 2026 to Sat Dec 12 17:06:53 UTC 2026. 12:06  up 6 days, 15:03, 9 users, load averages: 4.13 2.78 2.11. Exit status: 0.
- 063-r1-wait.log — 26d90a5e38cd41aab981b5ea116a5e3b30a03266b1816f27da8d423f5228706b.
  Read the one-minute load with uptime every 30 seconds for up to 20 minutes
  uptime time below. 12:09  up 6 days, 15:06, 9 users, load averages: 1.76 2.30 2.02. Exit status: 0.
- 065-r1-test.log — 972f47a5455f34f012ebef881431f927a826565b44a8af77bfd1341f4ea16036.
  cd tui && bun test test/phase3b/m6-close-active.test.ts
  Sat Dec 12 17:09:19 UTC 2026. 12:09  up 6 days, 15:06, 9 users, load averages: 1.76 2.30 2.02. Exit status: 0.
- 066-r1-message.log — 21f7d4a08d2ebae2c1c1d2d01622e2643c3aa5184c012f9b772157e049a005d2.
  Write and check the R1 commit message width and attribution
  uptime time below. 12:09  9 users, load averages: 1.93 2.31 2.03. Exit status: 0.
- 067-r1-commit.log — 3c34a143f1c1810b71af051184586b864a6096f9cc319dcb875279a21618493e.
  Stage, check and commit only the R1 change and its offline test
  uptime time below. 12:09  9 users, load averages: 1.86 2.29 2.02. Exit status: 0.
- 068-break-1a-diff.log — 7498d30fa77c4aff1c09058c1c806c06bd3c2864779ac1b621279d12c78e4163.
  Break 1a: replace the closeActive all-settled wait with Promise.all and show the diff
  uptime time below. 12:09  9 users, load averages: 1.87 2.28 2.02. Exit status: 0.
- 069-break-1a-runtime.log — c0a3a69feff31ddbcf4254ae529fbf42914811a1e189daea91de07e63f902ad7.
  Check Bun and bunx locations, link and digest, then run bun --version and the Bun revision expression
  Sat Dec 12 17:10:02 UTC 2026. 12:10  up 6 days, 15:06, 9 users, load averages: 1.81 2.25 2.01. Exit status: 0.
- 070-break-1a-wait.log — 7d392396e365b3ca4f6f281d52e2e4a79e2c7e4cf2a8cffb206ccf4d8f15d128.
  Read the one-minute load with uptime every 30 seconds for up to 20 minutes
  uptime time below. 12:10  up 6 days, 15:07, 9 users, load averages: 1.52 2.15 1.98. Exit status: 0.
- 072-break-1a-test.log — 30ed430202c8fcb42fac7cd4f20924cba4198bec9685688c038819b6ff796131.
  cd tui && bun test test/phase3b/m6-close-active.test.ts with break 1a
  Sat Dec 12 17:10:22 UTC 2026. 12:10  up 6 days, 15:07, 9 users, load averages: 1.52 2.15 1.98. Exit status: 1.
- 073-break-1a-restore.log — 10115a06971af995a662342af28d7ced0f840bc6f6d915909ee9a0cd216a825e.
  Confirm the break 1a guarded assertion failed, then restore and verify composition.ts
  uptime time below. 12:10  9 users, load averages: 1.63 2.17 1.99. Exit status: 0.
- 074-live-close-resolution.log — 1fd2cd6d2d8d477226412d3bcb35c3b238ced6a94534663880544d9de75d3a1f.
  Resolve which existing test files reach the live terminator directly or through a close
  uptime time below. 12:10  9 users, load averages: 2.00 2.22 2.01. Exit status: 0.
- 075-break-41-diff.log — 6c71a66fcddb564becc3f773a5748184f45e019b48acc4526f2440537e3e409f.
  Break 4.1: remove the late-launched group kill at the base build.ts and show the diff
  uptime time below. 12:11  9 users, load averages: 2.14 2.24 2.02. Exit status: 0.
- 076-break-41-runtime.log — 5c82251861869dc5c858f20102d2e63f64a830bd55b12aaa57abaf22d9a9d647.
  Check Bun and bunx locations, link and digest, then run bun --version and the Bun revision expression
  Sat Dec 12 17:11:18 UTC 2026 to Sat Dec 12 17:11:19 UTC 2026. 12:11  up 6 days, 15:08, 9 users, load averages: 2.09 2.23 2.02. Exit status: 0.
- 077-break-41-termination-wait.log — 5ce82d4e46ad368d4ce7675617554072649428bb9286ee23bf38ef8ed4deea93.
  Read the one-minute load with uptime every 30 seconds for up to 20 minutes
  uptime time below. 12:11  up 6 days, 15:08, 9 users, load averages: 1.69 2.12 1.99. Exit status: 0.
- 079-break-41-termination-test.log — 18dca5cbc9323deff0fda6bee6961914117fc4243d2e3f8eec93f07977df07f4.
  cd tui && bun test packages/supervisor/test/h3-termination.test.ts with break 4.1
  Sat Dec 12 17:11:43 UTC 2026 to Sat Dec 12 17:12:04 UTC 2026. 12:11  up 6 days, 15:08, 9 users, load averages: 1.69 2.12 1.99. Exit status: 0.
- 080-break-41-file-inventory.log — 9e306ce234c1a6377a3f5ad5113eebf6a33836d009d3116d9e632407a1c87187.
  Cross-check the files reaching the late-launch break through the existing live build helpers
  uptime time below. 12:11  9 users, load averages: 1.58 2.09 1.98. Exit status: 0.
- 081-same-shell-logging.log — 19bc675b0e7d58d73f510d592348f9d43f178fed9faf3f547250be9a9c17ca71.
  Write the disposable same-shell load, pinned-runtime and log functions for subsequent commands
  uptime time below. 12:12  9 users, load averages: 1.62 2.06 1.97. Exit status: 0.
- 082-break-41-founder-close-wait.log — ed69e0da02fcf4dbf0e717e07466824a545eb1ebebc262b65b22e2d82f81b798.
  Read the one-minute load with uptime every 30 seconds for up to 20 minutes
  uptime time below. 12:12  up 6 days, 15:09, 9 users, load averages: 1.91 2.11 1.99. Exit status: 0.
- 084-break-41-founder-close-test.log — 830516b30adeda45341204e9ce9df104cb3c0f3bd05e831b7946bd244b675798.
  cd tui && bun test test/phase3b/h3-founder-close.test.ts with break 4.1
  Sat Dec 12 17:12:35 UTC 2026 to Sat Dec 12 17:12:36 UTC 2026. 12:12  up 6 days, 15:09, 9 users, load averages: 1.91 2.11 1.99. Exit status: 0.
- 085-break-41-exit-causes-wait.log — c5a68175c4da0919df623ef6d40f8ba71b3b24e981273fc11d79a9453c0480b8.
  Read the one-minute load with uptime every 30 seconds for up to 20 minutes
  uptime time below. 12:13  up 6 days, 15:09, 9 users, load averages: 2.25 2.16 2.01; 12:16  up 6 days, 15:12, 9 users, load averages: 2.15 2.25 2.08. no terminating status line, see source or following record.
- 130-pty-cwd-and-renderer.log — fd32e6274703d8b879782a7521a5a01f4ee38fe7c90d6871dbdb80f8321929c0.
  Inspect supported PTY launch cwd and current presenter types
  uptime time below. 12:13  9 users, load averages: 2.21 2.16 2.01. Exit status: 0.
- 131-installation-and-registration.log — befc6ce0dc39860d6f9c0b29dd362ec2f073afed21d03cf9d558a1b1f90acfcd.
  Review the governing installation matrix and registered release version sources
  uptime time below. 12:14  9 users, load averages: 2.47 2.24 2.05. Exit status: 0.
- 132-host-branch-authority.log — f0c4fe92ea798c3f97c58e95e7f8e96461ff7cdd90819dc84a603b79186563e6.
  Locate Founder amendments to the supported operating-system branches for capability observations
  uptime time below. 12:14  9 users, load averages: 2.42 2.24 2.05. Exit status: 0.
- 133-current-host-readers.log — 4bc0ba503a5b7aa119ee146f4d96a86e2f084da5c55329a4b49a42dad4e9e0b5.
  Find reusable current host-observation readers across tracked production source
  uptime time below. 12:15  9 users, load averages: 2.98 2.39 2.11. Exit status: 0.
- 134-os-branch-rule.log — bf30bd1e77a0d095a0ea3ecfb4af116e73ab6c38ef119bee78666bc4910866e8.
  Verify the controlling OS-branch rule and M6 clauses that govern current host facts
  uptime time below. 12:15  9 users, load averages: 2.74 2.36 2.11. Exit status: 128.
- 135-linux-rule-path.log — b86f7f6e2c9a8e7e74272aaf34032858e2ccb09c7bc5e33770e2ced0add60d20.
  Identify the Phase 3A Linux branch decision at HEAD
  uptime time below. 12:15  9 users, load averages: 2.60 2.34 2.10. Exit status: 0.
- 136-linux-host-scope.log — 83f19e56bd1de2b6cded21002a37d740b6d90556029b1a487470e3b1386c3611.
  Read the Phase 3A Linux host scope rule for new operating-system branches
  uptime time below. 12:15  9 users, load averages: 2.48 2.32 2.09. Exit status: 0.
- 137-host-branch-conflict.log — 7312c84f8bfa40b2e0faaf23b5b3a6f64964b75586169bc5fc7426ec486b9024.
  Compare the closed OS branch table with M6 scope and required host freshness fields
  uptime time below. 12:15  9 users, load averages: 2.19 2.26 2.08. Exit status: 0.
- 138-host-reader-alternatives.log — eaeacc76d88a2701228fecb80ddd95d8ff6ebda6400a2af14f5a179cbe803d9b.
  Check the H2 rulings and existing installed libraries for an authorized current host-facts reader
  uptime time below. 12:16  9 users, load averages: 2.64 2.33 2.11. Exit status: 0.
- 139-break-41-restore-and-state.log — eab0f047366046842229eb4c7565062281a574f7b814aa3699be53fc9c1561c2.
  Record interruption of the pending load wait, restore break 4.1 and verify clean committed bytes
  uptime time below. 12:16  9 users, load averages: 2.19 2.25 2.08; 12:16  up 6 days, 15:12, 9 users, load averages: 2.15 2.25 2.08. Exit status: 0.
- 140-halt-log-digests.log — 1725efefc7f80991893b6aac779e98d14413329bf109d12f32efafd48c683f75.
  Hash the current command logs and record the halted branch diff and deliverables
  uptime time below. 12:16  9 users, load averages: 2.02 2.21 2.07. Exit status: 0.
- 141-halt-report.log — 4e461f574f98e7f377c4c309bca9a1ec492596f60bf7790f93e0c9225251f5b2.
  Write the M6 halt report and check its plain-text format and SHA-256
  uptime time below. 12:17  9 users, load averages: 2.10 2.20 2.08. Exit status: 0.
- 142-resume-prompt-manifest.log — 69c296312d9c6c886371a19fa589f6daf3565c8b448a7ecbbc5c65dc33fa40f3.
  (cd prompt && shasum -a 256 -c SHA256.txt)
  uptime time below. 17:14  9 users, load averages: 1.70 1.65 1.66. Exit status: 0.
- 143-resume-host-facts-digest.log — 5ff6eabbc2fb1b90e91ee806beb5577a4fc2c65e584c407416c222e4b16f9652.
  shasum -a 256 prompt/DEC-20261212-01-host-facts-branch.md
  uptime time below. 17:14  9 users, load averages: 1.70 1.65 1.66. Exit status: 0.
- 144-resume-prompt-inventory.log — 20bdf71999f83767ccf24c98153c896f938ec9cd89dc4ecc305d04d61ce33c25.
  ls -A prompt
  uptime time below. 17:14  9 users, load averages: 1.70 1.65 1.66. Exit status: 0.
- 145-resume-codex-version.log — 29c910eac6cea81ae39b162f94b4d9dcc0fcb5a097f267ccb55e29ca3bee4bb8.
  /Users/michaeldaley/builds/codex-governed-0.167.0/node_modules/.bin/codex --version
  uptime time below. 17:14  9 users, load averages: 1.59 1.63 1.65. Exit status: 0.
- 146-resume-head.log — effa2b16850bd0bf7970faa744df0c62fd6544f3788c5fce6795ef49c77b2987.
  git -C tui rev-parse HEAD
  uptime time below. 17:14  9 users, load averages: 1.59 1.63 1.65. Exit status: 0.
- 147-resume-branch.log — 93972b74b30610d044d332ac930343561f01402bc88f0adeda18cd0e6e6c4f63.
  git -C tui branch --show-current
  uptime time below. 17:14  9 users, load averages: 1.59 1.63 1.65. Exit status: 0.
- 148-resume-main.log — 80cac9b779ba77c678e5f199bd3026d8b04b96b2174b0fbf0eedbbe4460b5cb2.
  git -C tui rev-parse origin/main
  uptime time below. 17:14  9 users, load averages: 1.59 1.63 1.65. Exit status: 0.
- 149-resume-tree.log — c4957f9ae6f19a04c90ab1d43ba27a3b39b9e66a662b5e22b6d63e3f5ce5b742.
  git -C tui status --porcelain --untracked-files=all and git -C tui stash list
  uptime time below. 17:14  9 users, load averages: 1.59 1.63 1.65. Exit status: 0.
- 150-resume-pr-inventory.log — 71d7541beedddf00b9b62ecfc2db11be6f71acd4fa528c191c2b9446f5ae3015.
  ls -A pr
  uptime time below. 17:14  9 users, load averages: 1.59 1.63 1.65. Exit status: 0.
- 151-resume-pr-digest.log — 0e5f64c9cf77341f5e9b504bb43400fd4a558e9701e5a7fdb99c162ab8e38848.
  shasum -a 256 pr/m6-report.md
  uptime time below. 17:14  9 users, load averages: 1.59 1.63 1.65. Exit status: 0.
- 152-resume-log-inventory.log — 8bdabf7af5d2a0e3d4607cc3738ac3b7ee6146d12d48c4baa36e168aff4e46ab.
  List logs and verify numbered inventory and halt-log digests
  uptime time below. 17:14  9 users, load averages: 1.59 1.63 1.65. Exit status: 1.
- 153-resume-log-inventory-check.log — 1bb64064b3b2452648b55a459fe2449f24cb2a6f24d5d3b2feaadd18c5946509.
  Verify log names, missing reservations and halt-log digests with explicit numeric comparisons
  uptime time below. 17:14  9 users, load averages: 2.11 1.74 1.69. Exit status: 0.
- 154-resume-evidence-inventory.log — d086cedbb51a9524da8dafebeb67e06af63e06186192bafd12d760200b500247.
  ls -A evidence
  uptime time below. 17:14  9 users, load averages: 2.34 1.79 1.71. Exit status: 0.
- 155-resume-runtime.log — bac8b5bb56f5297c6c70baba527ac97b2b8ba172bc9746103488bfd171005a34.
  Check pinned Bun paths, link and digest, then report version and revision
  Sat Dec 12 22:14:40 UTC 2026. 17:14  up 6 days, 20:11, 9 users, load averages: 2.21 1.78 1.70. Exit status: 0.
- 156-preserve-first-halt-report.log — 23d0325bc9bd88890a0bbe15ccbd35fa03e904156707386c9ea1b3e51347cb04.
  Rename pr/m6-report.md to pr/m6-halt-1-report.md and verify the digest
  uptime time below. 17:14  9 users, load averages: 2.19 1.79 1.71. Exit status: 0.
- 157-host-facts-act.log — 4e5b6727c2ad119b1900f4922139eab6bef76161dde2ddaf1d65504f74612f9a.
  cat prompt/DEC-20261212-01-host-facts-branch.md
  uptime time below. 17:14  9 users, load averages: 2.19 1.79 1.71. Exit status: 0.
- 158-repeat-break-41-diff.log — 6579d7c198b8fcb74e9d59bc1b216db26b9ecb490082e4f5481547dee2d0c6cd.
  Repeat break 4.1 at the base digest and show its sole change
  uptime time below. 17:14  9 users, load averages: 2.22 1.81 1.71. Exit status: 0.
- 159-repeat-break-41-runtime.log — 96a3b8aff7206e33289a86509d1a3dafa516c1a0122d8fe98730dd2d0d80d355.
  Check pinned Bun paths, link and digest, then report version and revision
  Sat Dec 12 22:19:50 UTC 2026. 17:19  up 6 days, 20:16, 9 users, load averages: 1.47 1.91 1.84. Exit status: 0.
- 160-repeat-41-termination-wait.log — 3cb85b3bf84c6bb82b88d2e25b2245d0c1de2feaf3d130474423671e325fec23.
  Read the one-minute load with uptime every 30 seconds for up to 20 minutes
  uptime time below. 17:20  up 6 days, 20:16, 9 users, load averages: 1.66 1.93 1.85. Exit status: 0.
- 162-repeat-41-termination-test.log — 49c98ce9de2071b2ee0ea89b6b3b6a0f240fb74e762a0552286958d3624a0517.
  cd tui && bun test packages/supervisor/test/h3-termination.test.ts with repeated break 4.1
  Sat Dec 12 22:20:09 UTC 2026 to Sat Dec 12 22:20:31 UTC 2026. 17:20  up 6 days, 20:16, 9 users, load averages: 1.66 1.93 1.85. Exit status: 0.
- 163-repeat-41-founder-close-wait.log — 873336f10d878365a36f318da1986f26d663d0008b835896ef6f63c9ca268f81.
  Read the one-minute load with uptime every 30 seconds for up to 20 minutes
  uptime time below. 17:20  up 6 days, 20:17, 9 users, load averages: 1.51 1.88 1.84. Exit status: 0.
- 165-repeat-41-founder-close-test.log — 79edc13bf3c3abf0fd6c5d226f8d1f589794213702f96dd6efd54fecd318f61b.
  cd tui && bun test test/phase3b/h3-founder-close.test.ts with repeated break 4.1
  Sat Dec 12 22:20:31 UTC 2026 to Sat Dec 12 22:20:32 UTC 2026. 17:20  up 6 days, 20:17, 9 users, load averages: 1.51 1.88 1.84. Exit status: 0.
- 166-repeat-41-exit-causes-wait.log — 873336f10d878365a36f318da1986f26d663d0008b835896ef6f63c9ca268f81.
  Read the one-minute load with uptime every 30 seconds for up to 20 minutes
  uptime time below. 17:20  up 6 days, 20:17, 9 users, load averages: 1.51 1.88 1.84. Exit status: 0.
- 168-repeat-41-exit-causes-test.log — 6e0d0f3e4746e4b7ece88d9e63fd4b00ff8f3fb772763b4fcb4012416f63ecad.
  cd tui && bun test packages/adapter-madv-surface/test/exit-causes.test.ts with repeated break 4.1
  Sat Dec 12 22:20:32 UTC 2026 to Sat Dec 12 22:20:40 UTC 2026. 17:20  up 6 days, 20:17, 9 users, load averages: 1.51 1.88 1.84. Exit status: 0.
- 169-repeat-41-live-port-wait.log — 18548ca827a3f4180b91c33758c486be8b359bb1223412448786882e463c91ef.
  Read the one-minute load with uptime every 30 seconds for up to 20 minutes
  uptime time below. 17:20  up 6 days, 20:17, 9 users, load averages: 1.51 1.87 1.83. Exit status: 0.
- 171-repeat-41-live-port-test.log — 0e50316c371af6be0cf23c1baf3a2983bf8c0e47fdabd77a355443c0e29c9a08.
  cd tui && bun test packages/supervisor/test/live-port.test.ts with repeated break 4.1
  Sat Dec 12 22:20:40 UTC 2026 to Sat Dec 12 22:20:42 UTC 2026. 17:20  up 6 days, 20:17, 9 users, load averages: 1.51 1.87 1.83. Exit status: 0.
- 172-repeat-41-child-end-wait.log — 18548ca827a3f4180b91c33758c486be8b359bb1223412448786882e463c91ef.
  Read the one-minute load with uptime every 30 seconds for up to 20 minutes
  uptime time below. 17:20  up 6 days, 20:17, 9 users, load averages: 1.51 1.87 1.83. Exit status: 0.
- 174-repeat-41-child-end-test.log — d67441f5c300bc6ffcb3f71a27ef7f56c42fd6bd55be0fa88581a6200285b26b.
  cd tui && bun test test/phase3b/child-end.test.ts with repeated break 4.1
  Sat Dec 12 22:20:42 UTC 2026 to Sat Dec 12 22:20:49 UTC 2026. 17:20  up 6 days, 20:17, 9 users, load averages: 1.51 1.87 1.83. Exit status: 0.
- 175-repeat-41-composition-wait.log — 222ab6bc351408e1dcfc830a6fa85f9ea73b1f82e54a4c5392b34b58a7964f0d.
  Read the one-minute load with uptime every 30 seconds for up to 20 minutes
  uptime time below. 17:20  up 6 days, 20:17, 9 users, load averages: 1.51 1.86 1.83. Exit status: 0.
- 177-repeat-41-composition-test.log — 83f597308e887f3c24e22eadf6da7f6199a0eb4dea913219aae31480cbbbb4d4.
  cd tui && bun test test/phase3b/composition.test.ts with repeated break 4.1
  Sat Dec 12 22:20:49 UTC 2026 to Sat Dec 12 22:20:54 UTC 2026. 17:20  up 6 days, 20:17, 9 users, load averages: 1.51 1.86 1.83. Exit status: 0.
- 178-repeat-41-dispatch-wait.log — c2a2728634ee05b85ce9cdc9951943b4ff549d88346db839e97da88eb12123d3.
  Read the one-minute load with uptime every 30 seconds for up to 20 minutes
  uptime time below. 17:20  up 6 days, 20:17, 9 users, load averages: 1.63 1.88 1.83. Exit status: 0.
- 180-repeat-41-dispatch-test.log — 5b6e22ecb48cce9b7bda4c42c31b00a43d41db1fe3da7f62cab2b005de6ad955.
  cd tui && bun test test/phase3b/dispatch.test.ts with repeated break 4.1
  Sat Dec 12 22:20:54 UTC 2026 to Sat Dec 12 22:20:59 UTC 2026. 17:20  up 6 days, 20:17, 9 users, load averages: 1.63 1.88 1.83. Exit status: 0.
- 181-repeat-41-pty-terminate-wait.log — 6757a1b00050b2eb967ee03753371a9759b901a18e21d637a0245876a2f78d1f.
  Read the one-minute load with uptime every 30 seconds for up to 20 minutes
  uptime time below. 17:20  up 6 days, 20:17, 9 users, load averages: 1.74 1.89 1.84. Exit status: 0.
- 183-repeat-41-pty-terminate-test.log — 3b329b37df125083e5cfe6450db7938ab2692a4800d272dfd7c33a6317f8eb50.
  cd tui && bun test test/phase3b/h3-pty-terminate.test.ts with repeated break 4.1
  Sat Dec 12 22:20:59 UTC 2026 to Sat Dec 12 22:21:00 UTC 2026. 17:20  up 6 days, 20:17, 9 users, load averages: 1.74 1.89 1.84. Exit status: 0.
- 184-repeat-41-controls-wait.log — dc73bd8940749165a7c87f04819ef2cc73db2951cd8df607df37b89f61f76817.
  Read the one-minute load with uptime every 30 seconds for up to 20 minutes
  uptime time below. 17:21  up 6 days, 20:17, 9 users, load averages: 1.74 1.89 1.84. Exit status: 0.
- 186-repeat-41-controls-test.log — c3a4ad9df2cf62d509e39af1b4751bb59ef39202cdeff9e22c8581ab95ca9808.
  cd tui && bun test test/phase3b/m4-controls.test.tsx with repeated break 4.1
  Sat Dec 12 22:21:00 UTC 2026 to Sat Dec 12 22:21:02 UTC 2026. 17:21  up 6 days, 20:17, 9 users, load averages: 1.74 1.89 1.84. Exit status: 0.
- 187-repeat-41-findings-wait.log — dc73bd8940749165a7c87f04819ef2cc73db2951cd8df607df37b89f61f76817.
  Read the one-minute load with uptime every 30 seconds for up to 20 minutes
  uptime time below. 17:21  up 6 days, 20:17, 9 users, load averages: 1.74 1.89 1.84. Exit status: 0.
- 189-repeat-41-findings-test.log — a4829ffa7f36c0f681e6d070b7defd302a44701fe22a7b456370e5d8f868095f.
  cd tui && bun test test/phase3b/m4-findings.test.tsx with repeated break 4.1
  Sat Dec 12 22:21:02 UTC 2026 to Sat Dec 12 22:21:04 UTC 2026. 17:21  up 6 days, 20:17, 9 users, load averages: 1.74 1.89 1.84. Exit status: 0.
- 190-repeat-41-identity-wait.log — 1a43913b6c3a3cfa9a32583080a75c596360831e4ba75d5c0f22222c843ec738.
  Read the one-minute load with uptime every 30 seconds for up to 20 minutes
  uptime time below. 17:21  up 6 days, 20:17, 9 users, load averages: 1.84 1.91 1.85. Exit status: 0.
- 192-repeat-41-identity-test.log — 19daad277791d365acd97a5b277ec7d4683087cede413213ed2131cab46e3d4a.
  cd tui && bun test test/phase3b/m4-identity.test.ts with repeated break 4.1
  Sat Dec 12 22:21:04 UTC 2026 to Sat Dec 12 22:21:07 UTC 2026. 17:21  up 6 days, 20:17, 9 users, load averages: 1.84 1.91 1.85. Exit status: 0.
- 193-repeat-41-results-wait.log — 1a43913b6c3a3cfa9a32583080a75c596360831e4ba75d5c0f22222c843ec738.
  Read the one-minute load with uptime every 30 seconds for up to 20 minutes
  uptime time below. 17:21  up 6 days, 20:17, 9 users, load averages: 1.84 1.91 1.85. Exit status: 0.
- 195-repeat-41-results-test.log — f8473962e4e952e3704008e1625152671b5c015aaa60e923aef2aae86e115327.
  cd tui && bun test test/phase3b/m4-results.test.tsx with repeated break 4.1
  Sat Dec 12 22:21:07 UTC 2026 to Sat Dec 12 22:21:09 UTC 2026. 17:21  up 6 days, 20:17, 9 users, load averages: 1.84 1.91 1.85. Exit status: 0.
- 196-repeat-41-malformed-wait.log — cb921ac3cd452f3cf8d57131413f715eef423ffb0c3ead2aea4ba9e86dc0d49c.
  Read the one-minute load with uptime every 30 seconds for up to 20 minutes
  uptime time below. 17:21  up 6 days, 20:17, 9 users, load averages: 1.77 1.90 1.84. Exit status: 0.
- 198-repeat-41-malformed-test.log — 90102bdab6a4bcb5b2784d3bffe57ad05ff5e106c9e880c256379f1c8981e166.
  cd tui && bun test test/phase3b/malformed-host.test.ts with repeated break 4.1
  Sat Dec 12 22:21:09 UTC 2026 to Sat Dec 12 22:21:11 UTC 2026. 17:21  up 6 days, 20:17, 9 users, load averages: 1.77 1.90 1.84. Exit status: 0.
- 199-repeat-41-producer-wait.log — cb921ac3cd452f3cf8d57131413f715eef423ffb0c3ead2aea4ba9e86dc0d49c.
  Read the one-minute load with uptime every 30 seconds for up to 20 minutes
  uptime time below. 17:21  up 6 days, 20:17, 9 users, load averages: 1.77 1.90 1.84. Exit status: 0.
- 201-repeat-41-producer-test.log — c8c99626cf0dc132440b866dd1a3c514ebd8b0644fe21cb428685ea72327e896.
  cd tui && bun test test/phase3b/producer.test.ts with repeated break 4.1
  Sat Dec 12 22:21:11 UTC 2026 to Sat Dec 12 22:21:13 UTC 2026. 17:21  up 6 days, 20:17, 9 users, load averages: 1.77 1.90 1.84. Exit status: 0.
- 202-repeat-41-frames-wait.log — 26224efb8b2ed1102c7e4c49f806cc7658a6b9ea87cc79edb091e385412fd2dc.
  Read the one-minute load with uptime every 30 seconds for up to 20 minutes
  uptime time below. 17:21  up 6 days, 20:17, 9 users, load averages: 1.87 1.91 1.85. Exit status: 0.
- 204-repeat-41-frames-test.log — bb07036bf4d3516bb3138a827a097628b7f827d2685aa9fb60d2f0dc95beec88.
  cd tui && bun test test/phase3b/recorded-frames.test.tsx with repeated break 4.1
  Sat Dec 12 22:21:13 UTC 2026 to Sat Dec 12 22:21:15 UTC 2026. 17:21  up 6 days, 20:17, 9 users, load averages: 1.87 1.91 1.85. Exit status: 0.
- 205-repeat-41-separation-wait.log — 9cc5a6e382e0e6e3f4bd3d5e5fa077314bad48b2d393a4e96b8511adaa870674.
  Read the one-minute load with uptime every 30 seconds for up to 20 minutes
  uptime time below. 17:21  up 6 days, 20:18, 9 users, load averages: 1.87 1.91 1.85. Exit status: 0.
- 207-repeat-41-separation-test.log — f69259b5e49c09fac759df1d728207becde2b923df2c5334740f77915489c557.
  cd tui && bun test test/phase3b/separation.test.ts with repeated break 4.1
  Sat Dec 12 22:21:15 UTC 2026 to Sat Dec 12 22:21:16 UTC 2026. 17:21  up 6 days, 20:18, 9 users, load averages: 1.87 1.91 1.85. Exit status: 0.
- 208-repeat-41-usable-input-wait.log — 9cc5a6e382e0e6e3f4bd3d5e5fa077314bad48b2d393a4e96b8511adaa870674.
  Read the one-minute load with uptime every 30 seconds for up to 20 minutes
  uptime time below. 17:21  up 6 days, 20:18, 9 users, load averages: 1.87 1.91 1.85. Exit status: 0.
- 210-repeat-41-usable-input-test.log — e36f394d268c0511ff74fd57eff5a45db86b0cf2e35e5dcf1dd6f20d8b5e69c1.
  cd tui && bun test test/phase3b/usable-input.test.tsx with repeated break 4.1
  Sat Dec 12 22:21:16 UTC 2026 to Sat Dec 12 22:21:18 UTC 2026. 17:21  up 6 days, 20:18, 9 users, load averages: 1.87 1.91 1.85. Exit status: 0.
- 211-repeat-break-41-restore.log — 2c2b3f56abef24db6413ced7a3e28d0e54a419878744d980b4080db40293d6a7.
  Summarize the repeated break 4.1 check, restore build.ts and verify its committed digest
  Sat Dec 12 22:20:31 UTC 2026 to Sat Dec 12 22:21:18 UTC 2026. 17:21  9 users, load averages: 1.81 1.90 1.84. Exit status: 0.
- 212-malformed-host-compatibility.log — 06e63787964471e583d8a07ba461f7f5014474f8526555a0ad3d85249e48c53f.
  Read existing malformed-host tests and helper for the R2 interaction
  uptime time below. 17:21  9 users, load averages: 1.81 1.90 1.84. Exit status: 0.
- 213-malformed-stream-propagation.log — 9f40f4f5a405229cbae9f51121b8632e2fc6dda4f9bc7ec737819e1ceca71247.
  Trace a stored host pump error into late fact subscriptions and durable close
  uptime time below. 17:21  9 users, load averages: 1.74 1.89 1.84. Exit status: 0.
- 214-r2-edit.log — dc01a34dae0ba0fd0d4f0644957e8f5ce2e55c500c2f0bc00e321d5a40710e18.
  Implement R2 drain failure recording, repin build.ts, and add offline terminator tests
  uptime time below. 17:22  9 users, load averages: 1.70 1.90 1.85. Exit status: 0.
- 215-r2-runtime.log — 42c6c303f6e266962bd6f658229fdd6d385f2fa90856d034de0580b076a427e2.
  Check pinned Bun paths, link and digest, then report version and revision
  Sat Dec 12 22:23:54 UTC 2026. 17:23  up 6 days, 20:20, 9 users, load averages: 2.06 2.05 1.91. Exit status: 1.
- 216-runtime-entry-inspection.log — 0ff1a41c4ff4c7831d47172383a44373aabec21962ec87961f57d358307f2bdf.
  Inspect the runtime entries after the failed runtime check without starting Bun
  uptime time below. 17:24  9 users, load averages: 2.20 2.08 1.92. Exit status: 0.
- 217-readlink-diagnosis.log — 5951981d09a3fd14826ccb16a18b7e29b4ffd03b2b4186f283a4c49b970c340e.
  Diagnose the failed link query with the pinned PATH, without starting Bun
  uptime time below. 17:24  9 users, load averages: 2.51 2.14 1.95. Exit status: 0.
- 218-second-halt-state.log — 1358a80d15ececf7d71b8799c380cb004c0c9fae4ee747d6c6b91a448f6664f3.
  Record committed head, R2 worktree state and resumed log digests
  uptime time below. 17:24  9 users, load averages: 3.36 2.35 2.02. Exit status: 0.
- 219-second-halt-report.log — ad2377e3dff4c80f853d4a824b5e20255a34f0960618b39ec3a3b50c50f735c9.
  Write the second M6 halt report, validate its format and report its SHA-256
  uptime time below. 17:25  9 users, load averages: 3.24 2.43 2.07. Exit status: 0.
- 220-resume-prompt-manifest.log — 9b5cd99b4e33479e08b73bdd821c418ef1edf4bef78da3661edd574e330d20e9.
  (cd prompt && shasum -a 256 -c SHA256.txt)
  uptime time below. 22:24  9 users, load averages: 7.12 3.77 2.49. Exit status: 0.
- 221-resume-host-facts-digest.log — 0570a4b44f9039fededaf94182dfe236ea520bc8aa9426f5bbb53c305997366b.
  shasum -a 256 prompt/DEC-20261212-01-host-facts-branch.md
  uptime time below. 22:24  9 users, load averages: 7.12 3.77 2.49. Exit status: 0.
- 222-resume-prompt-inventory.log — 6b45f8d67800ed2fb48d7da9a385231c84edf07c792f119d64c93fb558b1c03b.
  ls -A prompt
  uptime time below. 22:24  9 users, load averages: 7.12 3.77 2.49. Exit status: 0.
- 223-resume-version.log — 87923611f34c74b251ac6a698e4bc39328c0eccfc27b314705013437b2843927.
  /Users/michaeldaley/builds/codex-governed-0.167.0/node_modules/.bin/codex --version
  uptime time below. 22:24  9 users, load averages: 7.12 3.77 2.49. Exit status: 0.
- 224-resume-head.log — a761cba82b5db2166a7a021d92bc0dabcda675465778502fedf73f05a077c551.
  git -C tui rev-parse HEAD
  uptime time below. 22:24  9 users, load averages: 7.12 3.77 2.49. Exit status: 0.
- 225-resume-branch.log — 4681ec2f573cbfbf63229ee0a61c46bee3ff827e60807ccff8976d6c27474ae4.
  git -C tui branch --show-current
  uptime time below. 22:24  9 users, load averages: 7.12 3.77 2.49. Exit status: 0.
- 226-resume-main.log — f8121bf125eac878c32e827e3fc1d51d740bea714c5e47033c0e2e334d50d6f6.
  git -C tui rev-parse origin/main
  uptime time below. 22:24  9 users, load averages: 7.12 3.77 2.49. Exit status: 0.
- 227-resume-stash.log — 77bc4bdee858b95481a693a2fd3be9e15baa5cf403ba64827e52a8708f94fbab.
  git -C tui stash list
  uptime time below. 22:24  9 users, load averages: 7.12 3.77 2.49. Exit status: 0.
- 228-resume-worktree.log — b49dfb393a3ef487f0c18e769f5089b74feaa9095f9357e9c168313fb309653f.
  git -C tui status --porcelain --untracked-files=all
  uptime time below. 22:24  9 users, load averages: 7.12 3.77 2.49. Exit status: 0.
- 229-resume-worktree-digests.log — af188375b4c6b3a3fb738f83771122a9dc3e3a586e83183f2043f0ce9e91054c.
  shasum -a 256 of the five R2 files in the specified order
  uptime time below. 22:24  9 users, load averages: 7.12 3.77 2.49. Exit status: 0.
- 230-resume-pr-inventory.log — 1ab04c905ce5b0045cdfa98e5c61ef7078c7709493aa9c1636e777fa3d979fd1.
  ls -A pr
  uptime time below. 22:24  9 users, load averages: 7.12 3.77 2.49. Exit status: 0.
- 231-resume-pr-digests.log — e57638d00004464727ba98273100ed5eebc13279952428ad9ecab0866f117fac.
  shasum -a 256 pr/m6-halt-1-report.md pr/m6-report.md
  uptime time below. 22:24  9 users, load averages: 7.12 3.77 2.49. Exit status: 0.
- 232-resume-log-inventory.log — 7e374d645aa65edc90a8ff31cf54ea8365d88f4e6ecb1cda639df27ef6ba1a54.
  Verify numbered log inventory and SHA-256 of logs 218 and 219
  uptime time below. 22:25  9 users, load averages: 7.44 4.01 2.60. Exit status: 0.
- 233-resume-evidence-inventory.log — 8e35173a92bfbdc4ec421c59449e1e57272b6d588315d09478dfb1abed577554.
  ls -A evidence
  uptime time below. 22:25  9 users, load averages: 7.44 4.01 2.60. Exit status: 0.
- 234-preserve-second-halt-report.log — 8e629d80ceff5dde382aee65452b53ac2750d5bd0266c34b0f9cdb253d224890.
  Verify and rename pr/m6-report.md to pr/m6-halt-2-report.md
  uptime time below. 22:25  9 users, load averages: 6.92 3.96 2.59. Exit status: 0.
- 235-resume-runtime-diagnostic.log — 1cc0fafce2a0789aa41cdfec46a044884654655263d42694f5d8601322f0f292.
  Diagnostic runtime check, second resume message item 3
  Sun Dec 13 03:25:43 UTC 2026 to Sun Dec 13 03:25:44 UTC 2026. 22:25  up 7 days,  1:22, 9 users, load averages: 5.16 3.81 2.58. Exit status: 0.
- 236-r2-wait.log — 72cbf58fb9f59d0c45135ad2da89449a191dd2e5df8b77af6e892b2fc59368f8.
  Read uptime every 30 seconds for up to 20 minutes and require one-minute load below 2.0
  uptime time below. 22:26  up 7 days,  1:22, 9 users, load averages: 3.80 3.60 2.54; 22:29  up 7 days,  1:26, 9 users, load averages: 1.65 2.79 2.43. Exit status: 0.
- 238-r2-and-malformed-host-test.log — 83924cc92fb2082f6006da7e8fa1dfec184293d407eb3f09e4da55278af47129.
  bun test test/phase3b/m6-termination.test.ts test/phase3b/malformed-host.test.ts
  Sun Dec 13 03:29:44 UTC 2026 to Sun Dec 13 03:29:47 UTC 2026. 22:29  up 7 days,  1:26, 9 users, load averages: 1.65 2.79 2.43. Exit status: 1.
- 239-r2-source-trace.log — b77efab1cd31e03a5a6c29ecc365af3beaf0c33331566a0b6c68ee629b35e5c4.
  Locate the preserved malformed-host expectations and the R2 error path
  uptime time below. 22:26  9 users, load averages: 3.30 3.50 2.52. Exit status: 0.
- 240-third-halt-state.log — ab62e4685b0555b45ab1e4f03bc0a94bb41b74249db1907fbbbbfb0c8ffb960a.
  Record the halted R2 worktree and SHA-256 of the second-resumption logs
  uptime time below. 22:29  9 users, load averages: 1.78 2.78 2.43. Exit status: 0.
- 241-third-halt-report.log — 620adb6bb4f588c3aba14c446c82c26a6c200621ff9b731210d8b219280bf950.
  Write and verify the third M6 halt report
  uptime time below. 22:30  9 users, load averages: 1.69 2.69 2.40. Exit status: 0.
- 242-resume-prompt-manifest.log — a0e8713c8c8e694190ba65093b37d0227ffc19597d97bb5f4c386e878762471d.
  (cd prompt && shasum -a 256 -c SHA256.txt)
  uptime time below. 13:59  9 users, load averages: 1.19 2.10 2.47. Exit status: 0.
- 243-resume-host-facts-digest.log — 3b482036cfee2dd78e9ddd1ced40c09f6cc24f3361a6ffd1750a503ff67b3bad.
  shasum -a 256 prompt/DEC-20261212-01-host-facts-branch.md
  uptime time below. 13:59  9 users, load averages: 1.17 2.08 2.46. Exit status: 0.
- 244-resume-prompt-inventory.log — acdbfa74783aa6b2f8c3b2101a6c50f69ac31d67f03a1984e40a36a62d2b5818.
  ls -A prompt
  uptime time below. 13:59  9 users, load averages: 1.17 2.08 2.46. Exit status: 0.
- 245-resume-version.log — a7138c43593e97c80e41d6af3a2442fa7fff979849a8c000918d065bb5f8bd66.
  /Users/michaeldaley/builds/codex-governed-0.167.0/node_modules/.bin/codex --version
  uptime time below. 13:59  9 users, load averages: 1.17 2.08 2.46. Exit status: 0.
- 246-resume-head.log — 6773ab995a10f71fe67423f4308e2bd7024823daba77d50a006ce1524fca719b.
  git -C tui rev-parse HEAD
  uptime time below. 13:59  9 users, load averages: 1.17 2.08 2.46. Exit status: 0.
- 247-resume-branch.log — 58decf6ddf5f5d28d72cfb03eac4a44c2275466bd39faf7a8cf9284b8a6a0487.
  git -C tui branch --show-current
  uptime time below. 13:59  9 users, load averages: 1.17 2.08 2.46. Exit status: 0.
- 248-resume-main.log — 11f0ab442b32cb4ca679d1f0b27878c2b2133c75cc14bce2ae10efbc11398564.
  git -C tui rev-parse origin/main
  uptime time below. 13:59  9 users, load averages: 1.17 2.08 2.46. Exit status: 0.
- 249-resume-stash.log — ec8561d3239f06d515c5f9fb1a1d10dd97cba984f2b378ad8594b888a6153740.
  git -C tui stash list
  uptime time below. 13:59  9 users, load averages: 1.17 2.08 2.46. Exit status: 0.
- 250-resume-worktree.log — 10cb0dc64ce516b0be7a97850459e2069faac955f6052d6f00c0b7c7aba191d0.
  git -C tui status --porcelain --untracked-files=all
  uptime time below. 13:59  9 users, load averages: 1.17 2.08 2.46. Exit status: 0.
- 251-resume-worktree-digests.log — 2b80140748fd9f0c76484d7d2a0877ea5b6cc0790b066ecdef6db90333f98ed4.
  shasum -a 256 of the five R2 files in the specified order
  uptime time below. 13:59  9 users, load averages: 1.17 2.08 2.46. Exit status: 0.
- 252-resume-pr-inventory.log — 43fcd6b3fdeaadd8a114f1ffa859e44e3f4da20afca8ceddf221d1a98bf3a889.
  ls -A pr
  uptime time below. 13:59  9 users, load averages: 1.17 2.08 2.46. Exit status: 0.
- 253-resume-pr-digests.log — bc3b7a4acf4ec71c3de5840c18576c25dfc1703fe4275b10c9f5c04b0af8e8c9.
  shasum -a 256 of the three halt reports
  uptime time below. 13:59  9 users, load averages: 1.17 2.08 2.46. Exit status: 0.
- 254-resume-log-inventory.log — 3cc08422096ac24d0685f911781cca13844f414115382a2b7571d3c1880f2ba5.
  Verify numbered log inventory and SHA-256 of logs 240 and 241
  uptime time below. 13:59  9 users, load averages: 1.07 2.02 2.43. Exit status: 0.
- 255-resume-evidence.log — 5294213d3914f077ce8b2852c7b5f53a3f8a4fdeda05857689ce5370b51083b9.
  ls -A evidence
  uptime time below. 13:59  9 users, load averages: 1.07 2.02 2.43. Exit status: 0.
- 256-resume-runtime.log — bc82920a2e1b46f9336308b87600d917f92372c6dd838c71b705c78dbc692a89.
  > export PATH="/Users/michaeldaley/.bun/bin:$PATH"
  Sun Dec 13 19:00:08 UTC 2026 to Sun Dec 13 19:00:09 UTC 2026. 14:00  up 7 days, 16:56, 9 users, load averages: 0.84 1.89 2.37. Exit status: 0.
- 257-preserve-third-halt-report.log — 2af41bdbba8acf84f36249d462ca10afe7b83cc0cb85955770019aa59c2f00ca.
  Preserve third halt report byte for byte
  uptime time below. 14:00  9 users, load averages: 0.71 1.83 2.35. Exit status: 0.
- 258-close-observation-trace.log — ee4fc70410c37333135e8bfb2041e447f451e6e56068bfe3471a7a92707279b2.
  Trace the live monitor interruption call, broker delegate and observer hooks
  uptime time below. 14:00  9 users, load averages: 0.71 1.83 2.35. Exit status: 0.
- 259-interruption-dispatch.log — 62c3deb7af54c8fa98543ca9f301c2cf6da7f3c44b20b8ad70a31d4a5a229d07.
  Verify the concrete broker prototype and monitor interruption arguments
  uptime time below. 14:00  9 users, load averages: 0.68 1.79 2.32. Exit status: 0.
- 260-close-observation-identity.log — 8f8db0e3478c279d8095ea2e4574c2af7d3804fcbcbd640e00cadc7e96ba60bc.
  Inspect broker snapshot identity for filtering interruption observation
  uptime time below. 14:00  9 users, load averages: 0.63 1.76 2.31. Exit status: 0.
- 261-addendum-3-task-detail.log — 86c6a9e3856556bb5b1a5bf3e68baa33138e111c167c53f66b224d6c30acc04a.
  Record Addendum 3 B1 task detail before editing either file
  uptime time below. 14:00  9 users, load averages: 0.83 1.76 2.31. Exit status: 0.
- 262-addendum-3-diff.log — 6cd2e37c8d86b00302eb025309236fc8ec9deda869b908e93fa9ece8b46132ac.
  Apply Addendum 3 changes to the two malformed-host test files and show full diffs
  uptime time below. 14:01  9 users, load averages: 1.89 1.93 2.35. Exit status: 128.
- 263-addendum-3-diff.log — e3582044e5c3c0fa13b13d65a6c415c9d4d0844524278eba334cf23d4f0282d0.
  Apply the Addendum 3 diff with hunk counts recomputed
  uptime time below. 14:01  9 users, load averages: 1.70 1.88 2.32. Exit status: 0.
- 264-r2-changed-wait.log — 630ab68351b3933296dc313db841522c54c4663ad7b1150ad31adbef79bb1c1b.
  Poll uptime every 30 seconds, for up to 20 minutes, until the one-minute load is below 2.0
  uptime time below. 14:29  up 7 days, 17:26, 9 users, load averages: 2.67 2.14 1.98; 14:31  up 7 days, 17:28, 9 users, load averages: 1.93 2.10 1.98. Exit status: 0.
- 266-r2-changed-tests.log — c53032fd6da6e31e01e713b1cc2c240cceff6de3fc7deebd40debbe15453dd65.
  bun test test/phase3b/m6-termination.test.ts test/phase3b/malformed-host.test.ts
  Sun Dec 13 19:31:21 UTC 2026. 14:31  up 7 days, 17:28, 9 users, load averages: 1.93 2.10 1.98. no terminating status line, see source or following record.
- 267-r2-revised-wait.log — e46806306c46aa7eaaf015a0caa1cb731e581950442622051fb94c353d910d47.
  Poll uptime every 30 seconds for up to 20 minutes, until one-minute load is below 2.0
  uptime time below. 14:32  up 7 days, 17:28, 9 users, load averages: 1.69 2.01 1.96. Exit status: 0.
- 269-r2-changed-tests.log — f65896f224e28a14ba5b8b1fb76125a8e29be3604a14cf9326d8a61309f292d0.
  bun test test/phase3b/m6-termination.test.ts test/phase3b/malformed-host.test.ts
  Sun Dec 13 19:32:10 UTC 2026 to Sun Dec 13 19:32:13 UTC 2026. 14:32  up 7 days, 17:28, 9 users, load averages: 1.69 2.01 1.96. Exit status: 0.
- 270-addendum-3-suite-runtime.log — ff8e9add51732c1535310fc7b11d3999845fdc0aa0f8e1167d1724409845ffc8.
  > export PATH="/Users/michaeldaley/.bun/bin:$PATH"
  Sun Dec 13 19:32:32 UTC 2026. 14:32  up 7 days, 17:29, 9 users, load averages: 2.38 2.14 2.00. Exit status: 0.
- 271-addendum-3-suite-wait.log — b896ba5057ad790867505bd886fc404d3b107e3db20f1d22d88acc414ccbd49b.
  Poll uptime every 30 seconds for up to 20 minutes, until one-minute load is below 2.0
  uptime time below. 14:32  up 7 days, 17:29, 9 users, load averages: 2.15 2.10 1.99; 14:33  up 7 days, 17:30, 9 users, load averages: 1.81 2.03 1.97. Exit status: 0.
- 273-addendum-3-suite.log — a30822d2144eaffcef6402c5df419d8a362f5a7683b9075ff94e5903510b1d3f.
  bun test
  Sun Dec 13 19:33:22 UTC 2026 to Sun Dec 13 19:40:10 UTC 2026. 14:33  up 7 days, 17:30, 9 users, load averages: 1.81 2.03 1.97. Exit status: 0.
- 274-r2-commit-message.log — 30e4ec5c77b118ca2a62d978fc68a305dc7b0cf6257b95e01c814824eb46036f.
  Prepare and verify the R2 commit message
  uptime time below. 14:34  9 users, load averages: 2.00 2.07 1.99. Exit status: 0.
- 275-pty-refusal-design.log — d330d5f6b60cabecbf77d9676e87e71561424a85391753a1c29192387393e7d2.
  Inspect the existing PTY refusal observation and legality fixture for R4
  uptime time below. 14:35  9 users, load averages: 1.21 1.84 1.91. Exit status: 0.
- 276-r2-suite-interim.log — dc1d0e5136fcfed8adb305e1aeb9275eb56551bc304defb2c6d1e8d6f7c137c1.
  Check interim R2 suite results for failed tests and the malformed-host result
  uptime time below. 14:38  9 users, load averages: 2.92 2.41 2.12. Exit status: 0.
- 277-r2-commit.log — d12acdadd5000fd0a87b35a000b73e16d86c602394a884c064d988042c7adce8.
  Commit R2 after the Addendum 3 suite, with the seven authorized files
  Sun Dec 13 19:40:10 UTC 2026. 14:40  9 users, load averages: 2.44 2.25 2.09. Exit status: 0.
- 278-break-2a-diff.log — b4cd6041b159e6f369a46f1705d8b899ae8c204f891239f2d804986bed0755d3.
  Break 2a: confirm prior break 1a and restore the old drain rejection handler in the worktree
  uptime time below. 14:40  9 users, load averages: 2.22 2.21 2.08. Exit status: 0.
- 279-break-2a-runtime.log — 636422e9904a39ef125ecccb45a61f0a3e2dd0a4c20d34dc2be192037511cae8.
  > export PATH="/Users/michaeldaley/.bun/bin:$PATH"
  Sun Dec 13 19:44:23 UTC 2026. 14:44  up 7 days, 17:41, 9 users, load averages: 1.58 2.05 2.04. Exit status: 0.
- 280-break-2a-wait.log — c4544d962653fd3fb87e26504fbf8e4955b948fc29d17d156c543b963ed7f4a6.
  Read the one-minute load with uptime every 30 seconds for up to 20 minutes
  uptime time below. 14:45  up 7 days, 17:41, 9 users, load averages: 2.03 2.08 2.05; 14:45  up 7 days, 17:42, 9 users, load averages: 1.72 2.01 2.03. Exit status: 0.
- 282-break-2a-test.log — 26fb5d9659280908b9a312c967d0b7028d107f638f9f024d0ac2222a3f8debee.
  bun test test/phase3b/m6-termination.test.ts test/phase3b/malformed-host.test.ts
  Sun Dec 13 19:45:30 UTC 2026 to Sun Dec 13 19:45:32 UTC 2026. 14:45  up 7 days, 17:42, 9 users, load averages: 1.72 2.01 2.03. Exit status: 1.
- 283-break-2a-restore.log — 7d9cf4a694c38c4cbe91acca4a0c4196468d1318cbdabe145aa901c63293d12a.
  Verify the three guarded break 2a assertions and restore committed build.ts
  uptime time below. 14:45  9 users, load averages: 1.82 2.02 2.03. Exit status: 0.
- 284-r3-edit.log — 0f55aac20f94b49eb763352733c1af4f4b87d9254fedb95608ad7e32317fff3c.
  Implement R3 iterator close request and add its offline observation and test
  uptime time below. 14:46  9 users, load averages: 1.34 1.88 1.98. Exit status: 0.
- 285-r3-runtime.log — 3f2680a89e05d38d5710040fde5d38509a813e20bfc8684788f15d60ec2ecdc4.
  > export PATH="/Users/michaeldaley/.bun/bin:$PATH"
  Sun Dec 13 19:46:22 UTC 2026 to Sun Dec 13 19:46:23 UTC 2026. 14:46  up 7 days, 17:43, 9 users, load averages: 1.40 1.87 1.97. Exit status: 0.
- 286-r3-wait.log — 9878407a906afa8cc9430f648cf1d23d40ce60c68917d6c4f156f2b88bb76744.
  Read the one-minute load with uptime every 30 seconds for up to 20 minutes
  uptime time below. 14:47  up 7 days, 17:44, 9 users, load averages: 1.60 1.87 1.96. Exit status: 0.
- 288-r3-test.log — ccc4cbc16d163c4245c020716b7b2003b826328d1149e931f8a46803c831af15.
  bun test test/phase3b/m6-iterator-close.test.ts
  Sun Dec 13 19:47:27 UTC 2026 to Sun Dec 13 19:47:32 UTC 2026. 14:47  up 7 days, 17:44, 9 users, load averages: 1.60 1.87 1.96. Exit status: 0.
- 289-r3-message.log — 9e54e3d9a619c5dee5725b293f6e3f5cf57b80ba8dd6e50f0faa191f88b069e8.
  Write and check the R3 commit message
  uptime time below. 14:47  9 users, load averages: 1.89 1.91 1.98. Exit status: 0.
- 290-r3-commit.log — 81cce066589a4f026ba045201e422b368a3d28a6b2985ca2428eb53d88bc044e.
  Commit only the R3 change, digest pin and its test and observer
  uptime time below. 14:48  9 users, load averages: 1.91 1.91 1.98. Exit status: 0.
- 291-break-3a-diff.log — 3198bc59a7e0c1af7cb42f64625810e9ddfc785816726322fd01800d545c9e7e.
  Break 3a: remove the iterator return request and show the diff
  uptime time below. 14:48  9 users, load averages: 1.91 1.91 1.98. Exit status: 0.
- 292-break-3a-runtime.log — 45da20f18949577bd598488604e47ca3c21c65beb8f0016a856910ad8ff247db.
  > export PATH="/Users/michaeldaley/.bun/bin:$PATH"
  Sun Dec 13 19:48:20 UTC 2026. 14:48  up 7 days, 17:45, 9 users, load averages: 1.70 1.87 1.96. Exit status: 0.
- 293-break-3a-wait.log — 27f4e0d5669b54344fcfdcff0bd8a1bae16b2c8d74d0b34f94a32769800552a4.
  Read the one-minute load with uptime every 30 seconds for up to 20 minutes
  uptime time below. 14:53  up 7 days, 17:49, 9 users, load averages: 2.11 2.02 2.00; 14:53  up 7 days, 17:50, 9 users, load averages: 1.96 1.99 1.99. Exit status: 0.
- 295-break-3a-test.log — 1cb8bed9fe2e94d8e9d00b4bb64fc5962229a8178cd5c9d3e33c7657ebb16959.
  bun test test/phase3b/m6-iterator-close.test.ts
  Sun Dec 13 19:53:37 UTC 2026 to Sun Dec 13 19:53:43 UTC 2026. 14:53  up 7 days, 17:50, 9 users, load averages: 1.96 1.99 1.99. Exit status: 1.
- 296-break-3a-restore.log — 31b1ae90339fe47e2e855c74a62fc8a7eec4677324ee5a4333196e1fcac21cbf.
  Verify break 3a failed at the count assertion and restore build.ts
  uptime time below. 14:53  9 users, load averages: 1.73 1.94 1.97. Exit status: 0.
- 297-r4-edit.log — cba4da0d5b119e34569e0f7db7cbaa80616167f78ded1850fbaa341fbc287222.
  Add individual B24 findings tests and their offline observations
  uptime time below. 14:54  9 users, load averages: 2.28 2.08 2.02. Exit status: 1.
- 298-r4-edit.log — ff133879e381313c0f2d952c3bdda96e9196de9d8a3992821d9ec0fe8a4891e2.
  Write R4 tests and shared offline observations
  uptime time below. 14:55  9 users, load averages: 2.48 2.18 2.06. Exit status: 0.
- 299-r4-runtime.log — b9b61bcc716deaa57e9baf0027015f4ea1b1afcfc306c595459fdb0d01655cff.
  > export PATH="/Users/michaeldaley/.bun/bin:$PATH"
  Sun Dec 13 19:56:42 UTC 2026 to Sun Dec 13 19:56:43 UTC 2026. 14:56  up 7 days, 17:53, 9 users, load averages: 1.49 1.96 1.99. Exit status: 0.
- 300-r4-wait.log — e7a2746abecf6548cfe27a59b9896103c9e40022cedcabc7ee4ca7d4a5cbef77.
  Read the one-minute load with uptime every 30 seconds for up to 20 minutes
  uptime time below. 14:57  up 7 days, 17:53, 9 users, load averages: 1.23 1.88 1.96. Exit status: 0.
- 302-r4-tests.log — c3bbefe5ab84e73c530d2983b51a99a55ffeabf77da99aef2e0d197e37b55094.
  bun test test/phase3b/m6-findings.test.ts
  Sun Dec 13 19:57:02 UTC 2026 to Sun Dec 13 19:57:07 UTC 2026. 14:57  up 7 days, 17:53, 9 users, load averages: 1.23 1.88 1.96. Exit status: 0.
- 303-r4-message.log — 649dc7c4d9f0f937d616abc5cf1654a8f9b378dcb1cba79d1f67f18cfa058b09.
  Write and verify the R4 commit message
  uptime time below. 14:57  9 users, load averages: 1.64 1.92 1.97. Exit status: 0.
- 304-r4-commit.log — ceb703abdaf55326b130e7a0a3b54082f3723bf489bcd18f9a18e30b44bf4f27.
  Stage and commit only R4 coverage
  uptime time below. 14:57  9 users, load averages: 1.69 1.93 1.97. Exit status: 0.
- 305-r4-break-41-diff.log — 39fad9cc534dd2d929a7c9343b9def29f9527a3365b39067581abe752658d08f.
  Break 4.1: remove the group kill on late launched facts
  uptime time below. 14:57  9 users, load averages: 1.69 1.93 1.97. Exit status: 0.
- 306-r4-break-41-runtime.log — ae83230d6851042decd3c0a96e78b6f15dbe8827f13b43c92db67660e2010db6.
  > export PATH="/Users/michaeldaley/.bun/bin:$PATH"
  Sun Dec 13 19:58:11 UTC 2026. 14:58  up 7 days, 17:54, 9 users, load averages: 2.00 1.97 1.98. Exit status: 0.
- 307-r4-break-41-wait.log — 8c5a39f59ec862888316cd663340fba3d8e895c794013183b544a7328abba64b.
  Read the one-minute load with uptime every 30 seconds for up to 20 minutes
  uptime time below. 14:58  up 7 days, 17:55, 9 users, load averages: 1.57 1.85 1.93. Exit status: 0.
- 309-r4-break-41-test.log — 91d9857bd38f0065141a7a5708ac5f1feedcdfd0738a14d292d0df55b5def605.
  bun test test/phase3b/m6-findings.test.ts
  Sun Dec 13 19:58:44 UTC 2026 to Sun Dec 13 19:58:49 UTC 2026. 14:58  up 7 days, 17:55, 9 users, load averages: 1.57 1.85 1.93. Exit status: 1.
- 310-r4-break-41-restore.log — c5068ed746f73bb3b52b7813762c91cf886bb98520cd0fcfefbe8e15c219c3ec.
  Confirm the guarded assertion and result counts, then restore the committed source
  uptime time below. 14:59  9 users, load averages: 1.56 1.83 1.92. Exit status: 0.
- 311-r4-break-42-diff.log — 1d4e01ddb0549115d83f988a4a0bd42a4b3b56f8acefc1f9c83a0b284c7df895.
  Apply break 4.2 to apps/madbridge/src/tui/live/composition.ts and show the diff
  uptime time below. 14:59  9 users, load averages: 2.08 1.94 1.96. Exit status: 0.
- 312-r4-break-42-runtime.log — 9cd3f59f38d7fbd533ecce7856e04bfa31839e99632b51287701397795c8f769.
  > export PATH="/Users/michaeldaley/.bun/bin:$PATH"
  Sun Dec 13 19:59:59 UTC 2026 to Sun Dec 13 20:00:00 UTC 2026. 14:59  up 7 days, 17:56, 9 users, load averages: 2.08 1.94 1.96. Exit status: 0.
- 313-r4-break-42-wait.log — 9f819d1819ab3a8d24f4cdc3658395239660272342e9285419fe103f1224c225.
  Read the one-minute load with uptime every 30 seconds for up to 20 minutes
  uptime time below. 15:00  up 7 days, 17:56, 9 users, load averages: 2.08 1.94 1.96; 15:01  up 7 days, 17:57, 9 users, load averages: 1.68 1.85 1.92. Exit status: 0.
- 315-r4-break-42-test.log — aa19830a46f2d757fc8c2394fb482afc3ce788729e2ce9081faa69baffaeef7e.
  bun test test/phase3b/m6-findings.test.ts
  Sun Dec 13 20:01:01 UTC 2026 to Sun Dec 13 20:01:06 UTC 2026. 15:01  up 7 days, 17:57, 9 users, load averages: 1.68 1.85 1.92. Exit status: 1.
- 316-r4-break-42-restore.log — 88e52cc2c0e3e5d1c3b96d3d874c831cd587db67969d296bfccadfab3569446e.
  Confirm the guarded assertion and result counts, then restore the committed source
  uptime time below. 15:01  9 users, load averages: 1.79 1.87 1.93. Exit status: 0.
- 317-r4-break-43-diff.log — 3019429efdc10cde7d65de5f14dc112149d79fb066789dc3dafcb905d683125e.
  Apply break 4.3 to packages/supervisor/src/build.ts and show the diff
  uptime time below. 15:01  9 users, load averages: 1.79 1.87 1.93. Exit status: 0.
- 318-r4-break-43-runtime.log — 1b5c4735072751a31d0c08273b0c74e431b2c0b47d6119bdd9e57e273ed4f75b.
  > export PATH="/Users/michaeldaley/.bun/bin:$PATH"
  Sun Dec 13 20:35:19 UTC 2026. 15:35  up 7 days, 18:32, 9 users, load averages: 1.56 1.91 1.96. Exit status: 0.
- 319-r4-break-43-wait.log — 7dc2a85b8a79e427e80bb7851e3ab491a4f32dd639dfbd4c742efcf39e3f1de7.
  Read the one-minute load with uptime every 30 seconds for up to 20 minutes
  uptime time below. 15:35  up 7 days, 18:32, 9 users, load averages: 1.56 1.91 1.96. Exit status: 0.
- 321-r4-break-43-test.log — 7ff1bf0ec9eeb530664b8e628ff0168745a1da7e4b165ac72bce625608d3a336.
  bun test test/phase3b/m6-findings.test.ts
  Sun Dec 13 20:35:20 UTC 2026 to Sun Dec 13 20:35:25 UTC 2026. 15:35  up 7 days, 18:32, 9 users, load averages: 1.56 1.91 1.96. Exit status: 1.
- 322-r4-break-43-restore.log — a9c8a0efefb9036cec72c463f32a894fd5db917a5978b48173988f39e9fe4a42.
  Confirm the guarded assertion and result counts, then restore the committed source
  uptime time below. 15:35  9 users, load averages: 3.86 2.38 2.12. Exit status: 0.
- 323-r4-break-44-diff.log — 497fb5b832a88500107b5fa15e5a41bd871da2f99727adca250080a201097fba.
  Apply break 4.4 to packages/broker/src/in-process-client.ts and show the diff
  uptime time below. 15:35  9 users, load averages: 3.86 2.38 2.12. Exit status: 0.
- 324-r4-break-44-runtime.log — 92d8f61a3717281262d095eba529151ac80449f63f2e548eb4133400c186c41f.
  > export PATH="/Users/michaeldaley/.bun/bin:$PATH"
  Sun Dec 13 20:35:52 UTC 2026 to Sun Dec 13 20:35:53 UTC 2026. 15:35  up 7 days, 18:32, 9 users, load averages: 2.90 2.27 2.09. Exit status: 0.
- 325-r4-break-44-wait.log — e552e678e61af3ddc4a2b4db5b17e3e43cc8e32e4db9fc58a7bd9f9231491c28.
  Read the one-minute load with uptime every 30 seconds for up to 20 minutes
  uptime time below. 15:36  up 7 days, 18:32, 9 users, load averages: 2.63 2.26 2.09; 15:39  up 7 days, 18:35, 9 users, load averages: 1.66 2.04 2.04. Exit status: 0.
- 327-r4-break-44-test.log — ab618cbca9d9da91efe4eeceb3b9991c161eba7748ac3129c100af66d865668d.
  bun test test/phase3b/m6-findings.test.ts
  Sun Dec 13 20:39:12 UTC 2026 to Sun Dec 13 20:39:17 UTC 2026. 15:39  up 7 days, 18:35, 9 users, load averages: 1.66 2.04 2.04. Exit status: 1.
- 328-r4-break-44-restore.log — 70063755cdcee52b67f20d27b3613b57ce94a306d8db7eca9d444386332d8f24.
  Confirm the guarded assertion and result counts, then restore the committed source
  uptime time below. 15:39  9 users, load averages: 1.60 2.03 2.03. Exit status: 0.
- 329-r5-script.log — a35ffbcf3ae67051e099b900bd01e0e7dc809822984df0294a158d195c7649c1.
  Write the offline R5 transcript generator
  uptime time below. 15:39  9 users, load averages: 1.51 1.99 2.02. Exit status: 0.
- 330-r5-runtime.log — 3eb9186176470b69ca7cd5e40fab684272e8359a16545c126e8dabeb2a1ea91e.
  > export PATH="/Users/michaeldaley/.bun/bin:$PATH"
  Sun Dec 13 20:39:53 UTC 2026. 15:39  up 7 days, 18:36, 9 users, load averages: 1.31 1.91 1.99. Exit status: 0.
- 331-r5-wait.log — 2ed8fe2c8ddd5b1a0e6cffa91f74b9f9b3599b985bff755f312c422b48cecdc7.
  Read the one-minute load with uptime every 30 seconds for up to 20 minutes
  uptime time below. 15:39  up 7 days, 18:36, 9 users, load averages: 1.31 1.91 1.99. Exit status: 0.
- 333-r5-evidence-run.log — a7fd1ccb172312720512f6d28d8def05a11a57a893e843348152ea514cba12a3.
  bun run scripts/phase3b/m6-evidence.ts /Users/michaeldaley/builds/m6-r1/evidence
  Sun Dec 13 20:39:54 UTC 2026 to Sun Dec 13 20:40:00 UTC 2026. 15:39  up 7 days, 18:36, 9 users, load averages: 1.31 1.91 1.99. Exit status: 0.
- 334-r5-transcripts.log — 349109fc321282fabe838b72541270ac2f7199430490dcb20f244c3b9d83984d.
  Verify R5 evidence manifest and read the three offline transcripts
  uptime time below. 15:40  9 users, load averages: 1.64 1.95 2.00. Exit status: 0.
- 335-r5-packet.log — e0e9a5f20e18ecfc79e7dc7f81ebebdd09de5f3a810521a2a251190f6af902c1.
  Create and verify the offline M6 evidence packet
  uptime time below. 15:40  9 users, load averages: 1.84 1.98 2.01. Exit status: 0.
- 336-r5-message.log — 1d36bb701538d504fc2aa53e7790e2c89eb82e565475e02e0e4baf2d832d2095.
  Write and verify the R5 commit message
  uptime time below. 15:40  9 users, load averages: 2.17 2.05 2.03. Exit status: 0.
- 337-r5-commit.log — bd5cbb8037630f233b15d10203c52f3c47588b5f36dc8fba5859f9c0c35ac9bd.
  Commit the R5 evidence packet and generator alone
  uptime time below. 15:41  9 users, load averages: 2.07 2.03 2.02. Exit status: 0.
- 338-r6-interfaces.log — 9e4d919181aaa5cd15c09499337289c9b60977ac6523ff7d4f4ed24ace67855b.
  Read candidate fixture envelope, storage exports and OpenTUI lifecycle declarations
  uptime time below. 15:41  9 users, load averages: 2.07 2.03 2.02. Exit status: 1.
- 339-r5-verification.log — cc424d8d3e2fc23965ac402c8cc130a533894eacc205d00c5c6617a322fc32ba.
  Command: verify R5 commit and inspect R6 interface log index
  uptime time below. 15:42  9 users, load averages: 1.52 1.86 1.96. exit status: 0.
- 340-r6-interface-read.log — 6a6aae702178dd78ea8c02abfd3a6d3c6d312d971cd140466a6842c03850b06d.
  Command: read R6 implementation authorities and interfaces
  uptime time below. 15:42  9 users, load averages: 1.68 1.88 1.96; 15:41  9 users, load averages: 2.07 2.03 2.02. exit status: 0.
- 341-r6-integration.log — 6faaee521c3a0e31879047c3ac76737d8489c3c73598476b4666766afc9516d3.
  Command: inspect candidate integration details
  uptime time below. 15:42  9 users, load averages: 1.70 1.88 1.96. exit status: 0.
- 342-r6-tests-read.log — 26fbacea67bc52a18ea347df6e711934b0ce60147ce6ca92c943576fbcab4723.
  Command: inspect structural and start tests and record fixtures
  uptime time below. 15:42  9 users, load averages: 1.65 1.87 1.96. exit status: 0.
- 343-r6-fixtures.log — ab535072200bc3cf6ea5dc05b9cfbcf19dc6517b4bc301fb4053e8d213940618.
  Command: inspect safety of runtime edges, fixtures and command inputs
  uptime time below. 15:42  9 users, load averages: 2.41 2.02 2.01. exit status: 0.
- 344-r6-contract.log — 19fd160ee22f43e003ccb2488d546ef10b230d49744ca9949d33101c0ecc96be.
  Command: inspect fixture creation, time limits and host-bound runtime constants
  uptime time below. 15:43  9 users, load averages: 2.30 2.00 2.00. exit status: 0.
- 345-r6-record-renderer.log — c5bdad47e4df829c3eb4b5d8edbaa4029e36c17654b4b645d020898074f1424b.
  Command: inspect offline record generator and presenter destruction API
  uptime time below. 15:43  9 users, load averages: 2.02 1.95 1.98. exit status: 0.
- 346-r6-task-detail.log — 22e6623ff0a4630c4e855845144e83f5551b58b2cae571f17de8386b7fd4c87c.
  Command: record R6 task detail before any candidate edits
  uptime time below. 15:43  9 users, load averages: 1.81 1.92 1.97. exit status: 0.
- 347-r6-presenter-api.log — 112fafc760a55a7cdeeb7524e8869954d3da839249a553322cc9757f87154753.
  Command: read exact OpenTUI root teardown signature and timing evidence names
  uptime time below. 15:43  9 users, load averages: 1.67 1.89 1.96. exit status: 0.
- 348-r6-production-edit.log — 0e9b8f5a8e8121a2f15c79412d6c2a377bff5463cfe1d3afde5332c14639d5db.
  Command: implement candidate host facts, certified start and presenter
  uptime time below. 15:45  9 users, load averages: 2.46 2.03 2.00. exit status: 0.
- 349-r6-offline-tests.log — f20ee4a4a3afd3f96cce592cac9f7950a1d7cb372c4726dd5bb8fda4e52f2917.
  Command: add isolated R6 startup refusal and host observation tests
  uptime time below. 15:46  9 users, load averages: 2.46 2.14 2.05. exit status: 0.
- 350-r6-import-audit.log — ea2b1c48d8a23b50cdac8046cc7801b9536190887af6541c6b0e28e0db766c5f.
  Command: inspect production import expressions and TypeScript tests
  uptime time below. 15:46  9 users, load averages: 2.39 2.14 2.04. exit status: 2.
- 351-r6-gate-test-updates.log — d9307d7c9637a951f67460fa5abb97eae0de5f4673d4bee70d170ffcb55ad840.
  Command: update baseline assertions for candidate startup and exact runtime reachability
  uptime time below. 15:47  9 users, load averages: 1.87 2.02 2.00. exit status: 0.
- 352-r6-run-pattern.log — 3cd9f0f2136437188583539e85f4a0e97321bc6b8bebad04e53547ed1b430612.
  Command: inspect prior approved runtime and combined load pattern
  Sun Dec 13 20:39:53 UTC 2026 to Sun Dec 13 20:40:00 UTC 2026. 15:47  9 users, load averages: 1.72 1.99 1.99; 16:      if print -r -- "$reading" | awk -F'load averages?: ' 'NF == 2 && $2 + 0 < 2.0 {go=1} END{exit !go}'; then. exit status: 0.
- 353-r6-runtime.log — 752cf4672f0b5a9543dd3975f3d7599ba0dab3a5073711437326a29bc9547236.
  > export PATH="/Users/michaeldaley/.bun/bin:$PATH" > command -v bun > command -v bunx > /usr/bin/readlink /Users/michaeldaley/.bun/bin/bunx > /usr/bin/shasum -a 256 /Users/michaeldaley/.bun/bin/bun > Check each status and pinned output before starting Bun. > /Users/michaeldaley/.bun/bin/bun --version > /Users/michaeldaley/.bun/bin/bun -e 'process.stdout.write(Bun.revision)'
  Sun Dec 13 21:22:30 UTC 2026 to Sun Dec 13 21:22:31 UTC 2026. 16:22  up 7 days, 19:19, 9 users, load averages: 1.56 1.47 1.51. Exit status: 0.
- 357-r6-wrapper-correction.log — 71c37f7f302193bd9deafd458efce6e23e1398a8220c16e5c34cefe9dd89eb5a.
  Command: document aborted R6 test wrapper and verify unused log numbers
  uptime time below. 16:31  9 users, load averages: 2.29 1.93 1.71; if print -r -- "$reading" | awk -F'load averages?: ' 'NF == 2 && $2 + 0 < 2.0 {go=1} END{exit !go}'; then. exit status: 0.
- 358-r6-targeted-wait.log — a882359b11ff472a2a5a9a838bc0d43c5cfc1cff6cd8a5746fe4f7079f5f84d8.
  Read the one-minute load with uptime every 30 seconds for up to 20 minutes
  uptime time below. 16:31  up 7 days, 19:28, 9 users, load averages: 2.01 1.88 1.69; 16:32  up 7 days, 19:28, 9 users, load averages: 1.97 1.88 1.70. Exit status: 0.
- 360-r6-targeted.log — 27f656cf5853adf3407012900553bd69477aac9f0dcfe83fa72f3213c1027cbb.
  bun test test/phase3b/m6-host-facts.test.ts test/phase3b/m6-start-inputs.test.ts test/phase3a/architecture-phase3a.test.ts test/phase3b/m4-findings.test.tsx apps/madbridge/test/cli-gate.test.ts apps/madbridge/test/cli.test.ts
  Sun Dec 13 21:32:04 UTC 2026 to Sun Dec 13 21:32:23 UTC 2026. 16:32  up 7 days, 19:28, 9 users, load averages: 1.97 1.88 1.70. Exit status: 1.
- 361-r6-citations.log — f6bfd0edd8cf4f7dba251ddb1bbff374a935300e2afc93c6472fb60f36d03e10.
  Command: verify R6 evidence citations at HEAD and inspect diffs
  uptime time below. 16:31  9 users, load averages: 1.87 1.85 1.69. exit status: 0.
- 362-r6-test-corrections.log — 2e4d1c0da5ed8859367f636c5fa6510ec42d9e4ad5979bcf1e6d2dcf7960bdad.
  Command: inspect capability expiry rule and correct R6 test observations
  uptime time below. 16:32  9 users, load averages: 1.66 1.82 1.68. exit status: 0.
- 363-r6-typecheck.log — 3c65ddb90b0b16ed4c1d13e9083bbdfcc1c8c8eefbfbbda6576c7dd1b62de294.
  bunx tsc --noEmit
  Sun Dec 13 21:33:24 UTC 2026 to Sun Dec 13 21:33:28 UTC 2026. 16:33  up 7 days, 19:30, 9 users, load averages: 2.11 1.91 1.72. Exit status: 2.
- 364-r6-type-correction-scope.log — 5b933e1f43bb95fae21cb1e115409283c66adeaf3c837532b4fa7e5447a95a18.
  Command: inspect typecheck failures and exact correction scope
  uptime time below. 16:33  9 users, load averages: 1.96 1.88 1.71. exit status: 0.
- 365-type-corrections.log — 4af1fd04a7c7cdf537916783e6eb6c9cff6121aa5bd344f02019b48f08314160.
  Command: fix host fact typing and preserve literal phases in R4 expectation
  uptime time below. 16:34  9 users, load averages: 2.15 1.94 1.74. exit status: 0.
- 366-r4-correction-message.log — 4ff4ed0908886657ea4a06f7ff0801ab71c94429194f0fcebc5b5c76863e16c7.
  Command: draft and check R4 correction commit message
  uptime time below. 16:34  9 users, load averages: 2.14 1.94 1.74. exit status: 0.
- 367-r4-correction-commit.log — 4e486bb9c8992a41816a36686f04a07ef403722d1a18d439a6ada53c47f704c6.
  Command: commit only the R4 phase-literal type correction
  uptime time below. 16:34  9 users, load averages: 2.05 1.92 1.73. exit status: 0.
- 368-r6-retest-wait.log — 011478b28be808e5f8149167490b68ceb397f8124a2b079a620c651f4173a85a.
  Read the one-minute load with uptime every 30 seconds for up to 20 minutes
  uptime time below. 16:34  up 7 days, 19:31, 9 users, load averages: 1.92 1.91 1.74. Exit status: 0.
- 370-r6-targeted-retest.log — 55ec06266cc2608997a0443b7c399871a2dd6285bc0f2b71417431fa43fa0473.
  bun test test/phase3b/m6-host-facts.test.ts test/phase3b/m6-start-inputs.test.ts test/phase3b/m6-findings.test.ts test/phase3a/architecture-phase3a.test.ts test/phase3b/m4-findings.test.tsx apps/madbridge/test/cli-gate.test.ts apps/madbridge/test/cli.test.ts
  Sun Dec 13 21:34:41 UTC 2026 to Sun Dec 13 21:35:05 UTC 2026. 16:34  up 7 days, 19:31, 9 users, load averages: 1.92 1.91 1.74. Exit status: 0.
- 371-candidate-citations.log — 6f0b63d4a2f10cfe43988b7d52a735490979567034c96d518a72ef5452e1d160.
  Command: locate capability record citations and list R6 checks
  uptime time below. 16:34  9 users, load averages: 1.92 1.91 1.74. exit status: 0.
- 372-candidate-evidence-paths.log — 634c90dca9426239b076b5947e19284f3102a4ba0b5e3072570d740de11644c8.
  Command: read evidence path citations for the candidate message
  uptime time below. 16:34  9 users, load averages: 2.33 2.00 1.77. exit status: 0.
- 373-candidate-report-hashes.log — d8ebc098d92f0fc5e98e154ba9be6fdd6761108b21f2175a8bf78f92c4871e37.
  Command: verify the Phase 3A certification report hashes and prepare candidate message
  uptime time below. 16:35  9 users, load averages: 3.42 2.23 1.85. exit status: 0.
- 374-r6-typecheck-corrected.log — 8b56032e6f183b56055772bc2911bbb09aee102099c9ee64b95f5ef5bd5ba401.
  bunx tsc --noEmit
  Sun Dec 13 21:35:25 UTC 2026 to Sun Dec 13 21:35:29 UTC 2026. 16:35  up 7 days, 19:32, 9 users, load averages: 3.19 2.27 1.88. Exit status: 0.
- 375-r6-candidate-message.log — b12f1b9dd6bd6cab78b7f5e2d8e973da2be5abe7102e0169dfacc65c10d4422b.
  Command: check R6 certification candidate message width and attributed trailers
  uptime time below. 16:36  9 users, load averages: 2.54 2.22 1.88. no terminating status line, see source or following record.
- 376-r6-candidate-message-verified.log — f47abd5389b1a64e56313e0b92fa85a8b869ccc642ef9768762a32d15e49a75c.
  Command: verify every R6 candidate message citation, width and trailers
  uptime time below. 16:36  9 users, load averages: 2.33 2.18 1.87. exit status: 0.
- 377-r6-candidate-commit.log — 7ff7e88f25e5f09114a1ba602df549f648d72484caf965d16f6bf5e358ca59f9.
  Command: commit only the verified R6 certification candidate paths
  uptime time below. 16:36  9 users, load averages: 2.12 2.14 1.85. exit status: 0.
- 378-break-5a-diff.log — bd846e84c6e98b963ec835ffd2b6c980a5ff9ff1db4f939437ffdc29cf3726f7.
  Command: apply break 5a by restoring exactly the base start placeholder
  uptime time below. 16:36  9 users, load averages: 1.87 2.09 1.84. exit status: 0.
- 379-break-5a-runtime.log — 274a9e46f81c2b544ae4f9ad7f079df6a3fe0ea9cac323074c75c0e469970812.
  > export PATH="/Users/michaeldaley/.bun/bin:$PATH"
  Sun Dec 13 21:57:19 UTC 2026 to Sun Dec 13 21:57:20 UTC 2026. 16:57  up 7 days, 19:54, 9 users, load averages: 1.53 1.41 1.51. Exit status: 0.
- 380-break-5a-architecture-wait.log — a4188d2a4214c79c9f5f3db274680606a408f69976ac59e24d6afd361a47652b.
  Read the one-minute load with uptime every 30 seconds for up to 20 minutes
  uptime time below. 16:57  up 7 days, 19:54, 9 users, load averages: 1.53 1.41 1.51. Exit status: 0.
- 382-break-5a-architecture.log — 184a46b4ee31cca0c367886d5d97c4493a4b30b12b7747329500f42b3f615867.
  bun test test/phase3a/architecture-phase3a.test.ts
  Sun Dec 13 21:57:21 UTC 2026 to Sun Dec 13 21:57:32 UTC 2026. 16:57  up 7 days, 19:54, 9 users, load averages: 1.53 1.41 1.51. Exit status: 1.
- 383-break-5a-m4-wait.log — 1d8c7ab16e07bea2be0f6b97f3e8b32fe96a391bef9bbe116fc78f26447069bc.
  Read the one-minute load with uptime every 30 seconds for up to 20 minutes
  uptime time below. 16:57  up 7 days, 19:54, 9 users, load averages: 1.68 1.45 1.52. Exit status: 0.
- 385-break-5a-m4.log — 3d87a38dd9e5d338f65ca533eb04bbd670fdf661bfd74962214b24825dd92dc1.
  bun test test/phase3b/m4-findings.test.tsx
  Sun Dec 13 21:57:35 UTC 2026 to Sun Dec 13 21:57:37 UTC 2026. 16:57  up 7 days, 19:54, 9 users, load averages: 1.68 1.45 1.52. Exit status: 1.
- 386-break-5a-restore.log — 27101ef6831c782356c0aef49fc42474f91edc6ee15ee32c3cd80992f626fea5.
  Command: verify 5a target failures and restore exact candidate start bytes
  uptime time below. 16:57  9 users, load averages: 1.54 1.44 1.51. exit status: 0.
- 387-break-5b-diff.log — 5a3e32d9a49d94b4786458d55779635916c1ab7b9b3b87b40101084a3a54b163.
  Command: show the previous break verification and apply only break 5b to apps/madbridge/src/commands/start.ts
  uptime time below. 16:59  9 users, load averages: 2.07 1.57 1.55. exit status: 0.
- 388-break-5b-runtime.log — dd7d7ffb2012304a82c13521aaa362457dc731e1219eae06eab2b41d2a860981.
  > export PATH="/Users/michaeldaley/.bun/bin:$PATH"
  Sun Dec 13 22:13:43 UTC 2026. 17:13  up 7 days, 20:10, 9 users, load averages: 2.49 2.48 2.10. Exit status: 0.
- 389-break-5b-wait.log — 0a27c912f372fce4bedf61d74f7a1c27ad52fd93eed3f3679d350cfb55164df1.
  Read the one-minute load with uptime every 30 seconds for up to 20 minutes
  uptime time below. 17:14  up 7 days, 20:10, 9 users, load averages: 2.42 2.46 2.10; 17:14  up 7 days, 20:11, 9 users, load averages: 1.94 2.34 2.07. Exit status: 0.
- 391-break-5b-test.log — fc085a2b67ba07d1e7f528b68bcbe5e3d5b16c163b5498c3a7617902c8a21187.
  bun test test/phase3a/architecture-phase3a.test.ts
  Sun Dec 13 22:14:33 UTC 2026 to Sun Dec 13 22:14:45 UTC 2026. 17:14  up 7 days, 20:11, 9 users, load averages: 1.94 2.34 2.07. Exit status: 1.
- 392-break-5b-restore.log — 54bdd6a1d6ca7807836015bff15f3a8de0af77267a6e290d9dec20843a692923.
  Command: verify break 5b failed at its target assertion and restore apps/madbridge/src/commands/start.ts
  uptime time below. 17:14  9 users, load averages: 2.18 2.38 2.09. exit status: 0.
- 393-break-5c-diff.log — 0bcbef10e18c044e5395d993c52e3a16befb83faee377159f3f11a97c8bbcb9a.
  Command: show the previous break verification and apply only break 5c to apps/madbridge/src/commands/host-facts.ts
  uptime time below. 17:14  9 users, load averages: 2.18 2.38 2.09. exit status: 0.
- 394-break-5c-runtime.log — 823dc637dbf8ad6a7ac90c40657ae91767e2e199ba0aedab491bfcc52bbd40e6.
  > export PATH="/Users/michaeldaley/.bun/bin:$PATH"
  Sun Dec 13 22:27:48 UTC 2026. 17:27  up 7 days, 20:24, 9 users, load averages: 2.03 1.90 1.94. Exit status: 0.
- 395-break-5c-wait.log — 04d0a1d225eb954dd85aa05af9d4051789c7aa0d816ec9c780a1f41c0b026c82.
  Read the one-minute load with uptime every 30 seconds for up to 20 minutes
  uptime time below. 17:27  up 7 days, 20:24, 9 users, load averages: 2.03 1.90 1.94; 17:47  up 7 days, 20:44, 9 users, load averages: 2.89 3.13 2.86. Exit status: 1.
- 396-break-5c-wait-2.log — 12169e2f8c356923c2cfcd2361ace565394155d0b2ac8481b1098f437ca861b5.
  Read the one-minute load with uptime every 30 seconds for up to 20 minutes
  uptime time below. 17:47  up 7 days, 20:44, 9 users, load averages: 2.87 3.08 2.85; 17:55  up 7 days, 20:52, 9 users, load averages: 1.79 2.56 2.71. Exit status: 0.
- 397-break-5c-test.log — 7f05421b34c0172d6b880dc73a0987ecd42aefe0bdc7436cf26d2b8e8e707f53.
  bun test test/phase3b/m6-host-facts.test.ts
  Sun Dec 13 22:55:21 UTC 2026. 17:55  up 7 days, 20:52, 9 users, load averages: 1.89 2.57 2.71. Exit status: 1.
- 398-break-5c-restore.log — d6bc26e429ebf2cb7a0567ebcae112b8abbb079d404598795eba38a9751dc6e8.
  Command: verify break 5c failed at its target assertion and restore apps/madbridge/src/commands/host-facts.ts
  uptime time below. 17:55  9 users, load averages: 1.89 2.57 2.71. exit status: 0.
- 399-break-5d-diff.log — 5ed1fd082011dda01f76af2e36616f8ffe9a6fee6e396381e96daf524330542a.
  Command: show the previous break verification and apply only break 5d to apps/madbridge/src/commands/host-facts.ts
  uptime time below. 17:55  9 users, load averages: 1.89 2.57 2.71. exit status: 0.
- 400-break-5d-runtime.log — 7f066b571ab98ddfbd13081e5df97ca31801e07875b58655a0350e22752cfe6d.
  > export PATH="/Users/michaeldaley/.bun/bin:$PATH"
  Sun Dec 13 22:57:51 UTC 2026. 17:57  up 7 days, 20:54, 9 users, load averages: 1.21 2.06 2.48. Exit status: 0.
- 401-break-5d-wait.log — fbf9c03f9a0af7bf3f1f0cac9422ef3bc7567c0aed5c405a7df27fefe1f88cc3.
  Read the one-minute load with uptime every 30 seconds for up to 20 minutes
  uptime time below. 17:57  up 7 days, 20:54, 9 users, load averages: 1.35 2.07 2.48. Exit status: 0.
- 403-break-5d-test.log — c9ca01c22c1a68b801c475e858f170b883c889bd27e3e2fe6f03d8cc2055a6a4.
  bun test test/phase3b/m6-host-facts.test.ts
  Sun Dec 13 22:57:53 UTC 2026. 17:57  up 7 days, 20:54, 9 users, load averages: 1.35 2.07 2.48. Exit status: 1.
- 404-break-5d-restore.log — c55db6a7da8b290da0e8786a2bd2cf2c2ebad8aac7afe070dd21b60f880e5a83.
  Command: verify break 5d failed at its target assertion and restore apps/madbridge/src/commands/host-facts.ts
  uptime time below. 17:57  9 users, load averages: 1.35 2.07 2.48. exit status: 0.
- 405-break-5e-diff.log — 80bcebd571e3a0f359ee03c52eb2de587bce032033960f78eefdc3f9d8cd6feb.
  Command: show the previous break verification and apply only break 5e to apps/madbridge/src/commands/host-facts.ts
  uptime time below. 17:57  9 users, load averages: 1.35 2.07 2.48. exit status: 0.
- 406-break-5e-runtime.log — 79d9e1fef1762e3d70e2d42bd50d8810ccc068ba53c1a1cfff0a0fadada74a98.
  > export PATH="/Users/michaeldaley/.bun/bin:$PATH"
  Sun Dec 13 23:01:32 UTC 2026 to Sun Dec 13 23:01:33 UTC 2026. 18:01  up 7 days, 20:58, 9 users, load averages: 1.80 1.94 2.31. Exit status: 0.
- 407-break-5e-wait.log — 63a86a4f9ea843657fc5e9098f26436203df277f92a25b06c475e0860008ebe7.
  Read the one-minute load with uptime every 30 seconds for up to 20 minutes
  uptime time below. 18:01  up 7 days, 20:58, 9 users, load averages: 1.74 1.92 2.31. Exit status: 0.
- 409-break-5e-test.log — bb6e4cf606720da8fe9a7249b4b8fdb7b6ddc923ed5fe9f2962544feae4dd079.
  bun test test/phase3b/m6-host-facts.test.ts
  Sun Dec 13 23:01:34 UTC 2026. 18:01  up 7 days, 20:58, 9 users, load averages: 1.74 1.92 2.31. Exit status: 1.
- 410-break-5e-restore.log — 43ae5bad647db4e0892a566415ac4f8df0759649245cd862c68c5281e97cb81f.
  Command: verify break 5e failed at its target assertion and restore apps/madbridge/src/commands/host-facts.ts
  uptime time below. 18:01  9 users, load averages: 1.74 1.92 2.31. exit status: 0.
- 411-break-5f-diff.log — 5bc2ca07a22e0dafce8945b3921ceec1cf6e13f2f00ca99d8bb1416fb6442efb.
  Command: show the previous break verification and apply only break 5f to apps/madbridge/src/commands/start.ts
  uptime time below. 18:01  9 users, load averages: 1.74 1.92 2.31. exit status: 0.
- 412-break-5f-runtime.log — e75e361c1f45aa6fb608eebc410fc6ffe3b35c52ebc6d9fedac68f960b0f4268.
  > export PATH="/Users/michaeldaley/.bun/bin:$PATH"
  Sun Dec 13 23:01:35 UTC 2026 to Sun Dec 13 23:01:36 UTC 2026. 18:01  up 7 days, 20:58, 9 users, load averages: 1.74 1.92 2.31. Exit status: 0.
- 413-break-5f-wait.log — 63a86a4f9ea843657fc5e9098f26436203df277f92a25b06c475e0860008ebe7.
  Read the one-minute load with uptime every 30 seconds for up to 20 minutes
  uptime time below. 18:01  up 7 days, 20:58, 9 users, load averages: 1.74 1.92 2.31. Exit status: 0.
- 415-break-5f-test.log — 00017a01f5ffa4c41a79e4a720cc0a86a18d37ec3e90ecc737e1e7841e48655d.
  bun test test/phase3b/m6-start-inputs.test.ts
  Sun Dec 13 23:01:38 UTC 2026 to Sun Dec 13 23:01:42 UTC 2026. 18:01  up 7 days, 20:58, 9 users, load averages: 1.74 1.92 2.31. Exit status: 1.
- 416-break-5f-restore.log — 5cb3d45563576c1b1bdee20a1c712c6c096e918452094beee90ba44733070d95.
  Command: verify break 5f failed at its target assertion and restore apps/madbridge/src/commands/start.ts
  uptime time below. 18:01  9 users, load averages: 1.76 1.92 2.31. exit status: 0.
- 417-break-5g-diff.log — 319012851c9c61bf1ed5230518770e7693247f2aca7fd6fdbddca13a5cfb8b9c.
  Command: show the previous break verification and apply only break 5g to apps/madbridge/src/commands/start.ts
  uptime time below. 18:01  9 users, load averages: 1.76 1.92 2.31. exit status: 0.
- 418-break-5g-runtime.log — ac7bdb4e4a96214baf2f983d3a504782445f2b9a4b9d9d171bc5e94e44080d1e.
  > export PATH="/Users/michaeldaley/.bun/bin:$PATH"
  Sun Dec 13 23:01:43 UTC 2026. 18:01  up 7 days, 20:58, 9 users, load averages: 1.76 1.92 2.31. Exit status: 0.
- 419-break-5g-wait.log — a08afd1ee13124ec1fbcb73e14b99b8ee3466f36681c74c42b10a2f37dac4b48.
  Read the one-minute load with uptime every 30 seconds for up to 20 minutes
  uptime time below. 18:01  up 7 days, 20:58, 9 users, load averages: 1.70 1.90 2.30. Exit status: 0.
- 421-break-5g-test.log — 669da6c50cde67efd6434007fc087d50727f8e3ee529c37db62c9ffc85df40dd.
  bun test test/phase3b/m6-start-inputs.test.ts
  Sun Dec 13 23:01:44 UTC 2026 to Sun Dec 13 23:01:47 UTC 2026. 18:01  up 7 days, 20:58, 9 users, load averages: 1.70 1.90 2.30. Exit status: 1.
- 422-break-5g-restore.log — 0d70dd0918d8ec5f5f3e10b758f9b85be29ae27fe2ac17c8a7fd1ac150f16d24.
  Command: verify break 5g failed at its target assertion and restore apps/madbridge/src/commands/start.ts
  uptime time below. 18:01  9 users, load averages: 1.70 1.90 2.30. exit status: 0.
- 423-break-5h-diff.log — 59c737521d14a2ba5e069f0879e0e24f10c55286abc5d03b935abaa32d82898f.
  Command: show the previous break verification and apply only break 5h to apps/madbridge/src/commands/start.ts
  uptime time below. 18:01  9 users, load averages: 1.70 1.90 2.30. exit status: 0.
- 424-break-5h-runtime.log — 828b030b699d1b1a6204179c77d615ca92e31474ec19c424fddd1ff5bedfedbf.
  > export PATH="/Users/michaeldaley/.bun/bin:$PATH"
  Sun Dec 13 23:02:24 UTC 2026. 18:02  up 7 days, 20:59, 9 users, load averages: 1.97 1.94 2.29. Exit status: 0.
- 425-break-5h-wait.log — 6d1f1f501094087f4beba943817bfa72eb1cf207f9816d95dbb2b76c1239ef1c.
  Read the one-minute load with uptime every 30 seconds for up to 20 minutes
  uptime time below. 18:02  up 7 days, 20:59, 9 users, load averages: 1.97 1.94 2.29. Exit status: 0.
- 427-break-5h-test.log — bdca99f1f8291f5eafa558da7414139177fee31ca51b91e1936e55f6d0fb00a6.
  bun test test/phase3b/m6-start-inputs.test.ts
  Sun Dec 13 23:02:25 UTC 2026 to Sun Dec 13 23:02:28 UTC 2026. 18:02  up 7 days, 20:59, 9 users, load averages: 1.97 1.94 2.29. Exit status: 1.
- 428-break-5h-restore.log — 676e02e659a4234bf382e85d9bca2b300e180d4d332e07fe68ec55eb6a9e5e5c.
  Command: verify break 5h failed at its target assertion and restore apps/madbridge/src/commands/start.ts
  uptime time below. 18:02  9 users, load averages: 1.97 1.94 2.29. exit status: 0.
- 429-candidate-runtime.log — bdfe8730cfaffe70a9b43d34b601e3f37330008456d83c4e2a46adfb4e12916d.
  > cd tui
  Sun Dec 13 23:03:48 UTC 2026. 18:03  up 7 days, 21 hrs, 9 users, load averages: 1.68 1.85 2.22. Exit status: 0.
- 430-candidate-frozen-install.log — ab5892f91645348bc2fe554e31cf593cf6d6e672e9c5d3f31fa2651890e3e6e7.
  bun install --frozen-lockfile
  Sun Dec 13 23:03:49 UTC 2026. 18:03  up 7 days, 21 hrs, 9 users, load averages: 1.68 1.85 2.22. Exit status: 0.
- 431-candidate-frozen-lock.log — 635fe20e25804a19cc13b721a6d7d29e8fc6049adc86d440f7cb6c5c52dc77e4.
  Command: verify frozen lock and restore only the known install mode change if present
  uptime time below. 18:03  9 users, load averages: 1.70 1.85 2.22. exit status: 0.
- 432-candidate-typecheck.log — a5bce227cddf899458070c34ca9240ccad8ba5ba09d096579de936effe7dce2e.
  bunx tsc --noEmit
  Sun Dec 13 23:03:50 UTC 2026 to Sun Dec 13 23:03:54 UTC 2026. 18:03  up 7 days, 21 hrs, 9 users, load averages: 1.70 1.85 2.22. Exit status: 0.
- 433-candidate-suite-runtime.log — 6c509f7113bc2dcdeccb1cbe6b9496e9da75de9297caca7edbd497c446f9bf45.
  > cd tui
  Sun Dec 13 23:03:54 UTC 2026 to Sun Dec 13 23:03:55 UTC 2026. 18:03  up 7 days, 21 hrs, 9 users, load averages: 1.73 1.85 2.22. Exit status: 0.
- 434-candidate-suite-wait.log — 0268aecf347fbb8a8e393202174e5ad85705cabcecaebe5a5e28b484e8528988.
  Read the one-minute load with uptime every 30 seconds for up to 20 minutes
  uptime time below. 18:03  up 7 days, 21 hrs, 9 users, load averages: 1.73 1.85 2.22. Exit status: 0.
- 436-candidate-full-suite.log — c68da5ff6e6080ccaf866326353d38e22458f81150a906f60c43053c2c0b5b9d.
  bun test
  Sun Dec 13 23:03:55 UTC 2026 to Sun Dec 13 23:11:05 UTC 2026. 18:03  up 7 days, 21 hrs, 9 users, load averages: 1.73 1.85 2.22. Exit status: 1.
- 437-candidate-suite-failure-scope.log — 5bcd2b55d56aac4a6849c13e677ad1c132c422dc23710f426268c5e5dc6892ac.
  bun test
  Sun Dec 13 23:03:55 UTC 2026. 18:11  9 users, load averages: 1.66 1.79 2.07; 18:03  up 7 days, 21 hrs, 9 users, load averages: 1.73 1.85 2.22. exit status: 0.
- 438-fourth-halt-cause.log — e37fc9532b16748f4163b4d9760d263d422d277b1b3969e86b634b0070794950.
  Command: verify base identity of both failing tests and the rollback path
  uptime time below. 18:11  9 users, load averages: 1.58 1.77 2.06. exit status: 0.
- 439-fourth-halt-state.log — 1046fd6d8b517c29cf89c2ae6a44e1b3e5eda4a69b6169abf7211cec589cb05b.
  Command: snapshot the fourth halt without changing the branch
  uptime time below. 18:11  9 users, load averages: 1.65 1.77 2.05. exit status: 0.
- 440-fourth-halt-report.log — f237d50b3c313ce12184acd142420bfeed0f7f4af40d68fc591b49ae7d9d7bf1.
  Command: preserve the fourth FOUNDER_DECISION_REQUIRED report and its digest
  uptime time below. 18:13  9 users, load averages: 1.61 1.73 2.01. exit status: 0.
- 441-resume-prompt-manifest.log — 7b52f01652ddf889f0457c1f4ea932af3ffc1e21d9b976413efaebeca823822b.
  Command: (cd prompt && shasum -a 256 -c SHA256.txt)
  uptime time below. 18:46  9 users, load averages: 1.52 1.74 1.89. Exit status: 0.
- 442-resume-host-facts-digest.log — d95fea265b2ef6b191b00cfbe034b6c9a40188faebd8a4fba6a98d56a6fdf020.
  Command: shasum -a 256 prompt/DEC-20261212-01-host-facts-branch.md
  uptime time below. 18:46  9 users, load averages: 1.52 1.74 1.89. Exit status: 0.
- 443-resume-prompt-entries.log — d23fe8435c03adce41a0f7fafa7b92b897d182e3acb5352b3db77acbd53c8318.
  Command: ls -A prompt
  uptime time below. 18:46  9 users, load averages: 1.52 1.74 1.89. Exit status: 0.
- 444-resume-governed-version.log — 85fe3d3bc45333d8d75521fb2019050c57ec074eab9e42dffd16f81a08a4b0c9.
  Command: /Users/michaeldaley/builds/codex-governed-0.167.0/node_modules/.bin/codex --version
  uptime time below. 18:46  9 users, load averages: 1.52 1.74 1.89. Exit status: 0.
- 445-resume-branch.log — 2e7a9b975e09860d7c4df9698797e51b5a177dcfe654e28635dc3be9fc53d432.
  Command: git -C tui branch --show-current
  uptime time below. 18:46  9 users, load averages: 1.52 1.74 1.89. Exit status: 0.
- 446-resume-head.log — dd8b26be69888babaf66fe5a2b88eb94c650526096d3011973a2f536ab50b490.
  Command: git -C tui rev-parse HEAD
  uptime time below. 18:46  9 users, load averages: 1.52 1.74 1.89. Exit status: 0.
- 447-resume-main.log — 431faf47ead2407e86a9f5163425bcd9f431d37e1fa5cbe7b68f744befa1f0b7.
  Command: git -C tui rev-parse origin/main
  uptime time below. 18:46  9 users, load averages: 1.52 1.74 1.89. Exit status: 0.
- 448-resume-status.log — b9c78f53a1f80b99c76977c9cb9d9f3a5fd8955dd75246a6930607329c7d3c7f.
  Command: git -C tui status --porcelain --untracked-files=all
  uptime time below. 18:46  9 users, load averages: 1.52 1.74 1.89. Exit status: 0.
- 449-resume-stash.log — 0bc1e5f65671972e856ec149bf0d019932bb6608d6b731ed5cc7aa2592cc9466.
  Command: git -C tui stash list
  uptime time below. 18:46  9 users, load averages: 1.52 1.74 1.89. Exit status: 0.
- 450-resume-pr-state.log — df609f765fe0401f16aff992c62662a0afd9229a80ab42f2088edae791afe6e7.
  Command: verify the four prior report hashes and exact PR directory contents
  uptime time below. 18:46  9 users, load averages: 1.75 1.78 1.90. Exit status: 0.
- 451-resume-log-state.log — 1e66d30f633cf5fca8d5e43d11491e89f4f10f75ee177197430df285d2d516f9.
  Command: verify the exact log-number inventory and both fourth-halt log hashes
  uptime time below. 18:46  9 users, load averages: 1.63 1.76 1.89. Exit status: 0.
- 452-resume-evidence-state.log — d4c94cef86910b0d02687097c3a3eef3ab984d78d8d52baa684bc331d05f8e7a.
  Command: verify the evidence directory, transcript hashes and evidence manifest
  uptime time below. 18:46  9 users, load averages: 1.90 1.81 1.91. Exit status: 0.
- 453-resume-pinned-runtime.log — 2aab753a5ff783caeb186646fe4ed3fc1433ce9539d8d40086bb748c7d5f6021.
  > export PATH="/Users/michaeldaley/.bun/bin:$PATH"
  Sun Dec 13 23:47:15 UTC 2026 to Sun Dec 13 23:47:16 UTC 2026. 18:47  up 7 days, 21:44, 9 users, load averages: 1.58 1.74 1.88. Exit status: 0.
- 454-preserve-fourth-halt.log — 481902a3233b692d54b352ecc3aa783571b849398dcbd2cdf06d780939dcaf33.
  Command: preserve the fourth halt report under its numbered name and verify its digest
  uptime time below. 18:47  9 users, load averages: 1.33 1.67 1.85. Exit status: 0.
- 455-addendum-4-guard-diff.log — 85e3e3dbc316b1ab400b727c5b0e27492f2a7de8659fdd9218159b6d0fe08d24.
  Command: make and verify the one-line guard amendment authorized by Addendum 4 B1
  uptime time below. 18:47  9 users, load averages: 1.20 1.63 1.84. Exit status: 0.
- 456-guard-wait.log — 76f686988fa9f1df11cdd9d4d515d625a0f7885af1be1f359c1e555a383fa68c.
  Read the one-minute load with uptime every 30 seconds for up to 20 minutes
  uptime time below. 18:48  up 7 days, 21:45, 9 users, load averages: 1.55 1.67 1.84. Exit status: 0.
- 458-addendum-4-guard-test.log — 92f8b442e638c03666268d970893bdb9afa84ef8d4c8b8f2739c185ecab653f5.
  bun test test/phase3a/evidence-pipeline.test.ts
  Sun Dec 13 23:48:21 UTC 2026 to Sun Dec 13 23:48:28 UTC 2026. 18:48  up 7 days, 21:45, 9 users, load averages: 1.55 1.67 1.84. Exit status: 0.
- 459-addendum-4-guard-message.log — 3defa93b2fcbb54dce1cb7243a5072864b03e9dd4df608f80a73799b67cc225d.
  Command: prepare and check the Addendum 4 B1 commit message
  uptime time below. 18:48  9 users, load averages: 1.49 1.65 1.83. Exit status: 0.
- 460-addendum-4-guard-commit.log — 2fd17696032cae641d3bfbb6698ec82f4e9bf054354c60ad8c912925667ae081.
  Command: commit only the Addendum 4 B1 amendment after the passing isolated test
  uptime time below. 18:48  9 users, load averages: 1.41 1.63 1.82. Exit status: 0.
- 461-rollback-runtime.log — 1156590e53fc3d46d8e74f8e691245d58ae2fbbab253cd42bcc9338c83d15ffb.
  > export PATH="/Users/michaeldaley/.bun/bin:$PATH"
  Sun Dec 13 23:49:35 UTC 2026 to Sun Dec 13 23:49:36 UTC 2026. 18:49  up 7 days, 21:46, 9 users, load averages: 1.42 1.61 1.80. Exit status: 0.
- 462-rollback-measure-wait.log — a7273116c144c725f5a2554487b106add328eeb103a1a0906917eb7a00ca8c1e.
  Read the one-minute load with uptime every 30 seconds for up to 20 minutes
  uptime time below. 18:49  up 7 days, 21:46, 9 users, load averages: 1.42 1.61 1.80. Exit status: 0.
- 464-rollback-measurement.log — 0600a01d7a6f1bcb78235a96e14dab7a0de9a53823f14e05fd6b1176fe4790e1.
  bun test packages/adapter-madv-surface/test/exit-causes.test.ts
  Sun Dec 13 23:49:37 UTC 2026 to Sun Dec 13 23:52:11 UTC 2026. 18:49  up 7 days, 21:46, 9 users, load averages: 1.42 1.61 1.80; 18:52  up 7 days, 21:48, 9 users, load averages: 2.53 2.06 1.95. Exit status: 0.
- 465-amended-full-runtime.log — ed60bd54a7e8915489fd3355b3f2639d271c4c08985870d3a089685589508036.
  > cd tui
  Sun Dec 13 23:53:31 UTC 2026. 18:53  up 7 days, 21:50, 9 users, load averages: 2.39 2.15 2.00. Exit status: 0.
- 466-amended-frozen-install.log — 4632dc36122570f4de96c2084ab57c6e5e9a813b4f1f5de7c321b49b1c7ae649.
  bun install --frozen-lockfile
  Sun Dec 13 23:53:33 UTC 2026. 18:53  up 7 days, 21:50, 9 users, load averages: 2.39 2.15 2.00. Exit status: 0.
- 467-amended-frozen-lock.log — 6abd92ecea36f0a4ea6f8afa24a025971f29083eb8742da873936d0ee3e88b30.
  Command: verify frozen lock and restore only the known install mode change if present
  uptime time below. 18:53  9 users, load averages: 2.39 2.15 2.00. Exit status: 0.
- 468-amended-typecheck.log — a75ab1841c3e4d1221113b6867cd6d1c39cb1b5f7056cdbc26c9dd5a13b4d90d.
  bunx tsc --noEmit
  Sun Dec 13 23:53:34 UTC 2026 to Sun Dec 13 23:53:37 UTC 2026. 18:53  up 7 days, 21:50, 9 users, load averages: 2.39 2.15 2.00. Exit status: 0.
- 469-amended-suite-runtime.log — 72e994efc419622c584a7aa3e601bac7d4cd6d0f26268ee88ff61ffe7e4a274d.
  > cd tui
  Sun Dec 13 23:53:39 UTC 2026. 18:53  up 7 days, 21:50, 9 users, load averages: 2.52 2.18 2.01. Exit status: 0.
- 470-amended-suite-wait.log — 0d9a6538ae23d6f52c73fb9bde3b207e08ebee2e80f3c68dce8efd7b93f1418f.
  Read the one-minute load with uptime every 30 seconds for up to 20 minutes
  uptime time below. 18:53  up 7 days, 21:50, 9 users, load averages: 2.39 2.16 2.00; 18:58  up 7 days, 21:54, 9 users, load averages: 1.91 2.37 2.16. Exit status: 0.
- 472-amended-full-suite.log — 8f0deb17d4135835877a16ebb4e47031b9c877364683e9f1494a1421eef7fdaa.
  bun test
  Sun Dec 13 23:58:10 UTC 2026 to Mon Dec 14 00:04:51 UTC 2026. 18:58  up 7 days, 21:54, 9 users, load averages: 1.91 2.37 2.16. Exit status: 0.
- 473-resume-quotes-one-two.log — 46283c1abd2fad944f3aaa3f586ba4fee7b58b8e597f968ee25d55760b90998e.
  Command: transcribe the first two signed resumption messages for the closing record
  uptime time below. 18:59  9 users, load averages: 3.09 2.59 2.25. Exit status: 0.
- 474-resume-quotes-three-four.log — 409dcca2c6c69f221cd07db087d0d73589c81611598455b1207550d4648861f8.
  Command: transcribe the third and fourth signed resumption messages for the closing record
  uptime time below. 19:01  9 users, load averages: 3.51 2.64 2.30. Exit status: 0.
- 475-closing-source-index.log — a2c5ce4e08b1764739c241db2ca1335f7f9354433ed97d2a458fdcc8dd0b3ffe.
  Command: inspect the base-list format, opening sections and existing attribution check interface
  uptime time below. 19:01  9 users, load averages: 3.52 2.67 2.31; 18:58  up 7 days, 21:54, 9 users, load averages: 1.91 2.37 2.16. Exit status: 0.
- 476-closure-mappings.log — da3c17dda6a1939be5079c42f6e7225ba961336c964446a2b55ae16dfbb605a3.
  Command: read the exact R6 test renames and relative-source evidence inventory
  uptime time below. 19:01  9 users, load averages: 3.44 2.68 2.32. Exit status: 0.
- 477-prepare-test-inventory.log — b40a046609b38d1aff1c05df8530dae2f8aff77812a6bb3c9980221529923c79.
  Command: prepare a test inventory comparison that preserves full names and multiplicity
  uptime time below. 19:02  9 users, load averages: 4.06 2.90 2.41. Exit status: 0.
- 478-prepare-scope-checks.log — c6fe2f558257ce2831eec14cc7ab2e143f138001cc5988b4ad4eb23049edd78c.
  Command: prepare exact scope and commit-order checks for both B31 heads
  uptime time below. 19:04  9 users, load averages: 3.99 3.26 2.61. Exit status: 0.
- 479-amended-test-list.log — fa06068f66853407663322cce84cc37b6e4f67dc9b8b06ad7df550aee9ee7302.
  Command: amended-test-list
  uptime time below. 19:05  9 users, load averages: 4.45 3.64 2.81. Exit status: 0.
- 480-amended-test-comparison.log — fa4f677a27ba416890993b6f77b74ba1b83f65ad12471e7384b6f02e4d2e631b.
  Command: amended-test-comparison
  uptime time below. 19:05  9 users, load averages: 4.45 3.64 2.81. Exit status: 0.
- 481-amended-diff-check.log — 9472095ff6412b3c25f7d829c14b8387e6d17194200cdff5ca1c11dd8994fc0d.
  Command: amended-diff-check
  uptime time below. 19:05  9 users, load averages: 4.45 3.64 2.81. Exit status: 0.
- 482-amended-name-status.log — cf07cc38f02bfe64a1683d44a32105da3bbd3df967389b8842988b199c9b01a4.
  Command: amended-name-status
  uptime time below. 19:05  9 users, load averages: 4.45 3.64 2.81. Exit status: 0.
- 483-amended-no-extra-modifications.log — e0360079c8d092cf9c19003864650344f35a4c822e9a5621e8d0f75c0a7e8c36.
  Command: amended-no-extra-modifications
  uptime time below. 19:05  9 users, load averages: 4.45 3.64 2.81. Exit status: 0.
- 484-amended-pinned-paths.log — 9382f357115ad4a23b21d49318fde7ae5d85ca452f55381a2c484a080844f04f.
  Command: amended-pinned-paths
  uptime time below. 19:05  9 users, load averages: 4.45 3.64 2.81. Exit status: 0.
- 485-amended-app-additions.log — d498069abb78cd6954ba06ea9c4c61d6d787c4d0201b767032cd947e87d55a00.
  Command: amended-app-additions
  uptime time below. 19:05  9 users, load averages: 4.45 3.64 2.81. Exit status: 0.
- 486-amended-package-additions.log — adab1b132718396f6fe7483fb2c9cda404c853245fd8745f4d0baeba0b3a0985.
  Command: amended-package-additions
  uptime time below. 19:05  9 users, load averages: 4.45 3.64 2.81. Exit status: 0.
- 487-amended-modified-tests.log — 187330d6ef293cd842e360d31604ebfc93b7de1a6e973762fdff6a310e4c55ae.
  Command: amended-modified-tests
  uptime time below. 19:05  9 users, load averages: 4.45 3.64 2.81. Exit status: 0.
- 488-amended-existing-file-diffs.log — 7baaf4ef857e8b15744884d0e7037749a7eda063aa5a0bf73f3669d4b8d6aec4.
  Command: amended-existing-file-diffs
  uptime time below. 19:05  9 users, load averages: 4.45 3.64 2.81. Exit status: 0.
- 489-amended-commit-order.log — dd64a73e279616749b326ec5cdca3d7b86a638bca03a0a0f0dce8a94380d4f96.
  Command: amended-commit-order
  uptime time below. 19:05  9 users, load averages: 4.45 3.64 2.81. Exit status: 0.
- 490-amended-composition-imports-and-calls.log — 9d0abb6c485fad1f1832591bed9c3f0cdf84d917300534f0cda57612ea999c14.
  Command: amended-composition-imports-and-calls
  uptime time below. 19:05  9 users, load averages: 3.94 3.59 2.81. Exit status: 0.
- 491-amended-module-stand-in.log — 848b0af6f1263a4b741aee5a4914aff162489f419c321e33c443e332490aa942.
  Command: amended-module-stand-in
  uptime time below. 19:05  9 users, load averages: 3.94 3.59 2.81. Exit status: 0.
- 492-amended-tui-timer-scan.log — b9a1b9d079341f8a89656c1b6c20046a3b3c56203395625da7cb988c91ad49ae.
  Command: amended-tui-timer-scan
  uptime time below. 19:05  9 users, load averages: 3.94 3.59 2.81. Exit status: 0.
- 493-amended-supervisor-build-imports.log — 3010104d0995f4f5630c5ca32701ac45a4f584b4cf3c48cf26654112abcf9948.
  Command: amended-supervisor-build-imports
  uptime time below. 19:05  9 users, load averages: 3.94 3.59 2.81. Exit status: 0.
- 494-amended-app-harness-reference-comparison.log — d7c4529ccf4dac53d4febd9c8e08fca5e27c424ee111c7cf4dbf300fb8bdc0a3.
  Command: amended-app-harness-reference-comparison
  uptime time below. 19:05  9 users, load averages: 3.94 3.59 2.81. Exit status: 0.
- 495-amended-branch-status.log — c504792797e98a2b098019efda53ea83785ba2adc86a766d3c2658b3e97bff5e.
  Command: amended-branch-status
  uptime time below. 19:05  9 users, load averages: 3.94 3.59 2.81. Exit status: 0.
- 496-amended-untracked-files.log — d118e66ecbc5117ee321bc1f9c5d9dfe34c40db970ee7679c937482c4959ef81.
  Command: amended-untracked-files
  uptime time below. 19:05  9 users, load averages: 3.94 3.59 2.81. Exit status: 0.
- 497-amended-diff-stat-and-full-diff.log — e41cf6aa497b1afce4b61175150721933c4173d8ac576ebbd8ec3c7aada27e49.
  Command: amended-diff-stat-and-full-diff
  uptime time below. 19:05  9 users, load averages: 3.94 3.59 2.81. Exit status: 0.
- 498-closure-reference-check.log — a6112cbea382ea2ab9c46e8ffd31c3ab768fb5d445ac8faced4a1a86778fbacf.
  Command: confirm the closing record references, timing bounds and restore evidence
  uptime time below. 19:06  9 users, load averages: 4.56 3.75 2.89. Exit status: 0.
- 499-bounded-files-and-pin-diffs.log — 5ec99356039a4b924f066d1b7a498e9138a55e59f6868fd8f1acbda25be8a533.
  Command: verify exact production and guard edit boundaries and quote each pin change
  uptime time below. 19:06  9 users, load averages: 4.87 3.86 2.95. Exit status: 0.
- 500-closure-timing-and-results.log — 4f335d8d11ef36eb8d7f110cc36618ab486f714fedbd86472ff1a71c4254fef0.
  Command: read task choices, full suite summary and accepted Addendum 4 results
  Mon Dec 14 00:04:51 UTC 2026 to Sun Dec 13 03:25:44 UTC 2026. 19:06  9 users, load averages: 4.80 3.86 2.95. Exit status: 0.

Unused numbers through 500: 027, 064, 071, 078, 083, 086, 087, 088, 089, 090, 091, 092, 093, 094, 095, 096, 097, 098, 099, 100, 101, 102, 103, 104, 105, 106, 107, 108, 109, 110, 111, 112, 113, 114, 115, 116, 117, 118, 119, 120, 121, 122, 123, 124, 125, 126, 127, 128, 129, 161, 164, 167, 170, 173, 176, 179, 182, 185, 188, 191, 194, 197, 200, 203, 206, 209, 237, 265, 268, 272, 281, 287, 294, 301, 308, 314, 320, 326, 332, 354, 355, 356, 359, 369, 381, 384, 390, 402, 408, 414, 420, 426, 435, 457, 463, 471.
Numbers 086–129 were reserved for the interrupted check. Numbers 354–356 were reserved by the R6 wrapper stopped before Bun. The other gaps were unused second waits. The opening and prior halt records preserve the earlier reservations. This append and later commands have their hashes in the delivery report.
