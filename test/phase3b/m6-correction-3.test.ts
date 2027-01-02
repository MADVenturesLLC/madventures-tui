import { expect, test } from "bun:test";
import { writeFileSync } from "node:fs";
import { join } from "node:path";
import { spawnPtyHost } from "../../packages/broker/src/pty-host-supervisor";
import { offlineStart } from "./offline";
import { runOfflineScenario } from "./scenarios";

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
