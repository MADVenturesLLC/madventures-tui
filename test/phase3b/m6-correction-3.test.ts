import { expect, spyOn, test } from "bun:test";
import { writeFileSync } from "node:fs";
import { join } from "node:path";
import { spawnPtyHost } from "../../packages/broker/src/pty-host-supervisor";
import { offlineStart } from "./offline";
import { runOfflineScenario } from "./scenarios";
import * as storage from "@madventures/storage";
import * as supervisor from "../../packages/supervisor/src/index";
import * as composition from "../../apps/madbridge/src/tui/live/composition";
import * as facts from "../../apps/madbridge/src/commands/host-facts";
import { startCommand } from "../../apps/madbridge/src/commands/start";
import { offlinePreflight } from "./preflight-input";

type Host = ReturnType<typeof spawnPtyHost>;
async function exercise(body: string, react: (host: Host, event: string, text: string) => void) {
  const f = offlineStart();
  try {
    const path = join(f.bin, "offline-child.js");
    const source = "#!" + process.execPath + " --no-env-file\n" +
      'import { closeSync, writeSync } from "node:fs";\n' + body;
    writeFileSync(path, source, { mode: 0o700 });
    const host = spawnPtyHost({ path, executionId: "offline-child", argv: [],
      env: { HOME: f.root, TMPDIR: f.temp, PATH: f.bin },
      sha256: new Bun.CryptoHasher("sha256").update(source).digest("hex") });
    const timer = setTimeout(() => host.closeStdin(), 3500);
    const events: string[] = [];
    let text = "", signal: string | null = null;
    try {
      for await (const fact of host.facts()) {
        if (fact.kind === "output") text += Buffer.from(fact.bytes).toString("latin1");
        if (fact.kind === "exited") { signal = fact.signal; host.closeStdin(); }
        const event = fact.kind === "ack" ? "ack " + fact.ofKind : fact.kind;
        events.push(event);
        react(host, event, text);
      }
      return { text, events, signal };
    } finally { clearTimeout(timer); host.closeStdin(); }
  } finally { f.dispose(); }
}

test("T2 both surfaces attest and reach presentation", async () => {
  const result = await runOfflineScenario("healthy");
  expect(result.code).toBe(0);
  expect(result.presented).toBe(true);
  expect(result.activated).toBe(true);
  for (const surface of ["claude-code", "madv-surface"]) expect(result.trace).toContain(surface + " result success");
}, 15000);

test("T3 a 100000 byte line arrives whole", async () => {
  const result = await exercise(`
    let size = 0;
    process.stdin.on("data", bytes => {
      size += bytes.length;
      if (bytes.includes(10)) {
        writeSync(1, String(size));
        process.exit(0);
      }
    });
    setTimeout(() => process.exit(2), 1500);
  `, (host, event) => {
    if (event === "ready") host.send({ kind: "input", bytes: new TextEncoder().encode("a".repeat(99999) + "\n") });
  });
  expect(result.text).toBe("100000");
});

test("T4 both streams precede drained and exited", async () => {
  const result = await exercise(`
    writeSync(1, "out");
    closeSync(1);
    await Bun.sleep(100);
    writeSync(2, "err");
  `, () => {});
  expect(result.text).toBe("outerr");
  expect(result.events.slice(-2)).toEqual(["drained", "exited"]);
});

test("T8 closed input contains the child without acknowledgement", async () => {
  const result = await exercise(`
    closeSync(0);
    writeSync(1, "closed");
    await Bun.sleep(1500);
  `, (host, event, text) => {
    if (event === "output" && text === "closed") host.send({ kind: "input", bytes: Uint8Array.of(65) });
  });
  expect(result.text).toBe("closed");
  expect(result.events).not.toContain("ack input");
  expect(result.events.slice(-2)).toEqual(["drained", "exited"]);
  expect(result.signal).toBe("SIGTERM");
});

test("T9 Claude stderr fails reattestation", async () => {
  const result = await runOfflineScenario("stderr");
  expect(result.code).toBe(1);
  expect(result.component).toBe("reattest");
  expect(result.detail).toEndWith(" surface=claude-code cause=attestation_malformed");
  expect(result.presented).toBe(false);
}, 15000);

test("T10 resize is silent and subsequent input arrives", async () => {
  const result = await exercise(`
    process.stdin.once("data", bytes => { writeSync(1, bytes); process.exit(0); });
  `, (host, event) => {
    if (event === "ready") host.send({ kind: "resize", cols: 91, rows: 21 });
    if (event === "ack resize") host.send({ kind: "input", bytes: Uint8Array.of(65, 10) });
  });
  expect(result.events).toContain("ack resize");
  expect(result.events).toContain("ack input");
  expect(result.text).toBe("A\n");
});

type Offline = ReturnType<typeof offlineStart>;
type Outcome = Awaited<ReturnType<typeof composition.composeLiveSession>>;

// Run composition only with fixed supervisor answers. Never launch a host
// through startCommand, even for the case built from an offline transcript.
async function composeFailure(f: Offline, input: supervisor.PreflightInput, detail?: string): Promise<Outcome> {
  const preflight = spyOn(supervisor, "runPurePreflight").mockResolvedValue(detail === undefined
    ? { ok: false, failure: "home_mismatch", detail: "private" }
    : { ok: true, plan: f.plan });
  const build = spyOn(supervisor, "runLiveTransactionalBuild").mockResolvedValue({
    ok: false, failedStep: "reattest", failure: "reattestation_failed",
    detail: detail ?? "", partialState: {} as supervisor.PartialBuildState,
  });
  const rollback = spyOn(supervisor, "rollbackBuild").mockImplementation(async () => ({
    sessionId: "offline", completedSteps: [], hostsKilled: 0, childrenKilled: 0,
    descriptorsClosed: 0, sessionDirRemoved: false, abortAppended: false,
  }));
  try {
    const result = await composition.composeLiveSession({
      envelope: f.envelope, preflight: input, workingDirectory: f.work,
      configFolder: f.config, managedFolder: f.managed, present() { throw new Error("unexpected presentation"); },
    });
    expect(preflight).toHaveBeenCalledTimes(1);
    expect(build).toHaveBeenCalledTimes(detail === undefined ? 0 : 1);
    return result;
  } finally {
    rollback.mockRestore();
    build.mockRestore();
    preflight.mockRestore();
  }
}

async function render(f: Offline, answer: Outcome) {
  const envelope = join(f.root, "envelope.json");
  writeFileSync(envelope, JSON.stringify(f.envelope));
  const flags = { envelope, "repository-root": f.work, worktree: f.work, "working-directory": f.work,
    "config-folder": f.config, "managed-folder": f.managed, "approved-path": f.bin };
  const host = spyOn(facts, "observeHostFacts").mockReturnValue({
    host: { os_name: "Linux", os_version: "synthetic", kernel_release: "synthetic" },
    hostCapabilities: { pty: true, processGroups: true, termination: true, timing: true },
  });
  const root = spyOn(storage, "proposeStorageRoot").mockReturnValue(f.storageRootOverride);
  const compose = spyOn(composition, "composeLiveSession").mockResolvedValue(answer);
  try {
    const human = await startCommand(flags, { json: false, stdin: "", cwd: f.work });
    const json = await startCommand({ ...flags, json: true }, { json: true, stdin: "", cwd: f.work });
    expect(compose.mock.calls.length).toBe(2);
    return { human, json };
  } finally {
    compose.mockRestore();
    root.mockRestore();
    host.mockRestore();
  }
}

function expected(component: string, failure?: string, surface?: string, cause?: string) {
  const error = "start_component_failed";
  const line = [component, failure, surface, cause].filter(Boolean).join(", ");
  return {
    human: { exitCode: 1, stdout: "", stderr: "Start failed (" + error + "): " + line + ".\n" },
    json: { exitCode: 1, stdout: JSON.stringify({ ok: false, error, component, failure, surface, cause }), stderr: "" },
  };
}

test("T11 start reports known failures in both forms", async () => {
  const f = offlineStart();
  try {
    const input = offlinePreflight(f);
    for (const [surface, cause] of [["claude-code", "attestation_malformed"], ["madv-surface", "provider_error"],
      ["madv-surface", "identity_mismatch"]] as const) {
      const result = await composeFailure(f, input, "step=reattest execution=private failure=reattestation_failed surface=" + surface + " cause=" + cause);
      expect(await render(f, result)).toEqual(expected("reattest", "reattestation_failed", surface, cause));
    }
    expect(await render(f, await composeFailure(f, input))).toEqual(expected("preflight", "home_mismatch"));
    expect(await render(f, { exitCode: 1, component: "present", detail: "private" })).toEqual(expected("present"));
  } finally { f.dispose(); }
});

test("T12 start excludes execution ids and invalid pairs", async () => {
  const offline = await runOfflineScenario("stderr");
  expect(offline.detail).toContain(" execution=builder ");
  const f = offlineStart();
  try {
    const input = offlinePreflight(f);
    const result = await render(f, await composeFailure(f, input, offline.detail));
    expect(result.human.stderr).not.toContain("builder");
    expect(result.json.stdout).not.toContain("builder");
    expect(result).toEqual(expected("reattest", "reattestation_failed", "claude-code", "attestation_malformed"));
    for (const suffix of [" surface=claude-code cause=private", " surface=claude-code cause=provider_error",
      " surface=madv-surface cause=attestation_malformed", " surface=unknown cause=child_exited", "",
      " surface=claude-code cause=child_exited extra"]) {
      const answer = await composeFailure(f, input, "step=reattest execution=private failure=reattestation_failed" + suffix);
      expect(await render(f, answer)).toEqual(expected("reattest", "reattestation_failed"));
    }
  } finally { f.dispose(); }
}, 15000);
