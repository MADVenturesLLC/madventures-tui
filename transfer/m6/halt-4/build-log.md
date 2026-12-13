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
