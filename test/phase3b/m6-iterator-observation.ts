import type { PtyHostHandle } from "../../packages/broker/src/pty-host-supervisor";
import type { HostFactFrame } from "../../packages/broker/src/pty-host-protocol";
import { terminateLiveGovernedProcesses } from "../../packages/supervisor/src/build";
import { privateFixture } from "./h3-fixture";
import { M6_CLOSE_CEILING_MS } from "./m6-close-observation";
import { startPrivateProcess } from "./m6-termination-observation";

export async function observeBoundedIteratorClose() {
  const fixture = privateFixture();
  const read = Promise.withResolvers<IteratorResult<HostFactFrame>>();
  const close = Promise.withResolvers<IteratorResult<HostFactFrame>>();
  let timer: ReturnType<typeof setTimeout> | undefined;
  try {
    const owner = await startPrivateProcess(fixture);
    try {
      let iterators = 0;
      const requestedAt: number[] = [];
      const started = performance.now();
      const facts = {
        [Symbol.asyncIterator]() { iterators++; return this; },
        next() { return read.promise; },
        return() {
          requestedAt.push(performance.now() - started);
          return close.promise;
        },
      };
      const handle: PtyHostHandle = {
        hostPid: owner.pid,
        facts() { return facts; },
        send() { throw new Error("Synthetic initial escalation failure."); },
        closeStdin() {},
        killPgid() {},
      };
      const termination = terminateLiveGovernedProcesses(
        [{ executionId: "builder", hostPid: owner.pid, handle }], [],
      ).then(
        () => "returned",
        (error: unknown) => error instanceof Error ? error.message : "unexpected rejection",
      );
      const outcome = await Promise.race([termination, new Promise<"ceiling">(resolve => {
        timer = setTimeout(() => resolve("ceiling"), M6_CLOSE_CEILING_MS);
      })]);
      const elapsed = performance.now() - started;
      const processAlive = process.kill(owner.pid, 0);
      return { outcome, iterators, requestedAt: [...requestedAt], elapsed, processAlive };
    } finally {
      read.resolve({ done: true, value: undefined });
      close.resolve({ done: true, value: undefined });
      await owner.dispose();
    }
  } finally {
    clearTimeout(timer);
    fixture.dispose();
  }
}
