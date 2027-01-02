# Phase 3B M6 offline evidence

The source transcripts were produced against the R4 head
095abeb95427c3061763b39537314e3935016c03 by
`scripts/phase3b/m6-evidence.ts`, SHA-256
31c1a5d8e6891cf93769313ee86cea58fc0ece4ff3ccdd9b39aa5675762447f4.
The external manifest has SHA-256
2348cf8ee09409c81f1ef93c48b694a5369cf755785c3846d0477aee5766119f.

## Offline — closeActive host drains

Two synthetic host streams and a private test broker, client and ledger
produced `close-active-drains.json`, SHA-256
113cf9de9d7bf747e4dc6c1598ffb014e8776f12e8fbefa0e79ea6bb8672572c.

~~~text
Before peer settlement: stream rejected
Order: stream rejected, peer settled, builder adapter, reviewer adapter, client, ledger
Outcome: Synthetic host fact stream failure.
~~~

The excerpt lists `beforePeerSettled` and `order` as comma-separated text
without JSON array delimiters and `outcome` as plain text. It preserves
each value and the order within each list.

## Offline — failed stream and durable closing

A stand-in handle over a dedicated test child, plus the private founder
broker and client for the second run, produced
`terminator-stream-rejection.json`, SHA-256
2bdccce1a853c9ee29bbd50c233f94161645c8cd51722bdf4878c2d86b5cfd5e.

~~~text
Direct outcome: Synthetic fact stream rejection.
Founder outcome: Synthetic fact stream rejection.
Founder phase: closing
Founder rows:
1 session_open
2 fencing_token_issued
3 session_activated
4 session_closing
5 fencing_token_invalidated
~~~

The excerpt uses plain text labels for `direct.outcome`,
`founder.outcome`, and `founder.phase`, and displays each complete
`founder.rows` entry as sequence number followed by event type.
It omits `direct.order`, `founder.order`, the null `direct.phase`
and the empty `direct.rows`. No value is substituted.

## Offline — iterator close requested at the containment bound

A stand-in host with a counted, pending iterator over a dedicated test
child produced `terminator-iterator-close.json`, SHA-256
ea628f5aa84cf0d346c349dd0b73e3f4f17937e8dbde5394ee97830dbdc194e1.

~~~json
{
  "outcome": "live host containment incomplete",
  "iterators": 1,
  "requestedAt": [
    5000.908916
  ],
  "elapsed": 5001.199500000001,
  "processAlive": true
}
~~~

This excerpt is the complete source. Times are milliseconds since the
observer began timing the terminator.

## Limitations

The governed processes in these transcripts are stand-ins. No real surface
ran. The candidate's start was exercised only as B27 allows, ending before
pure preflight. Its live runs and Track 4 evidence belong to M7 as Phase 3B
design section 5 item 3 provides. Evidence at that exact head stays outside
the repository and is identified by SHA-256.

A real host handle's `killPgid` sends SIGKILL to the group its launched fact
reported without checking that group. The implementation in
`packages/broker/src/pty-host-supervisor.ts` stays at the base. On that
handle the iterator close request takes effect on the next fact or when
the pump settles.

The composition retains the single 5,000 ms bound of H3 ruling 1 as
B16 extends it. The polling shares its existing AbortController. The
name-based timer scans do not detect its scheduler waits.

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

M6 adds or changes these files with relative package-source imports:

- `test/phase3b/m6-close-observation.ts` — broker PTY-host supervisor and supervisor build.
- `test/phase3b/m6-termination-observation.ts` — broker PTY-host supervisor and supervisor build.
- `test/phase3b/m6-iterator-observation.ts` — broker PTY-host supervisor and protocol, and supervisor build.
- `test/phase3b/m6-finding-observations.ts` — broker in-process client and PTY-host supervisor, and supervisor build.
- `test/phase3b/malformed-observation.ts` retains its supervisor index and broker host protocol and supervisor imports.
- The changed composition and supervisor build retain their existing source imports listed above.
