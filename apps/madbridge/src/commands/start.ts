import { accessSync, closeSync, constants, fstatSync, openSync, readFileSync, realpathSync, statSync } from "node:fs";
import { userInfo } from "node:os";
import { isAbsolute, join, resolve } from "node:path";
import { ADAPTER_REGISTRY, parseTaskEnvelope, type ObservedSurfaceFacts, type SurfaceId } from "@madventures/protocol";
import { proposeStorageRoot, readCapabilityRecords } from "@madventures/storage";
import { composeLiveSession } from "../tui/live/composition";
import { HostFactError, observeHostFacts } from "./host-facts";
import type { CommandFlags, CommandContext, CommandResult } from "./types";

const requiredFlags = ["envelope", "repository-root", "worktree", "working-directory", "config-folder", "managed-folder", "approved-path"] as const;
const folderFlags = ["repository-root", "worktree", "working-directory", "config-folder", "managed-folder"] as const;
type StartFailure = "start_argument_missing" | "start_argument_invalid" | "start_envelope_invalid" | "start_folder_invalid"
  | "start_host_facts_unavailable" | "start_executable_unresolved" | "start_capability_record_unavailable"
  | "start_capability_record_mismatch" | "start_storage_root_invalid" | "start_component_failed";

function cleanAbsolute(path: string): boolean {
  return isAbsolute(path) && resolve(path) === path && !path.includes("\0");
}

function readEnvelope(path: string) {
  const fd = openSync(path, constants.O_RDONLY | constants.O_NONBLOCK);
  try {
    if (!fstatSync(fd).isFile()) throw new Error("expected an envelope file");
    return parseTaskEnvelope(JSON.parse(readFileSync(fd, "utf8")));
  } finally { closeSync(fd); }
}

function directory(path: string): string {
  const target = realpathSync(path);
  if (!statSync(target).isDirectory()) throw new Error("expected a folder");
  accessSync(target, constants.R_OK | constants.X_OK);
  return target;
}

function executableDigest(approvedPath: string, executable: string): string | undefined {
  let found: string | undefined;
  for (const entry of approvedPath.split(":")) {
    try {
      const path = realpathSync(join(entry, executable));
      if (!isAbsolute(path) || !statSync(path).isFile()) continue;
      accessSync(path, constants.X_OK);
      found = path;
      break;
    } catch { /* Search only the approved PATH. */ }
  }
  if (found !== undefined) return new Bun.CryptoHasher("sha256").update(readFileSync(found)).digest("hex");
}

export async function startCommand(flags: CommandFlags, ctx: CommandContext): Promise<CommandResult> {
  const fail = (error: StartFailure, component: string, exitCode = 78): CommandResult => ctx.json
    ? { exitCode, stdout: JSON.stringify({ ok: false, error, component }), stderr: "" }
    : { exitCode, stdout: "", stderr: `Start failed (${error}): ${component}.\n` };
  const paths = new Map<string, string>();
  for (const key of requiredFlags) {
    if (!Object.hasOwn(flags, key)) return fail("start_argument_missing", key);
    const value = flags[key];
    if (typeof value !== "string" || !(key === "approved-path" ? value.split(":") : [value]).every(cleanAbsolute)) {
      return fail("start_argument_invalid", key);
    }
    paths.set(key, value);
  }
  const allowedFlags = new Set<string>([...requiredFlags, "json"]);
  if (Object.keys(flags).some(key => !allowedFlags.has(key)) || (Object.hasOwn(flags, "json") && flags.json !== true)) {
    return fail("start_argument_invalid", "options");
  }

  let envelope;
  try { envelope = readEnvelope(paths.get("envelope")!); }
  catch { return fail("start_envelope_invalid", "envelope"); }
  for (const key of folderFlags) {
    try { paths.set(key, directory(paths.get(key)!)); }
    catch { return fail("start_folder_invalid", key); }
  }
  const approvedPath = paths.get("approved-path")!;
  try { for (const entry of approvedPath.split(":")) directory(entry); }
  catch { return fail("start_folder_invalid", "approved-path"); }
  const repositoryRoot = paths.get("repository-root")!;
  const worktree = paths.get("worktree")!;
  const workingDirectory = paths.get("working-directory")!;
  const configFolder = paths.get("config-folder")!;
  const managedFolder = paths.get("managed-folder")!;

  const ambient = process.env;
  const storageRootOverride = ambient.MADV_STORAGE_DIR;
  let observed;
  let user;
  try {
    observed = observeHostFacts(process.platform, ambient);
    if (observed === undefined) return fail("start_host_facts_unavailable", "platform");
    user = userInfo();
  } catch (error) {
    return fail("start_host_facts_unavailable", error instanceof HostFactError ? error.field : "installation");
  }
  const { host, hostCapabilities } = observed;
  const now = new Date().toISOString();
  const binaryDigests = new Map<SurfaceId, string>();
  for (const { surface } of envelope.executions) {
    const registration = ADAPTER_REGISTRY.get(surface);
    let digest;
    try { if (registration) digest = executableDigest(approvedPath, registration.executable_name); }
    catch { /* An unreadable executable cannot supply its digest. */ }
    if (digest === undefined) return fail("start_executable_unresolved", `${surface}.executable`);
    binaryDigests.set(surface, digest);
  }

  let storageRoot;
  try {
    storageRoot = proposeStorageRoot(storageRootOverride === undefined ? {} : { MADV_STORAGE_DIR: storageRootOverride }, repositoryRoot, worktree);
    if (!cleanAbsolute(storageRoot)) return fail("start_storage_root_invalid", "storage-root");
  } catch { return fail("start_storage_root_invalid", "storage-root"); }
  const observedHostFacts: Partial<Record<SurfaceId, ObservedSurfaceFacts>> = {};
  for (const [surface, binary_sha256] of binaryDigests) {
    const component = `${surface}.capability-record`;
    try {
      const records = readCapabilityRecords(storageRoot, repositoryRoot, worktree, surface);
      const record = host.os_name === undefined ? records[0] : records.find(item =>
        item.binary_sha256 === binary_sha256 && item.host.os_name === host.os_name
        && item.host.os_version === host.os_version && item.host.kernel_release === host.kernel_release);
      if (record === undefined) return fail("start_capability_record_unavailable", component);
      if (record.binary_sha256 !== binary_sha256) return fail("start_capability_record_mismatch", component);
      observedHostFacts[surface] = { binary_sha256, cli_version: record.cli_version, host };
    } catch { return fail("start_capability_record_unavailable", component); }
  }

  const controller = new AbortController();
  const signal = controller.signal;
  const abort = () => controller.abort();
  process.once("SIGINT", abort);
  process.once("SIGTERM", abort);
  try {
    let uiDone: Promise<void> | undefined;
    const composed = await composeLiveSession({
      envelope, workingDirectory, configFolder, managedFolder,
      preflight: {
        repositoryRoot, worktree, ambient, hostCapabilities, observedHostFacts, now, signal,
        ...(storageRootOverride === undefined ? {} : { storageRootOverride }),
        installation: { installation_uid: user.uid, passwd_home: user.homedir, approved_path: approvedPath, claude_config_dir: configFolder },
        invocationArguments: ["start", ...Object.entries(flags).flatMap(([key, value]) =>
          typeof value === "string" ? [`--${key}`, value] : [`--${key}`])],
      },
      async present(client) {
        const { presentLiveSession } = await import("../tui/live/present");
        const ui = await presentLiveSession(client, signal);
        uiDone = ui.done;
      },
    }).catch(() => undefined);
    if (composed === undefined) return fail("start_component_failed", "composition", 1);
    if (composed.exitCode !== 0) {
      const { component, failure, surface, cause } = composed;
      const error = "start_component_failed";
      if (failure === undefined) return fail(error, component, 1);
      if (ctx.json) {
        const stdout = JSON.stringify({ ok: false, error, component, failure, surface, cause });
        return { exitCode: 1, stdout, stderr: "" };
      }
      const reason = [component, failure, surface, cause].filter(value => value !== undefined).join(", ");
      return fail(error, reason, 1);
    }
    try { await uiDone; }
    finally { await composed.close(); }
    return { exitCode: 0, stdout: "", stderr: "" };
  } catch { return fail("start_component_failed", "close", 1); }
  finally {
    process.removeListener("SIGINT", abort);
    process.removeListener("SIGTERM", abort);
  }
}
