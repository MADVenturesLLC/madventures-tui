import { setImmediate as nextTurn } from "node:timers/promises";
import type { HostFactFrame } from "../../packages/broker/src/pty-host-protocol";
import type { PtyHostHandle } from "../../packages/broker/src/pty-host-supervisor";
import { terminateLiveGovernedProcesses } from "../../packages/supervisor/src/build";
import { privateFixture } from "./h3-fixture";
import { startPrivateProcess } from "./m6-termination-observation";

const fixture = privateFixture();
let unhandled = 0;
const record = () => { unhandled++; };
process.on("unhandledRejection", record);
try {
  const owner = await startPrivateProcess(fixture);
  const pending = Promise.withResolvers<IteratorResult<HostFactFrame>>();
  try {
    let reads = 0, returns = 0;
    const facts = {
      [Symbol.asyncIterator]() { return this; },
      next() { reads++; return pending.promise; },
      return() { returns++; return Promise.reject(new Error("synthetic close rejection")); },
    };
    const handle: PtyHostHandle = {
      hostPid: owner.pid,
      facts: () => facts,
      send() { throw new Error("initial escalation refused"); },
      closeStdin() {},
      killPgid() {},
    };
    const error: unknown = await terminateLiveGovernedProcesses(
      [{ executionId: "builder", handle, hostPid: owner.pid }], [],
    ).catch(reason => reason);
    const alive = process.kill(owner.pid, 0);
    await nextTurn();
    await nextTurn();
    process.stdout.write(JSON.stringify({
      alive, reads, returns, unhandled, message: error instanceof Error ? error.message : null,
    }));
  } finally {
    pending.resolve({ done: true, value: undefined });
    await owner.dispose();
  }
} finally {
  process.off("unhandledRejection", record);
  fixture.dispose();
}
