# H3 offline hardening

DEC-20261201-01. Binding base af3099e187e8f87b9e751eade18f8641fd5ffd3c. Head 65883f2f137efc7eff2ea47bc0cee27975216d80.

R1 exports terminateLiveGovernedProcesses from build.ts and selects it only for live builds without a supplied terminator. The concurrent host drains use launched facts and build child records. The host, child and negative group IDs must all be absent at signal 0. The fact streams must have settled before success. Real PTY hosts drove the private transport stand-ins. The rejection handle reported the PID and group of its own detached process. The compiler, the complete pinned separation file and a further 21 existing close-related tests passed.

R2 exports closeActive from composition.ts. A shared AbortController cancels scheduler.wait on settlement of the concurrent fact drains. Nested finally blocks release all adapters, the client and ledger even on rejection. Both failure exits report their original component. In log 129 the immediate-drain child test completed in 70.91 ms. Removing the abort in break 1e kept it alive through the 5,000 ms bound. The timer-name scans do not detect this timer. Ruling 2’s isolated child registers its stand-in before loading composition. runPurePreflight supplies success, runLiveTransactionalBuild supplies the two synthetic states, and rollbackBuild throws if called. The test checks both components and all releases.

R3 adds the pty_terminate switch case after legality in bindClient. The new offline observations use the live founder and execution clients and an in-process founder client. They wrap and forward host sends and compare the entire ledger around requests. The mutable-kind test now expects the fixed refusal and original command ID.

R4 adds three tests to the governance pane’s application test directory. Two render the pane at connected false and null. One records a confirmed close through the existing paneClient fixture and checks its fixed reason. No production change belongs to R4.

R5 extends findModuleSpecifierImporters to literal lazy imports and moduleReach to runtime bindings that convey the built-in module loader, including aliases and re-exports. runtimeModuleSet already aggregates their dynamic findings. Its existing function body and every merge-gate assertion and name are preserved. All 55 architecture tests passed, including the other two importer callers.

R6 changes only capabilityRecordFilename in production. It captures host once, detects Linux by field presence, captures and validates the five string values, and hashes the three original identity fields. Tests cover the hidden surplus key, mixed observations, whole binary hash, invalid filename values, individual read counts and unchanged valid names. The private store is under the fixture’s own home-child directory.

R7’s standalone script goes through composeLiveSession and the real founder client. Its isolated process forwards Ledger.append and uses the snapshot IDs the build copied from the launched facts. The test observer independently uses the build’s own ledger instance. Rejection evidence uses two runs so the interruption’s final session_closing and the founder’s NO RESULT are both visible. This refines the opening’s planned evidence routing. Both rejection handles report only IDs of their own spawned children. The packet states every omitted field beside its excerpt.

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
A	test/phase3b/h3-drain-child.ts
A	test/phase3b/h3-fixture.ts
A	test/phase3b/h3-founder-close.test.ts
A	test/phase3b/h3-process.ts
A	test/phase3b/h3-pty-observation.ts
A	test/phase3b/h3-pty-terminate.test.ts
A	test/phase3b/h3-rejection.ts
M	test/phase3b/offline.ts
```

## Existing test files and the amended cleanup helper

Trailing whitespace has been removed from each displayed diff.

436-source-diff.log · SHA-256 9497cefc1b79d47bc74019186ebedd736b82e930161d1e3963ae638e8c49ed5c

    diff --git a/test/phase3a/harness-separation.test.ts b/test/phase3a/harness-separation.test.ts
    index 5468f39..444d667 100644
    --- a/test/phase3a/harness-separation.test.ts
    +++ b/test/phase3a/harness-separation.test.ts
    @@ -27,7 +27,7 @@ const EXCEPTIONS: Readonly<Record<string, { sha256: string; call?: string }>> =
         sha256: "9210012a505848a7379ab7b9cf9d840f33197de58f85b23c359653760479c603", call: "PAYLOAD_SHAPE[knownType](payload)",
       },
       "packages/supervisor/src/build.ts": {
    -    sha256: "f728e1e37b0e9907f21875b2396eb2e1025718295d9bcfed7b61216ba1271854", call: "host.handle.facts()[Symbol.asyncIterator]()",
    +    sha256: "85e963de3099f75deec235b4ea61871505de58602a8d0660c80e20b302356509", call: "host.handle.facts()[Symbol.asyncIterator]()",
       },
     };


437-source-diff.log · SHA-256 37155b815f970a488afb439ad778040e6843755092b5d3671b83bf36a077a7c9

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

438-source-diff.log · SHA-256 5611bdf573ecbd1090fb5367ded35783273da027f61321222fd627cff618073b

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

439-source-diff.log · SHA-256 5a020b6757335e99e62c8e6619ca18f34cbb9589f0d24b98ff838c0bfd3c20f3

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

## Tests and deliberate breaks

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

1c — 141-break-1c-test.log · SHA-256 92c076e094ffb2a92f3b4d0094fec271fdb90e4a6109a883b4e64096f94e9905. 142-break-1c-restore.log · SHA-256 92a247d4dccd5bfce877dc172cc3f1e6f6dd8965dec491fdbd0f4e2cf35a4f82.
1d — 148-break-1d-test.log · SHA-256 6bf476d89ffe83c1843ee70bfcc8df80b68943cfdfef6f9b70a2d5a8456e4552. 149-break-1d-restore.log · SHA-256 2da7d2e0d0aa453374640156ca85c3fa9c81f6239f4ab43106207ebec2a48d85.
1e — 155-break-1e-test.log · SHA-256 b0bc9b251837edbed339134215fdfdfab9811e62b1159127c0f73c9b8f5f88fe. 156-break-1e-restore.log · SHA-256 c5cb0b556208528d385fd014941d1e5c2bfbfc8fe7938cf25f8243098a4cb339.
1f — 162-break-1f-test.log · SHA-256 7877ea67cf65e332959c1b257054e1403711d5f24d3639a73a412e866786e442. 163-break-1f-restore.log · SHA-256 f9c3fd021a6720828d6f7181913ad01b04fbfdbf3681c227e790850f75e63763.
1g — 169-break-1g-test.log · SHA-256 4728d059235911bbbbaac82331e8a913e1a34d0405db1d657b9333efbf923108. 170-break-1g-restore.log · SHA-256 e6651c87926a6fcb6615400e745daa77390719679e949968a67b2e22b4d80677.
2a — 193-target-2a.log · SHA-256 867c250d0d278afae69421f3b1169e0043b4834b63b98262a9a2db7decc9c637. 194-restore-2a.log · SHA-256 f90bc483919b71371428acbe535699964cd1b904d8ed37ef92f83040f58140c4.
2b — 200-target-2b.log · SHA-256 5697b7ad624fa5f6b1c88ae8ce42a5d7a2bee410c8ba834eff25b2e30c1d4e28. 201-restore-2b.log · SHA-256 9dff7a585a58c6731bdbf4758d4de0362f89b7cb1ef38d357a7b34965d000aa6.
3a — 235-target-3a.log · SHA-256 1f365212dfc3fdc02c5d0fc9fb1e7cfd39e3a236add0822d3bea586a14ff996f. 236-restore-3a.log · SHA-256 3e2fb32e51dde315ba008daa8ce6ab32b02f13222314151cdfaef7e73bc32dd8.
3b — 242-target-3b.log · SHA-256 0a8dbec17a08f981b32ad08c276f22a685215af04673c3eb9d6a523e6e2d3f26. 243-restore-3b.log · SHA-256 f71fdafc9066159235622e53adeb21e7e62490d92a401d7118907f7e96c860c3.
4.6a — 285-target-4.6a.log · SHA-256 58b6550d641117f7691f01ef8eb2ed62c6f806a2f6de668ddeefdd547c0e6d35. 286-restore-4.6a.log · SHA-256 8e6f9da27f493e9a0d4b56cb148ac9647a18fb33019895c5e0a568f88b76ff95.
4.6b — 292-target-4.6b.log · SHA-256 0cc9c1f875a7170320f7cee351820c6e140b2138fe605c6736dfb1e9d9e8b857. 293-restore-4.6b.log · SHA-256 cdee708f5ed2d77b1d646261f2fcfe622fd72da7060de149325cf1c13b2f9208.
4.6c — 299-target-4.6c.log · SHA-256 ba42606e7ff7e58543771dae502cb924e92b4f385fc674926b328e2a0c6435dd. 300-restore-4.6c.log · SHA-256 d201526947faf5d82dcee42245a56b2239c8db94ef6e3c0cd62b84684c42846a.
4.6d — 306-target-4.6d.log · SHA-256 9139a0d3b701736ae867cb76e9666daff1776624afbecb961f43e01b17fb66ec. 307-restore-4.6d.log · SHA-256 1149ffaa7db2a2fc4bbff784f15c4a9c3bc3bee5ac6bf562d3a4175945bedd4d.

1a declined under B15: it would reproduce premature closure in the real supervisor by selecting the base callback at build.ts:743. The B27 item 1 test in test/phase3b/h3-founder-close.test.ts, Founder close records session_closed after both hosts and their children and groups are gone, targets line 11. Assigned to the Founder under B16 item 2.
1b declined under B15: it would make the live supervisor accept unconfirmed containment at build.ts:601. Its four B27 item 2 tests in packages/supervisor/test/h3-termination.test.ts target line 17: The live terminator rejects a host without a completed fact stream at the outer bound; Founder close leaves durable closing and shows NO RESULT on incomplete containment; Interruption leaves durable closing on incomplete containment; A published incident leaves durable closing on incomplete containment. Assigned to the Founder under B16 item 2.
4.1 declined under B15 because the mutation would reproduce a production import-isolation bypass in commands/doctor.ts. B27 item 7 targets Phase 3A merge gate > merge gate item 13: production start is structurally unable to reach the runtime or harness, test/phase3a/architecture-phase3a.test.ts:2491, by exposing a PTY-host file through a runtime loader in the CLI module set. Assigned to the Founder under B16 item 2.
4.2 declined under B15 because the mutation would reproduce a harness import-isolation bypass in test/phase3a/runtime-harness.ts. B27 item 7 targets Phase 3A merge gate > merge gate item 15: no production or harness path creates broker.sock, test/phase3a/architecture-phase3a.test.ts:2582, by adding the lazy socket-module load. Assigned to the Founder under B16 item 2.
4.3 declined under B15 because the mutation would weaken host-shape admission for hidden fields. B27 item 7 targets Linux records reject a non-enumerable macOS host field, packages/protocol/test/h3-capability-record.test.ts:11, by changing the key enumeration of packages/protocol/src/capability-record.ts:233. Assigned to the Founder under B16 item 2.
4.4 declined under B15 because the mutation would accept a mixed host identity as fresh. B27 item 7 targets Mixed Linux and macOS observations make a macOS record stale, packages/protocol/test/h3-capability-record.test.ts:18, by removing the observed operating-system guard at packages/protocol/src/capability-record.ts:423. Assigned to the Founder under B16 item 2.
4.5 declined under B15 because the mutation would weaken binary identity selection in the capability store. B27 item 7 targets Linux selection distinguishes two binary hashes sharing 63 digits, packages/storage/test/h3-capability-store.test.ts:16, by shortening the digest comparison at packages/storage/src/capability-store.ts:149. Assigned to the Founder under B16 item 2.

## Verification at the branch head

461-gate-runtime.log, 11:50  up 10 days,  3:17, 1 user, load averages: 3.28 2.92 2.80, Tue Dec  1 16:50:05 UTC 2026 to Tue Dec  1 16:50:06 UTC 2026, Exit status: 0, SHA-256 064f57ea46c6b03c45fa7754c8f2c95fbe7aaf205c4a4c7f3d05e1c0af243d65
462-gate-install.log, 11:54  up 10 days,  3:21, 1 user, load averages: 2.92 2.83 2.77, Tue Dec  1 16:54:00 UTC 2026 to Tue Dec  1 16:54:00 UTC 2026, Exit status: 0, SHA-256 23fba8bc66467370068b9c8728f78a35cf6b9308e83c702d932028a642a3c9b4
463-gate-lock-mode.log, 11:54  1 user, load averages: 2.92 2.83 2.77, Exit status: 0, SHA-256 8159da80ef61c7af39adac958161e0f5d623a89cc2fee8bf6fecd59e9736828d
464-gate-clean.log, 11:54  1 user, load averages: 2.92 2.83 2.77, Exit status: 0, SHA-256 bee97082e8cbc242627b9e80f2d99facad0c8f103cc005ca0f0f81e11a154fb6
465-gate-types.log, 11:54  up 10 days,  3:21, 1 user, load averages: 2.92 2.83 2.77, Tue Dec  1 16:54:02 UTC 2026 to Tue Dec  1 16:54:06 UTC 2026, Exit status: 0, SHA-256 7de8e5176b317dfb50db54fd8bfb2cc4e817605e38246202eaf99bf4fcf5d46e
466-gate-suite-runtime.log, 11:54  up 10 days,  3:22, 1 user, load averages: 3.00 2.87 2.78, Tue Dec  1 16:54:45 UTC 2026 to Tue Dec  1 16:54:45 UTC 2026, Exit status: 0, SHA-256 e05fec14bb5e56f09a5c8821b2630750cd34d0dd2fc1d895362aaf005881363e
467-gate-wait.log, 11:54  up 10 days,  3:22, 1 user, load averages: 3.00 2.87 2.78, Exit status: 0, SHA-256 9f7897ad4eb24e7db6a69e156097e8e2c44088577938b2b2cef1a41fda850f9d
469-gate-suite.log, 12:01  up 10 days,  3:29, 1 user, load averages: 1.99 2.46 2.63, Tue Dec  1 17:01:46 UTC 2026 to Tue Dec  1 17:08:20 UTC 2026, Exit status: 0, SHA-256 93aa23eda5ed7aa86d443a7745a1ec86e965233caf23b7f1874230370bb74bde
478-gate-list.log, 12:08  1 user, load averages: 5.75 5.56 4.10, Exit status: 0, SHA-256 420921cb5581e1e3f745389282ad82070b775d884f301a719904064d691d6e05
479-gate-comparison.log, 12:08  1 user, load averages: 5.75 5.56 4.10, Exit status: 0, SHA-256 87e0dbe26566e096fcde36d180c143cf16c5d04478e0433c51d06a0d2fcb4021

```text
 2219 pass
 0 fail
 29292 expect() calls
Ran 2219 tests across 198 files. [394.05s]
```




```text
2197 base + 22 added = 2219 passed
190 base + 8 added = 198 files
Every base file and full test name passed with the same multiplicity. Zero skips and zero todos.
The full-run and final-gate lists are identical.
```

## Evidence and limitations

Build log SHA-256 f9c38928268b4a0d2e4636d28079ea768ac71637169a3c34eb9e36f1de6bd9ff. Evidence packet SHA-256 eb40b6a16906cadadb9ac5c43339b2bac0927ea06d05442281616f1ee213871c. External manifest SHA-256 ff933a4b63bf64e02c179fcd105a3255bb6324b824705dcad3a8f174b88144d3.

All governed surface children were stand-ins. The healthy close used real PTY hosts. Rejection used stand-in host handles. No real surface ran. Nonlive builds through runTransactionalBuild or its internal seam retain the base callback at build.ts lines 698–709, which returns without waiting for process exit. B26 closes three process-timing failures without an identified cause. The ledger omits a control’s reason.

Composition has the single 5,000 ms host-drain timer authorized by ruling 1. The existing timer scans match names and do not detect it. Ruling 2’s B27 item 4 test uses a module stand-in in an isolated child before importing composition. The stand-in returns a successful preflight and synthetic build and rejects an unexpected rollback.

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

## Deviations and delivery

The Founder upheld the B32 halt at f257369bb25dac654892b9bcac8ce26e5f507ca2 and recorded no review round. The prior suite had 2,217 passes and two cleanup failures in test/phase3b/dispatch.test.ts. Both raised ReducerError: session_closing requires phase active, found closing. The interruption was already awaiting containment when the unchanged helper requested a second founder close. The preserved halt report, pr/h3-halt-1-report.md, has SHA-256 29fe3a207676fd4846779ddc8fe28630e425eeba16cb81cad350af688c5391eb. First resume ruling, prompt/resume-h3-1-cleanup-wait.md, SHA-256 285581fa4b594e79b3e8e54ed0b105d5bd62b63c46d7704038730d0422c29c2b, item 2a amends B28, EXISTING TESTS and the full-run path checks solely for the close decision in test/phase3b/offline.ts. Commit d81ed2eba02140a012fb7598b1e7a8cf3f223200 replaces line 77 alone. A closing snapshot starts a monotonic 10,000 ms wait for closed, with reads at intervals of up to 10 ms. Expiry raises an error naming the bound. Other phases retain their original close behavior. The fact drain and all resource releases retain the original bytes. The helper retains its pre-existing relative import of ../../packages/supervisor/src/index. Item 2b prescribes twenty consecutive dispatch-file passes after this correction. Both original prompt rulings and all seven B16 break assignments stand. Twenty runs passed in 404-cleanup-twenty.log · SHA-256 edfc080f4eeb67ede0468ad2539612756b77da8caec59d71f1a9f60a5ef22d3f. B15’s own-defect ruling covered a deterministic R7 type error on the nullable execution list. Log 330 contains the compiler failure. Commit f257369bb25dac654892b9bcac8ce26e5f507ca2 adds a non-null assertion before probing. The repeated compiler check and evidence run passed, and the entire full run ran again at the correction. The first and corrected transcripts remain in the external evidence directory. No assertion or deadline was weakened. The evidence script exercises the actual composeLiveSession entry and records two distinct closing prefixes. Each admitted load wait and command used a single approval and distinct logs under B15. B15’s break ruling assigns seven breaks to the Founder. Its record rule preserves the source inspection and draft-message check failures. The frozen installs set the founder-act entry’s execute bit, which was restored each time. Full-run importer reporting was corrected for a binary-marked source and portable identifier matching in logs 440–445. The command record explains unused wait numbers, the 73-character draft line, and the incomplete first full run.

No live surface or production runtime ran. The Founder owns delivery, certification and review. After quitting the governed session, carry out B16 in order. Check the session record, branch, commits, paths and deliverables. Perform the assigned breaks. Push build/3b-h3-r1 and open the draft pull request as decivantiq. Run B30 on the MacBook and Ubuntu certification hosts, copy the record to the transfer branch, then proceed to the B31 review.

Role-Id: builder
Actor-Id: session:codex/3b-h3-r1
Execution-Surface: codex
