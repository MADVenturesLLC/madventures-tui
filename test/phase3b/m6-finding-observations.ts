import { readFileSync, realpathSync } from "node:fs";
import { fileURLToPath } from "node:url";
import { createInProcessBrokerClient, createLiveFounderClient } from "../../packages/broker/src/in-process-client";
import { spawnPtyHost, type PtyHostHandle } from "../../packages/broker/src/pty-host-supervisor";
import { terminateLiveGovernedProcesses } from "../../packages/supervisor/src/build";
import { ledgerRows, privateBroker } from "./h3-broker";
import { privateFixture } from "./h3-fixture";
import { M6_CLOSE_CEILING_MS } from "./m6-close-observation";
import { startPrivateProcess } from "./m6-termination-observation";

async function observeTermination(handle: PtyHostHandle) {
  const started = performance.now();
  let timer: ReturnType<typeof setTimeout> | undefined;
  try {
    const outcome = await Promise.race([
      terminateLiveGovernedProcesses([{ executionId: "builder", hostPid: handle.hostPid, handle }], []).then(
        () => "returned",
        (error: unknown) => error instanceof Error ? error.message : "unexpected rejection",
      ),
      new Promise<"ceiling">(resolve => {
        timer = setTimeout(() => resolve("ceiling"), M6_CLOSE_CEILING_MS);
      }),
    ]);
    return { outcome, elapsed: performance.now() - started };
  } finally {
    clearTimeout(timer);
  }
}

export async function observeLateLaunchedGroup() {
  const fixture = privateFixture();
  const firstKill = Promise.withResolvers<void>();
  const order: string[] = [];
  try {
    const owner = await startPrivateProcess(fixture);
    try {
      const { pid } = owner;
      const handle: PtyHostHandle = {
        hostPid: pid,
        async *facts() {
          await firstKill.promise;
          order.push("launched");
          yield { kind: "launched", hostPid: pid, childPid: pid, pgid: pid, executionId: "builder" };
          owner.closeInput();
          await owner.exited;
        },
        send() { throw new Error("Synthetic initial escalation failure."); },
        closeStdin() {},
        killPgid() {
          order.push("killPgid");
          firstKill.resolve();
        },
      };
      return { ...await observeTermination(handle), order };
    } finally {
      firstKill.resolve();
      await owner.dispose();
    }
  } finally {
    fixture.dispose();
  }
}

export async function observeThrowingSecondEscalation() {
  const fixture = privateFixture();
  const releaseDrain = Promise.withResolvers<void>();
  const drainEnded = Promise.withResolvers<void>();
  const order: string[] = [];
  try {
    const executable = realpathSync(process.execPath);
    const sha256 = new Bun.CryptoHasher("sha256").update(readFileSync(executable)).digest("hex");
    const handle = spawnPtyHost({
      path: executable, sha256, argv: ["--no-env-file", fileURLToPath(new URL("./m6-process.ts", import.meta.url))],
      env: fixture.env, executionId: "builder",
    });
    const facts = handle.facts;
    const closeStdin = handle.closeStdin;
    let drainStarted = false;
    let kills = 0;
    try {
      for await (const fact of facts()) {
        if (fact.kind === "ready") break;
      }
      handle.facts = async function* () {
        drainStarted = true;
        try {
          yield* facts();
          await releaseDrain.promise;
        } finally {
          drainEnded.resolve();
        }
      };
      handle.closeStdin = () => { order.push("closeStdin"); closeStdin(); };
      handle.killPgid = () => {
        order.push("killPgid");
        if (++kills === 1) throw new Error("Synthetic second escalation failure.");
      };
      return { ...await observeTermination(handle), order };
    } finally {
      closeStdin();
      releaseDrain.resolve();
      if (drainStarted) await drainEnded.promise;
    }
  } finally {
    fixture.dispose();
  }
}

export async function observePausedPtyRefusal(kind: "in-process" | "live") {
  const fixture = privateFixture();
  const frames: string[] = [];
  try {
    const { broker, ledger, client } = await privateBroker(fixture.root, async () => {});
    const caller = kind === "in-process"
      ? createInProcessBrokerClient(broker, { kind: "founder_tui" })
      : createLiveFounderClient(broker, new Map([["builder", async command => {
        frames.push(command.kind);
        return true;
      }]])).client;
    try {
      const observations = [];
      for (const phase of ["active", "paused"] as const) {
        if (phase === "paused") await broker.pause("offline-pause");
        const before = await caller.getSnapshot();
        const rows = ledgerRows(ledger);
        const result = await caller.request({
          kind: "pty_terminate", commandId: "offline-" + phase, sessionId: before.sessionId,
          executionId: "builder", reason: "founder_request",
        });
        observations.push({
          phaseBefore: before.phase, phaseAfter: (await caller.getSnapshot()).phase,
          unchangedRows: JSON.stringify(rows) === JSON.stringify(ledgerRows(ledger)),
          frames: [...frames], result,
        });
      }
      return observations;
    } finally {
      try { await caller.close(); } finally {
        try { await client.close(); } finally { ledger.close(); }
      }
    }
  } finally {
    fixture.dispose();
  }
}
