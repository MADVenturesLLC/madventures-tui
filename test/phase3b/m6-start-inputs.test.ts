import { expect, test } from "bun:test";
import { observeStartInput, startFlags, type StartCase } from "./m6-start-fixture";

function refused(scenario: StartCase, error: string, component: string): void {
  const outcome = observeStartInput(scenario);
  expect(outcome).toEqual({
    result: { exitCode: 78, stdout: JSON.stringify({ ok: false, error, component }), stderr: "" },
    unexpectedSpawns: 0, pathsChanged: false, runtimeCreated: false, socketCreated: false,
  });
}

for (const flag of startFlags) {
  test(`start refuses missing --${flag} before preflight`, () => {
    refused({ kind: "missing", flag }, "start_argument_missing", flag);
  }, 8000);
  test(`start refuses malformed --${flag} before preflight`, () => {
    refused({ kind: "malformed", flag }, "start_argument_invalid", flag);
  }, 8000);
  if (flag !== "envelope") test(`start refuses a file as --${flag} before preflight`, () => {
    refused({ kind: "not-folder", flag }, "start_folder_invalid", flag);
  }, 8000);
}

test("start refuses a missing envelope file before preflight", () => {
  refused({ kind: "missing-envelope" }, "start_envelope_invalid", "envelope");
}, 8000);

test("start refuses a malformed envelope before preflight", () => {
  refused({ kind: "invalid-envelope" }, "start_envelope_invalid", "envelope");
}, 8000);

test("start refuses a missing TERM before composition", () => {
  refused({ kind: "missing-term" }, "start_host_facts_unavailable", "term");
}, 8000);

test("start refuses an unresolved surface executable before composition", () => {
  refused({ kind: "no-executable" }, "start_executable_unresolved", "claude-code.executable");
}, 8000);

test("start refuses an empty capability store before composition", () => {
  refused({ kind: "no-record" }, "start_capability_record_unavailable", "claude-code.capability-record");
}, 8000);

test("start refuses a capability record for a different binary before composition", () => {
  refused({ kind: "mismatched-record" }, process.platform === "linux" ? "start_capability_record_unavailable" : "start_capability_record_mismatch",
    "claude-code.capability-record");
}, 8000);
