import { readFileSync, renameSync, writeFileSync } from "node:fs";
import { join } from "node:path";
import type { BuildResult } from "../../packages/supervisor/src/index";
import { MalformedFrameError } from "../../packages/broker/src/pty-host-protocol";
import { unsafeTestOnlyInjectHostOutput } from "../../packages/broker/src/pty-host-supervisor";
import type { Surface } from "./end-stand-in";
import { observed, openTransport } from "./transport";

export const malformedFacts = {
  payload: Uint8Array.of(0, 0, 0, 2, 1, 1),
  unknown: Uint8Array.of(0, 0, 0, 1, 255),
};

// After handover reportFailure exposes the cause. Identify the additional
// private parser reason from the stop call which actually reported it.
function madvReasonAtCall(): string | null {
  const source = readFileSync(new URL("../../packages/adapter-madv-surface/src/live.ts", import.meta.url), "utf8").split("\n");
  for (const site of (new Error().stack ?? "").matchAll(/packages\/adapter-madv-surface\/src\/live\.ts:(\d+):\d+/g)) {
    const line = source[Number(site[1]) - 1];
    const match = line?.match(/catch\s*\{\s*stop\("identity_mismatch",\s*"([^"]+)"/);
    if (match) return match[1]!;
  }
  return null;
}

export async function malformedObservation(surface: Surface, fault: keyof typeof malformedFacts) {
  const failure: { parserReason: string | null; decodeError: string | null } = { parserReason: null, decodeError: null };
  const t = await openTransport(surface, (name, cause) => {
    if (name === "madv-surface" && cause === "identity_mismatch") failure.parserReason = madvReasonAtCall();
  });
  const host = t.build.state.hosts.find(h => h.executionId === t.writer.execution_id)!;
  const frames: number[][] = [];
  const receiving = (async () => {
    for await (const frame of t.client.output(t.writer.execution_id)) frames.push([...frame.bytes]);
  })();

  let observing = true;
  async function observeHostFault() {
    // This fresh transport has issued no resize. Its first acknowledgement
    // marks a complete fact after the positive control; the second command
    // wakes the next read without generating any client output.
    const resize = { kind: "resize", cols: 80, rows: 24 } as const;
    let armed = false;
    host.handle.send(resize);
    try {
      for await (const fact of host.handle.facts()) {
        if (!observing) return;
        if (fact.kind !== "ack" || fact.ofKind !== "resize") continue;
        if (armed) return; // Both acks decoded: the fixture did not reject.
        unsafeTestOnlyInjectHostOutput(host.handle, malformedFacts[fault]);
        armed = true;
        host.handle.send(resize);
      }
    } catch (error) {
      if (!armed || !(error instanceof MalformedFrameError)) throw error;
      failure.decodeError = error.name + ": " + error.message;
      await interruptionSettled.promise;
    }
  }

  async function closeAndDrain(build: BuildResult) {
    if (!build.ok) throw new Error("expected active fixture");
    const state = build.state;
    if ((await t.client.getSnapshot()).phase === "active") await state.broker!.founderClose("offline-close");
    try {
      for (const entry of state.hosts) {
        try {
          for await (const _ of entry.handle.facts()) {}
        } catch (error) {
          if (entry !== host || !(error instanceof MalformedFrameError)) throw error;
        }
      }
      await observed(() => {
        try { process.kill(host.hostPid, 0); return false; }
        catch (error) { if ((error as NodeJS.ErrnoException).code === "ESRCH") return true; throw error; }
      });
    } finally {
      for (const adapter of state.adapters) await adapter.disconnect();
      await t.client.close();
      await receiving;
      state.ledger!.close();
    }
  }

  let active = "", endPhase = "", cause: string | null = null;
  let interruptions: string[] = [];
  let eventTypes: string[] = [];
  let watchdog: ReturnType<typeof setTimeout> | undefined;
  const interruptionSettled = Promise.withResolvers<void>();
  const broker = t.build.state.broker!;
  const brokerPrototype = Object.getPrototypeOf(broker) as typeof broker;
  const interrupt = brokerPrototype.interrupt;
  brokerPrototype.interrupt = async function (...args) {
    const matches = args[0] === "identity_mismatch" && args[5] === host.executionId
      && this.snapshotProjectionInput().lifecycle.sessionId === t.build.state.sessionId;
    try {
      await interrupt.apply(this, args);
    } finally {
      // A resolve includes the durable closed row; a rejection has already
      // returned from the terminator after recording the closing prefix.
      if (matches) interruptionSettled.resolve();
    }
  };
  try {
    active = (await t.client.getSnapshot()).phase;
    // Publish the complete marker before the stand-in can open its file.
    const marker = join(t.root, surface + "-output-1");
    writeFileSync(marker + ".tmp", " \t");
    renameSync(marker + ".tmp", marker);
    await observed(() => frames.some(bytes => bytes.length === 2 && bytes[0] === 32 && bytes[1] === 9));
    const deadline = new Promise<never>((_, reject) => {
      watchdog = setTimeout(() => reject(new Error("malformed host observation deadline")), 1700);
    });
    await Promise.race([observeHostFault(), deadline]);
    endPhase = (await t.client.getSnapshot()).phase;
    cause = t.failures.find(item => item.startsWith(surface + " ")) ?? null;
    const events = t.build.state.ledger!.readAfter(0).map(row => JSON.parse(row.event_json));
    eventTypes = events.map(row => String(row.event_type));
    interruptions = events
      .filter(row => row.event_type === "session_interrupted").map(row => String(row.reason_code));
  } finally {
    observing = false;
    clearTimeout(watchdog);
    brokerPrototype.interrupt = interrupt;
    await t.close(closeAndDrain);
  }
  return { surface, fault, active, endPhase, ...failure, cause, interruptions, frames, eventTypes };
}
