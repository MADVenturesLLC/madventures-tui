import { expect, test } from "bun:test";
import { readFileSync } from "node:fs";
import { join } from "node:path";
import * as ts from "typescript";
import { closeActive } from "../../apps/madbridge/src/tui/live/composition";
import { HostFactError, observeHostFacts } from "../../apps/madbridge/src/commands/host-facts";
import type { PtyHostHandle } from "../../packages/broker/src/pty-host-supervisor";
import { terminateLiveGovernedProcesses } from "../../packages/supervisor/src/build";
import { privateFixture } from "./h3-fixture";
import { startPrivateProcess } from "./m6-termination-observation";
import { observeStartInput } from "./m6-start-fixture";

test("closeActive reports both drains in host order after release", async () => {
  const first = new Error("builder drain"), second = new Error("reviewer drain");
  const order: string[] = [];
  const state = {
    hosts: [first, second].map(error => ({
      handle: {
        async *facts() {
          if (error === first) await Bun.sleep(1);
          order.push(error.message);
          throw error;
        },
      },
    })),
    adapters: ["builder", "reviewer"].map(name => ({
      async disconnect() { await Promise.resolve(); order.push(name); },
    })),
    client: {
      async getSnapshot() { return { phase: "closed" }; },
      async close() { order.push("client"); },
    },
    ledger: { close() { order.push("ledger"); } },
  };
  const failure: unknown = await closeActive(state as unknown as Parameters<typeof closeActive>[0])
    .catch(error => { order.push("rejected"); return error; });
  expect(order).toEqual(["reviewer drain", "builder drain", "builder", "reviewer", "client", "ledger", "rejected"]);
  expect(failure).toBeInstanceOf(AggregateError);
  if (!(failure instanceof AggregateError)) throw new Error("missing aggregate");
  expect(failure.message).toBe("host fact drains failed");
  expect(failure.errors).toHaveLength(2);
  expect(failure.errors[0]).toBe(first);
  expect(failure.errors[1]).toBe(second);
});

test("bypass closes stdin before group kill", async () => {
  const fixture = privateFixture();
  try {
    const owner = await startPrivateProcess(fixture);
    try {
      const order: string[] = [];
      const handle: PtyHostHandle = {
        hostPid: owner.pid,
        async *facts() {},
        send() { order.push("send"); throw new Error("initial escalation refused"); },
        closeStdin() { order.push("closeStdin"); },
        killPgid() { order.push("killPgid"); },
      };
      const result = terminateLiveGovernedProcesses(
        [{ executionId: "builder", hostPid: owner.pid, handle }], [],
      ).catch((error: unknown) => error);
      owner.closeInput();
      await owner.exited;
      expect(await result).toBeInstanceOf(AggregateError);
      expect(order).toEqual(["send", "closeStdin", "killPgid"]);
    } finally { await owner.dispose(); }
  } finally { fixture.dispose(); }
}, 10_000);

test("containment consumes rejected iterator return", () => {
  const fixture = privateFixture();
  try {
    const child = Bun.spawnSync([process.execPath, "--no-env-file", join(import.meta.dir, "m6-return-child.ts")], {
      cwd: fixture.work, env: fixture.env, stdout: "pipe", stderr: "pipe", timeout: 9000,
    });
    expect(child.exitCode).toBe(0);
    const result = JSON.parse(child.stdout.toString());
    expect(result.message).toBe("live host containment incomplete");
    expect(result.alive).toBe(true);
    expect(result.reads).toBe(1);
    expect(result.returns).toBe(1);
    expect(result.unhandled).toBe(0);
    expect(child.stderr.length).toBe(0);
  } finally { fixture.dispose(); }
}, 12_000);

test("start reads only the approved environment member", () => {
  const source = readFileSync(new URL("../../apps/madbridge/src/commands/start.ts", import.meta.url), "utf8");
  const tree = ts.createSourceFile("start.ts", source, ts.ScriptTarget.Latest, true);
  const uses: string[] = [];
  function visit(node: ts.Node): void {
    if (ts.isIdentifier(node) && node.text === "process") {
      const access = node.parent;
      if (!ts.isPropertyAccessExpression(access) || access.expression !== node) throw new Error("indirect process access");
      if (access.name.text === "env") {
        const binding = access.parent;
        if (!ts.isVariableDeclaration(binding) || binding.initializer !== access || !ts.isIdentifier(binding.name)
          || binding.name.text !== "ambient") throw new Error("unexpected environment binding");
        uses.push("environment");
      }
    }
    if (ts.isIdentifier(node) && node.text === "ambient") {
      const parent = node.parent;
      if (ts.isVariableDeclaration(parent) && parent.name === node) uses.push("binding");
      else if (ts.isPropertyAccessExpression(parent) && parent.expression === node) uses.push(parent.name.text);
      else if (ts.isCallExpression(parent) && parent.expression.getText(tree) === "observeHostFacts"
        && parent.arguments[1] === node) uses.push("host");
      else if (ts.isShorthandPropertyAssignment(parent) && !parent.objectAssignmentInitializer) {
        const field = parent.parent.parent;
        const call = field.parent.parent;
        if (!ts.isPropertyAssignment(field) || field.name.getText(tree) !== "preflight"
          || !ts.isCallExpression(call) || call.expression.getText(tree) !== "composeLiveSession"
          || call.arguments[0] !== field.parent) throw new Error("unexpected environment destination");
        uses.push("composition");
      } else throw new Error("computed or indirect environment use");
    }
    ts.forEachChild(node, visit);
  }
  visit(tree);
  expect(uses).toEqual(["binding", "environment", "MADV_STORAGE_DIR", "host", "composition"]);
});

test("host facts reject missing and empty SHELL", () => {
  for (const environment of [{ TERM: "synthetic" }, { TERM: "synthetic", SHELL: "" }]) {
    let failure: unknown;
    try { observeHostFacts(process.platform, environment); } catch (error) { failure = error; }
    expect(failure).toBeInstanceOf(HostFactError);
    expect(failure).toMatchObject({ field: "shell" });
  }
});

test("start refuses missing SHELL before composition", () => {
  const outcome = observeStartInput({ kind: "missing-shell" });
  expect(outcome).toEqual({
    result: {
      exitCode: 78, stdout: JSON.stringify({ ok: false, error: "start_host_facts_unavailable", component: "shell" }),
      stderr: "",
    },
    unexpectedSpawns: 0, pathsChanged: false, runtimeCreated: false, socketCreated: false,
  });
}, 8000);
