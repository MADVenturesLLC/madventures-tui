import { existsSync, readFileSync, renameSync, statSync, writeFileSync } from "node:fs";
import { dirname, join, resolve } from "node:path";
import { fileURLToPath } from "node:url";
import ts from "typescript";
import { spyOn } from "bun:test";
import * as supervisor from "../../packages/broker/src/pty-host-supervisor";
import { encodedLine } from "./dispatch-observation";
import { openTransport } from "./transport";

export function reachableFromCli() {
  const root = fileURLToPath(new URL("../../", import.meta.url));
  const aliases: Record<string, string[]> = JSON.parse(readFileSync(join(root, "tsconfig.json"), "utf8")).compilerOptions.paths;
  const pending = [join(root, "apps/madbridge/src/cli.ts")];
  const visited = new Set<string>();
  while (pending.length) {
    const path = pending.pop()!;
    if (visited.has(path)) continue;
    visited.add(path);
    const code = readFileSync(path, "utf8");
    for (const entry of ts.preProcessFile(code, true, true).importedFiles) {
      const spec = entry.fileName;
      const relative = spec.startsWith(".");
      const candidates = relative ? [resolve(dirname(path), spec)] : (aliases[spec] ?? []).map(p => resolve(root, p));
      for (const candidate of candidates) {
        if (!candidate.startsWith(root)) throw new Error("Import points outside checkout");
        const paths = [candidate, candidate + ".ts", candidate + ".tsx", join(candidate, "index.ts"), join(candidate, "index.tsx")];
        const found = paths.find(file => existsSync(file) && statSync(file).isFile());
        if (found) pending.push(found);
      }
    }
  }
  return [...visited].map(file => file.slice(root.length));
}

export async function observeSerializedCommands() {
  const t = await openTransport("claude-code");
  let restore = () => {};
  try {
    const host = t.build.state.hosts.find(item => item.executionId === t.writer.execution_id)!.handle;
    const wire = host.send;
    const writes: string[] = [];
    const order: string[] = [];
    const acknowledged = supervisor.sendAcknowledgedCommand;
    let answers = 0;
    // The host pump settles the bridge before it wakes fact subscribers.
    // Record that settlement in the actual bridge; count wire facts separately.
    const probe = spyOn(supervisor, "sendAcknowledgedCommand").mockImplementation(async (...args) => {
      const accepted = await acknowledged(...args);
      if (accepted && args[0] === host && args[2] === "input") order.push("answer " + ++answers);
      return accepted;
    });
    restore = () => { probe.mockRestore(); host.send = wire; };
    const firstSeen = Promise.withResolvers<void>();
    let held: Parameters<typeof wire>[0] | undefined;
    host.send = frame => {
      if (frame.kind === "input") {
        const label = JSON.parse(new TextDecoder().decode(frame.bytes)).message.content as string;
        writes.push(label);
        order.push("write " + label);
        if (label === "first") { held = frame; firstSeen.resolve(); return; }
      }
      wire(frame);
    };
    const subscribed = Promise.withResolvers<void>();
    const firstAck = Promise.withResolvers<void>();
    let seenAcks = 0;
    const observer = (async () => {
      let live = false;
      for await (const fact of host.facts()) {
        if (fact.kind === "output" && new TextDecoder().decode(fact.bytes).includes(" \t \t")) {
          live = true;
          subscribed.resolve();
        }
        if (live && fact.kind === "ack" && fact.ofKind === "input") {
          seenAcks++;
          if (seenAcks === 1) firstAck.resolve();
          if (seenAcks === 2) break;
        }
      }
    })();
    const marker = join(t.root, "claude-code-output-1");
    writeFileSync(marker + ".tmp", " \t \t");
    renameSync(marker + ".tmp", marker);
    await subscribed.promise;
    const snapshot = await t.client.getSnapshot();
    const submit = (word: string) => t.client.request({ kind: "pty_input", commandId: crypto.randomUUID(),
      sessionId: snapshot.sessionId, executionId: t.writer.execution_id, fencingToken: snapshot.fencingToken!,
      bytes: encodedLine("claude-code", word) });
    const first = submit("first");
    await firstSeen.promise;
    const second = submit("second");
    const beforeRelease = [...writes];
    if (!held) throw new Error("Expected first write");
    wire(held);
    const results = await Promise.all([first, second]);
    await firstAck.promise;
    if (results.every(result => result.ok)) await observer;
    // Teardown ends the observer on a mutated dispatch that omitted a write.
    return { beforeRelease, writes, accepted: results.map(result => result.ok), seenAcks, order };
  } finally { restore(); await t.close(); }
}
