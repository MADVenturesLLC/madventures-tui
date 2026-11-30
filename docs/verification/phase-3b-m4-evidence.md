# Phase 3B M4 evidence

Binding base 97b8b4c67a4170c942dc1c3db96379783f718773. All observations were made offline.

## Pause, resume and close through the governance pane — offline

The production PTY host drove transport-stand-in.ts. The founder client supplied the phases, and the Event Log grid supplied the event names.

Source governance-controls.jsonl, SHA-256 382a0bc595b81cb5545e094e69888d1eb35dad9939efda49c67c0fbda8bab2dd.

    {"kind": "session_pause", "phase": "paused", "result": "ok", "requests": 1, "controlText": "p pause | r resume | c close", "eventRows": ["session_paused"]}

    {"kind": "session_close", "phase": "paused", "result": "session_not_writable", "requests": 2, "controlText": "SESSION NOT WRITABLE", "eventRows": ["session_paused"]}

    {"kind": "session_resume", "phase": "active", "result": "ok", "requests": 3, "controlText": "p pause | r resume | c close", "eventRows": ["session_resumed", "session_paused"]}

    {"kind": "session_close", "phase": "closed", "result": "ok", "requests": 4, "controlText": "p pause | r resume | c close", "eventRows": ["session_closed", "fencing_token_invalidated", "session_closing", "session_resumed", "session_paused"]}

## Control 3 at the broker — offline

The live founder client issued the two commands while transport-stand-in.ts ran under the real host.

Source approval-client.jsonl, SHA-256 51edf57fdc82c5c44caa3fe7410f05a910690936776ace9c19e3373882684e0b.

    {"pending": 0, "legal": "approval_not_pending", "wrongSession": "session_mismatch", "rows": [3, 3, 3], "phase": "active", "sameLedgerHead": true}

## Controls 1, 2, 3 and 6 at the TUI — offline

paneClient supplied the synthetic pending and incident projections. A second run used the composed founder client and the real host with transport-stand-in.ts.

Source guard-and-local-controls.jsonl, SHA-256 3176a8379b38136015a9958fdf219f51b7b89d24ab2a70f084a2d0b89c48295c.

    {"scenario": "outside focus and accept", "outside": [{"visible": true, "resolutions": 0, "requests": 0}, {"visible": true, "resolutions": 0, "requests": 0}, {"visible": true, "resolutions": 0, "requests": 0}], "armed": true, "decision": true, "incident": false, "resolutionRequests": [], "resolutions": ["accept"]}

    {"scenario": "outside focus and reject", "outside": [{"visible": true, "resolutions": 0, "requests": 0}, {"visible": true, "resolutions": 0, "requests": 0}, {"visible": true, "resolutions": 0, "requests": 0}], "armed": true, "decision": true, "incident": false, "resolutionRequests": [], "resolutions": ["reject"]}

    {"scenario": "incident", "outside": [{"visible": true, "resolutions": 0, "requests": 0}, {"visible": true, "resolutions": 0, "requests": 0}, {"visible": true, "resolutions": 0, "requests": 0}], "armed": true, "decision": false, "incident": true, "resolutionRequests": [], "resolutions": []}

    {"scenario": "empty approval test client", "seats": [0, 0, 0], "requests": [], "resolutions": [], "decision": false, "pickerOpened": true, "pickerClosed": true, "pinned": true}

    {"scenario": "composed founder client", "seats": [0, 0, 0], "requests": [], "resolutions": [], "decision": false, "pickerOpened": true, "pickerClosed": true, "pinned": true}

## Control 4, failed build barrier — offline

The M2 probe scripts answered in a disposable installation. A storage obstruction caused the build failure.

Source health-barrier.jsonl, SHA-256 3b461b3562030ffef77945b8836ea68f62ab25275ac8007bcfa836c86c24e503.

    {"code": 1, "component": "storage", "presented": false}

## Control 5, paused writer input — offline

transport-stand-in.ts ran under the real host. M3 separately covers the non-writer refusal as unauthorized in the test named a nonwriter submission is unauthorized in its pane and never reaches the child, in test/phase3b/usable-input.test.tsx.

Source paused-writer.jsonl, SHA-256 24ccfb0efef648f0c7f6fc6c3ca2156036c9f2ce91b560697b1e2856135214ad.

    {"phase": "paused", "sent": 1, "refusal": "session_not_writable", "shown": true, "childInputs": 0}

## Controls 7 and 8, including plan §2D item 12 — offline

m4-stand-in.ts supplied the response after successful startup attestation. The real monitor, runtime and ledger supplied the outcome.

Source continuous-identity.jsonl, SHA-256 1f6d2d03cb029769fce3e550bdf426b19d0cb223d45d63cfeb78cdea4011dd59.

    {"surface": "madv-surface", "fault": "missing model", "active": "active", "final": "closed", "cause": "identity_unavailable", "trace": ["claude-code attestation request", "madv-surface attestation request", "madv-surface model request"], "monitorOrder": ["parser failure", "forward bytes"], "reason": "identity_mismatch", "execution": "reviewer", "writer": "reviewer", "toolAccepted": false, "toolRan": false}

    {"surface": "madv-surface", "fault": "Anthropic model", "active": "active", "final": "closed", "cause": "model_refused", "trace": ["claude-code attestation request", "madv-surface attestation request", "madv-surface model request"], "monitorOrder": ["parser failure", "forward bytes"], "reason": "identity_mismatch", "execution": "reviewer", "writer": "reviewer", "toolAccepted": false, "toolRan": false}

    {"surface": "madv-surface", "fault": "unknown family", "active": "active", "final": "closed", "cause": "domain_unresolved", "trace": ["claude-code attestation request", "madv-surface attestation request", "madv-surface model request"], "monitorOrder": ["parser failure", "forward bytes"], "reason": "identity_mismatch", "execution": "reviewer", "writer": "reviewer", "toolAccepted": false, "toolRan": false}

    {"surface": "madv-surface", "fault": "different model", "active": "active", "final": "closed", "cause": "identity_mismatch", "trace": ["claude-code attestation request", "madv-surface attestation request", "madv-surface model request"], "monitorOrder": ["parser failure", "forward bytes"], "reason": "identity_mismatch", "execution": "reviewer", "writer": "reviewer", "toolAccepted": false, "toolRan": false}

    {"surface": "madv-surface", "fault": "different domain", "active": "active", "final": "closed", "cause": "identity_mismatch", "trace": ["claude-code attestation request", "madv-surface attestation request", "madv-surface model request"], "monitorOrder": ["parser failure", "forward bytes"], "reason": "identity_mismatch", "execution": "reviewer", "writer": "reviewer", "toolAccepted": false, "toolRan": false}

    {"surface": "claude-code", "fault": "different model", "active": "active", "final": "closed", "cause": "identity_mismatch", "trace": ["claude-code attestation request", "madv-surface attestation request", "claude-code model request"], "monitorOrder": ["parser failure", "forward bytes"], "reason": "identity_mismatch", "execution": "builder", "writer": "builder", "toolAccepted": false, "toolRan": false}

## Controls 9 and 10, binary admission and pair eligibility — offline

The M2 probe fixtures and disposable capability records supplied the installation. The Antigravity candidate was a stand-in on the private approved PATH.

Source eligibility-and-capability.jsonl, SHA-256 68115c6e164c1b286651a712d65baf7c38e653c4c5fcb25444146fff478908b4.

    {"fault": "hash", "code": 1, "presented": false, "component": "preflight", "detail": "capability_record_stale", "trace": ["claude-code identity probe", "claude-code auth probe", "madv-surface identity probe", "madv-surface auth probe"]}

    {"fault": "version", "code": 1, "presented": false, "component": "preflight", "detail": "capability_record_stale", "trace": ["claude-code identity probe", "claude-code auth probe", "madv-surface identity probe", "madv-surface auth probe"]}

    {"fault": "shared provider", "code": 1, "presented": false, "component": "preflight", "detail": "envelope_invalid", "trace": [""]}

    {"fault": "shared domain", "code": 1, "presented": false, "component": "preflight", "detail": "envelope_invalid", "trace": [""]}

    {"fault": "one surface twice", "code": 1, "presented": false, "component": "preflight", "detail": "envelope_invalid", "trace": [""]}

    {"fault": "Antigravity", "code": 1, "presented": false, "component": "preflight", "detail": "pair_ineligible", "trace": ["claude-code identity probe", "claude-code auth probe"]}

## Control 11, missing attestation response — offline

m4-stand-in.ts withheld the named surface’s response after its real probes completed.

Source attestation-deadlines.jsonl, SHA-256 ac8ac0a590cf65b190e36efdf85f27c80f2b1d477be3d1295a8e366c425336e8.

    {"surface": "claude-code", "fault": "silence", "presented": false, "code": 1, "component": "reattest", "detail": "step=reattest execution=builder failure=reattestation_failed surface=claude-code cause=attestation_deadline", "requested": true}

    {"surface": "madv-surface", "fault": "silence", "presented": false, "code": 1, "component": "reattest", "detail": "step=reattest execution=reviewer failure=reattestation_failed surface=madv-surface cause=attestation_deadline", "requested": true}

## Control 12, exact redaction — offline

The founder command wrote the synthetic canary to the disposable ledger. The exporter used an entirely synthetic process environment.

Source sanitized-export.jsonl, SHA-256 04c62d6bcca523774d85e244c17dae56216b7989fc5c579524625a85a0d86d3e.

    {"sent": true, "sourceContains": true, "exitCode": 0, "files": [{"name": "README.txt", "containsCanary": false, "replaced": false}, {"name": "ledger-sanitized.json", "containsCanary": false, "replaced": true}, {"name": "manifest.json", "containsCanary": false, "replaced": false}]}

## Plan §2D item 2, malformed host frames — offline

The M3 malformed-frame observer used its actual host decoder and transport-stand-in.ts for each surface.

Source malformed-frames.jsonl, SHA-256 bf16c337ee4dfd0f4ba085d0ebe81b5442093b6f689d7fec300de9e9f78c732f.

    {"surface": "claude-code", "fault": "payload", "active": "active", "endPhase": "closed", "parserReason": null, "decodeError": "MalformedFrameError: ready carries no payload", "cause": "claude-code attestation_malformed", "interruptions": ["identity_mismatch"], "frames": [[32, 9]]}

    {"surface": "claude-code", "fault": "unknown", "active": "active", "endPhase": "closed", "parserReason": null, "decodeError": "MalformedFrameError: unknown fact tag 255", "cause": "claude-code attestation_malformed", "interruptions": ["identity_mismatch"], "frames": [[32, 9]]}

    {"surface": "madv-surface", "fault": "payload", "active": "active", "endPhase": "closed", "parserReason": "malformed_stream", "decodeError": "MalformedFrameError: ready carries no payload", "cause": "madv-surface identity_mismatch", "interruptions": ["identity_mismatch"], "frames": [[32, 9]]}

    {"surface": "madv-surface", "fault": "unknown", "active": "active", "endPhase": "closed", "parserReason": "malformed_stream", "decodeError": "MalformedFrameError: unknown fact tag 255", "cause": "madv-surface identity_mismatch", "interruptions": ["identity_mismatch"], "frames": [[32, 9]]}

## Plan §2D item 3, expiry and failed attestation — offline

m4-stand-in.ts supplied each surface’s authentication failure after activation and its failed identity during attestation.

Source authentication-and-attestation.jsonl, SHA-256 b078e915d25a1fe0386a5d53eb4733e0b9af3c153009ef98cc30d84f0616cf2f.

    {"surface": "claude-code", "fault": "failed attestation", "presented": false, "code": 1, "component": "reattest", "detail": "step=reattest execution=builder failure=reattestation_failed surface=claude-code cause=identity_mismatch", "requested": true}

    {"surface": "claude-code", "fault": "expired authentication", "active": "active", "final": "closed", "cause": "auth_failed", "trace": ["claude-code attestation request", "madv-surface attestation request", "claude-code model request"], "monitorOrder": ["parser failure", "forward bytes"], "reason": "authentication_expired", "execution": "builder", "writer": "builder", "toolAccepted": false, "toolRan": false}

    {"surface": "madv-surface", "fault": "failed attestation", "presented": false, "code": 1, "component": "reattest", "detail": "step=reattest execution=reviewer failure=reattestation_failed surface=madv-surface cause=identity_mismatch", "requested": true}

    {"surface": "madv-surface", "fault": "expired authentication", "active": "active", "final": "closed", "cause": "auth_failed", "trace": ["claude-code attestation request", "madv-surface attestation request", "madv-surface model request"], "monitorOrder": ["parser failure", "forward bytes"], "reason": "authentication_expired", "execution": "reviewer", "writer": "reviewer", "toolAccepted": false, "toolRan": false}

## Limitations

No real surface ran. Controls 1 and 2 and the TUI half of control 3 use a test client for pending approvals because the composed runtime produces none. Control 6 uses both a test client and the composed runtime’s client.

The ledger omits the reason of a pause or close. A legal pty_terminate returns success and performs no termination under B19 item 4. The pair envelope has no organization field. The three registrations supply distinct organizations, so the shared-organization case cannot be encoded in an envelope.

At the binding base, the live terminator closes input and signals each governed process group. For a Founder close and for an interruption, the broker records session_closed when that callback returns. The callback does not wait for process exit, as Phase 3A design §9.5 requires. M4 leaves this defect for the act that commissions M6 and makes no claim about process exit when a close returns.

### Relative source imports

The M3 packet recorded the following source dependencies.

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
