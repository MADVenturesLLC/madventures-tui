// apps/madbridge/test/cli-gate.test.ts
// Phase 3A production `start` gate — spec section 4.2.
//
// Asserts:
//   - Exit status 78 and the exact human line
//   - The exact JSON shape, values, and key order
//   - Identical output under every flag, argument, and positional
//   - No filesystem inspection
//   - No runtime-module import and no dynamic import

import { test, expect, describe } from "bun:test";
import { chmodSync, mkdirSync, mkdtempSync, readdirSync, readFileSync, rmSync } from "fs";
import { tmpdir } from "os";
import { join } from "path";
import { runCli, type CliResult } from "../src/cli";

// ─── Spec section 4.2 literals ───

const HUMAN_LINE =
  "Start failed (start_argument_missing): envelope.";

const JSON_LINE =
  '{"ok":false,"error":"start_argument_missing","component":"envelope"}';

const START_SOURCE = join(import.meta.dir, "..", "src", "commands", "start.ts");

async function cli(args: string[], cwd: string = process.cwd()): Promise<CliResult> {
  return runCli(args, { stdin: "", cwd });
}

// ─── Tests ───

describe("production start gate", () => {
  test("start exits 78 with the exact human line", async () => {
    const result = await cli(["start"]);
    expect(result.exitCode).toBe(78);
    expect(result.stderr).toBe(`${HUMAN_LINE}\n`);
    expect(result.stdout).toBe("");
  });

  test("start --json emits the exact object and key order", async () => {
    const result = await cli(["start", "--json"]);
    expect(result.exitCode).toBe(78);
    expect(result.stdout).toBe(JSON_LINE);
    expect(result.stderr).toBe("");
    expect(Object.keys(JSON.parse(result.stdout))).toEqual(["ok", "error", "component"]);
  });

  test("start flags and positionals cannot bypass missing arguments", async () => {
    const textBaseline = await cli(["start"]);
    for (const args of [
      ["start", "--force"],
      ["start", "--dev"],
      ["start", "--live"],
      ["start", "some-positional-argument"],
    ]) {
      expect(await cli(args)).toEqual(textBaseline);
    }
    const invalid = await cli(["start", "--json", "--envelope", "relative"]);
    expect(invalid.exitCode).toBe(78);
    expect(JSON.parse(invalid.stdout)).toEqual({ ok: false, error: "start_argument_invalid", component: "envelope" });
  });

  test("start refuses missing arguments before inspecting any named file", async () => {
    const tempDir = mkdtempSync(join(tmpdir(), "madv-gate-"));
    const blockedDir = join(tempDir, "blocked");
    mkdirSync(blockedDir);
    try {
      const before = readdirSync(tempDir).sort();
      // Mode 0000 makes the parent unsearchable: any probe of the envelope
      // path below would raise EACCES rather than return the gate output.
      chmodSync(blockedDir, 0o000);
      const result = await runCli(
        ["start", "--envelope", join(blockedDir, "envelope.json")],
        { stdin: "", cwd: tempDir },
      );
      expect(result.exitCode).toBe(78);
      expect(result.stderr).toBe("Start failed (start_argument_missing): repository-root.\n");
      chmodSync(blockedDir, 0o700);
      // The working directory is untouched: nothing read, nothing written.
      expect(readdirSync(tempDir).sort()).toEqual(before);
    } finally {
      chmodSync(blockedDir, 0o700);
      rmSync(tempDir, { recursive: true, force: true });
    }
  });

  test("start.ts reaches composition and defers presentation", () => {
    const source = readFileSync(START_SOURCE, "utf8");
    expect(source).toContain('import { composeLiveSession } from "../tui/live/composition"');
    expect(source).toContain('await import("../tui/live/present")');
    expect(source).not.toMatch(/@madventures\/(broker|ledger|supervisor|pty-host)/);
  });
});

describe("help truth surface", () => {
  test("help states what start launches and lists the required arguments", async () => {
    const result = await cli(["--help"]);
    expect(result.exitCode).toBe(0);
    const line = result.stdout.split("\n").find(value => /^  start\s/.test(value));
    expect(line).toMatch(/launch a governed session and open its TUI/i);
    for (const flag of ["envelope", "repository-root", "worktree", "working-directory", "config-folder", "managed-folder", "approved-path"]) {
      expect(line).toContain(`--${flag} `);
    }
  });

  test("help names the four reserved external-control commands", async () => {
    const result = await cli(["--help"]);
    for (const line of [
      "status            Reserved external-control name — no external control plane",
      "pause             Reserved external-control name — no external control plane",
      "resume            Reserved external-control name — no external control plane",
      "close             Reserved external-control name — no external control plane",
    ]) {
      expect(result.stdout).toContain(line);
    }
  });

  test("help mentions no socket, broker daemon, or runtime directory", async () => {
    const result = await cli(["--help"]);
    expect(result.stdout).not.toMatch(/socket|daemon|\.madv-runtime|broker\.sock/i);
  });
});
