## Phase 3B M6

This draft records the offline certification candidate under DEC-20261210-01, DEC-20261212-01 and Addenda 3 and 4. Tier-2 review applies to final branch head 71576fb428c0d50fb0ca4b024adcc42c7f91331f. The B25 implementation is commit fb08c6fce2516fd2a96bf9f15b894fcda1d8bfe9. The binding base is 998bf121e7b83aeca6ed9c84618ccc632760dc82.

- B21: closeActive waits on every fact stream before releasing the adapters, client and ledger under the existing outer bound.
- B22: the supervisor records a failed stream and preserves durable session_closing. The Addendum 3 malformed-host assertions cover the closing phase and durable rows.
- B23: the supervisor requests closure of the pending iterator once at the bound and preserves the bounded rejection.
- B24: offline tests cover late group containment, adapter-release ordering, the second escalation fallback and both founder clients' paused refusals.
- B25: the certified start resolves inputs, observes the permitted host facts, binds recorded version metadata to executable bytes and presents the TUI only after the composition health barrier.

A single stream rejection is propagated, with multiple causes aggregated in host order. The iterator return request is issued before the second escalation and its completion is never awaited at the bound. The start flags specify the envelope, folders and approved executable search path. The host reader follows DEC-20261212-01, and start binds the recorded CLI version to the resolved binary digest. The presentation callback imports the renderer after the health barrier, then lifecycle completion is followed by the composed close.

## Changed paths

- M apps/madbridge/src/cli.ts
- A apps/madbridge/src/commands/host-facts.ts
- M apps/madbridge/src/commands/start.ts
- M apps/madbridge/src/tui/live/composition.ts
- A apps/madbridge/src/tui/live/present.tsx
- M apps/madbridge/test/cli-gate.test.ts
- M apps/madbridge/test/cli.test.ts
- A docs/verification/phase-3b-m6-build-log.md
- A docs/verification/phase-3b-m6-evidence.md
- M packages/supervisor/src/build.ts
- A scripts/phase3b/m6-evidence.ts
- M test/phase3a/architecture-phase3a.test.ts
- M test/phase3a/evidence-pipeline.test.ts
- M test/phase3a/harness-separation.test.ts
- M test/phase3b/m4-findings.test.tsx
- A test/phase3b/m6-close-active.test.ts
- A test/phase3b/m6-close-observation.ts
- A test/phase3b/m6-finding-observations.ts
- A test/phase3b/m6-findings.test.ts
- A test/phase3b/m6-host-facts.test.ts
- A test/phase3b/m6-iterator-close.test.ts
- A test/phase3b/m6-iterator-observation.ts
- A test/phase3b/m6-process.ts
- A test/phase3b/m6-start-child.ts
- A test/phase3b/m6-start-fixture.ts
- A test/phase3b/m6-start-inputs.test.ts
- A test/phase3b/m6-termination-observation.ts
- A test/phase3b/m6-termination.test.ts
- M test/phase3b/malformed-host.test.ts
- M test/phase3b/malformed-observation.ts

## Existing file changes

The following diffs are quoted from logs/488-amended-existing-file-diffs.log SHA-256 7baaf4ef857e8b15744884d0e7037749a7eda063aa5a0bf73f3669d4b8d6aec4. Trailing whitespace is removed. This includes the line-30 digest and all existing test amendments, including both Addendum 3 files and the one-line Addendum 4 B1 guard.

> diff --git a/apps/madbridge/src/cli.ts b/apps/madbridge/src/cli.ts
> index 8e71f49..2a6b1bb 100644
> --- a/apps/madbridge/src/cli.ts
> +++ b/apps/madbridge/src/cli.ts
> @@ -56,7 +56,7 @@ Usage: madv-tui <command> [options]
>  Commands:
>    init              Preview and create the host storage root (no repository writes)
>    doctor            Read-only environment health checks
> -  start             Present but not certified — live startup requires Phase 3B
> +  start             Launch a governed session and open its TUI (--envelope <file> --repository-root <dir> --worktree <dir> --working-directory <dir> --config-folder <dir> --managed-folder <dir> --approved-path <path>)
>    status            Reserved external-control name — no external control plane
>    pause             Reserved external-control name — no external control plane
>    resume            Reserved external-control name — no external control plane
> diff --git a/apps/madbridge/src/commands/start.ts b/apps/madbridge/src/commands/start.ts
> index fe64446..cb767f7 100644
> --- a/apps/madbridge/src/commands/start.ts
> +++ b/apps/madbridge/src/commands/start.ts
> @@ -1,28 +1,157 @@
> -// apps/madbridge/src/commands/start.ts
> -// start — the Phase 3A production gate (spec section 4.2).
> -//
> -// Production `start` contains no path to the live runtime. It is a constant:
> -// no flag, positional argument, environment variable, debug branch, dynamic
> -// import, or alternate argument path reaches a runtime, and the command
> -// performs no filesystem inspection and imports no runtime module.
> -//
> -// Removing this gate is a Phase 3B certification event, not an incidental
> -// edit. See spec section 4.2 for the evidence the certification commit cites.
> -
> +import { accessSync, closeSync, constants, fstatSync, openSync, readFileSync, realpathSync, statSync } from "node:fs";
> +import { userInfo } from "node:os";
> +import { isAbsolute, join, resolve } from "node:path";
> +import { ADAPTER_REGISTRY, parseTaskEnvelope, type ObservedSurfaceFacts, type SurfaceId } from "@madventures/protocol";
> +import { proposeStorageRoot, readCapabilityRecords } from "@madventures/storage";
> +import { composeLiveSession } from "../tui/live/composition";
> +import { HostFactError, observeHostFacts } from "./host-facts";
>  import type { CommandFlags, CommandContext, CommandResult } from "./types";
>
> -const HUMAN_LINE =
> -  "Live runtime not certified. Phase 3A runtime foundation is present; live startup requires Phase 3B certification.";
> +const requiredFlags = ["envelope", "repository-root", "worktree", "working-directory", "config-folder", "managed-folder", "approved-path"] as const;
> +const folderFlags = ["repository-root", "worktree", "working-directory", "config-folder", "managed-folder"] as const;
> +type StartFailure = "start_argument_missing" | "start_argument_invalid" | "start_envelope_invalid" | "start_folder_invalid"
> +  | "start_host_facts_unavailable" | "start_executable_unresolved" | "start_capability_record_unavailable"
> +  | "start_capability_record_mismatch" | "start_storage_root_invalid" | "start_component_failed";
> +
> +function cleanAbsolute(path: string): boolean {
> +  return isAbsolute(path) && resolve(path) === path && !path.includes("\0");
> +}
> +
> +function readEnvelope(path: string) {
> +  const fd = openSync(path, constants.O_RDONLY | constants.O_NONBLOCK);
> +  try {
> +    if (!fstatSync(fd).isFile()) throw new Error("expected an envelope file");
> +    return parseTaskEnvelope(JSON.parse(readFileSync(fd, "utf8")));
> +  } finally { closeSync(fd); }
> +}
> +
> +function directory(path: string): string {
> +  const target = realpathSync(path);
> +  if (!statSync(target).isDirectory()) throw new Error("expected a folder");
> +  accessSync(target, constants.R_OK | constants.X_OK);
> +  return target;
> +}
> +
> +function executableDigest(approvedPath: string, executable: string): string | undefined {
> +  let found: string | undefined;
> +  for (const entry of approvedPath.split(":")) {
> +    try {
> +      const path = realpathSync(join(entry, executable));
> +      if (!isAbsolute(path) || !statSync(path).isFile()) continue;
> +      accessSync(path, constants.X_OK);
> +      found = path;
> +      break;
> +    } catch { /* Search only the approved PATH. */ }
> +  }
> +  if (found !== undefined) return new Bun.CryptoHasher("sha256").update(readFileSync(found)).digest("hex");
> +}
>
> -const JSON_BODY =
> -  '{"ok":false,"error":"live_runtime_not_certified","hint":"Phase 3A runtime foundation is present; live startup requires Phase 3B certification."}';
> +export async function startCommand(flags: CommandFlags, ctx: CommandContext): Promise<CommandResult> {
> +  const fail = (error: StartFailure, component: string, exitCode = 78): CommandResult => ctx.json
> +    ? { exitCode, stdout: JSON.stringify({ ok: false, error, component }), stderr: "" }
> +    : { exitCode, stdout: "", stderr: `Start failed (${error}): ${component}.\n` };
> +  const paths = new Map<string, string>();
> +  for (const key of requiredFlags) {
> +    if (!Object.hasOwn(flags, key)) return fail("start_argument_missing", key);
> +    const value = flags[key];
> +    if (typeof value !== "string" || !(key === "approved-path" ? value.split(":") : [value]).every(cleanAbsolute)) {
> +      return fail("start_argument_invalid", key);
> +    }
> +    paths.set(key, value);
> +  }
> +  const allowedFlags = new Set<string>([...requiredFlags, "json"]);
> +  if (Object.keys(flags).some(key => !allowedFlags.has(key)) || (Object.hasOwn(flags, "json") && flags.json !== true)) {
> +    return fail("start_argument_invalid", "options");
> +  }
> +
> +  let envelope;
> +  try { envelope = readEnvelope(paths.get("envelope")!); }
> +  catch { return fail("start_envelope_invalid", "envelope"); }
> +  for (const key of folderFlags) {
> +    try { paths.set(key, directory(paths.get(key)!)); }
> +    catch { return fail("start_folder_invalid", key); }
> +  }
> +  const approvedPath = paths.get("approved-path")!;
> +  try { for (const entry of approvedPath.split(":")) directory(entry); }
> +  catch { return fail("start_folder_invalid", "approved-path"); }
> +  const repositoryRoot = paths.get("repository-root")!;
> +  const worktree = paths.get("worktree")!;
> +  const workingDirectory = paths.get("working-directory")!;
> +  const configFolder = paths.get("config-folder")!;
> +  const managedFolder = paths.get("managed-folder")!;
> +
> +  const ambient = process.env;
> +  const storageRootOverride = ambient.MADV_STORAGE_DIR;
> +  let observed;
> +  let user;
> +  try {
> +    observed = observeHostFacts(process.platform, ambient);
> +    if (observed === undefined) return fail("start_host_facts_unavailable", "platform");
> +    user = userInfo();
> +  } catch (error) {
> +    return fail("start_host_facts_unavailable", error instanceof HostFactError ? error.field : "installation");
> +  }
> +  const { host, hostCapabilities } = observed;
> +  const now = new Date().toISOString();
> +  const binaryDigests = new Map<SurfaceId, string>();
> +  for (const { surface } of envelope.executions) {
> +    const registration = ADAPTER_REGISTRY.get(surface);
> +    let digest;
> +    try { if (registration) digest = executableDigest(approvedPath, registration.executable_name); }
> +    catch { /* An unreadable executable cannot supply its digest. */ }
> +    if (digest === undefined) return fail("start_executable_unresolved", `${surface}.executable`);
> +    binaryDigests.set(surface, digest);
> +  }
> +
> +  let storageRoot;
> +  try {
> +    storageRoot = proposeStorageRoot(storageRootOverride === undefined ? {} : { MADV_STORAGE_DIR: storageRootOverride }, repositoryRoot, worktree);
> +    if (!cleanAbsolute(storageRoot)) return fail("start_storage_root_invalid", "storage-root");
> +  } catch { return fail("start_storage_root_invalid", "storage-root"); }
> +  const observedHostFacts: Partial<Record<SurfaceId, ObservedSurfaceFacts>> = {};
> +  for (const [surface, binary_sha256] of binaryDigests) {
> +    const component = `${surface}.capability-record`;
> +    try {
> +      const records = readCapabilityRecords(storageRoot, repositoryRoot, worktree, surface);
> +      const record = host.os_name === undefined ? records[0] : records.find(item =>
> +        item.binary_sha256 === binary_sha256 && item.host.os_name === host.os_name
> +        && item.host.os_version === host.os_version && item.host.kernel_release === host.kernel_release);
> +      if (record === undefined) return fail("start_capability_record_unavailable", component);
> +      if (record.binary_sha256 !== binary_sha256) return fail("start_capability_record_mismatch", component);
> +      observedHostFacts[surface] = { binary_sha256, cli_version: record.cli_version, host };
> +    } catch { return fail("start_capability_record_unavailable", component); }
> +  }
>
> -export async function startCommand(
> -  _flags: CommandFlags,
> -  ctx: CommandContext,
> -): Promise<CommandResult> {
> -  if (ctx.json) {
> -    return { exitCode: 78, stdout: JSON_BODY, stderr: "" };
> +  const controller = new AbortController();
> +  const signal = controller.signal;
> +  const abort = () => controller.abort();
> +  process.once("SIGINT", abort);
> +  process.once("SIGTERM", abort);
> +  try {
> +    let uiDone: Promise<void> | undefined;
> +    const composed = await composeLiveSession({
> +      envelope, workingDirectory, configFolder, managedFolder,
> +      preflight: {
> +        repositoryRoot, worktree, ambient, hostCapabilities, observedHostFacts, now, signal,
> +        ...(storageRootOverride === undefined ? {} : { storageRootOverride }),
> +        installation: { installation_uid: user.uid, passwd_home: user.homedir, approved_path: approvedPath, claude_config_dir: configFolder },
> +        invocationArguments: ["start", ...Object.entries(flags).flatMap(([key, value]) =>
> +          typeof value === "string" ? [`--${key}`, value] : [`--${key}`])],
> +      },
> +      async present(client) {
> +        const { presentLiveSession } = await import("../tui/live/present");
> +        const ui = await presentLiveSession(client, signal);
> +        uiDone = ui.done;
> +      },
> +    }).catch(() => undefined);
> +    if (composed === undefined) return fail("start_component_failed", "composition", 1);
> +    if (composed.exitCode !== 0) return fail("start_component_failed", composed.component, 1);
> +    try { await uiDone; }
> +    finally { await composed.close(); }
> +    return { exitCode: 0, stdout: "", stderr: "" };
> +  } catch { return fail("start_component_failed", "close", 1); }
> +  finally {
> +    process.removeListener("SIGINT", abort);
> +    process.removeListener("SIGTERM", abort);
>    }
> -  return { exitCode: 78, stdout: "", stderr: `${HUMAN_LINE}\n` };
>  }
> diff --git a/apps/madbridge/src/tui/live/composition.ts b/apps/madbridge/src/tui/live/composition.ts
> index 6976d42..d1ebb7f 100644
> --- a/apps/madbridge/src/tui/live/composition.ts
> +++ b/apps/madbridge/src/tui/live/composition.ts
> @@ -51,7 +51,7 @@ export async function closeActive(state: PartialBuildState): Promise<void> {
>      } finally {
>        const controller = new AbortController();
>        try {
> -        const drained = Promise.all(state.hosts.map(async host => {
> +        const drained = Promise.allSettled(state.hosts.map(async host => {
>            for await (const _ of host.handle.facts()) { /* Drain until the host finishes. */ }
>          }));
>          let waitingForClosed = false;
> @@ -67,7 +67,14 @@ export async function closeActive(state: PartialBuildState): Promise<void> {
>          const deadline = scheduler.wait(5000, { signal: controller.signal }).then(() => {
>            throw new Error(waitingForClosed ? "session close deadline" : "host fact drain deadline");
>          });
> -        await Promise.race([closeInFlight ? drained.finally(waitForClosed) : drained, deadline]);
> +        const completed = closeInFlight ? drained.then(async results => {
> +          await waitForClosed();
> +          return results;
> +        }) : drained;
> +        const results = await Promise.race([completed, deadline]);
> +        const failures = results.flatMap(result => result.status === "rejected" ? [result.reason] : []);
> +        if (failures.length === 1) throw failures[0];
> +        if (failures.length > 1) throw new AggregateError(failures, "host fact drains failed");
>        } finally { controller.abort(); }
>      }
>    } finally {
> diff --git a/apps/madbridge/test/cli-gate.test.ts b/apps/madbridge/test/cli-gate.test.ts
> index ab6b3d2..b3d657a 100644
> --- a/apps/madbridge/test/cli-gate.test.ts
> +++ b/apps/madbridge/test/cli-gate.test.ts
> @@ -17,10 +17,10 @@ import { runCli, type CliResult } from "../src/cli";
>  // ─── Spec section 4.2 literals ───
>
>  const HUMAN_LINE =
> -  "Live runtime not certified. Phase 3A runtime foundation is present; live startup requires Phase 3B certification.";
> +  "Start failed (start_argument_missing): envelope.";
>
>  const JSON_LINE =
> -  '{"ok":false,"error":"live_runtime_not_certified","hint":"Phase 3A runtime foundation is present; live startup requires Phase 3B certification."}';
> +  '{"ok":false,"error":"start_argument_missing","component":"envelope"}';
>
>  const START_SOURCE = join(import.meta.dir, "..", "src", "commands", "start.ts");
>
> @@ -43,17 +43,12 @@ describe("production start gate", () => {
>      expect(result.exitCode).toBe(78);
>      expect(result.stdout).toBe(JSON_LINE);
>      expect(result.stderr).toBe("");
> -    expect(Object.keys(JSON.parse(result.stdout))).toEqual(["ok", "error", "hint"]);
> +    expect(Object.keys(JSON.parse(result.stdout))).toEqual(["ok", "error", "component"]);
>    });
>
> -  test("start ignores every flag and argument", async () => {
> +  test("start flags and positionals cannot bypass missing arguments", async () => {
>      const textBaseline = await cli(["start"]);
> -    const jsonBaseline = await cli(["start", "--json"]);
> -
> -    // Text mode: every flag, alternate argument path, and positional argument
> -    // produces byte-identical output.
>      for (const args of [
> -      ["start", "--envelope", "x"],
>        ["start", "--force"],
>        ["start", "--dev"],
>        ["start", "--live"],
> @@ -61,12 +56,12 @@ describe("production start gate", () => {
>      ]) {
>        expect(await cli(args)).toEqual(textBaseline);
>      }
> -
> -    // JSON mode is likewise unaffected by any accompanying argument.
> -    expect(await cli(["start", "--json", "--envelope", "x"])).toEqual(jsonBaseline);
> +    const invalid = await cli(["start", "--json", "--envelope", "relative"]);
> +    expect(invalid.exitCode).toBe(78);
> +    expect(JSON.parse(invalid.stdout)).toEqual({ ok: false, error: "start_argument_invalid", component: "envelope" });
>    });
>
> -  test("start performs no filesystem read", async () => {
> +  test("start refuses missing arguments before inspecting any named file", async () => {
>      const tempDir = mkdtempSync(join(tmpdir(), "madv-gate-"));
>      const blockedDir = join(tempDir, "blocked");
>      mkdirSync(blockedDir);
> @@ -80,7 +75,7 @@ describe("production start gate", () => {
>          { stdin: "", cwd: tempDir },
>        );
>        expect(result.exitCode).toBe(78);
> -      expect(result.stderr).toBe(`${HUMAN_LINE}\n`);
> +      expect(result.stderr).toBe("Start failed (start_argument_missing): repository-root.\n");
>        chmodSync(blockedDir, 0o700);
>        // The working directory is untouched: nothing read, nothing written.
>        expect(readdirSync(tempDir).sort()).toEqual(before);
> @@ -90,18 +85,23 @@ describe("production start gate", () => {
>      }
>    });
>
> -  test("start.ts imports no runtime module", () => {
> +  test("start.ts reaches composition and defers presentation", () => {
>      const source = readFileSync(START_SOURCE, "utf8");
> -    expect(source).not.toMatch(/@madventures\/(broker|ledger|storage|supervisor|pty-host)/);
> -    expect(source).not.toMatch(/import\s*\(/);
> +    expect(source).toContain('import { composeLiveSession } from "../tui/live/composition"');
> +    expect(source).toContain('await import("../tui/live/present")');
> +    expect(source).not.toMatch(/@madventures\/(broker|ledger|supervisor|pty-host)/);
>    });
>  });
>
>  describe("help truth surface", () => {
> -  test("help does not claim start launches a session", async () => {
> +  test("help states what start launches and lists the required arguments", async () => {
>      const result = await cli(["--help"]);
>      expect(result.exitCode).toBe(0);
> -    expect(result.stdout).not.toMatch(/launch a governed session/i);
> +    const line = result.stdout.split("\n").find(value => /^  start\s/.test(value));
> +    expect(line).toMatch(/launch a governed session and open its TUI/i);
> +    for (const flag of ["envelope", "repository-root", "worktree", "working-directory", "config-folder", "managed-folder", "approved-path"]) {
> +      expect(line).toContain(`--${flag} `);
> +    }
>    });
>
>    test("help names the four reserved external-control commands", async () => {
> diff --git a/apps/madbridge/test/cli.test.ts b/apps/madbridge/test/cli.test.ts
> index b684e92..887617a 100644
> --- a/apps/madbridge/test/cli.test.ts
> +++ b/apps/madbridge/test/cli.test.ts
> @@ -157,14 +157,16 @@ describe("start command — Phase 3A gate", () => {
>      const withEnvelope = await cli(["start", "--envelope", "/nonexistent/envelope.json"]);
>      expect(bare.exitCode).toBe(78);
>      expect(withEnvelope.exitCode).toBe(78);
> -    expect(withEnvelope.stderr).toBe(bare.stderr);
> +    expect(bare.stderr).toBe("Start failed (start_argument_missing): envelope.\n");
> +    expect(withEnvelope.stderr).toBe("Start failed (start_argument_missing): repository-root.\n");
>    });
>
> -  test("start with --json reports live_runtime_not_certified", async () => {
> +  test("start with --json reports missing arguments", async () => {
>      const { result, json } = await cliJson(["start"]);
>      expect(result.exitCode).toBe(78);
>      expect(json).not.toBeNull();
> -    expect(json.error).toBe("live_runtime_not_certified");
> +    expect(json.error).toBe("start_argument_missing");
> +    expect(json.component).toBe("envelope");
>    });
>
>    test("start creates no runtime directory", async () => {
> @@ -176,6 +178,7 @@ describe("start command — Phase 3A gate", () => {
>        );
>        expect(result.exitCode).toBe(78);
>        expect(existsSync(join(tempDir, ".madv-runtime"))).toBe(false);
> +      expect(existsSync(join(tempDir, "broker.sock"))).toBe(false);
>      } finally {
>        rmSync(tempDir, { recursive: true, force: true });
>      }
> @@ -343,6 +346,7 @@ describe("shipped entrypoint — process output", () => {
>      expect(exitCode).toBe(78);
>      expect(stdout).toBe("");
>      assertSingleTrailingNewline(stderr, "stderr");
> +    expect(stderr.trimEnd()).toBe("Start failed (start_argument_missing): envelope.");
>    });
>
>    test("start --json emits exactly one trailing newline on stdout", async () => {
> @@ -351,6 +355,7 @@ describe("shipped entrypoint — process output", () => {
>      expect(stderr).toBe("");
>      assertSingleTrailingNewline(stdout, "stdout");
>      expect(() => JSON.parse(stdout)).not.toThrow();
> +    expect(JSON.parse(stdout)).toEqual({ ok: false, error: "start_argument_missing", component: "envelope" });
>    });
>
>    test("status (text) emits exactly one trailing newline on stderr", async () => {
> diff --git a/packages/supervisor/src/build.ts b/packages/supervisor/src/build.ts
> index 8c58faf..9537be4 100644
> --- a/packages/supervisor/src/build.ts
> +++ b/packages/supervisor/src/build.ts
> @@ -579,8 +579,10 @@ export async function terminateLiveGovernedProcesses(
>
>      let ended = false;
>      let bypassed = false;
> +    let facts: (ReturnType<PtyHostHandle["facts"]> & { return?(): Promise<unknown> }) | undefined;
>      const drain = async () => {
> -      for await (const fact of host.handle.facts()) {
> +      facts = host.handle.facts();
> +      for await (const fact of facts) {
>          if (fact.kind !== "launched") continue;
>          pids.add(fact.childPid);
>          groups.add(fact.pgid);
> @@ -588,7 +590,10 @@ export async function terminateLiveGovernedProcesses(
>        }
>      };
>      // A failed pump is terminal too. Neither stream outcome proves PID absence.
> -    void drain().then(() => { ended = true; }, () => { ended = true; });
> +    void drain().then(() => { ended = true; }, error => {
> +      errors.push(error);
> +      ended = true;
> +    });
>      const pgid = child?.pgid ?? 0;
>      let delegated = false;
>      try {
> @@ -611,6 +616,11 @@ export async function terminateLiveGovernedProcesses(
>      }
>      // A delegated ladder that exhausted its completion bound permits bypass.
>      bypassed = true;
> +    if (!ended) {
> +      // A pending read can delay the generator's return beyond containment.
> +      try { void facts?.return?.().catch(() => {}); }
> +      catch { /* Preserve the containment error at the bound. */ }
> +    }
>      if (delegated) {
>        try { await escalateWedgedHost(host.handle, pgid, host.hostPid); }
>        catch (error) { errors.push(error); }
> diff --git a/test/phase3a/architecture-phase3a.test.ts b/test/phase3a/architecture-phase3a.test.ts
> index cbab61a..a13bd3c 100644
> --- a/test/phase3a/architecture-phase3a.test.ts
> +++ b/test/phase3a/architecture-phase3a.test.ts
> @@ -1499,7 +1499,7 @@ const CHILD_DEADLINE_MS = 5_000;
>  const CHILD_GRACE_MS = 500;
>  const CHILD_CAP_BYTES = 65_536;
>  const START_JSON_BODY =
> -  '{"ok":false,"error":"live_runtime_not_certified","hint":"Phase 3A runtime foundation is present; live startup requires Phase 3B certification."}';
> +  '{"ok":false,"error":"start_argument_missing","component":"envelope"}';
>
>  function socketAbsent(path: string): boolean {
>    return !existsSync(path);
> @@ -1724,7 +1724,7 @@ async function runEntryPath(spec: EntryPathSpec): Promise<void> {
>    }
>  }
>
> -/** CLI path: exit code 78 and the exact gate body; a spawn failure, signal, timeout or overflow fails it. */
> +/** CLI path: exit code 78 and the exact missing-envelope body; a spawn failure, signal, timeout or overflow fails it. */
>  function assertCliOutcome(r: ChildOutcome): void {
>    expect(r.error).toBeNull();
>    expect(r.timedOut).toBe(false);
> @@ -1783,7 +1783,7 @@ describe("Task 34: no broker.sock path is reachable", () => {
>    // 15s test budget: the plan's 5,000 ms deadline belongs to EACH child,
>    // and this test launches two children in sequence (CLI + TUI).
>    test("launching every production entry point in bounded isolated processes creates no broker.sock", async () => {
> -    // ── CLI path: `start --json` must fail closed with the exact gate body.
> +    // ── CLI path: `start --json` must fail closed with the exact missing-envelope body.
>      await runEntryPath({
>        args: ["apps/madbridge/src/cli.ts", "start", "--json"],
>        assertOutcome: assertCliOutcome,
> @@ -2132,7 +2132,7 @@ describe("Task 34 correction C2: the Step 1 runner, entry-path checks and negati
>      try {
>        let failure = "";
>        await runEntryPath({
> -        // Leaves broker.sock and exits 1, so the CLI outcome (code 78) fails too.
> +        // Leaves broker.sock and exits 1, so the expected fail-closed outcome (code 78) fails too.
>          args: [
>            "-e",
>            "require('node:fs').writeFileSync(require('node:path').join(process.env.MADV_RUNTIME_DIR, 'broker.sock'), ''); process.exit(1);",
> @@ -2212,7 +2212,7 @@ describe("Phase 3A merge gate", () => {
>
>    // Spec section 4.2 and 4.3 literals.
>    const START_HUMAN_LINE =
> -    "Live runtime not certified. Phase 3A runtime foundation is present; live startup requires Phase 3B certification.";
> +    "Start failed (start_argument_missing): envelope.";
>    const SHARED_PLACEHOLDER_LINE = "External control unavailable. Use the certified TUI governance controls.";
>    const CLOSE_PLACEHOLDER_LINE =
>      "External control unavailable. Use the certified TUI governance controls. If the TUI is unresponsive during an incident, terminate the foreground supervisor process; supervisor exit terminates all governed children fail-closed.";
> @@ -2386,17 +2386,22 @@ describe("Phase 3A merge gate", () => {
>      };
>    }
>
> -  test("merge gate item 12: production start still returns live_runtime_not_certified", async () => {
> +  test("merge gate item 12: production start reaches composition and refuses missing input", async () => {
>      // The production dispatch, in process.
>      expect(await runCli(["start"], IN_REPO)).toEqual({ exitCode: 78, stdout: "", stderr: `${START_HUMAN_LINE}\n` });
>      const json = await runCli(["start", "--json"], IN_REPO);
>      expect(json).toEqual({ exitCode: 78, stdout: START_JSON_BODY, stderr: "" });
>      expect(JSON.parse(json.stdout)).toEqual({
>        ok: false,
> -      error: "live_runtime_not_certified",
> -      hint: "Phase 3A runtime foundation is present; live startup requires Phase 3B certification.",
> +      error: "start_argument_missing",
> +      component: "envelope",
>      });
>
> +    const runtime = runtimeModuleSet(join(COMMANDS_DIR, "start.ts"));
> +    expect(runtime.files).toContain("apps/madbridge/src/tui/live/composition.ts");
> +    expect(runtime.files.filter((file) => /(^|\/)(test|testdata)(\/|$)/.test(file))).toEqual([]);
> +    expect(runtime.harness).toEqual([]);
> +
>      // The shipped entry point, in bounded isolated processes.
>      const jsonChild = await runBoundedChild(process.execPath, [CLI_ENTRY, "start", "--json"], CHILD_ENV);
>      assertCliOutcome(jsonChild);
> @@ -2411,7 +2416,7 @@ describe("Phase 3A merge gate", () => {
>      }).toEqual({ error: null, timedOut: false, code: 78, stdout: "", stderr: `${START_HUMAN_LINE}\n` });
>    }, 15_000);
>
> -  test("merge gate item 13: production start is structurally unable to reach the runtime or harness", async () => {
> +  test("merge gate item 13: production start reaches only production runtime modules", async () => {
>      // The CLI routes `start` to startCommand and to nothing else.
>      const cliSource = ts.createSourceFile(
>        CLI_ENTRY,
> @@ -2440,55 +2445,40 @@ describe("Phase 3A merge gate", () => {
>        typeOnly: false,
>      });
>
> -    // Everything start.ts can reach, following every import and re-export:
> -    // two files, no package, no dynamic load, no host global, and nothing
> -    // loaded at run time.
> -    const reached = new Map<string, ModuleReach>();
> -    const unresolved: string[] = [];
> -    const pending = [join(COMMANDS_DIR, "start.ts")];
> -    while (pending.length > 0) {
> -      const file = pending.pop()!;
> -      if (reached.has(file)) continue;
> -      const reach = moduleReach(file);
> -      reached.set(file, reach);
> -      for (const { specifier } of reach.imports) {
> -        const target = resolveRelativeSpecifier(file, specifier);
> -        if (target === null) unresolved.push(specifier);
> -        else pending.push(target);
> -      }
> -    }
> -    const reaches = [...reached.values()];
> -    expect({
> -      files: [...reached.keys()].map((file) => toPortablePath(relative(REPO_ROOT, file))).sort(),
> -      packageOrUnresolved: unresolved,
> -      loadedAtRunTime: reaches.flatMap((r) => r.imports.filter((i) => !i.typeOnly).map((i) => i.specifier)),
> -      runtimeOrHarness: reaches
> -        .flatMap((r) => r.imports.map((i) => i.specifier))
> -        .filter((specifier) => RUNTIME_MODULE.test(specifier) || HARNESS_MARKER.test(specifier)),
> -      dynamicLoads: reaches.flatMap((r) => r.dynamic),
> -      hostGlobals: reaches.flatMap((r) => r.hostGlobals),
> -    }).toEqual({
> -      files: ["apps/madbridge/src/commands/start.ts", "apps/madbridge/src/commands/types.ts"],
> -      packageOrUnresolved: [],
> -      loadedAtRunTime: [],
> -      runtimeOrHarness: [],
> -      dynamicLoads: [],
> -      hostGlobals: [],
> -    });
> -
> -    // cli.ts imports every command before dispatch, so follow its whole
> -    // run-time module set as well as the stricter start.ts walk above.
> +    // Walk static runtime edges from both entry points and from the literal
> +    // lazy presenter. Permit only that lazy edge and the existing UI builtins.
> +    const startRuntime = runtimeModuleSet(join(COMMANDS_DIR, "start.ts"));
>      const runtime = runtimeModuleSet(join(REPO_ROOT, CLI_ENTRY));
> -    console.info("merge gate item 13 external modules: " + runtime.external.join(", "));
> +    const presenter = "apps/madbridge/src/tui/live/present.tsx";
> +    const presentation = runtimeModuleSet(join(REPO_ROOT, presenter));
> +    const graphs = [startRuntime, runtime, presentation];
> +    const composition = "apps/madbridge/src/tui/live/composition.ts";
> +    expect(startRuntime.files).toContain(composition);
> +    expect(runtime.files).toContain(composition);
> +    expect(presentation.files).toContain("apps/madbridge/src/tui/App.tsx");
>      expect(runtime.files).toContain(CLI_ENTRY);
> +    expect(startRuntime.dynamic).toEqual(['import("../tui/live/present")']);
> +    expect(runtime.dynamic).toEqual(['import("../tui/live/present")']);
> +    expect(presentation.dynamic.sort()).toEqual(['import("node:child_process")', 'import("node:util")']);
> +    const files = new Set(graphs.flatMap((graph) => graph.files));
>      expect({
> -      forbiddenFiles: runtime.files.filter((file) =>
> -        /^packages\/(broker|pty-host)\//.test(file) ||
> -        (file.startsWith("packages/supervisor/") && file !== "packages/supervisor/src/environment.ts")),
> -      unresolved: runtime.unresolved,
> -      dynamicLoads: runtime.dynamic,
> -      harness: runtime.harness,
> -    }).toEqual({ forbiddenFiles: [], unresolved: [], dynamicLoads: [], harness: [] });
> +      testFiles: [...files].filter((file) => /(^|\/)(test|testdata)(\/|$)|\.test\.tsx?$/.test(file)),
> +      unresolved: graphs.flatMap((graph) => graph.unresolved),
> +      harness: graphs.flatMap((graph) => graph.harness),
> +    }).toEqual({ testFiles: [], unresolved: [], harness: [] });
> +    const seamEdges = [...files].flatMap((file) => {
> +      const source = ts.createSourceFile(file, readFileSync(join(REPO_ROOT, file), "utf8"),
> +        ts.ScriptTarget.Latest, true, scriptKindFor(file));
> +      return source.statements.flatMap((statement) => {
> +        if (!ts.isImportDeclaration(statement)) return [];
> +        const bindings = statement.importClause?.namedBindings;
> +        if (!bindings || !ts.isNamedImports(bindings)) return [];
> +        return bindings.elements.map((binding) => (binding.propertyName ?? binding.name).text)
> +          .filter((name) => /WithDependencies$|^__.*[Tt]est/.test(name))
> +          .filter((name) => file !== "packages/supervisor/src/preflight.ts" || name !== "evaluatePairEligibilityWithDependencies");
> +      });
> +    });
> +    expect(seamEdges).toEqual([]);
>
>      // No production file names the test-only harness tree in an import,
>      // re-export or dynamic load.
> @@ -2507,7 +2497,7 @@ describe("Phase 3A merge gate", () => {
>      try {
>        const r = await runBoundedChild(
>          process.execPath,
> -        [CLI_ENTRY, "start", "--json", "--fixture", "--harness", "--live", "--envelope", join(runtimeDir, "envelope.json")],
> +        [CLI_ENTRY, "start", "--json", "--fixture", "--harness", "--live"],
>          {
>            ...CHILD_ENV,
>            MADV_RUNTIME_DIR: runtimeDir,
> @@ -2582,7 +2572,8 @@ describe("Phase 3A merge gate", () => {
>      expect(findModuleSpecifierImporters(REPO_ROOT, "socket")).toEqual(["packages/broker/test/socket.test.ts"]);
>
>      // Both production entry points, in bounded isolated processes, create no
> -    // broker.sock at the legacy path or under MADV_RUNTIME_DIR.
> +    // broker.sock at the legacy path or under MADV_RUNTIME_DIR. The CLI
> +    // invocation refuses the missing envelope before reaching preflight.
>      await runEntryPath({ args: [CLI_ENTRY, "start", "--json"], assertOutcome: assertCliOutcome });
>      await runEntryPath({
>        args: ["apps/madbridge/src/tui/main.tsx"],
> diff --git a/test/phase3a/evidence-pipeline.test.ts b/test/phase3a/evidence-pipeline.test.ts
> index 130aa53..5daf309 100644
> --- a/test/phase3a/evidence-pipeline.test.ts
> +++ b/test/phase3a/evidence-pipeline.test.ts
> @@ -932,7 +932,7 @@ test("no capability record is treated as a live authorization", async () => {
>        if (names.has(name) || name === "freshRecord") callers.add(path);
>      });
>    }
> -  expect([...callers].sort()).toEqual(["packages/storage/src/capability-store.ts", "packages/supervisor/src/preflight.ts"]);
> +  expect([...callers].sort()).toEqual(["apps/madbridge/src/commands/start.ts", "packages/storage/src/capability-store.ts", "packages/supervisor/src/preflight.ts"]);
>    const passing = task57Preflight();
>    expect((await passing.run()).ok).toBe(true);
>    expect(passing.calls).toEqual(["identity", "auth", "identity", "auth", "record", "record"]);
> diff --git a/test/phase3a/harness-separation.test.ts b/test/phase3a/harness-separation.test.ts
> index a27bef8..4d99527 100644
> --- a/test/phase3a/harness-separation.test.ts
> +++ b/test/phase3a/harness-separation.test.ts
> @@ -27,7 +27,7 @@ const EXCEPTIONS: Readonly<Record<string, { sha256: string; call?: string }>> =
>      sha256: "9210012a505848a7379ab7b9cf9d840f33197de58f85b23c359653760479c603", call: "PAYLOAD_SHAPE[knownType](payload)",
>    },
>    "packages/supervisor/src/build.ts": {
> -    sha256: "6008fbf34221558b40698831460c34dd516c1580ce7d9cacc49d298b3c7f7287", call: "host.handle.facts()[Symbol.asyncIterator]()",
> +    sha256: "210ba11211e152c6de15ba6210e3a39a464e1e2166072fa6f697de18b989854f", call: "host.handle.facts()[Symbol.asyncIterator]()",
>    },
>  };
>
> diff --git a/test/phase3b/m4-findings.test.tsx b/test/phase3b/m4-findings.test.tsx
> index 917aa12..63e125d 100644
> --- a/test/phase3b/m4-findings.test.tsx
> +++ b/test/phase3b/m4-findings.test.tsx
> @@ -21,12 +21,15 @@ test("A connected client isolates every focus from the legacy byte callback", as
>    } finally { await view.close(); fixture.close(); }
>  });
>
> -test("No live TUI module is reachable from the command entry point", () => {
> +test("Only the candidate live TUI modules are reachable from the command entry point", () => {
>    const visited = new Set(reachableFromCli());
>    expect(visited.has("apps/madbridge/src/commands/start.ts")).toBe(true);
>    const directory = "apps/madbridge/src/tui/live/";
>    const modules = readdirSync(new URL("../../" + directory, import.meta.url)).map(name => directory + name);
> -  expect(modules.filter(module => visited.has(module))).toEqual([]);
> +  expect(modules.filter(module => visited.has(module)).sort()).toEqual([
> +    "composition.ts", "line-buffer.ts", "managed-settings.ts", "present.tsx", "projection.ts",
> +    "retention.ts", "session-control.ts", "settings-sources.ts", "subscribe.ts",
> +  ].map(name => directory + name));
>  });
>
>  test("Both monitors parse the output fact before forwarding its bytes", async () => {
> diff --git a/test/phase3b/malformed-host.test.ts b/test/phase3b/malformed-host.test.ts
> index 045c172..58a4537 100644
> --- a/test/phase3b/malformed-host.test.ts
> +++ b/test/phase3b/malformed-host.test.ts
> @@ -12,7 +12,9 @@ test("malformed payloads and unknown tags interrupt each live monitor without cl
>        expect(result.cause).toBe(surface + (surface === "claude-code" ? " attestation_malformed" : " identity_mismatch"));
>        if (surface === "madv-surface") expect(result.parserReason).toBe("malformed_stream");
>        expect(result.interruptions).toEqual(["identity_mismatch"]);
> -      expect(result.endPhase).toBe("closed");
> +      expect(result.endPhase).toBe("closing");
> +      expect(result.eventTypes).toContain("session_closing");
> +      expect(result.eventTypes).not.toContain("session_closed");
>        expect(result.frames).toEqual([[32, 9]]);
>      }
>    }
> diff --git a/test/phase3b/malformed-observation.ts b/test/phase3b/malformed-observation.ts
> index 7b81fb6..b07a2b6 100644
> --- a/test/phase3b/malformed-observation.ts
> +++ b/test/phase3b/malformed-observation.ts
> @@ -54,14 +54,14 @@ export async function malformedObservation(surface: Surface, fault: keyof typeof
>      } catch (error) {
>        if (!armed || !(error instanceof MalformedFrameError)) throw error;
>        failure.decodeError = error.name + ": " + error.message;
> -      await observed(async () => !observing || (await t.client.getSnapshot()).phase === "closed");
> +      await interruptionSettled.promise;
>      }
>    }
>
>    async function closeAndDrain(build: BuildResult) {
>      if (!build.ok) throw new Error("expected active fixture");
>      const state = build.state;
> -    if ((await t.client.getSnapshot()).phase !== "closed") await state.broker!.founderClose("offline-close");
> +    if ((await t.client.getSnapshot()).phase === "active") await state.broker!.founderClose("offline-close");
>      try {
>        for (const entry of state.hosts) {
>          try {
> @@ -84,7 +84,23 @@ export async function malformedObservation(surface: Surface, fault: keyof typeof
>
>    let active = "", endPhase = "", cause: string | null = null;
>    let interruptions: string[] = [];
> +  let eventTypes: string[] = [];
>    let watchdog: ReturnType<typeof setTimeout> | undefined;
> +  const interruptionSettled = Promise.withResolvers<void>();
> +  const broker = t.build.state.broker!;
> +  const brokerPrototype = Object.getPrototypeOf(broker) as typeof broker;
> +  const interrupt = brokerPrototype.interrupt;
> +  brokerPrototype.interrupt = async function (...args) {
> +    const matches = args[0] === "identity_mismatch" && args[5] === host.executionId
> +      && this.snapshotProjectionInput().lifecycle.sessionId === t.build.state.sessionId;
> +    try {
> +      await interrupt.apply(this, args);
> +    } finally {
> +      // A resolve includes the durable closed row; a rejection has already
> +      // returned from the terminator after recording the closing prefix.
> +      if (matches) interruptionSettled.resolve();
> +    }
> +  };
>    try {
>      active = (await t.client.getSnapshot()).phase;
>      // Publish the complete marker before the stand-in can open its file.
> @@ -98,12 +114,15 @@ export async function malformedObservation(surface: Surface, fault: keyof typeof
>      await Promise.race([observeHostFault(), deadline]);
>      endPhase = (await t.client.getSnapshot()).phase;
>      cause = t.failures.find(item => item.startsWith(surface + " ")) ?? null;
> -    interruptions = t.build.state.ledger!.readAfter(0).map(row => JSON.parse(row.event_json))
> +    const events = t.build.state.ledger!.readAfter(0).map(row => JSON.parse(row.event_json));
> +    eventTypes = events.map(row => String(row.event_type));
> +    interruptions = events
>        .filter(row => row.event_type === "session_interrupted").map(row => String(row.reason_code));
>    } finally {
>      observing = false;
>      clearTimeout(watchdog);
> +    brokerPrototype.interrupt = interrupt;
>      await t.close(closeAndDrain);
>    }
> -  return { surface, fault, active, endPhase, ...failure, cause, interruptions, frames };
> +  return { surface, fault, active, endPhase, ...failure, cause, interruptions, frames, eventTypes };
>  }

R2 pinned build.ts to c66967631900251b96cce3aa398de294679ef71f7984f6c86d849701e1976799, from 6008fbf34221558b40698831460c34dd516c1580ce7d9cacc49d298b3c7f7287. R3 pinned 210ba11211e152c6de15ba6210e3a39a464e1e2166072fa6f697de18b989854f. Both separate diffs are in logs/499-bounded-files-and-pin-diffs.log SHA-256 5ec99356039a4b924f066d1b7a498e9138a55e59f6868fd8f1acbda25be8a533.

## Verification

At 71576fb428c0d50fb0ca4b024adcc42c7f91331f, frozen install preserved bun.lock at a4456b4e2133404912b477ccf0196e4cfa41aed132f117d5ef85d4a25ce99830. TypeScript had no diagnostics. The suite met B31 with the baseline plus 38 added tests, six added test files, eight authorized renamed tests and zero skips or todos. The commit audit verified B26 and the authorized corrections.

~~~~~text
20:17  up 7 days, 23:14, 9 users, load averages: 1.77 2.87 2.60
Mon Dec 14 01:17:27 UTC 2026
 2264 pass
 0 fail
 29409 expect() calls
Ran 2264 tests across 204 files. [404.82s]
Mon Dec 14 01:24:12 UTC 2026
Exit status: 0
~~~~~

- logs/505-final-runtime.log SHA-256 c899c6712873ba3bfde8f45f93a9f0b4cb7b174d911c71e9fce129ff8a63afac
- logs/506-final-frozen-install.log SHA-256 181fbd1084635dae187cabde0cb9a2f92e3f3ff8300af256c6db052e17ec9d8c
- logs/507-final-frozen-lock.log SHA-256 9223bda828b4b39ea63046830ffa6a046ed167cf44e59e8701824ae572434580
- logs/508-final-typecheck.log SHA-256 852bda35809978fd28f7bed9a0ef60eb31454d5a5016d01d89f0caa88b6a8667
- logs/509-final-suite-runtime.log SHA-256 5271fa112b4de933ff047ceb74ab0df5225c8ed258dd539cb2c90c6edb9ae487
- logs/510-final-suite-wait.log SHA-256 55d405aa1336f013c5c4dbbc0e8dd37d0376454c91c95f5c69426bed2d2c5042
- logs/512-final-suite.log SHA-256 fcf43369e41c4af4d4a195a51f24814e330e019975db8e6ef13dc19097b821cd
- logs/515-final-test-comparison.log SHA-256 07663d713c3368abc3881401da0856fdfb7db3fee728933c3257b601efa9d3df
- logs/516-final-commit-order.log SHA-256 957737da6092631a6873692a350eeda9abec21a1745c8babfbfc79093747aee5

The amended-head full verification finished with the same counts at 769e86d3b66e3b939f7036d8c00a53c755448957. logs/472-amended-full-suite.log SHA-256 8f0deb17d4135835877a16ebb4e47031b9c877364683e9f1494a1421eef7fdaa. Test comparisons at both heads are retained in the logs.

### Added tests

- test/phase3b/m6-close-active.test.ts — closeActive releases every resource after the last host stream settles despite a rejected peer
- test/phase3b/m6-findings.test.ts — a throwing second escalation still attempts the group kill and rejects at the outer bound
- test/phase3b/m6-findings.test.ts — closeActive rethrows adapter disconnect failure after client and ledger release
- test/phase3b/m6-findings.test.ts — late launched facts after escalation bypass kill the reported process group
- test/phase3b/m6-findings.test.ts — the in-process founder client refuses legal PTY termination in active and paused
- test/phase3b/m6-findings.test.ts — the live founder client refuses legal PTY termination in active and paused
- test/phase3b/m6-host-facts.test.ts — Running-platform host facts use the Bun binary and the correct OS sources
- test/phase3b/m6-host-facts.test.ts — The os-release parser preserves the last exact assignments and rejects missing fields
- test/phase3b/m6-host-facts.test.ts — Unsupported host platform returns no facts and reads nothing
- test/phase3b/m6-iterator-close.test.ts — the live terminator requests its pending drain close once at the bound without awaiting it
- test/phase3b/m6-start-inputs.test.ts — start refuses a capability record for a different binary before composition
- test/phase3b/m6-start-inputs.test.ts — start refuses a file as --approved-path before preflight
- test/phase3b/m6-start-inputs.test.ts — start refuses a file as --config-folder before preflight
- test/phase3b/m6-start-inputs.test.ts — start refuses a file as --managed-folder before preflight
- test/phase3b/m6-start-inputs.test.ts — start refuses a file as --repository-root before preflight
- test/phase3b/m6-start-inputs.test.ts — start refuses a file as --working-directory before preflight
- test/phase3b/m6-start-inputs.test.ts — start refuses a file as --worktree before preflight
- test/phase3b/m6-start-inputs.test.ts — start refuses a malformed envelope before preflight
- test/phase3b/m6-start-inputs.test.ts — start refuses a missing TERM before composition
- test/phase3b/m6-start-inputs.test.ts — start refuses a missing envelope file before preflight
- test/phase3b/m6-start-inputs.test.ts — start refuses an empty capability store before composition
- test/phase3b/m6-start-inputs.test.ts — start refuses an unresolved surface executable before composition
- test/phase3b/m6-start-inputs.test.ts — start refuses malformed --approved-path before preflight
- test/phase3b/m6-start-inputs.test.ts — start refuses malformed --config-folder before preflight
- test/phase3b/m6-start-inputs.test.ts — start refuses malformed --envelope before preflight
- test/phase3b/m6-start-inputs.test.ts — start refuses malformed --managed-folder before preflight
- test/phase3b/m6-start-inputs.test.ts — start refuses malformed --repository-root before preflight
- test/phase3b/m6-start-inputs.test.ts — start refuses malformed --working-directory before preflight
- test/phase3b/m6-start-inputs.test.ts — start refuses malformed --worktree before preflight
- test/phase3b/m6-start-inputs.test.ts — start refuses missing --approved-path before preflight
- test/phase3b/m6-start-inputs.test.ts — start refuses missing --config-folder before preflight
- test/phase3b/m6-start-inputs.test.ts — start refuses missing --envelope before preflight
- test/phase3b/m6-start-inputs.test.ts — start refuses missing --managed-folder before preflight
- test/phase3b/m6-start-inputs.test.ts — start refuses missing --repository-root before preflight
- test/phase3b/m6-start-inputs.test.ts — start refuses missing --working-directory before preflight
- test/phase3b/m6-start-inputs.test.ts — start refuses missing --worktree before preflight
- test/phase3b/m6-termination.test.ts — a failed fact stream leaves founder close at durable session_closing
- test/phase3b/m6-termination.test.ts — the live terminator rejects a failed fact stream after its processes exit

### Authorized renames

- apps/madbridge/test/cli-gate.test.ts — production start gate > start ignores every flag and argument → production start gate > start flags and positionals cannot bypass missing arguments
- apps/madbridge/test/cli-gate.test.ts — production start gate > start performs no filesystem read → production start gate > start refuses missing arguments before inspecting any named file
- apps/madbridge/test/cli-gate.test.ts — production start gate > start.ts imports no runtime module → production start gate > start.ts reaches composition and defers presentation
- apps/madbridge/test/cli-gate.test.ts — help truth surface > help does not claim start launches a session → help truth surface > help states what start launches and lists the required arguments
- apps/madbridge/test/cli.test.ts — start command — Phase 3A gate > start with --json reports live_runtime_not_certified → start command — Phase 3A gate > start with --json reports missing arguments
- test/phase3a/architecture-phase3a.test.ts — Phase 3A merge gate > merge gate item 12: production start still returns live_runtime_not_certified → Phase 3A merge gate > merge gate item 12: production start reaches composition and refuses missing input
- test/phase3a/architecture-phase3a.test.ts — Phase 3A merge gate > merge gate item 13: production start is structurally unable to reach the runtime or harness → Phase 3A merge gate > merge gate item 13: production start reaches only production runtime modules
- test/phase3b/m4-findings.test.tsx — No live TUI module is reachable from the command entry point → Only the candidate live TUI modules are reachable from the command entry point

### Deliberate breaks

- 1a. early release when a peer stream remained open. Diff: logs/068-break-1a-diff.log SHA-256 7498d30fa77c4aff1c09058c1c806c06bd3c2864779ac1b621279d12c78e4163. Test: logs/072-break-1a-test.log SHA-256 30ed430202c8fcb42fac7cd4f20924cba4198bec9685688c038819b6ff796131. Restore: logs/073-break-1a-restore.log SHA-256 10115a06971af995a662342af28d7ced0f840bc6f6d915909ee9a0cd216a825e.
- 2a. lost rejection and durable phase assertions, including the Addendum 3 test. Diff: logs/278-break-2a-diff.log SHA-256 b4cd6041b159e6f369a46f1705d8b899ae8c204f891239f2d804986bed0755d3. Test: logs/282-break-2a-test.log SHA-256 26fb5d9659280908b9a312c967d0b7028d107f638f9f024d0ac2222a3f8debee. Restore: logs/283-break-2a-restore.log SHA-256 7d9cf4a694c38c4cbe91acca4a0c4196468d1318cbdabe145aa901c63293d12a.
- 3a. missing iterator return at the bound. Diff: logs/291-break-3a-diff.log SHA-256 3198bc59a7e0c1af7cb42f64625810e9ddfc785816726322fd01800d545c9e7e. Test: logs/295-break-3a-test.log SHA-256 1cb8bed9fe2e94d8e9d00b4bb64fc5962229a8178cd5c9d3e33c7657ebb16959. Restore: logs/296-break-3a-restore.log SHA-256 31b1ae90339fe47e2e855c74a62fc8a7eec4677324ee5a4333196e1fcac21cbf.
- 4.1. missing kill of the late-launched group. Diff: logs/305-r4-break-41-diff.log SHA-256 39fad9cc534dd2d929a7c9343b9def29f9527a3365b39067581abe752658d08f. Test: logs/309-r4-break-41-test.log SHA-256 91d9857bd38f0065141a7a5708ac5f1feedcdfd0738a14d292d0df55b5def605. Restore: logs/310-r4-break-41-restore.log SHA-256 c5068ed746f73bb3b52b7813762c91cf886bb98520cd0fcfefbe8e15c219c3ec.
- 4.2. swallowed disconnect failure. Diff: logs/311-r4-break-42-diff.log SHA-256 1d4e01ddb0549115d83f988a4a0bd42a4b3b56f8acefc1f9c83a0b284c7df895. Test: logs/315-r4-break-42-test.log SHA-256 aa19830a46f2d757fc8c2394fb482afc3ce788729e2ce9081faa69baffaeef7e. Restore: logs/316-r4-break-42-restore.log SHA-256 88e52cc2c0e3e5d1c3b96d3d874c831cd587db67969d296bfccadfab3569446e.
- 4.3. missing fallback group kill after escalation threw. Diff: logs/317-r4-break-43-diff.log SHA-256 3019429efdc10cde7d65de5f14dc112149d79fb066789dc3dafcb905d683125e. Test: logs/321-r4-break-43-test.log SHA-256 7ff1bf0ec9eeb530664b8e628ff0168745a1da7e4b165ac72bce625608d3a336. Restore: logs/322-r4-break-43-restore.log SHA-256 a9c8a0efefb9036cec72c463f32a894fd5db917a5978b48173988f39e9fe4a42.
- 4.4. false success in both paused-client cases. Diff: logs/323-r4-break-44-diff.log SHA-256 497fb5b832a88500107b5fa15e5a41bd871da2f99727adca250080a201097fba. Test: logs/327-r4-break-44-test.log SHA-256 ab618cbca9d9da91efe4eeceb3b9991c161eba7748ac3129c100af66d865668d. Restore: logs/328-r4-break-44-restore.log SHA-256 70063755cdcee52b67f20d27b3613b57ce94a306d8db7eca9d444386332d8f24.
- 5a. restored placeholder fails item 12 and the M4 walk in log 385. Diff: logs/378-break-5a-diff.log SHA-256 bd846e84c6e98b963ec835ffd2b6c980a5ff9ff1db4f939437ffdc29cf3726f7. Test: logs/382-break-5a-architecture.log SHA-256 184a46b4ee31cca0c367886d5d97c4493a4b30b12b7747329500f42b3f615867. Restore: logs/386-break-5a-restore.log SHA-256 27101ef6831c782356c0aef49fc42474f91edc6ee15ee32c3cd80992f626fea5.
- 5b. injected harness edge fails item 13. Diff: logs/387-break-5b-diff.log SHA-256 5a3e32d9a49d94b4786458d55779635916c1ab7b9b3b87b40101084a3a54b163. Test: logs/391-break-5b-test.log SHA-256 fc085a2b67ba07d1e7f528b68bcbe5e3d5b16c163b5498c3a7617902c8a21187. Restore: logs/392-break-5b-restore.log SHA-256 54bdd6a1d6ca7807836015bff15f3a8de0af77267a6e290d9dec20843a692923.
- 5c. macOS product-version and build outputs exchanged. Diff: logs/393-break-5c-diff.log SHA-256 0bcbef10e18c044e5395d993c52e3a16befb83faee377159f3f11a97c8bbcb9a. Test: logs/397-break-5c-test.log SHA-256 7f05421b34c0172d6b880dc73a0987ecd42aefe0bdc7436cf26d2b8e8e707f53. Restore: logs/398-break-5c-restore.log SHA-256 d6bc26e429ebf2cb7a0567ebcae112b8abbb079d404598795eba38a9751dc6e8.
- 5d. VERSION used in place of VERSION_ID. Diff: logs/399-break-5d-diff.log SHA-256 5ed1fd082011dda01f76af2e36616f8ffe9a6fee6e396381e96daf524330542a. Test: logs/403-break-5d-test.log SHA-256 c9ca01c22c1a68b801c475e858f170b883c889bd27e3e2fe6f03d8cc2055a6a4. Restore: logs/404-break-5d-restore.log SHA-256 c55db6a7da8b290da0e8786a2bd2cf2c2ebad8aac7afe070dd21b60f880e5a83.
- 5e. unsupported platform follows the Darwin branch. Diff: logs/405-break-5e-diff.log SHA-256 80bcebd571e3a0f359ee03c52eb2de587bce032033960f78eefdc3f9d8cd6feb. Test: logs/409-break-5e-test.log SHA-256 bb6e4cf606720da8fe9a7249b4b8fdb7b6ddc923ed5fe9f2962544feae4dd079. Restore: logs/410-break-5e-restore.log SHA-256 43ae5bad647db4e0892a566415ac4f8df0759649245cd862c68c5281e97cb81f.
- 5f. missing TERM names the wrong component. Diff: logs/411-break-5f-diff.log SHA-256 5bc2ca07a22e0dafce8945b3921ceec1cf6e13f2f00ca99d8bb1416fb6442efb. Test: logs/415-break-5f-test.log SHA-256 00017a01f5ffa4c41a79e4a720cc0a86a18d37ec3e90ecc737e1e7841e48655d. Restore: logs/416-break-5f-restore.log SHA-256 5cb3d45563576c1b1bdee20a1c712c6c096e918452094beee90ba44733070d95.
- 5g. missing binary digest comparison reaches the disposable settings refusal before preflight. Diff: logs/417-break-5g-diff.log SHA-256 319012851c9c61bf1ed5230518770e7693247f2aca7fd6fdbddca13a5cfb8b9c. Test: logs/421-break-5g-test.log SHA-256 669da6c50cde67efd6434007fc087d50727f8e3ee529c37db62c9ffc85df40dd. Restore: logs/422-break-5g-restore.log SHA-256 0d70dd0918d8ec5f5f3e10b758f9b85be29ae27fe2ac17c8a7fd1ac150f16d24.
- 5h. 24 typed refusal assertions detect changed codes with the refusals intact. Diff: logs/423-break-5h-diff.log SHA-256 59c737521d14a2ba5e069f0879e0e24f10c55286abc5d03b935abaa32d82898f. Test: logs/427-break-5h-test.log SHA-256 bdca99f1f8291f5eafa558da7414139177fee31ca51b91e1936e55f6d0fb00a6. Restore: logs/428-break-5h-restore.log SHA-256 676e02e659a4234bf382e85d9bca2b300e180d4d332e07fe68ec55eb6a9e5e5c.

The interrupted B24.1 check is recorded in logs 075–085 and 139. The repeated check of logs 158–211 passed 90 tests before the new item 1 test was added. The scoped 5g case was stopped by the disposable managed settings before preflight.

## Evidence and scope

- docs/verification/phase-3b-m6-build-log.md SHA-256 40ec83c6c590777a59a5d02414f917095d624a0d96b931a310af30e5e4a6316b
- docs/verification/phase-3b-m6-evidence.md SHA-256 6346f7709ea408722a8d26d865a2cfece5b98e09f42875136b840ea7d6b931e7

- evidence/SHA256.txt SHA-256 2348cf8ee09409c81f1ef93c48b694a5369cf755785c3846d0477aee5766119f
- evidence/close-active-drains.json SHA-256 113cf9de9d7bf747e4dc6c1598ffb014e8776f12e8fbefa0e79ea6bb8672572c
- evidence/terminator-iterator-close.json SHA-256 ea628f5aa84cf0d346c349dd0b73e3f4f17937e8dbde5394ee97830dbdc194e1
- evidence/terminator-stream-rejection.json SHA-256 2bdccce1a853c9ee29bbd50c233f94161645c8cd51722bdf4878c2d86b5cfd5e

The evidence records stand-in executions and offline refusals. Every test invocation of start ended before pure preflight. The existing TUI timer scan limitation, relative package-source imports, host group reporting and deferred generator return are described in the packet. The candidate's Track 4 live evidence is M7 work under Phase 3B design §5.

## Rulings and deviations

- First halt report, SHA-256 3c98ae82d4b40dfe45086108152f8987542d0ddfe4b70b9b55d5199ff4bd3d59. DEC-20261212-01 supplied authority for host-facts.ts and the exact record selection rule and had the B24 item 1 check repeated.
- Second halt report, SHA-256 b599371448d1342460c39df174502751fc978283f76a1de6a64e431c40929873. Log 215 stopped at an unexplained readlink failure. The successful diagnostic in log 235 and per-step runtime audit were added by the second resume message.
- Third halt report, SHA-256 b04c4cc125622629b9ece3096ab8649d071e4b3bb58e1799f6d5345549e0f80e. Addendum 3 authorized the exact malformed-host test and observer changes, three expected assertion failures under break 2a, and the successful pre-R2 suite.
- Fourth halt report, SHA-256 0137db10134e617ed6b90418f614e921c9c68614626b8d9496776e5e5f0c1b9d. Log 436 recorded the reader-guard mismatch and ENOTCONN on unchanged pre-activation rollback. Addendum 4 B1 amended only the exact caller expectation at line 935. Its isolated test had 36 pass and 0 fail. B3 measured 0 failed runs out of 20. B6 carries the existing rollback race to the M7 act.
- DEC-20261129-01 B11 items 1 and 3 governed correction placement and the combined logged load waits. The R4 phase-literal type correction is commit 1022986a0cd9035b2c7cbcaff5076116770de9cb. Before the candidate, the R6 test fixture was corrected for the process boundary and record horizon, and the structural scan admitted exactly the existing preflight seam edge. Logs 360, 362–367, 370 and 374 record those checks.
- B11 item 4 governed the restored breaks and the recorded exclusion of the interrupted B24.1 check. The complete repeated check ran 17 existing files and identified the need for the new late-launch assertion. Break 5h covers the remaining typed errors. All 15 completed mutations reached their targets and were restored. No breaks were declined.
- B11 item 5 records the incomplete patch and shell-wrapper logs while retaining their original bytes. The frozen install mode change was restored each time. B16 extends the H3 one-bound timer ruling and the associated import and name scans. There is no new module stand-in or golden change.
- The signed fourth resume message quote has observed SHA-256 3064be8061671ce5b816120848bb3ad8ba29c166317320bf430ca6984c616576. Addendum 4 is identified by the Founder-supplied SHA-256 ae43e5da5d5429f2f7cbae6997ec8891c03a4738c210c6c9f5e5d181d4a50f8e.

The originating rollback failure remains in log 436. No test modified the rollback path. Addendum 4 B4 required a fresh zero-failure full run and gates; both succeeded.

## Review and delivery

This PR stays a draft. The Founder performs the B17 session check, publishes the draft and runs B31 on both certification hosts. Tier-2 review and transfer of the delivery record follow the governing act. Live certification and merge are outside this slice.

Role-Id: builder
Actor-Id: session:codex/3b-m6-r1
Execution-Surface: codex
