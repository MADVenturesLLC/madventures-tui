# H3 offline hardening

Corrected head 890785108109294fb51302f39e736abdea27eb21

## Offline H3 delivery

DEC-20261201-01 and its Addendum 1 govern this slice. The binding base is af3099e187e8f87b9e751eade18f8641fd5ffd3c. The first-session head was 65883f2f137efc7eff2ea47bc0cee27975216d80.

- B21 places durable session_closed after governed host, child and group absence on the live path. Rejected containment keeps durable session_closing and the controls show NO RESULT on a rejected close. The composition close releases its resources through finally. The activate and present failure paths preserve their component-specific result.
- B22 refuses a legal PTY termination after legality with invariant_failure, preserving the command ID. The three client observations show no frame, ledger write or phase transition.
- B23 covers disconnected governance control words for false and null and the fixed reason on a confirmed close.
- B24 guards runtime-loader and lazy-import isolation, rejects hidden and mixed host identity fields, compares the entire binary hash and validates filename inputs from single reads.

## Copilot review 6145199039

- Comment 4765109352. Each host records throwing containment operations and makes its remaining attempts. The terminator waits for every host to settle and preserves the exact incomplete-containment error for bound failures.
- Comment 4765109315. Signal-zero liveness probes require a PID greater than zero and a process group greater than one. Item 2f authorizes group 0, group 1 and PID 0 in launched facts of privately spawned stand-ins. Those invalid identities can receive only signal-zero probes in the deliberate break.
- Comment 4765109171. An interruption already in interrupted or closing at entry holds the adapters, client and ledger through the drain and until the phase is closed, within one 5,000 ms deadline. The same AbortController cancels the deadline and paces consecutive snapshots at 10 ms under ruling 1 as amended. The Bun 1.4.2 child test finished in 74.79 ms. Removing cancellation kept the child alive past the 2,500 ms test limit.
- Comment 4765109238. The Founder’s ruling keeps B21 item 5, including both catches. Breaks 1f and 1g reconfirmed their assertions.

Corrections A, B and C are b6cf05934c09340159c6f84ccb426d0986b1c384, 20561e8031e7e5ca05debed7303783b30c6a03cd and 40e73d58b0f563404f121350e070e00c248015cc. The correction changed build.ts and its digest pin, composition.ts, the H3 test and fixture files shown below, and the evidence packet. The final commit appends the second session’s record to the build log.

## Changed paths

```text
M	apps/madbridge/src/tui/live/composition.ts
A	apps/madbridge/test/h3-governance.test.tsx
A	docs/verification/phase-3b-h3-build-log.md
A	docs/verification/phase-3b-h3-evidence.md
M	packages/broker/src/in-process-client.ts
M	packages/broker/test/in-process-client.test.ts
M	packages/protocol/src/capability-record.ts
A	packages/protocol/test/h3-capability-record.test.ts
A	packages/storage/test/h3-capability-store.test.ts
M	packages/supervisor/src/build.ts
A	packages/supervisor/test/h3-termination.test.ts
A	scripts/phase3b/h3-evidence.ts
M	test/phase3a/architecture-phase3a.test.ts
M	test/phase3a/harness-separation.test.ts
A	test/phase3b/h3-broker.ts
A	test/phase3b/h3-capability.ts
A	test/phase3b/h3-close-active.test.ts
A	test/phase3b/h3-close-active.ts
A	test/phase3b/h3-close-observation.ts
A	test/phase3b/h3-composition-child.ts
A	test/phase3b/h3-composition-failures.test.ts
A	test/phase3b/h3-containment.ts
A	test/phase3b/h3-drain-child.ts
A	test/phase3b/h3-fixture.ts
A	test/phase3b/h3-founder-close.test.ts
A	test/phase3b/h3-interrupted-close-child.ts
A	test/phase3b/h3-interrupted-close.ts
A	test/phase3b/h3-process.ts
A	test/phase3b/h3-pty-observation.ts
A	test/phase3b/h3-pty-terminate.test.ts
A	test/phase3b/h3-rejection.ts
M	test/phase3b/offline.ts
```

## Existing test and cleanup-helper changes

Diffs below have trailing whitespace removed. Deletion headers are indented one space so Git reads the final attribution block.

```diff
diff --git a/packages/broker/test/in-process-client.test.ts b/packages/broker/test/in-process-client.test.ts
index 0d4347d..15a6fbe 100644
 --- a/packages/broker/test/in-process-client.test.ts
+++ b/packages/broker/test/in-process-client.test.ts
@@ -710,7 +710,7 @@ test("Task49 prerequisite dispatch uses the same command kind that passed author
   } as BrokerCommand;
   try {
     const before = ledger.readAfter(0);
-    expect((await client.request(command)).ok).toBe(true);
+    expect(await client.request(command)).toEqual({ ok: false, commandId: "mutable-kind", error: "invariant_failure", detail: "pty termination unavailable" });
     expect(ledger.readAfter(0)).toEqual(before);
     expect((await client.getSnapshot()).phase).toBe("active");
     expect(reads).toBe(1);
diff --git a/test/phase3a/architecture-phase3a.test.ts b/test/phase3a/architecture-phase3a.test.ts
index 7999b91..cbab61a 100644
 --- a/test/phase3a/architecture-phase3a.test.ts
+++ b/test/phase3a/architecture-phase3a.test.ts
@@ -1273,11 +1273,13 @@ function findModuleSpecifierImporters(root: string, moduleBaseName: string): str
     );
     let matched = false;
     const visit = (node: ts.Node): void => {
-      const specifier =
-        (ts.isImportDeclaration(node) || ts.isExportDeclaration(node)) && node.moduleSpecifier
-          ? node.moduleSpecifier
-          : null;
-      if (specifier && ts.isStringLiteral(specifier)) {
+      let specifier: ts.Expression | undefined;
+      if (ts.isImportDeclaration(node) || ts.isExportDeclaration(node)) {
+        specifier = node.moduleSpecifier;
+      } else if (ts.isCallExpression(node) && node.expression.kind === ts.SyntaxKind.ImportKeyword) {
+        specifier = node.arguments[0];
+      }
+      if (specifier && ts.isStringLiteralLike(specifier)) {
         const segments = specifier.text.replace(/\\/g, "/").split("/").filter(Boolean);
         const withoutExtension = (segment: string | undefined) => segment?.replace(/\.[cm]?[jt]sx?$/, "");
         let lastSegment = withoutExtension(segments.pop());
@@ -2252,6 +2254,9 @@ describe("Phase 3A merge gate", () => {
       scriptKindFor(file),
     );
     const reach: ModuleReach = { imports: [], dynamic: [], hostGlobals: [] };
+    const isModuleBuiltin = (specifier: string) => specifier === "node:module" || specifier === "module";
+    const grantsLoader = (element: ts.ImportSpecifier | ts.ExportSpecifier) =>
+      !element.isTypeOnly && ["createRequire", "default", "Module"].includes((element.propertyName ?? element.name).text);
     const visit = (node: ts.Node): void => {
       if (ts.isImportDeclaration(node) && ts.isStringLiteral(node.moduleSpecifier)) {
         const clause = node.importClause;
@@ -2264,9 +2269,21 @@ describe("Phase 3A merge gate", () => {
               ts.isNamedImports(named) &&
               named.elements.length > 0 &&
               named.elements.every((element) => element.isTypeOnly)));
-        reach.imports.push({ specifier: node.moduleSpecifier.text, typeOnly });
+        const specifier = node.moduleSpecifier.text;
+        reach.imports.push({ specifier, typeOnly });
+        // The factory can be aliased or passed on. Track the runtime binding at its source.
+        if (isModuleBuiltin(specifier) && !typeOnly && clause &&
+            (clause.name || (named && (ts.isNamespaceImport(named) || named.elements.some(grantsLoader))))) {
+          reach.dynamic.push(node.getText(sourceFile));
+        }
       } else if (ts.isExportDeclaration(node) && node.moduleSpecifier && ts.isStringLiteral(node.moduleSpecifier)) {
-        reach.imports.push({ specifier: node.moduleSpecifier.text, typeOnly: node.isTypeOnly });
+        const specifier = node.moduleSpecifier.text;
+        reach.imports.push({ specifier, typeOnly: node.isTypeOnly });
+        const bindings = node.exportClause;
+        if (isModuleBuiltin(specifier) && !node.isTypeOnly &&
+            (!bindings || ts.isNamespaceExport(bindings) || bindings.elements.some(grantsLoader))) {
+          reach.dynamic.push(node.getText(sourceFile));
+        }
       } else if (
         ts.isImportEqualsDeclaration(node) ||
         (ts.isCallExpression(node) &&
diff --git a/test/phase3a/harness-separation.test.ts b/test/phase3a/harness-separation.test.ts
index 5468f39..a27bef8 100644
 --- a/test/phase3a/harness-separation.test.ts
+++ b/test/phase3a/harness-separation.test.ts
@@ -27,7 +27,7 @@ const EXCEPTIONS: Readonly<Record<string, { sha256: string; call?: string }>> =
     sha256: "9210012a505848a7379ab7b9cf9d840f33197de58f85b23c359653760479c603", call: "PAYLOAD_SHAPE[knownType](payload)",
   },
   "packages/supervisor/src/build.ts": {
-    sha256: "f728e1e37b0e9907f21875b2396eb2e1025718295d9bcfed7b61216ba1271854", call: "host.handle.facts()[Symbol.asyncIterator]()",
+    sha256: "6008fbf34221558b40698831460c34dd516c1580ce7d9cacc49d298b3c7f7287", call: "host.handle.facts()[Symbol.asyncIterator]()",
   },
 };

diff --git a/test/phase3b/offline.ts b/test/phase3b/offline.ts
index de69c13..6ca0627 100644
 --- a/test/phase3b/offline.ts
+++ b/test/phase3b/offline.ts
@@ -74,7 +74,17 @@ export async function closeOfflineBuild(result: BuildResult): Promise<void> {
     return;
   }
   const state = result.state;
-  if ((await state.client!.getSnapshot()).phase !== "closed") await state.broker!.founderClose("offline-close");
+  const phase = (await state.client!.getSnapshot()).phase;
+  if (phase === "closing") {
+    const deadline = performance.now() + 10_000;
+    while ((await state.client!.getSnapshot()).phase !== "closed") {
+      const remaining = deadline - performance.now();
+      if (remaining <= 0) throw new Error("Offline cleanup waited 10,000 ms for session closure");
+      await Bun.sleep(Math.min(10, remaining));
+    }
+  } else if (phase !== "closed") {
+    await state.broker!.founderClose("offline-close");
+  }
   for (const host of state.hosts) {
     // Drain to host exit before deleting the disposable files.
     for await (const _ of host.handle.facts()) { }
diff --git a/packages/supervisor/test/h3-termination.test.ts b/packages/supervisor/test/h3-termination.test.ts
index 1aa407d..bb2d497 100644
 --- a/packages/supervisor/test/h3-termination.test.ts
+++ b/packages/supervisor/test/h3-termination.test.ts
@@ -1,6 +1,8 @@
 import { expect, test } from "bun:test";
+import { startContainmentHost } from "../../../test/phase3b/h3-containment";
 import { privateFixture } from "../../../test/phase3b/h3-fixture";
 import { observeRejection } from "../../../test/phase3b/h3-rejection";
+import { terminateLiveGovernedProcesses } from "../src/build";

 const cases = [
   ["direct", "The live terminator rejects a host without a completed fact stream at the outer bound"],
@@ -35,3 +37,41 @@ for (const [operation, name] of cases) {
     } finally { fixture.dispose(); }
   }, 10000);
 }
+
+test("A throwing escalation still closes and kills both hosts before the terminator rejects", async () => {
+  const fixture = privateFixture();
+  try {
+    const first = await startContainmentHost(fixture, "builder", true);
+    try {
+      const second = await startContainmentHost(fixture, "reviewer");
+      try {
+        const rejected = await terminateLiveGovernedProcesses([first.host, second.host], [first.resource, second.resource])
+          .then(() => false, () => true);
+        expect(rejected).toBe(true);
+        const reached = [first, second].map(({ calls }) => [calls.includes("closeStdin"), calls.includes("killPgid")]);
+        expect(reached).toEqual([[true, true], [true, true]]);
+      } finally {
+        await second.finish();
+        await second.owner;
+      }
+    } finally { await first.finish(); }
+  } finally { fixture.dispose(); }
+}, 10000);
+
+const invalidIdentities = [
+  ["group-zero", "The terminator resolves without probing launched child process group 0"],
+  ["group-one", "The terminator resolves without probing launched child process group 1"],
+  ["pid-zero", "The terminator resolves without probing launched child PID 0"],
+] as const;
+
+for (const [identity, name] of invalidIdentities) {
+  test(name, async () => {
+    const fixture = privateFixture();
+    try {
+      const standIn = await startContainmentHost(fixture, "builder", false, identity);
+      try {
+        await expect(terminateLiveGovernedProcesses([standIn.host], [standIn.resource])).resolves.toBeUndefined();
+      } finally { await standIn.finish(); }
+    } finally { fixture.dispose(); }
+  }, 10000);
+}
diff --git a/test/phase3b/h3-close-active.test.ts b/test/phase3b/h3-close-active.test.ts
index 2c76cb0..8e7e872 100644
 --- a/test/phase3b/h3-close-active.test.ts
+++ b/test/phase3b/h3-close-active.test.ts
@@ -1,5 +1,6 @@
 import { expect, test } from "bun:test";
 import { observeChild, observeDrain } from "./h3-close-active";
+import { observeInterruptedClose } from "./h3-interrupted-close";

 const cases = [
   ["return", "A returning close bounds the fact drain and releases every resource"],
@@ -31,3 +32,26 @@ test("A settled fact stream immediately cancels the close deadline in a child ru
   expect(observation.released).toEqual(["builder", "reviewer", "client", "ledger"]);
   expect(observation.outcome).toBe("returned");
 }, 10000);
+
+test("An in-flight interruption appends session_closed before closeActive releases the ledger", async () => {
+  const observation = await observeInterruptedClose("completes");
+  expect(observation.order).toEqual(["session_closed", "builder", "reviewer", "client", "ledger"]);
+  expect(observation.outcome).toBe("returned");
+  expect(observation.elapsed).toBeLessThan(5000);
+}, 10000);
+
+test("A stalled interruption rejects within the close bound and releases every resource", async () => {
+  const observation = await observeInterruptedClose("stalls");
+  expect(observation.outcome).not.toBe("ceiling");
+  expect(observation.elapsed).toBeLessThan(6500);
+  expect(observation.outcome).toBe("session close deadline");
+  expect(observation.order).toEqual(["builder", "reviewer", "client", "ledger"]);
+}, 10000);
+
+test("An interruption that reaches closed immediately cancels the deadline in a child runtime", async () => {
+  const child = await observeChild("h3-interrupted-close-child.ts");
+  expect(child.elapsed).toBeLessThan(2500);
+  expect(child.stderr).toBe("");
+  expect(child.code).toBe(0);
+  expect(JSON.parse(child.stdout).outcome).toBe("returned");
+}, 10000);
```

## Tests and deliberate breaks

First-session additions

| B27 item | File | Test |
| --- | --- | --- |
| 6 | apps/madbridge/test/h3-governance.test.tsx | A confirmed close sends the fixed operator reason |
| 6 | apps/madbridge/test/h3-governance.test.tsx | A disconnected governance pane displays its control word |
| 6 | apps/madbridge/test/h3-governance.test.tsx | An unknown connection displays its governance control word |
| 7 | packages/protocol/test/h3-capability-record.test.ts | Filename construction reads each Linux host value once |
| 7 | packages/protocol/test/h3-capability-record.test.ts | Filename construction reads record.host once |
| 7 | packages/protocol/test/h3-capability-record.test.ts | Linux filenames reject empty and non-string host values |
| 7 | packages/protocol/test/h3-capability-record.test.ts | Linux records reject a non-enumerable macOS host field |
| 7 | packages/protocol/test/h3-capability-record.test.ts | Mixed Linux and macOS observations make a macOS record stale |
| 7 | packages/protocol/test/h3-capability-record.test.ts | Valid macOS and Linux records keep their filenames |
| 7 | packages/storage/test/h3-capability-store.test.ts | Linux selection distinguishes two binary hashes sharing 63 digits |
| 2 | packages/supervisor/test/h3-termination.test.ts | A published incident leaves durable closing on incomplete containment |
| 2 | packages/supervisor/test/h3-termination.test.ts | Founder close leaves durable closing and shows NO RESULT on incomplete containment |
| 2 | packages/supervisor/test/h3-termination.test.ts | Interruption leaves durable closing on incomplete containment |
| 2 | packages/supervisor/test/h3-termination.test.ts | The live terminator rejects a host without a completed fact stream at the outer bound |
| 3 | test/phase3b/h3-close-active.test.ts | A rejected close bounds the fact drain and releases every resource |
| 3 | test/phase3b/h3-close-active.test.ts | A returning close bounds the fact drain and releases every resource |
| 3 | test/phase3b/h3-close-active.test.ts | A settled fact stream immediately cancels the close deadline in a child runtime |
| 3 | test/phase3b/h3-close-active.test.ts | An interrupted closing session bounds the fact drain and releases every resource |
| 4 | test/phase3b/h3-composition-failures.test.ts | Activate and present report their own failures after a rejected close releases resources |
| 1 | test/phase3b/h3-founder-close.test.ts | Founder close records session_closed after both hosts and their children and groups are gone |
| 5 | test/phase3b/h3-pty-terminate.test.ts | PTY termination keeps earlier legality refusals including a closed session |
| 5 | test/phase3b/h3-pty-terminate.test.ts | Three broker clients refuse legal PTY termination without a frame or a state change |

Second-session additions

| File | Full name | Requirement |
| --- | --- | --- |
| packages/supervisor/test/h3-termination.test.ts | A throwing escalation still closes and kills both hosts before the terminator rejects | B27 item 2, item 2a |
| packages/supervisor/test/h3-termination.test.ts | The terminator resolves without probing launched child process group 0 | B27 item 2, items 2b and 2f |
| packages/supervisor/test/h3-termination.test.ts | The terminator resolves without probing launched child process group 1 | B27 item 2, items 2b and 2f |
| packages/supervisor/test/h3-termination.test.ts | The terminator resolves without probing launched child PID 0 | B27 item 2, items 2b and 2f |
| test/phase3b/h3-close-active.test.ts | An in-flight interruption appends session_closed before closeActive releases the ledger | B27 item 3, item 2c |
| test/phase3b/h3-close-active.test.ts | A stalled interruption rejects within the close bound and releases every resource | B27 item 3, item 2c |
| test/phase3b/h3-close-active.test.ts | An interruption that reaches closed immediately cancels the deadline in a child runtime | B27 item 3, item 2c |

The first-session build log records breaks 1c–1g, 2a–2b, 3a–3b and 4.6a–4.6d, and the seven Founder assignments. The second-session runs and restores are listed below.

- 5a
572-break-5a-test.log SHA-256 a9f11d94c9694818c16cc3da419d41cb33433647b07d96fa0b63b02a2553761b
      at <anonymous> (/Users/michaeldaley/builds/h3-r1/tui/packages/supervisor/test/h3-termination.test.ts:52:25)
(fail) A throwing escalation still closes and kills both hosts before the terminator rejects
575-break-5a-restored.log SHA-256 c2dd7146017b3357de93f4ded9992fc361623c350b1c6a887d256f69b02ca56e
6008fbf34221558b40698831460c34dd516c1580ce7d9cacc49d298b3c7f7287  tui/packages/supervisor/src/build.ts

- 5b
581-break-5b-test.log SHA-256 678cc6524878cb31abc87e6e3b4d98ae0b0d15586cd4832ac0d2e8ea6f8c29fb
      at <anonymous> (/Users/michaeldaley/builds/h3-r1/tui/packages/supervisor/test/h3-termination.test.ts:52:25)
(fail) A throwing escalation still closes and kills both hosts before the terminator rejects
584-break-5b-restored.log SHA-256 324e93c31f2d6a567a273682435c323c33fe9e68807046f2c87a9ccd02ab5530
6008fbf34221558b40698831460c34dd516c1580ce7d9cacc49d298b3c7f7287  tui/packages/supervisor/src/build.ts

- 5c
589-break-5c-test.log SHA-256 76af48d278dd439390b4c55adc4bad7f4784c814f0d5ed43ce5978fa65cd8df7
      at <anonymous> (/Users/michaeldaley/builds/h3-r1/tui/packages/supervisor/test/h3-termination.test.ts:73:99)
(fail) The terminator resolves without probing launched child process group 0
      at <anonymous> (/Users/michaeldaley/builds/h3-r1/tui/packages/supervisor/test/h3-termination.test.ts:73:99)
(fail) The terminator resolves without probing launched child process group 1
      at <anonymous> (/Users/michaeldaley/builds/h3-r1/tui/packages/supervisor/test/h3-termination.test.ts:73:99)
(fail) The terminator resolves without probing launched child PID 0
590-break-5c-restored.log SHA-256 0562629f13d639736bc071397f2780568b95afbd75875c0ad7685d6a4bf6a287
6008fbf34221558b40698831460c34dd516c1580ce7d9cacc49d298b3c7f7287  tui/packages/supervisor/src/build.ts

- 5d
607-break-5d-test.log SHA-256 6bb6c86128e511d5076f03e7d73dd7d8e149c5ad2bfb78a6ed04bcd87e84229a
      at <anonymous> (/Users/michaeldaley/builds/h3-r1/tui/test/phase3b/h3-close-active.test.ts:38:29)
(fail) An in-flight interruption appends session_closed before closeActive releases the ledger
      at <anonymous> (/Users/michaeldaley/builds/h3-r1/tui/test/phase3b/h3-close-active.test.ts:47:31)
(fail) A stalled interruption rejects within the close bound and releases every resource
609-break-5d-restored.log SHA-256 d864900ccf62b8991989bc7e6f7e1b9d5fc8e9bf59d9edb409f2789e673f6dd9
0858bdf2387749d22a5645beb71912a07e09614ccb1aef8fc0093a1da87bf04c  tui/apps/madbridge/src/tui/live/composition.ts

- 5e
614-break-5e-test.log SHA-256 7918df8867dc0e27c8c7ca646a4414985136adce99b69d6cd23a6244592a6228
      at <anonymous> (/Users/michaeldaley/builds/h3-r1/tui/test/phase3b/h3-close-active.test.ts:45:35)
(fail) A stalled interruption rejects within the close bound and releases every resource
615-break-5e-restored.log SHA-256 43f9f9d6e8318d4471240c2bb688d98885bb7310bbf42294be74db5a306d49fe
0858bdf2387749d22a5645beb71912a07e09614ccb1aef8fc0093a1da87bf04c  tui/apps/madbridge/src/tui/live/composition.ts

- 5f
620-break-5f-test.log SHA-256 a4f74912972e3d4f987f58509afc5723b4fb069fa5ae7239ec3fbc4278e88867
      at <anonymous> (/Users/michaeldaley/builds/h3-r1/tui/test/phase3b/h3-close-active.test.ts:53:25)
(fail) An interruption that reaches closed immediately cancels the deadline in a child runtime
621-break-5f-restored.log SHA-256 dd62ce044e782751dd306680e8a69a9825532e6340327105d5d87838956fcba8
0858bdf2387749d22a5645beb71912a07e09614ccb1aef8fc0093a1da87bf04c  tui/apps/madbridge/src/tui/live/composition.ts

- 1c
626-break-1c-test.log SHA-256 f5af71d54f7a5aeaba3b3407941566b8be22f068eafa5af14ee448f3bbef7be5
      at <anonymous> (/Users/michaeldaley/builds/h3-r1/tui/test/phase3b/h3-close-active.test.ts:20:34)
(fail) A returning close bounds the fact drain and releases every resource
      at <anonymous> (/Users/michaeldaley/builds/h3-r1/tui/test/phase3b/h3-close-active.test.ts:20:34)
(fail) A rejected close bounds the fact drain and releases every resource
      at <anonymous> (/Users/michaeldaley/builds/h3-r1/tui/test/phase3b/h3-close-active.test.ts:20:34)
(fail) An interrupted closing session bounds the fact drain and releases every resource
      at <anonymous> (/Users/michaeldaley/builds/h3-r1/tui/test/phase3b/h3-close-active.test.ts:48:29)
(fail) A stalled interruption rejects within the close bound and releases every resource
627-break-1c-restored.log SHA-256 97ffb94beb6b969aceecf6c48dced58672f865aeca3c8a6f9284dc0d6e98b4ca
0858bdf2387749d22a5645beb71912a07e09614ccb1aef8fc0093a1da87bf04c  tui/apps/madbridge/src/tui/live/composition.ts

- 1d
632-break-1d-test.log SHA-256 06fe5ad9d482b601858d35b06ad24f75f7f892e5226384bcdf4d71eddc99de3b
      at <anonymous> (/Users/michaeldaley/builds/h3-r1/tui/test/phase3b/h3-close-active.test.ts:14:37)
(fail) A returning close bounds the fact drain and releases every resource
      at <anonymous> (/Users/michaeldaley/builds/h3-r1/tui/test/phase3b/h3-close-active.test.ts:14:37)
(fail) A rejected close bounds the fact drain and releases every resource
      at <anonymous> (/Users/michaeldaley/builds/h3-r1/tui/test/phase3b/h3-close-active.test.ts:14:37)
(fail) An interrupted closing session bounds the fact drain and releases every resource
633-break-1d-restored.log SHA-256 8fbed966a6102e6a58f49a9e0a0228d799f27814c021cbd5e660a88b2da67111
0858bdf2387749d22a5645beb71912a07e09614ccb1aef8fc0093a1da87bf04c  tui/apps/madbridge/src/tui/live/composition.ts

- 1e
638-break-1e-test.log SHA-256 3f781f94eda27aa9d46676bc4c0718dd81f196447522c6ff626a6f3568cc104c
      at <anonymous> (/Users/michaeldaley/builds/h3-r1/tui/test/phase3b/h3-close-active.test.ts:27:25)
(fail) A settled fact stream immediately cancels the close deadline in a child runtime
      at <anonymous> (/Users/michaeldaley/builds/h3-r1/tui/test/phase3b/h3-close-active.test.ts:53:25)
(fail) An interruption that reaches closed immediately cancels the deadline in a child runtime
639-break-1e-restored.log SHA-256 52c98b4b6e9e9882fe2f2ac0eaeec305685ac0626c71d616961fd3ae3c1b5174
0858bdf2387749d22a5645beb71912a07e09614ccb1aef8fc0093a1da87bf04c  tui/apps/madbridge/src/tui/live/composition.ts

- 1f
644-break-1f-test.log SHA-256 852c15d27711469fa7fc78ded3ee867348db2a4a060d2ae01588ba17ff35e9af
      at <anonymous> (/Users/michaeldaley/builds/h3-r1/tui/test/phase3b/h3-composition-failures.test.ts:14:31)
(fail) Activate and present report their own failures after a rejected close releases resources
645-break-1f-restored.log SHA-256 77040b75fccdc2f1dc7699a432b60f5ceb9c8dc878a504a2eed79e1de7a3896a
0858bdf2387749d22a5645beb71912a07e09614ccb1aef8fc0093a1da87bf04c  tui/apps/madbridge/src/tui/live/composition.ts

- 1g
650-break-1g-test.log SHA-256 3aaf334405a30c46f175ae7f3f7a65dfcfc041637836585230dfa3dd80d192cb
      at <anonymous> (/Users/michaeldaley/builds/h3-r1/tui/test/phase3b/h3-composition-failures.test.ts:14:31)
(fail) Activate and present report their own failures after a rejected close releases resources
651-break-1g-restored.log SHA-256 15bc61d692ab4fca7c01d28183fb4aa69338c1f5716cbcdaf8bea7d2a49af348
0858bdf2387749d22a5645beb71912a07e09614ccb1aef8fc0093a1da87bf04c  tui/apps/madbridge/src/tui/live/composition.ts

## Verification at the corrected head

- 698-gate-runtime.log · h3_pinned_paths; bun --version; bun -e 'process.stdout.write(Bun.revision)' · 22:06  up 2 days,  1:02, 7 users, load averages: 2.83 2.55 2.22 · Tue Dec  8 03:06:05 UTC 2026 to Tue Dec  8 03:06:05 UTC 2026 · Exit status: 0 · SHA-256 0f0a336cbb3fdc140dac4e376b63b0becd51e3b9c677d370b3c7ed3efb30c589
- 699-gate-lock-before.log · Verify closing head, clean status and bun.lock before the gate install · 22:06  7 users, load averages: 2.83 2.55 2.22 · Exit status: 0 · SHA-256 c525a796ab1d9d93e4c4aab0b44c63894a4e3d8b2b0846243569607fc10756cd
- 700-gate-install.log · h3_pinned_paths; cd tui; bun install --frozen-lockfile · 22:06  up 2 days,  1:02, 7 users, load averages: 2.83 2.55 2.22 · Tue Dec  8 03:06:06 UTC 2026 to Tue Dec  8 03:06:06 UTC 2026 · Exit status: 0 · SHA-256 2b1fc22112120dc74c5e49a3a162d5ee788b73daafd0d594257a151e31e13ddf
- 701-gate-lock-after.log · Verify gate lock digest and clean worktree; restore the documented install mode change if present · 22:06  7 users, load averages: 2.83 2.55 2.22 · Exit status: 0 · SHA-256 e528738415b07bb07058909b9d126626c2b5fa5e6dbcb9888e90645addc11924
- 702-gate-tsc.log · h3_pinned_paths; cd tui; bunx tsc --noEmit · 22:06  up 2 days,  1:02, 7 users, load averages: 2.93 2.57 2.23 · Tue Dec  8 03:06:08 UTC 2026 to Tue Dec  8 03:06:10 UTC 2026 · Exit status: 0 · SHA-256 88ce32f79f435a7e4ccd8b46e9b2389f92dc41463de6715ab9275fe280f6d7eb
- 703-gate-suite-runtime.log · h3_pinned_paths; bun --version; bun -e 'process.stdout.write(Bun.revision)' · 22:06  up 2 days,  1:03, 7 users, load averages: 2.78 2.56 2.24 · Tue Dec  8 03:06:22 UTC 2026 to Tue Dec  8 03:06:22 UTC 2026 · Exit status: 0 · SHA-256 b92de67d406c5bd984d717524202ec049514ac471018775ea20fb6f5bacb35a8
- 704-gate-suite-wait.log · Read one-minute load with uptime every 30 seconds for up to 20 minutes · 22:06  up 2 days,  1:03, 7 users, load averages: 2.78 2.56 2.24 · Exit status: 0 · SHA-256 451ca18c92bf62fc9e7a62b31bd1cf9582ad434e92c0b9e9d488af6645c43755
- 706-gate-suite.log · h3_pinned_paths; cd tui; bun test · 22:07  up 2 days,  1:04, 7 users, load averages: 1.49 2.24 2.14 · Tue Dec  8 03:07:22 UTC 2026 to Tue Dec  8 03:13:47 UTC 2026 · Exit status: 0 · SHA-256 5500842a126b216803236fa02c61972c9e3c7b5603c38aef3fd6cb0ac89d531f
- 707-gate-test-list.log · List gate file, full test name and result from log 706 · 22:13  7 users, load averages: 1.46 1.78 1.95 · Exit status: 0 · SHA-256 c465e9c821ccd0e3b5967b95af242319ad027b9356de002f37e55d4c45496470
- 708-gate-comparison.log · Compare gate results with the binding base, starting head and full-run lists · 22:13  7 users, load averages: 1.46 1.78 1.95 · Exit status: 0 · SHA-256 3aa29560fdf2c6b28abf8c84d4e448265111e46a7b47989feb48bb629aa412b4

Bun output in 706-gate-suite.log, SHA-256 5500842a126b216803236fa02c61972c9e3c7b5603c38aef3fd6cb0ac89d531f.

```text
(lines omitted)
 2226 pass
 0 fail
 29272 expect() calls
Ran 2226 tests across 198 files. [384.24s]
(lines omitted)
```

The frozen install kept bun.lock at SHA-256 a4456b4e2133404912b477ccf0196e4cfa41aed132f117d5ef85d4a25ce99830. The documented execute-bit reset left a clean worktree. TypeScript emitted no diagnostics. Gates and full run have the same passing list. All 2,197 base and 2,219 starting-head tests kept their original file and name. The seven new tests extend two existing test files, yielding 2,226 passes across 198 files with zero skips and zero todos.

## Evidence

phase-3b-h3-build-log.md SHA-256 a6d0a542f535e971fb6d7d0dfd2dfd1f3a374faba96b6e7b2bed807137cece28
phase-3b-h3-evidence.md SHA-256 92c5506fc8a5630eab095591b9fbdc8ae931ce7fd29618c7a94c44fc201691bd
SHA256.txt SHA-256 8e672107afce276d40cfd0c2efa71021e8e7261c632b135afc034b0367a46d62
evidence-SHA256.txt SHA-256 ff933a4b63bf64e02c179fcd105a3255bb6324b824705dcad3a8f174b88144d3

## Limitations

All governed surface children were stand-ins. The healthy close used real PTY hosts. Rejection used stand-in host handles. No real surface ran. Nonlive builds through runTransactionalBuild or its internal seam retain the base callback at build.ts lines 698–709, which returns without waiting for process exit. B26 closes three process-timing failures without an identified cause. The ledger omits a control’s reason.

Composition holds the one 5,000 ms outer deadline timer of ruling 1. Under second-session item 2c, an in-flight close uses the same deadline and AbortController for the fact drain and the wait for closed. The 10 ms scheduler waits pace consecutive snapshot reads under that signal and add no separate deadline. Once a read observes closed, closeActive aborts the controller and releases the resources. The name-based timer scans do not detect the scheduler calls. On Bun 1.4.2 the in-flight close child test finished in 74.79 ms with exit code 0 and empty standard error. Break 5f kept that child alive past the 2,500 ms assertion.

Ruling 2’s B27 item 4 test uses a module stand-in in an isolated child before importing composition. The stand-in returns a successful preflight and synthetic build and rejects an unexpected rollback.

The MacBook reinstall removed the first session’s command logs and source transcripts, as Addendum 1 A3 records. The first-session log index and evidence manifest carry their record.

### Relative source imports

The application has source dependencies without corresponding package declarations. H3 adds no dependency declaration. M4 carried these relative imports under plan §2D item 5.

The application package does not declare the source dependencies imported by relative path. The base includes supervisor source imports in `apps/madbridge/src/tui/live/composition.ts`, `apps/madbridge/src/tui/live/subscribe.ts` and `apps/madbridge/src/commands/export-evidence.ts`. Composition also imports `packages/adapter-madv-surface/src`. The M3 files below reference package sources by relative path.

- `apps/madbridge/src/tui/live/line-buffer.ts` — `packages/adapter-claude-code/src/live`, `packages/adapter-madv-surface/src/index`.
- `test/phase3b/dispatch-observation.ts` — `packages/adapter-claude-code/src/live`, `packages/adapter-madv-surface/src/index`, `packages/broker/src/pty-host-supervisor`.
- `test/phase3b/dispatch.test.ts` — `packages/broker/src/pty-host-supervisor`.
- `test/phase3b/line-input.test.tsx` — `packages/broker/src/client`.
- `test/phase3b/malformed-observation.ts` — `packages/adapter-madv-surface/src/live.ts`, `packages/broker/src/pty-host-protocol`, `packages/broker/src/pty-host-supervisor`, `packages/supervisor/src/index`.
- `test/phase3b/pacing-settlement.test.ts` — `packages/supervisor/src/index`, `packages/supervisor/src/snapshot-timer`.
- `test/phase3b/producer.test.ts` — `packages/broker/src/in-process-client`.
- `test/phase3b/transport.ts` — `packages/supervisor/src/index`.
- `test/phase3b/unbridged.ts` — `packages/supervisor/src/build`.

- test/phase3b/m4-finding-helpers.ts imports ../../packages/broker/src/pty-host-supervisor.
- test/phase3b/m4-runtime.ts imports ../../packages/supervisor/src/index.

The following H3 files add or retain relative package-source imports, including imports within each package.

- apps/madbridge/src/tui/live/composition.ts — ../../../../../packages/adapter-madv-surface/src/index, ../../../../../packages/supervisor/src/index.
- packages/broker/src/in-process-client.ts — ./client, ./command-legality, ./publish-legality, ./runtime-broker, ./snapshot.
- packages/broker/test/in-process-client.test.ts — ../src/client, ../src/in-process-client, ../src/index, ../src/runtime-broker.
- packages/protocol/src/capability-record.ts — ./adapter-registry, ./canonical-json, ./surface-id, ./task-envelope.
- packages/protocol/test/h3-capability-record.test.ts — ../src/capability-record.
- packages/storage/test/h3-capability-store.test.ts — ../src/capability-store.
- packages/supervisor/src/build.ts — ../../broker/src/client, ../../broker/src/fencing, ../../broker/src/in-process-client, ../../broker/src/pty-host-supervisor, ../../broker/src/runtime-broker, ../../broker/src/snapshot, ../../pty-host/src/signals, ./preflight.
- test/phase3a/architecture-phase3a.test.ts — ../../packages/protocol/src/adapter-registry.
- test/phase3b/h3-broker.ts — ../../packages/broker/src/in-process-client, ../../packages/broker/src/runtime-broker.
- test/phase3b/h3-close-active.ts — ../../packages/broker/src/pty-host-supervisor, ../../packages/supervisor/src/build.
- test/phase3b/h3-pty-observation.ts — ../../packages/broker/src/in-process-client.
- test/phase3b/h3-rejection.ts — ../../packages/broker/src/pty-host-supervisor, ../../packages/supervisor/src/build.

The ruling 2 child, test/phase3b/h3-composition-child.ts, also addresses ../../packages/supervisor/src/index for its isolated stand-in. The evidence script imports application composition and the H3 test observers by relative path.

The second session changed or added these files with relative package-source imports. The preceding list already covers composition.ts, build.ts and h3-close-active.ts.

- packages/supervisor/test/h3-termination.test.ts — ../src/build.
- test/phase3b/h3-containment.ts — ../../packages/broker/src/pty-host-supervisor.
- test/phase3b/h3-interrupted-close.ts — ../../packages/broker/src/pty-host-supervisor, ../../packages/supervisor/src/build, ../../apps/madbridge/src/tui/live/composition.

## Rulings, deviations and delivery

- Ruling 1 authorizes the 5,000 ms scheduler deadline in composition. The second-session item 2c amendment to B21 item 4, B27 item 3 and R2 shares that deadline across the drain and the wait for closed on the in-flight close path. The name-based timer scans do not detect the scheduler calls. Ruling 2 isolates the module stand-in in a child for the activate and present rejection tests. The regression tests use offline stand-ins and fixtures.
- The first-session halt at f257369bb25dac654892b9bcac8ce26e5f507ca2 was for two dispatch cleanup failures that attempted a second session_closing. First-session resume item 2a amended B28 for closeOfflineBuild’s closing-phase decision only. Commit d81ed2eba02140a012fb7598b1e7a8cf3f223200 applies the 10,000 ms bounded cleanup wait. The first-session halt report and twenty passing dispatch runs are recorded in the first-session build record. Its earlier R7 type correction also stands in that record.
- Addendum 1 records the MacBook reinstall, the loss of the first-session source logs and transcripts, the rebuilt runtime and the second session’s continuity. The second-session prompt replaces the original base preflight with a baseline at the reviewed first-session head, derives the starting and base lists, starts logs at 488, and substitutes ordered correction commits, one full run at correction C, a closing log commit and final B30 gates. The packet cites this session’s four corrected-2 transcripts. The path check retains the first-session cleanup amendment. The new titles, body and final report supersede the first-session delivery artifacts for the new head.
- The Founder upheld the second-session halt for unlogged preparatory prompt reads and classified it as a prompt deviation. The next halt found the missing pinned bunx entry point. The Founder restored it as a symlink to bun and classified the halt as an environment deviation. Log 495 then used the abbreviated revision probe without escalation. It was corrected in log 497 with the prescribed, escalated full-revision check. The two resume rulings, the command corrections and the artifact limitations are recorded in the closing build log. The baseline restored the install-induced executable bit by chmod. The subsequent installs restored it by the prescribed git checkout.
- The seven B15 breaks which fell to the Founder were 1a, 1b, 4.1, 4.2, 4.3, 4.4 and 4.5. The first five composition breaks were replayed at the corrected code. Breaks 1a and 1b are restated at the new line numbers in the build log. No further break was declined. Copilot’s review and the reinstall and resume events add no countable round.

The Founder’s B16 delivery checks the governed record, branch, commits, paths and artifacts, runs the assigned breaks, pushes the corrected branch, returns pull request 262 to draft as decivantiq, runs B30 on both certification hosts and copies the record to the transfer branch. A new exact-head Tier-2 review follows under B31. The builder ran no live surface, production start, GitHub operation or remote certification.

Role-Id: builder
Actor-Id: session:codex/3b-h3-r1
Execution-Surface: codex
