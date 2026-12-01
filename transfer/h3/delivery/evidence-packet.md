# H3 offline evidence

DEC-20261201-01 B29. Bun 1.4.2 on Darwin arm64. The real broker, ledger and session controls handled the requests. The four cited transcripts are in the corrected subdirectory of the builder’s evidence directory. The original run is retained at its root. Its SHA256.txt has SHA-256 ff933a4b63bf64e02c179fcd105a3255bb6324b824705dcad3a8f174b88144d3.

## Offline · Founder close

composeLiveSession launched the M2 end-stand-ins through two real PTY hosts. The founder client supplied their launched identities through its active snapshot. Signal 0 probed both hosts, both children and both groups immediately before the original session_closed append. Source corrected/founder-close.json, SHA-256 50087770a0da4b808ad22b5bdd08bc2572ad255d002ccf8d0b859c74effe9831.

Both probe arrays omit the numeric host, child and group identifiers. Rows contains the final three entries. The initial hint and the intermediate words array are omitted. All displayed values are verbatim.

```json
{"before":[{"execution":"builder","hostAlive":true,"childAlive":true,"groupAlive":true},{"execution":"reviewer","hostAlive":true,"childAlive":true,"groupAlive":true}],"atAppend":[{"execution":"builder","hostAlive":false,"childAlive":false,"groupAlive":false},{"execution":"reviewer","hostAlive":false,"childAlive":false,"groupAlive":false}],"appendWord":"CLOSE SENT","returnWord":"CLOSE SENT","final":"p pause | r resume | c close","rows":[{"sequence":4,"event":"session_closing"},{"sequence":5,"event":"fencing_token_invalidated"},{"sequence":6,"event":"session_closed"}]}
```

## Offline · Rejected founder close

A stand-in handle over a private child withheld the end of its fact stream. SessionControl used the in-process founder client of a real RuntimeBroker. Source corrected/rejection-founder.json, SHA-256 0a622fef0ecad67e9c65368c31503606c27ea2672bb49bd867b245cc4d017afa.

Elapsed is monotonic milliseconds. The excerpt keeps the last two words and the last two rows. It omits calls and propagated. All other fields and values are verbatim.

```json
{"operation":"founder","elapsed":5001.2862079999995,"rejected":true,"phase":"closing","words":["CLOSE SENT","NO RESULT"],"rows":[{"sequence":4,"event":"session_closing"},{"sequence":5,"event":"fencing_token_invalidated"}]}
```

## Offline · Rejected interruption

A separate owned process and stand-in handle supplied the same incomplete containment to RuntimeBroker.interrupt. Source corrected/rejection-interrupt.json, SHA-256 6e03f8c8adfdfc50b3ae02579f5b6bc9d2e85211dfdce94ad0d6f40e1ac632be.

Elapsed is monotonic milliseconds. Rows contains the last three entries. The excerpt omits calls and the empty words array. All other fields and values are verbatim.

```json
{"operation":"interrupt","elapsed":5000.179665999999,"rejected":true,"propagated":true,"phase":"closing","rows":[{"sequence":4,"event":"session_interrupted"},{"sequence":5,"event":"fencing_token_invalidated"},{"sequence":6,"event":"session_closing"}]}
```

## Offline · PTY termination refusal

The live founder client, its execution adapter’s client and an in-process founder client used the private transport stand-ins. Observers forwarded each host send and compared the ledger before and after dispatch. Source corrected/pty-refusal.json, SHA-256 2fac16c10734d1fdb617853ec9327d3222ffef59fcf4ceb9169e3e9072d221db.

The excerpt includes the entire legal array and omits the mismatch and closed cases. All displayed fields and values are verbatim.

```json
{"legal":[{"id":"live-founder","result":{"ok":false,"commandId":"live-founder","error":"invariant_failure","detail":"pty termination unavailable"},"frames":[],"rowsBefore":3,"rowsAfter":3,"sameRows":true,"phaseBefore":"active","phaseAfter":"active"},{"id":"live-execution","result":{"ok":false,"commandId":"live-execution","error":"invariant_failure","detail":"pty termination unavailable"},"frames":[],"rowsBefore":3,"rowsAfter":3,"sameRows":true,"phaseBefore":"active","phaseAfter":"active"},{"id":"in-process-founder","result":{"ok":false,"commandId":"in-process-founder","error":"invariant_failure","detail":"pty termination unavailable"},"frames":[],"rowsBefore":3,"rowsAfter":3,"sameRows":true,"phaseBefore":"active","phaseAfter":"active"}]}
```

## Limitations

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
