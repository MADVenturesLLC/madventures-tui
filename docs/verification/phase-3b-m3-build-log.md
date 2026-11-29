# Phase 3B M3 build log

## Opening at the binding base

The local branch is `build/3b-m3-r1`. HEAD and the fetched origin/main both name
a7ceccbe96950b63646edc1dc6cc8590c957bf28, the binding base under B11.
Its first parent and ancestor is 2026cfd96ff34b6ebc44161479f23f105febc102.
Only docs/decisions/DEC-20261127-01-m2-records-and-m3.md and
docs/verification/phase-3a-correction-rounds.md differ. Log 008 records the clean
worktree, empty stash, and absence of the remote build branch. Log 009 records
the exact source inventories and the absence of both verification documents.
The Founder reported the three delivery directories empty at setup. Log 009 saw
only this session's numbered files in logs and empty evidence and pr directories.

The commission DEC-20261127-01 has SHA-256
78e2bed03efd2e466a224f4186971d06c51e7fb85e0b22f0db0e639cd99a4d97.
The prompt checksum verified at
ed699228da7e9924d7d175c89b0ca3d3accd1f1385b36e6cc41de9b0d8fbb1ca.
Log 011 verifies the 35 authority hashes, issued status and signatures. Log 012
reads the committed texts. The host reports Darwin arm64.

### Identity

Codex, based on OpenAI GPT-6. Exact model identifier and reasoning effort were
not shown. The assigned role is builder, actor session:codex/3b-m3-r1, execution
surface codex. The agent path is /root, mode Default. The harness reports
workspace-write and restricted network. The Founder reports on-request, in-person
review and no loaded MCP servers. A separate reviewer field was not shown.
The working directory is /Users/michaeldaley/builds/m3-r1. Git identity is
daley40-lab with 293512385+daley40-lab@users.noreply.github.com.

The visible functions were wait, request_user_input, request_user_input_async,
send_message_to_user_async and exec. Nested tools included apply_patch,
exec_command, write_stdin, clock__curr_time and the six names of Addendum 2 B4
across the nested inventory, deferred namespace and collaboration. Clock showed
sleep. Collaboration also showed followup_task, interrupt_agent, list_agents,
send_message and wait_agent. No other namespace was shown.

Governed CLI output in log 001

```text
WARNING: proceeding, even though we could not create PATH aliases: Operation not permitted (os error 1)
codex-cli 0.167.0
```

Runtime output from log 007, verified again in log 026

```text
/Users/michaeldaley/.bun/bin/bun
/Users/michaeldaley/.bun/bin/bunx
35d20dd0263e5c950194434b925454fdfa9ba6e4467da960410fa05b08a7a5b5  /Users/michaeldaley/.bun/bin/bun
1.4.2
744846f844374847c902b5e7fd59b4342a51ef99
```

### Committed source verification

The following quotes use base file line numbers. Gaps are marked. Log 014 also records the complete precondition selection.

apps/madbridge/src/tui/keyboard-router.ts

```text
258    const ptyData = resolvePtySequence(sequence, name, keyStr);
259    if (ptyData !== null) {
260      callbacks.onPtyWrite(ptyData);
```

packages/broker/src/command-legality.ts

```text
164    // Predicate 5 — active-writer identity. pty_input and pty_resize ONLY.
165    // pty_terminate is never gated here (mechanical fail-closed teardown must
166    // not be blockable by a non-writer). A current positive fencing token is
167    // necessary but not sufficient: an execution that exists but is not the
168    // active writer is refused here, whatever token it presents. A null
169    // activeWriterExecutionId fails this predicate for writer-only commands.
170    if (WRITER_ONLY_COMMAND_KINDS.has(kind)) {
171      const executionId = (command as { readonly executionId: string }).executionId;
172      if (snapshot.activeWriterExecutionId === null || executionId !== snapshot.activeWriterExecutionId) {
173        return { ok: false, error: "unauthorized", detail: "execution is not the active writer" };
174      }
```

packages/supervisor/src/build.ts

```text
23  import { invalidateToken, issueInitialToken } from "../../broker/src/fencing";
24  import { HOST_DEADLINES_MS, terminateChildGroup } from "../../pty-host/src/signals";
25  import {
26    createInProcessBrokerClient,
27    type InProcessBrokerClient,
28    type StampedBrokerSnapshot,
29  } from "../../broker/src/in-process-client";
30  import {
31    spawnPtyHost,
32    escalateWedgedHost,
33    type HostLaunchDescriptor,
34    type PtyHostHandle,
35  } from "../../broker/src/pty-host-supervisor";
36  import {
37    RuntimeBroker,
38    type GovernedProcessTerminator,
39    type LifecycleObservation,
40    type RuntimeBrokerDeps,
41    type RuntimeBrokerSources,
42  } from "../../broker/src/runtime-broker";
43  import { projectSnapshot } from "../../broker/src/snapshot";
44  import type { ExecutionSnapshot } from "../../broker/src/client";
(lines omitted)
460    const iterator = host.handle.facts()[Symbol.asyncIterator]();
(lines omitted)
643        const reason = cause === "auth_failed" ? "authentication_expired"
644          : cause === "child_exited" ? "child_failure"
645          : cause === "host_exited" ? "pty_host_failure"
646          : cause === "provider_error" || cause === "endpoint_refused" ? "adapter_failure" : "identity_mismatch";
(lines omitted)
870            client = createInProcessBrokerClient(brokerHandle, { kind: "founder_tui" });
(lines omitted)
1067              const adapterClient = createInProcessBrokerClient(brokerHandle, {
1068                kind: "execution",
1069                executionId: envelopeExecution.execution_id,
1070              });
(lines omitted)
1092            const issuedEvent = issueInitialToken(sessionId, envelope.initial_writer, {
1093              taskEnvelopeHash: envelope.envelope_hash,
1094              repositoryFingerprint: envelope.repository_fingerprint,
1095              previousEventHash: beforeHead,
1096              eventId: sources.nextEventId(),
1097              createdAt: sources.now(),
1098            });
```

packages/broker/src/in-process-client.ts

```text
268    function ingestOutputFrame(frame: OutputFrame): SequenceViolation | null {
269      const { sessionId, executionId, outputSeq, bytes } = frame;
270      const lastAccepted = outputSeqs.get(executionId) ?? 0;
271      const kind =
272        sessionId === broker.snapshotProjectionInput().lifecycle.sessionId
273          ? sequenceViolation(lastAccepted, outputSeq)
274          : "session_mismatch";
275      if (kind !== null) {
276        return { kind, stream: "output", lastAccepted, offered: outputSeq };
277      }
278      outputSeqs.set(executionId, outputSeq);
279      const queue = outputQueues.get(executionId) ?? [];
280      outputQueues.set(executionId, queue);
281      // Copied on ingest: the delivered frame's bytes is never the caller's array.
282      queue.push({ sessionId, executionId, outputSeq, bytes: new Uint8Array(bytes) });
283      for (const waiter of [...outputWaiters]) {
284        const delivered = waiter.executionId === executionId ? queue.shift() : undefined;
285        if (delivered !== undefined) {
286          waiter.settle({ done: false, value: delivered });
287        }
288      }
289      return null;
(lines omitted)
302    // output(executionId) does not end when its buffer is empty: it waits for the
303    // next frame and ends only when this client closes (DEC-20260929-01 B3).
304    function output(executionId: string): AsyncIterable<OutputFrame> {
305      return {
306        [Symbol.asyncIterator](): AsyncIterator<OutputFrame> {
307          const own = new Set<OutputWaiter>();
308          let finished = false;
309          return {
310            next(): Promise<IteratorResult<OutputFrame>> {
311              if (finished || closed) {
312                return Promise.resolve(iterationDone());
313              }
314              const queued = outputQueues.get(executionId)?.shift();
315              if (queued !== undefined) {
316                return Promise.resolve({ done: false, value: queued });
317              }
318              return new Promise((resolve) => {
319                const waiter: OutputWaiter = {
320                  executionId,
321                  settle: (result) => {
322                    outputWaiters.delete(waiter);
323                    own.delete(waiter);
324                    resolve(result);
325                  },
326                };
327                outputWaiters.add(waiter);
328                own.add(waiter);
329              });
330            },
331            return(): Promise<IteratorResult<OutputFrame>> {
332              finished = true;
333              for (const waiter of [...own]) {
334                waiter.settle(iterationDone());
335              }
336              return Promise.resolve(iterationDone());
337            },
338          };
339        },
340      };
(lines omitted)
343    async function request(command: BrokerCommand): Promise<BrokerResult> {
344      // Evaluate and dispatch the same values even when the caller supplies getters.
345      const captured = { ...command };
346      const commandId = captured.commandId;
347      const snapshot = projectSnapshot(broker.snapshotProjectionInput());
348      const legality = evaluateCommandLegality(captured, snapshot, evaluatedPrincipal);
349      if (!legality.ok) {
350        return { ok: false, commandId, error: legality.error, detail: legality.detail };
351      }
352      switch (captured.kind) {
353        case "session_pause":
354          await broker.pause(commandId);
355          break;
356        case "session_resume":
357          await broker.resume(commandId);
358          break;
359        case "session_close":
360          await broker.founderClose(commandId);
361          break;
362      }
363      return { ok: true, commandId, acceptedSnapshotSeq: deliveredSeq };
364    }
(lines omitted)
479  export function unsafeTestOnlyIngestOutputFrame(
480    client: InProcessBrokerClient,
481    executionId: string,
482    bytes: Uint8Array,
483  ): void {
484    seamsOf(client).ingestStamped(executionId, bytes);
485  }
(lines omitted)
496  export async function unsafeTestOnlyIngestRawOutputFrame(
497    client: InProcessBrokerClient,
498    frame: OutputFrame,
499  ): Promise<void> {
500    return seamsOf(client).ingestRaw(frame);
501  }
(lines omitted)
511  export async function unsafeTestOnlyOfferSnapshotSeq(
512    client: InProcessBrokerClient,
513    candidate: number,
514  ): Promise<void> {
515    return seamsOf(client).offerSnapshotSeq(candidate);
516  }
```

packages/broker/src/pty-host-supervisor.ts

```text
53  const HOST_ENTRY = "packages/pty-host/src/main.ts";
(lines omitted)
89  const subscriberCounts = new WeakMap<PtyHostHandle, () => number>();
90
91  export function subscriberCountForTest(handle: PtyHostHandle): number {
92    return subscriberCounts.get(handle)?.() ?? 0;
93  }
94
(lines omitted)
102  const waiterCounts = new WeakMap<PtyHostHandle, () => number>();
103
104  export function waiterCountForTest(handle: PtyHostHandle): number {
105    return waiterCounts.get(handle)?.() ?? 0;
106  }
107
(lines omitted)
119   */
120  const closeStdinCounts = new WeakMap<PtyHostHandle, () => number>();
121
122  export function closeStdinCallCountForTest(handle: PtyHostHandle): number {
123    return closeStdinCounts.get(handle)?.() ?? 0;
124  }
125
(lines omitted)
134   */
135  const terminateSendCounts = new WeakMap<PtyHostHandle, () => number>();
136
137  export function terminateSendCountForTest(handle: PtyHostHandle): number {
138    return terminateSendCounts.get(handle)?.() ?? 0;
139  }
140
(lines omitted)
201  }
202
203  /** Test-only observation of the phase. Module-private; not on the barrel. */
204  export function escalationPhaseForTest(handle: PtyHostHandle): EscalationPhase {
205    return escalationRecords.get(handle)?.phase ?? "none";
206  }
207
(lines omitted)
225  interface PendingAck {
226    /** The command whose acknowledgement is awaited. */
227    readonly ofKind: HostCommandFrame["kind"];
228    /** Settled with true on a matching ack, false on any terminal path. */
229    readonly settle: (acked: boolean) => void;
230    /** Resolves once, on the first settle. */
231    readonly promise: Promise<boolean>;
232    settled: boolean;
233  }
234
235  /** Registers/looks up the pending acknowledgement owned by a handle. */
236  const pendingAcks = new WeakMap<PtyHostHandle, PendingAck>();
237
238  /** Registers/looks up the supervisor-internal ack notifier for a handle. */
239  const ackNotifiers = new WeakMap<PtyHostHandle, (frame: HostFactFrame) => void>();
240
241  /**
242   * Test-only observability: whether a pending acknowledgement record is
243   * currently registered for a handle. Off the public contract and off the
244   * barrel. Proves requirement 3/4 — that no stale acknowledgement state
245   * survives a terminal path and can satisfy a later escalation.
246   */
247  const pendingAckProbes = new WeakMap<PtyHostHandle, () => boolean>();
248
249  export function pendingAckRegisteredForTest(handle: PtyHostHandle): boolean {
250    return pendingAckProbes.get(handle)?.() ?? false;
(lines omitted)
316  async function* factStream(proc: Bun.Subprocess): AsyncGenerator<HostFactFrame> {
317    const stdout = proc.stdout;
318    if (stdout === undefined || typeof stdout === "number") {
319      // stdout was not piped — the host cannot produce facts. This is a
320      // supervisor construction error, not a runtime condition.
321      throw new Error("pty-host supervisor: host stdout is not a stream");
322    }
323    const reader = stdout.getReader();
324    let buffer: Uint8Array<ArrayBuffer> = new Uint8Array(0);
325    try {
326      for (;;) {
327        const { done, value } = await reader.read();
328        if (done) break;
329        buffer = concatBytes(buffer, new Uint8Array(value));
330        for (;;) {
331          const decoded = decodeFact(buffer);
332          if (decoded === null) break;
333          yield decoded.frame;
334          buffer = buffer.subarray(decoded.consumed);
335        }
336      }
337    } finally {
338      reader.releaseLock();
339    }
340  }
(lines omitted)
364    const proc = Bun.spawn([BUN_EXECUTABLE, "--no-env-file", HOST_ENTRY], {
365      cwd: REPO_ROOT,
366      stdin: "pipe",
367      stdout: "pipe",
368      stderr: "pipe",
369      // Allowlisted environment ONLY — ambient inheritance is prohibited.
370      env: { ...descriptor.env },
371    });
(lines omitted)
519      // Production acknowledgement path (Greptile P1 remediation): every
520      // decoded host fact flows through this single pump, so settling the
521      // pending acknowledgement here means `escalateWedgedHost` observes the
522      // REAL host response — not an injected test signal. The notifier is
523      // registered at handle construction below.
524      ackNotify?.(frame);
(lines omitted)
657        if (queue.closed) {
658          if (pumpError !== null) throw pumpError;
659          return;
(lines omitted)
690        if (wake && queue.items.length === 0) {
691          if (pumpError !== null) throw pumpError;
692          return;
693        }
(lines omitted)
744    ackNotify = (frame: HostFactFrame): void => {
745      const pending = pendingAcks.get(handle);
746      if (pending === undefined || pending.settled) return;
747      const isMatchingAck = frame.kind === "ack" && frame.ofKind === pending.ofKind;
748      const isTerminationFirstFact = pending.ofKind === "terminate" && frame.kind === "termination_started";
749      if (isMatchingAck || isTerminationFirstFact) pending.settle(true);
750    };
751    pendingAckProbes.set(handle, () => {
752      const p = pendingAcks.get(handle);
(lines omitted)
883   * Timing (packet C3): `t_command` — the moment the terminate command is
884   * issued — is the SOLE anchor. The 250 ms acknowledgement period consumes
885   * the same absolute 500 ms hard-kill budget; there is no second grace
886   * window. Both kill attempts begin no later than `t_command + 500 ms`.
```

packages/broker/src/pty-host-protocol.ts

```text
33  export class MalformedFrameError extends Error {
(lines omitted)
36      this.name = "MalformedFrameError";
(lines omitted)
109      throw new MalformedFrameError("payload is not valid UTF-8");
(lines omitted)
114      throw new MalformedFrameError("payload is not valid JSON");
(lines omitted)
148          throw new MalformedFrameError("malformed launch payload");
(lines omitted)
157          throw new MalformedFrameError("malformed resize payload");
(lines omitted)
162        if (payload.byteLength !== 0) throw new MalformedFrameError("terminate carries no payload");
(lines omitted)
186  function decodeFactPayload(kind: HostFactFrame["kind"], payload: Uint8Array): HostFactFrame {
(lines omitted)
191          throw new MalformedFrameError("malformed launched payload");
(lines omitted)
196        if (payload.byteLength !== 0) throw new MalformedFrameError("ready carries no payload");
(lines omitted)
201          throw new MalformedFrameError("malformed ack payload");
(lines omitted)
208        if (payload.byteLength !== 0) throw new MalformedFrameError("termination_started carries no payload");
(lines omitted)
211        if (payload.byteLength !== 0) throw new MalformedFrameError("drained carries no payload");
(lines omitted)
216          throw new MalformedFrameError("malformed exited payload");
(lines omitted)
225    if (length > MAX_FRAME_BYTES) throw new MalformedFrameError(`frame exceeds MAX_FRAME_BYTES (${MAX_FRAME_BYTES})`);
(lines omitted)
236    if (length < 1) throw new MalformedFrameError("frame length must include at least the kind tag");
237    if (length > MAX_FRAME_BYTES) throw new MalformedFrameError(`frame exceeds MAX_FRAME_BYTES (${MAX_FRAME_BYTES})`);
(lines omitted)
253    if (kind === null) throw new MalformedFrameError(`unknown command tag ${decoded.tag}`);
(lines omitted)
261  export function decodeFact(buf: Uint8Array): { readonly frame: HostFactFrame; readonly consumed: number } | null {
(lines omitted)
265    if (kind === null) throw new MalformedFrameError(`unknown fact tag ${decoded.tag}`);
266    return { frame: decodeFactPayload(kind, decoded.payload), consumed: decoded.consumed };
```

packages/pty-host/src/main.ts

```text
739      } else if (frame.kind === "input" || frame.kind === "resize") {
740        // A terminal write/resize failure must not escape the steady-state
741        // loop: an unguarded throw would propagate out of runSteadyState and
742        // out of main, skipping close() — no drained, no exited, and no
743        // containment SIGTERM, so the child process group could survive.
744        // Fail closed instead: diagnose, mark the exit code, contain the
745        // child, and complete the session shutdown exactly once.
746        try {
747          if (frame.kind === "input") session.terminal.write(frame.bytes);
748          else session.terminal.resize(frame.cols, frame.rows);
749        } catch (err) {
750          const detail = err instanceof Error ? err.message : String(err);
751          process.stderr.write(`pty-host: terminal ${frame.kind} failed: ${detail}; containing the child\n`);
752          process.exitCode = 1;
753          await close({ announce: false, signal: true });
754          return;
755        }
756        emit({ kind: "ack", ofKind: frame.kind });
757      } else if (frame.kind === "terminate") {
```

packages/adapter-claude-code/src/live.ts

```text
6  export function encodeUserInput(text: string): string {
7    return JSON.stringify({ type: "user", message: { role: "user", content: text } }) + "\n";
8  }
(lines omitted)
122        if (!this.complete) {
123          this.complete = true;
124          this.passed();
125        }
(lines omitted)
149    const reader = new ClaudeReader(input, () => {
150      if (performance.now() >= deadline) { stop("attestation_deadline"); return; }
151      clearTimeout(timer);
152      resolve({ ok: true, evidenceKind: "actual_session", provider: "anthropic", model: input.model, cliVersion: reader.version });
153    });
154    async function consume(): Promise<void> {
155      try {
156        for await (const fact of input.host.handle.facts()) {
157          if (failed) break;
158          if (!reader.complete && performance.now() >= deadline) { stop("attestation_deadline"); break; }
159          if (fact.kind === "output" && fact.bytes) {
160            const cause = reader.push(fact.bytes);
161            if (cause) stop(cause);
162          } else if (reader.complete && fact.kind === "exited") {
163            stop(reader.finish() ?? "child_exited");
164          } else if (!reader.complete && (fact.kind === "exited" || fact.kind === "drained")) {
165            stop(reader.finish() ?? "attestation_missing");
166          }
167          if (failed) break;
168        }
169        if (!failed) stop(reader.complete ? "host_exited" : reader.finish() ?? "attestation_missing");
170      } catch { stop("attestation_malformed"); }
171      finally {
```

packages/adapter-madv-surface/src/index.ts

```text
55  export function encodeUserInput(text: string): string {
56    return JSON.stringify({ type: "user", message: { role: "user", content: text } }) + "\n";
57  }
```

packages/adapter-madv-surface/src/live.ts

```text
44      onAttested(version) {
45        if (performance.now() >= deadline) { stop("attestation_deadline"); return; }
46        clearTimeout(timer);
47        ready = true;
48        resolve({ ok: true, evidenceKind: "actual_session", provider: input.registration.provider,
49          model: input.model, cliVersion: version, sendUserInput });
50      },
(lines omitted)
59    function sendUserInput(text: string): boolean {
60      if (closed || !ready || failure) return false;
61      inspect(parser.beginRequest());
62      if (failure) return false;
63      clearTimeout(timer);
64      timer = setTimeout(() => inspect(parser.checkDeadline()), EVIDENCE_DEADLINE_MS);
65      try { write(encodeUserInput(text)); } catch { stop("provider_error"); }
66      return !failure;
67    }
68    async function consume(): Promise<void> {
69      try {
70        for await (const fact of input.host.handle.facts()) {
71          if (failure) break;
72          if (!ready && performance.now() >= deadline) { stop("attestation_deadline"); break; }
73          if (fact.kind === "output" && fact.bytes) inspect(parser.push(fact.bytes));
74          if (fact.kind === "exited") {
75            const handedOver = ready;
76            const exitCode = fact.code ?? 1;
77            const result = parser.finish(exitCode, fact.signal ?? null);
78            const detection = detectMadvFailure(input.registration.auth_failure_detection, { kind: "child_exit", exitCode });
79            if (detection && !parser.attestationFailure) stop(detection.cause, detection.reason);
80            else inspect(result);
81            if (handedOver && !failure) stop("child_exited");
82            return;
83          }
84          if (failure) break;
85        }
86        if (!failure) {
87          if (ready) stop("host_exited");
88          else inspect(parser.finish(0));
89        }
90      } catch { stop("identity_mismatch", "malformed_stream"); }
91      finally {
```

test/phase3b/child-end.ts

```text
72              const verdict = await attestMadvSession({ ...input, reportFailure(cause) {
73                input.reportFailure(cause);
74                reported = true;
75              } });
76              if (verdict.ok) {
77                send = verdict.sendUserInput;
78                if (before) {
```

packages/supervisor/test/build.test.ts

```text
57        executionId: "builder", fencingToken: active.fencingToken!, bytes: new Uint8Array([0, 27, 255]),
58      };
59      expect((await session.client.request(write)).ok).toBe(true);
60      expect((await session.client.request({
61        kind: "session_pause", commandId: "prereq-pause", sessionId: active.sessionId, reason: "test",
62      })).ok).toBe(true);
63      const paused = await session.client.getSnapshot();
64      expect(paused.phase).toBe("paused");
65      expect(paused.fencingToken).toBe(active.fencingToken);
66      expect((await session.client.request(write)).ok).toBe(false);
67      expect((await session.client.request({
```

test/phase3a/runtime-harness.ts

```text
318    // A private disposable home child also satisfies the shared-/tmp exclusion on Linux.
319    const root = mkdtempSync(join(realpathSync(user.homedir), ".madbridge-task48-"));
(lines omitted)
580      Object.defineProperty(client, "request", {
581        value: async (command: Parameters<BrokerClient["request"]>[0]) => {
582          const captured = { ...command };
583          if (captured.kind === "pty_input" && captured.bytes instanceof Uint8Array) captured.bytes = captured.bytes.slice();
584          const accepted = await underlying.request(captured);
585          if (!accepted.ok) return accepted;
586          if (captured.kind === "pty_input" || captured.kind === "pty_resize") {
587            const host = state!.hosts.find(host => host.executionId === captured.executionId);
588            if (host === undefined) throw new Error("FixtureWriterHostMissing");
589            host.handle.send(captured.kind === "pty_input" ? { kind: "input", bytes: captured.bytes }
590              : { kind: "resize", cols: captured.cols, rows: captured.rows });
(lines omitted)
623            } else if (options.wedgeHostAfter !== undefined) {
624              const host = state!.hosts[0]!, child = state!.children[0]!;
625              process.kill(host.hostPid, "SIGSTOP");
626              const outcome = await escalateWedgedHost(host.handle, child.pgid!, host.hostPid);
(lines omitted)
639            } else if (options.emitMalformedFrame !== undefined) {
640              // Inject raw fact bytes at the harness receive boundary through the production codec.
641              const bytes = options.emitMalformedFrame === "unknown"
642                ? new Uint8Array([0, 0, 0, 1, 255]) : new Uint8Array([0, 0, 0, 2, 1, 1]);
643              try { decodeFact(bytes); }
644              catch (error) {
645                if (!(error instanceof MalformedFrameError)) throw error;
646                faultReport.errorName = error.name;
647                faultReport.detectedMs = performance.now() - faultStarted;
648                await interrupt("pty_host_failure");
649              }
```

apps/madbridge/src/tui/components/agent-identity.ts

```text
83   * Truthfulness: a writer claim is only valid while the session is connected
84   * AND not interrupted AND no incident is active.
85   *   - `connected === false` → no current writer (retained data is historical)
86   *   - `sessionState === "interrupted"` → writing is frozen; the retained
87   *     token is incident evidence, not live authority
88   *   - `incident !== null` → an incident takes precedence; no writer claim
89   *
90   * The caller should render a `STREAM ENDED` / `WRITING FROZEN` /
91   * `SESSION INTERRUPTED` word instead. The retained token may still be
92   * displayed as incident evidence — just not as an active writer badge.
(lines omitted)
99    if (!state.connected) return false;
(lines omitted)
129  export function livenessWord(state: BrokerSnapshot | null): string {
130    if (!state) return "STREAM ENDED";
131    if (state.connected === null) return "UNKNOWN";
132    if (!state.connected) return "STREAM ENDED";
133    if (state.sessionState === "interrupted") return "WRITING FROZEN";
134    if (state.incident !== null) return "WRITING FROZEN";
135    return "LIVE";
```

apps/madbridge/src/tui/components/StatusBar.tsx

```text
43    const line = buildStatusLine({
44      connected,
45      sessionWord: state?.sessionState ?? "—",
46      ownerWord: describeOwner(state),
47      pendingCount: state?.pendingApprovals?.length ?? 0,
48      // Finding 2 fix: use the actual latest projected ledger sequence (max
(lines omitted)
106    const connToken = input.connected === null ? "UNKNOWN" : input.connected ? "CONNECTED" : "NOT CONNECTED";
(lines omitted)
347  function describeOwner(state: BrokerSnapshot | null): string {
348    if (!state) return "none";
349    const o = state.ownershipState;
350    const w = state.activeWriter;
351    const tok = state.fencingToken;
352    const suffix = tok === null ? " (token —)" : tok > 0 ? " #" + String(tok) : " (token none)";
353    switch (o) {
354      case null:
355        return "UNKNOWN";
356      case "free":
357        return "free";
358      case "owned":
359        return (w ?? "unknown") + suffix;
360      case "transfer-requested":
361        return "transfer-req" + suffix;
362      case "sender-released":
363        return "released" + suffix;
364      case "receiver-validating":
365        return "validating";
366      case "rejected":
367        return "rejected";
368    }
369  }
```

apps/madbridge/src/tui/live/subscribe.ts

```text
17            const snapshot = await client.getSnapshot();
18            if (signal.aborted) return;
19            next = clientSnapshotToProjection(snapshot);
20          } catch {
21            if (last && !signal.aborted) listener({ ...last, connected: false });
22            return;
23          }
24
25          const closed = next.connected === false;
26          if (closed || !isDeepStrictEqual(last, next)) {
27            last = next;
28            listener(next);
29          }
30          if (closed || signal.aborted) return;
31          await waitForSnapshotTick(signal);
32        }
33      }
34
35      // A listener that throws also ends its own subscription.
36      void read().catch(() => controller.abort());
37      return () => controller.abort();
```

apps/madbridge/src/tui/App.tsx

```text
114  interface AppProps {
115    /** External subscribe function to receive immutable broker snapshots. */
116    subscribe?: (listener: (snapshot: BrokerSnapshot) => void) => () => void;
117    /** PTY write callback — bytes go to the focused PTY. */
118    onPtyWrite?: (data: string) => void;
119    /** Approval resolution callback — sends typed event to broker. */
120    onApprovalResolve?: (event: ApprovalRequestEvent) => void;
121    /** Quit callback. */
122    onQuit?: () => void;
123    /** Fixture mode — permanently labels the view as fixture data. */
124    fixture?: boolean;
125    /** OMP catalog loader override (tests inject a deterministic stub; the
126     * production default shells out to the public `omp models ls --json`
127     * CLI once at mount). LOCAL UI data only. */
128    catalogLoader?: typeof loadOmpCatalog;
129  }
130
131  export function App({ subscribe, onPtyWrite, onApprovalResolve, onQuit, fixture = false, catalogLoader }: AppProps) {
(lines omitted)
163    const handlePtyWrite = useCallback((data: string) => {
164      onPtyWrite?.(data);
165    }, [onPtyWrite]);
(lines omitted)
313          onPtyWrite: handlePtyWrite,
```

apps/madbridge/test/tui-governance-surfaces.test.tsx

```text
481    test("15. Bare terminal bytes still reach the PTY byte-identically", async () => {
482      const ptyWrites: string[] = [];
483      const subscribe = makeSubscribe(makeSnapshot());
484      const setup = await testRender(
485        <App subscribe={subscribe} onPtyWrite={(d) => ptyWrites.push(d)} />,
486        { width: 120, height: 34 },
487      );
488      try {
489        // Bare 'a' should pass through to PTY
490        setup.mockInput.pressKey("a");
491        await setup.flush();
492        expect(ptyWrites).toEqual(["a"]);
493      } finally {
494        setup.renderer.destroy();
495      }
496    });
497
498    test("16. Seat keys are the default Alt+1/2/3; pane focus moved to Alt+4/5", () => {
(lines omitted)
974    test("43. No timer, animation, spinner, or timeline mechanism is introduced", () => {
975      // Re-use the Phase 1 static-source scan. This test fails if any forbidden
976      // timer/animation mechanism is added under src/tui/.
977      const { existsSync, readFileSync, readdirSync } = require("node:fs");
978      const { join } = require("node:path");
979      function listSourceFiles(dir: string): string[] {
980        if (!existsSync(dir)) return [];
981        const results: string[] = [];
982        for (const entry of readdirSync(dir, { withFileTypes: true })) {
983          const fullPath = join(dir, entry.name);
984          if (entry.isDirectory()) {
985            results.push(...listSourceFiles(fullPath));
986          } else if (entry.name.endsWith(".ts") || entry.name.endsWith(".tsx")) {
987            results.push(fullPath);
988          }
989        }
990        return results;
991      }
992      const tuiDir = join(process.cwd(), "apps/madbridge/src/tui");
993      const files = listSourceFiles(tuiDir);
994      expect(files.length).toBeGreaterThan(0);
995      const forbidden = [
996        /\bsetTimeout\b/,
997        /\bsetInterval\b/,
998        /\brequestAnimationFrame\b/,
999        /\bclearTimeout\b/,
1000        /\bclearInterval\b/,
1001        /from\s+["'].*spinner/i,
1002        /from\s+["'].*animate/i,
1003        /from\s+["'].*marquee/i,
1004      ];
1005      for (const file of files) {
1006        const source = readFileSync(file, "utf8");
1007        for (const pattern of forbidden) {
1008          if (pattern.test(source)) {
1009            throw new Error(`Forbidden pattern ${String(pattern)} found in ${file}`);
1010          }
1011        }
1012      }
1013    });
```

apps/madbridge/test/pty-focus.test.tsx

```text
61      // Updated per Founder commission GLM-20260918-FOUNDER-TUI-SEATS:
62      // Alt+1/2/3 are seat keys; antigravity moved to Alt+4, events to Alt+5.
63      // alt+1 IS a global action (terminal-deliverable Alt+digit)
64      expect(isGlobalAction("alt+1", bindings)).toBe(true);
65      expect(isGlobalAction("alt+2", bindings)).toBe(true);
66      expect(isGlobalAction("alt+3", bindings)).toBe(true);
67      expect(isGlobalAction("alt+4", bindings)).toBe(true);
68      expect(isGlobalAction("alt+5", bindings)).toBe(true);
(lines omitted)
73      // resolveKey returns the action for alt+ prefixed keys
74      expect(resolveKey("alt+1", bindings)).toBe("seat-builder");
75      expect(resolveKey("alt+2", bindings)).toBe("seat-architect");
76      expect(resolveKey("alt+3", bindings)).toBe("seat-operator");
77      expect(resolveKey("alt+4", bindings)).toBe("focus-antigravity");
78      expect(resolveKey("alt+5", bindings)).toBe("focus-events");
```

test/phase3a/harness-separation.test.ts

```text
16  const ROUTER_IMPORTER = "apps/madbridge/test/pty-focus.test.tsx";
(lines omitted)
20  // Drift requires review; these are expression exceptions, never file exclusions.
21  const EXCEPTIONS: Readonly<Record<string, { sha256: string; call?: string }>> = {
22    [ROUTER_IMPORTER]: { sha256: "2faefe54d7c9be2051bce621629203072515263d58bc69b31bd2fe927faedb01" },
23    "packages/protocol/src/adapter-registry.ts": {
24      sha256: "6d96ef306ae724f0f6a8e2979c1c89388b0a3c9e10ea99f1842be6387bd8c5b4", call: "source[Symbol.iterator]()",
25    },
26    "packages/protocol/src/lifecycle-events.ts": {
27      sha256: "9210012a505848a7379ab7b9cf9d840f33197de58f85b23c359653760479c603", call: "PAYLOAD_SHAPE[knownType](payload)",
28    },
29    "packages/supervisor/src/build.ts": {
30      sha256: "0b329d97e88a13bd58902fe7dd1afe971d52c61bbf310862230465fd1fdd3553", call: "host.handle.facts()[Symbol.asyncIterator]()",
31    },
32  };
```

apps/madbridge/test/tui-writers-stage.test.tsx

```text
968  describe("12. No new timer, animation, or timeline imports exist under src/tui/", () => {
969    function listSourceFiles(dir: string): string[] {
970      if (!existsSync(dir)) return [];
971      const results: string[] = [];
972      for (const entry of readdirSync(dir, { withFileTypes: true })) {
973        const fullPath = join(dir, entry.name);
974        if (entry.isDirectory()) {
975          results.push(...listSourceFiles(fullPath));
976        } else if (entry.name.endsWith(".ts") || entry.name.endsWith(".tsx")) {
977          results.push(fullPath);
978        }
979      }
980      return results;
981    }
982
983    test("no setTimeout/setInterval/requestAnimationFrame/spinner imports", () => {
984      const tuiDir = join(process.cwd(), "apps/madbridge/src/tui");
985      const files = listSourceFiles(tuiDir);
986      expect(files.length).toBeGreaterThan(0);
987
988      const forbidden = [
989        /\bsetTimeout\b/,
990        /\bsetInterval\b/,
991        /\brequestAnimationFrame\b/,
992        /\bclearTimeout\b/,
993        /\bclearInterval\b/,
994        // Animation/spinner libraries
995        /from\s+["'].*spinner/i,
996        /from\s+["'].*animate/i,
997        /from\s+["'].*marquee/i,
998      ];
999
1000      for (const file of files) {
1001        const source = readFileSync(file, "utf8");
1002        for (const pattern of forbidden) {
1003          if (pattern.test(source)) {
1004            // tslint:disable-next-line: no-console
1005            throw new Error(`Forbidden pattern ${String(pattern)} found in ${file}`);
1006          }
1007        }
1008      }
1009    });
1010  });
```

test/phase3a/architecture-phase3a.test.ts

```text
541  function findRegisteredSurfaceCollectionsInSource(sourceText: string, fileName: string): number[] {
542    const sourceFile = ts.createSourceFile(
543      fileName,
544      sourceText,
545      ts.ScriptTarget.Latest,
546      /* setParentNodes */ true,
547      scriptKindFor(fileName),
548    );
549    const lineNumbers: number[] = [];
550
551    const visit = (node: ts.Node): void => {
552      const elements =
553        mapInitializerKeyElements(node) ??
554        collectionInitializerElements(node) ??
555        mutableCollectionWriteArguments(node);
556      if (elements) {
557        const carriesRegisteredSurface = elements.some((el) => {
558          const unwrapped = unwrapTransparentExpression(el);
559          return (
560            ts.isStringLiteralLike(unwrapped) &&
561            REGISTERED_SURFACE_IDS.has((unwrapped as ts.StringLiteralLike).text)
562          );
563        });
564        if (carriesRegisteredSurface) {
565          const start = node.getStart(sourceFile);
566          lineNumbers.push(sourceFile.getLineAndCharacterOfPosition(start).line + 1);
567        }
568      }
569      node.forEachChild(visit);
570    };
571    visit(sourceFile);
572    return lineNumbers;
573  }
574
575  /**
576   * Scan production source under a repository root for surface-admission
577   * collections outside the sanctioned adapter registry, excluding the
578   * untouched packages/policy/ package. Detection is the union of two
579   * strategies: the legacy identifier-name pattern (KNOWN_SURFACES,
580   * allowedSurfaces, SUPPORTED_SURFACES) and syntax-aware detection of any
581   * collection carrying a registered SurfaceId value — by initializer or by
582   * mutable write — whatever its name. Fails closed if packages/ or apps/ is
583   * absent.
584   */
585  function scanAdmissionSources(root: string): AdmissionViolation[] {
586    if (!existsSync(join(root, "packages")) || !existsSync(join(root, "apps"))) {
587      throw new Error(
588        `Phase 3A admission-source scan: required packages/ and apps/ roots not found under ${root}`,
589      );
590    }
591    const violations: AdmissionViolation[] = [];
592    for (const file of enumerateProductionFiles(root)) {
593      const rel = toPortablePath(relative(root, file));
594      if (rel === ADAPTER_REGISTRY_PATH) continue;
595      if (rel.startsWith("packages/policy/")) continue;
596
597      const sourceText = readFileSync(file, "utf8");
598      const lines = sourceText.split(/\r?\n/);
599      const flaggedLines = new Set<number>();
600      lines.forEach((lineText, idx) => {
601        if (ADMISSION_LIST_PATTERN.test(lineText)) {
602          flaggedLines.add(idx + 1);
603        }
604      });
605      for (const lineNumber of findRegisteredSurfaceCollectionsInSource(sourceText, rel)) {
606        flaggedLines.add(lineNumber);
607      }
608
609      for (const lineNumber of [...flaggedLines].sort((a, b) => a - b)) {
610        violations.push({ file: rel, line: lineNumber, text: lines[lineNumber - 1]!.trim() });
611      }
612    }
613    return violations.sort((a, b) =>
614      a.file === b.file ? a.line - b.line : a.file < b.file ? -1 : 1,
615    );
616  }
617
618  describe("Phase 3A admission authority", () => {
619    test("adapter-registry.ts is the only production admission source", () => {
620      const violations = scanAdmissionSources(REPO_ROOT);
621      expect(violations.map(reportAdmission)).toEqual([]);
622    });
(lines omitted)
1780  describe("Task 34: no broker.sock path is reachable", () => {
1781    // 15s test budget: the plan's 5,000 ms deadline belongs to EACH child,
1782    // and this test launches two children in sequence (CLI + TUI).
1783    test("launching every production entry point in bounded isolated processes creates no broker.sock", async () => {
1784      // ── CLI path: `start --json` must fail closed with the exact gate body.
1785      await runEntryPath({
1786        args: ["apps/madbridge/src/cli.ts", "start", "--json"],
1787        assertOutcome: assertCliOutcome,
1788      });
1789
1790      // ── TUI path (default production form, no --fixture): readiness is the
1791      // StatusBar's honest disconnected word. DEVIATION FROM PLAN LITERAL
1792      // (disclosed): Step 1 names wide-form "NOT CONNECTED"; at this base the
1793      // piped renderer emits the medium-format token "NOCONN" (same fact,
1794      // same buildStatusLine path), empirically probed at the task base.
1795      // The TUI is terminated by the runner (SIGTERM/SIGKILL discipline);
1796      // those are expected cleanup outcomes, not unexpected signals.
1797      await runEntryPath({
1798        args: ["apps/madbridge/src/tui/main.tsx"],
1799        readiness: (out) => out.includes("NOCONN"),
1800        assertOutcome: (r) => expect(tuiPathFailures(r)).toEqual([]),
1801      });
1802    }, 15_000);
(lines omitted)
1994  const CHILD_ENV = { PATH: process.env.PATH ?? "" };
1995  const TUI_READY = (out: Buffer): boolean => out.includes("NOCONN");
```

test/phase3b/separation.test.ts

```text
1  import { expect, test } from "bun:test";
2  import { readdirSync, readFileSync } from "node:fs";
3  import { join } from "node:path";
4  import ts from "typescript";
5  import { runTransactionalBuild } from "../../packages/supervisor/src/index";
6  import { closeOfflineBuild, offlineStart } from "./offline";
7
8  const apps = join(import.meta.dir, "../../apps");
9  const seams = new Set(["runTransactionalBuildWithDependencies", "runPurePreflightWithDependencies"]);
10  const internalModule = /(?:^|\/)supervisor\/src\/(?:build|preflight)(?:\.[cm]?[jt]s)?$/;
11
12  function* appSources(directory: string): Generator<string> {
13    for (const entry of readdirSync(directory, { withFileTypes: true })) {
14      const path = join(directory, entry.name);
15      if (entry.isDirectory() && entry.name !== "node_modules") yield* appSources(path);
16      if (entry.isFile() && /\.[cm]?[jt]sx?$/.test(entry.name)) yield path;
17    }
18  }
19
20  function usesSeam(node: ts.Node): boolean {
21    if (ts.isImportSpecifier(node) || ts.isExportSpecifier(node)) {
22      return seams.has((node.propertyName ?? node.name).text);
23    }
24    if (ts.isImportDeclaration(node) && ts.isStringLiteral(node.moduleSpecifier)
25        && internalModule.test(node.moduleSpecifier.text) && node.importClause?.namedBindings
26        && ts.isNamespaceImport(node.importClause.namedBindings)) return true;
27    if (ts.isExportDeclaration(node) && !node.exportClause && node.moduleSpecifier
28        && ts.isStringLiteral(node.moduleSpecifier) && internalModule.test(node.moduleSpecifier.text)) return true;
29    if (ts.isPropertyAccessExpression(node) && seams.has(node.name.text)) return true;
30    if (ts.isElementAccessExpression(node) && ts.isStringLiteral(node.argumentExpression)
31        && seams.has(node.argumentExpression.text)) return true;
32    if (ts.isBindingElement(node)) {
33      const key = node.propertyName ?? node.name;
34      if ((ts.isIdentifier(key) || ts.isStringLiteral(key)) && seams.has(key.text)) return true;
35    }
36    return ts.forEachChild(node, child => usesSeam(child) || undefined) === true;
37  }
38
39  test("application code imports neither internal supervisor seam", () => {
40    const imports: string[] = [];
41    for (const path of appSources(apps)) {
42      const text = readFileSync(path, "utf8");
43      if (!text.includes("WithDependencies") && !text.includes("supervisor/src/")) continue;
44      if (usesSeam(ts.createSourceFile(path, text, ts.ScriptTarget.Latest))) imports.push(path);
45    }
46    expect(imports).toEqual([]);
47  });
48
49  test("the original public build still fails closed without an attester", async () => {
50    const fixture = offlineStart();
51    try {
52      const result = await runTransactionalBuild({
53        sessionId: "offline-no-attester", envelope: fixture.envelope, plan: fixture.plan,
54      });
55      try {
56        expect(result.ok).toBe(false);
57        if (!result.ok) {
58          expect(result.failedStep).toBe("reattest");
59          expect(result.failure).toBe("reattestation_failed");
60          expect(result.detail).toBe("step=reattest execution=builder failure=reattestation_failed");
61          expect(result.partialState.completedSteps).not.toContain("activate");
62        }
63      } finally { await closeOfflineBuild(result); }
64    } finally { fixture.dispose(); }
65  }, 15000);
```

Second-pane references at the base, including the stable action

```text
HEAD:apps/madbridge/src/tui/App.tsx:19:// Claude, Antigravity, and Events focus are ALL inert.
HEAD:apps/madbridge/src/tui/App.tsx:28:import { AntigravityPane } from "./panes/AntigravityPane";
HEAD:apps/madbridge/src/tui/App.tsx:76:  antigravityOutput: string;
HEAD:apps/madbridge/src/tui/App.tsx:86:  | { type: "pty-output"; pane: "claude" | "antigravity"; data: string };
HEAD:apps/madbridge/src/tui/App.tsx:109:      return { ...state, antigravityOutput: state.antigravityOutput + action.data };
HEAD:apps/madbridge/src/tui/App.tsx:145:    antigravityOutput: "",
HEAD:apps/madbridge/src/tui/App.tsx:341:  // The docked agent is whichever of Claude/Antigravity is NOT focused.
HEAD:apps/madbridge/src/tui/App.tsx:345:  const antigravityFocused = ui.focus === "antigravity";
HEAD:apps/madbridge/src/tui/App.tsx:411:            {antigravityFocused && (
HEAD:apps/madbridge/src/tui/App.tsx:412:              <AntigravityPane active={true} state={state} ptyOutput={ui.antigravityOutput} />
HEAD:apps/madbridge/src/tui/App.tsx:423:              // Antigravity is focused → Claude is docked.
HEAD:apps/madbridge/src/tui/App.tsx:426:            {!antigravityFocused && !governanceFocused && !eventsFocused && (
HEAD:apps/madbridge/src/tui/App.tsx:427:              // Claude is focused → Antigravity is docked.
HEAD:apps/madbridge/src/tui/App.tsx:428:              <DockStrip surface="antigravity" state={state} ptyOutput={ui.antigravityOutput} />
HEAD:apps/madbridge/src/tui/App.tsx:434:                <DockStrip surface="antigravity" state={state} ptyOutput={ui.antigravityOutput} />
HEAD:apps/madbridge/src/tui/App.tsx:441:                <DockStrip surface="antigravity" state={state} ptyOutput={ui.antigravityOutput} />
HEAD:apps/madbridge/src/tui/App.tsx:452:            {antigravityFocused && (
HEAD:apps/madbridge/src/tui/App.tsx:453:              <AntigravityPane active={true} state={state} ptyOutput={ui.antigravityOutput} />
HEAD:apps/madbridge/src/tui/components/DockStrip.tsx:48://   1. agent identity            (ANTIGRAVITY / CLAUDE CODE)
HEAD:apps/madbridge/src/tui/components/PaneTabs.tsx:26:  { target: "antigravity", label: "AGY" },
HEAD:apps/madbridge/src/tui/components/agent-identity.ts:14:export type AgentSurface = CliSurface; // "claude-code" | "antigravity"
HEAD:apps/madbridge/src/tui/components/agent-identity.ts:40:  return surface === "claude-code" ? "CLAUDE CODE" : "ANTIGRAVITY";
HEAD:apps/madbridge/src/tui/hooks/useKeyboard.ts:38:        case "focus-antigravity":
HEAD:apps/madbridge/src/tui/hooks/useKeyboard.ts:39:          opts.onFocusChange("antigravity");
HEAD:apps/madbridge/src/tui/keybindings.ts:4:// Override via FOUNDER_TUI_KEYS env var: "alt+1:focus-claude,alt+2:focus-antigravity,..."
HEAD:apps/madbridge/src/tui/keybindings.ts:13:// Alt+4 (antigravity) and Alt+5 (events); "focus-claude" and
HEAD:apps/madbridge/src/tui/keybindings.ts:23:  | "focus-antigravity"
HEAD:apps/madbridge/src/tui/keybindings.ts:40:  { key: "alt+4", action: "focus-antigravity" },
HEAD:apps/madbridge/src/tui/keyboard-router.ts:84: * 3. focus === "governance" (Claude, Antigravity, Events are ALL inert)
HEAD:apps/madbridge/src/tui/keyboard-router.ts:101:  // 3. Only governance focus authorizes — Claude, Antigravity, Events
HEAD:apps/madbridge/src/tui/keyboard-router.ts:165:      case "focus-antigravity":
HEAD:apps/madbridge/src/tui/keyboard-router.ts:166:        callbacks.onFocusChange("antigravity");
HEAD:apps/madbridge/src/tui/keyboard-router.ts:167:        return { ...state, focus: "antigravity" };
HEAD:apps/madbridge/src/tui/main.tsx:41:  const antigravity: ExecutionIdentity = {
HEAD:apps/madbridge/src/tui/main.tsx:42:    execution_id: "exec-antigravity",
HEAD:apps/madbridge/src/tui/main.tsx:44:    surface: parseSurfaceId("antigravity"),
HEAD:apps/madbridge/src/tui/main.tsx:59:    executions: [claude, antigravity],
HEAD:apps/madbridge/src/tui/main.tsx:88:    executions: [claude, antigravity],
HEAD:apps/madbridge/src/tui/panes/AntigravityPane.tsx:1:// apps/madbridge/src/tui/panes/AntigravityPane.tsx
HEAD:apps/madbridge/src/tui/panes/AntigravityPane.tsx:2:// Antigravity stage pane — projects the Antigravity execution surface.
HEAD:apps/madbridge/src/tui/panes/AntigravityPane.tsx:5://   - "ANTIGRAVITY" label
HEAD:apps/madbridge/src/tui/panes/AntigravityPane.tsx:7://   - "WRITER tok#N" only when Antigravity's execution_id === state.activeWriter
HEAD:apps/madbridge/src/tui/panes/AntigravityPane.tsx:14:// Antigravity used border={true}).
HEAD:apps/madbridge/src/tui/panes/AntigravityPane.tsx:27:export interface AntigravityPaneProps {
HEAD:apps/madbridge/src/tui/panes/AntigravityPane.tsx:33:export function AntigravityPane({ active, state, ptyOutput }: AntigravityPaneProps) {
HEAD:apps/madbridge/src/tui/panes/AntigravityPane.tsx:34:  const surface = "antigravity" as const;
HEAD:apps/madbridge/src/tui/panes/AntigravityPane.tsx:41:  const headerParts: string[] = ["ANTIGRAVITY"];
HEAD:apps/madbridge/src/tui/panes/ClaudePane.tsx:12:// Border: borderStyle="single" consistently (matches AntigravityPane).
HEAD:apps/madbridge/src/tui/panes/GovernancePane.tsx:62:  const agy = state.executions?.find((e) => e.surface === "antigravity");
HEAD:apps/madbridge/src/tui/panes/GovernancePane.tsx:81:  rows.push("Antigravity: " + (agy?.execution_id ?? "—"));
HEAD:apps/madbridge/src/tui/types.ts:13:export type FocusTarget = "claude" | "antigravity" | "governance" | "events";
HEAD:apps/madbridge/src/tui/keybindings.ts:4:// Override via FOUNDER_TUI_KEYS env var: "alt+1:focus-claude,alt+2:focus-antigravity,..."
HEAD:apps/madbridge/src/tui/keybindings.ts:13:// Alt+4 (antigravity) and Alt+5 (events); "focus-claude" and
HEAD:apps/madbridge/src/tui/keybindings.ts:23:  | "focus-antigravity"
HEAD:apps/madbridge/src/tui/keybindings.ts:40:  { key: "alt+4", action: "focus-antigravity" },
HEAD:apps/madbridge/test/pty-focus.test.tsx:62:    // Alt+1/2/3 are seat keys; antigravity moved to Alt+4, events to Alt+5.
HEAD:apps/madbridge/test/pty-focus.test.tsx:67:    expect(isGlobalAction("alt+4", bindings)).toBe(true);
HEAD:apps/madbridge/test/pty-focus.test.tsx:77:    expect(resolveKey("alt+4", bindings)).toBe("focus-antigravity");
HEAD:apps/madbridge/test/pty-focus.test.tsx:86:    process.env.FOUNDER_TUI_KEYS = "alt+a:focus-claude,alt+s:focus-antigravity";
HEAD:apps/madbridge/test/pty-focus.test.tsx:90:    expect(resolveKey("alt+s", bindings)).toBe("focus-antigravity");
```

The two source pins match line 30 and line 22 respectively

```text
0b329d97e88a13bd58902fe7dd1afe971d52c61bbf310862230465fd1fdd3553  packages/supervisor/src/build.ts
2faefe54d7c9be2051bce621629203072515263d58bc69b31bd2fe927faedb01  apps/madbridge/test/pty-focus.test.tsx
```

The A10 blobs for runtime-harness.ts, preflight.ts and preflight.test.ts are respectively 8e63d73f723c3fa7eea2e300c3e378e107957b0b, 2edb02c049dea7b65e5d546bdac35b0933eeb95b and 67f95abdcf8fa75f8c296bc8cbf4fb5e378ce214.

Precondition 4. Logs 016, 035 and 043 show the supervisor imports, live-module imports, callers and test seam names. Application imports of the supervisor entry point occur in live/composition.ts and live/subscribe.ts. Application call matches for the composer and subscriber are their definitions. Production has no importer of either broker module's test seams.

```text
HEAD:apps/madbridge/src/tui/live/composition.ts:6:  type PartialBuildState, type PreflightInput } from "../../../../../packages/supervisor/src/index";
HEAD:apps/madbridge/src/tui/live/subscribe.ts:3:import { waitForSnapshotTick } from "../../../../../packages/supervisor/src/index";
HEAD:packages/adapter-madv-surface/test/exit-causes.test.ts:7:import { runLiveTransactionalBuild, runPurePreflight } from "../../supervisor/src/index";
HEAD:test/phase3b/child-end.ts:6:import { runLiveTransactionalBuild, runPurePreflight } from "../../packages/supervisor/src/index";
HEAD:test/phase3b/offline.ts:5:import { rollbackBuild, type BuildResult, type LaunchPlan } from "../../packages/supervisor/src/index";
HEAD:test/phase3b/preflight-input.ts:5:import type { PreflightInput } from "../../packages/supervisor/src/index";
HEAD:test/phase3b/scenarios.ts:5:import { runPurePreflight, runLiveTransactionalBuild } from "../../packages/supervisor/src/index";
HEAD:test/phase3b/separation.test.ts:5:import { runTransactionalBuild } from "../../packages/supervisor/src/index";
HEAD:apps/madbridge/src/tui/live/composition.ts:7:import { settingsSources } from "./settings-sources";
HEAD:apps/madbridge/src/tui/live/settings-sources.ts:3:import { managedSettingsDirectory } from "./managed-settings";
HEAD:apps/madbridge/src/tui/live/subscribe.ts:5:import { clientSnapshotToProjection } from "./projection";
HEAD:scripts/phase3b/recorded-frames.tsx:8:import { composeLiveSession } from "../../apps/madbridge/src/tui/live/composition";
HEAD:scripts/phase3b/recorded-frames.tsx:9:import { clientSnapshotToProjection } from "../../apps/madbridge/src/tui/live/projection";
HEAD:test/phase3b/child-end.ts:5:import { createStartAttesters, composeLiveSession } from "../../apps/madbridge/src/tui/live/composition";
HEAD:test/phase3b/projection.test.ts:4:import { clientSnapshotToProjection as project } from "../../apps/madbridge/src/tui/live/projection";
HEAD:test/phase3b/scenarios.ts:4:import { composeLiveSession, createStartAttesters } from "../../apps/madbridge/src/tui/live/composition";
HEAD:test/phase3b/settings-sources.test.ts:4:import { managedSettingsDirectory } from "../../apps/madbridge/src/tui/live/managed-settings";
HEAD:test/phase3b/settings-sources.test.ts:5:import { settingsSources } from "../../apps/madbridge/src/tui/live/settings-sources";
HEAD:test/phase3b/subscribe.test.ts:3:import { subscribeToClient } from "../../apps/madbridge/src/tui/live/subscribe";
HEAD:apps/madbridge/src/tui/live/composition.ts:54:export async function composeLiveSession(start: Start): Promise<Result> {
HEAD:apps/madbridge/src/tui/live/subscribe.ts:7:export function subscribeToClient(client: BrokerClient) {
HEAD:scripts/phase3b/recorded-frames.tsx:17:    const outcome = await composeLiveSession({ ...f.start, async present(presented) {
HEAD:test/phase3b/child-end.ts:91:      const built = await composeLiveSession({ ...f.start, present: client => observeActive(client) });
HEAD:test/phase3b/scenarios.ts:58:      outcome = await composeLiveSession({ envelope: f.envelope, preflight: { ...f.input, signal: controller.signal },
HEAD:test/phase3b/scenarios.ts:124:    const starting = composeLiveSession({
HEAD:test/phase3b/subscribe.test.ts:44:  const off = subscribeToClient(source.client)(frame => { seen.push(frame); });
HEAD:test/phase3b/subscribe.test.ts:62:    const off = subscribeToClient(source.client)(frame => { seen.push(frame); });
HEAD:test/phase3b/subscribe.test.ts:78:    const off = subscribeToClient(source.client)(frame => { seen.push(frame); });
HEAD:test/phase3b/subscribe.test.ts:90:  const off = subscribeToClient(source.client)(frame => { seen.push(frame); });
HEAD:test/phase3b/subscribe.test.ts:99:  const stop = subscribeToClient(parked.client)(frame => { late.push(frame); });
```

```text
HEAD:packages/supervisor/test/build-rollback.test.ts:34:import * as supervisorIndex from "../src/index";
HEAD:packages/supervisor/test/live-port.test.ts:2:import { runLiveTransactionalBuild, type LiveReattestationInput } from "../src/index";
HEAD:packages/supervisor/test/snapshot-timer.test.ts:3:import { waitForSnapshotTick } from "../src/index";
(lines omitted)
HEAD:tsconfig.json:38:      "@madventures/supervisor": ["./packages/supervisor/src/index.ts"]
```

### Baseline

Log 023 installed 51 packages. Log 024 verified the lockfile at
a4456b4e2133404912b477ccf0196e4cfa41aed132f117d5ef85d4a25ce99830
before and after installation and restored the executable bit on
packages/founder-act/src/main.ts. The tree was clean. Log 025 completed
the no-emit type check with no diagnostic. Log 027 released the suite
at load 1.93. Log 031 began with load 1.67. Log 045 lists each test,
its full name and its result. All 2139 tests across 168 files passed.

```text
 2139 pass
 0 fail
 28427 expect() calls
Ran 2139 tests across 168 files. [279.25s]
```

## Task detail before implementation

### R1. Live output producer

Use a live-founder-only factory in in-process-client.ts, imported directly by
build.ts alone. Return the ordinary client and a private frame delivery
function separately to the build. Leave the generic public constructor and
package exports available to existing callers. Share the client's frame
admission and awaited interruption implementation with the raw test seam.
The build binds a per-execution callback carrying the session and the next
sequence, starting at one. The two adapters deliver output only after parser
consumption through their existing fact loops. The unit of a host fact is its
read, with attestation and monitor state observed at the handover. Keep one
parser, its partial line and its subscription. Exercise a mixed read explicitly.

Use a new test/phase3b/transport.ts helper and transport-stand-in.ts. Start
with the disposable M1 fixture, change its envelope's initial writer and
recompute its canonical hash. Install the authorized probe and stand-in
launchers in its private bin, with home-child storage and TMPDIR. Use real
production preflight, live build, host, attesters and client. Sequence tests
use a recorded fact observer only as an independent witness. Subsequent
requirements reuse this harness. No attestation message becomes pane output.

### R2. Buffer and App

Add apps/madbridge/src/tui/live/retention.ts. Keep frame boundaries and owned
bytes, evict oldest bytes/lines first, including a partial oldest frame where
needed. A retained frame has surviving bytes (or an empty frame marker).
Count CRLF once even across frames, lone CR and LF each once, and a nonempty
unterminated tail once. Keep independent cumulative and retained frame/byte
counts, with named limits of 10000 lines and 2097152 bytes. In App.tsx
subscribe once per bound execution to output, guard disposal and render from
independent retention buffers. Supply the raw client and projected snapshot
subscription as props. Only tests and the evidence script bind a client.
Keep the existing output path when absent. Show retained content in the dock
when a client supplies it. Use a scripted interleaved client to test routing.

### R3. Host dispatch

Extend the live-only constructor with dispatch to a build-owned bridge per
execution. Serialize input and resize for that execution. Check legality at
dispatch, copy mutable input bytes and use the current live host. Leave the
execution principals and unbridged clients on the baseline request path.
Reuse the production pending-ack registry, decoded-fact notifier, lifecycle
watch, monotonic clock and existing direct containment logic. In
pty-host-supervisor.ts register the kind before the write, arm a 250 ms
deadline and carry the original command timestamp into bypass containment.
Never restart a terminate acknowledgement window on an expired input or resize.
Start direct group and host kills within 500 ms. Interrupt with pty_host_failure.
Use the named existing 5-second outer bound in observation. In madv-surface
live.ts add a byte sender next to the text sender. It begins a parser request
and starts its evidence deadline before sending. Carry that callback privately
in the live build. Keep the text sender usable by child-end.ts. The extra
production timers are the command acknowledgement deadline in the supervisor
and the sender's evidence deadline in the adapter.

### R4. Line input

Add apps/madbridge/src/tui/live/line-buffer.ts. It imports the two encoders
by relative path from packages/adapter-claude-code/src/live.ts and
packages/adapter-madv-surface/src/index.ts. In App.tsx preserve the existing
keyboard router, consume focused-pane edits and submit one encoded line per
Enter. Empty buffers and nonsurface focus send nothing. Read the client snapshot
at submit, look up the focused surface's execution, and send one request with
session id, execution id and token. Display NO TOKEN for absence. For refusals
display the upper-case error code with spaces in place of underscores, including
STALE FENCING TOKEN, SESSION NOT WRITABLE, INCIDENT ACTIVE, UNAUTHORIZED,
INVALID DIMENSIONS, HOST UNAVAILABLE, INVALID COMMAND, SESSION MISMATCH,
EXECUTION NOT FOUND and INVARIANT FAILURE. Apply the same rule to the other
broker refusal codes. No automatic retries. Report actual content size from
each pane's layout callback. Cache last sent dimensions per execution.
Use a recording client for key and resize tests, a scripted refusing client
for the words, and the real client and child through App for usable input.

### R5. Second pane

Keep panes/AntigravityPane.tsx at its path and rename its exported component
MadvSurfacePane. Existing test/phase3b/absence.test.tsx imports it. Retain
Alt+4 and focus-antigravity. Use MADV-SURFACE for the stage and dock and MADV
for the tab. Change only the second pane's identity, labels, focus and bindings
in the enumerated presentation files. Preserve execution ids as opaque values,
including those provided by old tests. Preserve all base test and suite names.

### R6. Liveness and review findings

StatusBar.describeOwner and GovernancePane's writer/ownership presentation
use STREAM ENDED for a false connection. Audit both stages, DockStrip and their
shared agent-identity helper, which already use livenessWord. The projection,
subscriber, pacing helper and incident-evidence treatment stay as recorded.
EventLog rows are historical events. Exercise failed reads and closed clients
separately using subscribeToClient with a scripted snapshot reader. Cover
null and true, all token readers under both transfer kinds, and the actual
pacing promise settling before the interval after unsubscribe.

### R7. Malformed facts

Add unsafeTestOnlyInjectHostOutput in pty-host-supervisor.ts, off the barrel.
Connect its handle-keyed weak-map entry to the same byte accumulator before
decodeFact, preserving ordering with production reads and the existing pump
error path. Distinguish malformed payload and unknown tag, both surfaces,
after activation. Observe the monitor's actual failure report, interruption
row and client output. Never synthesize an interruption or replace the host.

### R8. Offline evidence

Write scripts/phase3b/m3-evidence.tsx using the shared test observations. Write
the ordered frames, acknowledged transport, usable input, both retention
limits, ended-stream presentations and malformed-frame observations under
evidence, hash them, and quote sanitized excerpts in the verification packet.
List the relative source imports of the line buffer and of all new test and
evidence modules alongside the pre-existing composition, subscribe and
export-evidence imports. Report that real surfaces have neither delivered a
frame nor received a line in M3.

### Existing tests

Under the pin exception, update only line 30 of
test/phase3a/harness-separation.test.ts with each build.ts change (R1 and R3).
The only allowed computed call remains host.handle.facts() followed by its
existing async-iterator invocation. The pinned focus test stays at its base
digest. Under the second-pane exception, replace the component/fixture
surface and its shown words at the applicable sites listed below. Leave test
titles, approval actors, model names, role values, key-action strings and
unrelated fixture evidence intact. For a B7 assertion requiring a previously
current writer only when disconnected, replace that expectation with the
liveness word and retain the assertion. Test 15 retains its original body.

```text
HEAD:apps/madbridge/test/tui-governance-surfaces.test.tsx:42:  surface: "claude-code" | "antigravity",
HEAD:apps/madbridge/test/tui-governance-surfaces.test.tsx:67:    executions: [makeExecution("claude-code"), makeExecution("antigravity")],
HEAD:apps/madbridge/test/tui-governance-surfaces.test.tsx:97:    actor: "antigravity",
HEAD:apps/madbridge/test/tui-governance-surfaces.test.tsx:114:    executions: [makeExecution("claude-code"), makeExecution("antigravity")],
HEAD:apps/madbridge/test/tui-governance-surfaces.test.tsx:131:      { seq: 2, type: "action_request", actor: "exec-antigravity", fencingToken: 2, hash: "def456", timestamp: "2026-08-08T12:05:00Z" },
HEAD:apps/madbridge/test/tui-governance-surfaces.test.tsx:170:    // antigravity is Alt+4 and events is Alt+5.
HEAD:apps/madbridge/test/tui-governance-surfaces.test.tsx:173:      antigravity: "4",
HEAD:apps/madbridge/test/tui-governance-surfaces.test.tsx:322:      expect(evt.actor).toBe("antigravity");
HEAD:apps/madbridge/test/tui-governance-surfaces.test.tsx:393:    process.env.FOUNDER_TUI_KEYS = "alt+1:focus-claude,alt+2:focus-antigravity,alt+3:focus-governance,alt+4:focus-events,alt+o:accept-approval,alt+x:reject-approval,alt+q:quit";
HEAD:apps/madbridge/test/tui-governance-surfaces.test.tsx:434:  test("12. Visible strip + Antigravity focus → inert", async () => {
HEAD:apps/madbridge/test/tui-governance-surfaces.test.tsx:437:    const setup = await renderApp(snapshot, 120, 34, "antigravity", {
HEAD:apps/madbridge/test/tui-governance-surfaces.test.tsx:501:    // Alt+1..4 pane-focus map moved: antigravity → Alt+4, events → Alt+5.
HEAD:apps/madbridge/test/tui-governance-surfaces.test.tsx:508:    expect(resolveKey("alt+4", bindings)).toBe("focus-antigravity");
HEAD:apps/madbridge/test/tui-governance-surfaces.test.tsx:808:      reviewStatus: { decision: "approved", comments: "LGTM", reviewedBy: "exec-antigravity", timestamp: "2026-08-08T12:35:00Z" },
HEAD:apps/madbridge/test/tui-governance-surfaces.test.tsx:816:      expect(frame).toContain("exec-antigravity");
HEAD:apps/madbridge/test/tui-governance-surfaces.test.tsx:825:      pendingTransfers: [{ id: "t1", from: "exec-claude-code", to: "exec-antigravity", reason: "handoff", fencingToken: 3, timestamp: "2026-08-08T12:20:00Z" }],
HEAD:apps/madbridge/test/tui-governance-surfaces.test.tsx:833:      expect(frame).toContain("exec-antigravity");
HEAD:apps/madbridge/test/tui-governance-surfaces.test.tsx:877:      expect(frame).toContain("ANTIGRAVITY");
HEAD:apps/madbridge/test/tui-governance-surfaces.test.tsx:898:    const setup = await renderApp(makeSnapshot({ activeWriter: "exec-claude-code", fencingToken: 3 }), 80, 24, "antigravity");
HEAD:apps/madbridge/test/tui-governance-surfaces.test.tsx:1049:    const setup = await renderApp(snapshot, 120, 34, "antigravity");
HEAD:apps/madbridge/test/tui-governance-surfaces.test.tsx:1086:    for (const focus of ["claude", "antigravity", "governance", "events"] as FocusTarget[]) {
HEAD:apps/madbridge/test/tui-governance-surfaces.test.tsx:1211:        reviewedBy: "exec-antigravity-with-very-long-name",
HEAD:apps/madbridge/test/tui-governance-surfaces.test.tsx:1231:        { execution_id: "exec-antigravity-gemini-pro-20250811-long-id", role: "independent-reviewer", surface: parseSurfaceId("antigravity"), model: "gemini-2.5-pro", provider: "google", independence_domain: "fixture-review-control", effort: "medium" },
HEAD:apps/madbridge/test/tui-governance-surfaces.test.tsx:1239:      expect(frame).toContain("Antigravity:");
HEAD:apps/madbridge/test/tui-governance-surfaces.test.tsx:1296:        actor: "exec-antigravity",
HEAD:apps/madbridge/test/tui-governance-surfaces.test.tsx:1358:        actor: "exec-antigravity",
HEAD:apps/madbridge/test/tui-governance-surfaces.test.tsx:1373:      // Actor field must be visible (compact label is fine, e.g. A:exec-antigravity)
HEAD:apps/madbridge/test/tui-governance-surfaces.test.tsx:1374:      expect(frame).toContain("exec-antigravity");
HEAD:apps/madbridge/test/tui-governance-surfaces.test.tsx:1394:        actor: "exec-antigravity-long-name",
HEAD:apps/madbridge/test/tui-governance-surfaces.test.tsx:1429:        actor: "exec-antigravity",
HEAD:apps/madbridge/test/tui-governance-surfaces.test.tsx:1480:    to: "exec-antigravity",
HEAD:apps/madbridge/test/tui-governance-surfaces.test.tsx:1496:    reviewedBy: "exec-antigravity",
HEAD:apps/madbridge/test/tui-governance-surfaces.test.tsx:1510:      expect(frame).toContain("exec-antigravity");
HEAD:apps/madbridge/test/tui-governance-surfaces.test.tsx:1544:      expect(frame).toContain("exec-antigravity");
HEAD:apps/madbridge/test/tui-truth-safety.test.tsx:70:        actor: "antigravity",
HEAD:apps/madbridge/test/tui-truth-safety.test.tsx:92:      { seq: 2, type: "action_request", actor: "exec-antigravity", fencingToken: 2, hash: "def456", timestamp: "2026-08-08T12:05:00Z" },
HEAD:apps/madbridge/test/tui-truth-safety.test.tsx:107:    actor: "antigravity",
HEAD:apps/madbridge/test/tui-truth-safety.test.tsx:540:      state: makeRouterState("antigravity"), snapshot: null, callbacks: cbs, bindings,
HEAD:apps/madbridge/test/tui-truth-safety.test.tsx:588:  test("Alt+Y from Antigravity focus emits nothing (no dialog)", () => {
HEAD:apps/madbridge/test/tui-truth-safety.test.tsx:592:      state: makeRouterState("antigravity"), snapshot: makeConnectedSnapshot(), callbacks: cbs, bindings,
HEAD:apps/madbridge/test/tui-truth-safety.test.tsx:636:  test("visible dialog + Antigravity focus emits nothing", () => {
HEAD:apps/madbridge/test/tui-truth-safety.test.tsx:640:      state: makeRouterState("antigravity", true, "approval-001"),
HEAD:apps/madbridge/test/tui-truth-safety.test.tsx:792:  test("validateApprovalResolution returns null for Antigravity focus", () => {
HEAD:apps/madbridge/test/tui-truth-safety.test.tsx:793:    const state = makeRouterState("antigravity", true, "approval-001");
HEAD:apps/madbridge/test/tui-truth-safety.test.tsx:908:    // Alt+1/2/3 switch seats; antigravity moved to Alt+4, events to Alt+5.
HEAD:apps/madbridge/test/tui-truth-safety.test.tsx:921:    expect(resolveKey(alt4, bindings)).toBe("focus-antigravity");
HEAD:apps/madbridge/test/tui-truth-safety.test.tsx:1124:  const focuses = ["CLAUDE", "ANTIGRAVITY", "GOVERNANCE", "EVENTS"];
HEAD:apps/madbridge/test/tui-truth-safety.test.tsx:1238:  test("visible dialog + Antigravity focus cannot resolve", async () => {
HEAD:apps/madbridge/test/tui-truth-safety.test.tsx:1251:      setup.mockInput.pressKey("4", { meta: true }); // Alt+4 = focus-antigravity
HEAD:apps/madbridge/test/tui-writers-stage.test.tsx:35:  surface: "claude-code" | "antigravity",
HEAD:apps/madbridge/test/tui-writers-stage.test.tsx:60:    executions: [makeExecution("claude-code"), makeExecution("antigravity")],
HEAD:apps/madbridge/test/tui-writers-stage.test.tsx:91:    executions: [makeExecution("claude-code"), makeExecution("antigravity")],
HEAD:apps/madbridge/test/tui-writers-stage.test.tsx:108:      { seq: 2, type: "action_request", actor: "exec-antigravity", fencingToken: 2, hash: "def456", timestamp: "2026-08-08T12:05:00Z" },
HEAD:apps/madbridge/test/tui-writers-stage.test.tsx:157:    // antigravity is Alt+4 and events is Alt+5.
HEAD:apps/madbridge/test/tui-writers-stage.test.tsx:160:      antigravity: "4",
HEAD:apps/madbridge/test/tui-writers-stage.test.tsx:176:  test("Claude focused produces a full-width Claude stage and an Antigravity dock", async () => {
HEAD:apps/madbridge/test/tui-writers-stage.test.tsx:183:      // Antigravity appears as a dock strip
HEAD:apps/madbridge/test/tui-writers-stage.test.tsx:184:      expect(frame).toContain("ANTIGRAVITY");
HEAD:apps/madbridge/test/tui-writers-stage.test.tsx:195:describe("2. Wide mode (120×34) Antigravity focus: reversed stage and dock", () => {
HEAD:apps/madbridge/test/tui-writers-stage.test.tsx:196:  test("Antigravity focused produces a full-width Antigravity stage and a Claude dock", async () => {
HEAD:apps/madbridge/test/tui-writers-stage.test.tsx:197:    const setup = await renderApp(makeSnapshot(), 120, 34, "antigravity");
HEAD:apps/madbridge/test/tui-writers-stage.test.tsx:201:      // Antigravity stage is visible
HEAD:apps/madbridge/test/tui-writers-stage.test.tsx:202:      expect(frame).toContain("ANTIGRAVITY");
HEAD:apps/madbridge/test/tui-writers-stage.test.tsx:217:  test("Antigravity focused while Claude remains WRITER tok#3", async () => {
HEAD:apps/madbridge/test/tui-writers-stage.test.tsx:218:    // activeWriter is exec-claude-code, focus is antigravity
HEAD:apps/madbridge/test/tui-writers-stage.test.tsx:219:    const setup = await renderApp(makeSnapshot(), 120, 34, "antigravity");
HEAD:apps/madbridge/test/tui-writers-stage.test.tsx:223:      // Antigravity is FOCUSED (stage)
HEAD:apps/madbridge/test/tui-writers-stage.test.tsx:234:    // Start with Claude as writer, Antigravity focused
HEAD:apps/madbridge/test/tui-writers-stage.test.tsx:253:      // Focus Antigravity
HEAD:apps/madbridge/test/tui-writers-stage.test.tsx:258:      // Claude dock has WRITER, Antigravity stage does not have WRITER badge
HEAD:apps/madbridge/test/tui-writers-stage.test.tsx:263:      // Now change activeWriter to exec-antigravity
HEAD:apps/madbridge/test/tui-writers-stage.test.tsx:265:        activeWriter: "exec-antigravity",
HEAD:apps/madbridge/test/tui-writers-stage.test.tsx:299:  test("Antigravity header shows reviewer role and gemini-2.5-pro model", async () => {
HEAD:apps/madbridge/test/tui-writers-stage.test.tsx:300:    const setup = await renderApp(makeSnapshot(), 120, 34, "antigravity");
HEAD:apps/madbridge/test/tui-writers-stage.test.tsx:413:      <DockStrip surface="antigravity" state={snapshot} ptyOutput={"line1\nline2\nline3\n"} />,
HEAD:apps/madbridge/test/tui-writers-stage.test.tsx:429:      <DockStrip surface="antigravity" state={snapshot} ptyOutput="" />,
HEAD:apps/madbridge/test/tui-writers-stage.test.tsx:445:      <DockStrip surface="antigravity" state={snapshot} ptyOutput="" />,
HEAD:apps/madbridge/test/tui-writers-stage.test.tsx:451:      expect(frame).toContain("ANTIGRAVITY");
HEAD:apps/madbridge/test/tui-writers-stage.test.tsx:461:    // Antigravity is docked AND is the active writer
HEAD:apps/madbridge/test/tui-writers-stage.test.tsx:462:    const snapshot = makeSnapshot({ activeWriter: "exec-antigravity", fencingToken: 7 });
HEAD:apps/madbridge/test/tui-writers-stage.test.tsx:464:      <DockStrip surface="antigravity" state={snapshot} ptyOutput="" />,
HEAD:apps/madbridge/test/tui-writers-stage.test.tsx:478:    // Claude is the writer, Antigravity is docked
HEAD:apps/madbridge/test/tui-writers-stage.test.tsx:481:      <DockStrip surface="antigravity" state={snapshot} ptyOutput="" />,
HEAD:apps/madbridge/test/tui-writers-stage.test.tsx:509:        { execution_id: "exec-antigravity", role: "independent-reviewer", surface: parseSurfaceId("antigravity"), model: "gemini-2.5-pro", provider: "google", independence_domain: "fixture-review-control", effort: "medium" },
HEAD:apps/madbridge/test/tui-writers-stage.test.tsx:517:    // Antigravity docked; Claude is still the retained activeWriter
HEAD:apps/madbridge/test/tui-writers-stage.test.tsx:519:      <DockStrip surface="antigravity" state={snapshot} ptyOutput={"alpha\nbeta\n"} />,
HEAD:apps/madbridge/test/tui-writers-stage.test.tsx:538:      <DockStrip surface="antigravity" state={snapshot} ptyOutput={"alpha\nbeta\n"} />,
HEAD:apps/madbridge/test/tui-writers-stage.test.tsx:558:    // Antigravity is docked AND is the retained activeWriter, but disconnected
HEAD:apps/madbridge/test/tui-writers-stage.test.tsx:560:      activeWriter: "exec-antigravity",
HEAD:apps/madbridge/test/tui-writers-stage.test.tsx:564:      <DockStrip surface="antigravity" state={snapshot} ptyOutput={"one\ntwo\nthree\n"} />,
HEAD:apps/madbridge/test/tui-writers-stage.test.tsx:625:  test("80 cols: Antigravity focused while Claude remains writer → Claude dock shows WRITER on one row", async () => {
HEAD:apps/madbridge/test/tui-writers-stage.test.tsx:626:    // Scenario: Antigravity is the stage (focused), Claude is docked, and
HEAD:apps/madbridge/test/tui-writers-stage.test.tsx:653:  test("80 cols: Claude docked while Antigravity is writer fits one row", async () => {
HEAD:apps/madbridge/test/tui-writers-stage.test.tsx:655:      activeWriter: "exec-antigravity",
HEAD:apps/madbridge/test/tui-writers-stage.test.tsx:678:  test("80 cols: Antigravity docked while Antigravity is writer fits one row", async () => {
HEAD:apps/madbridge/test/tui-writers-stage.test.tsx:680:      activeWriter: "exec-antigravity",
HEAD:apps/madbridge/test/tui-writers-stage.test.tsx:684:      <DockStrip surface="antigravity" state={snapshot} ptyOutput={"one\ntwo\n"} />,
HEAD:apps/madbridge/test/tui-writers-stage.test.tsx:692:      expect(rows[0]).toContain("ANTIGRAVITY");
HEAD:apps/madbridge/test/tui-writers-stage.test.tsx:702:      const line = buildDockLine("antigravity", makeSnapshot({ activeWriter: "exec-claude-code", fencingToken: 3 }), "alpha\nbeta\n", w);
HEAD:apps/madbridge/test/tui-writers-stage.test.tsx:714:      "antigravity",
HEAD:apps/madbridge/test/tui-writers-stage.test.tsx:718:          { ...makeExecution("antigravity"), model: cjkModel },
HEAD:apps/madbridge/test/tui-writers-stage.test.tsx:725:    expect(line).toContain("ANTIGRAVITY");
HEAD:apps/madbridge/test/tui-writers-stage.test.tsx:743:          { ...makeExecution("antigravity"), model: "gemini-2.5-pro" },
HEAD:apps/madbridge/test/tui-writers-stage.test.tsx:755:    const line = buildDockLine("antigravity", makeSnapshot(), "x\n", 80);
HEAD:apps/madbridge/test/tui-writers-stage.test.tsx:756:    expect(line).toContain("ANTIGRAVITY");
HEAD:apps/madbridge/test/tui-writers-stage.test.tsx:782:  test("Antigravity focused: AGY carries the * marker", async () => {
HEAD:apps/madbridge/test/tui-writers-stage.test.tsx:783:    const setup = await renderApp(makeSnapshot(), 60, 24, "antigravity");
HEAD:apps/madbridge/test/tui-writers-stage.test.tsx:798:    for (const focus of ["claude", "antigravity", "governance", "events"] as FocusTarget[]) {
HEAD:apps/madbridge/test/tui-writers-stage.test.tsx:832:  test("Antigravity focused: Antigravity visible, Claude stage absent", async () => {
HEAD:apps/madbridge/test/tui-writers-stage.test.tsx:833:    const setup = await renderApp(makeSnapshot(), 60, 24, "antigravity");
HEAD:apps/madbridge/test/tui-writers-stage.test.tsx:837:      expect(frame).toContain("ANTIGRAVITY");
HEAD:apps/madbridge/test/tui-writers-stage.test.tsx:942:  test("narrow Antigravity focused: identical frames", async () => {
HEAD:apps/madbridge/test/tui-writers-stage.test.tsx:944:    const setup1 = await renderApp(snapshot, 60, 24, "antigravity");
HEAD:apps/madbridge/test/tui-writers-stage.test.tsx:953:    const setup2 = await renderApp(snapshot, 60, 24, "antigravity");
HEAD:apps/madbridge/test/tui-writers-stage.test.tsx:1038:    const setup = await renderApp(makeSnapshot(), 80, 24, "antigravity");
HEAD:apps/madbridge/test/tui-writers-stage.test.tsx:1053:  test("Antigravity focused, Claude docked (writer): dock on one row", async () => {
HEAD:apps/madbridge/test/tui-writers-stage.test.tsx:1056:      80, 24, "antigravity",
HEAD:apps/madbridge/test/tui-writers-stage.test.tsx:1070:  test("Claude focused, Antigravity docked (writer): dock on one row", async () => {
HEAD:apps/madbridge/test/tui-writers-stage.test.tsx:1072:      makeSnapshot({ activeWriter: "exec-antigravity", fencingToken: 5 }),
HEAD:apps/madbridge/test/tui-writers-stage.test.tsx:1079:      const dockRows = rows.filter((r) => r.includes("ANTIGRAVITY") && r.includes("docked"));
HEAD:apps/madbridge/test/tui-writers-stage.test.tsx:1088:  test("Antigravity focused while Claude is writer: AGY line has FOCUSED, Claude line has WRITER tok#3", async () => {
HEAD:apps/madbridge/test/tui-writers-stage.test.tsx:1091:      120, 34, "antigravity",
HEAD:apps/madbridge/test/tui-writers-stage.test.tsx:1097:      // The Antigravity (stage) line contains FOCUSED
HEAD:apps/madbridge/test/tui-writers-stage.test.tsx:1098:      const agyLine = rows.find((r) => r.includes("ANTIGRAVITY"));
HEAD:apps/madbridge/test/tui-writers-stage.test.tsx:1112:  test("reversed: after activeWriter changes, Claude line has FOCUSED (no WRITER), Antigravity dock has WRITER tok#9", async () => {
HEAD:apps/madbridge/test/tui-writers-stage.test.tsx:1113:    // Claude focused, Antigravity is the writer
HEAD:apps/madbridge/test/tui-writers-stage.test.tsx:1115:      makeSnapshot({ activeWriter: "exec-antigravity", fencingToken: 9 }),
HEAD:apps/madbridge/test/tui-writers-stage.test.tsx:1122:      // Claude (stage) has FOCUSED but is NOT the writer (Antigravity is)
HEAD:apps/madbridge/test/tui-writers-stage.test.tsx:1127:      // Antigravity (dock) has WRITER tok#9 but is NOT focused
HEAD:apps/madbridge/test/tui-writers-stage.test.tsx:1128:      const agyDock = rows.find((r) => r.includes("ANTIGRAVITY") && r.includes("docked"));
HEAD:apps/madbridge/test/tui-writers-stage.test.tsx:1156:  test("Antigravity focused → AGY* (exact)", async () => {
HEAD:apps/madbridge/test/tui-writers-stage.test.tsx:1157:    const setup = await renderApp(makeSnapshot(), 60, 24, "antigravity");
HEAD:apps/madbridge/test/tui-writers-stage.test.tsx:1288:      activeWriter: "exec-antigravity",
HEAD:apps/madbridge/test/tui-writers-stage.test.tsx:1292:      <DockStrip surface="antigravity" state={snapshot} ptyOutput={"a\nb\nc\nd\n"} />,
HEAD:test/phase3b/absence.test.tsx:10:import { AntigravityPane } from "../../apps/madbridge/src/tui/panes/AntigravityPane";
HEAD:test/phase3b/absence.test.tsx:55:  for (const surface of ["claude-code", "antigravity"] as const) {
HEAD:test/phase3b/absence.test.tsx:56:    const Pane = surface === "claude-code" ? ClaudePane : AntigravityPane;
HEAD:test/phase3b/absence.test.tsx:68:  expect(governance).toContain("Antigravity: —");
HEAD:test/phase3b/absence.test.tsx:75:  for (const surface of ["claude-code", "antigravity"] as const) {
HEAD:test/phase3b/absence.test.tsx:76:    const Pane = surface === "claude-code" ? ClaudePane : AntigravityPane;
HEAD:test/phase3b/absence.test.tsx:83:  for (const surface of ["claude-code", "antigravity"] as const) {
HEAD:test/phase3b/absence.test.tsx:87:    const Pane = surface === "claude-code" ? ClaudePane : AntigravityPane;
(lines omitted)
HEAD:apps/madbridge/test/tui-truth-safety.test.tsx:208:    const line = buildStatusLine({ ...baseInput, connected: false, width: 80 });
(lines omitted)
HEAD:apps/madbridge/test/tui-truth-safety.test.tsx:213:    const line = buildStatusLine({ ...baseInput, connected: false, width: 120 });
(lines omitted)
HEAD:apps/madbridge/test/tui-writers-stage.test.tsx:503:      connected: false,
(lines omitted)
HEAD:apps/madbridge/test/tui-writers-stage.test.tsx:1250:      connected: false,
(lines omitted)
HEAD:apps/madbridge/test/tui-writers-stage.test.tsx:1270:      connected: false,
(lines omitted)
HEAD:apps/madbridge/test/tui-writers-stage.test.tsx:1287:      connected: false,
```

### Tests and deliberate breaks by requirement

All new test files below are in test/phase3b. Each named test covers all cases
listed for it; a break is checked with its own file. Live tests use the
corresponding writer envelope for each surface.

| Commit | B18 | File and test | Deliberate break |
| --- | --- | --- | --- |
| R1 | 3 | producer.test.ts — the live producer delivers contiguous monitor facts for each execution and excludes attestation | Start outputSeq at zero. Deliver attestation output. |
| R1 | 3 | producer.test.ts — a refused output sequence interrupts the live session | Bypass the shared sequence check for a gap. |
| R1 and R7 | 4 | m3-separation.test.ts — production imports no private broker test seam | Plant a production import of the test frame producer, then of the host injection seam. |
| R2 | 1 | retention.test.tsx — interleaved output reaches each pane and dock in host order | Swap execution streams. Reverse two same-execution frames. |
| R2 | 2 | retention.test.tsx — the line cap drops oldest content and counts received and retained frames and bytes | Raise the line cap. Drop newest content. |
| R2 | 2 | retention.test.tsx — the byte cap retains the newest bytes including a partial frame | Raise the byte cap. Omit a retained count update. |
| R3 | 6 | dispatch.test.ts — both host commands reach the child and wait for the matching ack | Return success before the acknowledgement. |
| R3 | 6 | dispatch.test.ts — a missed acknowledgement contains the stopped host and interrupts the session | Suppress deadline escalation. |
| R3 | 6 | dispatch.test.ts — execution clients and the original build have no host bridge | Install a bridge on an execution client. Make an unbridged request write. |
| R3 | 7 | dispatch.test.ts — the madv byte sender begins a checked request and refuses a closed monitor | Skip beginRequest. Accept a closed sender. |
| R4 | 5 | line-input.test.tsx — only Enter submits one encoded focused line and other focus sends nothing | Send before Enter. Send an empty line. |
| R4 | 5 | line-input.test.tsx — only the active focused writer resizes at a changed pane size | Resize the nonwriter. |
| R4 | 6, 8 | usable-input.test.tsx — each submitted stream-json line produces a checked stand-in response in its pane | Send raw text. |
| R4 | 6 | usable-input.test.tsx — a nonwriter submission is unauthorized in its pane and never reaches the child | Display acceptance for the refusal. |
| R4 | 9 | line-input.test.tsx — each refusal is shown once without retry and no token sends nothing | Retry a refusal. Render a refusal as success. |
| R5 | 10 | madv-pane.test.tsx — Alt+4 focuses the madv-surface execution | Focus Claude or display its execution in the second pane. |
| R6 | 11 | ended-stream.test.tsx — failed and closed streams replace current authority in every reader | Present the retained writer as current. |
| R6 | 13 | ended-stream.test.tsx — transfer-requested and sender-released show a null token as absence | Render null as #0 during transfer. |
| R6 | 14 | pacing-settlement.test.ts — unsubscribe settles the pending pacing wait before its deadline | Leave the pacing wait pending. |
| R7 | 12 | malformed-host.test.ts — malformed payloads and unknown tags interrupt each live monitor without client bytes | Discard the injected input before decodeFact. Deliver malformed bytes to the client. |

### Source reads and baseline log receipts

The first uptime reading below is the one-minute load. The full reading,
command and status are in each log. UTC timestamps are included when logged.
Logs 015, 019, 036 and 041 include unsuccessful searches; 016 corrected
the quoting of the first importer search. The other three found no match at
the last search or a CLI-to-TUI search; subsequent logs record their independent
checks. Two unparsed orchestration inputs started no command and used no number.

001-governed-version.log — 13:30  1 user, load averages: 3.76 3.51 3.07 — exit status 0. SHA-256 fa773e41c5b0fd2c3dd07e474c25f88a69f90769ac1ddc8fc21ab5ccb72b8379.

002-pwd.log — 13:30  1 user, load averages: 3.58 3.48 3.06 — exit status 0. SHA-256 2714029ba79c6530b471fe4a2be29eaef8e42722d04940ef324e0c8cfb9c6944.

003-branch.log — 13:30  1 user, load averages: 3.58 3.48 3.06 — exit status 0. SHA-256 5b55a9203fe88e1de7fbd94c26c744100a3acb16d7568901661396d0b675db8e.

004-head.log — 13:30  1 user, load averages: 3.58 3.48 3.06 — exit status 0. SHA-256 56617146925cadce7cc36f869bf3c2d6af3c5f071c83b0a6c5ee65779e2187b3.

005-name.log — 13:30  1 user, load averages: 3.58 3.48 3.06 — exit status 0. SHA-256 6692310e65f01cb414f166dbf467b8fda9971a4ceb32dbe62c7be1c3ac1a9f53.

006-email.log — 13:30  1 user, load averages: 3.58 3.48 3.06 — exit status 0. SHA-256 075301411f66237af294cc7b4545ccc04b7ec95f69a062301a55bf021f1c0fe8.

007-runtime.log — 13:31  up 6 days,  4:59, 1 user, load averages: 2.48 3.21 2.99 — Fri Nov 27 18:31:39 UTC 2026 / Fri Nov 27 18:31:39 UTC 2026 — exit status 0. SHA-256 f322ede4f380200c8c74ceb3085a8de85c6ed56240ac1b817dc1177f29010997.

008-base.log — 13:31  1 user, load averages: 2.25 3.10 2.96 — exit status 0. SHA-256 c0b56cd9002ebac41d7ba30ed9b917b35572368dd91de82703f222eae5ec4c4a.

009-inventories.log — 13:31  1 user, load averages: 2.25 3.10 2.96 — exit status 0. SHA-256 5054526cb937e3c1ef2dfc74ec714607d592b89edee4fdbed590dbedbe9a8c60.

010-m3-act.log — 13:32  1 user, load averages: 2.23 3.08 2.95 — exit status 0. SHA-256 3f9f45cf6ccb7f474c224b8695826c89218330db3f55161d71eb375f962154a9.

011-authority-hashes.log — 13:33  1 user, load averages: 1.65 2.77 2.84 — exit status 0. SHA-256 84b061d32f6a2cb0bdb60143de6324b0ea3b24de0068666d89c372f77bda9f33.

012-authority-texts.log — 13:33  1 user, load averages: 1.76 2.76 2.84 — exit status 0. SHA-256 8ff0df231dc0fecb5e9f713b94f1b20564963706f2f999556c90295315b16bea.

013-commission-lines.log — 13:33  1 user, load averages: 1.64 2.71 2.82 — exit status 0. SHA-256 1e722c491543a8f709f9254cf885c74be15e6843549ac081d74067c3d37f8df2.

014-base-lines.log — 13:33  1 user, load averages: 1.72 2.66 2.80 — exit status 0. SHA-256 71dd2c5314bf3476003a2f6fc0c4a980af1706c63bf0e20d65b6404f84ed26e9.

015-imports.log — 13:33  1 user, load averages: 1.23 2.48 2.73 — exit status 1. SHA-256 6e4bf333254618dc0f8b3f772c4963819db1af6e6d733d5fdec653a7254391a4.

016-imports.log — 13:34  1 user, load averages: 1.27 2.45 2.72 — exit status 0. SHA-256 0e69bb82833903b724c7be8bc277c3de3f1832ca5e5af2dad6a56edb352bc164.

017-base-implementation.log — 13:34  1 user, load averages: 1.93 2.50 2.72 — exit status 0. SHA-256 1bfad3bdf759b6d341a0a6051bd8688901bff047ea92ea783aa7c214e5f2e6d7.

018-anchors.log — 13:34  1 user, load averages: 1.95 2.48 2.71 — exit status 0. SHA-256 8b0be6eb20d5626a7ab5506c9007faa188ee6d8b4246ff4d883ad292bdb0eae8.

019-dispatch-base.log — 13:34  1 user, load averages: 2.11 2.50 2.72 — exit status 1. SHA-256 6fa640ccc89e660ec91ff588e6a560539c7b0b03d9e28121340403f3c27e3652.

020-preflight-review.log — 13:35  1 user, load averages: 2.02 2.47 2.71 — exit status 0. SHA-256 357f32b88660f0a9f30dfd1dff1ea1aa7145815d3c9f93243f396f59990924c2.

021-snapshot-base.log — 13:35  1 user, load averages: 2.50 2.56 2.73 — exit status 0. SHA-256 f5fbd5c7abba90513e032255f00707e34e31c9cbd49a3582a04395066ed685e4.

022-writer-fixtures.log — 13:35  1 user, load averages: 2.35 2.52 2.72 — exit status 0. SHA-256 7f93c1e415c519b9fd39f0c3031ac2a7e8249f00efc56c4d6770fd4634f940d5.

023-baseline-install.log — 13:37  up 6 days,  5:05, 1 user, load averages: 2.48 2.54 2.70 — Fri Nov 27 18:37:28 UTC 2026 / Fri Nov 27 18:37:28 UTC 2026 — exit status 0. SHA-256 8aca2e29a721f36542ff9b3d51000b93d29b8747e1fa291bb5cc7161323b647d.

024-install-tree.log — 13:37  1 user, load averages: 2.48 2.54 2.70 — exit status 0. SHA-256 fa9c679c98c6e0c377d96077d60349392a22ab6cecb78e81cbfad5eb19727655.

025-baseline-typecheck.log — 13:37  up 6 days,  5:05, 1 user, load averages: 2.76 2.59 2.71 — Fri Nov 27 18:37:54 UTC 2026 / Fri Nov 27 18:37:58 UTC 2026 — exit status 0. SHA-256 ac89afc7e81ff3b6947156cb6e15ee3eb46b946b175395017cc04ad3a8011da1.

026-suite-runtime.log — 13:39  up 6 days,  5:07, 1 user, load averages: 2.48 2.53 2.67 — Fri Nov 27 18:39:28 UTC 2026 / Fri Nov 27 18:39:29 UTC 2026 — exit status 0. SHA-256 88c66db5be8d852be8bf7dd41a6aa1a0eb8eed75e830effee7d6ee5cfbf3c404.

027-baseline-wait.log — 13:39  1 user, load averages: 2.39 2.51 2.66 — Fri Nov 27 18:39:37 UTC 2026 / Fri Nov 27 18:40:07 UTC 2026 — exit status 0. SHA-256 4dffd18ee7885f28dcc502066dae49de78db9a8bd163dfe8628bde46139b47da.

028-task-design.log — 13:39  1 user, load averages: 2.34 2.50 2.65 —   1189	}exit status 0. SHA-256 c3b188d41ff8ccddf0664b934df5d219a9173d4a4cc6761ff99843dc259ff080.

029-handover.log — 13:40  1 user, load averages: 2.28 2.48 2.64 — exit status 0. SHA-256 6814278faa2342610f6986b87439dd5364749aac41fc2bbe8f90602a973c5261.

030-reader-base.log — 13:40  1 user, load averages: 1.93 2.40 2.61 — exit status 0. SHA-256 a8c7a828b861daa1e7c1f7d11649e12c288a1aca6dd90355bfb5111264dcc28b.

031-baseline-test.log — 13:40  up 6 days,  5:08, 1 user, load averages: 1.67 2.26 2.55 — Fri Nov 27 18:40:56 UTC 2026 / Fri Nov 27 18:45:35 UTC 2026 — exit status 0. SHA-256 77576fb28d74bc68227619d41f2f69ce3deb4565fc7b7f4633ea5df75c229431.

032-pane-design.log — 13:41  1 user, load averages: 1.82 2.26 2.54 — exit status 0. SHA-256 aaba5060e42a3f21891120fc18dc576f9b1170fa971a138e0c93d2169215c294.

033-reader-coverage.log — 13:41  1 user, load averages: 1.78 2.23 2.53 — exit status 0. SHA-256 efc3cb7645187de30408f28388f4509d4b43b99be9f5234eaf8951362f4d9368.

034-broker-design.log — 13:41  1 user, load averages: 1.97 2.26 2.54 — exit status 0. SHA-256 83d9a36fbeb201d2e89ba33515ff92ca95d3eabbfe410fba81f5704cd208a0ae.

035-separation-review.log — 13:41  1 user, load averages: 2.20 2.30 2.54 — exit status 0. SHA-256 0ee7e4807ba7e128fc1131467db449b1eb3353c6eff8d3314f1150c6f201f05d.

036-existing-readers.log — 13:42  1 user, load averages: 2.58 2.43 2.58 — exit status 1. SHA-256 27ef1c010d9c2b3a9641a57ddc3b86ba76272d2b588e92f0fa5ad242818689a4.

037-fixture-design.log — 13:42  1 user, load averages: 2.56 2.43 2.58 — exit status 0. SHA-256 5e971d5c5604c27ad2ba4997518bd899f4d70b3886fc75a517fe85bccb428b7f.

038-work-folder.log — 13:43  1 user, load averages: 3.21 2.59 2.63 — exit status 0. SHA-256 826fdf850f1a6a0abf24ca19644823a2859cb5612f9e34cf7ff9fc30f9412824.

039-teardown-sizing.log — 13:43  1 user, load averages: 3.55 2.72 2.68 — exit status 0. SHA-256 e2c29422b6d82639dd3bab0ed3b4bbaef9d40891841c745ee39177739aeee9fb.

040-focus-expectations.log — 13:43  1 user, load averages: 3.72 2.80 2.70 — exit status 0. SHA-256 a1b9446ceb1c1e7d049f537ce97eae5bb58aa8f414e3f5bab6712e8be761240f.

041-plan-clauses.log — 13:44  1 user, load averages: 3.11 2.72 2.67 — exit status 1. SHA-256 37501c75a8793cb80fea8ce90b859c1eea7ec2692d3c64186992ccfd5941f6e0.

042-admission-rules.log — 13:44  1 user, load averages: 3.01 2.71 2.67 — exit status 0. SHA-256 94493b8879a7f0ac19ced7784e6b968876b1bdd4e4b7022c56ead1c53eccb21d.

043-relative-imports.log — 13:45  1 user, load averages: 2.30 2.58 2.63 — exit status 0. SHA-256 669eb2b3f49cd89fd07bc5d85be779d2895f728398829155170a3ea341aae424.

044-presentation-rules.log — 13:45  1 user, load averages: 2.41 2.59 2.63 — exit status 0. SHA-256 33b4905fd7af2d942404a1d9b7353a39d8ce98e973374d8b46527859ea6cb3d0.

045-base-list.log — 13:45  1 user, load averages: 2.63 2.64 2.65 — exit status 0. SHA-256 97b0a672be6ef2657f92aa750eb8075bcf76167e0c7d562bd08763b211172a1a.

046-log-helper.log — 13:46  1 user, load averages: 1.95 2.45 2.58 — exit status 0. SHA-256 656045d7bbed052b842ba0e8103ac980c0087b9b63fe78314bf133a578e9fa8d.

047-base-test-sites.log — 13:46  1 user, load averages: 2.09 2.42 2.56 — exit status 0. SHA-256 7ce6f643439ab6e108f649fb20f7b66bc765661697e6ec1edd7024f089cb2988.

## Closing record

This entry appends to the opening with SHA-256 e6ff4b9745e52df8a4db3b464603611df8a55a3653fdc13d9c85b30908ce1d4c. The corrected full run used a78e2d589a7d1740da86177af277472b98e9be1e. The B21 results at the closing commit are recorded in the pull request body and final report.

### Changes by requirement, file and function

R1. Both attesters retain their single fact loop. After the parser reads an output fact past handover, the live build supplies its bytes, session and per-execution sequence to the founder client's existing sequence check. A whole fact read during attestation stays with attestation, including a trailing partial line. Only the live build retains the production delivery function.

R2. PaneRetention stores owned bytes in arrival order for each execution. CR and LF terminate lines, CRLF counts once across frames and an unterminated nonempty final line counts once. At 10,000 lines or 2,097,152 bytes the oldest content drops first. Surviving bytes of a partial frame and a retained empty-frame marker each count as one frame. App and DockStrip subscribe to and render independent retained streams when given a client.

R3. The live founder client checks legality and serializes input and resize per execution. sendAcknowledgedCommand registers the real acknowledgement wait before writing. Its 250 ms monotonic deadline carries the original command start into direct containment and the existing 5-second outer bound. The build interrupts with pty_host_failure on host failure. The madv-surface byte sender begins the parser request and evidence deadline before sending. The execution principals and the original build keep the base request path. The build retains ownership of the private callbacks.

R4. PaneLine edits the focused surface's text, encodes one nonempty submission, and uses the snapshot read at submit. The UI sends changes in the active writer's measured pane size and displays refusal codes in uppercase with spaces. It displays NO TOKEN for a missing fencing token. The client-free prop path preserves byte pass-through. The recording pane client covers editing and resize, scripted refusals cover status words, and both real-host stand-ins cover end-to-end submission and nonwriter refusal.

R5. App, main, types, keybindings, keyboard-router, useKeyboard, both panes, GovernancePane, DockStrip, PaneTabs and agent-identity now resolve or name the madv-surface pane. MadvSurfacePane retains its original filename. Alt+4 and focus-antigravity are preserved. Existing synthetic execution identifiers and every base test name remain stable. The new focus test checks the dock, focused header, model and writer token.

R6. StatusBar.describeOwner and its compact formatting show STREAM ENDED for ended projections. GovernancePane uses the same liveness word for its authority row. The two stages and DockStrip already use livenessWord and isActiveWriter. IncidentBand retains historical evidence and EventLog renders historical entries. Separate scripted reads exercise a reader failure and a closed client. Both transfer kinds and both writers exercise the null-token readers. The pacing test observes the actual production promise and its settlement in the first microtask after unsubscribe.

R7. unsafeTestOnlyInjectHostOutput admits a copy of either complete invalid Phase 3A fixture on a known host, one at a time, at a clean read boundary. A controlled output wakes the existing stdout read. The decoder, broadcast, monitor and broker produce their normal verdicts. The two surfaces and two faults each produced the appropriate MalformedFrameError, surface failure and identity_mismatch interruption, and only the positive control reached the client. The madv-surface cause comes from reportFailure. Its private parser reason is established from the actual executed catch site. The test helper drains the expected decoder error and observes exit of its spawned host.

R8. scripts/phase3b/m3-evidence.tsx records ordered frames, child receipt and acknowledgement timing, rendered replies and nonwriter refusals, retention counts, ended projections and malformed-frame outcomes. It writes six source files outside the repository. The packet identifies each producer and transcript hash.

**docs(verification): open the M3 build log with its task detail**
66ebd2081cbba90a31a116960984154780d020da

- docs/verification/phase-3b-m3-build-log.md

**feat(supervisor): deliver monitored PTY output to the Founder client**
8a95854cda8ffc21ea35aac56a2c9e4b95a789bc

- packages/adapter-claude-code/src/live.ts — Input, attestClaudeSession

- packages/adapter-madv-surface/src/live.ts — Input, Verdict, attestMadvSession, sendEncodedInput

- packages/broker/src/in-process-client.ts — HostBridge, PtyCommand, bindClient, createInProcessBrokerClient, createLiveFounderClient, deliver, separate

- packages/supervisor/src/build.ts — HostBridge, LiveReattestationInput, LiveReattestationResult, executeBuild

- test/phase3a/harness-separation.test.ts

- test/phase3b/m3-separation.test.ts

- test/phase3b/producer.test.ts

- test/phase3b/transport-stand-in.ts — Surface, run

- test/phase3b/transport.ts — close, inputs, observed, openTransport, orderedTranscript, release

**feat(tui): retain ordered output for each surface pane and dock**
ee21c4439c59f83686fd9bdb11217d2798accfa8

- apps/madbridge/src/tui/App.tsx — App, AppProps, PaneClient, UIAction, UIState, uiReducer

- apps/madbridge/src/tui/components/DockStrip.tsx — DockStrip, DockStripProps, buildDockLine

- apps/madbridge/src/tui/live/retention.ts — Chunk, PaneRetention, PaneStream, Source, append, constructor, text, usePaneOutput

- test/phase3b/pane-client.ts — Listener, close, emit, execution, paneClient, paneSnapshot, request, setSnapshot, subscribe

- test/phase3b/retention.test.tsx

**feat(broker): await host acknowledgements for live writer commands**
790eba2b5a3ea1beb37aa07311165c0fa9b8109f

- packages/adapter-madv-surface/src/live.ts — Input, Verdict, attestMadvSession, sendEncodedInput

- packages/broker/src/in-process-client.ts — HostBridge, PtyCommand, bindClient, createInProcessBrokerClient, createLiveFounderClient, deliver, separate

- packages/broker/src/pty-host-supervisor.ts — FaultRead, HostLifecycle, PtyHostHandle, concatBytes, escalateWedgedHost, runOwnedEscalation, sendAcknowledgedCommand, settle, spawnPtyHost, startEscalation, unsafeTestOnlyInjectHostOutput

- packages/supervisor/src/build.ts — HostBridge, LiveReattestationInput, LiveReattestationResult, executeBuild

- test/phase3a/harness-separation.test.ts

- test/phase3b/dispatch-observation.ts — dispatchTranscript

- test/phase3b/dispatch.test.ts

- test/phase3b/transport-stand-in.ts — Surface, run

- test/phase3b/transport.ts — close, inputs, observed, openTransport, orderedTranscript, release

- test/phase3b/unbridged-stand-in.ts

- test/phase3b/unbridged.ts — originalBuildInput

**feat(tui): submit encoded lines and resize the focused writer**
4f44a80bf323b36c80a83c194591e2a9838e0fa0

- apps/madbridge/src/tui/App.tsx — App, AppProps, PaneClient, UIAction, UIState, uiReducer

- apps/madbridge/src/tui/components/DockStrip.tsx — DockStrip, DockStripProps, buildDockLine

- apps/madbridge/src/tui/live/line-buffer.ts — Client, PaneLine, Size, Surface, constructor, edit

- apps/madbridge/src/tui/panes/AntigravityPane.tsx — AntigravityPane, AntigravityPaneProps, MadvSurfacePane, MadvSurfacePaneProps

- apps/madbridge/src/tui/panes/ClaudePane.tsx — ClaudePane, ClaudePaneProps

- test/phase3b/input-view.tsx — PaneClient, close, inputView, key, line

- test/phase3b/line-input.test.tsx

- test/phase3b/usable-input.test.tsx

- test/phase3b/usable-input.tsx — request, usableInput

**feat(tui): show madv-surface in the second pane and dock**
0ca50afec2867a337cfb37bd476c09ae8e6604b8

- apps/madbridge/src/tui/App.tsx — App, AppProps, PaneClient, UIAction, UIState, uiReducer

- apps/madbridge/src/tui/components/DockStrip.tsx — DockStrip, DockStripProps, buildDockLine

- apps/madbridge/src/tui/components/PaneTabs.tsx — buildTabCell

- apps/madbridge/src/tui/components/agent-identity.ts — AgentSurface, agentHeaderLabel

- apps/madbridge/src/tui/hooks/useKeyboard.ts — useKeyboard

- apps/madbridge/src/tui/keybindings.ts

- apps/madbridge/src/tui/keyboard-router.ts — RouteKeyInput, routeKeyEvent, validateApprovalResolution

- apps/madbridge/src/tui/main.tsx — makeFixtureSnapshot

- apps/madbridge/src/tui/panes/AntigravityPane.tsx — AntigravityPane, AntigravityPaneProps, MadvSurfacePane, MadvSurfacePaneProps

- apps/madbridge/src/tui/panes/ClaudePane.tsx — ClaudePane, ClaudePaneProps

- apps/madbridge/src/tui/panes/GovernancePane.tsx — GovernancePane

- apps/madbridge/src/tui/types.ts — FocusTarget

- apps/madbridge/test/tui-governance-surfaces.test.tsx

- apps/madbridge/test/tui-truth-safety.test.tsx

- apps/madbridge/test/tui-writers-stage.test.tsx

- test/phase3b/absence.test.tsx

- test/phase3b/madv-pane.test.tsx

**fix(tui): show stream end in place of current authority**
fcbadbe14340a5a24908fae920fce4ab8ccb3b0c

- apps/madbridge/src/tui/components/StatusBar.tsx — buildStatusLine, describeOwner

- apps/madbridge/src/tui/panes/GovernancePane.tsx — GovernancePane

- test/phase3b/ended-observation.tsx — ReactNode, authorityRows, endedObservation, ownedSource, rendered, snapshotReader, unused

- test/phase3b/ended-stream.test.tsx

- test/phase3b/pacing-settlement.test.ts

**test(broker): observe malformed host facts after activation**
9a6ed3f38329543e3f9e00e575139efceb773ef6

- packages/broker/src/pty-host-supervisor.ts — FaultRead, HostLifecycle, PtyHostHandle, concatBytes, escalateWedgedHost, runOwnedEscalation, sendAcknowledgedCommand, settle, spawnPtyHost, startEscalation, unsafeTestOnlyInjectHostOutput

- test/phase3b/malformed-host.test.ts

- test/phase3b/malformed-observation.ts — closeAndDrain, madvReasonAtCall, malformedObservation

- test/phase3b/transport.ts — close, inputs, observed, openTransport, orderedTranscript, release

**docs(verification): capture offline M3 transport and pane evidence**
ed8685a7f1a7cc4e5e0ea22020eb8c1907c62f1e

- docs/verification/phase-3b-m3-evidence.md

- scripts/phase3b/m3-evidence.tsx — main, record, retentionTranscript

**test(tui-chaos): update the two madv-surface dock grids**
a78e2d589a7d1740da86177af277472b98e9be1e

- testdata/tui-chaos/goldens/governance_focus.grid.txt

- testdata/tui-chaos/goldens/layout_resize.grid.txt

### Tests and existing test changes

| Requirement | B18 | Test file and full Bun name |
| --- | --- | --- |
| R1 | 3 | test/phase3b/producer.test.ts — the live producer delivers contiguous monitor facts for each execution and excludes attestation |
| R1 | 3 | test/phase3b/producer.test.ts — a refused output sequence interrupts the live session |
| R1 and R7 | 4 | test/phase3b/m3-separation.test.ts — production imports no private broker test seam |
| R2 | 1 | test/phase3b/retention.test.tsx — interleaved output reaches each pane and dock in host order |
| R2 | 2 | test/phase3b/retention.test.tsx — the line cap drops oldest content and counts received and retained frames and bytes |
| R2 | 2 | test/phase3b/retention.test.tsx — the byte cap retains the newest bytes including a partial frame |
| R3 | 6 | test/phase3b/dispatch.test.ts — both host commands reach the child and wait for the matching ack |
| R3 | 6 | test/phase3b/dispatch.test.ts — a missed acknowledgement contains the stopped host and interrupts the session |
| R3 | 6 | test/phase3b/dispatch.test.ts — execution clients and the original build have no host bridge |
| R3 | 7 | test/phase3b/dispatch.test.ts — the madv byte sender begins a checked request and refuses a closed monitor |
| R4 | 5 | test/phase3b/line-input.test.tsx — only Enter submits one encoded focused line and other focus sends nothing |
| R4 | 5 | test/phase3b/line-input.test.tsx — only the active focused writer resizes at a changed pane size |
| R4 | 6, 8 | test/phase3b/usable-input.test.tsx — each submitted stream-json line produces a checked stand-in response in its pane |
| R4 | 6 | test/phase3b/usable-input.test.tsx — a nonwriter submission is unauthorized in its pane and never reaches the child |
| R4 | 9 | test/phase3b/line-input.test.tsx — each refusal is shown once without retry and no token sends nothing |
| R5 | 10 | test/phase3b/madv-pane.test.tsx — Alt+4 focuses the madv-surface execution |
| R6 | 11 | test/phase3b/ended-stream.test.tsx — failed and closed streams replace current authority in every reader |
| R6 | 13 | test/phase3b/ended-stream.test.tsx — transfer-requested and sender-released show a null token as absence |
| R6 | 14 | test/phase3b/pacing-settlement.test.ts — unsubscribe settles the pending pacing wait before its deadline |
| R7 | 12 | test/phase3b/malformed-host.test.ts — malformed payloads and unknown tags interrupt each live monitor without client bytes |

The 20 results and their original file paths and names were checked against the suite output. 563-corrected-comparison.log · SHA-256 9b46579dc0bd813963235d3400254efb43c9749fc010326d99d817db7b1b503a.

EXISTING TESTS item 1 applies to the line 30 pin. Item 2 governs the surface words, identities and component in the four presentation tests. The fourth ruling applies item 2 to the two grids. Each changed source range and its old and new text follow. No assertion was removed or weakened. The protected focus test and governance test 15 retain their original assertions.

All quoted diffs have trailing whitespace removed. 578-corrected-existing-diffs.log · SHA-256 a4156b747abfd99ae609922cc67adb6153ca385bbda62d7480b925f0439168b8.

```diff
diff --git a/apps/madbridge/test/tui-governance-surfaces.test.tsx b/apps/madbridge/test/tui-governance-surfaces.test.tsx
index 9b1eaa9..b9d3e3e 100644
--- a/apps/madbridge/test/tui-governance-surfaces.test.tsx
+++ b/apps/madbridge/test/tui-governance-surfaces.test.tsx
@@ -42 +42 @@ function makeExecution(
-  surface: "claude-code" | "antigravity",
+  surface: "claude-code" | "madv-surface",
@@ -47 +47 @@ function makeExecution(
-    execution_id: `exec-${surface}`,
+    execution_id: isBuilder ? "exec-claude-code" : "exec-antigravity",
@@ -67 +67 @@ function makeTask(): TaskEnvelopeV1 {
-    executions: [makeExecution("claude-code"), makeExecution("antigravity")],
+    executions: [makeExecution("claude-code"), makeExecution("madv-surface")],
@@ -114 +114 @@ function makeSnapshot(overrides?: Partial<BrokerSnapshot>): BrokerSnapshot {
-    executions: [makeExecution("claude-code"), makeExecution("antigravity")],
+    executions: [makeExecution("claude-code"), makeExecution("madv-surface")],
@@ -173 +173 @@ async function renderApp(
-      antigravity: "4",
+      "madv-surface": "4",
@@ -437 +437 @@ describe("Focus and authority", () => {
-    const setup = await renderApp(snapshot, 120, 34, "antigravity", {
+    const setup = await renderApp(snapshot, 120, 34, "madv-surface", {
@@ -877 +877 @@ describe("Layout regression", () => {
-      expect(frame).toContain("ANTIGRAVITY");
+      expect(frame).toContain("MADV-SURFACE");
@@ -889 +889 @@ describe("Layout regression", () => {
-      const tabRow = frame.split("\n").find((l) => l.includes("CLAUDE") && l.includes("AGY"));
+      const tabRow = frame.split("\n").find((l) => l.includes("CLAUDE") && l.includes("MADV"));
@@ -898 +898 @@ describe("Layout regression", () => {
-    const setup = await renderApp(makeSnapshot({ activeWriter: "exec-claude-code", fencingToken: 3 }), 80, 24, "antigravity");
+    const setup = await renderApp(makeSnapshot({ activeWriter: "exec-claude-code", fencingToken: 3 }), 80, 24, "madv-surface");
@@ -1049 +1049 @@ describe("Correction 1: interrupted/incident suppresses WRITER badge", () => {
-    const setup = await renderApp(snapshot, 120, 34, "antigravity");
+    const setup = await renderApp(snapshot, 120, 34, "madv-surface");
@@ -1086 +1086 @@ describe("Correction 1: interrupted/incident suppresses WRITER badge", () => {
-    for (const focus of ["claude", "antigravity", "governance", "events"] as FocusTarget[]) {
+    for (const focus of ["claude", "madv-surface", "governance", "events"] as FocusTarget[]) {
@@ -1231 +1231 @@ describe("Correction 2: no interleaving at 60 columns with long values", () => {
-        { execution_id: "exec-antigravity-gemini-pro-20250811-long-id", role: "independent-reviewer", surface: parseSurfaceId("antigravity"), model: "gemini-2.5-pro", provider: "google", independence_domain: "fixture-review-control", effort: "medium" },
+        { execution_id: "exec-antigravity-gemini-pro-20250811-long-id", role: "independent-reviewer", surface: parseSurfaceId("madv-surface"), model: "gemini-2.5-pro", provider: "google", independence_domain: "fixture-review-control", effort: "medium" },
@@ -1239 +1239 @@ describe("Correction 2: no interleaving at 60 columns with long values", () => {
-      expect(frame).toContain("Antigravity:");
+      expect(frame).toContain("madv-surface:");
diff --git a/apps/madbridge/test/tui-truth-safety.test.tsx b/apps/madbridge/test/tui-truth-safety.test.tsx
index 96ccd1b..2833e4d 100644
--- a/apps/madbridge/test/tui-truth-safety.test.tsx
+++ b/apps/madbridge/test/tui-truth-safety.test.tsx
@@ -540 +540 @@ describe("Finding 3: routeKeyEvent forwards sequence to PTY, consumes global act
-      state: makeRouterState("antigravity"), snapshot: null, callbacks: cbs, bindings,
+      state: makeRouterState("madv-surface"), snapshot: null, callbacks: cbs, bindings,
@@ -592 +592 @@ describe("Defect 1: approval keys are inert without governance focus + visible d
-      state: makeRouterState("antigravity"), snapshot: makeConnectedSnapshot(), callbacks: cbs, bindings,
+      state: makeRouterState("madv-surface"), snapshot: makeConnectedSnapshot(), callbacks: cbs, bindings,
@@ -640 +640 @@ describe("Defect 1: approval keys are inert without governance focus + visible d
-      state: makeRouterState("antigravity", true, "approval-001"),
+      state: makeRouterState("madv-surface", true, "approval-001"),
@@ -793 +793 @@ describe("Defect 2: validateApprovalResolution is the single guard for all paths
-    const state = makeRouterState("antigravity", true, "approval-001");
+    const state = makeRouterState("madv-surface", true, "approval-001");
@@ -1139,0 +1140 @@ describe("Matrix: all six facts at 60 and 80 for every valid session+focus combi
+          const focusWord = focus === "ANTIGRAVITY" ? "MADV-SURFACE" : focus;
@@ -1143 +1144 @@ describe("Matrix: all six facts at 60 and 80 for every valid session+focus combi
-            focusWord: focus,
+            focusWord,
@@ -1156 +1157 @@ describe("Matrix: all six facts at 60 and 80 for every valid session+focus combi
-          expect(line).toContain(focus);               // 5. focus value
+          expect(line).toContain(focusWord);            // 5. focus value
diff --git a/apps/madbridge/test/tui-writers-stage.test.tsx b/apps/madbridge/test/tui-writers-stage.test.tsx
index 7a4d401..de0e852 100644
--- a/apps/madbridge/test/tui-writers-stage.test.tsx
+++ b/apps/madbridge/test/tui-writers-stage.test.tsx
@@ -35 +35 @@ function makeExecution(
-  surface: "claude-code" | "antigravity",
+  surface: "claude-code" | "madv-surface",
@@ -40 +40 @@ function makeExecution(
-    execution_id: `exec-${surface}`,
+    execution_id: isBuilder ? "exec-claude-code" : "exec-antigravity",
@@ -60 +60 @@ function makeTask(): TaskEnvelopeV1 {
-    executions: [makeExecution("claude-code"), makeExecution("antigravity")],
+    executions: [makeExecution("claude-code"), makeExecution("madv-surface")],
@@ -91 +91 @@ function makeSnapshot(overrides?: Partial<BrokerSnapshot>): BrokerSnapshot {
-    executions: [makeExecution("claude-code"), makeExecution("antigravity")],
+    executions: [makeExecution("claude-code"), makeExecution("madv-surface")],
@@ -160 +160 @@ async function renderApp(
-      antigravity: "4",
+      "madv-surface": "4",
@@ -184 +184 @@ describe("1. Wide mode (120×34) Claude focus: one stage + one dock, not three c
-      expect(frame).toContain("ANTIGRAVITY");
+      expect(frame).toContain("MADV-SURFACE");
@@ -197 +197 @@ describe("2. Wide mode (120×34) Antigravity focus: reversed stage and dock", ()
-    const setup = await renderApp(makeSnapshot(), 120, 34, "antigravity");
+    const setup = await renderApp(makeSnapshot(), 120, 34, "madv-surface");
@@ -202 +202 @@ describe("2. Wide mode (120×34) Antigravity focus: reversed stage and dock", ()
-      expect(frame).toContain("ANTIGRAVITY");
+      expect(frame).toContain("MADV-SURFACE");
@@ -219 +219 @@ describe("3. Focus and writer remain distinct", () => {
-    const setup = await renderApp(makeSnapshot(), 120, 34, "antigravity");
+    const setup = await renderApp(makeSnapshot(), 120, 34, "madv-surface");
@@ -300 +300 @@ describe("4. Headers display the exact role and model from the matching executio
-    const setup = await renderApp(makeSnapshot(), 120, 34, "antigravity");
+    const setup = await renderApp(makeSnapshot(), 120, 34, "madv-surface");
@@ -413 +413 @@ describe("6. Dock buffered-line count derived from real PTY output", () => {
-      <DockStrip surface="antigravity" state={snapshot} ptyOutput={"line1\nline2\nline3\n"} />,
+      <DockStrip surface="madv-surface" state={snapshot} ptyOutput={"line1\nline2\nline3\n"} />,
@@ -429 +429 @@ describe("6. Dock buffered-line count derived from real PTY output", () => {
-      <DockStrip surface="antigravity" state={snapshot} ptyOutput="" />,
+      <DockStrip surface="madv-surface" state={snapshot} ptyOutput="" />,
@@ -445 +445 @@ describe("6. Dock buffered-line count derived from real PTY output", () => {
-      <DockStrip surface="antigravity" state={snapshot} ptyOutput="" />,
+      <DockStrip surface="madv-surface" state={snapshot} ptyOutput="" />,
@@ -451 +451 @@ describe("6. Dock buffered-line count derived from real PTY output", () => {
-      expect(frame).toContain("ANTIGRAVITY");
+      expect(frame).toContain("MADV-SURFACE");
@@ -464 +464 @@ describe("6. Dock buffered-line count derived from real PTY output", () => {
-      <DockStrip surface="antigravity" state={snapshot} ptyOutput="" />,
+      <DockStrip surface="madv-surface" state={snapshot} ptyOutput="" />,
@@ -481 +481 @@ describe("6. Dock buffered-line count derived from real PTY output", () => {
-      <DockStrip surface="antigravity" state={snapshot} ptyOutput="" />,
+      <DockStrip surface="madv-surface" state={snapshot} ptyOutput="" />,
@@ -509 +509 @@ describe("Finding 1: connected===false with retained data stays truthful", () =>
-        { execution_id: "exec-antigravity", role: "independent-reviewer", surface: parseSurfaceId("antigravity"), model: "gemini-2.5-pro", provider: "google", independence_domain: "fixture-review-control", effort: "medium" },
+        { execution_id: "exec-antigravity", role: "independent-reviewer", surface: parseSurfaceId("madv-surface"), model: "gemini-2.5-pro", provider: "google", independence_domain: "fixture-review-control", effort: "medium" },
@@ -519 +519 @@ describe("Finding 1: connected===false with retained data stays truthful", () =>
-      <DockStrip surface="antigravity" state={snapshot} ptyOutput={"alpha\nbeta\n"} />,
+      <DockStrip surface="madv-surface" state={snapshot} ptyOutput={"alpha\nbeta\n"} />,
@@ -538 +538 @@ describe("Finding 1: connected===false with retained data stays truthful", () =>
-      <DockStrip surface="antigravity" state={snapshot} ptyOutput={"alpha\nbeta\n"} />,
+      <DockStrip surface="madv-surface" state={snapshot} ptyOutput={"alpha\nbeta\n"} />,
@@ -564 +564 @@ describe("Finding 1: connected===false with retained data stays truthful", () =>
-      <DockStrip surface="antigravity" state={snapshot} ptyOutput={"one\ntwo\nthree\n"} />,
+      <DockStrip surface="madv-surface" state={snapshot} ptyOutput={"one\ntwo\nthree\n"} />,
@@ -684 +684 @@ describe("Finding 2: DockStrip is one physical row at widths >= 80", () => {
-      <DockStrip surface="antigravity" state={snapshot} ptyOutput={"one\ntwo\n"} />,
+      <DockStrip surface="madv-surface" state={snapshot} ptyOutput={"one\ntwo\n"} />,
@@ -692 +692 @@ describe("Finding 2: DockStrip is one physical row at widths >= 80", () => {
-      expect(rows[0]).toContain("ANTIGRAVITY");
+      expect(rows[0]).toContain("MADV-SURFACE");
@@ -702 +702 @@ describe("Finding 2: DockStrip is one physical row at widths >= 80", () => {
-      const line = buildDockLine("antigravity", makeSnapshot({ activeWriter: "exec-claude-code", fencingToken: 3 }), "alpha\nbeta\n", w);
+      const line = buildDockLine("madv-surface", makeSnapshot({ activeWriter: "exec-claude-code", fencingToken: 3 }), "alpha\nbeta\n", w);
@@ -714 +714 @@ describe("Finding 2: DockStrip is one physical row at widths >= 80", () => {
-      "antigravity",
+      "madv-surface",
@@ -718 +718 @@ describe("Finding 2: DockStrip is one physical row at widths >= 80", () => {
-          { ...makeExecution("antigravity"), model: cjkModel },
+          { ...makeExecution("madv-surface"), model: cjkModel },
@@ -725 +725 @@ describe("Finding 2: DockStrip is one physical row at widths >= 80", () => {
-    expect(line).toContain("ANTIGRAVITY");
+    expect(line).toContain("MADV-SURFACE");
@@ -743 +743 @@ describe("Finding 2: DockStrip is one physical row at widths >= 80", () => {
-          { ...makeExecution("antigravity"), model: "gemini-2.5-pro" },
+          { ...makeExecution("madv-surface"), model: "gemini-2.5-pro" },
@@ -755,2 +755,2 @@ describe("Finding 2: DockStrip is one physical row at widths >= 80", () => {
-    const line = buildDockLine("antigravity", makeSnapshot(), "x\n", 80);
-    expect(line).toContain("ANTIGRAVITY");
+    const line = buildDockLine("madv-surface", makeSnapshot(), "x\n", 80);
+    expect(line).toContain("MADV-SURFACE");
@@ -772 +772 @@ describe("7. Narrow mode (60×24) tab row contains all four surfaces with textua
-      expect(frame).toContain("AGY");
+      expect(frame).toContain("MADV");
@@ -783 +783 @@ describe("7. Narrow mode (60×24) tab row contains all four surfaces with textua
-    const setup = await renderApp(makeSnapshot(), 60, 24, "antigravity");
+    const setup = await renderApp(makeSnapshot(), 60, 24, "madv-surface");
@@ -788 +788 @@ describe("7. Narrow mode (60×24) tab row contains all four surfaces with textua
-      expect(frame).toContain("AGY");
+      expect(frame).toContain("MADV");
@@ -798 +798 @@ describe("7. Narrow mode (60×24) tab row contains all four surfaces with textua
-    for (const focus of ["claude", "antigravity", "governance", "events"] as FocusTarget[]) {
+    for (const focus of ["claude", "madv-surface", "governance", "events"] as FocusTarget[]) {
@@ -807 +807 @@ describe("7. Narrow mode (60×24) tab row contains all four surfaces with textua
-        expect(frame).toContain("AGY");
+        expect(frame).toContain("MADV");
@@ -833 +833 @@ describe("8. Narrow mode (60×24): only the selected surface renders", () => {
-    const setup = await renderApp(makeSnapshot(), 60, 24, "antigravity");
+    const setup = await renderApp(makeSnapshot(), 60, 24, "madv-surface");
@@ -837 +837 @@ describe("8. Narrow mode (60×24): only the selected surface renders", () => {
-      expect(frame).toContain("ANTIGRAVITY");
+      expect(frame).toContain("MADV-SURFACE");
@@ -944 +944 @@ describe("11. Two identical renders from an unchanged snapshot produce identical
-    const setup1 = await renderApp(snapshot, 60, 24, "antigravity");
+    const setup1 = await renderApp(snapshot, 60, 24, "madv-surface");
@@ -953 +953 @@ describe("11. Two identical renders from an unchanged snapshot produce identical
-    const setup2 = await renderApp(snapshot, 60, 24, "antigravity");
+    const setup2 = await renderApp(snapshot, 60, 24, "madv-surface");
@@ -1038 +1038 @@ describe("Finding 4a: stage border spans the terminal width at 120 and 80", () =
-    const setup = await renderApp(makeSnapshot(), 80, 24, "antigravity");
+    const setup = await renderApp(makeSnapshot(), 80, 24, "madv-surface");
@@ -1056 +1056 @@ describe("Finding 4b: at 80 columns, the dock identity/status appears on exactly
-      80, 24, "antigravity",
+      80, 24, "madv-surface",
@@ -1079 +1079 @@ describe("Finding 4b: at 80 columns, the dock identity/status appears on exactly
-      const dockRows = rows.filter((r) => r.includes("ANTIGRAVITY") && r.includes("docked"));
+      const dockRows = rows.filter((r) => r.includes("MADV-SURFACE") && r.includes("docked"));
@@ -1091 +1091 @@ describe("Finding 4c: attribute focus and writership by line", () => {
-      120, 34, "antigravity",
+      120, 34, "madv-surface",
@@ -1098 +1098 @@ describe("Finding 4c: attribute focus and writership by line", () => {
-      const agyLine = rows.find((r) => r.includes("ANTIGRAVITY"));
+      const agyLine = rows.find((r) => r.includes("MADV-SURFACE"));
@@ -1128 +1128 @@ describe("Finding 4c: attribute focus and writership by line", () => {
-      const agyDock = rows.find((r) => r.includes("ANTIGRAVITY") && r.includes("docked"));
+      const agyDock = rows.find((r) => r.includes("MADV-SURFACE") && r.includes("docked"));
@@ -1145 +1145 @@ describe("Finding 4d: exact selected tab text for every focus target", () => {
-      const tabRow = frame.split("\n").find((l) => l.includes("CLAUDE") && l.includes("AGY"));
+      const tabRow = frame.split("\n").find((l) => l.includes("CLAUDE") && l.includes("MADV"));
@@ -1148 +1148 @@ describe("Finding 4d: exact selected tab text for every focus target", () => {
-      expect(tabRow!).not.toContain("AGY*");
+      expect(tabRow!).not.toContain("MADV*");
@@ -1157 +1157 @@ describe("Finding 4d: exact selected tab text for every focus target", () => {
-    const setup = await renderApp(makeSnapshot(), 60, 24, "antigravity");
+    const setup = await renderApp(makeSnapshot(), 60, 24, "madv-surface");
@@ -1161 +1161 @@ describe("Finding 4d: exact selected tab text for every focus target", () => {
-      const tabRow = frame.split("\n").find((l) => l.includes("CLAUDE") && l.includes("AGY"));
+      const tabRow = frame.split("\n").find((l) => l.includes("CLAUDE") && l.includes("MADV"));
@@ -1163 +1163 @@ describe("Finding 4d: exact selected tab text for every focus target", () => {
-      expect(tabRow!).toContain("AGY*");
+      expect(tabRow!).toContain("MADV*");
@@ -1177 +1177 @@ describe("Finding 4d: exact selected tab text for every focus target", () => {
-      const tabRow = frame.split("\n").find((l) => l.includes("CLAUDE") && l.includes("AGY"));
+      const tabRow = frame.split("\n").find((l) => l.includes("CLAUDE") && l.includes("MADV"));
@@ -1181 +1181 @@ describe("Finding 4d: exact selected tab text for every focus target", () => {
-      expect(tabRow!).not.toContain("AGY*");
+      expect(tabRow!).not.toContain("MADV*");
@@ -1193 +1193 @@ describe("Finding 4d: exact selected tab text for every focus target", () => {
-      const tabRow = frame.split("\n").find((l) => l.includes("CLAUDE") && l.includes("AGY"));
+      const tabRow = frame.split("\n").find((l) => l.includes("CLAUDE") && l.includes("MADV"));
@@ -1197 +1197 @@ describe("Finding 4d: exact selected tab text for every focus target", () => {
-      expect(tabRow!).not.toContain("AGY*");
+      expect(tabRow!).not.toContain("MADV*");
@@ -1292 +1292 @@ describe("Finding 4f: connected===false with retained identity/writer/output dat
-      <DockStrip surface="antigravity" state={snapshot} ptyOutput={"a\nb\nc\nd\n"} />,
+      <DockStrip surface="madv-surface" state={snapshot} ptyOutput={"a\nb\nc\nd\n"} />,
diff --git a/test/phase3a/harness-separation.test.ts b/test/phase3a/harness-separation.test.ts
index 6079ae7..5468f39 100644
--- a/test/phase3a/harness-separation.test.ts
+++ b/test/phase3a/harness-separation.test.ts
@@ -30 +30 @@ const EXCEPTIONS: Readonly<Record<string, { sha256: string; call?: string }>> =
-    sha256: "0b329d97e88a13bd58902fe7dd1afe971d52c61bbf310862230465fd1fdd3553", call: "host.handle.facts()[Symbol.asyncIterator]()",
+    sha256: "f728e1e37b0e9907f21875b2396eb2e1025718295d9bcfed7b61216ba1271854", call: "host.handle.facts()[Symbol.asyncIterator]()",
diff --git a/test/phase3b/absence.test.tsx b/test/phase3b/absence.test.tsx
index 0e99a5a..72a8c00 100644
--- a/test/phase3b/absence.test.tsx
+++ b/test/phase3b/absence.test.tsx
@@ -10 +10 @@ import { StatusBar } from "../../apps/madbridge/src/tui/components/StatusBar";
-import { AntigravityPane } from "../../apps/madbridge/src/tui/panes/AntigravityPane";
+import { MadvSurfacePane } from "../../apps/madbridge/src/tui/panes/AntigravityPane";
@@ -55,2 +55,2 @@ test("a null connection is unknown in bars, panes and docks", async () => {
-  for (const surface of ["claude-code", "antigravity"] as const) {
-    const Pane = surface === "claude-code" ? ClaudePane : AntigravityPane;
+  for (const surface of ["claude-code", "madv-surface"] as const) {
+    const Pane = surface === "claude-code" ? ClaudePane : MadvSurfacePane;
@@ -68 +68 @@ test("absent execution and ownership facts stay absent and queue depth stays hid
-  expect(governance).toContain("Antigravity: —");
+  expect(governance).toContain("madv-surface: —");
@@ -75,2 +75,2 @@ test("absent execution and ownership facts stay absent and queue depth stays hid
-  for (const surface of ["claude-code", "antigravity"] as const) {
-    const Pane = surface === "claude-code" ? ClaudePane : AntigravityPane;
+  for (const surface of ["claude-code", "madv-surface"] as const) {
+    const Pane = surface === "claude-code" ? ClaudePane : MadvSurfacePane;
@@ -83 +83 @@ test("a null token stays absent in writer, incident and session_open frames", as
-  for (const surface of ["claude-code", "antigravity"] as const) {
+  for (const surface of ["claude-code", "madv-surface"] as const) {
@@ -87 +87 @@ test("a null token stays absent in writer, incident and session_open frames", as
-    const Pane = surface === "claude-code" ? ClaudePane : AntigravityPane;
+    const Pane = surface === "claude-code" ? ClaudePane : MadvSurfacePane;
diff --git a/testdata/tui-chaos/goldens/governance_focus.grid.txt b/testdata/tui-chaos/goldens/governance_focus.grid.txt
index 382e445..556ee52 100644
--- a/testdata/tui-chaos/goldens/governance_focus.grid.txt
+++ b/testdata/tui-chaos/goldens/governance_focus.grid.txt
@@ -1 +1 @@
-# golden grid for tui-chaos — sha256:991bf9d04993ae105b37c7e356520f5f3c0498b58888ae29366c968fde1e6d14
+# golden grid for tui-chaos — sha256:abe2624ace26f240ccf4fc640525f2c938836b72cca363cab4a9d22a62c95efe
@@ -39 +39 @@ CLAUDE CODE | docked | WRITER tok#3 | builder | claude-sonnet-4 | 0 buffered
-ANTIGRAVITY | docked | independent-reviewer | gemini-2.5-pro | 0 buffered
+MADV-SURFACE | docked | independent-reviewer | MiniMax-M3.1-Flash | 0 buffered
diff --git a/testdata/tui-chaos/goldens/layout_resize.grid.txt b/testdata/tui-chaos/goldens/layout_resize.grid.txt
index 933873f..a815548 100644
--- a/testdata/tui-chaos/goldens/layout_resize.grid.txt
+++ b/testdata/tui-chaos/goldens/layout_resize.grid.txt
@@ -1 +1 @@
-# golden grid for tui-chaos — sha256:69a4cb0547ba4f12844248093a69fd09afbe3170e4253922d44d7576f8fbf713
+# golden grid for tui-chaos — sha256:c73fc7a32fa1def74b70b353c148423a38cedc3c52070359a6ed3357d27fc1b6
@@ -31 +31 @@ CLAUDE CODE | docked | WRITER tok#3 | builder | claude-sonnet-4 | 0 buffered
-ANTIGRAVITY | docked | independent-reviewer | gemini-2.5-pro | 0 buffered
+MADV-SURFACE | docked | independent-reviewer | MiniMax-M3.1-Flash | 0 buffered
```

### Deliberate breaks

The original zero-sequence run was restored before process exit. Its full passing and failing results and restore follow. The subsequent completed run provides the verification.

Mutation diff, trailing whitespace removed. 080-zero-diff.log · SHA-256 c8b45b103f672e1379b33ab7edef60eb2812f4704df13d6f8540a9e3a721e197

```diff
diff --git a/packages/supervisor/src/build.ts b/packages/supervisor/src/build.ts
index 452327f..c47d3d0 100644
--- a/packages/supervisor/src/build.ts
+++ b/packages/supervisor/src/build.ts
@@ -1025,7 +1025,7 @@ async function executeBuild(
             }
             const notifyFailure = (reason: string) => reportFailure(host.executionId, execution.surface, reason);
             const deliverFrame = deliver;
-            let nextOutputSeq = 1;
+            let nextOutputSeq = 0;
             const output = deliverFrame && ((bytes: Uint8Array) => deliverFrame({
               sessionId, executionId: host.executionId, outputSeq: nextOutputSeq++, bytes,
             }));
```

Guarded run 082-zero-test.log · SHA-256 b3c49eeec18626a1cb588ff6237744d56f90e9b9faa64b5badcb653d49b630fc

```text
(lines omitted)
test/phase3b/producer.test.ts:
10 |
11 | export const transportSurfaces = ["claude-code", "madv-surface"] as const;
12 | export async function observed(predicate: () => boolean | Promise<boolean>): Promise<void> {
13 |   const limit = performance.now() + 3500;
14 |   while (!await predicate()) {
15 |     if (performance.now() >= limit) throw new Error("offline observation deadline");
                                                   ^
error: offline observation deadline
      at observed (/Users/michaeldaley/builds/m3-r1/tui/test/phase3b/transport.ts:15:47)
      at async orderedTranscript (/Users/michaeldaley/builds/m3-r1/tui/test/phase3b/transport.ts:78:11)
      at async <anonymous> (/Users/michaeldaley/builds/m3-r1/tui/test/phase3b/producer.test.ts:8:18)
(fail) the live producer delivers contiguous monitor facts for each execution and excludes attestation [3945.19ms]
(pass) a refused output sequence interrupts the live session [738.62ms]

 1 pass
 1 fail
 4 expect() calls
Ran 2 tests across 1 file. [4.71s]
Fri Nov 27 18:53:38 UTC 2026
(lines omitted)
```

Restored with a clean per-file status. 083-zero-restore.log · SHA-256 a67dd77acb55bce28b6e2a43418547bc4b90331c0d2bae12191883e8c6c92f3f.

1c1a766135f45c7bd1c07799f532fefd6ffdd2fadbe2c587821b233b45aa78bc  -
1c1a766135f45c7bd1c07799f532fefd6ffdd2fadbe2c587821b233b45aa78bc  tui/packages/supervisor/src/build.ts

#### R1 zero-based output sequence

Mutation diff, trailing whitespace removed. 087-zero-diff.log · SHA-256 14db4f0b7f83ab55531a3e91d1836a7f4352f486c3f43808977eeaefb4f8322e

```diff
diff --git a/packages/supervisor/src/build.ts b/packages/supervisor/src/build.ts
index 452327f..c47d3d0 100644
--- a/packages/supervisor/src/build.ts
+++ b/packages/supervisor/src/build.ts
@@ -1025,7 +1025,7 @@ async function executeBuild(
             }
             const notifyFailure = (reason: string) => reportFailure(host.executionId, execution.surface, reason);
             const deliverFrame = deliver;
-            let nextOutputSeq = 1;
+            let nextOutputSeq = 0;
             const output = deliverFrame && ((bytes: Uint8Array) => deliverFrame({
               sessionId, executionId: host.executionId, outputSeq: nextOutputSeq++, bytes,
             }));
```

Guarded run 089-zero-test.log · SHA-256 b8334aae815412937e6ca5e0630e7bfbf31895effb62738ea1ac7864c7b51135

```text
(lines omitted)
test/phase3b/producer.test.ts:
10 |
11 | export const transportSurfaces = ["claude-code", "madv-surface"] as const;
12 | export async function observed(predicate: () => boolean | Promise<boolean>): Promise<void> {
13 |   const limit = performance.now() + 3500;
14 |   while (!await predicate()) {
15 |     if (performance.now() >= limit) throw new Error("offline observation deadline");
                                                   ^
error: offline observation deadline
      at observed (/Users/michaeldaley/builds/m3-r1/tui/test/phase3b/transport.ts:15:47)
      at async orderedTranscript (/Users/michaeldaley/builds/m3-r1/tui/test/phase3b/transport.ts:78:11)
      at async <anonymous> (/Users/michaeldaley/builds/m3-r1/tui/test/phase3b/producer.test.ts:8:18)
(fail) the live producer delivers contiguous monitor facts for each execution and excludes attestation [3928.39ms]
(pass) a refused output sequence interrupts the live session [743.51ms]

 1 pass
 1 fail
 4 expect() calls
Ran 2 tests across 1 file. [4.69s]
Fri Nov 27 18:55:45 UTC 2026
(lines omitted)
```

Restored with a clean per-file status. 090-zero-restore.log · SHA-256 3a6579b3981e8b7895f085e3cba12ffc94d40a96658c06b812583f179889025f.

1c1a766135f45c7bd1c07799f532fefd6ffdd2fadbe2c587821b233b45aa78bc  -
1c1a766135f45c7bd1c07799f532fefd6ffdd2fadbe2c587821b233b45aa78bc  tui/packages/supervisor/src/build.ts

#### R1 delivered attestation output

Mutation diff, trailing whitespace removed. 093-pre-diff.log · SHA-256 c891dec1203d950633db90d3a1013029d36edc358232b9d58e114159db958f8e

```diff
diff --git a/packages/adapter-claude-code/src/live.ts b/packages/adapter-claude-code/src/live.ts
index f1b46a6..4d23a1f 100644
--- a/packages/adapter-claude-code/src/live.ts
+++ b/packages/adapter-claude-code/src/live.ts
@@ -158,7 +158,7 @@ export function attestClaudeSession(input: Input, reserveWrite: () => boolean =
         if (failed) break;
         if (!reader.complete && performance.now() >= deadline) { stop("attestation_deadline"); break; }
         if (fact.kind === "output" && fact.bytes) {
-          const monitored = reader.complete;
+          const monitored = true;
           const cause = reader.push(fact.bytes);
           if (cause) stop(cause);
           if (monitored && input.onOutput) await input.onOutput(fact.bytes);
```

Guarded run 095-pre-test.log · SHA-256 ce4beec7fac1eb89eafdec212624c402628871b1215068102ec547870c0fb7bd

```text
(lines omitted)
test/phase3b/producer.test.ts:
3 | import { openTransport, orderedTranscript, transportSurfaces } from "./transport";
4 |
5 | test("the live producer delivers contiguous monitor facts for each execution and excludes attestation", async () => {
6 |   for (const surface of transportSurfaces) {
7 |     const executionId = surface === "claude-code" ? "builder" : "reviewer";
8 |     expect(await orderedTranscript(surface)).toEqual([
                                                 ^
error: expect(received).toEqual(expected)

@@ -1,18 +1,595 @@
  [
    {
      "bytes": [
+       123,
+       34,
+       115,
+       101,
+       115,
+       115,
(lines omitted)
      at <anonymous> (/Users/michaeldaley/builds/m3-r1/tui/test/phase3b/producer.test.ts:8:46)
(fail) the live producer delivers contiguous monitor facts for each execution and excludes attestation [534.11ms]
15 | test("a refused output sequence interrupts the live session", async () => {
16 |   for (const surface of transportSurfaces) {
17 |     const t = await openTransport(surface);
18 |     try {
19 |       const frame = { sessionId: t.sessionId, executionId: t.writer.execution_id, outputSeq: 2, bytes: Uint8Array.of(42) };
20 |       await expect(unsafeTestOnlyIngestRawOutputFrame(t.client, frame)).rejects.toThrow();
                                                                                     ^
error: expect(received).rejects.toThrow(expected)

Expected promise that rejects
Received promise that resolved: Promise { <resolved> }

      at <anonymous> (/Users/michaeldaley/builds/m3-r1/tui/test/phase3b/producer.test.ts:20:81)
(fail) a refused output sequence interrupts the live session [342.44ms]

 0 pass
 2 fail
 2 expect() calls
Ran 2 tests across 1 file. [897.00ms]
(lines omitted)
```

Restored with a clean per-file status. 096-pre-restore.log · SHA-256 9ab7b605a320e6849dcbfeeae581033ab76effe4572a17cd5271c146966c7d15.

ecbcf8c1a2e08134dddf60eec6df0526eb000dec53b013752f0fc8807d5204b4  -
ecbcf8c1a2e08134dddf60eec6df0526eb000dec53b013752f0fc8807d5204b4  tui/packages/adapter-claude-code/src/live.ts

#### R1 accepted a sequence gap

Mutation diff, trailing whitespace removed. 099-gap-diff.log · SHA-256 25b70a115b68c84f08f9a3037cd6a56d311c7325eacb64c1cb4072a0d9d700e0

```diff
diff --git a/packages/broker/src/in-process-client.ts b/packages/broker/src/in-process-client.ts
index fec1cae..3296c09 100644
--- a/packages/broker/src/in-process-client.ts
+++ b/packages/broker/src/in-process-client.ts
@@ -419,7 +419,7 @@ function bindClient(broker: RuntimeBroker, principal: ClientPrincipal) {

   async function deliver(frame: OutputFrame): Promise<void> {
     const violation = ingestOutputFrame(frame);
-    if (violation !== null) await raise(violation);
+    if (violation !== null) return;
   }

   testSeams.set(client, {
```

Guarded run 101-gap-test.log · SHA-256 7ab11023025d338b77c4a06987716f522b6404460f540bc0aabc4bfac14f9032

```text
(lines omitted)
(pass) the live producer delivers contiguous monitor facts for each execution and excludes attestation [752.00ms]
15 | test("a refused output sequence interrupts the live session", async () => {
16 |   for (const surface of transportSurfaces) {
17 |     const t = await openTransport(surface);
18 |     try {
19 |       const frame = { sessionId: t.sessionId, executionId: t.writer.execution_id, outputSeq: 2, bytes: Uint8Array.of(42) };
20 |       await expect(unsafeTestOnlyIngestRawOutputFrame(t.client, frame)).rejects.toThrow();
                                                                                     ^
error: expect(received).rejects.toThrow(expected)

Expected promise that rejects
Received promise that resolved: Promise { <resolved> }

      at <anonymous> (/Users/michaeldaley/builds/m3-r1/tui/test/phase3b/producer.test.ts:20:81)
(fail) a refused output sequence interrupts the live session [386.07ms]

 1 pass
 1 fail
 3 expect() calls
Ran 2 tests across 1 file. [1157.00ms]
(lines omitted)
```

Restored with a clean per-file status. 102-gap-restore.log · SHA-256 aa771ddd6bac7f511cc75f16e025837c911fc5271eefd4d1f1e45c1ec6f4a58a.

ca03df707bb74af99205c716c230ab997e2e7cb1d38703bfd9d61f737b6da219  -
ca03df707bb74af99205c716c230ab997e2e7cb1d38703bfd9d61f737b6da219  tui/packages/broker/src/in-process-client.ts

#### R1 production seam import

Mutation diff, trailing whitespace removed. 105-seam-diff.log · SHA-256 4c2946e5edc0a304e586b998214374633285495e44a5f9b93278bd5584163724

```diff
diff --git a/packages/supervisor/src/build.ts b/packages/supervisor/src/build.ts
index 452327f..36f0b32 100644
--- a/packages/supervisor/src/build.ts
+++ b/packages/supervisor/src/build.ts
@@ -23,6 +23,7 @@ import { createSessionStorage, rollbackSessionStorage, type SessionStorage } fro
 import { invalidateToken, issueInitialToken } from "../../broker/src/fencing";
 import { HOST_DEADLINES_MS, terminateChildGroup } from "../../pty-host/src/signals";
 import {
+  unsafeTestOnlyIngestOutputFrame,
   createInProcessBrokerClient,
   createLiveFounderClient,
   type InProcessBrokerClient,
```

Guarded run 107-seam-test.log · SHA-256 7e09fc99b494afa88b42b1c2bf59b95a975736bd0996fc9fe2d16cb9baf9bbf2

```text
(lines omitted)
test/phase3b/m3-separation.test.ts:
31 |           offenders.push(relative(root, path));
32 |         }
33 |       }
34 |     }
35 |   }
36 |   expect(offenders).toEqual([]);
                         ^
error: expect(received).toEqual(expected)

- []
+ [
+   "packages/supervisor/src/build.ts",
+ ]

- Expected  - 1
+ Received  + 3

      at <anonymous> (/Users/michaeldaley/builds/m3-r1/tui/test/phase3b/m3-separation.test.ts:36:21)
(fail) production imports no private broker test seam [46.92ms]
(lines omitted)
 0 pass
 1 fail
 1 expect() calls
Ran 1 test across 1 file. [178.00ms]
(lines omitted)
```

Restored with a clean per-file status. 108-seam-restore.log · SHA-256 625998d27015b949e21f3772aa0cf9c5cf6b980eb66b354b0e90c7ce3b5a0bc1.

1c1a766135f45c7bd1c07799f532fefd6ffdd2fadbe2c587821b233b45aa78bc  -
1c1a766135f45c7bd1c07799f532fefd6ffdd2fadbe2c587821b233b45aa78bc  tui/packages/supervisor/src/build.ts

#### R2 crossed pane streams

Mutation diff, trailing whitespace removed. 136-wrong-pane-diff.log · SHA-256 0157132a70d18a90af683f6f4fc7b158ea3b0b51152fecd9cb0f34dab9e1ca19

```diff
diff --git a/apps/madbridge/src/tui/App.tsx b/apps/madbridge/src/tui/App.tsx
index 650c693..ef2dcac 100644
--- a/apps/madbridge/src/tui/App.tsx
+++ b/apps/madbridge/src/tui/App.tsx
@@ -418,7 +418,7 @@ export function App({ client, subscribe, onPtyWrite, onApprovalResolve, onQuit,
           <>
             {/* Wide mode: focused surface is the full-width stage. */}
             {claudeFocused && (
-              <ClaudePane active={true} state={state} ptyOutput={client ? claudeRetained : ui.claudeOutput} />
+              <ClaudePane active={true} state={state} ptyOutput={client ? secondRetained : ui.claudeOutput} />
             )}
             {antigravityFocused && (
               <AntigravityPane active={true} state={state} ptyOutput={client ? secondRetained : ui.antigravityOutput} />
```

Guarded run 139-wrong-pane-test.log · SHA-256 40c53bc91f05d47a5ce5478ffb8f614bb12d31c7a724bcd7a4247ffc318340fc

```text
(lines omitted)
This ensures that you're testing the behavior the user would see in the browser. Learn more at https://react.dev/link/wrap-tests-with-act
17 |       await act(async () => { feed.emit(id, bytes(text)); });
18 |       await view.flush();
19 |     }
20 |     function check(stage: string, dock: string) {
21 |       const lines = view.captureCharFrame().split("\n");
22 |       expect(lines.filter(line => !line.includes("docked")).join("\n")).toContain(stage);
                                                                             ^
error: expect(received).toContain(expected)

Expected to contain: "alpha bravo"
Received: "[ BUILDER* ][ ARCHITECT ][ OPERATOR ]                                                                                                                     \nMODEL unpinned | PROFILE BUILDER | MODE APPLY                                                                                                             \n┌────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────┐\n│CLAUDE CODE | FOCUSED | WRITER tok#17 | builder | builder-model                                                                                         │\n│tango sierra                                                                                                                                            │\n│                                                                                                                                                        │\n│                                                                                                                                                        │\n│                                                                                                                                                        │\n│                                                                                                                                                        │\n│                                                                                                                                                        │\n│                                                                                                                                                        │\n│                                                                                                                                                        │\n│                                                                                                                                                        │\n│                                                                                                                                                        │\n│                                                                                                                                                        │\n│                                                                                                                                                        │\n│                                                                                                                                                        │\n│                                                                                                                                                        │\n│                                                                                                                                                        │\n│                                                                                                                                                        │\n│                                                                                                                                                        │\n│                                                                                                                                                        │\n│                                                                                                                                                        │\n│                                                                                                                                                        │\n│                                                                                                                                                        │\n│                                                                                                                                                        │\n│                                                                                                                                                        │\n│                                                                                                                                                        │\n│                                                                                                                                                        │\n│                                                                                                                                                        │\n│                                                                                                                                                        │\n│                                                                                                                                                        │\n└────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────┘\nCONNECTED | session active | writer UNKNOWN | pending 0 | focus CLAUDE | seat BUILDER (APPLY) | ledger #0                                                 \n"

      at check (/Users/michaeldaley/builds/m3-r1/tui/test/phase3b/retention.test.tsx:22:73)
      at <anonymous> (/Users/michaeldaley/builds/m3-r1/tui/test/phase3b/retention.test.tsx:25:5)
(fail) interleaved output reaches each pane and dock in host order [106.53ms]
(pass) the line cap drops oldest content and counts received and retained frames and bytes [10.24ms]
(pass) the byte cap retains the newest bytes including a partial frame [8.11ms]

 2 pass
 1 fail
 15 expect() calls
Ran 3 tests across 1 file. [200.00ms]
(lines omitted)
```

Restored with a clean per-file status. 140-wrong-pane-restore.log · SHA-256 3532d8aaab41066754c6f6cf88484b1e5f00322c6c144bdf83063e48d4070d67.

8c98e2d14c8128f13741f47625bd2ce8e2b642aea457c1bd0fb5a4072a8381d1  -
8c98e2d14c8128f13741f47625bd2ce8e2b642aea457c1bd0fb5a4072a8381d1  tui/apps/madbridge/src/tui/App.tsx

#### R2 reordered same-execution frames

Mutation diff, trailing whitespace removed. 142-order-diff.log · SHA-256 42c16426a66f10c507f90c933632a623c496ef94f7ed428a728c5120109f72da

```diff
diff --git a/apps/madbridge/src/tui/live/retention.ts b/apps/madbridge/src/tui/live/retention.ts
index 82204e4..0a89474 100644
--- a/apps/madbridge/src/tui/live/retention.ts
+++ b/apps/madbridge/src/tui/live/retention.ts
@@ -46,6 +46,11 @@ export class PaneRetention {
       // Own the surviving bytes. A short suffix must not pin a large input array.
       this.last = { start: start + offset, bytes: new Uint8Array(bytes.subarray(offset)), count: 1 };
       this.chunks.set(this.receivedFrames, this.last);
+      if (this.receivedFrames === 2) {
+        const first = this.chunks.get(1)!;
+        this.chunks.delete(1);
+        this.chunks.set(1, first);
+      }
     }
     for (const [sequence, chunk] of this.chunks) {
       if (chunk.start >= floor) break;
```

Guarded run 145-order-test.log · SHA-256 2d36c97230c06e1bcb7d8563c7a2fcf0db732092a07ca4d6f554bebaeb4b1b3b

```text
(lines omitted)
This ensures that you're testing the behavior the user would see in the browser. Learn more at https://react.dev/link/wrap-tests-with-act
17 |       await act(async () => { feed.emit(id, bytes(text)); });
18 |       await view.flush();
19 |     }
20 |     function check(stage: string, dock: string) {
21 |       const lines = view.captureCharFrame().split("\n");
22 |       expect(lines.filter(line => !line.includes("docked")).join("\n")).toContain(stage);
                                                                             ^
error: expect(received).toContain(expected)

Expected to contain: "alpha bravo"
Received: "[ BUILDER* ][ ARCHITECT ][ OPERATOR ]                                                                                                                     \nMODEL unpinned | PROFILE BUILDER | MODE APPLY                                                                                                             \n┌────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────┐\n│CLAUDE CODE | FOCUSED | WRITER tok#17 | builder | builder-model                                                                                         │\n│bravoalpha                                                                                                                                              │\n│                                                                                                                                                        │\n│                                                                                                                                                        │\n│                                                                                                                                                        │\n│                                                                                                                                                        │\n│                                                                                                                                                        │\n│                                                                                                                                                        │\n│                                                                                                                                                        │\n│                                                                                                                                                        │\n│                                                                                                                                                        │\n│                                                                                                                                                        │\n│                                                                                                                                                        │\n│                                                                                                                                                        │\n│                                                                                                                                                        │\n│                                                                                                                                                        │\n│                                                                                                                                                        │\n│                                                                                                                                                        │\n│                                                                                                                                                        │\n│                                                                                                                                                        │\n│                                                                                                                                                        │\n│                                                                                                                                                        │\n│                                                                                                                                                        │\n│                                                                                                                                                        │\n│                                                                                                                                                        │\n│                                                                                                                                                        │\n│                                                                                                                                                        │\n│                                                                                                                                                        │\n│                                                                                                                                                        │\n└────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────┘\nCONNECTED | session active | writer UNKNOWN | pending 0 | focus CLAUDE | seat BUILDER (APPLY) | ledger #0                                                 \n"

      at check (/Users/michaeldaley/builds/m3-r1/tui/test/phase3b/retention.test.tsx:22:73)
      at <anonymous> (/Users/michaeldaley/builds/m3-r1/tui/test/phase3b/retention.test.tsx:25:5)
(fail) interleaved output reaches each pane and dock in host order [106.97ms]
37 | test("the line cap drops oldest content and counts received and retained frames and bytes", () => {
38 |   const buffer = new PaneRetention();
39 |   buffer.append(bytes("old\r"));
40 |   buffer.append(bytes("\n"));
41 |   for (let i = 0; i < 9_999; i++) buffer.append(bytes("x\n"));
42 |   expect(buffer.text()).toBe("old\r\n" + "x\n".repeat(9_999));
                             ^
error: expect(received).toBe(expected)

@@ -1,6 +1,7 @@
- "old
+ "
+ old
  x
  x
  x
  x
  x

(lines omitted)
      at <anonymous> (/Users/michaeldaley/builds/m3-r1/tui/test/phase3b/retention.test.tsx:42:25)
(fail) the line cap drops oldest content and counts received and retained frames and bytes [5.40ms]
57 |   block[1] = 99;
58 |   buffer.append(block);
59 |   buffer.append(bytes("end"));
60 |   expect(buffer.receivedFrames).toBe(3);
61 |   expect(buffer.receivedBytes).toBe(2_097_156);
62 |   expect(buffer.retainedFrames).toBe(2);
                                     ^
error: expect(received).toBe(expected)

Expected: 2
Received: 3

      at <anonymous> (/Users/michaeldaley/builds/m3-r1/tui/test/phase3b/retention.test.tsx:62:33)
(fail) the byte cap retains the newest bytes including a partial frame [10.88ms]

 0 pass
 3 fail
 5 expect() calls
Ran 3 tests across 1 file. [196.00ms]
(lines omitted)
```

Restored with a clean per-file status. 146-order-restore.log · SHA-256 e59befa0e6ba0cdddc8babf5429596aa62769a6407201697a4f71efbd41c0362.

367581629e87b3bf0e12c2362148b858f86b3346bc6c80478bb1a4704b06c0c2  -
367581629e87b3bf0e12c2362148b858f86b3346bc6c80478bb1a4704b06c0c2  tui/apps/madbridge/src/tui/live/retention.ts

#### R2 raised line cap

Mutation diff, trailing whitespace removed. 148-line-limit-diff.log · SHA-256 d7395ec85d0c9f0d6948993336bf8af37be3e94855358016c046ac7b2cc27dd1

```diff
diff --git a/apps/madbridge/src/tui/live/retention.ts b/apps/madbridge/src/tui/live/retention.ts
index 82204e4..53362e5 100644
--- a/apps/madbridge/src/tui/live/retention.ts
+++ b/apps/madbridge/src/tui/live/retention.ts
@@ -1,7 +1,7 @@
 import { useSyncExternalStore } from "react";
 import type { BrokerClient } from "@madventures/broker";

-export const MAX_PANE_LINES = 10_000;
+export const MAX_PANE_LINES = 10_001;
 export const MAX_PANE_BYTES = 2_097_152;

 interface Chunk {
```

Guarded run 151-line-limit-test.log · SHA-256 9418080af308950e334451c2d6f9c09d1573d644de6e71e23b282b9bacfd996b

```text
(lines omitted)
(pass) interleaved output reaches each pane and dock in host order [140.47ms]
41 |   for (let i = 0; i < 9_999; i++) buffer.append(bytes("x\n"));
42 |   expect(buffer.text()).toBe("old\r\n" + "x\n".repeat(9_999));
43 |   buffer.append(bytes("tail"));
44 |   expect(buffer.receivedFrames).toBe(10_002);
45 |   expect(buffer.receivedBytes).toBe(20_007);
46 |   expect(buffer.retainedFrames).toBe(10_000);
                                     ^
error: expect(received).toBe(expected)

Expected: 10000
Received: 10002

      at <anonymous> (/Users/michaeldaley/builds/m3-r1/tui/test/phase3b/retention.test.tsx:46:33)
(fail) the line cap drops oldest content and counts received and retained frames and bytes [7.38ms]
(pass) the byte cap retains the newest bytes including a partial frame [11.00ms]

 2 pass
 1 fail
 16 expect() calls
Ran 3 tests across 1 file. [235.00ms]
(lines omitted)
```

Restored with a clean per-file status. 152-line-limit-restore.log · SHA-256 07c6693d1fcbce049619e1f7e9d4c93dc470479ac244a7520c4cb63d1c38e022.

367581629e87b3bf0e12c2362148b858f86b3346bc6c80478bb1a4704b06c0c2  -
367581629e87b3bf0e12c2362148b858f86b3346bc6c80478bb1a4704b06c0c2  tui/apps/madbridge/src/tui/live/retention.ts

#### R2 newest dropped first

Mutation diff, trailing whitespace removed. 154-newest-diff.log · SHA-256 799c9baf1d861dcba566ea5c4d02b8bbcd44a61642f1499d8919a7ab5cdfe83d

```diff
diff --git a/apps/madbridge/src/tui/live/retention.ts b/apps/madbridge/src/tui/live/retention.ts
index 82204e4..7d14d51 100644
--- a/apps/madbridge/src/tui/live/retention.ts
+++ b/apps/madbridge/src/tui/live/retention.ts
@@ -24,6 +24,7 @@ export class PaneRetention {
   retainedBytes = 0;

   append(bytes: Uint8Array): void {
+    if (this.lineCount >= MAX_PANE_LINES) return;
     const start = this.receivedBytes;
     for (let i = 0; i < bytes.length; i++) {
       const byte = bytes[i];
```

Guarded run 157-newest-test.log · SHA-256 28b5b1e94bff24a259b7fdd3f9b1e33d1e00236d144595dceffde0b6313e15ec

```text
(lines omitted)
(pass) interleaved output reaches each pane and dock in host order [141.09ms]
39 |   buffer.append(bytes("old\r"));
40 |   buffer.append(bytes("\n"));
41 |   for (let i = 0; i < 9_999; i++) buffer.append(bytes("x\n"));
42 |   expect(buffer.text()).toBe("old\r\n" + "x\n".repeat(9_999));
43 |   buffer.append(bytes("tail"));
44 |   expect(buffer.receivedFrames).toBe(10_002);
                                     ^
error: expect(received).toBe(expected)

Expected: 10002
Received: 10001

      at <anonymous> (/Users/michaeldaley/builds/m3-r1/tui/test/phase3b/retention.test.tsx:44:33)
(fail) the line cap drops oldest content and counts received and retained frames and bytes [6.81ms]
(pass) the byte cap retains the newest bytes including a partial frame [11.34ms]

 2 pass
 1 fail
 14 expect() calls
Ran 3 tests across 1 file. [231.00ms]
(lines omitted)
```

Restored with a clean per-file status. 158-newest-restore.log · SHA-256 08caa0b10ba58aae66e0676269e42decb6338520d38f2a943f3d673a83545384.

367581629e87b3bf0e12c2362148b858f86b3346bc6c80478bb1a4704b06c0c2  -
367581629e87b3bf0e12c2362148b858f86b3346bc6c80478bb1a4704b06c0c2  tui/apps/madbridge/src/tui/live/retention.ts

#### R2 raised byte cap

Mutation diff, trailing whitespace removed. 160-byte-limit-diff.log · SHA-256 d821faae2b2546e0e7c0cd8e9a50747304b61c65c7d258c841b447b026a0e7b3

```diff
diff --git a/apps/madbridge/src/tui/live/retention.ts b/apps/madbridge/src/tui/live/retention.ts
index 82204e4..2a87fc2 100644
--- a/apps/madbridge/src/tui/live/retention.ts
+++ b/apps/madbridge/src/tui/live/retention.ts
@@ -2,7 +2,7 @@ import { useSyncExternalStore } from "react";
 import type { BrokerClient } from "@madventures/broker";

 export const MAX_PANE_LINES = 10_000;
-export const MAX_PANE_BYTES = 2_097_152;
+export const MAX_PANE_BYTES = 2_097_153;

 interface Chunk {
   start: number;
```

Guarded run 163-byte-limit-test.log · SHA-256 644c27e6782eae28169a629a39e443ce09a6823eb272bf9e9e60c5ff15821908

```text
(lines omitted)
(pass) interleaved output reaches each pane and dock in host order [142.43ms]
(pass) the line cap drops oldest content and counts received and retained frames and bytes [12.25ms]
58 |   buffer.append(block);
59 |   buffer.append(bytes("end"));
60 |   expect(buffer.receivedFrames).toBe(3);
61 |   expect(buffer.receivedBytes).toBe(2_097_156);
62 |   expect(buffer.retainedFrames).toBe(2);
63 |   expect(buffer.retainedBytes).toBe(2_097_152);
                                    ^
error: expect(received).toBe(expected)

Expected: 2097152
Received: 2097153

      at <anonymous> (/Users/michaeldaley/builds/m3-r1/tui/test/phase3b/retention.test.tsx:63:32)
(fail) the byte cap retains the newest bytes including a partial frame [7.88ms]

 2 pass
 1 fail
 16 expect() calls
Ran 3 tests across 1 file. [234.00ms]
(lines omitted)
```

Restored with a clean per-file status. 164-byte-limit-restore.log · SHA-256 8ebe2488e78fef2a192234a22049e28aa5977a565ba20ddc6194a140631ea286.

367581629e87b3bf0e12c2362148b858f86b3346bc6c80478bb1a4704b06c0c2  -
367581629e87b3bf0e12c2362148b858f86b3346bc6c80478bb1a4704b06c0c2  tui/apps/madbridge/src/tui/live/retention.ts

#### R2 count omitted

Mutation diff, trailing whitespace removed. 166-count-diff.log · SHA-256 ffac3d1ae6768cb18dd723c69d744ceb7d087d8a9d54348bab9d87c71f35bf79

```diff
diff --git a/apps/madbridge/src/tui/live/retention.ts b/apps/madbridge/src/tui/live/retention.ts
index 82204e4..7391ef9 100644
--- a/apps/madbridge/src/tui/live/retention.ts
+++ b/apps/madbridge/src/tui/live/retention.ts
@@ -58,7 +58,7 @@ export class PaneRetention {
       this.chunks.delete(sequence);
       this.retainedFrames -= chunk.count;
     }
-    this.retainedBytes = this.receivedBytes - floor;
+    this.retainedBytes = this.receivedBytes;
   }

   *frames(): IterableIterator<Uint8Array> {
```

Guarded run 169-count-test.log · SHA-256 f964c4da6503950ffd2ed0d414e579a487c5bb42e278676a9459cdc34f7da246

```text
(lines omitted)
(pass) interleaved output reaches each pane and dock in host order [142.26ms]
42 |   expect(buffer.text()).toBe("old\r\n" + "x\n".repeat(9_999));
43 |   buffer.append(bytes("tail"));
44 |   expect(buffer.receivedFrames).toBe(10_002);
45 |   expect(buffer.receivedBytes).toBe(20_007);
46 |   expect(buffer.retainedFrames).toBe(10_000);
47 |   expect(buffer.retainedBytes).toBe(20_002);
                                    ^
error: expect(received).toBe(expected)

Expected: 20002
Received: 20007

      at <anonymous> (/Users/michaeldaley/builds/m3-r1/tui/test/phase3b/retention.test.tsx:47:32)
(fail) the line cap drops oldest content and counts received and retained frames and bytes [6.49ms]
58 |   buffer.append(block);
59 |   buffer.append(bytes("end"));
60 |   expect(buffer.receivedFrames).toBe(3);
61 |   expect(buffer.receivedBytes).toBe(2_097_156);
62 |   expect(buffer.retainedFrames).toBe(2);
63 |   expect(buffer.retainedBytes).toBe(2_097_152);
                                    ^
error: expect(received).toBe(expected)

Expected: 2097152
Received: 2097156

      at <anonymous> (/Users/michaeldaley/builds/m3-r1/tui/test/phase3b/retention.test.tsx:63:32)
(fail) the byte cap retains the newest bytes including a partial frame [11.52ms]

 1 pass
 2 fail
 14 expect() calls
Ran 3 tests across 1 file. [232.00ms]
(lines omitted)
```

Restored with a clean per-file status. 170-count-restore.log · SHA-256 94d856e315f36ddb24471af722f19219abd3e6d744984cef8b166da9cb901d8f.

367581629e87b3bf0e12c2362148b858f86b3346bc6c80478bb1a4704b06c0c2  -
367581629e87b3bf0e12c2362148b858f86b3346bc6c80478bb1a4704b06c0c2  tui/apps/madbridge/src/tui/live/retention.ts

The quoted failure context in 209 omits one line containing a configuration path literal. The recorded assertion and every test result are preserved.

#### R3 early acknowledgement

Mutation diff, trailing whitespace removed. 206-before-ack-diff.log · SHA-256 1e0c83a2d8f3e8a51021924eaa68d08a19c614c70d7b729aefd29ed8fcdb95db

```diff
diff --git a/packages/broker/src/pty-host-supervisor.ts b/packages/broker/src/pty-host-supervisor.ts
index 5024593..bd3d96d 100644
--- a/packages/broker/src/pty-host-supervisor.ts
+++ b/packages/broker/src/pty-host-supervisor.ts
@@ -338,6 +338,7 @@ export async function sendAcknowledgedCommand(
       // A write error cannot prove what the host read. Its ack or the original deadline decides.
     }
     check();
+    if (kind === "resize") return true;
     if (await promise) return true;
     // Closure or preemption by termination already has its own containment path.
     if (pendingAcks.get(handle) !== pending) return false;
```

Guarded run 209-before-ack-test.log · SHA-256 eb87b6accbd9d9d8772a2f1692d8a203d2e6c179ca3910b1184ac50c263f6311

```text
(lines omitted)
test/phase3b/dispatch.test.ts:
10 |     expect(result.frames).toEqual([
11 |       { kind: "resize", pending: true, cols: 73, rows: 19 },
12 |       { kind: "input", pending: true, bytes: result.expected },
13 |     ]);
14 |     expect(result.child).toEqual({ bytes: result.expected, cols: 73, rows: 19 });
15 |     expect(result.outcomes).toEqual((["pty_resize", "pty_input"] as const).map(kind => ({
                                 ^
error: expect(received).toEqual(expected)

  [
    {
      "acceptedAfterResume": true,
-     "answeredWhileStopped": false,
+     "answeredWhileStopped": true,
      "kind": "pty_resize",
-     "registered": true,
+     "registered": false,
    },
    {
(lines omitted)
      at <anonymous> (/Users/michaeldaley/builds/m3-r1/tui/test/phase3b/dispatch.test.ts:15:29)
(fail) both host commands reach the child and wait for the matching ack [522.71ms]
43 |         const command = kind === "pty_input" ? { ...base, kind, bytes: encodedLine(surface, "offline wedge") }
44 |           : { ...base, kind, cols: 61, rows: 17 };
45 |         kill(host.hostPid, "SIGSTOP");
46 |         const started = performance.now();
47 |         const result = await t.client.request(command);
48 |         expect(result).toMatchObject({ ok: false, error: "host_unavailable" });
                            ^
error: expect(received).toMatchObject(expected)

  {
-   "error": "host_unavailable",
-   "ok": false,
+   "acceptedSnapshotSeq": 3,
+   "commandId": "offline-wedge",
+   "ok": true,
  }

- Expected  - 2
+ Received  + 3
(lines omitted)
      at <anonymous> (/Users/michaeldaley/builds/m3-r1/tui/test/phase3b/dispatch.test.ts:48:24)
(fail) a missed acknowledgement contains the stopped host and interrupts the session [343.16ms]
539 |       hostCapabilities: { pty: !0, processGroups: !0, termination: !0, timing: !0 },
540 |       observedHostFacts: {},
541 |       now,
542 |       signal: new AbortController().signal
543 |     }, { registration: (surface) => registry.get(surface), freshRecord: (_root, _repo, _worktree, surface) => records.get(surface) ?? null });
544 |       throw Error(`FixturePreflightFailed:${preflight.failure}`);
                                       ^
error: FixturePreflightFailed:identity_mismatch
(lines omitted)
      at async originalBuildInput (/Users/michaeldaley/builds/m3-r1/tui/test/phase3b/unbridged.ts:32:37)
      at async <anonymous> (/Users/michaeldaley/builds/m3-r1/tui/test/phase3b/dispatch.test.ts:94:26)
(fail) execution clients and the original build have no host bridge [1110.04ms]
(pass) the madv byte sender begins a checked request and refuses a closed monitor [385.85ms]

 1 pass
 3 fail
 24 expect() calls
Ran 4 tests across 1 file. [2.38s]
Fri Nov 27 20:08:38 UTC 2026
(lines omitted)
```

Restored with a clean per-file status. 210-before-ack-restore.log · SHA-256 3f433258a3e5a014412c4afc36ea806b7a44a2fbe112aab169b102fec0be482a.

1280fad9b047286cee911116da583340a60e239ddd9f66a206aec52807aff75e  -
1280fad9b047286cee911116da583340a60e239ddd9f66a206aec52807aff75e  tui/packages/broker/src/pty-host-supervisor.ts

#### R3 deadline without escalation

Mutation diff, trailing whitespace removed. 212-no-escalation-diff.log · SHA-256 2ac6257d189e7efb6ba8d2b9c0a5ea7e4070b7c201bf16b0cb75a2a6a289c9c3

```diff
diff --git a/packages/broker/src/pty-host-supervisor.ts b/packages/broker/src/pty-host-supervisor.ts
index 5024593..5939e7d 100644
--- a/packages/broker/src/pty-host-supervisor.ts
+++ b/packages/broker/src/pty-host-supervisor.ts
@@ -341,7 +341,7 @@ export async function sendAcknowledgedCommand(
     if (await promise) return true;
     // Closure or preemption by termination already has its own containment path.
     if (pendingAcks.get(handle) !== pending) return false;
-    const containing = startEscalation(handle, pgid, handle.hostPid, started);
+    const containing = Promise.resolve();
     interrupt();
     await containing;
     return false;
```

Guarded run 215-no-escalation-test.log · SHA-256 9d29c6b752387a10143814086818e9d98d1770a16e201076e112489b9131f0fa

```text
(lines omitted)
(pass) both host commands reach the child and wait for the matching ack [860.65ms]
47 |         const result = await t.client.request(command);
48 |         expect(result).toMatchObject({ ok: false, error: "host_unavailable" });
49 |         expect(closeStdinCallCountForTest(host.handle)).toBeGreaterThan(0);
50 |         for (const pid of [-child.pgid!, host.hostPid]) {
51 |           const sent = kills.find(k => k.pid === pid);
52 |           expect(sent).toBeDefined();
                            ^
error: expect(received).toBeDefined()

Received: undefined

      at <anonymous> (/Users/michaeldaley/builds/m3-r1/tui/test/phase3b/dispatch.test.ts:52:24)
(fail) a missed acknowledgement contains the stopped host and interrupts the session [626.32ms]
(pass) execution clients and the original build have no host bridge [1232.00ms]
(pass) the madv byte sender begins a checked request and refuses a closed monitor [342.09ms]

 3 pass
 1 fail
 34 expect() calls
Ran 4 tests across 1 file. [3.08s]
(lines omitted)
```

Restored with a clean per-file status. 216-no-escalation-restore.log · SHA-256 8b837ba77d2f15883933ef6d8f63ad3c8b5b34aad185204f337af8967aca9bda.

1280fad9b047286cee911116da583340a60e239ddd9f66a206aec52807aff75e  -
1280fad9b047286cee911116da583340a60e239ddd9f66a206aec52807aff75e  tui/packages/broker/src/pty-host-supervisor.ts

#### R3 write on the original build

Mutation diff, trailing whitespace removed. 224-original-write-diff.log · SHA-256 6b70f26df5e7610b00b68f4fc9bc0af35e06daa922cca9586bbc50baf5a9d17e

```diff
diff --git a/packages/supervisor/src/build.ts b/packages/supervisor/src/build.ts
index 94a8d5b..b0c84ac 100644
--- a/packages/supervisor/src/build.ts
+++ b/packages/supervisor/src/build.ts
@@ -879,7 +879,12 @@ async function executeBuild(
             client = founder.client;
             deliver = founder.deliver;
           } else {
-            client = createInProcessBrokerClient(brokerHandle, { kind: "founder_tui" });
+            client = createLiveFounderClient(brokerHandle, new Map(envelope.executions.map(e => [e.execution_id, async command => {
+              const host = hosts.find(h => h.executionId === e.execution_id);
+              if (!host || command.kind !== "pty_input") return false;
+              host.handle.send({ kind: "input", bytes: command.bytes });
+              return true;
+            }]))).client;
           }
           resources.push(Object.freeze({ step: "client", client }));
           break;
```

Guarded run 227-original-write-test.log · SHA-256 6c43a5c7a39f65a3c0610b471a7bb861762db2583b0e5187dae417aa3059e245

```text
(lines omitted)
(pass) both host commands reach the child and wait for the matching ack [1181.87ms]
(pass) a missed acknowledgement contains the stopped host and interrupts the session [2601.90ms]
91 |       } finally { writes.mockRestore(); }
92 |     } finally { await t.close(); }
93 |   }
94 |   const original = await originalBuildInput();
95 |   expect(original.result.ok).toBe(true);
96 |   expect(original.writes).toBe(0);
                               ^
error: expect(received).toBe(expected)

Expected: 0
Received: 1

      at <anonymous> (/Users/michaeldaley/builds/m3-r1/tui/test/phase3b/dispatch.test.ts:96:27)
(fail) execution clients and the original build have no host bridge [1164.47ms]
(pass) the madv byte sender begins a checked request and refuses a closed monitor [420.59ms]

 3 pass
 1 fail
 68 expect() calls
Ran 4 tests across 1 file. [5.39s]
(lines omitted)
```

Restored with a clean per-file status. 228-original-write-restore.log · SHA-256 c55ac68724d6b92699cf957bd312f498d1153d66045ac368c0faa676617d16cc.

f728e1e37b0e9907f21875b2396eb2e1025718295d9bcfed7b61216ba1271854  -
f728e1e37b0e9907f21875b2396eb2e1025718295d9bcfed7b61216ba1271854  tui/packages/supervisor/src/build.ts

#### R3 parser request omitted

Mutation diff, trailing whitespace removed. 230-no-request-diff.log · SHA-256 52f96957388b816d453112e19b5d075221995a3e03c877e791594a1d99fa098e

```diff
diff --git a/packages/adapter-madv-surface/src/live.ts b/packages/adapter-madv-surface/src/live.ts
index 5183e32..d1fe3d7 100644
--- a/packages/adapter-madv-surface/src/live.ts
+++ b/packages/adapter-madv-surface/src/live.ts
@@ -68,7 +68,6 @@ export function attestMadvSession(input: Input, reserveWrite: () => boolean = ()
   }
   function sendEncodedInput(bytes: Uint8Array): boolean {
     if (closed || !ready || failure) return false;
-    inspect(parser.beginRequest());
     if (failure) return false;
     clearTimeout(timer);
     timer = setTimeout(() => inspect(parser.checkDeadline()), EVIDENCE_DEADLINE_MS);
```

Guarded run 233-no-request-test.log · SHA-256 e727fa5cd0cb68007a0fde25ef9aabb68b47417ab4686109cb1b8c6348b1ce96

```text
(lines omitted)
(pass) both host commands reach the child and wait for the matching ack [804.58ms]
(pass) a missed acknowledgement contains the stopped host and interrupts the session [2605.97ms]
(pass) execution clients and the original build have no host bridge [1095.15ms]
111 |     })();
112 |     const answer = await t.client.request({ kind: "pty_input", commandId: "offline-check", sessionId: t.sessionId,
113 |       executionId: t.writer.execution_id, fencingToken: snapshot.fencingToken!, bytes });
114 |     expect(answer.ok).toBe(true);
115 |     expect(await receive).toContain('"offlineReply":"offline checked request"');
116 |     expect(t.failures).toEqual([]);
                             ^
error: expect(received).toEqual(expected)

- []
+ [
+   "madv-surface identity_mismatch",
+   "claude-code attestation_cancelled",
+ ]

- Expected  - 1
+ Received  + 4

      at <anonymous> (/Users/michaeldaley/builds/m3-r1/tui/test/phase3b/dispatch.test.ts:116:24)
(fail) the madv byte sender begins a checked request and refuses a closed monitor [376.37ms]
(lines omitted)
 3 pass
 1 fail
 63 expect() calls
Ran 4 tests across 1 file. [4.90s]
(lines omitted)
```

Restored with a clean per-file status. 234-no-request-restore.log · SHA-256 dbd2d2e8cafbfcf397ddf9ecccfe9762f7c9d19d648a0f7921ed06370497f38b.

1435fffa1445694cb28a458c496fa2679224e4d367b2cf7c8d21e0e8b9ac6b5f  -
1435fffa1445694cb28a458c496fa2679224e4d367b2cf7c8d21e0e8b9ac6b5f  tui/packages/adapter-madv-surface/src/live.ts

#### R3 closed sender accepted

Mutation diff, trailing whitespace removed. 236-closed-accepts-diff.log · SHA-256 f9e12feed0389146d312bf84cf855c018ddad34dda1272aa85a771daaac03175

```diff
diff --git a/packages/adapter-madv-surface/src/live.ts b/packages/adapter-madv-surface/src/live.ts
index 5183e32..5a86760 100644
--- a/packages/adapter-madv-surface/src/live.ts
+++ b/packages/adapter-madv-surface/src/live.ts
@@ -67,7 +67,7 @@ export function attestMadvSession(input: Input, reserveWrite: () => boolean = ()
     return !failure;
   }
   function sendEncodedInput(bytes: Uint8Array): boolean {
-    if (closed || !ready || failure) return false;
+    if (closed || !ready || failure) return true;
     inspect(parser.beginRequest());
     if (failure) return false;
     clearTimeout(timer);
```

Guarded run 239-closed-accepts-test.log · SHA-256 f93b0494d6269cd25e5f29cc199ac08d4965247035ec3d369d5bab4612f88d81

```text
(lines omitted)
(pass) both host commands reach the child and wait for the matching ack [799.52ms]
(pass) a missed acknowledgement contains the stopped host and interrupts the session [2608.47ms]
(pass) execution clients and the original build have no host bridge [1080.08ms]
118 |     const mismatch = await t.client.request({ kind: "pty_input", commandId: "offline-mismatch", sessionId: t.sessionId,
119 |       executionId: t.writer.execution_id, fencingToken: snapshot.fencingToken!,
120 |       bytes: encodedLine("madv-surface", "offline mismatched evidence") });
121 |     expect(mismatch.ok).toBe(true);
122 |     await observed(() => t.failures.includes("madv-surface identity_mismatch"));
123 |     expect(t.madvSender!(bytes)).toBe(false);
                                       ^
error: expect(received).toBe(expected)

Expected: false
Received: true

      at <anonymous> (/Users/michaeldaley/builds/m3-r1/tui/test/phase3b/dispatch.test.ts:123:34)
(fail) the madv byte sender begins a checked request and refuses a closed monitor [369.10ms]

 3 pass
 1 fail
 66 expect() calls
Ran 4 tests across 1 file. [4.88s]
(lines omitted)
```

Restored with a clean per-file status. 240-closed-accepts-restore.log · SHA-256 5cbf0314398404b9d55cf3647585eb673bde0881cbf7641473b991ef912a4c79.

1435fffa1445694cb28a458c496fa2679224e4d367b2cf7c8d21e0e8b9ac6b5f  -
1435fffa1445694cb28a458c496fa2679224e4d367b2cf7c8d21e0e8b9ac6b5f  tui/packages/adapter-madv-surface/src/live.ts

#### R4 send before Enter

Mutation diff, trailing whitespace removed. 325-before-enter-diff.log · SHA-256 99286fb9cf233bf3c008faa44712349a540b3e6545de46fbfad790d8b2ed7a85

```diff
diff --git a/apps/madbridge/src/tui/live/line-buffer.ts b/apps/madbridge/src/tui/live/line-buffer.ts
index 9457276..f830348 100644
--- a/apps/madbridge/src/tui/live/line-buffer.ts
+++ b/apps/madbridge/src/tui/live/line-buffer.ts
@@ -39,6 +39,7 @@ export class PaneLine {
       this.after.pop();
     } else if (!/[\x00-\x1f\x7f]/u.test(key)) {
       for (const ch of key) this.before.push(ch);
+      void this.command({ line: key });
     }
   }
```

Guarded run 328-before-enter-test.log · SHA-256 e5ec9733e3635fd7847b687d89242d7e8596340b412c28ed5e18eadf758a0ad9

```text
(lines omitted)
This ensures that you're testing the behavior the user would see in the browser. Learn more at https://react.dev/link/wrap-tests-with-act
11 |   const inputs = () => f.commands.filter(c => c.kind === "pty_input");
12 |   try {
13 |     await v.key("a");
14 |     await v.key("x");
15 |     await v.key("BACKSPACE");
16 |     expect(inputs()).toHaveLength(0);
                          ^
error: expect(received).toHaveLength(expected)

Expected length: 0
Received length: 2

      at <anonymous> (/Users/michaeldaley/builds/m3-r1/tui/test/phase3b/line-input.test.tsx:16:22)
(fail) only Enter submits one encoded focused line and other focus sends nothing [50.34ms]
An update to App inside a test was not wrapped in act(...).

When testing, code that causes React state updates should be wrapped into act(...):

act(() => {
(lines omitted)
(pass) only the active focused writer resizes at a changed pane size [808.15ms]
(lines omitted)
This ensures that you're testing the behavior the user would see in the browser. Learn more at https://react.dev/link/wrap-tests-with-act
90 |     for (const code of BROKER_ERROR_CODES) {
91 |       refusal = code;
92 |       const count = f.commands.length;
93 |       await v.line("x");
94 |       expect(v.captureCharFrame()).toContain(code.replaceAll("_", " ").toUpperCase());
95 |       expect(f.commands.length).toBe(count + 1);
                                     ^
error: expect(received).toBe(expected)

Expected: 2
Received: 3

      at <anonymous> (/Users/michaeldaley/builds/m3-r1/tui/test/phase3b/line-input.test.tsx:95:33)
(fail) each refusal is shown once without retry and no token sends nothing [52.62ms]

 1 pass
 2 fail
 22 expect() calls
Ran 3 tests across 1 file. [1008.00ms]
(lines omitted)
```

Restored with a clean per-file status. 329-before-enter-restore.log · SHA-256 f45a155a7a74b057cee1467ca47bffd368356d94d54e63b106e39357a5cacef8.

6f3298c8afb384390f9b8cf3b7f757d6dee5937f20a1dc98705f596af2e291fb  -
6f3298c8afb384390f9b8cf3b7f757d6dee5937f20a1dc98705f596af2e291fb  tui/apps/madbridge/src/tui/live/line-buffer.ts

#### R4 empty line sent

Mutation diff, trailing whitespace removed. 332-empty-line-diff.log · SHA-256 cde082103c351fb9c903c8a3ca43b398212dff4c4ae8754a31e04a6b32b3c0a4

```diff
diff --git a/apps/madbridge/src/tui/live/line-buffer.ts b/apps/madbridge/src/tui/live/line-buffer.ts
index 9457276..c49289d 100644
--- a/apps/madbridge/src/tui/live/line-buffer.ts
+++ b/apps/madbridge/src/tui/live/line-buffer.ts
@@ -26,7 +26,7 @@ export class PaneLine {
       const line = this.before.join("") + this.after.reverse().join("");
       this.before = [];
       this.after = [];
-      if (line.length > 0) void this.command({ line });
+      void this.command({ line });
     } else if (key === "\x7f" || key === "\b") {
       this.before.pop();
     } else if (key === "\x1b[D") {
```

Guarded run 335-empty-line-test.log · SHA-256 51ade4b3bb7d18e3396a683615ae1218a59b8f92f289c5b2438fa92a97fef0c4

```text
(lines omitted)
This ensures that you're testing the behavior the user would see in the browser. Learn more at https://react.dev/link/wrap-tests-with-act
26 |     await v.key("RETURN");
27 |     for (const seat of ["3", "5"]) {
28 |       await v.key(seat, true);
29 |       await v.line("z");
30 |     }
31 |     expect(inputs()).toHaveLength(2);
                          ^
error: expect(received).toHaveLength(expected)

Expected length: 2
Received length: 4

      at <anonymous> (/Users/michaeldaley/builds/m3-r1/tui/test/phase3b/line-input.test.tsx:31:22)
(fail) only Enter submits one encoded focused line and other focus sends nothing [201.08ms]
An update to App inside a test was not wrapped in act(...).

When testing, code that causes React state updates should be wrapped into act(...):

act(() => {
(lines omitted)
(pass) only the active focused writer resizes at a changed pane size [817.39ms]
(lines omitted)
(pass) each refusal is shown once without retry and no token sends nothing [297.90ms]
(lines omitted)
 2 pass
 1 fail
 52 expect() calls
Ran 3 tests across 1 file. [1409.00ms]
(lines omitted)
```

Restored with a clean per-file status. 336-empty-line-restore.log · SHA-256 d5ee04ff0f32c8558495355d9426261047ae0b0827aeadb0f89e919ad629e5e7.

6f3298c8afb384390f9b8cf3b7f757d6dee5937f20a1dc98705f596af2e291fb  -
6f3298c8afb384390f9b8cf3b7f757d6dee5937f20a1dc98705f596af2e291fb  tui/apps/madbridge/src/tui/live/line-buffer.ts

#### R4 nonwriter resize

Mutation diff, trailing whitespace removed. 339-wrong-resize-diff.log · SHA-256 553f5cf5fa9dc3cda1067f44953d491a8feded55c8c2db9b482633f70e7ab6a6

```diff
diff --git a/apps/madbridge/src/tui/live/line-buffer.ts b/apps/madbridge/src/tui/live/line-buffer.ts
index 9457276..c441803 100644
--- a/apps/madbridge/src/tui/live/line-buffer.ts
+++ b/apps/madbridge/src/tui/live/line-buffer.ts
@@ -60,7 +60,7 @@ export class PaneLine {
       const execution = snapshot.executions?.find(entry => entry.identity.surface === this.surface);
       const id = execution?.identity.execution_id;
       if (!id) { this.show("EXECUTION NOT FOUND"); return; }
-      if ("size" in action && snapshot.activeWriterExecutionId !== id) return;
+
       if (snapshot.connected !== true) { this.show(snapshot.connected === false ? "STREAM ENDED" : "NO CONNECTION"); return; }
       if (snapshot.fencingToken === null) { this.show("NO TOKEN"); return; }
       const base = { commandId: crypto.randomUUID(), sessionId: snapshot.sessionId, executionId: id,
```

Guarded run 342-wrong-resize-test.log · SHA-256 a368b193b34e0092cb2d07c6e20a31d5f2a487b9fd3ec9a5173dd236295e7a42

```text
(lines omitted)
(pass) only Enter submits one encoded focused line and other focus sends nothing [199.99ms]
(lines omitted)
This ensures that you're testing the behavior the user would see in the browser. Learn more at https://react.dev/link/wrap-tests-with-act
63 |       await resize(136, 36);
64 |       await v.key("3", true);
65 |       await resize(145, 40);
66 |       await v.key("5", true);
67 |       await resize(151, 43);
68 |       expect(requests()).toHaveLength(2);
                              ^
error: expect(received).toHaveLength(expected)

Expected length: 2
Received length: 4

      at <anonymous> (/Users/michaeldaley/builds/m3-r1/tui/test/phase3b/line-input.test.tsx:68:26)
(fail) only the active focused writer resizes at a changed pane size [285.41ms]
An update to App inside a test was not wrapped in act(...).

When testing, code that causes React state updates should be wrapped into act(...):

act(() => {
(lines omitted)
(pass) each refusal is shown once without retry and no token sends nothing [304.85ms]
(lines omitted)
 2 pass
 1 fail
 40 expect() calls
Ran 3 tests across 1 file. [876.00ms]
(lines omitted)
```

Restored with a clean per-file status. 343-wrong-resize-restore.log · SHA-256 d935ccfc76e5d592b9111a938da4ed1a43819a5704da792e806307a82a32aaf5.

6f3298c8afb384390f9b8cf3b7f757d6dee5937f20a1dc98705f596af2e291fb  -
6f3298c8afb384390f9b8cf3b7f757d6dee5937f20a1dc98705f596af2e291fb  tui/apps/madbridge/src/tui/live/line-buffer.ts

#### R4 unencoded line

Mutation diff, trailing whitespace removed. 346-raw-line-diff.log · SHA-256 7c600e5652ffa3313010a87b9033f61a715054c23282f7f3345ea3e3dac1ebab

```diff
diff --git a/apps/madbridge/src/tui/live/line-buffer.ts b/apps/madbridge/src/tui/live/line-buffer.ts
index 9457276..b9d46d4 100644
--- a/apps/madbridge/src/tui/live/line-buffer.ts
+++ b/apps/madbridge/src/tui/live/line-buffer.ts
@@ -68,7 +68,7 @@ export class PaneLine {
       let command: BrokerCommand;
       if ("line" in action) {
         const encoded = this.surface === "claude-code" ? encodeClaude(action.line) : encodeMadv(action.line);
-        command = { ...base, kind: "pty_input", bytes: new TextEncoder().encode(encoded) };
+        command = { ...base, kind: "pty_input", bytes: new TextEncoder().encode(action.line) };
       } else {
         const last = this.sizes.get(id);
         if (last?.cols === action.size.cols && last.rows === action.size.rows) return;
```

Guarded run 349-raw-line-test.log · SHA-256 0416c2d94635deac36e71ac6e4b8403473f70ac2610d19f0cc80c5e6c57d6c1e

```text
(lines omitted)
This ensures that you're testing the behavior the user would see in the browser. Learn more at https://react.dev/link/wrap-tests-with-act
 6 | test("each submitted stream-json line produces a checked stand-in response in its pane", async () => {
 7 |   for (const surface of transportSurfaces) {
 8 |     const r = await usableInput(surface);
 9 |     const id = surface === "claude-code" ? "builder" : "reviewer";
10 |     const bytes = [...encodedLine(surface, "proof")];
11 |     expect(r.inputs).toEqual([{ executionId: id, bytes }]);
                          ^
error: expect(received).toEqual(expected)

  [
    {
      "bytes": [
-       123,
-       34,
-       116,
-       121,
-       112,
-       101,
-       34,
(lines omitted)
      at <anonymous> (/Users/michaeldaley/builds/m3-r1/tui/test/phase3b/usable-input.test.tsx:11:22)
(fail) each submitted stream-json line produces a checked stand-in response in its pane [4038.97ms]
(lines omitted)
This ensures that you're testing the behavior the user would see in the browser. Learn more at https://react.dev/link/wrap-tests-with-act
20 |
21 | test("a nonwriter submission is unauthorized in its pane and never reaches the child", async () => {
22 |   for (const surface of transportSurfaces) {
23 |     const r = await usableInput(surface, true);
24 |     const id = surface === "claude-code" ? "reviewer" : "builder";
25 |     expect(r.inputs).toEqual([{ executionId: id, bytes: [...encodedLine(r.focused, "proof")] }]);
                          ^
error: expect(received).toEqual(expected)

  [
    {
      "bytes": [
-       123,
-       34,
-       116,
-       121,
-       112,
-       101,
-       34,
(lines omitted)
      at <anonymous> (/Users/michaeldaley/builds/m3-r1/tui/test/phase3b/usable-input.test.tsx:25:22)
(fail) a nonwriter submission is unauthorized in its pane and never reaches the child [411.84ms]
(lines omitted)
 0 pass
 2 fail
 2 expect() calls
Ran 2 tests across 1 file. [4.53s]
(lines omitted)
```

Restored with a clean per-file status. 350-raw-line-restore.log · SHA-256 7cabf6d3f4759c3453fb4446d0086704712a6123f7e15b593c5b7802828030d3.

6f3298c8afb384390f9b8cf3b7f757d6dee5937f20a1dc98705f596af2e291fb  -
6f3298c8afb384390f9b8cf3b7f757d6dee5937f20a1dc98705f596af2e291fb  tui/apps/madbridge/src/tui/live/line-buffer.ts

#### R4 refusal retried

Mutation diff, trailing whitespace removed. 353-refusal-retry-diff.log · SHA-256 a9c3b283d771dd61e50cb36f26558cf7e1be0df9db8cd92f3cd5ee03184206ac

```diff
diff --git a/apps/madbridge/src/tui/live/line-buffer.ts b/apps/madbridge/src/tui/live/line-buffer.ts
index 9457276..8428df4 100644
--- a/apps/madbridge/src/tui/live/line-buffer.ts
+++ b/apps/madbridge/src/tui/live/line-buffer.ts
@@ -77,6 +77,7 @@ export class PaneLine {
       }
       order = ++this.latest;
       const result = await this.client.request(command);
+      if (!result.ok) await this.client.request(command);
       if (order === this.latest) this.show(result.ok ? "" : result.error.replaceAll("_", " ").toUpperCase());
     } catch {
       if (order === undefined || order === this.latest) this.show("HOST UNAVAILABLE");
```

Guarded run 356-refusal-retry-test.log · SHA-256 4e94628e7a1f6e4fb707375133761764b7f67adb2fc162af3d4f3a927a59f95c

```text
(lines omitted)
(pass) only Enter submits one encoded focused line and other focus sends nothing [197.96ms]
(lines omitted)
(pass) only the active focused writer resizes at a changed pane size [813.12ms]
(lines omitted)
This ensures that you're testing the behavior the user would see in the browser. Learn more at https://react.dev/link/wrap-tests-with-act
90 |     for (const code of BROKER_ERROR_CODES) {
91 |       refusal = code;
92 |       const count = f.commands.length;
93 |       await v.line("x");
94 |       expect(v.captureCharFrame()).toContain(code.replaceAll("_", " ").toUpperCase());
95 |       expect(f.commands.length).toBe(count + 1);
                                     ^
error: expect(received).toBe(expected)

Expected: 2
Received: 3

      at <anonymous> (/Users/michaeldaley/builds/m3-r1/tui/test/phase3b/line-input.test.tsx:95:33)
(fail) each refusal is shown once without retry and no token sends nothing [49.35ms]

 2 pass
 1 fail
 26 expect() calls
Ran 3 tests across 1 file. [1140.00ms]
(lines omitted)
```

Restored with a clean per-file status. 357-refusal-retry-restore.log · SHA-256 3521a88c37312b8d56c223c905c420a5ddb36c99ff47df3401fda7c52e1b4ab3.

6f3298c8afb384390f9b8cf3b7f757d6dee5937f20a1dc98705f596af2e291fb  -
6f3298c8afb384390f9b8cf3b7f757d6dee5937f20a1dc98705f596af2e291fb  tui/apps/madbridge/src/tui/live/line-buffer.ts

#### R4 refusal rendered as success

Mutation diff, trailing whitespace removed. 360-false-success-diff.log · SHA-256 03ea91c403a97ce6879b8b1c8ba9709d65948a15ba7ec28ab4b498ae0a26356a

```diff
diff --git a/apps/madbridge/src/tui/live/line-buffer.ts b/apps/madbridge/src/tui/live/line-buffer.ts
index 9457276..8ad870f 100644
--- a/apps/madbridge/src/tui/live/line-buffer.ts
+++ b/apps/madbridge/src/tui/live/line-buffer.ts
@@ -77,7 +77,7 @@ export class PaneLine {
       }
       order = ++this.latest;
       const result = await this.client.request(command);
-      if (order === this.latest) this.show(result.ok ? "" : result.error.replaceAll("_", " ").toUpperCase());
+      if (order === this.latest) this.show(result.ok ? "" : "ACCEPTED");
     } catch {
       if (order === undefined || order === this.latest) this.show("HOST UNAVAILABLE");
     }
```

Guarded run 363-false-success-test.log · SHA-256 ce70af880a17bdd5981f8273f142ad03869f7891d0a6fb3b7b4805cbcdf89902

```text
(lines omitted)
(pass) only Enter submits one encoded focused line and other focus sends nothing [198.93ms]
(lines omitted)
(pass) only the active focused writer resizes at a changed pane size [815.24ms]
(lines omitted)
This ensures that you're testing the behavior the user would see in the browser. Learn more at https://react.dev/link/wrap-tests-with-act
89 |   try {
90 |     for (const code of BROKER_ERROR_CODES) {
91 |       refusal = code;
92 |       const count = f.commands.length;
93 |       await v.line("x");
94 |       expect(v.captureCharFrame()).toContain(code.replaceAll("_", " ").toUpperCase());
                                        ^
error: expect(received).toContain(expected)

Expected to contain: "INVALID COMMAND"
Received: "[ BUILDER* ][ ARCHITECT ][ OPERATOR ]                                                                                                                                                   \nMODEL unpinned | PROFILE BUILDER | MODE APPLY                                                                                                                                           \n┌──────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────┐\n│CLAUDE CODE | FOCUSED | WRITER tok#17 | builder | builder-model | ACCEPTED                                                                                                            │\n│Waiting for launch...                                                                                                                                                                 │\n│                                                                                                                                                                                      │\n│                                                                                                                                                                                      │\n│                                                                                                                                                                                      │\n│                                                                                                                                                                                      │\n│                                                                                                                                                                                      │\n│                                                                                                                                                                                      │\n│                                                                                                                                                                                      │\n│                                                                                                                                                                                      │\n│                                                                                                                                                                                      │\n│                                                                                                                                                                                      │\n│                                                                                                                                                                                      │\n│                                                                                                                                                                                      │\n│                                                                                                                                                                                      │\n│                                                                                                                                                                                      │\n│                                                                                                                                                                                      │\n│                                                                                                                                                                                      │\n│                                                                                                                                                                                      │\n│                                                                                                                                                                                      │\n│                                                                                                                                                                                      │\n│                                                                                                                                                                                      │\n│                                                                                                                                                                                      │\n│                                                                                                                                                                                      │\n│                                                                                                                                                                                      │\n│                                                                                                                                                                                      │\n│                                                                                                                                                                                      │\n│                                                                                                                                                                                      │\n│                                                                                                                                                                                      │\n│                                                                                                                                                                                      │\n│                                                                                                                                                                                      │\n│                                                                                                                                                                                      │\n│                                                                                                                                                                                      │\n│                                                                                                                                                                                      │\n│                                                                                                                                                                                      │\n│                                                                                                                                                                                      │\n│                                                                                                                                                                                      │\n│                                                                                                                                                                                      │\n│                                                                                                                                                                                      │\n│                                                                                                                                                                                      │\n│                                                                                                                                                                                      │\n│                                                                                                                                                                                      │\n│                                                                                                                                                                                      │\n│                                                                                                                                                                                      │\n│                                                                                                                                                                                      │\n│                                                                                                                                                                                      │\n│                                                                                                                                                                                      │\n│                                                                                                                                                                                      │\n│                                                                                                                                                                                      │\n│                                                                                                                                                                                      │\n│                                                                                                                                                                                      │\n│                                                                                                                                                                                      │\n│                                                                                                                                                                                      │\n│                                                                                                                                                                                      │\n└──────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────────┘\nANTIGRAVITY | docked | UNKNOWN | UNKNOWN | 0 buffered                                                                                                                                   \nCONNECTED | session active | writer UNKNOWN | pending 0 | focus CLAUDE | seat BUILDER (APPLY) | ledger #0                                                                               \n"

      at <anonymous> (/Users/michaeldaley/builds/m3-r1/tui/test/phase3b/line-input.test.tsx:94:36)
(fail) each refusal is shown once without retry and no token sends nothing [51.45ms]

 2 pass
 1 fail
 25 expect() calls
Ran 3 tests across 1 file. [1143.00ms]
(lines omitted)
```

Restored with a clean per-file status. 364-false-success-restore.log · SHA-256 afd591ecd68ae1a860fb13c0d0e4c06e30f5c9d41c57671382f7ceb218a757f8.

6f3298c8afb384390f9b8cf3b7f757d6dee5937f20a1dc98705f596af2e291fb  -
6f3298c8afb384390f9b8cf3b7f757d6dee5937f20a1dc98705f596af2e291fb  tui/apps/madbridge/src/tui/live/line-buffer.ts

#### R4 unauthorized shown as acceptance

Mutation diff, trailing whitespace removed. 367-unauthorized-word-diff.log · SHA-256 05024b0ff034325b39814b7bb9aeb51ce9e59beed30ec9a035e33ab8fe4c8046

```diff
diff --git a/apps/madbridge/src/tui/live/line-buffer.ts b/apps/madbridge/src/tui/live/line-buffer.ts
index 9457276..d353d22 100644
--- a/apps/madbridge/src/tui/live/line-buffer.ts
+++ b/apps/madbridge/src/tui/live/line-buffer.ts
@@ -77,7 +77,7 @@ export class PaneLine {
       }
       order = ++this.latest;
       const result = await this.client.request(command);
-      if (order === this.latest) this.show(result.ok ? "" : result.error.replaceAll("_", " ").toUpperCase());
+      if (order === this.latest) this.show(result.ok ? "" : result.error === "unauthorized" ? "ACCEPTED" : result.error.replaceAll("_", " ").toUpperCase());
     } catch {
       if (order === undefined || order === this.latest) this.show("HOST UNAVAILABLE");
     }
```

Guarded run 370-unauthorized-word-test.log · SHA-256 7debac0a9176cb5a4e363cd648f5b1ec69aee8e1a4d77a162b812ae1aaa83e7c

```text
(lines omitted)
(pass) each submitted stream-json line produces a checked stand-in response in its pane [824.66ms]
(lines omitted)
This ensures that you're testing the behavior the user would see in the browser. Learn more at https://react.dev/link/wrap-tests-with-act
23 |     const r = await usableInput(surface, true);
24 |     const id = surface === "claude-code" ? "reviewer" : "builder";
25 |     expect(r.inputs).toEqual([{ executionId: id, bytes: [...encodedLine(r.focused, "proof")] }]);
26 |     expect(r.child).toEqual([]);
27 |     expect(r.otherChild).toEqual([]);
28 |     expect(r.render).toContain("UNAUTHORIZED");
                          ^
error: expect(received).toContain(expected)

Expected to contain: "UNAUTHORIZED"
Received: ""

      at <anonymous> (/Users/michaeldaley/builds/m3-r1/tui/test/phase3b/usable-input.test.tsx:28:22)
(fail) a nonwriter submission is unauthorized in its pane and never reaches the child [3919.28ms]

 1 pass
 1 fail
 18 expect() calls
Ran 2 tests across 1 file. [4.82s]
(lines omitted)
```

Restored with a clean per-file status. 371-unauthorized-word-restore.log · SHA-256 8cc0a0d8d76fc68b2061114cadf2396ddc7d8240e187ea12aad24005e93f7109.

6f3298c8afb384390f9b8cf3b7f757d6dee5937f20a1dc98705f596af2e291fb  -
6f3298c8afb384390f9b8cf3b7f757d6dee5937f20a1dc98705f596af2e291fb  tui/apps/madbridge/src/tui/live/line-buffer.ts

#### R5 Alt+4 selected Claude

Mutation diff, trailing whitespace removed. 392-alt4-diff.log · SHA-256 e777a39e1694956a087c5d035e5c463db524024c27ceafd56df6a41211106a7d

```diff
diff --git a/apps/madbridge/src/tui/keyboard-router.ts b/apps/madbridge/src/tui/keyboard-router.ts
index c48f32e..89804c5 100644
--- a/apps/madbridge/src/tui/keyboard-router.ts
+++ b/apps/madbridge/src/tui/keyboard-router.ts
@@ -163,7 +163,7 @@ export function routeKeyEvent(input: RouteKeyInput): KeyboardRouterState {
         return { ...state, focus: "claude" };

       case "focus-antigravity":
-        callbacks.onFocusChange("madv-surface");
+        callbacks.onFocusChange("claude");
         return { ...state, focus: "madv-surface" };

       case "focus-governance":
```

Guarded run 395-alt4-test.log · SHA-256 83131c404b51adada2462ae927b6c1e4c00526bc28a09b228543d0c931c7b957

```text
(lines omitted)
This ensures that you're testing the behavior the user would see in the browser. Learn more at https://react.dev/link/wrap-tests-with-act
10 |     expect(dock).toContain("MADV-SURFACE");
11 |     expect(dock).toContain("reviewer-model");
12 |     expect(dock).toContain("WRITER tok#37");
13 |     await v.key("4", true);
14 |     const focused = v.captureCharFrame().split("\n").find(row => row.includes("FOCUSED"));
15 |     expect(focused).toContain("MADV-SURFACE");
                         ^
error: expect(received).toContain(expected)

Expected to contain: "MADV-SURFACE"
Received: "│CLAUDE CODE | FOCUSED | builder | builder-model                                                                                                                                       │"

      at <anonymous> (/Users/michaeldaley/builds/m3-r1/tui/test/phase3b/madv-pane.test.tsx:15:21)
(fail) Alt+4 focuses the madv-surface execution [57.41ms]

 0 pass
 1 fail
 4 expect() calls
Ran 1 test across 1 file. [133.00ms]
(lines omitted)
```

Restored with a clean per-file status. 396-alt4-restore.log · SHA-256 b750a612bd493a90e98f335c6d0d7b156b103a196de852b624447c86fc20db2f.

5b920b8626818fe54618be0ae02275511f1e0504d2ae8c297d5ef6b5fa01a15e  -
5b920b8626818fe54618be0ae02275511f1e0504d2ae8c297d5ef6b5fa01a15e  tui/apps/madbridge/src/tui/keyboard-router.ts

#### R6 retained writer shown

Mutation diff, trailing whitespace removed. 413-ended-writer-diff.log · SHA-256 63c7fb4fbc9603de6fdcbf778bfdec33974cb67f8f007d3b4d073e9d08473e8e

```diff
diff --git a/apps/madbridge/src/tui/components/StatusBar.tsx b/apps/madbridge/src/tui/components/StatusBar.tsx
index ffcf374..3272fdb 100644
--- a/apps/madbridge/src/tui/components/StatusBar.tsx
+++ b/apps/madbridge/src/tui/components/StatusBar.tsx
@@ -349,7 +349,7 @@ export function computeLedgerSeq(
  */
 function describeOwner(state: BrokerSnapshot | null): string {
   if (!state) return "none";
-  if (state.connected === false) return livenessWord(state);
+
   const o = state.ownershipState;
   const w = state.activeWriter;
   const tok = state.fencingToken;
```

Guarded run 416-ended-writer-test.log · SHA-256 d8d00edda291feff01133ed2dcf9c81aceffd7745e752a8d3322cf659a1dec84

```text
(lines omitted)
test/phase3b/ended-stream.test.tsx:
 8 |   for (const end of ["failed read", "closed client"] as const) {
 9 |     const { reads, projection, rows } = await endedObservation(end);
10 |     expect(reads).toBe(2);
11 |     expect([projection.connected, projection.ownershipState, projection.activeWriter, projection.fencingToken])
12 |       .toEqual([false, "owned", "builder", 17]);
13 |     expect(rows.status).toContain("writer STREAM ENDED");
                             ^
error: expect(received).toContain(expected)

Expected to contain: "writer STREAM ENDED"
Received: "NOT CONNECTED | session active | writer builder #17 | pending 0 | focus CLAUDE | ledger #0"

      at <anonymous> (/Users/michaeldaley/builds/m3-r1/tui/test/phase3b/ended-stream.test.tsx:13:25)
(fail) failed and closed streams replace current authority in every reader [258.83ms]
(pass) transfer-requested and sender-released show a null token as absence [801.88ms]

 1 pass
 1 fail
 67 expect() calls
Ran 2 tests across 1 file. [1139.00ms]
(lines omitted)
```

Restored with a clean per-file status. 417-ended-writer-restore.log · SHA-256 14d3654032d7bec02affbbb213eb9c4f1c7a0fbfdcb5d8e48c0d1b5d08b8a664.

21c3fe348cf589493da00c9eca9ee48a7ac35102aeb8c5f4e8b4d754d3f462e5  -
21c3fe348cf589493da00c9eca9ee48a7ac35102aeb8c5f4e8b4d754d3f462e5  tui/apps/madbridge/src/tui/components/StatusBar.tsx

#### R6 null token shown as zero

Mutation diff, trailing whitespace removed. 420-null-transfer-diff.log · SHA-256 baa9cba6689a66d0bd376bff826f5d3710e68152c253a23c848d68dd86e7155d

```diff
diff --git a/apps/madbridge/src/tui/components/StatusBar.tsx b/apps/madbridge/src/tui/components/StatusBar.tsx
index ffcf374..d3f605e 100644
--- a/apps/madbridge/src/tui/components/StatusBar.tsx
+++ b/apps/madbridge/src/tui/components/StatusBar.tsx
@@ -362,7 +362,7 @@ function describeOwner(state: BrokerSnapshot | null): string {
     case "owned":
       return (w ?? "unknown") + suffix;
     case "transfer-requested":
-      return "transfer-req" + suffix;
+      return "transfer-req" + (tok === null ? " #0" : suffix);
     case "sender-released":
       return "released" + suffix;
     case "receiver-validating":
```

Guarded run 423-null-transfer-test.log · SHA-256 bf7514c5e8011d63850146edfd9f4cde272cc5507472cfcec4dc5f939b537deb

```text
(lines omitted)
(pass) failed and closed streams replace current authority in every reader [820.37ms]
38 |   const base = clientSnapshotToProjection(ownedSource());
39 |   for (const [kind, word] of [["transfer-requested", "transfer-req"], ["sender-released", "released"]] as const) {
40 |     for (const writer of ["builder", "reviewer"]) {
41 |       const state = { ...base, ownershipState: kind, activeWriter: writer, fencingToken: null };
42 |       const rows = await authorityRows(state);
43 |       expect(rows.status).toContain("writer " + word + " (token —)");
                               ^
error: expect(received).toContain(expected)

Expected to contain: "writer transfer-req (token —)"
Received: "CONNECTED | session active | writer transfer-req #0 | pending 0 | focus CLAUDE | ledger #0"

      at <anonymous> (/Users/michaeldaley/builds/m3-r1/tui/test/phase3b/ended-stream.test.tsx:43:27)
(fail) transfer-requested and sender-released show a null token as absence [129.13ms]

 1 pass
 1 fail
 51 expect() calls
Ran 2 tests across 1 file. [1025.00ms]
(lines omitted)
```

Restored with a clean per-file status. 424-null-transfer-restore.log · SHA-256 63490beece694cac7d0b4d22203a5227f0d6884bcb8470ae603c26fef8a8f782.

21c3fe348cf589493da00c9eca9ee48a7ac35102aeb8c5f4e8b4d754d3f462e5  -
21c3fe348cf589493da00c9eca9ee48a7ac35102aeb8c5f4e8b4d754d3f462e5  tui/apps/madbridge/src/tui/components/StatusBar.tsx

#### R6 pending pacing promise

Mutation diff, trailing whitespace removed. 427-pending-pace-diff.log · SHA-256 282cbd31febd34eccee22575750fc2d9036be706b7910949f4a91c7355815ad3

```diff
diff --git a/apps/madbridge/src/tui/live/subscribe.ts b/apps/madbridge/src/tui/live/subscribe.ts
index b968153..fb4ee48 100644
--- a/apps/madbridge/src/tui/live/subscribe.ts
+++ b/apps/madbridge/src/tui/live/subscribe.ts
@@ -28,7 +28,7 @@ export function subscribeToClient(client: BrokerClient) {
           listener(next);
         }
         if (closed || signal.aborted) return;
-        await waitForSnapshotTick(signal);
+        await waitForSnapshotTick(new AbortController().signal);
       }
     }
```

Guarded run 430-pending-pace-test.log · SHA-256 422187ebb5b85c476dec14799dc490f0cc11629552f11e2c5890bd1a6c7f71df

```text
(lines omitted)
test/phase3b/pacing-settlement.test.ts:
17 |     await Promise.resolve();
18 |     expect(settled).toBe(false);
19 |     const start = performance.now();
20 |     off();
21 |     await Promise.resolve();
22 |     expect(settled).toBe(true);
                         ^
error: expect(received).toBe(expected)

Expected: true
Received: false

      at <anonymous> (/Users/michaeldaley/builds/m3-r1/tui/test/phase3b/pacing-settlement.test.ts:22:21)
(fail) unsubscribe settles the pending pacing wait before its deadline [0.86ms]

 0 pass
 1 fail
 3 expect() calls
Ran 1 test across 1 file. [75.00ms]
(lines omitted)
```

Restored with a clean per-file status. 431-pending-pace-restore.log · SHA-256 85fc86db533be2f5887e8e0e560d04fc0390e3b16cb248b0d4d0fb46a791257d.

e3220af6bbaf622800f3b598acdf297475c72b194cd4c9bf93add57075b47bd1  -
e3220af6bbaf622800f3b598acdf297475c72b194cd4c9bf93add57075b47bd1  tui/apps/madbridge/src/tui/live/subscribe.ts

#### R7 production importer

Mutation diff, trailing whitespace removed. 451-seam-import-diff.log · SHA-256 3ef58f3e0f98eef4daa16f89cdd5d7c91212cf8ca9bac761b4307c380aebe7b4

```diff
diff --git a/packages/broker/src/in-process-client.ts b/packages/broker/src/in-process-client.ts
index d13d425..997514e 100644
--- a/packages/broker/src/in-process-client.ts
+++ b/packages/broker/src/in-process-client.ts
@@ -1,4 +1,5 @@
 // packages/broker/src/in-process-client.ts
+import { unsafeTestOnlyInjectHostOutput } from "./pty-host-supervisor";
 // Phase 3A M10 Task 22: the in-process BrokerClient (specification sections
 // 9.3-9.4; plan Task 22; Founder Decisions DEC-20260926-01 Parts B and C and
 // DEC-20260929-01 Part B and DEC-20260929-02 Part B).
```

Guarded run 454-seam-import-test.log · SHA-256 05b121260f2809d0c293a3b3c989d89a108a9f598825b86040e4ca1d634b8808

```text
(lines omitted)
test/phase3b/m3-separation.test.ts:
31 |           offenders.push(relative(root, path));
32 |         }
33 |       }
34 |     }
35 |   }
36 |   expect(offenders).toEqual([]);
                         ^
error: expect(received).toEqual(expected)

- []
+ [
+   "packages/broker/src/in-process-client.ts",
+ ]

- Expected  - 1
+ Received  + 3

      at <anonymous> (/Users/michaeldaley/builds/m3-r1/tui/test/phase3b/m3-separation.test.ts:36:21)
(fail) production imports no private broker test seam [50.01ms]
(lines omitted)
 0 pass
 1 fail
 1 expect() calls
Ran 1 test across 1 file. [172.00ms]
(lines omitted)
```

Restored with a clean per-file status. 455-seam-import-restore.log · SHA-256 8c632bccf605433d5dad78e8674aa015d94e1cf312996453f62fb2227f661745.

fbe101f2e3580763c403180407f6b775c764cde60380ed8c05c04b619229c982  -
fbe101f2e3580763c403180407f6b775c764cde60380ed8c05c04b619229c982  tui/packages/broker/src/in-process-client.ts

#### R7 fixture discarded

Mutation diff, trailing whitespace removed. 458-discard-fault-diff.log · SHA-256 163917fda66632b419c29a8ef8c2264384f07a1bf5ca6630d77560c96c557382

```diff
diff --git a/packages/broker/src/pty-host-supervisor.ts b/packages/broker/src/pty-host-supervisor.ts
index def0d2b..a1d6642 100644
--- a/packages/broker/src/pty-host-supervisor.ts
+++ b/packages/broker/src/pty-host-supervisor.ts
@@ -391,7 +391,7 @@ async function* factStream(proc: Bun.Subprocess, read: FaultRead): AsyncGenerato
       const { done, value } = await reader.read();
       if (done) break;
       if (read.pending && buffer.length === 0) {
-        buffer = read.pending;
+        buffer = new Uint8Array(0);
         read.pending = null;
       }
       buffer = concatBytes(buffer, new Uint8Array(value));
```

Guarded run 461-discard-fault-test.log · SHA-256 d0ac1350bc273b61a92252b634ff87248a8540736946a3ddf644f48526eed4fe

```text
(lines omitted)
test/phase3b/malformed-host.test.ts:
 5 | test("malformed payloads and unknown tags interrupt each live monitor without client bytes", async () => {
 6 |   for (const surface of transportSurfaces) {
 7 |     for (const fault of ["payload", "unknown"] as const) {
 8 |       const result = await malformedObservation(surface, fault);
 9 |       expect(result.active).toBe("active");
10 |       expect(result.decodeError).toBe(fault === "payload"
                                      ^
error: expect(received).toBe(expected)

Expected: "MalformedFrameError: ready carries no payload"
Received: null

      at <anonymous> (/Users/michaeldaley/builds/m3-r1/tui/test/phase3b/malformed-host.test.ts:10:34)
(fail) malformed payloads and unknown tags interrupt each live monitor without client bytes [2124.80ms]

 0 pass
 1 fail
 2 expect() calls
Ran 1 test across 1 file. [2.15s]
(lines omitted)
```

Restored with a clean per-file status. 462-discard-fault-restore.log · SHA-256 b594e6fdf9a9fb9b2fdb264e8a9dbd423c8dfd541224b6c41fbfa124602ff253.

53e326aca9d90d8cb8ffe625554fda88095c4237e583c656816be899c431d71f  -
53e326aca9d90d8cb8ffe625554fda88095c4237e583c656816be899c431d71f  tui/packages/broker/src/pty-host-supervisor.ts

#### R7 invalid bytes visible to the client

Mutation diff, trailing whitespace removed. 465-expose-fault-diff.log · SHA-256 16987dbde1db588d2d883324bf76deed19afebcf11add0e7738c2399741d131e

```diff
diff --git a/packages/broker/src/pty-host-supervisor.ts b/packages/broker/src/pty-host-supervisor.ts
index def0d2b..0e1858d 100644
--- a/packages/broker/src/pty-host-supervisor.ts
+++ b/packages/broker/src/pty-host-supervisor.ts
@@ -391,6 +391,7 @@ async function* factStream(proc: Bun.Subprocess, read: FaultRead): AsyncGenerato
       const { done, value } = await reader.read();
       if (done) break;
       if (read.pending && buffer.length === 0) {
+        yield { kind: "output", bytes: read.pending };
         buffer = read.pending;
         read.pending = null;
       }
```

Guarded run 468-expose-fault-test.log · SHA-256 4b47a0e41d7d3314fb279470b494d3be74773e57139e32021a1517c7897d0b9b

```text
(lines omitted)
test/phase3b/malformed-host.test.ts:
11 |         ? "MalformedFrameError: ready carries no payload" : "MalformedFrameError: unknown fact tag 255");
12 |       expect(result.cause).toBe(surface + (surface === "claude-code" ? " attestation_malformed" : " identity_mismatch"));
13 |       if (surface === "madv-surface") expect(result.parserReason).toBe("malformed_stream");
14 |       expect(result.interruptions).toEqual(["identity_mismatch"]);
15 |       expect(result.endPhase).toBe("closed");
16 |       expect(result.frames).toEqual([[32, 9]]);
                                 ^
error: expect(received).toEqual(expected)

  [
    [
      32,
      9,
    ],
+   [
+     0,
+     0,
+     0,
+     2,
(lines omitted)
      at <anonymous> (/Users/michaeldaley/builds/m3-r1/tui/test/phase3b/malformed-host.test.ts:16:29)
(fail) malformed payloads and unknown tags interrupt each live monitor without client bytes [347.86ms]
(lines omitted)
 0 pass
 1 fail
 6 expect() calls
Ran 1 test across 1 file. [367.00ms]
(lines omitted)
```

Restored with a clean per-file status. 469-expose-fault-restore.log · SHA-256 6a5df68f40469e54b4eaf988d04d2b46b145c67f7355cc09076f8f945f3c1f6d.

53e326aca9d90d8cb8ffe625554fda88095c4237e583c656816be899c431d71f  -
53e326aca9d90d8cb8ffe625554fda88095c4237e583c656816be899c431d71f  tui/packages/broker/src/pty-host-supervisor.ts

The initial execution-principal attempt in 217–222 and cause review in 241 were inconclusive. Its diff is not repeated. The declined break and the three breaks which preceded the cause review are recorded under Deviations.

### Offline evidence

Source: scripts/phase3b/m3-evidence.tsx · SHA-256 caa2f176190f15777296c51052574113c15c4652e727246087e1f5093dcb14e8.

473-r8-runtime.log · SHA-256 e2b68a2a35e1395eaddb37b2d45efc58bbe9bbeea2b1a3c2de8211d1cc45ecbb — Pinned Bun runtime check — 18:50  up 6 days, 10:17, 1 user, load averages: 1.80 2.19 2.09 — Fri Nov 27 23:50:03 UTC 2026 to Fri Nov 27 23:50:03 UTC 2026 — exit status 0

474-r8-wait.log · SHA-256 4689e3507aafabdc5a748faad00312c67c69c3aeb5b9b2943c22257212ffcebb — zsh /private/tmp/m3-build.U6WP3RU0/quiet.zsh — 18:50  up 6 days, 10:17, 1 user, load averages: 1.60 2.13 2.07 — Fri Nov 27 23:50:17 UTC 2026 to Fri Nov 27 23:50:17 UTC 2026 — exit status 0

475-r8-evidence.log · SHA-256 fa193b8eb8ae72e11ee73fc932591acce6d8f16647a4c16115ab202c9805bc84 — bun run scripts/phase3b/m3-evidence.tsx /Users/michaeldaley/builds/m3-r1/evidence — 18:50  up 6 days, 10:17, 1 user, load averages: 1.60 2.13 2.07 — Fri Nov 27 23:50:17 UTC 2026 to Fri Nov 27 23:50:23 UTC 2026 — exit status 0 — wait 474-r8-wait.log

476-evidence-hashes.log · SHA-256 76d19c1adb49346610eada2737ae0c83ba6fb3cb31bc61b5a9b95b7425315f0c — hash_sources — 18:50  1 user, load averages: 1.40 2.05 2.05 — Fri Nov 27 23:50:36 UTC 2026 to Fri Nov 27 23:50:36 UTC 2026 — exit status 0

```text
e77adb00dfc5f961aed1bbe6a43e9fbabaae2f9dc45f870592b919b9cb280eba  ended-streams.jsonl
bf16c337ee4dfd0f4ba085d0ebe81b5442093b6f689d7fec300de9e9f78c732f  malformed-frames.jsonl
95fc7b003e4c0f7f37d49cfe4059912c29da8f65d743f34711e5b3090b173e08  ordered-frames.jsonl
5a7071c7cae02b652bb9eb055666f19a443c53b7d2a32bc1d89753d5d4647ad6  retention.jsonl
88074b94589e5a8e4f02315dee6b39415b47b67453dff34700f094df08261a32  transport.jsonl
0652a2392cd280b7a9cad4f7a25a250bec24442cb1c2ae9aa0da32f03a30a0fb  usable-input.jsonl
```

Manifest SHA-256 7ac98c8586885f90346b8f6f57b0dae3bd7150e21a64c9bf8d2b419fd533aa8d. Packet SHA-256 6bdc7fa2a766a2f6788cccbc092cfdfcd8fda359c7a114fc4af4c5799020e91b.

No frame of a real surface has yet been delivered. No real surface has yet received a line. All host exchanges above used disposable stand-ins. The byte injector accepts only the two complete invalid Phase 3A records and queues one at a clean decoder boundary.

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

### Full runs, golden grids and the baseline comparison

All baseline names and all twenty new tests were present in both runs. The original run at ed8685a7f1a7cc4e5e0ea22020eb8c1907c62f1e had two failing base tests. 490-full-test.log · SHA-256 751253a76038c354e65bd57d5973bb324bf673ad21354d7cae7a7e16fe902f8c.

```text
 2157 pass
 2 fail
 28739 expect() calls
Ran 2159 tests across 178 files. [280.07s]
```

489-full-wait.log · SHA-256 4728948643c3ac861c185339cc0a7f2a562d076dc265b80a3845cc184b9dd7b9 — zsh /private/tmp/m3-build.U6WP3RU0/quiet.zsh — 18:53  up 6 days, 10:20, 1 user, load averages: 1.69 1.88 1.97 — Fri Nov 27 23:53:21 UTC 2026 to Fri Nov 27 23:53:21 UTC 2026 — exit status 0

514-halt-test-list.log · SHA-256 1ee65ab39a32a4faa48cf9bb9aea3f8e935638be0c160bf079dcd1148b6d2c0b

515-halt-test-comparison.log · SHA-256 c4efb5496aaa9bdc09f1ea44f8c44e0677580fb8f70169a25f8c97bea3f2a250

The fourth ruling authorized only lines 1 and 39 of governance_focus.grid.txt and lines 1 and 31 of layout_resize.grid.txt. The unmodified scenario replay reported only the dock row in each scenario. The separate update changed both stamps and the dock text. 537-grid-baseline.log · SHA-256 efcb506c128ea5cb0d022ba6ae023072d9b287568ef4737b6e0db793ba5ca015.

```text
(lines omitted)
[tui-chaos] ✘ FAIL governance_focus in 1127ms — failing invariants: golden-grid-governance_focus
    [golden-grid-governance_focus] grid differs from golden /Users/michaeldaley/builds/m3-r1/tui/testdata/tui-chaos/goldens/governance_focus.grid.txt
row 38:
(lines omitted)
[tui-chaos] ✘ FAIL layout_resize in 578ms — failing invariants: golden-grid-layout_resize
    [golden-grid-layout_resize] grid differs from golden /Users/michaeldaley/builds/m3-r1/tui/testdata/tui-chaos/goldens/layout_resize.grid.txt
row 30:
(lines omitted)
  FAIL  governance_focus   invariants=8 grid_sha256=eab00584a802b96acce03985ede64623f9a451e977828797b1e8f9df24f3289c
  FAIL  layout_resize      invariants=5 grid_sha256=0af62d4e736a9ef60ed797495df3d4844ad553d7b7032c05d5daae5c0ea11208
(lines omitted)
```

541-grid-update.log · SHA-256 f5f1788804ce744f388472a47606326eae321c1236fc3c44cbc5eb515495138d — bun packages/tui-chaos/src/cli.ts run --scenarios governance_focus,layout_resize --out /private/tmp/m3-build.U6WP3RU0/fourth-grids --no-asciinema --update-goldens — 20:07  up 6 days, 11:35, 1 user, load averages: 1.90 2.15 2.48 — Sat Nov 28 01:07:32 UTC 2026 to Sat Nov 28 01:07:35 UTC 2026 — exit status 0 — wait 540-grid-update-wait.log

542-governance-grid-diff.log · SHA-256 05e05afae41e4624144b0fc4b30201874924ac5e59cc27bd4d63663360608920

543-layout-grid-diff.log · SHA-256 20a139bf47393a280d619aa8ca2785c4c31b095a332fa1bb76612ee20dee47f6

544-grid-scope.log · SHA-256 20e0bd3ea8351e83e66fa8fcae1dc25654e221363282fe738cae72d30a2c786b

Golden correction commit a78e2d589a7d1740da86177af277472b98e9be1e.

549-repeat-full-start.log · SHA-256 3c69644c3419d85870ce82c65f186ed878905536a53974fd6e8920c766428092 — full_start — 20:08  1 user, load averages: 1.42 2.01 2.42 — Sat Nov 28 01:08:04 UTC 2026 to Sat Nov 28 01:08:04 UTC 2026 — exit status 0

550-repeat-runtime.log · SHA-256 68b44fea3246b90df9e5e0170b1f549db73398b172a11a6429841240b4ff9afa — Pinned Bun runtime check — 20:08  up 6 days, 11:36, 1 user, load averages: 1.21 1.91 2.37 — Sat Nov 28 01:08:28 UTC 2026 to Sat Nov 28 01:08:28 UTC 2026 — exit status 0

551-repeat-install.log · SHA-256 9a7596b4cd04ecbd9135777d4fae15debea7a7526436a588bcd8fab6a1c03967 — bun install v1.4.2 (744846f84) — 20:08  up 6 days, 11:36, 1 user, load averages: 1.21 1.91 2.37 — Sat Nov 28 01:08:29 UTC 2026 to Sat Nov 28 01:08:30 UTC 2026 — exit status 0

552-repeat-install-state.log · SHA-256 1243017ae884946badd3ed809501adce52eb5f8ebbce433ad15fb6e87897064d — check_install — 20:08  1 user, load averages: 1.21 1.91 2.37 — Sat Nov 28 01:08:30 UTC 2026 to Sat Nov 28 01:08:30 UTC 2026 — exit status 0

553-repeat-typecheck.log · SHA-256 148c427586e504b1cecd21ff99752d775ffd4d5530b0892c66529b3d3a027740 — bunx tsc --noEmit — 20:08  up 6 days, 11:36, 1 user, load averages: 1.21 1.91 2.37 — Sat Nov 28 01:08:31 UTC 2026 to Sat Nov 28 01:08:34 UTC 2026 — exit status 0

554-repeat-suite-runtime.log · SHA-256 7761decbe9f497838f3652a306fa95eb4fe928c6d0f18f3f49e2b020ef7995d5 — Pinned Bun runtime check — 20:09  up 6 days, 11:36, 1 user, load averages: 3.73 2.60 2.61 — Sat Nov 28 01:09:12 UTC 2026 to Sat Nov 28 01:09:12 UTC 2026 — exit status 0

555-repeat-full-wait.log · SHA-256 e41e7e2d4de156313aebd54b55e1ca5e29e51f0ef574b6e8f1278935e2edfd9a — zsh /private/tmp/m3-build.U6WP3RU0/quiet.zsh — 20:09  up 6 days, 11:36, 1 user, load averages: 3.47 2.58 2.60 — Sat Nov 28 01:09:24 UTC 2026 to Sat Nov 28 01:11:54 UTC 2026 — exit status 0

556-repeat-full-test.log · SHA-256 48bdddc7f99479007ad42d1ca05f97af63ffcba85f4dde7b6195ab6a3ebb9cf1 — bun test v1.4.2 (744846f84) — 20:11  up 6 days, 11:39, 1 user, load averages: 1.62 2.29 2.49 — Sat Nov 28 01:11:54 UTC 2026 to Sat Nov 28 01:16:34 UTC 2026 — exit status 0 — wait 555-repeat-full-wait.log

The frozen install preserved bun.lock at a4456b4e2133404912b477ccf0196e4cfa41aed132f117d5ef85d4a25ce99830. The installer mode adjustment was restored. TypeScript emitted no diagnostics.

```text
 2159 pass
 0 fail
 28720 expect() calls
Ran 2159 tests across 178 files. [279.97s]
```

562-corrected-list.log · SHA-256 1abd04435436d66030109c54b4bf361755026341ccb63e7d009f481a2e33b275

563-corrected-comparison.log · SHA-256 9b46579dc0bd813963235d3400254efb43c9749fc010326d99d817db7b1b503a

```text
Added	test/phase3b/dispatch.test.ts	(pass)	a missed acknowledgement contains the stopped host and interrupts the session	1
Added	test/phase3b/dispatch.test.ts	(pass)	both host commands reach the child and wait for the matching ack	1
Added	test/phase3b/dispatch.test.ts	(pass)	execution clients and the original build have no host bridge	1
Added	test/phase3b/dispatch.test.ts	(pass)	the madv byte sender begins a checked request and refuses a closed monitor	1
Added	test/phase3b/ended-stream.test.tsx	(pass)	failed and closed streams replace current authority in every reader	1
Added	test/phase3b/ended-stream.test.tsx	(pass)	transfer-requested and sender-released show a null token as absence	1
Added	test/phase3b/line-input.test.tsx	(pass)	each refusal is shown once without retry and no token sends nothing	1
Added	test/phase3b/line-input.test.tsx	(pass)	only Enter submits one encoded focused line and other focus sends nothing	1
Added	test/phase3b/line-input.test.tsx	(pass)	only the active focused writer resizes at a changed pane size	1
Added	test/phase3b/m3-separation.test.ts	(pass)	production imports no private broker test seam	1
Added	test/phase3b/madv-pane.test.tsx	(pass)	Alt+4 focuses the madv-surface execution	1
Added	test/phase3b/malformed-host.test.ts	(pass)	malformed payloads and unknown tags interrupt each live monitor without client bytes	1
Added	test/phase3b/pacing-settlement.test.ts	(pass)	unsubscribe settles the pending pacing wait before its deadline	1
Added	test/phase3b/producer.test.ts	(pass)	a refused output sequence interrupts the live session	1
Added	test/phase3b/producer.test.ts	(pass)	the live producer delivers contiguous monitor facts for each execution and excludes attestation	1
Added	test/phase3b/retention.test.tsx	(pass)	interleaved output reaches each pane and dock in host order	1
Added	test/phase3b/retention.test.tsx	(pass)	the byte cap retains the newest bytes including a partial frame	1
Added	test/phase3b/retention.test.tsx	(pass)	the line cap drops oldest content and counts received and retained frames and bytes	1
Added	test/phase3b/usable-input.test.tsx	(pass)	a nonwriter submission is unauthorized in its pane and never reaches the child	1
Added	test/phase3b/usable-input.test.tsx	(pass)	each submitted stream-json line produces a checked stand-in response in its pane	1
Baseline tests 2139 files 168
Baseline occurrences missing or changed 0
Head tests 2159 files 178
Tests: 2139 + 20 = 2159
Files: 168 + 10 = 178
Every baseline file and full test name passed; zero skips and zero todos.
```

The whitespace, protected path, package, existing-test, importer, tracked and untracked checks are in 564–569, 575–578 and 584. The corrected inventory found zero newly added files reachable from cli.ts and zero production private test-seam importers.

565-corrected-paths.log · SHA-256 05e605262c02d9c3c3ac8da4c2014218f9f2ca7acca5d18da5a20ad177e9bbc9

```text
M	apps/madbridge/src/tui/App.tsx
M	apps/madbridge/src/tui/components/DockStrip.tsx
M	apps/madbridge/src/tui/components/PaneTabs.tsx
M	apps/madbridge/src/tui/components/StatusBar.tsx
M	apps/madbridge/src/tui/components/agent-identity.ts
M	apps/madbridge/src/tui/hooks/useKeyboard.ts
M	apps/madbridge/src/tui/keybindings.ts
M	apps/madbridge/src/tui/keyboard-router.ts
A	apps/madbridge/src/tui/live/line-buffer.ts
A	apps/madbridge/src/tui/live/retention.ts
M	apps/madbridge/src/tui/main.tsx
M	apps/madbridge/src/tui/panes/AntigravityPane.tsx
M	apps/madbridge/src/tui/panes/ClaudePane.tsx
M	apps/madbridge/src/tui/panes/GovernancePane.tsx
M	apps/madbridge/src/tui/types.ts
M	apps/madbridge/test/tui-governance-surfaces.test.tsx
M	apps/madbridge/test/tui-truth-safety.test.tsx
M	apps/madbridge/test/tui-writers-stage.test.tsx
A	docs/verification/phase-3b-m3-build-log.md
A	docs/verification/phase-3b-m3-evidence.md
M	packages/adapter-claude-code/src/live.ts
M	packages/adapter-madv-surface/src/live.ts
M	packages/broker/src/in-process-client.ts
M	packages/broker/src/pty-host-supervisor.ts
M	packages/supervisor/src/build.ts
A	scripts/phase3b/m3-evidence.tsx
M	test/phase3a/harness-separation.test.ts
M	test/phase3b/absence.test.tsx
A	test/phase3b/dispatch-observation.ts
A	test/phase3b/dispatch.test.ts
A	test/phase3b/ended-observation.tsx
A	test/phase3b/ended-stream.test.tsx
A	test/phase3b/input-view.tsx
A	test/phase3b/line-input.test.tsx
A	test/phase3b/m3-separation.test.ts
A	test/phase3b/madv-pane.test.tsx
A	test/phase3b/malformed-host.test.ts
A	test/phase3b/malformed-observation.ts
A	test/phase3b/pacing-settlement.test.ts
A	test/phase3b/pane-client.ts
A	test/phase3b/producer.test.ts
A	test/phase3b/retention.test.tsx
A	test/phase3b/transport-stand-in.ts
A	test/phase3b/transport.ts
A	test/phase3b/unbridged-stand-in.ts
A	test/phase3b/unbridged.ts
A	test/phase3b/usable-input.test.tsx
A	test/phase3b/usable-input.tsx
M	testdata/tui-chaos/goldens/governance_focus.grid.txt
M	testdata/tui-chaos/goldens/layout_resize.grid.txt
```

575-corrected-importers.log · SHA-256 045f4f192a82fddd534ab15ffd6ae6f9ca3023654dfc98acb107e3298bc58ae2

```text
git -C tui grep -a -n -E (from[[:space:]]*|import[[:space:]]*\(?[[:space:]]*|require[[:space:]]*\([[:space:]]*)["'] HEAD -- *.ts *.tsx
Test seams in packages/broker/src/in-process-client.ts
packages/broker/test/in-process-client.test.ts:16: import { createInProcessBrokerClient, unsafeTestOnlyIngestOutputFrame } from "../src/in-process-client";
test/phase3a/runtime-harness.ts:18: import { SequenceInvariantError, unsafeTestOnlyIngestOutputFrame, unsafeTestOnlyIngestRawOutputFrame, unsafeTestOnlyOfferSnapshotSeq } from "../../packages/broker/src/in-process-client";
test/phase3b/producer.test.ts:2: import { unsafeTestOnlyIngestRawOutputFrame } from "../../packages/broker/src/in-process-client";
Test seams in packages/broker/src/pty-host-supervisor.ts
packages/broker/test/acknowledgement-deadline.test.ts:3: import { escalateWedgedHost, pendingAckRegisteredForTest, spawnPtyHost } from "../src/pty-host-supervisor";
packages/broker/test/pty-host-supervisor.test.ts:13: import { closeStdinCallCountForTest, escalateWedgedHost, escalationPhaseForTest, pendingAckRegisteredForTest, spawnPtyHost, subscriberCountForTest, terminateSendCountForTest, waiterCountForTest } from "../src/pty-host-supervisor";
test/phase3b/dispatch-observation.ts:4: import { pendingAckRegisteredForTest } from "../../packages/broker/src/pty-host-supervisor";
test/phase3b/dispatch.test.ts:2: import { closeStdinCallCountForTest } from "../../packages/broker/src/pty-host-supervisor";
test/phase3b/malformed-observation.ts:4: import { unsafeTestOnlyInjectHostOutput } from "../../packages/broker/src/pty-host-supervisor";
apps/madbridge/src/tui/live/composition.ts
scripts/phase3b/recorded-frames.tsx:8: import { composeLiveSession } from "../../apps/madbridge/src/tui/live/composition";
test/phase3b/child-end.ts:5: import { createStartAttesters, composeLiveSession } from "../../apps/madbridge/src/tui/live/composition";
test/phase3b/scenarios.ts:4: import { composeLiveSession, createStartAttesters } from "../../apps/madbridge/src/tui/live/composition";
test/phase3b/transport.ts:5: import { createStartAttesters } from "../../apps/madbridge/src/tui/live/composition";
apps/madbridge/src/tui/live/line-buffer.ts
apps/madbridge/src/tui/App.tsx:41: import { PaneLine } from "./live/line-buffer";
apps/madbridge/src/tui/live/managed-settings.ts
apps/madbridge/src/tui/live/settings-sources.ts:3: import { managedSettingsDirectory } from "./managed-settings";
test/phase3b/settings-sources.test.ts:4: import { managedSettingsDirectory } from "../../apps/madbridge/src/tui/live/managed-settings";
apps/madbridge/src/tui/live/projection.ts
apps/madbridge/src/tui/live/subscribe.ts:5: import { clientSnapshotToProjection } from "./projection";
scripts/phase3b/recorded-frames.tsx:9: import { clientSnapshotToProjection } from "../../apps/madbridge/src/tui/live/projection";
test/phase3b/ended-stream.test.tsx:4: import { clientSnapshotToProjection } from "../../apps/madbridge/src/tui/live/projection";
test/phase3b/pane-client.ts:4: import { clientSnapshotToProjection } from "../../apps/madbridge/src/tui/live/projection";
test/phase3b/projection.test.ts:4: import { clientSnapshotToProjection as project } from "../../apps/madbridge/src/tui/live/projection";
apps/madbridge/src/tui/live/retention.ts
apps/madbridge/src/tui/App.tsx:42: import { usePaneOutput } from "./live/retention";
scripts/phase3b/m3-evidence.tsx:3: import { PaneRetention } from "../../apps/madbridge/src/tui/live/retention";
test/phase3b/retention.test.tsx:5: import { PaneRetention } from "../../apps/madbridge/src/tui/live/retention";
apps/madbridge/src/tui/live/settings-sources.ts
apps/madbridge/src/tui/live/composition.ts:7: import { settingsSources } from "./settings-sources";
test/phase3b/settings-sources.test.ts:5: import { settingsSources } from "../../apps/madbridge/src/tui/live/settings-sources";
apps/madbridge/src/tui/live/subscribe.ts
test/phase3b/ended-observation.tsx:4: import { subscribeToClient } from "../../apps/madbridge/src/tui/live/subscribe";
test/phase3b/pacing-settlement.test.ts:4: import { subscribeToClient } from "../../apps/madbridge/src/tui/live/subscribe";
test/phase3b/subscribe.test.ts:3: import { subscribeToClient } from "../../apps/madbridge/src/tui/live/subscribe";
test/phase3b/usable-input.tsx:3: import { subscribeToClient } from "../../apps/madbridge/src/tui/live/subscribe";
packages/supervisor/src/index.ts
apps/madbridge/src/tui/live/composition.ts:6: type PartialBuildState, type PreflightInput } from "../../../../../packages/supervisor/src/index";
apps/madbridge/src/tui/live/subscribe.ts:3: import { waitForSnapshotTick } from "../../../../../packages/supervisor/src/index";
packages/adapter-madv-surface/test/exit-causes.test.ts:7: import { runLiveTransactionalBuild, runPurePreflight } from "../../supervisor/src/index";
packages/supervisor/test/build-rollback.test.ts:34: import * as supervisorIndex from "../src/index";
packages/supervisor/test/live-port.test.ts:2: import { runLiveTransactionalBuild, type LiveReattestationInput } from "../src/index";
packages/supervisor/test/snapshot-timer.test.ts:3: import { waitForSnapshotTick } from "../src/index";
test/phase3b/child-end.ts:6: import { runLiveTransactionalBuild, runPurePreflight } from "../../packages/supervisor/src/index";
test/phase3b/malformed-observation.ts:2: import type { BuildResult } from "../../packages/supervisor/src/index";
test/phase3b/offline.ts:5: import { rollbackBuild, type BuildResult, type LaunchPlan } from "../../packages/supervisor/src/index";
test/phase3b/pacing-settlement.test.ts:2: import * as supervisor from "../../packages/supervisor/src/index";
test/phase3b/preflight-input.ts:5: import type { PreflightInput } from "../../packages/supervisor/src/index";
test/phase3b/scenarios.ts:5: import { runPurePreflight, runLiveTransactionalBuild } from "../../packages/supervisor/src/index";
test/phase3b/separation.test.ts:5: import { runTransactionalBuild } from "../../packages/supervisor/src/index";
test/phase3b/transport.ts:6: import { runLiveTransactionalBuild, runPurePreflight } from "../../packages/supervisor/src/index";
git -C tui grep -a -n -E (composeLiveSession|subscribeToClient)[[:space:]]*\( HEAD -- *.ts *.tsx
HEAD:apps/madbridge/src/tui/live/composition.ts:54:export async function composeLiveSession(start: Start): Promise<Result> {
HEAD:apps/madbridge/src/tui/live/subscribe.ts:7:export function subscribeToClient(client: BrokerClient) {
HEAD:scripts/phase3b/recorded-frames.tsx:17:    const outcome = await composeLiveSession({ ...f.start, async present(presented) {
HEAD:test/phase3b/child-end.ts:91:      const built = await composeLiveSession({ ...f.start, present: client => observeActive(client) });
HEAD:test/phase3b/ended-observation.tsx:54:  const off = subscribeToClient(source)(state => { if (state.connected === false) ended.resolve(state); });
HEAD:test/phase3b/pacing-settlement.test.ts:10:  const off = subscribeToClient(snapshotReader(async () => ownedSource()))(() => first.resolve());
HEAD:test/phase3b/scenarios.ts:58:      outcome = await composeLiveSession({ envelope: f.envelope, preflight: { ...f.input, signal: controller.signal },
HEAD:test/phase3b/scenarios.ts:124:    const starting = composeLiveSession({
HEAD:test/phase3b/subscribe.test.ts:44:  const off = subscribeToClient(source.client)(frame => { seen.push(frame); });
HEAD:test/phase3b/subscribe.test.ts:62:    const off = subscribeToClient(source.client)(frame => { seen.push(frame); });
HEAD:test/phase3b/subscribe.test.ts:78:    const off = subscribeToClient(source.client)(frame => { seen.push(frame); });
HEAD:test/phase3b/subscribe.test.ts:90:  const off = subscribeToClient(source.client)(frame => { seen.push(frame); });
HEAD:test/phase3b/subscribe.test.ts:99:  const stop = subscribeToClient(parked.client)(frame => { late.push(frame); });
HEAD:test/phase3b/usable-input.tsx:14:      getSnapshot: t.client.getSnapshot, subscribe: subscribeToClient(t.client),
CLI transitive source files 47
New files reachable from CLI []
Production private seam importers []
```

### Deviations

Halt 1. The principal-bridge break failed at adapter construction in log 221 before the no-write assertion. Logs 217–222 and the cause review in 241 are inconclusive. The break was restored. Three further breaks ran in logs 223–240 before the cause review found the missed assertion. Their targeted failures and restores stand. Every subsequent break required confirmation of the preceding targeted assertion. The first halt added no round.

Halt 2. The first resume required the principal-bridge break before R4. The second resume transferred it to the Founder, declined a recording-only substitute and let the conditional test-strengthening instruction lapse. R3 code and its tests stood at the ruled commit. This halt added no round.

Declined R3 execution-principal bridge break because it requires implementing and exercising a working cross-principal write to a real PTY host. The Founder owns the break at the last commit.

Halt 3. Run 292 began at load 2.16 after wait 291 had released at 1.96. Four new R4 tests failed. The observation helper reached its 3500 ms deadline twice. The Founder ruled that lowercase mock return and backspace produced no control bytes, placing all four failures under the own-work rule at any load. Run 292 stays failed. The two helper-deadline failures were not Addendum 5 B2 timeouts. The third resume authorized a combined wait and test as one approved command, with separate logs and separate first uptime readings. The corrected run and subsequent waits for tests or evidence used it. The full B2 load rule applied again from the corrected run. This halt added no round.

The early-ack break also produced FixturePreflightFailed:identity_mismatch in log 209. Its own target failed at the acknowledgement assertion. The unbridged test passed on the committed code in 193 and 199 and under the breaks in 215, 233 and 239. In 227 the original build ran and failed at the intended no-write assertion. Log 244 identified several preflight paths that report identity_mismatch. The record does not identify which produced the observation. No additional run was made to investigate it.

The opening remains byte-identical. In its line 1568 a line number, tab and closing brace precede the status for log 028. The entry should read as follows.

028-task-design.log — 13:39  1 user, load averages: 2.34 2.50 2.65 — exit status 0. SHA-256 c3b188d41ff8ccddf0664b934df5d219a9173d4a4cc6761ff99843dc259ff080.

The first R1 zero-sequence break was restored before Bun exited. Logs 085–090 repeated it through test exit and verified restoration. The R2 render test initially checked the focus change too early in log 124. After the test awaited the update, 127 passed. The R3 type check in 195 diagnosed a widened command kind and an envelope input type. Both were fixed in 196 and passed in 197. R4 mock-key and observation corrections in 314 led to five passing tests in 317. R7's incremental type check in 440 found overly narrow inferred types on values assigned by callbacks. The typed observation record in 441 passed compilation in 442 and both tests in 444.

The R5 tests retained historical test titles and opaque fixture execution IDs while updating the rendered surface. R6 uses the existing liveness presentation in both docks and stages. In R7 the seam accepts only the two recorded invalid facts. A real stand-in output wakes the read. The post-handover private madv-surface reason is identified at the executed catch site, alongside the directly observed public cause. R8 uses one evidence entry point and six source files.

Source-inspection log 433 included an incorrect filename for the producer test. Logs 434 and 436 identified the file and read it. Inspection 491 ended with SIGPIPE from a limited display of the attribution script. Its relevant arguments were read in 492 and 494. In 498 the zsh variable path shadowed the shell command search path inside the logging subshell. That inspection exited 127 and lacks an end timestamp. Corrected inspection 499 used a separate variable and exited 0. The host search path was unaffected.

Halt 4. The R8 suite in log 490 passed 2,157 tests. Both failures came from base tests in packages/tui-chaos/test/review-corrections.test.ts. The mixed test at line 174 and layout-only test at line 225 expected the scenario command to exit 0. Its actual exit was 1. The exact grid comparison retained the former dock in two files. The Founder ruled that the files are part of the existing tests under B19. The ruling permits the stamp and the second dock row alone. This halt added no round.

The fourth resume replaced the signed, undelivered resume-m3-4-golden-grids.md, SHA-256 999f8ad1eb43319136f6ee60411da911393aa3f553c304d62c677f3e410f4160, transfer commit 8d350a4d47cab6059ee91a9fcb0caac9b3e27bab. The delivered revision includes the R8 evidence manifest in the resume checks. Logs 521 through 533 verify the prompts, workspace, prior reports, evidence and receipts.

Log 539 exhausted the twenty-minute load wait before the golden update. After the Founder supplied a 1.24 reading, log 540 measured 1.90 and log 541 started at 1.90. The wait did not start Bun. Logs 537 and 541 preserve the expected pre-update failure and the successful update. This load wait added no halt.

An early source search ended unsuccessfully in log 186. The opening records source-read exceptions in 015, 019, 036 and 041. Report check 517 rejected a bracketed excerpt and 518 corrected the excerpt before the fourth halt report was written. The corrected full-run importer inventory in 570 encountered a source Git classified as binary, and 573 encountered a word-boundary expression the Mac grep did not match. The inventory was corrected to request text records and a POSIX call pattern. Log 575 completed the inventory and CLI traversal. Log 588 rejected a draft quotation containing a configuration path literal before appending any text. The quotation omits that source line. These were reporting corrections. No repository source changed during them.

The four preserved halt reports

```text
m3-halt-1-report.md · SHA-256 3a6407778d508fea8e62d165a5b84f42ab25c21222a157ee96625162da214302
m3-halt-2-report.md · SHA-256 72d3047839cf01c3339fab1eace2d04498db0143f33208ebbaffd723f87af7ee
m3-halt-3-report.md · SHA-256 2b3b927859e936617abd01c8f302b43344de058e80a36f386e58c9cbf4805d16
m3-halt-4-report.md · SHA-256 8c799d8bfb6f308b15b2cfc7be62b4ce2da0b03565d02365fba843705ce113df
```

Prompt manifest at the fourth resume

```text
ed699228da7e9924d7d175c89b0ca3d3accd1f1385b36e6cc41de9b0d8fbb1ca  builder-prompt-m3-codex-macbook.md
e7d8676a52790218b18997d9808f9c93731a2b2d2851762e73f58c3e7cc47d92  resume-m3-1-principal-break.md
5774d3f07e3c3475d539f027cdaef9ce76154403cd76b5a47d40f3ae33b6c6eb  resume-m3-2-declined-break.md
bddce6b1e9ea86017dbcace9cec2d76388468204cf60e78fd2b682332b3d29da  resume-m3-3-own-work.md
ba7d3036565ad4beaab34b551c6ce453a3913374d057fb8c209a0ca6ca8ecda3  resume-m3-4-golden-grids-r2.md
```

DEC-20261024-01 B2. The single computed call on host.handle.facts() was preserved. Only the containing file digest changed at line 30. 073-r1-pin.log · SHA-256 81ecc9959c732120b97926cbccb07298f020e64c8247148fddfbf4e507c31210.

```diff
diff --git a/test/phase3a/harness-separation.test.ts b/test/phase3a/harness-separation.test.ts
index 6079ae7..e3c7e5b 100644
--- a/test/phase3a/harness-separation.test.ts
+++ b/test/phase3a/harness-separation.test.ts
@@ -27,7 +27,7 @@ const EXCEPTIONS: Readonly<Record<string, { sha256: string; call?: string }>> =
     sha256: "9210012a505848a7379ab7b9cf9d840f33197de58f85b23c359653760479c603", call: "PAYLOAD_SHAPE[knownType](payload)",
   },
   "packages/supervisor/src/build.ts": {
-    sha256: "0b329d97e88a13bd58902fe7dd1afe971d52c61bbf310862230465fd1fdd3553", call: "host.handle.facts()[Symbol.asyncIterator]()",
+    sha256: "1c1a766135f45c7bd1c07799f532fefd6ffdd2fadbe2c587821b233b45aa78bc", call: "host.handle.facts()[Symbol.asyncIterator]()",
   },
 };
```

DEC-20261024-01 B2. The single computed call on host.handle.facts() was preserved. Only the containing file digest changed at line 30. 190-r3-pin.log · SHA-256 ded6a5258f3100767510fac7df389ccf13018661160bdd61039eee5f013c5228.

```diff
diff --git a/test/phase3a/harness-separation.test.ts b/test/phase3a/harness-separation.test.ts
index e3c7e5b..5468f39 100644
--- a/test/phase3a/harness-separation.test.ts
+++ b/test/phase3a/harness-separation.test.ts
@@ -27,7 +27,7 @@ const EXCEPTIONS: Readonly<Record<string, { sha256: string; call?: string }>> =
     sha256: "9210012a505848a7379ab7b9cf9d840f33197de58f85b23c359653760479c603", call: "PAYLOAD_SHAPE[knownType](payload)",
   },
   "packages/supervisor/src/build.ts": {
-    sha256: "1c1a766135f45c7bd1c07799f532fefd6ffdd2fadbe2c587821b233b45aa78bc", call: "host.handle.facts()[Symbol.asyncIterator]()",
+    sha256: "f728e1e37b0e9907f21875b2396eb2e1025718295d9bcfed7b61216ba1271854", call: "host.handle.facts()[Symbol.asyncIterator]()",
   },
 };
```

### Scope declarations

No live call was made, no real surface was run and no real key was used. No Founder configuration folder was read. The builder and test code signalled only PTY hosts spawned for their cases. The code under test sent its containment, escalation and rollback signals to its own hosts and process groups. No capability record was written or renewed outside a disposable storage root created by a test or evidence script. No request left the host other than package downloads allowed by the frozen install.

The Founder retains the declined execution-principal break, the session-record check, guarded draft pull request under B22, both certification-host B21 runs and review. All real-surface runs remain outstanding.

### Numbered command receipts

Each number through 591 has one file. Each cited source preserves the full command and raw output. Early records without UTC dates are marked accordingly. The closing write, check and commit cannot carry their own final hashes here. Their independent receipts and the B21 gates appear in the final report.

001-governed-version.log · SHA-256 fa773e41c5b0fd2c3dd07e474c25f88a69f90769ac1ddc8fc21ab5ccb72b8379 — /Users/michaeldaley/builds/codex-governed-0.167.0/node_modules/.bin/codex --version — 13:30  1 user, load averages: 3.76 3.51 3.07 — UTC date not logged to UTC date not logged — exit status 0

002-pwd.log · SHA-256 2714029ba79c6530b471fe4a2be29eaef8e42722d04940ef324e0c8cfb9c6944 — pwd — 13:30  1 user, load averages: 3.58 3.48 3.06 — UTC date not logged to UTC date not logged — exit status 0

003-branch.log · SHA-256 5b55a9203fe88e1de7fbd94c26c744100a3acb16d7568901661396d0b675db8e — git -C tui branch --show-current — 13:30  1 user, load averages: 3.58 3.48 3.06 — UTC date not logged to UTC date not logged — exit status 0

004-head.log · SHA-256 56617146925cadce7cc36f869bf3c2d6af3c5f071c83b0a6c5ee65779e2187b3 — git -C tui rev-parse HEAD — 13:30  1 user, load averages: 3.58 3.48 3.06 — UTC date not logged to UTC date not logged — exit status 0

005-name.log · SHA-256 6692310e65f01cb414f166dbf467b8fda9971a4ceb32dbe62c7be1c3ac1a9f53 — git -C tui config user.name — 13:30  1 user, load averages: 3.58 3.48 3.06 — UTC date not logged to UTC date not logged — exit status 0

006-email.log · SHA-256 075301411f66237af294cc7b4545ccc04b7ec95f69a062301a55bf021f1c0fe8 — git -C tui config user.email — 13:30  1 user, load averages: 3.58 3.48 3.06 — UTC date not logged to UTC date not logged — exit status 0

007-runtime.log · SHA-256 f322ede4f380200c8c74ceb3085a8de85c6ed56240ac1b817dc1177f29010997 — Pinned Bun runtime check — 13:31  up 6 days,  4:59, 1 user, load averages: 2.48 3.21 2.99 — Fri Nov 27 18:31:39 UTC 2026 to Fri Nov 27 18:31:39 UTC 2026 — exit status 0

008-base.log · SHA-256 c0b56cd9002ebac41d7ba30ed9b917b35572368dd91de82703f222eae5ec4c4a — git -C tui rev-parse origin/main origin/main^1 git -C tui merge-base --is-ancestor 2026cfd96ff34b6ebc44161479f23f105febc102 origin/main git -C tui diff --name-only 2026cfd96ff34b6ebc44161479f23f105febc102 origin/main git -C tui status --short --branch git -C tui stash list git -C tui branch -r — 13:31  1 user, load averages: 2.25 3.10 2.96 — UTC date not logged to UTC date not logged — exit status 0

009-inventories.log · SHA-256 5054526cb937e3c1ef2dfc74ec714607d592b89edee4fdbed590dbedbe9a8c60 — git -C tui ls-tree --name-only HEAD:apps/madbridge/src/tui/live git -C tui ls-tree --name-only HEAD:packages/supervisor/src git -C tui ls-tree --name-only HEAD:apps/madbridge/src/tui/panes test ! -e tui/docs/verification/phase-3b-m3-build-log.md test ! -e tui/docs/verification/phase-3b-m3-evidence.md ls -A pr evidence prompt logs uname -sm cat prompt/SHA256.txt (cd prompt && shasum -a 256 -c SHA256.txt) — 13:31  1 user, load averages: 2.25 3.10 2.96 — UTC date not logged to UTC date not logged — exit status 0

010-m3-act.log · SHA-256 3f9f45cf6ccb7f474c224b8695826c89218330db3f55161d71eb375f962154a9 — git -C tui show HEAD:docs/decisions/DEC-20261127-01-m2-records-and-m3.md — 13:32  1 user, load averages: 2.23 3.08 2.95 — UTC date not logged to UTC date not logged — exit status 0

011-authority-hashes.log · SHA-256 84b061d32f6a2cb0bdb60143de6324b0ea3b24de0068666d89c372f77bda9f33 — Full command in the source receipt — 13:33  1 user, load averages: 1.65 2.77 2.84 — UTC date not logged to UTC date not logged — exit status 0

012-authority-texts.log · SHA-256 8ff0df231dc0fecb5e9f713b94f1b20564963706f2f999556c90295315b16bea — set -e while IFS= read -r file; do print -r -- "git -C tui show HEAD:$file" git -C tui show "HEAD:$file" done < <(awk '/^(docs\/|AGENTS\.md )/ && NF==2 && length($2)==64 && !seen[$1]++ {print $1}' logs/011-authority-hashes.log) — 13:33  1 user, load averages: 1.76 2.76 2.84 — UTC date not logged to UTC date not logged — exit status 0

013-commission-lines.log · SHA-256 1e722c491543a8f709f9254cf885c74be15e6843549ac081d74067c3d37f8df2 — git -C tui show HEAD:docs/decisions/DEC-20261127-01-m2-records-and-m3.md | awk '/^A1[01]\.|^B([78]|1[3-9])\./{keep=1} /^[ABCD][0-9]+\./ && !/^A1[01]\.|^B([78]|1[3-9])\./{keep=0} keep' git -C tui grep -nE 'encodeUserInput|HOST_ENTRY' HEAD -- packages/adapter-claude-code/src packages/adapter-madv-surface/src packages/pty-host/src packages/broker/src/pty-host-supervisor.ts git -C tui grep -nE 'PTY|App|output|pty_input|encode|onPtyWrite' HEAD -- apps/madbridge/src/tui/App.tsx — 13:33  1 user, load averages: 1.64 2.71 2.82 — UTC date not logged to UTC date not logged — exit status 0

014-base-lines.log · SHA-256 71dd2c5314bf3476003a2f6fc0c4a980af1706c63bf0e20d65b6404f84ed26e9 — Full command in the source receipt — 13:33  1 user, load averages: 1.72 2.66 2.80 — UTC date not logged to UTC date not logged — exit status 0

015-imports.log · SHA-256 6e4bf333254618dc0f8b3f772c4963819db1af6e6d733d5fdec653a7254391a4 — Full command in the source receipt — 13:33  1 user, load averages: 1.23 2.48 2.73 — UTC date not logged to UTC date not logged — exit status 1

016-imports.log · SHA-256 0e69bb82833903b724c7be8bc277c3de3f1832ca5e5af2dad6a56edb352bc164 — Full command in the source receipt — 13:34  1 user, load averages: 1.27 2.45 2.72 — UTC date not logged to UTC date not logged — exit status 0

017-base-implementation.log · SHA-256 1bfad3bdf759b6d341a0a6051bd8688901bff047ea92ea783aa7c214e5f2e6d7 — Full command in the source receipt — 13:34  1 user, load averages: 1.93 2.50 2.72 — UTC date not logged to UTC date not logged — exit status 0

018-anchors.log · SHA-256 8b0be6eb20d5626a7ab5506c9007faa188ee6d8b4246ff4d883ad292bdb0eae8 — rg -n 'packages/pty-host/src/main.ts:.*(ack|input|resize)|packages/broker/src/pty-host-(protocol|supervisor).ts:.*(Ack|ack)|components/agent-identity.ts:(9[0-9]|1[23][0-9]):|components/StatusBar.tsx:(10[0-9]|3[456][0-9]):|src/live/subscribe.ts:' logs/014-base-lines.log git -C tui grep -nE 'antigravity|Antigravity|ANTIGRAVITY|STREAM ENDED|connected: false|connected.*false' HEAD -- '*test.tsx' — 13:34  1 user, load averages: 1.95 2.48 2.71 — UTC date not logged to UTC date not logged — exit status 0

019-dispatch-base.log · SHA-256 6fa640ccc89e660ec91ff588e6a560539c7b0b03d9e28121340403f3c27e3652 — Full command in the source receipt — 13:34  1 user, load averages: 2.11 2.50 2.72 — UTC date not logged to UTC date not logged — exit status 1

020-preflight-review.log · SHA-256 357f32b88660f0a9f30dfd1dff1ea1aa7145815d3c9f93243f396f59990924c2 — git -C tui show HEAD:packages/broker/src/command-legality.ts | nl -ba git -C tui show HEAD:packages/supervisor/src/build.ts | nl -ba | sed -n '98,136p;439,505p;608,668p;933,1098p' git -C tui show HEAD:apps/madbridge/src/tui/live/projection.ts | nl -ba git -C tui show HEAD:packages/broker/src/client.ts | rg -n 'pty_input|pty_resize|host_unavailable|bytes|data' git -C tui show HEAD:bun.lock | shasum -a 256 shasum -a 256 tui/bun.lock — 13:35  1 user, load averages: 2.02 2.47 2.71 — UTC date not logged to UTC date not logged — exit status 0

021-snapshot-base.log · SHA-256 f5fbd5c7abba90513e032255f00707e34e31c9cbd49a3582a04395066ed685e4 — git -C tui grep -nE 'activeWriterExecutionId|ownershipState:|executions:|fencingToken:' HEAD -- packages/broker/src/snapshot.ts packages/broker/src/runtime-broker.ts git -C tui show HEAD:packages/supervisor/src/build.ts | nl -ba | sed -n '744,878p;1087,1160p' git -C tui show HEAD:test/phase3b/preflight-input.ts | nl -ba git -C tui show HEAD:test/phase3b/offline.ts | nl -ba git -C tui show HEAD:test/phase3a/architecture-phase3a.test.ts | nl -ba | sed -n '535,640p' — 13:35  1 user, load averages: 2.50 2.56 2.73 — UTC date not logged to UTC date not logged — exit status 0

022-writer-fixtures.log · SHA-256 7f93c1e415c519b9fd39f0c3031ac2a7e8249f00efc56c4d6770fd4634f940d5 — git -C tui grep -n -E 'initial_writer|role_eligibility|supported_roles' HEAD -- packages/protocol/src/task-envelope.ts packages/protocol/src/adapter-registry.ts packages/supervisor/src/preflight.ts packages/broker/src/snapshot.ts git -C tui show HEAD:apps/madbridge/src/tui/live/subscribe.ts | nl -ba git -C tui show HEAD:test/phase3a/harness-separation.test.ts | nl -ba | sed -n '1,95p' git -C tui show HEAD:docs/decisions/DEC-20261123-01-madv-surface-admission-records-and-m1.md | sed -n '/^B21\./,/^B22\./p' — 13:35  1 user, load averages: 2.35 2.52 2.72 — UTC date not logged to UTC date not logged — exit status 0

023-baseline-install.log · SHA-256 8aca2e29a721f36542ff9b3d51000b93d29b8747e1fa291bb5cc7161323b647d — bun install v1.4.2 (744846f84) — 13:37  up 6 days,  5:05, 1 user, load averages: 2.48 2.54 2.70 — Fri Nov 27 18:37:28 UTC 2026 to Fri Nov 27 18:37:28 UTC 2026 — exit status 0

024-install-tree.log · SHA-256 fa9c679c98c6e0c377d96077d60349392a22ab6cecb78e81cbfad5eb19727655 — set -e shasum -a 256 tui/bun.lock git -C tui status --short git -C tui diff --summary if [[ $(git -C tui diff --summary) == ' mode change 100644 => 100755 packages/founder-act/src/main.ts' ]] && git -C tui diff --numstat | rg -qx '0[[:space:]]+0[[:space:]]+packages/founder-act/src/main.ts'; then git -C tui checkout -- packages/founder-act/src/main.ts fi git -C tui status -sb [[ -z $(git -C tui status --porcelain) ]] — 13:37  1 user, load averages: 2.48 2.54 2.70 — UTC date not logged to UTC date not logged — exit status 0

025-baseline-typecheck.log · SHA-256 ac89afc7e81ff3b6947156cb6e15ee3eb46b946b175395017cc04ad3a8011da1 — bunx tsc --noEmit — 13:37  up 6 days,  5:05, 1 user, load averages: 2.76 2.59 2.71 — Fri Nov 27 18:37:54 UTC 2026 to Fri Nov 27 18:37:58 UTC 2026 — exit status 0

026-suite-runtime.log · SHA-256 88c66db5be8d852be8bf7dd41a6aa1a0eb8eed75e830effee7d6ee5cfbf3c404 — Pinned Bun runtime check — 13:39  up 6 days,  5:07, 1 user, load averages: 2.48 2.53 2.67 — Fri Nov 27 18:39:28 UTC 2026 to Fri Nov 27 18:39:29 UTC 2026 — exit status 0

027-baseline-wait.log · SHA-256 4dffd18ee7885f28dcc502066dae49de78db9a8bd163dfe8628bde46139b47da — for ((sample=0; sample<=40; sample++)); do reading=$(uptime) || exit 1 date -u print -r -- "$reading" if print -r -- "$reading" | awk -F 'load averages?: *' 'NF==2 && $2 ~ /^[0-9]+[.][0-9]+/ && $2+0 < 2 {yes=1} END {exit !yes}'; then exit 0; fi (( sample == 40 )) || sleep 30 done exit 2 — 13:39  1 user, load averages: 2.39 2.51 2.66 — Fri Nov 27 18:39:37 UTC 2026 to Fri Nov 27 18:40:07 UTC 2026 — exit status 0

028-task-design.log · SHA-256 c3b188d41ff8ccddf0664b934df5d219a9173d4a4cc6761ff99843dc259ff080 — git -C tui grep -nE 'setTimeout|setInterval|clearTimeout|clearInterval|requestAnimationFrame' HEAD -- apps/madbridge/src/tui || [[ $? == 1 ]] git -C tui grep -nE 'getSnapshot|livenessWord|fencingToken|ownershipState|activeWriter' HEAD -- apps/madbridge/src/tui git -C tui show HEAD:packages/adapter-claude-code/src/live.ts | nl -ba git -C tui show HEAD:packages/adapter-madv-surface/src/live.ts | nl -ba git -C tui show HEAD:packages/broker/src/pty-host-supervisor.ts | nl -ba | sed -n '508,575p;935,947p;1084,1230p' — 13:39  1 user, load averages: 2.34 2.50 2.65 — UTC date not logged to UTC date not logged — exit status 0

029-handover.log · SHA-256 6814278faa2342610f6986b87439dd5364749aac41fc2bbe8f90602a973c5261 — git -C tui show HEAD:docs/decisions/DEC-20261123-01-madv-surface-admission-records-and-m1.md | sed -n '/^B17\./,/^B18\./p' git -C tui show HEAD:docs/decisions/DEC-20261127-01-m2-records-and-m3.md | sed -n '/^B12\./,/^B14\./p' git -C tui grep -nE 'handover|same read|partial|coalesc|one read' HEAD -- packages/adapter-madv-surface/test packages/adapter-claude-code/test test/phase3b/scenarios.ts test/phase3b/stand-in.ts git -C tui grep -nE 'onAttested|decoder.decode|tail.*slice' HEAD -- packages/adapter-madv-surface/src/index.ts — 13:40  1 user, load averages: 2.28 2.48 2.64 — UTC date not logged to UTC date not logged — exit status 0

030-reader-base.log · SHA-256 a8c7a828b861daa1e7c1f7d11649e12c288a1aca6dd90355bfb5111264dcc28b — git -C tui show HEAD:packages/broker/src/pty-host-supervisor.ts | nl -ba | sed -n '515,575p;581,725p' git -C tui show HEAD:packages/adapter-claude-code/test/live.test.ts | nl -ba | sed -n '100,125p' git -C tui show HEAD:packages/adapter-madv-surface/test/live.test.ts | nl -ba | sed -n '90,122p' git -C tui show HEAD:apps/madbridge/src/tui/keyboard-router.ts | nl -ba | sed -n '170,267p' git -C tui show HEAD:apps/madbridge/src/tui/keybindings.ts | rg -n 'return|enter|sequence|bytes' — 13:40  1 user, load averages: 1.93 2.40 2.61 — UTC date not logged to UTC date not logged — exit status 0

031-baseline-test.log · SHA-256 77576fb28d74bc68227619d41f2f69ce3deb4565fc7b7f4633ea5df75c229431 — bun test v1.4.2 (744846f84) — 13:40  up 6 days,  5:08, 1 user, load averages: 1.67 2.26 2.55 — Fri Nov 27 18:40:56 UTC 2026 to Fri Nov 27 18:45:35 UTC 2026 — exit status 0 — wait 027-baseline-wait.log

032-pane-design.log · SHA-256 aaba5060e42a3f21891120fc18dc576f9b1170fa971a138e0c93d2169215c294 — git -C tui show HEAD:apps/madbridge/src/tui/App.tsx | nl -ba git -C tui show HEAD:apps/madbridge/src/tui/components/DockStrip.tsx | nl -ba git -C tui show HEAD:apps/madbridge/src/tui/panes/ClaudePane.tsx | nl -ba git -C tui show HEAD:apps/madbridge/src/tui/panes/AntigravityPane.tsx | nl -ba git -C tui show HEAD:apps/madbridge/src/tui/hooks/useBrokerState.ts | nl -ba git -C tui show HEAD:apps/madbridge/src/tui/components/PaneTabs.tsx | nl -ba git -C tui show HEAD:apps/madbridge/src/tui/components/agent-identity.ts | nl -ba — 13:41  1 user, load averages: 1.82 2.26 2.54 — UTC date not logged to UTC date not logged — exit status 0

033-reader-coverage.log · SHA-256 efc3cb7645187de30408f28388f4509d4b43b99be9f5234eaf8951362f4d9368 — Full command in the source receipt — 13:41  1 user, load averages: 1.78 2.23 2.53 — UTC date not logged to UTC date not logged — exit status 0

034-broker-design.log · SHA-256 83d9a36fbeb201d2e89ba33515ff92ca95d3eabbfe410fba81f5704cd208a0ae — git -C tui show HEAD:packages/broker/src/pty-host-supervisor.ts | nl -ba | sed -n '310,417p;726,771p;1110,1217p' git -C tui show HEAD:packages/broker/src/in-process-client.ts | nl -ba | sed -n '181,245p;263,343p;382,464p' git -C tui show HEAD:packages/adapter-madv-surface/src/index.ts | nl -ba | sed -n '101,144p;184,217p' git -C tui grep -nE 'waitForSnapshotTick|mock.module|fakeTimers' HEAD -- test/phase3b/subscribe.test.ts packages/supervisor/src/snapshot-timer.ts — 13:41  1 user, load averages: 1.97 2.26 2.54 — UTC date not logged to UTC date not logged — exit status 0

035-separation-review.log · SHA-256 0ee7e4807ba7e128fc1131467db449b1eb3353c6eff8d3314f1150c6f201f05d — rg '^HEAD:(apps/[^/]+/src/|packages/[^/]+/src/).*(unsafeTestOnly|[A-Za-z]+ForTest)' logs/016-imports.log git -C tui grep -n 'host_unavailable' HEAD -- packages/broker/src/client.ts git -C tui grep -nE 'AntigravityPane|ANTIGRAVITY|AGY' HEAD -- '*.test.ts' '*.test.tsx' | cut -d: -f2 | sort -u git -C tui show HEAD:docs/decisions/DEC-20261023-01-standing-build-rules.md | sed -n '/## Part B/,/## Part C/p' git -C tui show HEAD:docs/decisions/DEC-20261115-02-addendum-3-phase-1-record-check.md | sed -n '/^B4\./,/^B5\./p' — 13:41  1 user, load averages: 2.20 2.30 2.54 — UTC date not logged to UTC date not logged — exit status 0

036-existing-readers.log · SHA-256 27ef1c010d9c2b3a9641a57ddc3b86ba76272d2b588e92f0fa5ad242818689a4 — Full command in the source receipt — 13:42  1 user, load averages: 2.58 2.43 2.58 — UTC date not logged to UTC date not logged — exit status 1

037-fixture-design.log · SHA-256 5e971d5c5604c27ad2ba4997518bd899f4d70b3886fc75a517fe85bccb428b7f — git -C tui show HEAD:packages/broker/src/in-process-client.ts | nl -ba | sed -n '59,87p;183,302p' git -C tui show HEAD:test/phase3b/end-stand-in.ts | nl -ba git -C tui show HEAD:test/phase3b/stand-in.ts | nl -ba git -C tui show HEAD:test/phase3b/snapshot-input.ts | nl -ba git -C tui show HEAD:docs/decisions/DEC-20261108-03-phase-3b-h1.md | sed -n '/^B10\./,/^B11\./p' git -C tui show HEAD:docs/decisions/DEC-20261108-04-phase-3b-standing-commission.md | sed -n '/^C4\./,/^C5\./p' — 13:42  1 user, load averages: 2.56 2.43 2.58 — UTC date not logged to UTC date not logged — exit status 0

038-work-folder.log · SHA-256 826fdf850f1a6a0abf24ca19644823a2859cb5612f9e34cf7ff9fc30f9412824 — mktemp -d /private/tmp/m3-build.XXXXXXXX — 13:43  1 user, load averages: 3.21 2.59 2.63 — UTC date not logged to UTC date not logged — exit status 0

039-teardown-sizing.log · SHA-256 e2c29422b6d82639dd3bab0ed3b4bbaef9d40891841c745ee39177739aeee9fb — git -C tui show HEAD:packages/supervisor/src/build.ts | nl -ba | sed -n '285,393p;681,714p' git -C tui show HEAD:packages/broker/src/runtime-broker.ts | rg -n -A55 'async interrupt\(' git -C tui grep -nE 'pty_resize|input frame|250 ms|500 ms' HEAD -- docs/superpowers/specs/2026-08-12-phase-3a-runtime-foundation-design.md | tail -29 rg -n 'onSizeChange|onResize' tui/node_modules/@opentui/core --type ts | head -35 — 13:43  1 user, load averages: 3.55 2.72 2.68 — UTC date not logged to UTC date not logged — exit status 0

040-focus-expectations.log · SHA-256 a1b9446ceb1c1e7d049f537ce97eae5bb58aa8f414e3f5bab6712e8be761240f — git -C tui grep -inE '"antigravity"|ANTIGRAVITY|\bAGY\b' HEAD -- 'apps/madbridge/test/*.ts' 'apps/madbridge/test/*.tsx' | rg -i 'focus|statusbar|expect.*(agy|antigravity)|pane' | cut -c1-245 — 13:43  1 user, load averages: 3.72 2.80 2.70 — UTC date not logged to UTC date not logged — exit status 0

041-plan-clauses.log · SHA-256 37501c75a8793cb80fea8ce90b859c1eea7ec2692d3c64186992ccfd5941f6e0 — Full command in the source receipt — 13:44  1 user, load averages: 3.11 2.72 2.67 — UTC date not logged to UTC date not logged — exit status 1

042-admission-rules.log · SHA-256 94493b8879a7f0ac19ced7784e6b968876b1bdd4e4b7022c56ead1c53eccb21d — git -C tui show HEAD:test/phase3a/architecture-phase3a.test.ts | nl -ba | sed -n '1730,1805p' git -C tui show HEAD:packages/adapter-madv-surface/src/index.ts | sed -n '1,65p' git -C tui show HEAD:docs/superpowers/specs/2026-09-19-phase-3b-live-tui-integration-design.md | sed -n '290,316p' git -C tui show HEAD:docs/decisions/DEC-20261108-04-phase-3b-standing-commission.md | rg -n -C 2 'M3|## Part D' git -C tui show HEAD:test/phase3b/subscribe.test.ts | nl -ba — 13:44  1 user, load averages: 3.01 2.71 2.67 — UTC date not logged to UTC date not logged — exit status 0

043-relative-imports.log · SHA-256 669eb2b3f49cd89fd07bc5d85be779d2895f728398829155170a3ea341aae424 — Full command in the source receipt — 13:45  1 user, load averages: 2.30 2.58 2.63 — UTC date not logged to UTC date not logged — exit status 0

044-presentation-rules.log · SHA-256 33b4905fd7af2d942404a1d9b7353a39d8ce98e973374d8b46527859ea6cb3d0 — git -C tui grep -nE 'Antigravity|ANTIGRAVITY|antigravity|AGY' HEAD -- 'apps/madbridge/test/*seats*' 'test/phase3a/*test.ts' | rg -n -i 'focus|pane|stage|dock|\.tsx' | head -80 git -C tui grep -nE 'Antigravity|AGY' HEAD -- apps/madbridge/src/tui/main.tsx apps/madbridge/src/tui/components/PaneTabs.tsx git -C tui show HEAD:packages/supervisor/src/snapshot-timer.ts | nl -ba git -C tui show HEAD:docs/decisions/DEC-20261108-03-addendum-11-governed-build.md | rg -n -A4 '^B[1-4]\.' — 13:45  1 user, load averages: 2.41 2.59 2.63 — UTC date not logged to UTC date not logged — exit status 0

045-base-list.log · SHA-256 97b0a672be6ef2657f92aa750eb8075bcf76167e0c7d562bd08763b211172a1a — awk '/^[^[:space:]].*\.(test|spec)\.[cm]?[jt]sx?:$/ {file=substr($0,1,length($0)-1); next} /^\((pass|fail|skip|todo)\) / {if (!file) exit 1; result=$1; name=substr($0,length(result)+2); sub(/ \[[0-9.,]+(ms|s)\]$/, "", name); print file "\t" result "\t" name; seen[file]=1; n++} END {files=0; for (f in seen) files++; if(n!=2139 || files!=168) exit 1}' logs/031-baseline-test.log — 13:45  1 user, load averages: 2.63 2.64 2.65 — UTC date not logged to UTC date not logged — exit status 0

046-log-helper.log · SHA-256 656045d7bbed052b842ba0e8103ac980c0087b9b63fe78314bf133a578e9fa8d — cat > /private/tmp/m3-build.U6WP3RU0/log.zsh <<'SCRIPT' logrun() { local log_path="/Users/michaeldaley/builds/m3-r1/logs/$1.log" shift [[ ! -e $log_path ]] || return 125 ( set -o pipefail { print -r -- "${(q-)@}" uptime date -u "$@" local result=$? date -u print -r -- "exit status $result" exit $result } 2>&1 | tee "$log_path" local result=$? shasum -a 256 "$log_path" exit $result ) } SCRIPT shasum -a 256 /private/tmp/m3-build.U6WP3RU0/log.zsh git -C tui status -sb — 13:46  1 user, load averages: 1.95 2.45 2.58 — UTC date not logged to UTC date not logged — exit status 0

047-base-test-sites.log · SHA-256 7ce6f643439ab6e108f649fb20f7b66bc765661697e6ec1edd7024f089cb2988 — Full command in the source receipt — 13:46  1 user, load averages: 2.09 2.42 2.56 — UTC date not logged to UTC date not logged — exit status 0

048-opening-writer.log · SHA-256 d288ac0423d32f0e39c46ea10ac40fa358ba42ac644b19a8f973c3116fafd448 — Create the opening build-log writer at /private/tmp/m3-build.U6WP3RU0/open-log.py — 13:48  1 user, load averages: 3.11 2.67 2.64 — UTC date not logged to UTC date not logged — exit status 0

049-opening.log · SHA-256 2afd246416347aad78dcd48e3f14c4c4dd51ec4ba3df1cfae10d508624caba12 — python3 /private/tmp/m3-build.U6WP3RU0/open-log.py — 13:48  1 user, load averages: 2.94 2.65 2.63 — Fri Nov 27 18:48:51 UTC 2026 to Fri Nov 27 18:48:52 UTC 2026 — exit status 0

050-message-files.log · SHA-256 95ccce011ef363ca32b2e73f8dddbf3e62459aef0607c9e168d8d4b848fe20ff — Write the commit-message checker and opening message — 13:49  1 user, load averages: 2.43 2.55 2.59 — UTC date not logged to UTC date not logged — exit status 0

051-opening-check.log · SHA-256 69666a5741e0e0ba95e88fc838573252aaf2f7a766336b3d3986c5d2d3aab151 — zsh /private/tmp/m3-build.U6WP3RU0/check-message.zsh /private/tmp/m3-build.U6WP3RU0/message-1 — 13:49  1 user, load averages: 2.24 2.51 2.58 — Fri Nov 27 18:49:10 UTC 2026 to Fri Nov 27 18:49:11 UTC 2026 — exit status 0

052-opening-stage.log · SHA-256 4c41ff34f9c3987e5b3b1ff1bc5022c110ea24609b7b49409671c0b2c331544f — git -C tui add docs/verification/phase-3b-m3-build-log.md — 13:49  1 user, load averages: 2.06 2.46 2.56 — Fri Nov 27 18:49:14 UTC 2026 to Fri Nov 27 18:49:14 UTC 2026 — exit status 0

053-opening-staged.log · SHA-256 a262f7dee597363be7e45b874e85d118fbb572732f0a02fe7fd4d67e5f4be9e9 — git -C tui diff --cached --check — 13:49  1 user, load averages: 2.06 2.46 2.56 — Fri Nov 27 18:49:14 UTC 2026 to Fri Nov 27 18:49:14 UTC 2026 — exit status 0

054-opening-content.log · SHA-256 c4d7f94e2c3d3c844bd2cd332a2110cdb91c07b17921cbea0b4f1f299b4915a1 — check_opening — 13:49  1 user, load averages: 2.06 2.45 2.55 — Fri Nov 27 18:49:24 UTC 2026 to Fri Nov 27 18:49:24 UTC 2026 — exit status 0

055-opening-commit.log · SHA-256 427ab5ccd93eb72b6afc1969b19ea4154a38998a2975d093ff8efc644502a9d6 — git -C tui commit -F /private/tmp/m3-build.U6WP3RU0/message-1 — 13:49  1 user, load averages: 2.06 2.45 2.55 — Fri Nov 27 18:49:24 UTC 2026 to Fri Nov 27 18:49:24 UTC 2026 — exit status 0

056-opening-head.log · SHA-256 13fc06947cd02abe012e7a236b08b2f8b2fc4cccd6f0518b077b184667b71598 — git -C tui log -1 '--format=%H %P %s' — 13:49  1 user, load averages: 2.06 2.45 2.55 — Fri Nov 27 18:49:24 UTC 2026 to Fri Nov 27 18:49:24 UTC 2026 — exit status 0

057-broker-index.log · SHA-256 de0a146af2696dde2c9e581b29301f2dce9ffa470ca276956978f231b1bc650f — git -C tui show HEAD:packages/broker/src/index.ts — 13:49  1 user, load averages: 2.06 2.44 2.55 — Fri Nov 27 18:49:30 UTC 2026 to Fri Nov 27 18:49:30 UTC 2026 — exit status 0

058-producer-imports.log · SHA-256 e9063578139a32dce6975425a40e89b0c4df54894aaade03cc7f036c119f17ca — git -C tui grep -nE 'in-process-client|InProcessBrokerClient|OutputFrame|createInProcessBrokerClient' HEAD -- packages/supervisor/src/build.ts — 13:49  1 user, load averages: 2.06 2.44 2.55 — Fri Nov 27 18:49:30 UTC 2026 to Fri Nov 27 18:49:30 UTC 2026 — exit status 0

059-stand-in-installer.log · SHA-256 fa23df29c222d4f342fd7dfc88ce2ff87e3111ebafebbcc6cc4c13455c7833a9 — git -C tui show HEAD:test/phase3b/scenarios.ts — 13:49  1 user, load averages: 2.06 2.44 2.55 — Fri Nov 27 18:49:30 UTC 2026 to Fri Nov 27 18:49:30 UTC 2026 — exit status 0

060-client-export-tests.log · SHA-256 987350ad39aefeaaec1cf11742860982d2375b91aa6eba7c2e6b7ebea15b5a35 — git -C tui grep -nE 'Object.keys\(.*(Module|module|inProcess|client|Client)|in-process-client.*export|export.*in-process-client|createInProcessBrokerClient.length' HEAD -- 'packages/broker/test/*.ts' 'test/**/*.ts' — 13:49  1 user, load averages: 1.97 2.42 2.54 — Fri Nov 27 18:49:36 UTC 2026 to Fri Nov 27 18:49:36 UTC 2026 — exit status 0

061-output-producer.log · SHA-256 8a8eb5b90bbe50d3033a8d127dcf5863eaeffc734a40fea73ce8ec4df074319d — python3 /private/tmp/m3-build.U6WP3RU0/r1.py — 13:50  1 user, load averages: 1.67 2.27 2.48 — Fri Nov 27 18:50:21 UTC 2026 to Fri Nov 27 18:50:21 UTC 2026 — exit status 0

062-madv-events.log · SHA-256 bd42b37cb38593ea835339aacfae4341e523de7204c5d0d3a0aace67788f9119 — sed -n 134,184p tui/packages/adapter-madv-surface/src/index.ts — 13:50  1 user, load averages: 1.49 2.21 2.45 — Fri Nov 27 18:50:33 UTC 2026 to Fri Nov 27 18:50:33 UTC 2026 — exit status 0

063-pair-admission.log · SHA-256 0ccae8e5a80a7c3cb4ab39b76877fc09b73efeab9538349c72841744fc37f603 — git -C tui grep -n -E 'initial.writer|writer.*builder' HEAD -- packages/policy/src packages/supervisor/src/preflight.ts packages/protocol/src — 13:50  1 user, load averages: 1.49 2.21 2.45 — Fri Nov 27 18:50:33 UTC 2026 to Fri Nov 27 18:50:33 UTC 2026 — exit status 0

064-producer-tests.log · SHA-256 698a2b68bbef4ce48b54521cbbe3a9a0b5aba62ba823203c9b458c2f67dcb839 — Write the R1 transport stand-in, fixture, producer and separation tests — 13:51  1 user, load averages: 1.34 2.00 2.36 — Fri Nov 27 18:51:30 UTC 2026 to Fri Nov 27 18:51:30 UTC 2026 — exit status 0

065-r1-runtime.log · SHA-256 472dc749d3378d0b26e3dc96af7ed9ee719548be27af68946a99c146019fe938 — Pinned Bun runtime check — 13:51  up 6 days,  5:19, 1 user, load averages: 1.66 2.05 2.37 — Fri Nov 27 18:51:46 UTC 2026 to Fri Nov 27 18:51:47 UTC 2026 — exit status 0

066-wait-script.log · SHA-256 66e65297fb31ac571a36c605b58e4aed39b138f9aec04a52367bd3c50e5dde6d — write_quiet — 13:51  1 user, load averages: 1.62 2.03 2.36 — Fri Nov 27 18:51:56 UTC 2026 to Fri Nov 27 18:51:56 UTC 2026 — exit status 0

067-r1-wait.log · SHA-256 932cefa0809b80cb5ea2544c2070e221b629131280c89f4a1fe34338fc1bb997 — zsh /private/tmp/m3-build.U6WP3RU0/quiet.zsh — 13:51  1 user, load averages: 1.62 2.03 2.36 — Fri Nov 27 18:51:56 UTC 2026 to Fri Nov 27 18:51:56 UTC 2026 — exit status 0

068-r1-tests.log · SHA-256 c27563568e767105275168e137455b1671f51b67d606bcac6b9e3e95883d23c4 — bun test v1.4.2 (744846f84) — 13:52  up 6 days,  5:19, 1 user, load averages: 1.37 1.96 2.33 — Fri Nov 27 18:52:07 UTC 2026 to Fri Nov 27 18:52:09 UTC 2026 — exit status 0 — wait 067-r1-wait.log

069-r1-message.log · SHA-256 0229f65233f618b87469bac81151364368aad6936799819c17abdb2430bdfcaa — r1_message — 13:52  1 user, load averages: 1.31 1.90 2.30 — Fri Nov 27 18:52:30 UTC 2026 to Fri Nov 27 18:52:30 UTC 2026 — exit status 0

070-r1-width.log · SHA-256 753ceb54338bc5bde03e331d83856744f7f65e4910584455d16a1366e2f3b397 — zsh /private/tmp/m3-build.U6WP3RU0/check-message.zsh /private/tmp/m3-build.U6WP3RU0/message-2 — 13:52  1 user, load averages: 1.31 1.90 2.30 — Fri Nov 27 18:52:30 UTC 2026 to Fri Nov 27 18:52:30 UTC 2026 — exit status 0

071-r1-stage.log · SHA-256 94fba758ea867c0e149372a6db233eb9781352d0c4dd808639273478f689fc1e — git -C tui add packages/adapter-claude-code/src/live.ts packages/adapter-madv-surface/src/live.ts packages/broker/src/in-process-client.ts packages/supervisor/src/build.ts test/phase3a/harness-separation.test.ts test/phase3b/m3-separation.test.ts test/phase3b/producer.test.ts test/phase3b/transport-stand-in.ts test/phase3b/transport.ts — 13:52  1 user, load averages: 1.31 1.90 2.30 — Fri Nov 27 18:52:30 UTC 2026 to Fri Nov 27 18:52:30 UTC 2026 — exit status 0

072-r1-check.log · SHA-256 aad655ed6ce6c46b6c979ecc5afffe5f221de6751d2ba8190645c5463881efaa — git -C tui diff --cached --check — 13:52  1 user, load averages: 1.31 1.90 2.30 — Fri Nov 27 18:52:30 UTC 2026 to Fri Nov 27 18:52:30 UTC 2026 — exit status 0

073-r1-pin.log · SHA-256 81ecc9959c732120b97926cbccb07298f020e64c8247148fddfbf4e507c31210 — git -C tui diff --cached -- test/phase3a/harness-separation.test.ts — 13:52  1 user, load averages: 1.31 1.90 2.30 — Fri Nov 27 18:52:30 UTC 2026 to Fri Nov 27 18:52:30 UTC 2026 — exit status 0

074-r1-content.log · SHA-256 25f740d91fdf6d2cb7814b3b74dd3f27d64ea4b7c5de164ce2dba3c438a9ab27 — staged_check — 13:52  1 user, load averages: 1.67 1.95 2.31 — Fri Nov 27 18:52:44 UTC 2026 to Fri Nov 27 18:52:44 UTC 2026 — exit status 0

075-r1-commit.log · SHA-256 28f904c66be168f63387751fab9e2e05fb30e6cfba8a2449c9b429d26a3556d6 — git -C tui commit -F /private/tmp/m3-build.U6WP3RU0/message-2 — 13:52  1 user, load averages: 1.67 1.95 2.31 — Fri Nov 27 18:52:44 UTC 2026 to Fri Nov 27 18:52:45 UTC 2026 — exit status 0

076-r1-head.log · SHA-256 567d0dbe95b68ae8cc9492fc7a69158c28092d9c7b954140bda5ee84e8cc8436 — git -C tui log -1 '--format=%H %P %s' — 13:52  1 user, load averages: 1.67 1.95 2.31 — Fri Nov 27 18:52:45 UTC 2026 to Fri Nov 27 18:52:45 UTC 2026 — exit status 0

077-break-tools.log · SHA-256 8232094102d2015439911c8ea40dc3f6869f481fda2e9c39cfe4dd3e08289b57 — create_mutation_helpers — 13:52  1 user, load averages: 1.49 1.91 2.29 — Fri Nov 27 18:52:57 UTC 2026 to Fri Nov 27 18:52:57 UTC 2026 — exit status 0

078-zero-runtime.log · SHA-256 91b8ec451a99b8d44fedb5fd662532b0f5d04489ab1f772261dde5833a58018a — Pinned Bun runtime check — 13:53  up 6 days,  5:21, 1 user, load averages: 1.59 1.87 2.26 — Fri Nov 27 18:53:30 UTC 2026 to Fri Nov 27 18:53:31 UTC 2026 — exit status 0

079-zero-edit.log · SHA-256 c0bc1cdf90ed679d2f65b3ff1b5d422172cca7637fe4af695eb998c677573015 — python3 /private/tmp/m3-build.U6WP3RU0/mutation.py packages/supervisor/src/build.ts 'let nextOutputSeq = 1;' 'let nextOutputSeq = 0;' — 13:53  1 user, load averages: 1.59 1.87 2.26 — Fri Nov 27 18:53:31 UTC 2026 to Fri Nov 27 18:53:31 UTC 2026 — exit status 0

080-zero-diff.log · SHA-256 c8b45b103f672e1379b33ab7edef60eb2812f4704df13d6f8540a9e3a721e197 — git -C tui diff -- packages/supervisor/src/build.ts — 13:53  1 user, load averages: 1.59 1.87 2.26 — Fri Nov 27 18:53:31 UTC 2026 to Fri Nov 27 18:53:31 UTC 2026 — exit status 0

081-zero-wait.log · SHA-256 ee709c360dfdefef377c120176e215c0ff218ab5bda8a2d0f52db8320f73a59c — zsh /private/tmp/m3-build.U6WP3RU0/quiet.zsh — 13:53  1 user, load averages: 1.59 1.87 2.26 — Fri Nov 27 18:53:31 UTC 2026 to Fri Nov 27 18:53:31 UTC 2026 — exit status 0

082-zero-test.log · SHA-256 b3c49eeec18626a1cb588ff6237744d56f90e9b9faa64b5badcb653d49b630fc — bun test v1.4.2 (744846f84) — 13:53  up 6 days,  5:21, 1 user, load averages: 1.59 1.87 2.26 — Fri Nov 27 18:53:33 UTC 2026 to Fri Nov 27 18:53:38 UTC 2026 — exit status 1 — wait 081-zero-wait.log

083-zero-restore.log · SHA-256 a67dd77acb55bce28b6e2a43418547bc4b90331c0d2bae12191883e8c6c92f3f — zsh /private/tmp/m3-build.U6WP3RU0/restore.zsh packages/supervisor/src/build.ts — 13:53  1 user, load averages: 1.70 1.89 2.26 — Fri Nov 27 18:53:34 UTC 2026 to Fri Nov 27 18:53:34 UTC 2026 — exit status 0

084-zero-review.log · SHA-256 80328590a75db8c6b536f64f7c90681c19d70ba6c05fb862a0e942133316c0a7 — bun test v1.4.2 (744846f84) — 13:54  1 user, load averages: 1.70 1.87 2.23 — Fri Nov 27 18:54:23 UTC 2026 to Fri Nov 27 18:54:23 UTC 2026 — exit status 0 — wait 081-zero-wait.log

085-zero-runtime.log · SHA-256 0d99150533c8cea8e841472380e9c55340843623be5853220ff942b68dab44dc — Pinned Bun runtime check — 13:54  up 6 days,  5:22, 1 user, load averages: 2.30 1.99 2.26 — Fri Nov 27 18:54:55 UTC 2026 to Fri Nov 27 18:54:56 UTC 2026 — exit status 0

086-zero-edit.log · SHA-256 d7d7320571455fff89acc5ea93642335d14ce074bc96b14089694b02caf0a433 — python3 /private/tmp/m3-build.U6WP3RU0/mutation.py packages/supervisor/src/build.ts 'let nextOutputSeq = 1;' 'let nextOutputSeq = 0;' — 13:54  1 user, load averages: 2.30 1.99 2.26 — Fri Nov 27 18:54:56 UTC 2026 to Fri Nov 27 18:54:56 UTC 2026 — exit status 0

087-zero-diff.log · SHA-256 14db4f0b7f83ab55531a3e91d1836a7f4352f486c3f43808977eeaefb4f8322e — git -C tui diff -- packages/supervisor/src/build.ts — 13:54  1 user, load averages: 2.30 1.99 2.26 — Fri Nov 27 18:54:56 UTC 2026 to Fri Nov 27 18:54:56 UTC 2026 — exit status 0

088-zero-wait.log · SHA-256 181023fb8ad8c5476a28c5a32f35f2c8f43e7b77ddc7b651601a07af9d1350e7 — zsh /private/tmp/m3-build.U6WP3RU0/quiet.zsh — 13:54  1 user, load averages: 2.30 1.99 2.26 — Fri Nov 27 18:54:56 UTC 2026 to Fri Nov 27 18:55:26 UTC 2026 — exit status 0

089-zero-test.log · SHA-256 b8334aae815412937e6ca5e0630e7bfbf31895effb62738ea1ac7864c7b51135 — bun test v1.4.2 (744846f84) — 13:55  up 6 days,  5:23, 1 user, load averages: 1.71 1.88 2.21 — Fri Nov 27 18:55:40 UTC 2026 to Fri Nov 27 18:55:45 UTC 2026 — exit status 1 — wait 088-zero-wait.log

090-zero-restore.log · SHA-256 3a6579b3981e8b7895f085e3cba12ffc94d40a96658c06b812583f179889025f — zsh /private/tmp/m3-build.U6WP3RU0/restore.zsh packages/supervisor/src/build.ts — 13:55  1 user, load averages: 1.65 1.87 2.20 — Fri Nov 27 18:55:46 UTC 2026 to Fri Nov 27 18:55:46 UTC 2026 — exit status 0

091-pre-runtime.log · SHA-256 cafc77525fec8b61133bfd0ef847f05172d5f0e1207663b0bed3324ff48f51f2 — Pinned Bun runtime check — 13:55  up 6 days,  5:23, 1 user, load averages: 1.65 1.87 2.20 — Fri Nov 27 18:55:47 UTC 2026 to Fri Nov 27 18:55:48 UTC 2026 — exit status 0

092-pre-edit.log · SHA-256 8876d1dcc7290e267b6b2aa53a5dc7f0553e3a7fea5a6df82012216e8d27411b — python3 /private/tmp/m3-build.U6WP3RU0/mutation.py packages/adapter-claude-code/src/live.ts 'const monitored = reader.complete;' 'const monitored = true;' — 13:55  1 user, load averages: 1.65 1.87 2.20 — Fri Nov 27 18:55:48 UTC 2026 to Fri Nov 27 18:55:48 UTC 2026 — exit status 0

093-pre-diff.log · SHA-256 c891dec1203d950633db90d3a1013029d36edc358232b9d58e114159db958f8e — git -C tui diff -- packages/adapter-claude-code/src/live.ts — 13:55  1 user, load averages: 1.65 1.87 2.20 — Fri Nov 27 18:55:48 UTC 2026 to Fri Nov 27 18:55:48 UTC 2026 — exit status 0

094-pre-wait.log · SHA-256 391605c521dfacb5f845b0575fac1d296a13931b2d5da7219206230ed14b95cc — zsh /private/tmp/m3-build.U6WP3RU0/quiet.zsh — 13:55  1 user, load averages: 1.65 1.87 2.20 — Fri Nov 27 18:55:48 UTC 2026 to Fri Nov 27 18:55:48 UTC 2026 — exit status 0

095-pre-test.log · SHA-256 ce4beec7fac1eb89eafdec212624c402628871b1215068102ec547870c0fb7bd — bun test v1.4.2 (744846f84) — 13:57  up 6 days,  5:25, 1 user, load averages: 1.24 1.66 2.07 — Fri Nov 27 18:57:35 UTC 2026 to Fri Nov 27 18:57:37 UTC 2026 — exit status 1 — wait 094-pre-wait.log

096-pre-restore.log · SHA-256 9ab7b605a320e6849dcbfeeae581033ab76effe4572a17cd5271c146966c7d15 — zsh /private/tmp/m3-build.U6WP3RU0/restore.zsh packages/adapter-claude-code/src/live.ts — 13:57  1 user, load averages: 1.24 1.66 2.07 — Fri Nov 27 18:57:37 UTC 2026 to Fri Nov 27 18:57:37 UTC 2026 — exit status 0

097-gap-runtime.log · SHA-256 5040fa0f51a478e28ad0e26d3999f78ffd294094883dc575a82013b99772d187 — Pinned Bun runtime check — 13:57  up 6 days,  5:25, 1 user, load averages: 1.24 1.66 2.07 — Fri Nov 27 18:57:38 UTC 2026 to Fri Nov 27 18:57:39 UTC 2026 — exit status 0

098-gap-edit.log · SHA-256 6b8267c0a272afd6ba1629b0d637f28be2a7954fe3fc7ef2f2254dea8c5d49dc — python3 /private/tmp/m3-build.U6WP3RU0/mutation.py packages/broker/src/in-process-client.ts 'if (violation !== null) await raise(violation);' 'if (violation !== null) return;' — 13:57  1 user, load averages: 1.24 1.66 2.07 — Fri Nov 27 18:57:39 UTC 2026 to Fri Nov 27 18:57:39 UTC 2026 — exit status 0

099-gap-diff.log · SHA-256 25b70a115b68c84f08f9a3037cd6a56d311c7325eacb64c1cb4072a0d9d700e0 — git -C tui diff -- packages/broker/src/in-process-client.ts — 13:57  1 user, load averages: 1.24 1.66 2.07 — Fri Nov 27 18:57:39 UTC 2026 to Fri Nov 27 18:57:39 UTC 2026 — exit status 0

100-gap-wait.log · SHA-256 289c2d084d66caf6066671cc7b3a3994a714cab44260c0c4ed1275996d1a12f8 — zsh /private/tmp/m3-build.U6WP3RU0/quiet.zsh — 13:57  1 user, load averages: 1.62 1.73 2.10 — Fri Nov 27 18:57:39 UTC 2026 to Fri Nov 27 18:57:39 UTC 2026 — exit status 0

101-gap-test.log · SHA-256 7ab11023025d338b77c4a06987716f522b6404460f540bc0aabc4bfac14f9032 — bun test v1.4.2 (744846f84) — 13:58  up 6 days,  5:25, 1 user, load averages: 2.79 1.99 2.17 — Fri Nov 27 18:58:20 UTC 2026 to Fri Nov 27 18:58:21 UTC 2026 — exit status 1 — wait 100-gap-wait.log

102-gap-restore.log · SHA-256 aa771ddd6bac7f511cc75f16e025837c911fc5271eefd4d1f1e45c1ec6f4a58a — zsh /private/tmp/m3-build.U6WP3RU0/restore.zsh packages/broker/src/in-process-client.ts — 13:58  1 user, load averages: 2.79 1.99 2.17 — Fri Nov 27 18:58:21 UTC 2026 to Fri Nov 27 18:58:21 UTC 2026 — exit status 0

103-seam-runtime.log · SHA-256 ac2534689a0e7469e28dba45d0e2c635801853ae40a000a8bb2ea538a204c5be — Pinned Bun runtime check — 14:00  up 6 days,  5:28, 1 user, load averages: 2.35 2.21 2.24 — Fri Nov 27 19:00:47 UTC 2026 to Fri Nov 27 19:00:47 UTC 2026 — exit status 0

104-seam-edit.log · SHA-256 7384d3b9f3b1cf141be249968c667f2e4c6909b0351bffcab0c6e450c1eb40bc — python3 /private/tmp/m3-build.U6WP3RU0/mutation.py packages/supervisor/src/build.ts '  createInProcessBrokerClient,' '  unsafeTestOnlyIngestOutputFrame, createInProcessBrokerClient,' — 14:00  1 user, load averages: 2.35 2.21 2.24 — Fri Nov 27 19:00:47 UTC 2026 to Fri Nov 27 19:00:47 UTC 2026 — exit status 0

105-seam-diff.log · SHA-256 4c2946e5edc0a304e586b998214374633285495e44a5f9b93278bd5584163724 — git -C tui diff -- packages/supervisor/src/build.ts — 14:00  1 user, load averages: 2.35 2.21 2.24 — Fri Nov 27 19:00:47 UTC 2026 to Fri Nov 27 19:00:47 UTC 2026 — exit status 0

106-seam-wait.log · SHA-256 4941528c18fb59d2319c709f67b24037af683c6f86e8245cda831adcacd23229 — zsh /private/tmp/m3-build.U6WP3RU0/quiet.zsh — 14:00  1 user, load averages: 2.35 2.21 2.24 — Fri Nov 27 19:00:47 UTC 2026 to Fri Nov 27 19:01:47 UTC 2026 — exit status 0

107-seam-test.log · SHA-256 7e09fc99b494afa88b42b1c2bf59b95a975736bd0996fc9fe2d16cb9baf9bbf2 — bun test v1.4.2 (744846f84) — 14:01  up 6 days,  5:29, 1 user, load averages: 1.91 2.12 2.20 — Fri Nov 27 19:01:59 UTC 2026 to Fri Nov 27 19:01:59 UTC 2026 — exit status 1 — wait 106-seam-wait.log

108-seam-restore.log · SHA-256 625998d27015b949e21f3772aa0cf9c5cf6b980eb66b354b0e90c7ce3b5a0bc1 — zsh /private/tmp/m3-build.U6WP3RU0/restore.zsh packages/supervisor/src/build.ts — 14:01  1 user, load averages: 1.91 2.12 2.20 — Fri Nov 27 19:01:59 UTC 2026 to Fri Nov 27 19:01:59 UTC 2026 — exit status 0

109-dock-base.log · SHA-256 c4efff7d0f02850c76cf180be15293c1779f93e3a61779581531751c1db85c29 — sed -n 18,150p tui/apps/madbridge/src/tui/components/DockStrip.tsx — 14:02  1 user, load averages: 1.93 2.11 2.19 — Fri Nov 27 19:02:08 UTC 2026 to Fri Nov 27 19:02:08 UTC 2026 — exit status 0

110-app-integration.log · SHA-256 9eee6e62358039a1687d58f92b1aa1bd7b8db6695fc68c46fb613a9678bceee8 — sed -n 23,165p tui/apps/madbridge/src/tui/App.tsx — 14:02  1 user, load averages: 1.93 2.11 2.19 — Fri Nov 27 19:02:08 UTC 2026 to Fri Nov 27 19:02:08 UTC 2026 — exit status 0

111-key-test-base.log · SHA-256 4be9717e8e7210f8870408ca17b44dbd919bbc4bc9e8a4dd674f5c2630180e1e — sed -n 110,176p tui/apps/madbridge/test/tui-writers-stage.test.tsx — 14:02  1 user, load averages: 1.93 2.11 2.19 — Fri Nov 27 19:02:08 UTC 2026 to Fri Nov 27 19:02:08 UTC 2026 — exit status 0

112-retention.log · SHA-256 cfa4b8001cd9d3c5be2103f51d2ab2d366e3047fc931931101c2fce461f3500e — write_retention — 14:02  1 user, load averages: 2.04 2.11 2.19 — Fri Nov 27 19:02:45 UTC 2026 to Fri Nov 27 19:02:45 UTC 2026 — exit status 0

113-r2-state.log · SHA-256 83944a36a891da3c495c504c3f0f52267ec5200b2eef49f1c4ba051642f1d5d5 — inspect_r2 — 14:04  1 user, load averages: 1.15 1.79 2.05 — Fri Nov 27 19:04:44 UTC 2026 to Fri Nov 27 19:04:44 UTC 2026 — exit status 0

114-cli-reachability.log · SHA-256 216763ea2495f951e9cbe6c644446029ebd661a3dc0a4f5e38b02f8657551dbe — reachability — 14:04  1 user, load averages: 1.12 1.76 2.04 — Fri Nov 27 19:04:52 UTC 2026 to Fri Nov 27 19:04:52 UTC 2026 — exit status 0

115-fixtures.log · SHA-256 5988fc5bf0024c6a1aac416becaab22c62707e1e951053048d13218b01e97074 — inspect_paths — 14:04  1 user, load averages: 1.11 1.75 2.03 — Fri Nov 27 19:04:58 UTC 2026 to Fri Nov 27 19:04:58 UTC 2026 — exit status 0

116-render-contract.log · SHA-256 b33b2764cadd49fb6361a28db2740e49562665757f0ccdbb6d37dca910372a6a — inspect_render — 14:05  1 user, load averages: 1.09 1.72 2.02 — Fri Nov 27 19:05:05 UTC 2026 to Fri Nov 27 19:05:05 UTC 2026 — exit status 0

117-r2-types.log · SHA-256 3e488f8a7890e95b849178ed99385893d81a6e49aa4941ca89b6b0f59bed40c7 — r2_needs — 14:05  1 user, load averages: 1.00 1.69 2.00 — Fri Nov 27 19:05:11 UTC 2026 to Fri Nov 27 19:05:11 UTC 2026 — exit status 0

118-separation-contract.log · SHA-256 6d546b1fa640da7bb928dab21479b5cc8f7a707475598b9ccdf8cea76cc78a33 — r2_shapes — 14:05  1 user, load averages: 0.92 1.67 1.99 — Fri Nov 27 19:05:18 UTC 2026 to Fri Nov 27 19:05:18 UTC 2026 — exit status 0

119-task-detail.log · SHA-256 c6a7afa79c0987f6b26b05231504bea58003f415f09595fecdb4cabba10fce9e — r2_result_type — 14:05  1 user, load averages: 0.93 1.66 1.99 — Fri Nov 27 19:05:23 UTC 2026 to Fri Nov 27 19:05:23 UTC 2026 — exit status 0

120-scope-tail.log · SHA-256 9e0543d0370f971bc250a0b18ecf205fa87bcf0d867887528f443022a018c69c — cut -c 1980- tui/docs/decisions/DEC-20261127-01-m2-records-and-m3.md — 14:05  1 user, load averages: 0.85 1.63 1.97 — Fri Nov 27 19:05:29 UTC 2026 to Fri Nov 27 19:05:29 UTC 2026 — exit status 0

121-r2-tests.log · SHA-256 b98ccceaa1435cbd14b18477e66d37326fc2f3b7e7081d9787e826a3a2203b3b — make_r2_tests — 14:06  1 user, load averages: 0.79 1.52 1.92 — Fri Nov 27 19:06:04 UTC 2026 to Fri Nov 27 19:06:04 UTC 2026 — exit status 0

122-r2-runtime.log · SHA-256 ed5a95f2ca183438049e9262231a831d986c0b01ad89c2e0be7cba037a8996b6 — Pinned Bun runtime check — 14:06  up 6 days,  5:33, 1 user, load averages: 1.42 1.62 1.95 — Fri Nov 27 19:06:20 UTC 2026 to Fri Nov 27 19:06:21 UTC 2026 — exit status 0

123-r2-wait.log · SHA-256 d73f510396287af5e251b6377fdbc00f37bc2ce2ce2f75f931f89e3525ae702c — zsh /private/tmp/m3-build.U6WP3RU0/quiet.zsh — 14:06  1 user, load averages: 1.42 1.62 1.95 — Fri Nov 27 19:06:21 UTC 2026 to Fri Nov 27 19:06:21 UTC 2026 — exit status 0

124-r2-test.log · SHA-256 e094a6d8ffc0382865963ebb6ef18d68ed643bbe5c649f829cb91a7c3918939b — bun test v1.4.2 (744846f84) — 14:07  up 6 days,  5:34, 1 user, load averages: 1.72 1.66 1.94 — Fri Nov 27 19:07:11 UTC 2026 to Fri Nov 27 19:07:11 UTC 2026 — exit status 1 — wait 123-r2-wait.log

125-r2-render-timing.log · SHA-256 d4bb4142313c20b8540fe4d1c4fb92e6f85bf55b069ea6f2154056aba42c4f72 — fix_render_test — 14:07  1 user, load averages: 1.91 1.71 1.95 — Fri Nov 27 19:07:21 UTC 2026 to Fri Nov 27 19:07:22 UTC 2026 — exit status 0

126-r2-repeat-wait.log · SHA-256 8a186805eb9615a4346ab3f1ab37f701bd8f713ce26047572c0e314ccfa34d5e — zsh /private/tmp/m3-build.U6WP3RU0/quiet.zsh — 14:07  1 user, load averages: 1.91 1.71 1.95 — Fri Nov 27 19:07:22 UTC 2026 to Fri Nov 27 19:07:22 UTC 2026 — exit status 0

127-r2-retention-test.log · SHA-256 7b6179a6df2d1233fa8d2b6ff7d3c6b51ff7e0bfcefa4ec1580342df249faa8a — bun test v1.4.2 (744846f84) — 14:08  up 6 days,  5:36, 1 user, load averages: 3.44 2.29 2.16 — Fri Nov 27 19:08:33 UTC 2026 to Fri Nov 27 19:08:33 UTC 2026 — exit status 0 — wait 126-r2-repeat-wait.log

128-bridge-plumbing.log · SHA-256 01b165212ce6a32307cac9ad5d1ef05904339d219cda7e33259ab03ce6b3fb0f — dispatch_scope — 14:08  1 user, load averages: 3.29 2.30 2.16 — Fri Nov 27 19:08:42 UTC 2026 to Fri Nov 27 19:08:42 UTC 2026 — exit status 0

129-r2-message.log · SHA-256 0d54c3ceef992661de5c55822e0aa8a44f9b650d3289517a09757e90adba9139 — r2_message — 14:08  1 user, load averages: 3.15 2.30 2.16 — Fri Nov 27 19:08:55 UTC 2026 to Fri Nov 27 19:08:55 UTC 2026 — exit status 0

130-r2-message-check.log · SHA-256 647b4111e2e38c7c66f0bc54f9437eb4aee07fe5d7aa5cfb77d36abd35fc053a — zsh /private/tmp/m3-build.U6WP3RU0/check-message.zsh /private/tmp/m3-build.U6WP3RU0/message-3 — 14:08  1 user, load averages: 3.15 2.30 2.16 — Fri Nov 27 19:08:55 UTC 2026 to Fri Nov 27 19:08:55 UTC 2026 — exit status 0

131-r2-stage.log · SHA-256 6ed56a4d2e010278db31e93ffb1982b3067ad9ade1b375ac6760c806b3a625f6 — git -C tui add apps/madbridge/src/tui/App.tsx apps/madbridge/src/tui/live/retention.ts apps/madbridge/src/tui/components/DockStrip.tsx test/phase3b/pane-client.ts test/phase3b/retention.test.tsx — 14:08  1 user, load averages: 3.15 2.30 2.16 — Fri Nov 27 19:08:55 UTC 2026 to Fri Nov 27 19:08:55 UTC 2026 — exit status 0

132-commit-r2.log · SHA-256 f41b491d0b0258156e9ec800eb3d23e0a545c798f62b4474ded1804069121a35 — git -C tui commit -F /private/tmp/m3-build.U6WP3RU0/message-3 — 14:09  1 user, load averages: 3.12 2.33 2.17 — Fri Nov 27 19:09:02 UTC 2026 to Fri Nov 27 19:09:02 UTC 2026 — exit status 0

133-r2-head.log · SHA-256 59b92abc1c2db92f5cf5b5a2fe5039df97569d9e5ddb3940d777b718593f0860 — git -C tui rev-parse HEAD — 14:09  1 user, load averages: 3.12 2.33 2.17 — Fri Nov 27 19:09:02 UTC 2026 to Fri Nov 27 19:09:02 UTC 2026 — exit status 0

134-mutation-targets.log · SHA-256 7ecfdcc46265a99cea329c9b2ef7e1acf3bfd8bc3f5428b616c92041593c6d9e — prepare_breaks — 14:09  1 user, load averages: 2.86 2.30 2.17 — Fri Nov 27 19:09:12 UTC 2026 to Fri Nov 27 19:09:12 UTC 2026 — exit status 0

135-wrong-pane-edit.log · SHA-256 b249a379079ae328885fb82c2cc535fbfbe52f452d038aae5fee79402865b974 — python3 /private/tmp/m3-build.U6WP3RU0/mutation.py apps/madbridge/src/tui/App.tsx '{/* Wide mode: focused surface is the full-width stage. */} {claudeFocused && ( <ClaudePane active={true} state={state} ptyOutput={client ? claudeRetained' '{/* Wide mode: focused surface is the full-width stage. */} {claudeFocused && ( <ClaudePane active={true} state={state} ptyOutput={client ? secondRetained' — 14:09  1 user, load averages: 2.27 2.21 2.14 — Fri Nov 27 19:09:46 UTC 2026 to Fri Nov 27 19:09:46 UTC 2026 — exit status 0

136-wrong-pane-diff.log · SHA-256 0157132a70d18a90af683f6f4fc7b158ea3b0b51152fecd9cb0f34dab9e1ca19 — git -C tui diff -- apps/madbridge/src/tui/App.tsx — 14:09  1 user, load averages: 2.27 2.21 2.14 — Fri Nov 27 19:09:46 UTC 2026 to Fri Nov 27 19:09:46 UTC 2026 — exit status 0

137-wrong-pane-runtime.log · SHA-256 a5189f3471bf16d3e6dbde6d333d30dd77d335a259507715c4a47a2c1a1c9905 — Pinned Bun runtime check — 14:09  up 6 days,  5:37, 1 user, load averages: 2.09 2.18 2.13 — Fri Nov 27 19:09:51 UTC 2026 to Fri Nov 27 19:09:51 UTC 2026 — exit status 0

138-wrong-pane-wait.log · SHA-256 8c0390550e1cf46230890f8d270892df939a583b33ad25c152bd19c0890cce25 — zsh /private/tmp/m3-build.U6WP3RU0/quiet.zsh — 14:09  1 user, load averages: 2.09 2.18 2.13 — Fri Nov 27 19:09:51 UTC 2026 to Fri Nov 27 19:11:21 UTC 2026 — exit status 0

139-wrong-pane-test.log · SHA-256 40c53bc91f05d47a5ce5478ffb8f614bb12d31c7a724bcd7a4247ffc318340fc — bun test v1.4.2 (744846f84) — 14:11  up 6 days,  5:39, 1 user, load averages: 1.83 2.11 2.11 — Fri Nov 27 19:11:27 UTC 2026 to Fri Nov 27 19:11:28 UTC 2026 — exit status 1 — wait 138-wrong-pane-wait.log

140-wrong-pane-restore.log · SHA-256 3532d8aaab41066754c6f6cf88484b1e5f00322c6c144bdf83063e48d4070d67 — zsh /private/tmp/m3-build.U6WP3RU0/restore.zsh apps/madbridge/src/tui/App.tsx — 14:11  1 user, load averages: 1.83 2.11 2.11 — Fri Nov 27 19:11:28 UTC 2026 to Fri Nov 27 19:11:28 UTC 2026 — exit status 0

141-order-edit.log · SHA-256 c0b01d0fe87b745b28974eda605477eb4a15848323bff37144e0025661b2b4c2 — python3 /private/tmp/m3-build.U6WP3RU0/mutation.py apps/madbridge/src/tui/live/retention.ts 'this.chunks.set(this.receivedFrames, this.last);' 'this.chunks.set(this.receivedFrames, this.last); if (this.receivedFrames === 2) { const first = this.chunks.get(1)!; this.chunks.delete(1); this.chunks.set(1, first); }' — 14:11  1 user, load averages: 1.83 2.11 2.11 — Fri Nov 27 19:11:28 UTC 2026 to Fri Nov 27 19:11:28 UTC 2026 — exit status 0

142-order-diff.log · SHA-256 42c16426a66f10c507f90c933632a623c496ef94f7ed428a728c5120109f72da — git -C tui diff -- apps/madbridge/src/tui/live/retention.ts — 14:11  1 user, load averages: 1.83 2.11 2.11 — Fri Nov 27 19:11:28 UTC 2026 to Fri Nov 27 19:11:28 UTC 2026 — exit status 0

143-order-runtime.log · SHA-256 6ec8c0e6cfa2d1a7a9d8698ee32dd8b24f7eb04d2c26c1fca5d538d48500c699 — Pinned Bun runtime check — 14:12  up 6 days,  5:39, 1 user, load averages: 2.30 2.22 2.15 — Fri Nov 27 19:12:13 UTC 2026 to Fri Nov 27 19:12:13 UTC 2026 — exit status 0

144-order-wait.log · SHA-256 6385b2ccc3cc3054fd70328fed67136734a7f0459a56bb8ae2f4ba23524c8761 — zsh /private/tmp/m3-build.U6WP3RU0/quiet.zsh — 14:12  1 user, load averages: 2.30 2.22 2.15 — Fri Nov 27 19:12:13 UTC 2026 to Fri Nov 27 19:13:13 UTC 2026 — exit status 0

145-order-test.log · SHA-256 2d36c97230c06e1bcb7d8563c7a2fcf0db732092a07ca4d6f554bebaeb4b1b3b — bun test v1.4.2 (744846f84) — 14:13  up 6 days,  5:41, 1 user, load averages: 2.06 2.17 2.14 — Fri Nov 27 19:13:30 UTC 2026 to Fri Nov 27 19:13:30 UTC 2026 — exit status 1 — wait 144-order-wait.log

146-order-restore.log · SHA-256 e59befa0e6ba0cdddc8babf5429596aa62769a6407201697a4f71efbd41c0362 — zsh /private/tmp/m3-build.U6WP3RU0/restore.zsh apps/madbridge/src/tui/live/retention.ts — 14:13  1 user, load averages: 2.06 2.17 2.14 — Fri Nov 27 19:13:30 UTC 2026 to Fri Nov 27 19:13:31 UTC 2026 — exit status 0

147-line-limit-edit.log · SHA-256 8c564001e3c347ceb38f4b3e7d44a10e8dd4110baa450379cabd756079e9c7a7 — python3 /private/tmp/m3-build.U6WP3RU0/mutation.py apps/madbridge/src/tui/live/retention.ts 'MAX_PANE_LINES = 10_000' 'MAX_PANE_LINES = 10_001' — 14:13  1 user, load averages: 2.06 2.17 2.14 — Fri Nov 27 19:13:31 UTC 2026 to Fri Nov 27 19:13:31 UTC 2026 — exit status 0

148-line-limit-diff.log · SHA-256 d7395ec85d0c9f0d6948993336bf8af37be3e94855358016c046ac7b2cc27dd1 — git -C tui diff -- apps/madbridge/src/tui/live/retention.ts — 14:13  1 user, load averages: 2.06 2.17 2.14 — Fri Nov 27 19:13:31 UTC 2026 to Fri Nov 27 19:13:31 UTC 2026 — exit status 0

149-line-limit-runtime.log · SHA-256 21dcd0f378629fb5a0d01b1f6d11ba01ee80bfe672254930d224ea65b512bc55 — Pinned Bun runtime check — 14:13  up 6 days,  5:41, 1 user, load averages: 2.22 2.20 2.15 — Fri Nov 27 19:13:33 UTC 2026 to Fri Nov 27 19:13:33 UTC 2026 — exit status 0

150-line-limit-wait.log · SHA-256 759fe38d88233ecf044755702326fb290b1bf243b6725f9c67da42b2719f6257 — zsh /private/tmp/m3-build.U6WP3RU0/quiet.zsh — 14:13  1 user, load averages: 2.22 2.20 2.15 — Fri Nov 27 19:13:33 UTC 2026 to Fri Nov 27 19:14:03 UTC 2026 — exit status 0

151-line-limit-test.log · SHA-256 9418080af308950e334451c2d6f9c09d1573d644de6e71e23b282b9bacfd996b — bun test v1.4.2 (744846f84) — 14:14  up 6 days,  5:41, 1 user, load averages: 1.88 2.12 2.12 — Fri Nov 27 19:14:06 UTC 2026 to Fri Nov 27 19:14:06 UTC 2026 — exit status 1 — wait 150-line-limit-wait.log

152-line-limit-restore.log · SHA-256 07c6693d1fcbce049619e1f7e9d4c93dc470479ac244a7520c4cb63d1c38e022 — zsh /private/tmp/m3-build.U6WP3RU0/restore.zsh apps/madbridge/src/tui/live/retention.ts — 14:14  1 user, load averages: 1.88 2.12 2.12 — Fri Nov 27 19:14:06 UTC 2026 to Fri Nov 27 19:14:06 UTC 2026 — exit status 0

153-newest-edit.log · SHA-256 c42c275612caa64c7fb4d5ef08778e7fb504f6639896ab2a3871da24956c5de8 — python3 /private/tmp/m3-build.U6WP3RU0/mutation.py apps/madbridge/src/tui/live/retention.ts 'const start = this.receivedBytes;' 'if (this.lineCount >= MAX_PANE_LINES) return; const start = this.receivedBytes;' — 14:14  1 user, load averages: 1.81 2.10 2.11 — Fri Nov 27 19:14:06 UTC 2026 to Fri Nov 27 19:14:06 UTC 2026 — exit status 0

154-newest-diff.log · SHA-256 799c9baf1d861dcba566ea5c4d02b8bbcd44a61642f1499d8919a7ab5cdfe83d — git -C tui diff -- apps/madbridge/src/tui/live/retention.ts — 14:14  1 user, load averages: 1.81 2.10 2.11 — Fri Nov 27 19:14:07 UTC 2026 to Fri Nov 27 19:14:07 UTC 2026 — exit status 0

155-newest-runtime.log · SHA-256 d762d032b0eac112424c42312e726731407af348b694121fe71dd328eacf1cfd — Pinned Bun runtime check — 14:14  up 6 days,  5:41, 1 user, load averages: 1.81 2.10 2.11 — Fri Nov 27 19:14:11 UTC 2026 to Fri Nov 27 19:14:11 UTC 2026 — exit status 0

156-newest-wait.log · SHA-256 0abed5b771d384248a4fcd2794ed08fbfefffcd7d2e809f500918dd75d1ad798 — zsh /private/tmp/m3-build.U6WP3RU0/quiet.zsh — 14:14  1 user, load averages: 1.81 2.10 2.11 — Fri Nov 27 19:14:11 UTC 2026 to Fri Nov 27 19:14:11 UTC 2026 — exit status 0

157-newest-test.log · SHA-256 28b5b1e94bff24a259b7fdd3f9b1e33d1e00236d144595dceffde0b6313e15ec — bun test v1.4.2 (744846f84) — 14:14  up 6 days,  5:41, 1 user, load averages: 1.66 2.06 2.10 — Fri Nov 27 19:14:13 UTC 2026 to Fri Nov 27 19:14:13 UTC 2026 — exit status 1 — wait 156-newest-wait.log

158-newest-restore.log · SHA-256 08caa0b10ba58aae66e0676269e42decb6338520d38f2a943f3d673a83545384 — zsh /private/tmp/m3-build.U6WP3RU0/restore.zsh apps/madbridge/src/tui/live/retention.ts — 14:14  1 user, load averages: 1.66 2.06 2.10 — Fri Nov 27 19:14:13 UTC 2026 to Fri Nov 27 19:14:13 UTC 2026 — exit status 0

159-byte-limit-edit.log · SHA-256 ce6c87dadee017da71a7aaf71699d599e55d6715d3748d5a7c554a8d985e18fc — python3 /private/tmp/m3-build.U6WP3RU0/mutation.py apps/madbridge/src/tui/live/retention.ts 'MAX_PANE_BYTES = 2_097_152' 'MAX_PANE_BYTES = 2_097_153' — 14:14  1 user, load averages: 1.66 2.06 2.10 — Fri Nov 27 19:14:13 UTC 2026 to Fri Nov 27 19:14:13 UTC 2026 — exit status 0

160-byte-limit-diff.log · SHA-256 d821faae2b2546e0e7c0cd8e9a50747304b61c65c7d258c841b447b026a0e7b3 — git -C tui diff -- apps/madbridge/src/tui/live/retention.ts — 14:14  1 user, load averages: 1.66 2.06 2.10 — Fri Nov 27 19:14:13 UTC 2026 to Fri Nov 27 19:14:13 UTC 2026 — exit status 0

161-byte-limit-runtime.log · SHA-256 11c434179aae0c91c71f5df62b8c91f6bca8b4266d1f2ccb6a4b127ff140f518 — Pinned Bun runtime check — 14:14  up 6 days,  5:41, 1 user, load averages: 1.66 2.06 2.10 — Fri Nov 27 19:14:15 UTC 2026 to Fri Nov 27 19:14:15 UTC 2026 — exit status 0

162-byte-limit-wait.log · SHA-256 8715462539ef1e56ca02cbb0136bfb1180e0ae2818e38868ecb67f7ac564a604 — zsh /private/tmp/m3-build.U6WP3RU0/quiet.zsh — 14:14  1 user, load averages: 1.66 2.06 2.10 — Fri Nov 27 19:14:15 UTC 2026 to Fri Nov 27 19:14:15 UTC 2026 — exit status 0

163-byte-limit-test.log · SHA-256 644c27e6782eae28169a629a39e443ce09a6823eb272bf9e9e60c5ff15821908 — bun test v1.4.2 (744846f84) — 14:14  up 6 days,  5:41, 1 user, load averages: 1.66 2.06 2.10 — Fri Nov 27 19:14:16 UTC 2026 to Fri Nov 27 19:14:17 UTC 2026 — exit status 1 — wait 162-byte-limit-wait.log

164-byte-limit-restore.log · SHA-256 8ebe2488e78fef2a192234a22049e28aa5977a565ba20ddc6194a140631ea286 — zsh /private/tmp/m3-build.U6WP3RU0/restore.zsh apps/madbridge/src/tui/live/retention.ts — 14:14  1 user, load averages: 1.61 2.04 2.09 — Fri Nov 27 19:14:17 UTC 2026 to Fri Nov 27 19:14:17 UTC 2026 — exit status 0

165-count-edit.log · SHA-256 175bb73dfee5a276dc0b7a073a7ede62c1f730e1ba52c7db2def1decc75750d9 — python3 /private/tmp/m3-build.U6WP3RU0/mutation.py apps/madbridge/src/tui/live/retention.ts 'this.retainedBytes = this.receivedBytes - floor;' 'this.retainedBytes = this.receivedBytes;' — 14:14  1 user, load averages: 1.61 2.04 2.09 — Fri Nov 27 19:14:17 UTC 2026 to Fri Nov 27 19:14:17 UTC 2026 — exit status 0

166-count-diff.log · SHA-256 ffac3d1ae6768cb18dd723c69d744ceb7d087d8a9d54348bab9d87c71f35bf79 — git -C tui diff -- apps/madbridge/src/tui/live/retention.ts — 14:14  1 user, load averages: 1.61 2.04 2.09 — Fri Nov 27 19:14:17 UTC 2026 to Fri Nov 27 19:14:17 UTC 2026 — exit status 0

167-count-runtime.log · SHA-256 08f4bd9fd9f40f20dc490304d2135de92f9b5751445eb159355daec36c23fd1e — Pinned Bun runtime check — 14:14  up 6 days,  5:41, 1 user, load averages: 1.61 2.04 2.09 — Fri Nov 27 19:14:18 UTC 2026 to Fri Nov 27 19:14:18 UTC 2026 — exit status 0

168-count-wait.log · SHA-256 570f65916fe0a5b91db3333e64039446f7481bd01c57b1909ecd2a40fe632f24 — zsh /private/tmp/m3-build.U6WP3RU0/quiet.zsh — 14:14  1 user, load averages: 1.61 2.04 2.09 — Fri Nov 27 19:14:18 UTC 2026 to Fri Nov 27 19:14:18 UTC 2026 — exit status 0

169-count-test.log · SHA-256 f964c4da6503950ffd2ed0d414e579a487c5bb42e278676a9459cdc34f7da246 — bun test v1.4.2 (744846f84) — 14:14  up 6 days,  5:41, 1 user, load averages: 1.61 2.04 2.09 — Fri Nov 27 19:14:19 UTC 2026 to Fri Nov 27 19:14:19 UTC 2026 — exit status 1 — wait 168-count-wait.log

170-count-restore.log · SHA-256 94d856e315f36ddb24471af722f19219abd3e6d744984cef8b166da9cb901d8f — zsh /private/tmp/m3-build.U6WP3RU0/restore.zsh apps/madbridge/src/tui/live/retention.ts — 14:14  1 user, load averages: 1.61 2.04 2.09 — Fri Nov 27 19:14:19 UTC 2026 to Fri Nov 27 19:14:20 UTC 2026 — exit status 0

171-r3-contracts.log · SHA-256 89e1fa9e63e83159b9d9ad9f7afd2e415985011b2b1f098bb1f73d78ed20fb4e — bridge_sources — 14:14  1 user, load averages: 1.72 2.06 2.10 — Fri Nov 27 19:14:26 UTC 2026 to Fri Nov 27 19:14:26 UTC 2026 — exit status 0

172-r3-handle-types.log · SHA-256 a2d401783ac12138015895308a47d57fdc3739bc707f033ea359c274dadb3ee2 — r3_source_keys — 14:14  1 user, load averages: 1.76 2.06 2.10 — Fri Nov 27 19:14:33 UTC 2026 to Fri Nov 27 19:14:33 UTC 2026 — exit status 0

173-unbridged-client.log · SHA-256 0ca2eb504fd59cab045e968b247c66ccc4db3897b461b8045d35dae11fb62890 — r3_investigate — 14:14  1 user, load averages: 1.71 2.04 2.09 — Fri Nov 27 19:14:46 UTC 2026 to Fri Nov 27 19:14:46 UTC 2026 — exit status 0

174-r3-offline-domains.log · SHA-256 046ddf5e1576d6b6a5ee68ce323cb521b62ee5dcc8f731da0c1a1466da008b1e — r3_setup — 14:14  1 user, load averages: 1.44 1.97 2.06 — Fri Nov 27 19:14:56 UTC 2026 to Fri Nov 27 19:14:56 UTC 2026 — exit status 0

175-public-original-build.log · SHA-256 d88f12962fb49e0e29ebb0fd5f2d8c621be43863e0a13b281781a1ec1e7bb975 — r3_boundaries — 14:15  1 user, load averages: 1.38 1.94 2.05 — Fri Nov 27 19:15:02 UTC 2026 to Fri Nov 27 19:15:02 UTC 2026 — exit status 0

176-harness-isolation.log · SHA-256 37a28889a4ed8a2f14a6147563a325cfc32e4dadafed421dc79b31dc650be714 — r3_probe — 14:15  1 user, load averages: 1.24 1.89 2.03 — Fri Nov 27 19:15:12 UTC 2026 to Fri Nov 27 19:15:12 UTC 2026 — exit status 0

177-fixture-output.log · SHA-256 d46b09df322671d494909875338ccd4ffdc3d375420eb869d3654901f3b67ba5 — r3_fixture_tools — 14:15  1 user, load averages: 1.22 1.85 2.01 — Fri Nov 27 19:15:32 UTC 2026 to Fri Nov 27 19:15:32 UTC 2026 — exit status 0

178-r3-deadline-details.log · SHA-256 09188f2c72e2644842b82d703370f01735f70f2c6cfe0bdec217aa0551f3ac82 — r3_exact_scope — 14:16  1 user, load averages: 1.59 1.88 2.02 — Fri Nov 27 19:16:01 UTC 2026 to Fri Nov 27 19:16:01 UTC 2026 — exit status 0

179-ack-setup.log · SHA-256 cfa0afeb1626502ffb3a0fd0de8988aa93e90d8757699f94d59952fcfe05ccb8 — key_blocks — 14:16  1 user, load averages: 1.57 1.86 2.01 — Fri Nov 27 19:16:10 UTC 2026 to Fri Nov 27 19:16:10 UTC 2026 — exit status 0

180-r3-scanner.log · SHA-256 67f04e6c4082bae16953646e3748094c315bae192e5dbf4e9d8046278c773f0b — r3_handoff — 14:16  1 user, load averages: 1.57 1.85 2.00 — Fri Nov 27 19:16:18 UTC 2026 to Fri Nov 27 19:16:18 UTC 2026 — exit status 0

181-r3-bridge.log · SHA-256 fd029d62524c13432746126fe7413ee02a05c6bef7eb38ee1974ed0fd55f81bf — write_bridge — 14:17  1 user, load averages: 1.87 1.91 2.02 — Fri Nov 27 19:17:08 UTC 2026 to Fri Nov 27 19:17:08 UTC 2026 — exit status 0

182-r3-test-apis.log · SHA-256 a2aef17ca0d4a6304c50f456ddda4b0c40d2b9f422a65ede25b5dda1ced4479a — r3_test_apis — 14:17  1 user, load averages: 2.10 1.96 2.03 — Fri Nov 27 19:17:29 UTC 2026 to Fri Nov 27 19:17:29 UTC 2026 — exit status 0

183-dispatch-observations.log · SHA-256 c6e46a1a218b61329a5ec66f2910e52d6367899c7a2f028bf0c8d20744ff220f — r3_tests_read — 14:18  1 user, load averages: 2.79 2.15 2.10 — Fri Nov 27 19:18:01 UTC 2026 to Fri Nov 27 19:18:01 UTC 2026 — exit status 0

184-phase3a-cleanup.log · SHA-256 20def356b6eaff4961cf0aacd38faece586301902b9a0411de803432f85e566d — examine_fixture_cleanup — 14:18  1 user, load averages: 2.39 2.10 2.08 — Fri Nov 27 19:18:12 UTC 2026 to Fri Nov 27 19:18:12 UTC 2026 — exit status 0

185-dispatch-helper.log · SHA-256 49a60e29bd60600c090954c2291c647e427e3216d4ed8c3817810e66c202a98f — dispatch_helpers — 14:18  1 user, load averages: 2.34 2.11 2.08 — Fri Nov 27 19:18:36 UTC 2026 to Fri Nov 27 19:18:36 UTC 2026 — exit status 0

186-nonlive-fixture.log · SHA-256 df8e123f920d5b63db9f63ec57aa330fe423068dadcb999afb7e874af6bfcf8d — r3_no_bridge_shape — 14:18  1 user, load averages: 2.04 2.05 2.06 — Fri Nov 27 19:18:49 UTC 2026 to Fri Nov 27 19:18:49 UTC 2026 — exit status 1

187-phase3a-imports.log · SHA-256 56d3c347d2ede8c4ac6b677f633967355e2a9a80d0d624e126d6cf4a981c7be4 — sed -n 9,25p tui/test/phase3a/runtime-harness.ts — 14:18  1 user, load averages: 2.03 2.05 2.06 — Fri Nov 27 19:18:54 UTC 2026 to Fri Nov 27 19:18:54 UTC 2026 — exit status 0

188-nonlive-observation.log · SHA-256 089b54f7a4a4f199cfe4488d580e698a78982a5a8bc20d140ffb1877a01c23f8 — nonlive_fixture — 14:19  1 user, load averages: 2.16 2.08 2.07 — Fri Nov 27 19:19:24 UTC 2026 to Fri Nov 27 19:19:24 UTC 2026 — exit status 0

189-r3-tests.log · SHA-256 6a9cdbb94eba056ae3bc70e57a7088975ccc6d247ec9ca6b7afbe607bfb18b85 — add_dispatch_tests — 14:20  1 user, load averages: 1.79 1.99 2.04 — Fri Nov 27 19:20:01 UTC 2026 to Fri Nov 27 19:20:01 UTC 2026 — exit status 0

190-r3-pin.log · SHA-256 ded6a5258f3100767510fac7df389ccf13018661160bdd61039eee5f013c5228 — update_pin — 14:20  1 user, load averages: 1.79 1.99 2.04 — Fri Nov 27 19:20:01 UTC 2026 to Fri Nov 27 19:20:01 UTC 2026 — exit status 0

191-r3-runtime.log · SHA-256 a3ddf17817f2117e321c373c3303e38dc25fa4ad3b8b72e485b68f7d47f82f25 — Pinned Bun runtime check — 14:20  up 6 days,  5:48, 1 user, load averages: 2.41 2.13 2.09 — Fri Nov 27 19:20:30 UTC 2026 to Fri Nov 27 19:20:30 UTC 2026 — exit status 0

192-r3-wait.log · SHA-256 bc3ed04b49e75f8baeaf16f0b46e57dd2d3556ccf7aa40031e7a88b2a110bc65 — zsh /private/tmp/m3-build.U6WP3RU0/quiet.zsh — 14:20  1 user, load averages: 2.41 2.13 2.09 — Fri Nov 27 19:20:30 UTC 2026 to Fri Nov 27 19:24:00 UTC 2026 — exit status 0

193-r3-test.log · SHA-256 3022301bfd53425dd7b50dbd402decfbd0c66faec3a1bddf023dbbcc5e3f9fbc — bun test v1.4.2 (744846f84) — 14:31  up 6 days,  5:58, 1 user, load averages: 1.15 1.56 1.82 — Fri Nov 27 19:31:13 UTC 2026 to Fri Nov 27 19:31:18 UTC 2026 — exit status 0 — wait 192-r3-wait.log

194-sender-review.log · SHA-256 0195dc0e27707f3ebc612e79240cd7f56e2fd163bb8c603701af01cafb802bd7 — madv_request_rules — 14:31  1 user, load averages: 1.39 1.60 1.83 — Fri Nov 27 19:31:28 UTC 2026 to Fri Nov 27 19:31:28 UTC 2026 — exit status 0

195-r3-types.log · SHA-256 2c6b8d7a2593078eda42a8939f2db34c1c22d90ebe9d66499211c91590eeb0b4 — bunx tsc --noEmit — 14:32  up 6 days,  5:59, 1 user, load averages: 2.04 1.74 1.87 — Fri Nov 27 19:32:17 UTC 2026 to Fri Nov 27 19:32:21 UTC 2026 — exit status 2

196-dispatch-checks.log · SHA-256 34eb518864a4c870e6ca4fcfe3a88171ecfc362d9314eb9c0545b04663094b95 — fix_dispatch — 14:32  1 user, load averages: 2.36 1.88 1.92 — Fri Nov 27 19:32:52 UTC 2026 to Fri Nov 27 19:32:52 UTC 2026 — exit status 0

197-r3-types.log · SHA-256 4b38421eda729f94eb62e59be8b8bdeb3f9d0aa9c643c757438308f42104e6c2 — bunx tsc --noEmit — 14:33  up 6 days, 6 hrs, 1 user, load averages: 2.55 1.94 1.94 — Fri Nov 27 19:33:07 UTC 2026 to Fri Nov 27 19:33:10 UTC 2026 — exit status 0

198-r3-repeat-wait.log · SHA-256 c0bc0461d9a4e731935f8b8a7dde1ca2279223f6ecc9cebcf1bd1714685b97ef — zsh /private/tmp/m3-build.U6WP3RU0/quiet.zsh — 14:33  1 user, load averages: 2.51 1.94 1.94 — Fri Nov 27 19:33:10 UTC 2026 to Fri Nov 27 19:38:11 UTC 2026 — exit status 0

199-r3-repeat.log · SHA-256 7ebe6f1129e0880bf7a8105c0d35bfb89666d6fd91b6114d3451048d2639b60d — bun test v1.4.2 (744846f84) — 15:06  up 6 days,  6:34, 1 user, load averages: 2.23 2.05 2.08 — Fri Nov 27 20:06:48 UTC 2026 to Fri Nov 27 20:06:54 UTC 2026 — exit status 0 — wait 198-r3-repeat-wait.log

200-r3-message.log · SHA-256 2f24af772a2ec06db31127d9f56189983b76ab717d248b313de7e4a41d4d6618 — r3_msg — 15:07  1 user, load averages: 2.21 2.06 2.08 — Fri Nov 27 20:07:05 UTC 2026 to Fri Nov 27 20:07:05 UTC 2026 — exit status 0

201-r3-message-check.log · SHA-256 f8cda33a583d8797086da890db1eec3b0eccd4156024bdeba10c9a15a7f37397 — zsh /private/tmp/m3-build.U6WP3RU0/check-message.zsh /private/tmp/m3-build.U6WP3RU0/message-4 — 15:07  1 user, load averages: 2.21 2.06 2.08 — Fri Nov 27 20:07:05 UTC 2026 to Fri Nov 27 20:07:05 UTC 2026 — exit status 0

202-r3-stage.log · SHA-256 bc356ebe45cac3a92e030f95e3e7e0cbf04ee12e97a80b1459202c507c8cbb2d — git -C tui add packages/adapter-madv-surface/src/live.ts packages/broker/src/in-process-client.ts packages/broker/src/pty-host-supervisor.ts packages/supervisor/src/build.ts test/phase3a/harness-separation.test.ts test/phase3b/transport-stand-in.ts test/phase3b/transport.ts test/phase3b/dispatch-observation.ts test/phase3b/dispatch.test.ts test/phase3b/unbridged-stand-in.ts test/phase3b/unbridged.ts — 15:07  1 user, load averages: 2.21 2.06 2.08 — Fri Nov 27 20:07:05 UTC 2026 to Fri Nov 27 20:07:05 UTC 2026 — exit status 0

203-commit-r3.log · SHA-256 e8329c13405fed1b86175003f1a4dc658c2e3cb4b849bed2e5e7a6fc7715bc7e — git -C tui commit -F /private/tmp/m3-build.U6WP3RU0/message-4 — 15:07  1 user, load averages: 2.21 2.06 2.08 — Fri Nov 27 20:07:09 UTC 2026 to Fri Nov 27 20:07:09 UTC 2026 — exit status 0

204-r3-head.log · SHA-256 b190517a0e35b4b057fd06c293ecc895a500eb6afe03b9d2c13fddec9e3154f6 — git -C tui rev-parse HEAD — 15:07  1 user, load averages: 2.21 2.06 2.08 — Fri Nov 27 20:07:09 UTC 2026 to Fri Nov 27 20:07:09 UTC 2026 — exit status 0

205-before-ack-edit.log · SHA-256 2edb1b094e9886dd5d95800aa642726ebd4b7946d8d8402d904ab7199407169e — python3 /private/tmp/m3-build.U6WP3RU0/mutation.py packages/broker/src/pty-host-supervisor.ts '    if (await promise) return true;' '    if (kind === "resize") return true; if (await promise) return true;' — 15:07  1 user, load averages: 2.03 2.03 2.07 — Fri Nov 27 20:07:51 UTC 2026 to Fri Nov 27 20:07:51 UTC 2026 — exit status 0

206-before-ack-diff.log · SHA-256 1e0c83a2d8f3e8a51021924eaa68d08a19c614c70d7b729aefd29ed8fcdb95db — git -C tui diff -- packages/broker/src/pty-host-supervisor.ts — 15:07  1 user, load averages: 2.03 2.03 2.07 — Fri Nov 27 20:07:51 UTC 2026 to Fri Nov 27 20:07:51 UTC 2026 — exit status 0

207-before-ack-runtime.log · SHA-256 c24c5ab396297a9111784a5af19ad74a8bf1bbb67c876bf9701f0d5e8cd6c3a3 — Pinned Bun runtime check — 15:08  up 6 days,  6:36, 1 user, load averages: 1.90 1.98 2.05 — Fri Nov 27 20:08:34 UTC 2026 to Fri Nov 27 20:08:34 UTC 2026 — exit status 0

208-before-ack-wait.log · SHA-256 70d06a12bd57b5444939987d76f64dcb88acb0dc8271db3935275f8ade3d5426 — zsh /private/tmp/m3-build.U6WP3RU0/quiet.zsh — 15:08  1 user, load averages: 1.90 1.98 2.05 — Fri Nov 27 20:08:34 UTC 2026 to Fri Nov 27 20:08:34 UTC 2026 — exit status 0

209-before-ack-test.log · SHA-256 eb87b6accbd9d9d8772a2f1692d8a203d2e6c179ca3910b1184ac50c263f6311 — bun test v1.4.2 (744846f84) — 15:08  up 6 days,  6:36, 1 user, load averages: 1.91 1.98 2.05 — Fri Nov 27 20:08:36 UTC 2026 to Fri Nov 27 20:08:38 UTC 2026 — exit status 1 — wait 208-before-ack-wait.log

210-before-ack-restore.log · SHA-256 3f433258a3e5a014412c4afc36ea806b7a44a2fbe112aab169b102fec0be482a — zsh /private/tmp/m3-build.U6WP3RU0/restore.zsh packages/broker/src/pty-host-supervisor.ts — 15:08  1 user, load averages: 1.91 1.98 2.05 — Fri Nov 27 20:08:39 UTC 2026 to Fri Nov 27 20:08:39 UTC 2026 — exit status 0

211-no-escalation-edit.log · SHA-256 170506dd9d5d6fb4bdf36148904685114483e4690cf1afa03a8b7c00f7d11131 — python3 /private/tmp/m3-build.U6WP3RU0/mutation.py packages/broker/src/pty-host-supervisor.ts 'const containing = startEscalation(handle, pgid, handle.hostPid, started);' 'const containing = Promise.resolve();' — 15:08  1 user, load averages: 1.91 1.98 2.05 — Fri Nov 27 20:08:39 UTC 2026 to Fri Nov 27 20:08:39 UTC 2026 — exit status 0

212-no-escalation-diff.log · SHA-256 2ac6257d189e7efb6ba8d2b9c0a5ea7e4070b7c201bf16b0cb75a2a6a289c9c3 — git -C tui diff -- packages/broker/src/pty-host-supervisor.ts — 15:08  1 user, load averages: 1.91 1.98 2.05 — Fri Nov 27 20:08:39 UTC 2026 to Fri Nov 27 20:08:39 UTC 2026 — exit status 0

213-no-escalation-runtime.log · SHA-256 80afe51123dd759dbd32b2137b53b45bb7ec09e4fe576a9b20e138b521737704 — Pinned Bun runtime check — 15:08  up 6 days,  6:36, 1 user, load averages: 1.99 2.00 2.06 — Fri Nov 27 20:08:40 UTC 2026 to Fri Nov 27 20:08:41 UTC 2026 — exit status 0

214-no-escalation-wait.log · SHA-256 e47aaf1020fd515c154eb41bd2803320300e4759ac6fdf3ffef95db8fd0498cd — zsh /private/tmp/m3-build.U6WP3RU0/quiet.zsh — 15:08  1 user, load averages: 1.99 2.00 2.06 — Fri Nov 27 20:08:41 UTC 2026 to Fri Nov 27 20:08:41 UTC 2026 — exit status 0

215-no-escalation-test.log · SHA-256 9d29c6b752387a10143814086818e9d98d1770a16e201076e112489b9131f0fa — bun test v1.4.2 (744846f84) — 15:08  up 6 days,  6:36, 1 user, load averages: 1.99 2.00 2.06 — Fri Nov 27 20:08:42 UTC 2026 to Fri Nov 27 20:08:45 UTC 2026 — exit status 1 — wait 214-no-escalation-wait.log

216-no-escalation-restore.log · SHA-256 8b837ba77d2f15883933ef6d8f63ad3c8b5b34aad185204f337af8967aca9bda — zsh /private/tmp/m3-build.U6WP3RU0/restore.zsh packages/broker/src/pty-host-supervisor.ts — 15:08  1 user, load averages: 1.83 1.97 2.04 — Fri Nov 27 20:08:45 UTC 2026 to Fri Nov 27 20:08:46 UTC 2026 — exit status 0

217-execution-bridge-edit.log · SHA-256 e1483f95f06da6fd32c4dbc6e96272d5ae64a19d8e0db6e3f8fad078ab7f10e0 — python3 /private/tmp/m3-build.U6WP3RU0/mutation.py packages/supervisor/src/build.ts '              client: adapterClient,' '              client: Object.assign(Object.create(adapterClient), { request: async (command: Parameters<InProcessBrokerClient["request"]>[0]) => { const accepted = await adapterClient.request(command); if (accepted.ok && (command.kind === "pty_input" || command.kind === "pty_resize")) await bridges.get(command.executionId)?.(command); return accepted; } }),' — 15:08  1 user, load averages: 1.83 1.97 2.04 — Fri Nov 27 20:08:46 UTC 2026 to Fri Nov 27 20:08:46 UTC 2026 — exit status 0

218-execution-bridge-diff.log · SHA-256 b0974020fa87cc2837110071242f115ca3f7d8fb35291f28c5a1247547ca4888 — git -C tui diff -- packages/supervisor/src/build.ts — 15:08  1 user, load averages: 1.83 1.97 2.04 — Fri Nov 27 20:08:46 UTC 2026 to Fri Nov 27 20:08:46 UTC 2026 — exit status 0

219-execution-bridge-runtime.log · SHA-256 9ffb50973e0aae3c78cd889830e214394b03297fc41e733f3be1194f61c5f628 — Pinned Bun runtime check — 15:08  up 6 days,  6:36, 1 user, load averages: 1.79 1.95 2.04 — Fri Nov 27 20:08:55 UTC 2026 to Fri Nov 27 20:08:56 UTC 2026 — exit status 0

220-execution-bridge-wait.log · SHA-256 948f23b5a82104990c61e545f7e888af181c217aa6c78702c41211f981eb45a2 — zsh /private/tmp/m3-build.U6WP3RU0/quiet.zsh — 15:08  1 user, load averages: 1.79 1.95 2.04 — Fri Nov 27 20:08:56 UTC 2026 to Fri Nov 27 20:08:56 UTC 2026 — exit status 0

221-execution-bridge-test.log · SHA-256 b16afedd84ec3bc6e22b2eb70c340ba8f46538ba4218a6c225f0e895b7915463 — bun test v1.4.2 (744846f84) — 15:08  up 6 days,  6:36, 1 user, load averages: 1.79 1.95 2.04 — Fri Nov 27 20:08:58 UTC 2026 to Fri Nov 27 20:09:00 UTC 2026 — exit status 1 — wait 220-execution-bridge-wait.log

222-execution-bridge-restore.log · SHA-256 0f8d1290864814cd237582c13fa7ff39bb141367279b01feb0cac87f41b74075 — zsh /private/tmp/m3-build.U6WP3RU0/restore.zsh packages/supervisor/src/build.ts — 15:09  1 user, load averages: 1.79 1.95 2.04 — Fri Nov 27 20:09:00 UTC 2026 to Fri Nov 27 20:09:00 UTC 2026 — exit status 0

223-original-write-edit.log · SHA-256 5f76259546a6606d0c2de91edfed306b1bc7c429ed8cd178579f25cdc180ce78 — python3 /private/tmp/m3-build.U6WP3RU0/mutation.py packages/supervisor/src/build.ts 'client = createInProcessBrokerClient(brokerHandle, { kind: "founder_tui" });' 'client = createLiveFounderClient(brokerHandle, new Map(envelope.executions.map(e => [e.execution_id, async command => { const host = hosts.find(h => h.executionId === e.execution_id); if (!host || command.kind !== "pty_input") return false; host.handle.send({ kind: "input", bytes: command.bytes }); return true; }]))).client;' — 15:09  1 user, load averages: 1.72 1.94 2.03 — Fri Nov 27 20:09:00 UTC 2026 to Fri Nov 27 20:09:00 UTC 2026 — exit status 0

224-original-write-diff.log · SHA-256 6b70f26df5e7610b00b68f4fc9bc0af35e06daa922cca9586bbc50baf5a9d17e — git -C tui diff -- packages/supervisor/src/build.ts — 15:09  1 user, load averages: 1.72 1.94 2.03 — Fri Nov 27 20:09:00 UTC 2026 to Fri Nov 27 20:09:00 UTC 2026 — exit status 0

225-original-write-runtime.log · SHA-256 1f0ed335c56fdd57b79f9404d32b0222fecd18335e78a91295cd870f46c39e56 — Pinned Bun runtime check — 15:09  up 6 days,  6:36, 1 user, load averages: 1.72 1.94 2.03 — Fri Nov 27 20:09:02 UTC 2026 to Fri Nov 27 20:09:03 UTC 2026 — exit status 0

226-original-write-wait.log · SHA-256 6b605bd520200a8db4af19d7f8972ed9fe0a4f08f1cde521d83a9ee7d59a8dbe — zsh /private/tmp/m3-build.U6WP3RU0/quiet.zsh — 15:09  1 user, load averages: 1.72 1.94 2.03 — Fri Nov 27 20:09:03 UTC 2026 to Fri Nov 27 20:09:03 UTC 2026 — exit status 0

227-original-write-test.log · SHA-256 6c43a5c7a39f65a3c0610b471a7bb861762db2583b0e5187dae417aa3059e245 — bun test v1.4.2 (744846f84) — 15:09  up 6 days,  6:36, 1 user, load averages: 1.72 1.94 2.03 — Fri Nov 27 20:09:03 UTC 2026 to Fri Nov 27 20:09:09 UTC 2026 — exit status 1 — wait 226-original-write-wait.log

228-original-write-restore.log · SHA-256 c55ac68724d6b92699cf957bd312f498d1153d66045ac368c0faa676617d16cc — zsh /private/tmp/m3-build.U6WP3RU0/restore.zsh packages/supervisor/src/build.ts — 15:09  1 user, load averages: 1.66 1.92 2.02 — Fri Nov 27 20:09:09 UTC 2026 to Fri Nov 27 20:09:09 UTC 2026 — exit status 0

229-no-request-edit.log · SHA-256 23fbe9cff6323ffb4c2c7520fecc3774edd4fe3f4b57ed2e3385a60d28d85090 — python3 /private/tmp/m3-build.U6WP3RU0/mutation.py packages/adapter-madv-surface/src/live.ts '  function sendEncodedInput(bytes: Uint8Array): boolean { if (closed || !ready || failure) return false; inspect(parser.beginRequest());' '  function sendEncodedInput(bytes: Uint8Array): boolean { if (closed || !ready || failure) return false;' — 15:09  1 user, load averages: 1.66 1.92 2.02 — Fri Nov 27 20:09:09 UTC 2026 to Fri Nov 27 20:09:09 UTC 2026 — exit status 0

230-no-request-diff.log · SHA-256 52f96957388b816d453112e19b5d075221995a3e03c877e791594a1d99fa098e — git -C tui diff -- packages/adapter-madv-surface/src/live.ts — 15:09  1 user, load averages: 1.66 1.92 2.02 — Fri Nov 27 20:09:09 UTC 2026 to Fri Nov 27 20:09:09 UTC 2026 — exit status 0

231-no-request-runtime.log · SHA-256 d8ff72676df6fc99edaa906d6f55266be32f528529273258194a3104b4113bc4 — Pinned Bun runtime check — 15:09  up 6 days,  6:36, 1 user, load averages: 1.69 1.92 2.02 — Fri Nov 27 20:09:11 UTC 2026 to Fri Nov 27 20:09:11 UTC 2026 — exit status 0

232-no-request-wait.log · SHA-256 fad654faa0d15e9bad94bae68c527cf182cb992636959386f132cce37c0f9083 — zsh /private/tmp/m3-build.U6WP3RU0/quiet.zsh — 15:09  1 user, load averages: 1.69 1.92 2.02 — Fri Nov 27 20:09:11 UTC 2026 to Fri Nov 27 20:09:11 UTC 2026 — exit status 0

233-no-request-test.log · SHA-256 e727fa5cd0cb68007a0fde25ef9aabb68b47417ab4686109cb1b8c6348b1ce96 — bun test v1.4.2 (744846f84) — 15:09  up 6 days,  6:36, 1 user, load averages: 1.72 1.92 2.02 — Fri Nov 27 20:09:17 UTC 2026 to Fri Nov 27 20:09:22 UTC 2026 — exit status 1 — wait 232-no-request-wait.log

234-no-request-restore.log · SHA-256 dbd2d2e8cafbfcf397ddf9ecccfe9762f7c9d19d648a0f7921ed06370497f38b — zsh /private/tmp/m3-build.U6WP3RU0/restore.zsh packages/adapter-madv-surface/src/live.ts — 15:09  1 user, load averages: 1.82 1.94 2.03 — Fri Nov 27 20:09:22 UTC 2026 to Fri Nov 27 20:09:22 UTC 2026 — exit status 0

235-closed-accepts-edit.log · SHA-256 d9b66082a6848ca97b9a516fe2c90b74399c0e782a3319feea837d8e8017c8e2 — python3 /private/tmp/m3-build.U6WP3RU0/mutation.py packages/adapter-madv-surface/src/live.ts '  function sendEncodedInput(bytes: Uint8Array): boolean { if (closed || !ready || failure) return false;' '  function sendEncodedInput(bytes: Uint8Array): boolean { if (closed || !ready || failure) return true;' — 15:09  1 user, load averages: 1.82 1.94 2.03 — Fri Nov 27 20:09:23 UTC 2026 to Fri Nov 27 20:09:23 UTC 2026 — exit status 0

236-closed-accepts-diff.log · SHA-256 f9e12feed0389146d312bf84cf855c018ddad34dda1272aa85a771daaac03175 — git -C tui diff -- packages/adapter-madv-surface/src/live.ts — 15:09  1 user, load averages: 1.82 1.94 2.03 — Fri Nov 27 20:09:23 UTC 2026 to Fri Nov 27 20:09:23 UTC 2026 — exit status 0

237-closed-accepts-runtime.log · SHA-256 1ca42a8d09cdcec00408509ab6cba4ab394b73ec48c36caf074b6d35c4d9b8c6 — Pinned Bun runtime check — 15:09  up 6 days,  6:37, 1 user, load averages: 1.82 1.94 2.03 — Fri Nov 27 20:09:24 UTC 2026 to Fri Nov 27 20:09:25 UTC 2026 — exit status 0

238-closed-accepts-wait.log · SHA-256 f2d7f65ebd15b846edb62dee43adc2accb5cfbdf08b96f92e312e07734ca6ff9 — zsh /private/tmp/m3-build.U6WP3RU0/quiet.zsh — 15:09  1 user, load averages: 1.82 1.94 2.03 — Fri Nov 27 20:09:25 UTC 2026 to Fri Nov 27 20:09:25 UTC 2026 — exit status 0

239-closed-accepts-test.log · SHA-256 f93b0494d6269cd25e5f29cc199ac08d4965247035ec3d369d5bab4612f88d81 — bun test v1.4.2 (744846f84) — 15:09  up 6 days,  6:37, 1 user, load averages: 2.07 1.99 2.05 — Fri Nov 27 20:09:26 UTC 2026 to Fri Nov 27 20:09:32 UTC 2026 — exit status 1 — wait 238-closed-accepts-wait.log

240-closed-accepts-restore.log · SHA-256 5cbf0314398404b9d55cf3647585eb673bde0881cbf7641473b991ef912a4c79 — zsh /private/tmp/m3-build.U6WP3RU0/restore.zsh packages/adapter-madv-surface/src/live.ts — 15:09  1 user, load averages: 2.15 2.01 2.05 — Fri Nov 27 20:09:32 UTC 2026 to Fri Nov 27 20:09:32 UTC 2026 — exit status 0

241-break-causes.log · SHA-256 9efb334827786d2d4c8d6dd66782dbb02dfadfc3d92ac6061f6833440de1a1f1 — verify_r3_failures — 15:09  1 user, load averages: 2.29 2.04 2.06 — Fri Nov 27 20:09:38 UTC 2026 to Fri Nov 27 20:09:38 UTC 2026 — exit status 0

242-break-ruling.log · SHA-256 52d087b76cc947eb40c2d71af2e87bf6681ec7e888bb08c692b21f1091dba6cf — ruling_on_break — 15:09  1 user, load averages: 2.35 2.06 2.07 — Fri Nov 27 20:09:45 UTC 2026 to Fri Nov 27 20:09:45 UTC 2026 — exit status 0

243-standing-b4.log · SHA-256 05b4837926b6730363aba49d87f13b0337e32f54096040ce0f87ab658a74c560 — sed -n 31,56p tui/docs/decisions/DEC-20261023-01-standing-build-rules.md — 15:09  1 user, load averages: 2.06 2.00 2.05 — Fri Nov 27 20:09:53 UTC 2026 to Fri Nov 27 20:09:53 UTC 2026 — exit status 0

244-preflight-diagnosis.log · SHA-256 7a45edbdfd90689e663ac6585d6d9e3e71e0ff1de26c4819a6a3bfe4ccef2798 — incident_sites — 15:10  1 user, load averages: 1.93 1.98 2.04 — Fri Nov 27 20:10:21 UTC 2026 to Fri Nov 27 20:10:21 UTC 2026 — exit status 0

245-probe-contract.log · SHA-256 4ddd2a9dc807bd9e1caf21148effae6860f5767c2b70491a772dc58806d13d7e — read_probe — 15:10  1 user, load averages: 2.17 2.03 2.06 — Fri Nov 27 20:10:31 UTC 2026 to Fri Nov 27 20:10:31 UTC 2026 — exit status 0

246-halt-inventory.log · SHA-256 f43b7defd4f9f42bf46c551972e11123b6432dc2141cb77b9c5feca4a7fdb666 — halt_inventory — 15:11  1 user, load averages: 5.17 2.84 2.35 — Fri Nov 27 20:11:34 UTC 2026 to Fri Nov 27 20:11:34 UTC 2026 — exit status 0

247-halt-sources.log · SHA-256 00f6dc0f0e4afc6e7b632b86c3cae6803cbcfd7b900242c531b95161d6b17ed0 — halt_source_receipts — 15:11  1 user, load averages: 9.80 3.87 2.72 — Fri Nov 27 20:11:44 UTC 2026 to Fri Nov 27 20:11:44 UTC 2026 — exit status 0

248-halt-diff.log · SHA-256 56a7dde3db6126c43376c1e29f8a471bc68a77bb84e832adf5eb196aa19a2b57 — git -C tui diff a7ceccbe96950b63646edc1dc6cc8590c957bf28 HEAD -- . :!docs/verification/phase-3b-m3-build-log.md :!docs/verification/phase-3b-m3-evidence.md — 15:11  1 user, load averages: 9.80 3.87 2.72 — Fri Nov 27 20:11:44 UTC 2026 to Fri Nov 27 20:11:44 UTC 2026 — exit status 0

249-halt-hashes.log · SHA-256 cf043cec260e5c65722e4a1cbbd16fb054a9ccd678164b653c84be3cdcfd5508 — halt_hashes — 15:11  1 user, load averages: 7.85 3.73 2.69 — Fri Nov 27 20:11:58 UTC 2026 to Fri Nov 27 20:11:58 UTC 2026 — exit status 0

250-write-halt-report.log · SHA-256 d9080127b945921ba8535bb50cbcb395bd1e1bba050d3782df2007272bb6215d — make_halt_report — 15:13  1 user, load averages: 3.71 3.36 2.63 — Fri Nov 27 20:13:06 UTC 2026 to Fri Nov 27 20:13:13 UTC 2026 — exit status 0

251-check-halt-report.log · SHA-256 8210f8a32dc328135e388140c00bb2d6aa96c5980d1065c73f1fa2fddc76bf43 — check_halt_report — 15:13  1 user, load averages: 3.52 3.33 2.63 — Fri Nov 27 20:13:18 UTC 2026 to Fri Nov 27 20:13:18 UTC 2026 — exit status 0

252-resume-checksums.log · SHA-256 37f633c9ec6d0e742fdf81b27b8749f17252129797ba98b2b7c62eed8e2644cc — (cd prompt && shasum -a 256 -c SHA256.txt) — 16:05  1 user, load averages: 1.85 2.12 2.72 — Fri Nov 27 21:05:57 UTC 2026 to Fri Nov 27 21:05:57 UTC 2026 — exit status 0

253-resume-prompt.log · SHA-256 02aa55737b0d33cfb70da774faf4d886ad98d09e3b44f9ffa2443fbc9581bc7f — ls prompt — 16:05  1 user, load averages: 1.85 2.12 2.72 — Fri Nov 27 21:05:57 UTC 2026 to Fri Nov 27 21:05:57 UTC 2026 — exit status 0

254-resume-version.log · SHA-256 34983ebe2fb1acc8800ddc48508faf13411d0707f274fe98caaed71c1df5d06d — /Users/michaeldaley/builds/codex-governed-0.167.0/node_modules/.bin/codex --version — 16:05  1 user, load averages: 1.85 2.12 2.72 — Fri Nov 27 21:05:57 UTC 2026 to Fri Nov 27 21:05:57 UTC 2026 — exit status 0

255-resume-head.log · SHA-256 639a6509db46452bfb0e91d2da2239336c8f914341b6bc6836f256fb642aefeb — git -C tui rev-parse HEAD — 16:05  1 user, load averages: 1.85 2.12 2.72 — Fri Nov 27 21:05:57 UTC 2026 to Fri Nov 27 21:05:57 UTC 2026 — exit status 0

256-resume-branch.log · SHA-256 dbd2e68c21368292ad3d5d95fd6a21b282872cccac4c7c1182818c79aaa8e788 — git -C tui branch --show-current — 16:05  1 user, load averages: 1.85 2.12 2.72 — Fri Nov 27 21:05:57 UTC 2026 to Fri Nov 27 21:05:57 UTC 2026 — exit status 0

257-resume-tree.log · SHA-256 996d039b6495c803484ab5a9ed430acfb42a09ee2beb0580dc64eae1a34de481 — git -C tui status --porcelain --untracked-files=all — 16:05  1 user, load averages: 1.85 2.12 2.72 — Fri Nov 27 21:05:57 UTC 2026 to Fri Nov 27 21:05:57 UTC 2026 — exit status 0

258-resume-stash.log · SHA-256 a716a8e1464f9fa357b733f0b39dc1f2e2d2b36ab4f23112c2afebbcbe0e52ad — git -C tui stash list — 16:05  1 user, load averages: 1.85 2.12 2.72 — Fri Nov 27 21:05:57 UTC 2026 to Fri Nov 27 21:05:57 UTC 2026 — exit status 0

259-resume-pr.log · SHA-256 f1e30391d01a5f0cad5d853d7f87738586c6e88be791d6385458f86c52e14fba — ls -A pr — 16:05  1 user, load averages: 1.85 2.12 2.72 — Fri Nov 27 21:05:57 UTC 2026 to Fri Nov 27 21:05:57 UTC 2026 — exit status 0

260-resume-halt-hash.log · SHA-256 2071298c79095b2c3ba5aa1c07b3270c519b8c8e3a0ccbf8fff908e7bbd4001c — shasum -a 256 pr/m3-halt-1-report.md — 16:05  1 user, load averages: 1.85 2.12 2.72 — Fri Nov 27 21:05:58 UTC 2026 to Fri Nov 27 21:05:58 UTC 2026 — exit status 0

261-resume-logs.log · SHA-256 e6b561649cd0f49e060c35d268f7fe89ae7c07ca86e563273d7863d5362c8a98 — python3 - <<'PY' from pathlib import Path import re paths=sorted(Path("logs").iterdir()) numbers=[] for p in paths: m=re.fullmatch(r"([0-9]{3,})-[a-zA-Z0-9-]+\.log",p.name) if not m or not p.is_file(): raise SystemExit("unexpected log entry: " + p.name) numbers.append(int(m.group(1))) if numbers != list(range(1,262)): raise SystemExit("log number mismatch") print("001 to 251 present exactly once; 252 to 261 are the resume checks.") PY — 16:05  1 user, load averages: 1.85 2.12 2.72 — Fri Nov 27 21:05:58 UTC 2026 to Fri Nov 27 21:05:58 UTC 2026 — exit status 0

262-resume-last-log.log · SHA-256 2c1d79295b48863dc5e037e4e66b3774b269e9c583f438958c9b4972cfd6adeb — shasum -a 256 logs/251-check-halt-report.log — 16:05  1 user, load averages: 1.85 2.12 2.72 — Fri Nov 27 21:05:58 UTC 2026 to Fri Nov 27 21:05:58 UTC 2026 — exit status 0

263-resume-evidence.log · SHA-256 098b3cb7c76bc2c1adeb89c5d2c6ce85d8c29f780f58041b02418445a9dc434b — ls -A evidence — 16:05  1 user, load averages: 1.85 2.12 2.72 — Fri Nov 27 21:05:58 UTC 2026 to Fri Nov 27 21:05:58 UTC 2026 — exit status 0

264-resume-prompt-hashes.log · SHA-256 e56f905e599d62620458bee897b6ff5b1fa23cb1d043e452025bfb89987a35ef — cat prompt/SHA256.txt — 16:05  1 user, load averages: 1.85 2.12 2.72 — Fri Nov 27 21:05:58 UTC 2026 to Fri Nov 27 21:05:58 UTC 2026 — exit status 0

265-resume-record.log · SHA-256 6b80588611465ef9878696cc31a43850705ee1f34ae655cd748f4357c3466ad1 — resume_record — 16:06  1 user, load averages: 1.93 2.13 2.71 — Fri Nov 27 21:06:12 UTC 2026 to Fri Nov 27 21:06:13 UTC 2026 — exit status 0

266-resume-halt-report.log · SHA-256 cb67459efd90740f4c2c7cee029853f5ef685fb82dbc6e6981aaa21e7f565648 — save_resume_halt — 16:06  1 user, load averages: 2.20 2.15 2.69 — Fri Nov 27 21:06:47 UTC 2026 to Fri Nov 27 21:06:47 UTC 2026 — exit status 0

267-resume-report-check.log · SHA-256 14348fc2009d0e0a9d26030c9ca77ace88552d642d1b449d514de31855e130f7 — awk '/\[|\]|^---$|[ \t]$/ {bad++} END {print "format violations",bad+0; exit (bad>0)}' pr/m3-report.md — 16:06  1 user, load averages: 2.20 2.15 2.69 — Fri Nov 27 21:06:47 UTC 2026 to Fri Nov 27 21:06:47 UTC 2026 — exit status 0

268-resume-report-receipt.log · SHA-256 6bc85dcbfa61282ac074b979d30da0fbb4af2efc05ca87ed3ceb6f23e94c2a52 — shasum -a 256 pr/m3-report.md logs/266-resume-halt-report.log logs/267-resume-report-check.log — 16:06  1 user, load averages: 2.20 2.15 2.69 — Fri Nov 27 21:06:47 UTC 2026 to Fri Nov 27 21:06:47 UTC 2026 — exit status 0

269-resume2-checksums.log · SHA-256 f497fcfa36a21009846ddf65ffcbaae21c00b21b2ec8afb0a14fd7b36a4e5bd6 — (cd prompt && shasum -a 256 -c SHA256.txt) — 17:09  1 user, load averages: 2.46 2.07 2.04 — Fri Nov 27 22:09:28 UTC 2026 to Fri Nov 27 22:09:28 UTC 2026 — exit status 0

270-resume2-prompt.log · SHA-256 17ce233d2f1f5c459fad8b3fea23711d5c25d75b8cf83835830d39853e45f889 — ls -A prompt — 17:09  1 user, load averages: 2.46 2.07 2.04 — Fri Nov 27 22:09:28 UTC 2026 to Fri Nov 27 22:09:28 UTC 2026 — exit status 0

271-resume2-version.log · SHA-256 14cbb4e7133598667f6bc8a7898145634f17d89b994ccbad8d54e0ac117e0f14 — /Users/michaeldaley/builds/codex-governed-0.167.0/node_modules/.bin/codex --version — 17:09  1 user, load averages: 2.46 2.07 2.04 — Fri Nov 27 22:09:28 UTC 2026 to Fri Nov 27 22:09:28 UTC 2026 — exit status 0

272-resume2-head.log · SHA-256 3f84837a2bd903c593ec263cfd60ffe16953a3c6032348f119a15f4a14ec4378 — git -C tui rev-parse HEAD — 17:09  1 user, load averages: 2.46 2.07 2.04 — Fri Nov 27 22:09:28 UTC 2026 to Fri Nov 27 22:09:28 UTC 2026 — exit status 0

273-resume2-branch.log · SHA-256 46fe74af82e07b9af88098ca899f6948172fd372fed60e37c991e9e8f8d49cf5 — git -C tui branch --show-current — 17:09  1 user, load averages: 2.46 2.07 2.04 — Fri Nov 27 22:09:28 UTC 2026 to Fri Nov 27 22:09:28 UTC 2026 — exit status 0

274-resume2-tree.log · SHA-256 b0030493b30cbdeedf8e3cf2835741628dacb53fa42d066271987fa16242c435 — git -C tui status --porcelain --untracked-files=all — 17:09  1 user, load averages: 2.46 2.07 2.04 — Fri Nov 27 22:09:28 UTC 2026 to Fri Nov 27 22:09:28 UTC 2026 — exit status 0

275-resume2-stash.log · SHA-256 a2d4eaab20243edf27874ea9fbd69d7548d1bfecd6789ee9bd32e824b071bd5d — git -C tui stash list — 17:09  1 user, load averages: 2.46 2.07 2.04 — Fri Nov 27 22:09:28 UTC 2026 to Fri Nov 27 22:09:28 UTC 2026 — exit status 0

276-resume2-pr.log · SHA-256 896d5bb31f18982cc7d95430882cb062a731ebbf1de597e736cceceb28ea9a60 — ls -A pr — 17:09  1 user, load averages: 2.46 2.07 2.04 — Fri Nov 27 22:09:28 UTC 2026 to Fri Nov 27 22:09:28 UTC 2026 — exit status 0

277-resume2-reports.log · SHA-256 ec50cf3e8c9d0626016ee964425aae5eca6f74142807fe8573a95caf4801bf1e — shasum -a 256 pr/m3-halt-1-report.md pr/m3-halt-2-report.md — 17:09  1 user, load averages: 2.46 2.07 2.04 — Fri Nov 27 22:09:28 UTC 2026 to Fri Nov 27 22:09:29 UTC 2026 — exit status 0

278-resume2-logs.log · SHA-256 40f6403e58791857c6a62329d67c95d6dcd1d5e5afb2ae7ef69fbdabecd4096b — python3 - <<'PY' from pathlib import Path import re paths=sorted(Path("logs").iterdir()) numbers=[] for p in paths: m=re.fullmatch(r"(\d{3,})-[a-zA-Z0-9-]+\.log",p.name) if not m or not p.is_file(): raise SystemExit("unexpected log entry") numbers.append(int(m.group(1))) if numbers!=list(range(1,279)): raise SystemExit("log numbers differ") print("001 through 268 present once, followed by this resume's logs 269 through 278.") PY — 17:09  1 user, load averages: 2.46 2.07 2.04 — Fri Nov 27 22:09:29 UTC 2026 to Fri Nov 27 22:09:29 UTC 2026 — exit status 0

279-resume2-receipt.log · SHA-256 e26b9e1280a6b229ce28cff3db4b8dcffc65e0b2def93d5c3b97c17c58c96161 — shasum -a 256 logs/268-resume-report-receipt.log — 17:09  1 user, load averages: 2.46 2.07 2.04 — Fri Nov 27 22:09:29 UTC 2026 to Fri Nov 27 22:09:29 UTC 2026 — exit status 0

280-resume2-evidence.log · SHA-256 59eec4261d2a9a538bbc401d879d235c6e65467cebd7db7240f014dd80c5cf63 — ls -A evidence — 17:09  1 user, load averages: 2.46 2.07 2.04 — Fri Nov 27 22:09:29 UTC 2026 to Fri Nov 27 22:09:29 UTC 2026 — exit status 0

281-resume2-prompt-hashes.log · SHA-256 03159f28ad1289eab4c90e66bfcdd47a61f3c08df69b55f427b5c9eef388e67f — cat prompt/SHA256.txt — 17:09  1 user, load averages: 2.46 2.07 2.04 — Fri Nov 27 22:09:29 UTC 2026 to Fri Nov 27 22:09:29 UTC 2026 — exit status 0

282-r4-entry.log · SHA-256 16d1b4571d9d0d2985e849d76dcffb6198d8107b08902c85b9cbd19f3fc2786b — read_r4 — 17:09  1 user, load averages: 3.07 2.20 2.08 — Fri Nov 27 22:09:34 UTC 2026 to Fri Nov 27 22:09:34 UTC 2026 — exit status 0

283-r4-layout.log · SHA-256 069b3fe23b77565f0260f3adf48ec36ab3b877afb2f45223135902941354f08c — read_sizes — 17:09  1 user, load averages: 4.58 2.54 2.20 — Fri Nov 27 22:09:45 UTC 2026 to Fri Nov 27 22:09:45 UTC 2026 — exit status 0

284-r4-client-contract.log · SHA-256 3041f44d516ef1ebcdea12829f6ebf5e8f21d4124016f3167789b8ebd105e973 — r4_contract — 17:09  1 user, load averages: 5.64 2.90 2.34 — Fri Nov 27 22:09:56 UTC 2026 to Fri Nov 27 22:09:56 UTC 2026 — exit status 0

285-layout-api.log · SHA-256 43d2757229137bcad902bbd944bac1d6e67d77542964e04eeec8b47792e39109 — layout_api — 17:10  1 user, load averages: 5.35 2.89 2.34 — Fri Nov 27 22:10:04 UTC 2026 to Fri Nov 27 22:10:04 UTC 2026 — exit status 0

286-r4-edit.log · SHA-256 9596bfc38e2e5296634e41b1feef94f91b476887f784a8b8f8484a1644555192 — write_r4 — 17:10  1 user, load averages: 4.28 2.95 2.39 — Fri Nov 27 22:10:53 UTC 2026 to Fri Nov 27 22:10:53 UTC 2026 — exit status 0

287-r4-test-api.log · SHA-256 ddb174b539ee4eb4cee0a5088860b0b2742b89c8a6253ef878efd136dbb89544 — input_test_apis — 17:11  2 users, load averages: 3.94 2.90 2.38 — Fri Nov 27 22:11:00 UTC 2026 to Fri Nov 27 22:11:00 UTC 2026 — exit status 0

288-r4-tests.log · SHA-256 ccca545736587242d5d1b1ecfe17b8ad584aad72f9f609c9b68312f23e2625d4 — r4_tests — 17:11  2 users, load averages: 2.65 2.72 2.34 — Fri Nov 27 22:11:53 UTC 2026 to Fri Nov 27 22:11:53 UTC 2026 — exit status 0

289-r4-runtime.log · SHA-256 87ead59c8a6a11ef11fc6b0ceb5ec8d1c6165d4c21d04794a8308d32725cb162 — Pinned Bun runtime check — 17:12  up 6 days,  8:39, 2 users, load averages: 2.02 2.57 2.30 — Fri Nov 27 22:12:23 UTC 2026 to Fri Nov 27 22:12:23 UTC 2026 — exit status 0

290-r4-types.log · SHA-256 4ea66d951de0067b77a63844bdf596825ba947304bef330d7721206461208419 — bunx tsc --noEmit — 17:12  up 6 days,  8:39, 2 users, load averages: 2.02 2.57 2.30 — Fri Nov 27 22:12:24 UTC 2026 to Fri Nov 27 22:12:27 UTC 2026 — exit status 0

291-r4-wait.log · SHA-256 8050cf5d50385b459fc429570aefd5bdbcfe47cef91f4fbe4c32837210fe2a34 — zsh /private/tmp/m3-build.U6WP3RU0/quiet.zsh — 17:12  2 users, load averages: 2.18 2.59 2.31 — Fri Nov 27 22:12:27 UTC 2026 to Fri Nov 27 22:12:57 UTC 2026 — exit status 0

292-r4-tests.log · SHA-256 7d4667358c7a82b44b6f7d5b496fea6094db08fc714dc1327e995782b83a69a1 — bun test v1.4.2 (744846f84) — 17:13  up 6 days,  8:40, 3 users, load averages: 2.16 2.50 2.29 — Fri Nov 27 22:13:21 UTC 2026 to Fri Nov 27 22:13:30 UTC 2026 — exit status 1 — wait 291-r4-wait.log

293-r4-load-review.log · SHA-256 a4a0d1111dd59fd4ffadbecdd7d90ad4071b73117ec78a4fdc2b74ead187c6c1 — r4_run_ruling — 17:13  3 users, load averages: 2.41 2.53 2.30 — Fri Nov 27 22:13:41 UTC 2026 to Fri Nov 27 22:13:41 UTC 2026 — exit status 0

294-r4-halt-state.log · SHA-256 d4ae438073b709c86f613a475898ec660cf8a4d1849c193196ef12927bf0f552 — halt_r4_inputs — 17:13  4 users, load averages: 2.28 2.50 2.30 — Fri Nov 27 22:13:52 UTC 2026 to Fri Nov 27 22:13:52 UTC 2026 — exit status 0

295-r4-halt-input.log · SHA-256 fcfe81587d1c63b4c1ad5bdeb045ca065f24d289faa8ec04dbd15db59fcc7e17 — report_mock_keys — 17:13  3 users, load averages: 2.42 2.53 2.31 — Fri Nov 27 22:13:59 UTC 2026 to Fri Nov 27 22:13:59 UTC 2026 — exit status 0

296-r4-halt-report.log · SHA-256 1403f7b655fbb11c4fd6d07b530918fffd4350e136e186acf38f123b41c58abf — write_r4_halt — 17:14  4 users, load averages: 1.99 2.42 2.28 — Fri Nov 27 22:14:45 UTC 2026 to Fri Nov 27 22:14:45 UTC 2026 — exit status 0

297-r4-report-format.log · SHA-256 ff32b36cf8052b31850f76e282e5532e4b5258eda89a521cd32b37ccad1144c9 — awk '/\[|\]|^---$|[ \t]$/ {bad++} END {print "format violations",bad+0; exit (bad>0)}' pr/m3-report.md — 17:14  4 users, load averages: 1.99 2.42 2.28 — Fri Nov 27 22:14:45 UTC 2026 to Fri Nov 27 22:14:45 UTC 2026 — exit status 0

298-r4-report-receipt.log · SHA-256 51b17dd376b91d337a27ade7353829199594804cff1da5a7ac78c324d99a6f9e — shasum -a 256 pr/m3-report.md logs/296-r4-halt-report.log logs/297-r4-report-format.log — 17:14  4 users, load averages: 1.99 2.42 2.28 — Fri Nov 27 22:14:45 UTC 2026 to Fri Nov 27 22:14:45 UTC 2026 — exit status 0

299-resume3-checksums.log · SHA-256 806285d6ce8977bbcfa4f0a2790131f66f482898fc0abc492628308c9ae0281f — (cd prompt && shasum -a 256 -c SHA256.txt) — 17:58  6 users, load averages: 2.23 2.63 2.28 — Fri Nov 27 22:58:25 UTC 2026 to Fri Nov 27 22:58:25 UTC 2026 — exit status 0

300-resume3-prompt.log · SHA-256 3503f432e3357e32747aa048659a2a9192ba4b66346e036b84e6716cb59153a5 — ls -A prompt — 17:58  6 users, load averages: 2.23 2.63 2.28 — Fri Nov 27 22:58:25 UTC 2026 to Fri Nov 27 22:58:25 UTC 2026 — exit status 0

301-resume3-version.log · SHA-256 e96f02b7d7302d70737ceaca1f40f310152d29d7b2a45fcd4bdf0681fb4d79ec — /Users/michaeldaley/builds/codex-governed-0.167.0/node_modules/.bin/codex --version — 17:58  6 users, load averages: 2.23 2.63 2.28 — Fri Nov 27 22:58:25 UTC 2026 to Fri Nov 27 22:58:25 UTC 2026 — exit status 0

302-resume3-head.log · SHA-256 f0fa2bc7128df11c12ad22014539fb36e294e51351f36e7385ffb98ca3817fb2 — git -C tui rev-parse HEAD — 17:58  6 users, load averages: 2.23 2.63 2.28 — Fri Nov 27 22:58:25 UTC 2026 to Fri Nov 27 22:58:25 UTC 2026 — exit status 0

303-resume3-branch.log · SHA-256 7f776e74a3bd3d9e797653fc298b96eaaf1fd8d925a2d32240e92aa3830fe4a8 — git -C tui branch --show-current — 17:58  6 users, load averages: 2.23 2.63 2.28 — Fri Nov 27 22:58:25 UTC 2026 to Fri Nov 27 22:58:25 UTC 2026 — exit status 0

304-resume3-index.log · SHA-256 ee0ba26eb48f5bc4763d24a7dfa1f123d65a57c36da7b4f6d1dd78eba42e876b — git -C tui diff --cached --name-status — 17:58  6 users, load averages: 2.23 2.63 2.28 — Fri Nov 27 22:58:25 UTC 2026 to Fri Nov 27 22:58:25 UTC 2026 — exit status 0

305-resume3-stash.log · SHA-256 964c9c2ef28ee81064036b9e6ceb60667e8ad9dce597c301e5d527076785b632 — git -C tui stash list — 17:58  6 users, load averages: 2.23 2.63 2.28 — Fri Nov 27 22:58:25 UTC 2026 to Fri Nov 27 22:58:25 UTC 2026 — exit status 0

306-resume3-tree.log · SHA-256 422c38f38e970cb0fb540b47c88296fec3f19e39cf47edff622c234366f83d89 — git -C tui status --porcelain --untracked-files=all — 17:58  6 users, load averages: 2.23 2.63 2.28 — Fri Nov 27 22:58:26 UTC 2026 to Fri Nov 27 22:58:26 UTC 2026 — exit status 0

307-resume3-files.log · SHA-256 dfa258107f97c2928c1d91d4e58e37921a9df83f5876eab30bf4a425a3d538b5 — shasum -a 256 tui/apps/madbridge/src/tui/App.tsx tui/apps/madbridge/src/tui/components/DockStrip.tsx tui/apps/madbridge/src/tui/panes/AntigravityPane.tsx tui/apps/madbridge/src/tui/panes/ClaudePane.tsx tui/apps/madbridge/src/tui/live/line-buffer.ts tui/test/phase3b/input-view.tsx tui/test/phase3b/line-input.test.tsx tui/test/phase3b/usable-input.test.tsx tui/test/phase3b/usable-input.tsx — 17:58  6 users, load averages: 2.23 2.63 2.28 — Fri Nov 27 22:58:26 UTC 2026 to Fri Nov 27 22:58:26 UTC 2026 — exit status 0

308-resume3-pr.log · SHA-256 4552d9e6ed79bc2fe29bda42930adae726d9a36fd134f56fbce21ecbdf5266d4 — ls -A pr — 17:58  6 users, load averages: 2.23 2.63 2.28 — Fri Nov 27 22:58:26 UTC 2026 to Fri Nov 27 22:58:26 UTC 2026 — exit status 0

309-resume3-reports.log · SHA-256 1c7f564a6231f47f87e18b47152b05238f04f11ef22698e72d04fba48e463a1b — shasum -a 256 pr/m3-halt-1-report.md pr/m3-halt-2-report.md pr/m3-halt-3-report.md — 17:58  6 users, load averages: 2.23 2.63 2.28 — Fri Nov 27 22:58:26 UTC 2026 to Fri Nov 27 22:58:26 UTC 2026 — exit status 0

310-resume3-logs.log · SHA-256 a50d69497b811eb093a29f3984ac0c3a2436944bb88e014f9b93c7376827d5f7 — python3 - <<'PY' from pathlib import Path import re p=sorted(Path("logs").iterdir()) assert all(x.is_file() and re.fullmatch(r"\d{3,}-[A-Za-z0-9-]+\.log",x.name) for x in p) assert [int(x.name.split("-",1)[0]) for x in p]==list(range(1,311)) print("001 through 298 present once, followed by resume logs 299 through 310.") PY — 17:58  6 users, load averages: 2.23 2.63 2.28 — Fri Nov 27 22:58:26 UTC 2026 to Fri Nov 27 22:58:26 UTC 2026 — exit status 0

311-resume3-receipt.log · SHA-256 776762f10e4add224372b5715c4ea3b4d89add07a294438abeb222d42407bd79 — shasum -a 256 logs/298-r4-report-receipt.log — 17:58  6 users, load averages: 2.23 2.63 2.28 — Fri Nov 27 22:58:26 UTC 2026 to Fri Nov 27 22:58:26 UTC 2026 — exit status 0

312-resume3-evidence.log · SHA-256 ab62cd5fcc1f9002d53de94812c1f8202e889ceb973e79fca678b0c0eee84b72 — ls -A evidence — 17:58  6 users, load averages: 2.05 2.59 2.27 — Fri Nov 27 22:58:26 UTC 2026 to Fri Nov 27 22:58:26 UTC 2026 — exit status 0

313-resume3-prompt-hashes.log · SHA-256 f7e0240decdf0bfe8c03ef5ef40464e350960f120b59d40d944073eed65752cf — cat prompt/SHA256.txt — 17:58  6 users, load averages: 2.05 2.59 2.27 — Fri Nov 27 22:58:26 UTC 2026 to Fri Nov 27 22:58:26 UTC 2026 — exit status 0

314-correct-r4.log · SHA-256 1184a018527745d2821b71fe374825768e3db55559faced006caee522db9df05 — correct_r4 — 17:58  6 users, load averages: 1.89 2.53 2.25 — Fri Nov 27 22:58:41 UTC 2026 to Fri Nov 27 22:58:41 UTC 2026 — exit status 0

315-r4-resume-runtime.log · SHA-256 af0b3a27b8a8da24274d98e7e60593ae83615d6b8d742a5d028fd9c05949f6f0 — Pinned Bun runtime check — 18:01  up 6 days,  9:29, 6 users, load averages: 1.93 2.21 2.16 — Fri Nov 27 23:01:42 UTC 2026 to Fri Nov 27 23:01:42 UTC 2026 — exit status 0

316-r4-corrected-wait.log · SHA-256 3b14dee2c83a9e550ebdde7a75d1944e3f57605bd58e14fa1c8af1a53ef10e38 — zsh /private/tmp/m3-build.U6WP3RU0/quiet.zsh — 18:01  up 6 days,  9:29, 6 users, load averages: 1.93 2.21 2.16 — Fri Nov 27 23:01:43 UTC 2026 to Fri Nov 27 23:01:43 UTC 2026 — exit status 0

317-r4-corrected.log · SHA-256 e3c933dd2e1efe029367765e8d840b587234e6a3d4bcaa1cb99cfb2764c67d3e — bun test v1.4.2 (744846f84) — 18:01  up 6 days,  9:29, 6 users, load averages: 1.93 2.21 2.16 — Fri Nov 27 23:01:43 UTC 2026 to Fri Nov 27 23:01:47 UTC 2026 — exit status 0 — wait 316-r4-corrected-wait.log

318-r4-message.log · SHA-256 fed1ca91985221cee44c6c3697f2058a2a5f705897a73f636d4bd949dc131186 — r4_message — 18:02  6 users, load averages: 2.93 2.41 2.23 — Fri Nov 27 23:02:00 UTC 2026 to Fri Nov 27 23:02:00 UTC 2026 — exit status 0

319-r4-message-check.log · SHA-256 60559420fcadd645f00faad5f2cf1676dd2b0024477f4777b3c67213970e78c1 — zsh /private/tmp/m3-build.U6WP3RU0/check-message.zsh /private/tmp/m3-build.U6WP3RU0/message-5 — 18:02  6 users, load averages: 2.93 2.41 2.23 — Fri Nov 27 23:02:00 UTC 2026 to Fri Nov 27 23:02:00 UTC 2026 — exit status 0

320-r4-stage.log · SHA-256 45b48544fff516f7f7f206d7133bff072d6a205ce91f97e52544d2116682aa9b — git -C tui add apps/madbridge/src/tui/App.tsx apps/madbridge/src/tui/live/line-buffer.ts apps/madbridge/src/tui/panes/ClaudePane.tsx apps/madbridge/src/tui/panes/AntigravityPane.tsx apps/madbridge/src/tui/components/DockStrip.tsx test/phase3b/input-view.tsx test/phase3b/line-input.test.tsx test/phase3b/usable-input.tsx test/phase3b/usable-input.test.tsx — 18:02  6 users, load averages: 2.93 2.41 2.23 — Fri Nov 27 23:02:00 UTC 2026 to Fri Nov 27 23:02:00 UTC 2026 — exit status 0

321-r4-commit.log · SHA-256 400ed1755cc6f43779e7543708850dfc283b0f82215b1706be6e1e0f8ebc4d05 — git -C tui commit -F /private/tmp/m3-build.U6WP3RU0/message-5 — 18:02  6 users, load averages: 3.18 2.47 2.25 — Fri Nov 27 23:02:06 UTC 2026 to Fri Nov 27 23:02:06 UTC 2026 — exit status 0

322-r4-oracles.log · SHA-256 2e1da13195171ef09dbabc81355392e0399369125c3b79003be4f99a2f56a55b — r4_oracles — 18:02  6 users, load averages: 3.18 2.47 2.25 — Fri Nov 27 23:02:06 UTC 2026 to Fri Nov 27 23:02:06 UTC 2026 — exit status 0

323-assertion-checker.log · SHA-256 3ea3460d28a01aefe635f7ca3c53390010baebcb3f556ae07b9b8e2dfe330d43 — review_script — 18:02  6 users, load averages: 3.51 2.58 2.29 — Fri Nov 27 23:02:19 UTC 2026 to Fri Nov 27 23:02:19 UTC 2026 — exit status 0

324-before-enter-edit.log · SHA-256 bf9b61fbeb23c1706a2ea1a22a0cca59ca1dce154fc1fb6ecbd6e45a1409792f — python3 /private/tmp/m3-build.U6WP3RU0/mutation.py apps/madbridge/src/tui/live/line-buffer.ts 'for (const ch of key) this.before.push(ch);' 'for (const ch of key) this.before.push(ch); void this.command({ line: key });' — 18:02  6 users, load averages: 3.24 2.59 2.31 — Fri Nov 27 23:02:47 UTC 2026 to Fri Nov 27 23:02:47 UTC 2026 — exit status 0

325-before-enter-diff.log · SHA-256 99286fb9cf233bf3c008faa44712349a540b3e6545de46fbfad790d8b2ed7a85 — git -C tui diff -- apps/madbridge/src/tui/live/line-buffer.ts — 18:02  6 users, load averages: 3.62 2.68 2.34 — Fri Nov 27 23:02:47 UTC 2026 to Fri Nov 27 23:02:47 UTC 2026 — exit status 0

326-before-enter-runtime.log · SHA-256 efdc8ce1002abc291ef1654ff4f0962382093648bc478b5f2dc4b2350b1592fc — Pinned Bun runtime check — 18:02  up 6 days,  9:30, 6 users, load averages: 3.62 2.68 2.34 — Fri Nov 27 23:02:51 UTC 2026 to Fri Nov 27 23:02:52 UTC 2026 — exit status 0

327-before-enter-wait.log · SHA-256 d4769d8bd7b925e10ae74eed76a61659d65ab4b37850c596e85d719a14d9622e — zsh /private/tmp/m3-build.U6WP3RU0/quiet.zsh — 18:02  up 6 days,  9:30, 6 users, load averages: 3.33 2.64 2.33 — Fri Nov 27 23:02:53 UTC 2026 to Fri Nov 27 23:06:54 UTC 2026 — exit status 0

328-before-enter-test.log · SHA-256 e5ec9733e3635fd7847b687d89242d7e8596340b412c28ed5e18eadf758a0ad9 — bun test v1.4.2 (744846f84) — 18:06  up 6 days,  9:34, 6 users, load averages: 1.88 2.35 2.28 — Fri Nov 27 23:06:54 UTC 2026 to Fri Nov 27 23:06:55 UTC 2026 — exit status 1 — wait 327-before-enter-wait.log

329-before-enter-restore.log · SHA-256 f45a155a7a74b057cee1467ca47bffd368356d94d54e63b106e39357a5cacef8 — zsh /private/tmp/m3-build.U6WP3RU0/restore.zsh apps/madbridge/src/tui/live/line-buffer.ts — 18:06  6 users, load averages: 1.88 2.35 2.28 — Fri Nov 27 23:06:55 UTC 2026 to Fri Nov 27 23:06:55 UTC 2026 — exit status 0

330-before-enter-proof.log · SHA-256 b296d67249d5f41cc7d9c052c0ffe14fe9df8274dafde692002b4e34f530d4de — python3 /private/tmp/m3-build.U6WP3RU0/assertion.py logs/328-before-enter-test.log test/phase3b/line-input.test.tsx 'only Enter submits one encoded focused line and other focus sends nothing' 16 — 18:06  6 users, load averages: 1.88 2.35 2.28 — Fri Nov 27 23:06:55 UTC 2026 to Fri Nov 27 23:06:55 UTC 2026 — exit status 0

331-empty-line-edit.log · SHA-256 064d8fbb1cb8dcf98ac669333c5a71b4da64b411fc641f7f2a89a60b5738245f — python3 /private/tmp/m3-build.U6WP3RU0/mutation.py apps/madbridge/src/tui/live/line-buffer.ts 'if (line.length > 0) void this.command({ line });' 'void this.command({ line });' — 18:06  6 users, load averages: 1.88 2.35 2.28 — Fri Nov 27 23:06:55 UTC 2026 to Fri Nov 27 23:06:55 UTC 2026 — exit status 0

332-empty-line-diff.log · SHA-256 cde082103c351fb9c903c8a3ca43b398212dff4c4ae8754a31e04a6b32b3c0a4 — git -C tui diff -- apps/madbridge/src/tui/live/line-buffer.ts — 18:06  6 users, load averages: 1.88 2.35 2.28 — Fri Nov 27 23:06:56 UTC 2026 to Fri Nov 27 23:06:56 UTC 2026 — exit status 0

333-empty-line-runtime.log · SHA-256 5ca8e4bfa0a23ddf581fa8e5c9cceb2873d076262850d4912a1772ddeca4e651 — Pinned Bun runtime check — 18:14  up 6 days,  9:41, 6 users, load averages: 1.61 1.83 2.04 — Fri Nov 27 23:14:11 UTC 2026 to Fri Nov 27 23:14:11 UTC 2026 — exit status 0

334-empty-line-wait.log · SHA-256 3d471f0f6b3d692a0209532563517ac453feb83ac27972be2fe984e535b9e7df — zsh /private/tmp/m3-build.U6WP3RU0/quiet.zsh — 18:14  up 6 days,  9:41, 6 users, load averages: 1.88 1.89 2.06 — Fri Nov 27 23:14:12 UTC 2026 to Fri Nov 27 23:14:12 UTC 2026 — exit status 0

335-empty-line-test.log · SHA-256 51ade4b3bb7d18e3396a683615ae1218a59b8f92f289c5b2438fa92a97fef0c4 — bun test v1.4.2 (744846f84) — 18:14  up 6 days,  9:41, 6 users, load averages: 1.88 1.89 2.06 — Fri Nov 27 23:14:12 UTC 2026 to Fri Nov 27 23:14:14 UTC 2026 — exit status 1 — wait 334-empty-line-wait.log

336-empty-line-restore.log · SHA-256 d5ee04ff0f32c8558495355d9426261047ae0b0827aeadb0f89e919ad629e5e7 — zsh /private/tmp/m3-build.U6WP3RU0/restore.zsh apps/madbridge/src/tui/live/line-buffer.ts — 18:14  6 users, load averages: 1.88 1.89 2.06 — Fri Nov 27 23:14:14 UTC 2026 to Fri Nov 27 23:14:14 UTC 2026 — exit status 0

337-empty-line-proof.log · SHA-256 e087ea1725639cf94643e0ac07ae7f7724843772b7d03e464779cf268fa9d7d9 — python3 /private/tmp/m3-build.U6WP3RU0/assertion.py logs/335-empty-line-test.log test/phase3b/line-input.test.tsx 'only Enter submits one encoded focused line and other focus sends nothing' 31 — 18:14  6 users, load averages: 1.88 1.89 2.06 — Fri Nov 27 23:14:14 UTC 2026 to Fri Nov 27 23:14:14 UTC 2026 — exit status 0

338-wrong-resize-edit.log · SHA-256 93d3b14dd31fb4c7cb5bb1c78cef70cb1d8147ba1028b20b667b4f2f91d33283 — python3 /private/tmp/m3-build.U6WP3RU0/mutation.py apps/madbridge/src/tui/live/line-buffer.ts 'if ("size" in action && snapshot.activeWriterExecutionId !== id) return;' '' — 18:14  6 users, load averages: 1.88 1.89 2.06 — Fri Nov 27 23:14:14 UTC 2026 to Fri Nov 27 23:14:14 UTC 2026 — exit status 0

339-wrong-resize-diff.log · SHA-256 553f5cf5fa9dc3cda1067f44953d491a8feded55c8c2db9b482633f70e7ab6a6 — git -C tui diff -- apps/madbridge/src/tui/live/line-buffer.ts — 18:14  6 users, load averages: 1.88 1.89 2.06 — Fri Nov 27 23:14:15 UTC 2026 to Fri Nov 27 23:14:15 UTC 2026 — exit status 0

340-wrong-resize-runtime.log · SHA-256 e59ab07e344b4aed9802bec68551e5f186e2adef9293f35ee88573ba94643332 — Pinned Bun runtime check — 18:14  up 6 days,  9:41, 6 users, load averages: 1.88 1.89 2.06 — Fri Nov 27 23:14:16 UTC 2026 to Fri Nov 27 23:14:16 UTC 2026 — exit status 0

341-wrong-resize-wait.log · SHA-256 59d0882b5e3a33a1bad858f6bf2497ad8dd613278892d925a8bdd9a48b0e0f81 — zsh /private/tmp/m3-build.U6WP3RU0/quiet.zsh — 18:14  up 6 days,  9:41, 6 users, load averages: 1.97 1.90 2.07 — Fri Nov 27 23:14:17 UTC 2026 to Fri Nov 27 23:14:17 UTC 2026 — exit status 0

342-wrong-resize-test.log · SHA-256 a368b193b34e0092cb2d07c6e20a31d5f2a487b9fd3ec9a5173dd236295e7a42 — bun test v1.4.2 (744846f84) — 18:14  up 6 days,  9:41, 6 users, load averages: 1.97 1.90 2.07 — Fri Nov 27 23:14:17 UTC 2026 to Fri Nov 27 23:14:18 UTC 2026 — exit status 1 — wait 341-wrong-resize-wait.log

343-wrong-resize-restore.log · SHA-256 d935ccfc76e5d592b9111a938da4ed1a43819a5704da792e806307a82a32aaf5 — zsh /private/tmp/m3-build.U6WP3RU0/restore.zsh apps/madbridge/src/tui/live/line-buffer.ts — 18:14  6 users, load averages: 1.97 1.90 2.07 — Fri Nov 27 23:14:19 UTC 2026 to Fri Nov 27 23:14:19 UTC 2026 — exit status 0

344-wrong-resize-proof.log · SHA-256 cda5bc25c62a33cebb738e1d39ae87183653a7926ee079bbfe11a7449512fc99 — python3 /private/tmp/m3-build.U6WP3RU0/assertion.py logs/342-wrong-resize-test.log test/phase3b/line-input.test.tsx 'only the active focused writer resizes at a changed pane size' 55,68 — 18:14  6 users, load averages: 1.97 1.90 2.07 — Fri Nov 27 23:14:19 UTC 2026 to Fri Nov 27 23:14:19 UTC 2026 — exit status 0

345-raw-line-edit.log · SHA-256 d56c49d2beaff40fe6b9bc6d68ba7ef62c0310d6bdb7612469ebfc4fbbb672b0 — python3 /private/tmp/m3-build.U6WP3RU0/mutation.py apps/madbridge/src/tui/live/line-buffer.ts 'new TextEncoder().encode(encoded)' 'new TextEncoder().encode(action.line)' — 18:14  6 users, load averages: 1.97 1.90 2.07 — Fri Nov 27 23:14:19 UTC 2026 to Fri Nov 27 23:14:19 UTC 2026 — exit status 0

346-raw-line-diff.log · SHA-256 7c600e5652ffa3313010a87b9033f61a715054c23282f7f3345ea3e3dac1ebab — git -C tui diff -- apps/madbridge/src/tui/live/line-buffer.ts — 18:14  6 users, load averages: 1.97 1.90 2.07 — Fri Nov 27 23:14:19 UTC 2026 to Fri Nov 27 23:14:19 UTC 2026 — exit status 0

347-raw-line-runtime.log · SHA-256 9cfb31080e879af96df8a87a628b74be45fda428187cb05b8c82ec7cdf070488 — Pinned Bun runtime check — 18:14  up 6 days,  9:41, 6 users, load averages: 1.97 1.90 2.07 — Fri Nov 27 23:14:20 UTC 2026 to Fri Nov 27 23:14:20 UTC 2026 — exit status 0

348-raw-line-wait.log · SHA-256 1b83ef7b63cd26b1905d9b66b4ab15dc2dc2dbfbcf0adf6c93db3a5094b4e58f — zsh /private/tmp/m3-build.U6WP3RU0/quiet.zsh — 18:14  up 6 days,  9:41, 6 users, load averages: 1.97 1.90 2.07 — Fri Nov 27 23:14:21 UTC 2026 to Fri Nov 27 23:14:21 UTC 2026 — exit status 0

349-raw-line-test.log · SHA-256 0416c2d94635deac36e71ac6e4b8403473f70ac2610d19f0cc80c5e6c57d6c1e — bun test v1.4.2 (744846f84) — 18:14  up 6 days,  9:41, 6 users, load averages: 1.97 1.90 2.07 — Fri Nov 27 23:14:22 UTC 2026 to Fri Nov 27 23:14:26 UTC 2026 — exit status 1 — wait 348-raw-line-wait.log

350-raw-line-restore.log · SHA-256 7cabf6d3f4759c3453fb4446d0086704712a6123f7e15b593c5b7802828030d3 — zsh /private/tmp/m3-build.U6WP3RU0/restore.zsh apps/madbridge/src/tui/live/line-buffer.ts — 18:14  6 users, load averages: 2.13 1.94 2.08 — Fri Nov 27 23:14:26 UTC 2026 to Fri Nov 27 23:14:26 UTC 2026 — exit status 0

351-raw-line-proof.log · SHA-256 2a7cf589f972cbe626546854ae0e459eb6d8f64c28ac92e139da11901f808e8f — python3 /private/tmp/m3-build.U6WP3RU0/assertion.py logs/349-raw-line-test.log test/phase3b/usable-input.test.tsx 'each submitted stream-json line produces a checked stand-in response in its pane' 11 — 18:14  6 users, load averages: 2.13 1.94 2.08 — Fri Nov 27 23:14:27 UTC 2026 to Fri Nov 27 23:14:27 UTC 2026 — exit status 0

352-refusal-retry-edit.log · SHA-256 50edc6ad97e02e11706ce5616ca0ca5c0497deabc1a8ab2477683fa1cc4553f4 — python3 /private/tmp/m3-build.U6WP3RU0/mutation.py apps/madbridge/src/tui/live/line-buffer.ts 'const result = await this.client.request(command);' 'const result = await this.client.request(command); if (!result.ok) await this.client.request(command);' — 18:14  6 users, load averages: 2.13 1.94 2.08 — Fri Nov 27 23:14:27 UTC 2026 to Fri Nov 27 23:14:27 UTC 2026 — exit status 0

353-refusal-retry-diff.log · SHA-256 a9c3b283d771dd61e50cb36f26558cf7e1be0df9db8cd92f3cd5ee03184206ac — git -C tui diff -- apps/madbridge/src/tui/live/line-buffer.ts — 18:14  6 users, load averages: 1.96 1.91 2.06 — Fri Nov 27 23:14:27 UTC 2026 to Fri Nov 27 23:14:27 UTC 2026 — exit status 0

354-refusal-retry-runtime.log · SHA-256 657aaa7ce37ad42f0e5dcece6ee6a6e2b93cbdd69d66fd2abd6c1fa3a5dc30fb — Pinned Bun runtime check — 18:14  up 6 days,  9:42, 6 users, load averages: 1.96 1.91 2.06 — Fri Nov 27 23:14:28 UTC 2026 to Fri Nov 27 23:14:28 UTC 2026 — exit status 0

355-refusal-retry-wait.log · SHA-256 b53e9b775912146e228fad2505316c76d8f28007dc7acd484c5cf67bc6eea0bd — zsh /private/tmp/m3-build.U6WP3RU0/quiet.zsh — 18:14  up 6 days,  9:42, 6 users, load averages: 1.96 1.91 2.06 — Fri Nov 27 23:14:30 UTC 2026 to Fri Nov 27 23:14:30 UTC 2026 — exit status 0

356-refusal-retry-test.log · SHA-256 4e94628e7a1f6e4fb707375133761764b7f67adb2fc162af3d4f3a927a59f95c — bun test v1.4.2 (744846f84) — 18:14  up 6 days,  9:42, 6 users, load averages: 1.96 1.91 2.06 — Fri Nov 27 23:14:30 UTC 2026 to Fri Nov 27 23:14:31 UTC 2026 — exit status 1 — wait 355-refusal-retry-wait.log

357-refusal-retry-restore.log · SHA-256 3521a88c37312b8d56c223c905c420a5ddb36c99ff47df3401fda7c52e1b4ab3 — zsh /private/tmp/m3-build.U6WP3RU0/restore.zsh apps/madbridge/src/tui/live/line-buffer.ts — 18:14  6 users, load averages: 1.96 1.91 2.06 — Fri Nov 27 23:14:31 UTC 2026 to Fri Nov 27 23:14:32 UTC 2026 — exit status 0

358-refusal-retry-proof.log · SHA-256 8516802365257feb3116331a2f54e2be2d2a10fe7ebdce77ec0c0ef265091f10 — python3 /private/tmp/m3-build.U6WP3RU0/assertion.py logs/356-refusal-retry-test.log test/phase3b/line-input.test.tsx 'each refusal is shown once without retry and no token sends nothing' 95 — 18:14  6 users, load averages: 1.96 1.91 2.06 — Fri Nov 27 23:14:32 UTC 2026 to Fri Nov 27 23:14:32 UTC 2026 — exit status 0

359-false-success-edit.log · SHA-256 63125754b1c6eca9825bbb449ba44799b6706200d94a0559d383f03b2f73d63b — python3 /private/tmp/m3-build.U6WP3RU0/mutation.py apps/madbridge/src/tui/live/line-buffer.ts 'result.ok ? "" : result.error.replaceAll("_", " ").toUpperCase()' 'result.ok ? "" : "ACCEPTED"' — 18:14  6 users, load averages: 1.96 1.91 2.06 — Fri Nov 27 23:14:32 UTC 2026 to Fri Nov 27 23:14:32 UTC 2026 — exit status 0

360-false-success-diff.log · SHA-256 03ea91c403a97ce6879b8b1c8ba9709d65948a15ba7ec28ab4b498ae0a26356a — git -C tui diff -- apps/madbridge/src/tui/live/line-buffer.ts — 18:14  6 users, load averages: 1.88 1.89 2.06 — Fri Nov 27 23:14:32 UTC 2026 to Fri Nov 27 23:14:32 UTC 2026 — exit status 0

361-false-success-runtime.log · SHA-256 13ba106a91e24d2fa41387418c5b67cff3b450bc2b3098f94374914cac95fef2 — Pinned Bun runtime check — 18:14  up 6 days,  9:42, 6 users, load averages: 1.88 1.89 2.06 — Fri Nov 27 23:14:35 UTC 2026 to Fri Nov 27 23:14:35 UTC 2026 — exit status 0

362-false-success-wait.log · SHA-256 ff6268dfb1684fd3a9ae2de5ad042907fc99a0475658d541ad09488f1a55f07c — zsh /private/tmp/m3-build.U6WP3RU0/quiet.zsh — 18:14  up 6 days,  9:42, 6 users, load averages: 1.88 1.89 2.06 — Fri Nov 27 23:14:36 UTC 2026 to Fri Nov 27 23:14:36 UTC 2026 — exit status 0

363-false-success-test.log · SHA-256 ce70af880a17bdd5981f8273f142ad03869f7891d0a6fb3b7b4805cbcdf89902 — bun test v1.4.2 (744846f84) — 18:14  up 6 days,  9:42, 6 users, load averages: 1.88 1.89 2.06 — Fri Nov 27 23:14:36 UTC 2026 to Fri Nov 27 23:14:37 UTC 2026 — exit status 1 — wait 362-false-success-wait.log

364-false-success-restore.log · SHA-256 afd591ecd68ae1a860fb13c0d0e4c06e30f5c9d41c57671382f7ceb218a757f8 — zsh /private/tmp/m3-build.U6WP3RU0/restore.zsh apps/madbridge/src/tui/live/line-buffer.ts — 18:14  6 users, load averages: 1.97 1.91 2.06 — Fri Nov 27 23:14:37 UTC 2026 to Fri Nov 27 23:14:37 UTC 2026 — exit status 0

365-false-success-proof.log · SHA-256 8abf58015a2364a32b785c49c424753057213e02304405758266318640c2c666 — python3 /private/tmp/m3-build.U6WP3RU0/assertion.py logs/363-false-success-test.log test/phase3b/line-input.test.tsx 'each refusal is shown once without retry and no token sends nothing' 94 — 18:14  6 users, load averages: 1.97 1.91 2.06 — Fri Nov 27 23:14:37 UTC 2026 to Fri Nov 27 23:14:37 UTC 2026 — exit status 0

366-unauthorized-word-edit.log · SHA-256 32ad44c62e9b17ef716768b80d446984a4805b3394bc424e64067139051941cc — python3 /private/tmp/m3-build.U6WP3RU0/mutation.py apps/madbridge/src/tui/live/line-buffer.ts 'result.ok ? "" : result.error.replaceAll("_", " ").toUpperCase()' 'result.ok ? "" : result.error === "unauthorized" ? "ACCEPTED" : result.error.replaceAll("_", " ").toUpperCase()' — 18:14  6 users, load averages: 1.97 1.91 2.06 — Fri Nov 27 23:14:38 UTC 2026 to Fri Nov 27 23:14:38 UTC 2026 — exit status 0

367-unauthorized-word-diff.log · SHA-256 05024b0ff034325b39814b7bb9aeb51ce9e59beed30ec9a035e33ab8fe4c8046 — git -C tui diff -- apps/madbridge/src/tui/live/line-buffer.ts — 18:14  6 users, load averages: 1.97 1.91 2.06 — Fri Nov 27 23:14:38 UTC 2026 to Fri Nov 27 23:14:38 UTC 2026 — exit status 0

368-unauthorized-word-runtime.log · SHA-256 09928895980fd214017d1b6108163231d36709db416f328d572104906ad99177 — Pinned Bun runtime check — 18:14  up 6 days,  9:42, 6 users, load averages: 1.97 1.91 2.06 — Fri Nov 27 23:14:39 UTC 2026 to Fri Nov 27 23:14:39 UTC 2026 — exit status 0

369-unauthorized-word-wait.log · SHA-256 0e6e2a3cf0fefecd456515516a6a405e692abb1dd18229d8077a8c0b43fc8041 — zsh /private/tmp/m3-build.U6WP3RU0/quiet.zsh — 18:14  up 6 days,  9:42, 6 users, load averages: 1.97 1.91 2.06 — Fri Nov 27 23:14:41 UTC 2026 to Fri Nov 27 23:14:41 UTC 2026 — exit status 0

370-unauthorized-word-test.log · SHA-256 7debac0a9176cb5a4e363cd648f5b1ec69aee8e1a4d77a162b812ae1aaa83e7c — bun test v1.4.2 (744846f84) — 18:14  up 6 days,  9:42, 6 users, load averages: 1.97 1.91 2.06 — Fri Nov 27 23:14:41 UTC 2026 to Fri Nov 27 23:14:46 UTC 2026 — exit status 1 — wait 369-unauthorized-word-wait.log

371-unauthorized-word-restore.log · SHA-256 8cc0a0d8d76fc68b2061114cadf2396ddc7d8240e187ea12aad24005e93f7109 — zsh /private/tmp/m3-build.U6WP3RU0/restore.zsh apps/madbridge/src/tui/live/line-buffer.ts — 18:14  6 users, load averages: 1.90 1.89 2.06 — Fri Nov 27 23:14:46 UTC 2026 to Fri Nov 27 23:14:46 UTC 2026 — exit status 0

372-unauthorized-word-proof.log · SHA-256 80b990b7015684b6f98ee4019f6d27cad73475b87face007643189a482b7562d — python3 /private/tmp/m3-build.U6WP3RU0/assertion.py logs/370-unauthorized-word-test.log test/phase3b/usable-input.test.tsx 'a nonwriter submission is unauthorized in its pane and never reaches the child' 28 — 18:14  6 users, load averages: 1.90 1.89 2.06 — Fri Nov 27 23:14:46 UTC 2026 to Fri Nov 27 23:14:46 UTC 2026 — exit status 0

373-r5-paths.log · SHA-256 88f9d23a0b655e74f97d51cbe70e6bac1db32db124417a5dbf3bfcc0b4b90a53 — r5_targets — 18:14  6 users, load averages: 2.14 1.94 2.07 — Fri Nov 27 23:14:52 UTC 2026 to Fri Nov 27 23:14:52 UTC 2026 — exit status 0

374-r5-values.log · SHA-256 82a2434a7fbda6da9a0e972bcfb94d8ab12434154a461c5f761a2e1cef501aa0 — r5_values — 18:14  6 users, load averages: 2.19 1.96 2.08 — Fri Nov 27 23:14:59 UTC 2026 to Fri Nov 27 23:14:59 UTC 2026 — exit status 0

375-r5-types.log · SHA-256 f8d78353db533303bfc41ed6fa89869a8b75bc6974c9acc55586d66d73bb59b0 — r5_types — 18:15  6 users, load averages: 2.01 1.93 2.07 — Fri Nov 27 23:15:13 UTC 2026 to Fri Nov 27 23:15:13 UTC 2026 — exit status 0

376-r5-focus-types.log · SHA-256 6a00989b7a2f28c1aab2bea22f31f0acd9c3c813cb0747a2288b78c9a9531e98 — r5_inventory — 18:15  6 users, load averages: 2.14 1.97 2.08 — Fri Nov 27 23:15:25 UTC 2026 to Fri Nov 27 23:15:25 UTC 2026 — exit status 0

377-r5-fixtures.log · SHA-256 ebced48a1f848f83744ee6ecd5d96866a34e6a3277cd5d834ca092d0d5269d0e — r5_fixtures — 18:15  6 users, load averages: 1.89 1.92 2.06 — Fri Nov 27 23:15:34 UTC 2026 to Fri Nov 27 23:15:34 UTC 2026 — exit status 0

378-r5-compatibility.log · SHA-256 5e88e5a760f18e422ae34c0438b731c9ce72a0000123c4c9e2acac5fb50cfbaf — r5_display — 18:15  6 users, load averages: 1.69 1.87 2.04 — Fri Nov 27 23:15:51 UTC 2026 to Fri Nov 27 23:15:51 UTC 2026 — exit status 0

379-r5-edits.log · SHA-256 c50959183609094d52c18ec5bccf7c5df4cb3e06fb4856d773457c223bfc21a5 — write_r5 — 18:16  6 users, load averages: 1.51 1.81 2.01 — Fri Nov 27 23:16:24 UTC 2026 to Fri Nov 27 23:16:24 UTC 2026 — exit status 0

380-r5-review.log · SHA-256 3178e2bcefb073e93945bcca036e175297de3f04dc07c27583ad54fb3a68c3f5 — resume_r5_review — 18:18  6 users, load averages: 2.43 2.04 2.07 — Fri Nov 27 23:18:26 UTC 2026 to Fri Nov 27 23:18:26 UTC 2026 — exit status 0

381-r5-runtime.log · SHA-256 ea5e99137cf202dd269ab1087f5d62846f39f876b562fd7657ca711d5a09f607 — Pinned Bun runtime check — 18:21  up 6 days,  9:48, 6 users, load averages: 2.32 1.98 2.02 — Fri Nov 27 23:21:19 UTC 2026 to Fri Nov 27 23:21:19 UTC 2026 — exit status 0

382-r5-typecheck.log · SHA-256 b09b19068c6e3a4c94f8f0b7506b9aadf5ed277a1f738ee9ec13f2ec60af9da4 — bunx tsc --noEmit — 18:21  up 6 days,  9:48, 6 users, load averages: 2.32 1.98 2.02 — Fri Nov 27 23:21:20 UTC 2026 to Fri Nov 27 23:21:24 UTC 2026 — exit status 0

383-r5-wait.log · SHA-256 d98e5fbba0aa4aca32bbe79228a73d83d335d0b3f82503e40c0b04509d07ec64 — zsh /private/tmp/m3-build.U6WP3RU0/quiet.zsh — 18:23  up 6 days,  9:51, 6 users, load averages: 1.25 1.66 1.88 — Fri Nov 27 23:23:44 UTC 2026 to Fri Nov 27 23:23:44 UTC 2026 — exit status 0

384-r5-tests.log · SHA-256 51d5ba231b63a8cbc6925389651c6b00a47e429ac8f82bc08f958cb47563e7d5 — bun test v1.4.2 (744846f84) — 18:23  up 6 days,  9:51, 6 users, load averages: 1.25 1.66 1.88 — Fri Nov 27 23:23:44 UTC 2026 to Fri Nov 27 23:23:50 UTC 2026 — exit status 0 — wait 383-r5-wait.log

385-r5-message.log · SHA-256 ab3f4f492cb2269e9b6fc2d260d59d37dfdd628cd0527f4b90ed7c3d54edfb65 — prepare_r5 — 18:23  6 users, load averages: 1.37 1.67 1.88 — Fri Nov 27 23:23:58 UTC 2026 to Fri Nov 27 23:23:58 UTC 2026 — exit status 0

386-r5-message-check.log · SHA-256 a0728255e1b9bec3b297fe7b1cf207450e56844490e142175d9c386c4a3d0a93 — zsh /private/tmp/m3-build.U6WP3RU0/check-message.zsh /private/tmp/m3-build.U6WP3RU0/message-5 — 18:23  6 users, load averages: 1.37 1.67 1.88 — Fri Nov 27 23:23:58 UTC 2026 to Fri Nov 27 23:23:58 UTC 2026 — exit status 0

387-r5-stage.log · SHA-256 d6e16ca78411db5641d42752299f86d5e7a0e7e351475a91dd73b919d5816ed7 — git -C tui add -u — 18:23  6 users, load averages: 1.37 1.67 1.88 — Fri Nov 27 23:23:58 UTC 2026 to Fri Nov 27 23:23:58 UTC 2026 — exit status 0

388-r5-stage-test.log · SHA-256 a43b96a3576e99e3623487d0ba82191c407db201c0a4e799dc3f771b8b5881d3 — git -C tui add test/phase3b/madv-pane.test.tsx — 18:23  6 users, load averages: 1.90 1.78 1.92 — Fri Nov 27 23:23:58 UTC 2026 to Fri Nov 27 23:23:58 UTC 2026 — exit status 0

389-r5-commit.log · SHA-256 f84cef0506f115764041206630197fbfcb52310cc3c8f49807a18b2338a1ea63 — git -C tui commit -F /private/tmp/m3-build.U6WP3RU0/message-5 — 18:24  6 users, load averages: 1.99 1.80 1.93 — Fri Nov 27 23:24:04 UTC 2026 to Fri Nov 27 23:24:04 UTC 2026 — exit status 0

390-r5-break-target.log · SHA-256 3db7c43ce37bf22abe378fcaf4e313ece7f1ee59462c5527aab391a1474ff14b — review_target — 18:24  6 users, load averages: 1.99 1.80 1.93 — Fri Nov 27 23:24:04 UTC 2026 to Fri Nov 27 23:24:04 UTC 2026 — exit status 0

391-alt4-edit.log · SHA-256 9a018df299e167901698c581e098eef8d8aa1a534b7797c1a5c0dd2c7f43b83b — python3 /private/tmp/m3-build.U6WP3RU0/mutation.py apps/madbridge/src/tui/keyboard-router.ts 'callbacks.onFocusChange("madv-surface");' 'callbacks.onFocusChange("claude");' — 18:24  6 users, load averages: 1.99 1.80 1.93 — Fri Nov 27 23:24:08 UTC 2026 to Fri Nov 27 23:24:08 UTC 2026 — exit status 0

392-alt4-diff.log · SHA-256 e777a39e1694956a087c5d035e5c463db524024c27ceafd56df6a41211106a7d — git -C tui diff -- apps/madbridge/src/tui/keyboard-router.ts — 18:24  6 users, load averages: 1.91 1.78 1.92 — Fri Nov 27 23:24:08 UTC 2026 to Fri Nov 27 23:24:08 UTC 2026 — exit status 0

393-alt4-runtime.log · SHA-256 dbda58fd2e003ad9b78636044674eb22376debc6604fb535ff333bcaa67f6bcc — Pinned Bun runtime check — 18:24  up 6 days,  9:52, 6 users, load averages: 2.01 1.81 1.93 — Fri Nov 27 23:24:27 UTC 2026 to Fri Nov 27 23:24:27 UTC 2026 — exit status 0

394-alt4-wait.log · SHA-256 17920c46588e5d22373a6edd55dee9c8e5e718c1533ea8489ee319ed9af27fda — zsh /private/tmp/m3-build.U6WP3RU0/quiet.zsh — 18:24  up 6 days,  9:52, 6 users, load averages: 1.63 1.74 1.90 — Fri Nov 27 23:24:56 UTC 2026 to Fri Nov 27 23:24:56 UTC 2026 — exit status 0

395-alt4-test.log · SHA-256 83131c404b51adada2462ae927b6c1e4c00526bc28a09b228543d0c931c7b957 — bun test v1.4.2 (744846f84) — 18:24  up 6 days,  9:52, 6 users, load averages: 1.63 1.74 1.90 — Fri Nov 27 23:24:56 UTC 2026 to Fri Nov 27 23:24:56 UTC 2026 — exit status 1 — wait 394-alt4-wait.log

396-alt4-restore.log · SHA-256 b750a612bd493a90e98f335c6d0d7b156b103a196de852b624447c86fc20db2f — zsh /private/tmp/m3-build.U6WP3RU0/restore.zsh apps/madbridge/src/tui/keyboard-router.ts — 18:25  6 users, load averages: 1.46 1.70 1.88 — Fri Nov 27 23:25:03 UTC 2026 to Fri Nov 27 23:25:04 UTC 2026 — exit status 0

397-alt4-proof.log · SHA-256 e3a5073f71a506b1509f803b1e4eba024e384bfa0fc1ec0f55c26f3d223b1102 — python3 /private/tmp/m3-build.U6WP3RU0/assertion.py logs/395-alt4-test.log test/phase3b/madv-pane.test.tsx 'Alt+4 focuses the madv-surface execution' 15 — 18:25  6 users, load averages: 1.46 1.70 1.88 — Fri Nov 27 23:25:04 UTC 2026 to Fri Nov 27 23:25:04 UTC 2026 — exit status 0

398-r6-authority.log · SHA-256 25426190779bbc38520dd16cad30dc9bc8942305ae90824bf416d568cd5ac7e7 — rg -n -C3 'Finding 2|Finding 3|B16\.|13\. A|14\. A|11\. A|pacing-settlement|ended-stream' tui/docs/decisions/DEC-20261127-01-m2-records-and-m3.md tui/docs/verification/phase-3b-m3-build-log.md — 18:25  6 users, load averages: 1.46 1.70 1.88 — Fri Nov 27 23:25:04 UTC 2026 to Fri Nov 27 23:25:04 UTC 2026 — exit status 0

399-r6-readers.log · SHA-256 1761612d971e601282b997bd5646b63dd39a24e83a8e6e99d0102a7fb058e0cf — r6_sources — 18:25  6 users, load averages: 1.46 1.70 1.88 — Fri Nov 27 23:25:08 UTC 2026 to Fri Nov 27 23:25:08 UTC 2026 — exit status 0

400-r6-projection.log · SHA-256 529e7cf8dae693de2f532d63737a9a56a3c7dde9b81a5133c49be2789e6fdb80 — r6_context — 18:25  6 users, load averages: 1.63 1.73 1.89 — Fri Nov 27 23:25:14 UTC 2026 to Fri Nov 27 23:25:14 UTC 2026 — exit status 0

401-r6-base-expectations.log · SHA-256 b6979cbb2036f59775b2f7e4460c0deb179bc23307c8aaa9df89a4240543d42e — read_criteria — 18:25  6 users, load averages: 1.45 1.69 1.87 — Fri Nov 27 23:25:26 UTC 2026 to Fri Nov 27 23:25:26 UTC 2026 — exit status 0

402-r6-edits.log · SHA-256 4b01bad622ae4f5e3be1716101350fb6d758dcefc792a311cc2d29a42a624b42 — r6_write — 18:26  6 users, load averages: 1.30 1.63 1.84 — Fri Nov 27 23:26:25 UTC 2026 to Fri Nov 27 23:26:25 UTC 2026 — exit status 0

403-r6-runtime.log · SHA-256 f6807cdbdbc0f1d74f9d2adca77c1683fd299dfdd384dbf6a8f6e3ae3b5f2820 — Pinned Bun runtime check — 18:27  up 6 days,  9:54, 6 users, load averages: 2.08 1.85 1.91 — Fri Nov 27 23:27:24 UTC 2026 to Fri Nov 27 23:27:24 UTC 2026 — exit status 0

404-r6-typecheck.log · SHA-256 75a3b6e70c50a0d1287b9c7a7f5248dfcaed0201b1e727b51a2b02461b131909 — bunx tsc --noEmit — 18:27  up 6 days,  9:55, 6 users, load averages: 2.71 1.99 1.96 — Fri Nov 27 23:27:25 UTC 2026 to Fri Nov 27 23:27:28 UTC 2026 — exit status 0

405-r6-wait.log · SHA-256 e8710f756db84293a53b8886916bafa8a6692da870d9b046bb6f319fdc74c727 — zsh /private/tmp/m3-build.U6WP3RU0/quiet.zsh — 18:27  up 6 days,  9:55, 6 users, load averages: 2.57 1.97 1.95 — Fri Nov 27 23:27:30 UTC 2026 to Fri Nov 27 23:29:30 UTC 2026 — exit status 0

406-r6-tests.log · SHA-256 b3554a067fca466b28c1d16e7dde70323a3836ef2da73022febf5e4e8e87493a — bun test v1.4.2 (744846f84) — 18:29  up 6 days,  9:57, 6 users, load averages: 1.95 2.04 1.99 — Fri Nov 27 23:29:30 UTC 2026 to Fri Nov 27 23:29:32 UTC 2026 — exit status 0 — wait 405-r6-wait.log

407-r6-message.log · SHA-256 841d5f22424aea32b7ccdf7e4ed16162c38d88d5d389d5e1072ece294edfee1f — r6msg — 18:29  6 users, load averages: 2.10 2.07 2.00 — Fri Nov 27 23:29:40 UTC 2026 to Fri Nov 27 23:29:40 UTC 2026 — exit status 0

408-r6-message-check.log · SHA-256 8162b4a3f5e469343b20894501b1357b6cff9f340f7216c5bdb33550da9172cc — zsh /private/tmp/m3-build.U6WP3RU0/check-message.zsh /private/tmp/m3-build.U6WP3RU0/message-6 — 18:29  6 users, load averages: 2.10 2.07 2.00 — Fri Nov 27 23:29:40 UTC 2026 to Fri Nov 27 23:29:40 UTC 2026 — exit status 0

409-r6-stage.log · SHA-256 6c8fd37a57e71d54c0dfa97b9cd664e79af7ae8402b1e096ce6ca6353a5fdfb0 — git -C tui add apps/madbridge/src/tui/components/StatusBar.tsx apps/madbridge/src/tui/panes/GovernancePane.tsx test/phase3b/ended-observation.tsx test/phase3b/ended-stream.test.tsx test/phase3b/pacing-settlement.test.ts — 18:29  6 users, load averages: 2.10 2.07 2.00 — Fri Nov 27 23:29:40 UTC 2026 to Fri Nov 27 23:29:40 UTC 2026 — exit status 0

410-r6-commit.log · SHA-256 8abf939d7aa5212193100c1730c32d2a300c6939276917473c6aa271cc723517 — git -C tui commit -F /private/tmp/m3-build.U6WP3RU0/message-6 — 18:29  6 users, load averages: 2.33 2.12 2.02 — Fri Nov 27 23:29:45 UTC 2026 to Fri Nov 27 23:29:45 UTC 2026 — exit status 0

411-r6-break-sites.log · SHA-256 c9c51f2d04cd944d160db120b227c75c20340949c7bc8db71504ae41a95f811e — r6_sites — 18:29  6 users, load averages: 2.33 2.12 2.02 — Fri Nov 27 23:29:45 UTC 2026 to Fri Nov 27 23:29:45 UTC 2026 — exit status 0

412-ended-writer-edit.log · SHA-256 afd598b3782b488427576466f114138914e464f07d63b474a610accbf3438863 — python3 /private/tmp/m3-build.U6WP3RU0/mutation.py apps/madbridge/src/tui/components/StatusBar.tsx 'if (state.connected === false) return livenessWord(state);' '' — 18:30  6 users, load averages: 2.48 2.17 2.04 — Fri Nov 27 23:30:10 UTC 2026 to Fri Nov 27 23:30:10 UTC 2026 — exit status 0

413-ended-writer-diff.log · SHA-256 63c7fb4fbc9603de6fdcbf778bfdec33974cb67f8f007d3b4d073e9d08473e8e — git -C tui diff -- apps/madbridge/src/tui/components/StatusBar.tsx — 18:30  6 users, load averages: 2.48 2.17 2.04 — Fri Nov 27 23:30:10 UTC 2026 to Fri Nov 27 23:30:10 UTC 2026 — exit status 0

414-ended-writer-runtime.log · SHA-256 4cd1f397c6f05ad8b595b15adb9dc9bb1a59e6ac8ea262ecd6655fe1221a3a5f — Pinned Bun runtime check — 18:31  up 6 days,  9:59, 1 user, load averages: 2.52 2.23 2.07 — Fri Nov 27 23:31:36 UTC 2026 to Fri Nov 27 23:31:36 UTC 2026 — exit status 0

415-ended-writer-wait.log · SHA-256 4b1bb02f9c5d5877cb19f3a1f447c32095be101340953e0956a3a186635f6747 — zsh /private/tmp/m3-build.U6WP3RU0/quiet.zsh — 18:31  up 6 days,  9:59, 1 user, load averages: 2.52 2.23 2.07 — Fri Nov 27 23:31:37 UTC 2026 to Fri Nov 27 23:34:07 UTC 2026 — exit status 0

416-ended-writer-test.log · SHA-256 d8d00edda291feff01133ed2dcf9c81aceffd7745e752a8d3322cf659a1dec84 — bun test v1.4.2 (744846f84) — 18:34  up 6 days, 10:01, 1 user, load averages: 1.42 1.99 2.00 — Fri Nov 27 23:34:07 UTC 2026 to Fri Nov 27 23:34:09 UTC 2026 — exit status 1 — wait 415-ended-writer-wait.log

417-ended-writer-restore.log · SHA-256 14d3654032d7bec02affbbb213eb9c4f1c7a0fbfdcb5d8e48c0d1b5d08b8a664 — zsh /private/tmp/m3-build.U6WP3RU0/restore.zsh apps/madbridge/src/tui/components/StatusBar.tsx — 18:34  1 user, load averages: 1.42 1.99 2.00 — Fri Nov 27 23:34:09 UTC 2026 to Fri Nov 27 23:34:09 UTC 2026 — exit status 0

418-ended-writer-proof.log · SHA-256 479eaa64566ffe623b19818f931a3483ee695f3dfa23280985a9e9550b27018a — python3 /private/tmp/m3-build.U6WP3RU0/assertion.py logs/416-ended-writer-test.log test/phase3b/ended-stream.test.tsx 'failed and closed streams replace current authority in every reader' 13 — 18:34  1 user, load averages: 1.42 1.99 2.00 — Fri Nov 27 23:34:09 UTC 2026 to Fri Nov 27 23:34:09 UTC 2026 — exit status 0

419-null-transfer-edit.log · SHA-256 0cc2142d09acafd538d53742c9f3464312999ca19734224f7740ff7e9dabd462 — python3 /private/tmp/m3-build.U6WP3RU0/mutation.py apps/madbridge/src/tui/components/StatusBar.tsx 'return "transfer-req" + suffix;' 'return "transfer-req" + (tok === null ? " #0" : suffix);' — 18:34  1 user, load averages: 1.42 1.99 2.00 — Fri Nov 27 23:34:09 UTC 2026 to Fri Nov 27 23:34:09 UTC 2026 — exit status 0

420-null-transfer-diff.log · SHA-256 baa9cba6689a66d0bd376bff826f5d3710e68152c253a23c848d68dd86e7155d — git -C tui diff -- apps/madbridge/src/tui/components/StatusBar.tsx — 18:34  1 user, load averages: 1.42 1.99 2.00 — Fri Nov 27 23:34:09 UTC 2026 to Fri Nov 27 23:34:09 UTC 2026 — exit status 0

421-null-transfer-runtime.log · SHA-256 d8c3791186219b9fa8ee8a08008097b4daebeb54179a6ce13e64ec223bcf8d12 — Pinned Bun runtime check — 18:34  up 6 days, 10:02, 1 user, load averages: 1.50 1.96 1.99 — Fri Nov 27 23:34:32 UTC 2026 to Fri Nov 27 23:34:32 UTC 2026 — exit status 0

422-null-transfer-wait.log · SHA-256 43a48815c53f0ede2f302dd2e87dabcd41fe40cc3f4cd4021fb8c42859d7eb5f — zsh /private/tmp/m3-build.U6WP3RU0/quiet.zsh — 18:34  up 6 days, 10:02, 1 user, load averages: 1.50 1.96 1.99 — Fri Nov 27 23:34:34 UTC 2026 to Fri Nov 27 23:34:34 UTC 2026 — exit status 0

423-null-transfer-test.log · SHA-256 bf7514c5e8011d63850146edfd9f4cde272cc5507472cfcec4dc5f939b537deb — bun test v1.4.2 (744846f84) — 18:34  up 6 days, 10:02, 1 user, load averages: 1.50 1.96 1.99 — Fri Nov 27 23:34:34 UTC 2026 to Fri Nov 27 23:34:35 UTC 2026 — exit status 1 — wait 422-null-transfer-wait.log

424-null-transfer-restore.log · SHA-256 63490beece694cac7d0b4d22203a5227f0d6884bcb8470ae603c26fef8a8f782 — zsh /private/tmp/m3-build.U6WP3RU0/restore.zsh apps/madbridge/src/tui/components/StatusBar.tsx — 18:34  1 user, load averages: 1.78 2.01 2.01 — Fri Nov 27 23:34:35 UTC 2026 to Fri Nov 27 23:34:35 UTC 2026 — exit status 0

425-null-transfer-proof.log · SHA-256 d9526e0a1872703a62fa5dc1c2ae7d6b4584da8b8282177cd3c75c3ba46ab783 — python3 /private/tmp/m3-build.U6WP3RU0/assertion.py logs/423-null-transfer-test.log test/phase3b/ended-stream.test.tsx 'transfer-requested and sender-released show a null token as absence' 43 — 18:34  1 user, load averages: 1.78 2.01 2.01 — Fri Nov 27 23:34:35 UTC 2026 to Fri Nov 27 23:34:35 UTC 2026 — exit status 0

426-pending-pace-edit.log · SHA-256 5ff87cdb022016b7fe9bf3d7280921be1bfe64516625abeee27396e3b965f4e8 — python3 /private/tmp/m3-build.U6WP3RU0/mutation.py apps/madbridge/src/tui/live/subscribe.ts 'await waitForSnapshotTick(signal);' 'await waitForSnapshotTick(new AbortController().signal);' — 18:34  1 user, load averages: 1.78 2.01 2.01 — Fri Nov 27 23:34:35 UTC 2026 to Fri Nov 27 23:34:35 UTC 2026 — exit status 0

427-pending-pace-diff.log · SHA-256 282cbd31febd34eccee22575750fc2d9036be706b7910949f4a91c7355815ad3 — git -C tui diff -- apps/madbridge/src/tui/live/subscribe.ts — 18:34  1 user, load averages: 1.78 2.01 2.01 — Fri Nov 27 23:34:35 UTC 2026 to Fri Nov 27 23:34:35 UTC 2026 — exit status 0

428-pending-pace-runtime.log · SHA-256 c22ced9a0aeac320b5a8bea6685586528856222f34e38556e8ea8fc44133ba21 — Pinned Bun runtime check — 18:34  up 6 days, 10:02, 1 user, load averages: 1.78 2.01 2.01 — Fri Nov 27 23:34:37 UTC 2026 to Fri Nov 27 23:34:37 UTC 2026 — exit status 0

429-pending-pace-wait.log · SHA-256 765ad253659e566add31897ea6a29804e2eaac711d08c6c1de54e25474ebd728 — zsh /private/tmp/m3-build.U6WP3RU0/quiet.zsh — 18:34  up 6 days, 10:02, 1 user, load averages: 1.78 2.01 2.01 — Fri Nov 27 23:34:38 UTC 2026 to Fri Nov 27 23:34:38 UTC 2026 — exit status 0

430-pending-pace-test.log · SHA-256 422187ebb5b85c476dec14799dc490f0cc11629552f11e2c5890bd1a6c7f71df — bun test v1.4.2 (744846f84) — 18:34  up 6 days, 10:02, 1 user, load averages: 1.78 2.01 2.01 — Fri Nov 27 23:34:38 UTC 2026 to Fri Nov 27 23:34:38 UTC 2026 — exit status 1 — wait 429-pending-pace-wait.log

431-pending-pace-restore.log · SHA-256 85fc86db533be2f5887e8e0e560d04fc0390e3b16cb248b0d4d0fb46a791257d — zsh /private/tmp/m3-build.U6WP3RU0/restore.zsh apps/madbridge/src/tui/live/subscribe.ts — 18:34  1 user, load averages: 1.78 2.01 2.01 — Fri Nov 27 23:34:38 UTC 2026 to Fri Nov 27 23:34:38 UTC 2026 — exit status 0

432-pending-pace-proof.log · SHA-256 c540f361c3e9cb3365a0e60f9bd1124da992f9044b524cf845e69c840142a48f — python3 /private/tmp/m3-build.U6WP3RU0/assertion.py logs/430-pending-pace-test.log test/phase3b/pacing-settlement.test.ts 'unsubscribe settles the pending pacing wait before its deadline' 22 — 18:34  1 user, load averages: 1.78 2.01 2.01 — Fri Nov 27 23:34:38 UTC 2026 to Fri Nov 27 23:34:38 UTC 2026 — exit status 0

433-r7-receive-path.log · SHA-256 13a77fb0e9881f3a015175941aefee6a241106072483cd15a2860cab22a548cd — r7_read — 18:34  1 user, load averages: 1.51 1.94 1.98 — Fri Nov 27 23:34:45 UTC 2026 to Fri Nov 27 23:34:45 UTC 2026 — exit status 1

434-r7-host-and-fixtures.log · SHA-256 4a8fa5a767a94a729b4dbcf98e682f5a4ef8d56dfd4525bf3960b4ef6942b0bc — r7_refs — 18:34  1 user, load averages: 1.63 1.96 1.99 — Fri Nov 27 23:34:51 UTC 2026 to Fri Nov 27 23:34:51 UTC 2026 — exit status 0

435-r7-verdict.log · SHA-256 0fc8799daf674ef04c9f0bf8de8bc765978833cc538fe19537ce57f16fd5fd2a — r7_interfaces — 18:35  1 user, load averages: 1.75 1.98 1.99 — Fri Nov 27 23:35:09 UTC 2026 to Fri Nov 27 23:35:09 UTC 2026 — exit status 0

436-r7-shutdown.log · SHA-256 b366bd9bd895c5c2d573db1f4192009653656a14cb36c78ec09cdaf81b649b4a — r7_lifecycle — 18:35  1 user, load averages: 1.32 1.86 1.95 — Fri Nov 27 23:35:30 UTC 2026 to Fri Nov 27 23:35:30 UTC 2026 — exit status 0

437-r7-containment.log · SHA-256 a1390db192a74eccc0b568a5e266644b4e43a3fcf851329a79ef610dca3f90a9 — r7_close — 18:35  1 user, load averages: 1.24 1.82 1.93 — Fri Nov 27 23:35:42 UTC 2026 to Fri Nov 27 23:35:42 UTC 2026 — exit status 0

438-r7-edits.log · SHA-256 36890dbcc8d66751ac1d306cc35e323396619c43f655bcedd8f3909320e40a97 — r7_edits — 18:36  1 user, load averages: 1.77 1.85 1.94 — Fri Nov 27 23:36:44 UTC 2026 to Fri Nov 27 23:36:44 UTC 2026 — exit status 0

439-r7-runtime.log · SHA-256 4e526e5766a0196a5f48dccf3bced44765f35d0fd67cc3e9692c2218de2194c8 — Pinned Bun runtime check — 18:37  up 6 days, 10:04, 1 user, load averages: 1.63 1.81 1.92 — Fri Nov 27 23:37:03 UTC 2026 to Fri Nov 27 23:37:03 UTC 2026 — exit status 0

440-r7-typecheck.log · SHA-256 7a9ebb6f83b0c874a48e2448d3e90977dcfec49da72839fe55d9901aed304ea8 — bunx tsc --noEmit — 18:37  up 6 days, 10:04, 1 user, load averages: 1.50 1.78 1.91 — Fri Nov 27 23:37:06 UTC 2026 to Fri Nov 27 23:37:09 UTC 2026 — exit status 2

441-r7-observation-types.log · SHA-256 bab6be5442c085acfd7bac23b17336a121667c9e85509ca4d96264bec2e023ff — r7_observation_types — 18:37  1 user, load averages: 1.43 1.76 1.90 — Fri Nov 27 23:37:15 UTC 2026 to Fri Nov 27 23:37:15 UTC 2026 — exit status 0

442-r7-typecheck.log · SHA-256 f00b07f7e2226c5964f4c88727fe012a92e8dbedfbecb7a9629f70408a096a94 — bunx tsc --noEmit — 18:39  up 6 days, 10:07, 1 user, load averages: 1.48 1.66 1.83 — Fri Nov 27 23:39:37 UTC 2026 to Fri Nov 27 23:39:40 UTC 2026 — exit status 0

443-r7-wait.log · SHA-256 4917f82eee5885f3eca1f8d353e8a8dcadf84f8fede6328ae242ba3889cbab66 — zsh /private/tmp/m3-build.U6WP3RU0/quiet.zsh — 18:39  up 6 days, 10:07, 1 user, load averages: 2.00 1.76 1.86 — Fri Nov 27 23:39:41 UTC 2026 to Fri Nov 27 23:40:12 UTC 2026 — exit status 0

444-r7-tests.log · SHA-256 674c186a60c0a4e9a0fd9efe534aa3074911669361fa81909d881fe1346f0caf — bun test v1.4.2 (744846f84) — 18:40  up 6 days, 10:07, 1 user, load averages: 1.88 1.75 1.86 — Fri Nov 27 23:40:12 UTC 2026 to Fri Nov 27 23:40:13 UTC 2026 — exit status 0 — wait 443-r7-wait.log

445-r7-message.log · SHA-256 b668fc4bfe36e1aaa4e7bb1f98ba884f8c08f77d8fc0911f4915e4507e095d4f — r7msg — 18:40  1 user, load averages: 1.81 1.74 1.85 — Fri Nov 27 23:40:24 UTC 2026 to Fri Nov 27 23:40:24 UTC 2026 — exit status 0

446-r7-message-check.log · SHA-256 3cfce2f428af579d3b84f1bce054ce883a7f09f647bdf1233ab3180905233887 — zsh /private/tmp/m3-build.U6WP3RU0/check-message.zsh /private/tmp/m3-build.U6WP3RU0/message-7 — 18:40  1 user, load averages: 1.81 1.74 1.85 — Fri Nov 27 23:40:24 UTC 2026 to Fri Nov 27 23:40:24 UTC 2026 — exit status 0

447-r7-stage.log · SHA-256 6607429c6c473bc28b7adf5bb0f1f10acbbbe80a197b0c932040951554f1ff72 — git -C tui add packages/broker/src/pty-host-supervisor.ts test/phase3b/transport.ts test/phase3b/malformed-observation.ts test/phase3b/malformed-host.test.ts — 18:40  1 user, load averages: 1.81 1.74 1.85 — Fri Nov 27 23:40:24 UTC 2026 to Fri Nov 27 23:40:24 UTC 2026 — exit status 0

448-r7-commit.log · SHA-256 674439ab1bec4ff08ade1c80c466d97105444ab4f45d52817fd3ad9ed3563562 — git -C tui commit -F /private/tmp/m3-build.U6WP3RU0/message-7 — 18:40  1 user, load averages: 1.98 1.78 1.86 — Fri Nov 27 23:40:29 UTC 2026 to Fri Nov 27 23:40:29 UTC 2026 — exit status 0

449-r7-break-sites.log · SHA-256 00e672a3f16dd2d1609f4a9dbe140db4e7ca8cd4a95ded11e24725c03787d560 — r7_sites — 18:40  1 user, load averages: 1.98 1.78 1.86 — Fri Nov 27 23:40:29 UTC 2026 to Fri Nov 27 23:40:29 UTC 2026 — exit status 0

450-seam-import-edit.log · SHA-256 f203e62f65395496573bd05337b5b5d8427064a2b109517d28e7641f89a6849d — python3 /private/tmp/m3-build.U6WP3RU0/mutation.py packages/broker/src/in-process-client.ts '// packages/broker/src/in-process-client.ts' '// packages/broker/src/in-process-client.ts import { unsafeTestOnlyInjectHostOutput } from "./pty-host-supervisor";' — 18:40  1 user, load averages: 2.41 1.89 1.90 — Fri Nov 27 23:40:53 UTC 2026 to Fri Nov 27 23:40:53 UTC 2026 — exit status 0

451-seam-import-diff.log · SHA-256 3ef58f3e0f98eef4daa16f89cdd5d7c91212cf8ca9bac761b4307c380aebe7b4 — git -C tui diff -- packages/broker/src/in-process-client.ts — 18:40  1 user, load averages: 2.41 1.89 1.90 — Fri Nov 27 23:40:53 UTC 2026 to Fri Nov 27 23:40:53 UTC 2026 — exit status 0

452-seam-import-runtime.log · SHA-256 3ce8d1c8bc62d6d8dd9045cbb84d1edbca553af404c56349837d86cee87a7f3c — Pinned Bun runtime check — 18:40  up 6 days, 10:08, 1 user, load averages: 2.54 1.93 1.91 — Fri Nov 27 23:40:59 UTC 2026 to Fri Nov 27 23:40:59 UTC 2026 — exit status 0

453-seam-import-wait.log · SHA-256 f64c1498fb173bed99595c584ca5579ef89c10cfc2663340e99dc0e5a9ce7db9 — zsh /private/tmp/m3-build.U6WP3RU0/quiet.zsh — 18:41  up 6 days, 10:08, 1 user, load averages: 2.54 1.93 1.91 — Fri Nov 27 23:41:00 UTC 2026 to Fri Nov 27 23:42:30 UTC 2026 — exit status 0

454-seam-import-test.log · SHA-256 05b121260f2809d0c293a3b3c989d89a108a9f598825b86040e4ca1d634b8808 — bun test v1.4.2 (744846f84) — 18:42  up 6 days, 10:10, 1 user, load averages: 1.75 1.87 1.89 — Fri Nov 27 23:42:30 UTC 2026 to Fri Nov 27 23:42:31 UTC 2026 — exit status 1 — wait 453-seam-import-wait.log

455-seam-import-restore.log · SHA-256 8c632bccf605433d5dad78e8674aa015d94e1cf312996453f62fb2227f661745 — zsh /private/tmp/m3-build.U6WP3RU0/restore.zsh packages/broker/src/in-process-client.ts — 18:42  1 user, load averages: 1.75 1.87 1.89 — Fri Nov 27 23:42:31 UTC 2026 to Fri Nov 27 23:42:31 UTC 2026 — exit status 0

456-seam-import-proof.log · SHA-256 2524ecbada555def9132de8060de3e49c6a566319a9a72eb44006b518e001393 — python3 /private/tmp/m3-build.U6WP3RU0/assertion.py logs/454-seam-import-test.log test/phase3b/m3-separation.test.ts 'production imports no private broker test seam' 36 — 18:42  1 user, load averages: 1.75 1.87 1.89 — Fri Nov 27 23:42:31 UTC 2026 to Fri Nov 27 23:42:31 UTC 2026 — exit status 0

457-discard-fault-edit.log · SHA-256 806f448aa18687ad84b169f28514987c8478c40687b8cf2c0d1831b9a33e7fac — python3 /private/tmp/m3-build.U6WP3RU0/mutation.py packages/broker/src/pty-host-supervisor.ts '        buffer = read.pending;' '        buffer = new Uint8Array(0);' — 18:42  1 user, load averages: 1.75 1.87 1.89 — Fri Nov 27 23:42:31 UTC 2026 to Fri Nov 27 23:42:31 UTC 2026 — exit status 0

458-discard-fault-diff.log · SHA-256 163917fda66632b419c29a8ef8c2264384f07a1bf5ca6630d77560c96c557382 — git -C tui diff -- packages/broker/src/pty-host-supervisor.ts — 18:42  1 user, load averages: 1.75 1.87 1.89 — Fri Nov 27 23:42:31 UTC 2026 to Fri Nov 27 23:42:31 UTC 2026 — exit status 0

459-discard-fault-runtime.log · SHA-256 d9bf7414a86806763088528d02dfda8ac0a4490d9b7e408645943f91e9bffa0d — Pinned Bun runtime check — 18:44  up 6 days, 10:11, 1 user, load averages: 2.91 2.21 2.02 — Fri Nov 27 23:44:06 UTC 2026 to Fri Nov 27 23:44:07 UTC 2026 — exit status 0

460-discard-fault-wait.log · SHA-256 578ff3415a56e6b15f250b20c2e9ae797c96c77ff6cb9b54324321e62dc5b736 — zsh /private/tmp/m3-build.U6WP3RU0/quiet.zsh — 18:44  up 6 days, 10:12, 1 user, load averages: 2.94 2.28 2.05 — Fri Nov 27 23:44:28 UTC 2026 to Fri Nov 27 23:48:58 UTC 2026 — exit status 0

461-discard-fault-test.log · SHA-256 d0ac1350bc273b61a92252b634ff87248a8540736946a3ddf644f48526eed4fe — bun test v1.4.2 (744846f84) — 18:48  up 6 days, 10:16, 1 user, load averages: 1.97 2.28 2.12 — Fri Nov 27 23:48:58 UTC 2026 to Fri Nov 27 23:49:01 UTC 2026 — exit status 1 — wait 460-discard-fault-wait.log

462-discard-fault-restore.log · SHA-256 b594e6fdf9a9fb9b2fdb264e8a9dbd423c8dfd541224b6c41fbfa124602ff253 — zsh /private/tmp/m3-build.U6WP3RU0/restore.zsh packages/broker/src/pty-host-supervisor.ts — 18:49  1 user, load averages: 1.97 2.28 2.12 — Fri Nov 27 23:49:01 UTC 2026 to Fri Nov 27 23:49:01 UTC 2026 — exit status 0

463-discard-fault-proof.log · SHA-256 ae160dd03dc727f8770bdb9ee03cb982fdcbcea0b86d81a2019b40997f1f1cdb — python3 /private/tmp/m3-build.U6WP3RU0/assertion.py logs/461-discard-fault-test.log test/phase3b/malformed-host.test.ts 'malformed payloads and unknown tags interrupt each live monitor without client bytes' 10 — 18:49  1 user, load averages: 1.97 2.28 2.12 — Fri Nov 27 23:49:01 UTC 2026 to Fri Nov 27 23:49:01 UTC 2026 — exit status 0

464-expose-fault-edit.log · SHA-256 36fd9f076d39694506222e82c5a26b80043889aad94d40dacd1ec3fbf720587f — python3 /private/tmp/m3-build.U6WP3RU0/mutation.py packages/broker/src/pty-host-supervisor.ts '        buffer = read.pending;' '        yield { kind: "output", bytes: read.pending }; buffer = read.pending;' — 18:49  1 user, load averages: 1.97 2.28 2.12 — Fri Nov 27 23:49:01 UTC 2026 to Fri Nov 27 23:49:01 UTC 2026 — exit status 0

465-expose-fault-diff.log · SHA-256 16987dbde1db588d2d883324bf76deed19afebcf11add0e7738c2399741d131e — git -C tui diff -- packages/broker/src/pty-host-supervisor.ts — 18:49  1 user, load averages: 1.97 2.28 2.12 — Fri Nov 27 23:49:01 UTC 2026 to Fri Nov 27 23:49:01 UTC 2026 — exit status 0

466-expose-fault-runtime.log · SHA-256 8ae7c963a2ba9fbc4ae2da39c2f3528548bfac0f21354329c8a6440d14407510 — Pinned Bun runtime check — 18:49  up 6 days, 10:16, 1 user, load averages: 1.82 2.24 2.10 — Fri Nov 27 23:49:07 UTC 2026 to Fri Nov 27 23:49:07 UTC 2026 — exit status 0

467-expose-fault-wait.log · SHA-256 70d4677e0a9281d0b256035fbd5e20ceb2c517eccafb38c6af4ee6581405e042 — zsh /private/tmp/m3-build.U6WP3RU0/quiet.zsh — 18:49  up 6 days, 10:16, 1 user, load averages: 1.75 2.22 2.10 — Fri Nov 27 23:49:12 UTC 2026 to Fri Nov 27 23:49:12 UTC 2026 — exit status 0

468-expose-fault-test.log · SHA-256 4b47a0e41d7d3314fb279470b494d3be74773e57139e32021a1517c7897d0b9b — bun test v1.4.2 (744846f84) — 18:49  up 6 days, 10:16, 1 user, load averages: 1.75 2.22 2.10 — Fri Nov 27 23:49:12 UTC 2026 to Fri Nov 27 23:49:13 UTC 2026 — exit status 1 — wait 467-expose-fault-wait.log

469-expose-fault-restore.log · SHA-256 6a5df68f40469e54b4eaf988d04d2b46b145c67f7355cc09076f8f945f3c1f6d — zsh /private/tmp/m3-build.U6WP3RU0/restore.zsh packages/broker/src/pty-host-supervisor.ts — 18:49  1 user, load averages: 1.77 2.21 2.10 — Fri Nov 27 23:49:13 UTC 2026 to Fri Nov 27 23:49:13 UTC 2026 — exit status 0

470-expose-fault-proof.log · SHA-256 ed311512c5c16799e50c469029e85e64816f2a615e56179329ee96ac5c4a2cad — python3 /private/tmp/m3-build.U6WP3RU0/assertion.py logs/468-expose-fault-test.log test/phase3b/malformed-host.test.ts 'malformed payloads and unknown tags interrupt each live monitor without client bytes' 16 — 18:49  1 user, load averages: 1.77 2.21 2.10 — Fri Nov 27 23:49:13 UTC 2026 to Fri Nov 27 23:49:13 UTC 2026 — exit status 0

471-r8-transcript-sources.log · SHA-256 e494c69ac740cd65c748ca0f677cd62a1986d67bca5be82971abaaf4c9d03208 — r8_inputs — 18:49  1 user, load averages: 2.19 2.29 2.12 — Fri Nov 27 23:49:19 UTC 2026 to Fri Nov 27 23:49:19 UTC 2026 — exit status 0

472-r8-script.log · SHA-256 863e9b73e2436ce49b9817a928b58eedd527e3f299ad501788b60a286fcd3934 — r8_write — 18:49  1 user, load averages: 2.08 2.25 2.11 — Fri Nov 27 23:49:46 UTC 2026 to Fri Nov 27 23:49:46 UTC 2026 — exit status 0

473-r8-runtime.log · SHA-256 e2b68a2a35e1395eaddb37b2d45efc58bbe9bbeea2b1a3c2de8211d1cc45ecbb — Pinned Bun runtime check — 18:50  up 6 days, 10:17, 1 user, load averages: 1.80 2.19 2.09 — Fri Nov 27 23:50:03 UTC 2026 to Fri Nov 27 23:50:03 UTC 2026 — exit status 0

474-r8-wait.log · SHA-256 4689e3507aafabdc5a748faad00312c67c69c3aeb5b9b2943c22257212ffcebb — zsh /private/tmp/m3-build.U6WP3RU0/quiet.zsh — 18:50  up 6 days, 10:17, 1 user, load averages: 1.60 2.13 2.07 — Fri Nov 27 23:50:17 UTC 2026 to Fri Nov 27 23:50:17 UTC 2026 — exit status 0

475-r8-evidence.log · SHA-256 fa193b8eb8ae72e11ee73fc932591acce6d8f16647a4c16115ab202c9805bc84 — bun run scripts/phase3b/m3-evidence.tsx /Users/michaeldaley/builds/m3-r1/evidence — 18:50  up 6 days, 10:17, 1 user, load averages: 1.60 2.13 2.07 — Fri Nov 27 23:50:17 UTC 2026 to Fri Nov 27 23:50:23 UTC 2026 — exit status 0 — wait 474-r8-wait.log

476-evidence-hashes.log · SHA-256 76d19c1adb49346610eada2737ae0c83ba6fb3cb31bc61b5a9b95b7425315f0c — hash_sources — 18:50  1 user, load averages: 1.40 2.05 2.05 — Fri Nov 27 23:50:36 UTC 2026 to Fri Nov 27 23:50:36 UTC 2026 — exit status 0

477-evidence-observations.log · SHA-256 857a71149533439c86e7228c8ffe8c4317d1fdfe766068f1c6c54dff3ff41ac8 — samples — 18:50  1 user, load averages: 1.40 2.05 2.05 — Fri Nov 27 23:50:36 UTC 2026 to Fri Nov 27 23:50:36 UTC 2026 — exit status 0

478-r8-packet.log · SHA-256 1af7f93f0eb20a0fbb1af00a1d5d8f604b4be6c7ee2d27ccb51aa9527226ff8e — r8_packet — 18:51  1 user, load averages: 1.45 1.98 2.02 — Fri Nov 27 23:51:09 UTC 2026 to Fri Nov 27 23:51:09 UTC 2026 — exit status 0

479-r8-message.log · SHA-256 5e6f39990297456a3820fcc24f6b51fbc0ffd4d2943b22f20acd3d0045bcd8b8 — r8msg — 18:51  1 user, load averages: 1.23 1.92 2.00 — Fri Nov 27 23:51:19 UTC 2026 to Fri Nov 27 23:51:19 UTC 2026 — exit status 0

480-r8-message-check.log · SHA-256 3d25ccd0a654d4a859dfd5033434fbf726356598c4e60b1298ec26e91da6a031 — zsh /private/tmp/m3-build.U6WP3RU0/check-message.zsh /private/tmp/m3-build.U6WP3RU0/message-8 — 18:51  1 user, load averages: 1.23 1.92 2.00 — Fri Nov 27 23:51:19 UTC 2026 to Fri Nov 27 23:51:19 UTC 2026 — exit status 0

481-r8-stage.log · SHA-256 0f185c6550ea3e7303d98172e52d7b9b3e02d62eb20a26338cc27e8cc00e246e — git -C tui add scripts/phase3b/m3-evidence.tsx docs/verification/phase-3b-m3-evidence.md — 18:51  1 user, load averages: 1.23 1.92 2.00 — Fri Nov 27 23:51:19 UTC 2026 to Fri Nov 27 23:51:19 UTC 2026 — exit status 0

482-r8-commit.log · SHA-256 c17436e7369de3d1c36f4a24e5e516e60ff3da0ea9faaadc73ecbd2dbf40e6d4 — git -C tui commit -F /private/tmp/m3-build.U6WP3RU0/message-8 — 18:51  1 user, load averages: 1.21 1.90 1.99 — Fri Nov 27 23:51:27 UTC 2026 to Fri Nov 27 23:51:27 UTC 2026 — exit status 0

483-full-start.log · SHA-256 739e0e26af1ca1fbb907fcde4b3aa936bb7dbf2c9ce0cd4b9226b2be0833d3fc — before_full — 18:51  1 user, load averages: 1.21 1.90 1.99 — Fri Nov 27 23:51:27 UTC 2026 to Fri Nov 27 23:51:27 UTC 2026 — exit status 0

484-full-runtime.log · SHA-256 e2417c7baae8e02828bc9e8e83d32d4418408d115fe9720bb7153309d987a8a5 — Pinned Bun runtime check — 18:51  up 6 days, 10:19, 1 user, load averages: 1.58 1.93 2.00 — Fri Nov 27 23:51:54 UTC 2026 to Fri Nov 27 23:51:55 UTC 2026 — exit status 0

485-full-install.log · SHA-256 ad1217668b20b6b8c4bf0eeaff33c58ceb8796456910089d2ba6ff08f83d5894 — bun install v1.4.2 (744846f84) — 18:51  up 6 days, 10:19, 1 user, load averages: 1.58 1.93 2.00 — Fri Nov 27 23:51:56 UTC 2026 to Fri Nov 27 23:51:56 UTC 2026 — exit status 0

486-full-install-state.log · SHA-256 4ca3f763747361e7a9cee602fabe293a01c78895974f3db81a2f7f8010425cb3 — check_install — 18:51  1 user, load averages: 1.58 1.93 2.00 — Fri Nov 27 23:51:56 UTC 2026 to Fri Nov 27 23:51:56 UTC 2026 — exit status 0

487-full-typecheck.log · SHA-256 f805a0df3784caba65dafd975fc4c815a1fe400854527468422e27891e3d01dc — bunx tsc --noEmit — 18:53  up 6 days, 10:20, 1 user, load averages: 1.57 1.86 1.96 — Fri Nov 27 23:53:15 UTC 2026 to Fri Nov 27 23:53:18 UTC 2026 — exit status 0

488-full-suite-runtime.log · SHA-256 be71873d9fe96de9fe50e865945f446181834d08793dafc1b5d98516aabfc81f — Pinned Bun runtime check — 18:53  up 6 days, 10:20, 1 user, load averages: 1.69 1.88 1.97 — Fri Nov 27 23:53:19 UTC 2026 to Fri Nov 27 23:53:20 UTC 2026 — exit status 0

489-full-wait.log · SHA-256 4728948643c3ac861c185339cc0a7f2a562d076dc265b80a3845cc184b9dd7b9 — zsh /private/tmp/m3-build.U6WP3RU0/quiet.zsh — 18:53  up 6 days, 10:20, 1 user, load averages: 1.69 1.88 1.97 — Fri Nov 27 23:53:21 UTC 2026 to Fri Nov 27 23:53:21 UTC 2026 — exit status 0

490-full-test.log · SHA-256 751253a76038c354e65bd57d5973bb324bf673ad21354d7cae7a7e16fe902f8c — bun test v1.4.2 (744846f84) — 18:53  up 6 days, 10:20, 1 user, load averages: 1.69 1.88 1.97 — Fri Nov 27 23:53:21 UTC 2026 to Fri Nov 27 23:58:01 UTC 2026 — exit status 1 — wait 489-full-wait.log

491-closure-record-index.log · SHA-256 052282577d4f0df54a2829ea2b5706ba0dc2e1c143c07b63ff390c637ed27982 — records_for_closure — 18:53  1 user, load averages: 1.89 1.92 1.98 — Fri Nov 27 23:53:30 UTC 2026 to Fri Nov 27 23:53:30 UTC 2026 — exit status 141

492-close-earlier-evidence.log · SHA-256 6f06d4574b3f54e332686e57b2a1c9c2625b9930f05279e87ecac75b9ecc9224 — earlier_evidence — 18:53  1 user, load averages: 1.82 1.90 1.98 — Fri Nov 27 23:53:36 UTC 2026 to Fri Nov 27 23:53:36 UTC 2026 — exit status 0

493-list-compare-script.log · SHA-256 3311a3d07bc0282c5862cb66a5d37d66dbcea9169cc657128f2ef795acb2ccf9 — make_compare — 18:53  1 user, load averages: 2.10 1.96 1.99 — Fri Nov 27 23:53:59 UTC 2026 to Fri Nov 27 23:53:59 UTC 2026 — exit status 0

494-document-sources.log · SHA-256 65132c207305129deebd64b2c7820986ded4893eb7ac2937d3a3b2a2b5fd9836 — doc_sources — 18:54  1 user, load averages: 2.00 1.94 1.99 — Fri Nov 27 23:54:15 UTC 2026 to Fri Nov 27 23:54:15 UTC 2026 — exit status 0

495-path-check-inputs.log · SHA-256 315715cfc03f53f6c4877c3dbfbd43956ff2d060654b80cd012c464265d9e4af — gate_sources — 18:54  1 user, load averages: 1.63 1.86 1.96 — Fri Nov 27 23:54:32 UTC 2026 to Fri Nov 27 23:54:32 UTC 2026 — exit status 0

496-full-progress.log · SHA-256 deeab44d7edf464a0bc3c092056d4738bbf674d9fc028571d31b24f0e8f0d2bb — full_progress — 18:54  1 user, load averages: 1.97 1.93 1.98 — Fri Nov 27 23:54:46 UTC 2026 to Fri Nov 27 23:54:46 UTC 2026 — exit status 0

497-import-check-script.log · SHA-256 bf2ff188ba00e911644a2e330f6e2c7160b30c23a23521d69190d20f9a940f9a — write_import_audit — 18:55  1 user, load averages: 1.45 1.81 1.94 — Fri Nov 27 23:55:09 UTC 2026 to Fri Nov 27 23:55:09 UTC 2026 — exit status 0

498-break-formats.log · SHA-256 f5f547e0b53f58e53328fb762074ce64285ee63811f0a22870134a7f2dad9fdc — break_samples — 18:55  1 user, load averages: 1.55 1.81 1.93 — Fri Nov 27 23:55:38 UTC 2026 to end time unavailable — exit status 127

499-break-formats-corrected.log · SHA-256 ddc024d5f9fc653411bdd7db462942cd2a5effcd376dad5345a6854497a22323 — break_samples — 18:55  1 user, load averages: 1.39 1.76 1.91 — Fri Nov 27 23:55:45 UTC 2026 to Fri Nov 27 23:55:45 UTC 2026 — exit status 0

500-report-helper.log · SHA-256 5886738e0c4003ac18c10aa888ca6d9e8a091d73dba908ebe17c754c57d22f1e — make_record_helpers — 18:56  1 user, load averages: 1.69 1.79 1.92 — Fri Nov 27 23:56:23 UTC 2026 to Fri Nov 27 23:56:23 UTC 2026 — exit status 0

501-protected-path-list.log · SHA-256 416519e25f02fa655fb61af892e63885e728a65e5e9358ccc9c1f7c74c6569b9 — plan_protected — 18:56  1 user, load averages: 1.67 1.78 1.91 — Fri Nov 27 23:56:35 UTC 2026 to Fri Nov 27 23:56:35 UTC 2026 — exit status 0

502-change-inventory.log · SHA-256 726807aeba4e9b929cafd7238f88e60b8186181d1ca55fd01735260d98d34f45 — inspect_diffs_for_report — 18:57  1 user, load averages: 1.62 1.77 1.90 — Fri Nov 27 23:57:04 UTC 2026 to Fri Nov 27 23:57:04 UTC 2026 — exit status 0

503-requirement-account.log · SHA-256 b24eb4bc9df3f64c5f7243f95f838ce0f00cf7df2cbbd9ca271e2a1ba4041ccd — make_account — 18:57  1 user, load averages: 1.97 1.85 1.92 — Fri Nov 27 23:57:32 UTC 2026 to Fri Nov 27 23:57:32 UTC 2026 — exit status 0

504-deviation-record.log · SHA-256 d24f9b32dde2217e60bdb6ef750b0bcd8ca4f90f34138f401f009ac95b31a159 — make_deviation_record — 18:58  1 user, load averages: 1.81 1.86 1.92 — Fri Nov 27 23:58:15 UTC 2026 to Fri Nov 27 23:58:15 UTC 2026 — exit status 0

505-full-failure-cause.log · SHA-256 b30acf4e31e50a3bc578434657003b2295cb99418085d083ed1fd72ae865f59d — full_failure — 18:58  1 user, load averages: 1.74 1.84 1.92 — Fri Nov 27 23:58:23 UTC 2026 to Fri Nov 27 23:58:23 UTC 2026 — exit status 0

506-chaos-scenario-contracts.log · SHA-256 564a2cf3f030ec303be62a80e8defc874a23378245516f6f46d8e874d3a8e4ff — scenario_cause — 18:58  1 user, load averages: 1.55 1.80 1.90 — Fri Nov 27 23:58:32 UTC 2026 to Fri Nov 27 23:58:32 UTC 2026 — exit status 0

507-golden-and-r5-words.log · SHA-256 b943edf175b8635452e68ab82de883f5818c55f073335e2b8c88f67e6cd46143 — golden_evidence — 18:58  1 user, load averages: 1.74 1.83 1.91 — Fri Nov 27 23:58:38 UTC 2026 to Fri Nov 27 23:58:38 UTC 2026 — exit status 0

508-exact-fixture-conflict.log · SHA-256 f646e99fd3d4fead9eb45ed5f8574e01720aaa4bfc8fd472b9d201754bf60a0e — exact_conflict — 18:59  1 user, load averages: 1.32 1.72 1.87 — Fri Nov 27 23:59:07 UTC 2026 to Fri Nov 27 23:59:07 UTC 2026 — exit status 0

509-full-halt-state.log · SHA-256 24b1c88dce62e0ec6475beb9b38f73b1ea2fb19c7164d04f7064f8d3a70644d0 — halt_state — 18:59  1 user, load averages: 1.39 1.71 1.86 — Fri Nov 27 23:59:25 UTC 2026 to Fri Nov 27 23:59:25 UTC 2026 — exit status 0

510-halt-stat.log · SHA-256 c202582cc30713c419927598daa75dd127c348b2b5e8515f2bf6909c69c35aca — git -C tui diff --stat a7ceccbe96950b63646edc1dc6cc8590c957bf28 HEAD — 18:59  1 user, load averages: 1.39 1.71 1.86 — Fri Nov 27 23:59:25 UTC 2026 to Fri Nov 27 23:59:25 UTC 2026 — exit status 0

511-halt-diff.log · SHA-256 935d6f89ad4a280452aeaeb91e42b76e61434635ecee7a6c04e326b0d9de1ace — git -C tui diff a7ceccbe96950b63646edc1dc6cc8590c957bf28 HEAD -- . ':(exclude)docs/verification/phase-3b-m3-build-log.md' ':(exclude)docs/verification/phase-3b-m3-evidence.md' — 18:59  1 user, load averages: 1.39 1.71 1.86 — Fri Nov 27 23:59:25 UTC 2026 to Fri Nov 27 23:59:25 UTC 2026 — exit status 0

512-halt-existing-tests.log · SHA-256 8a7b8ec8fc196dd0af9056ad4c0efe09c7b1bf85b0e9a16e8119455c9b298288 — git -C tui diff --unified=0 a7ceccbe96950b63646edc1dc6cc8590c957bf28 HEAD -- apps/madbridge/test/tui-writers-stage.test.tsx apps/madbridge/test/tui-governance-surfaces.test.tsx apps/madbridge/test/tui-truth-safety.test.tsx test/phase3b/absence.test.tsx test/phase3a/harness-separation.test.ts — 18:59  1 user, load averages: 1.39 1.71 1.86 — Fri Nov 27 23:59:25 UTC 2026 to Fri Nov 27 23:59:25 UTC 2026 — exit status 0

513-halt-listing-format.log · SHA-256 a2e98512ed65f1759ef5a53b16f6e784f20019e104ca190d0b9e210583c26bb3 — prepare_failed_list — 18:59  1 user, load averages: 3.17 2.09 1.99 — Fri Nov 27 23:59:39 UTC 2026 to Fri Nov 27 23:59:39 UTC 2026 — exit status 0

514-halt-test-list.log · SHA-256 1ee65ab39a32a4faa48cf9bb9aea3f8e935638be0c160bf079dcd1148b6d2c0b — python3 /private/tmp/m3-build.U6WP3RU0/compare.py list logs/490-full-test.log — 18:59  1 user, load averages: 3.17 2.09 1.99 — Fri Nov 27 23:59:39 UTC 2026 to Fri Nov 27 23:59:39 UTC 2026 — exit status 0

515-halt-test-comparison.log · SHA-256 c4efb5496aaa9bdc09f1ea44f8c44e0677580fb8f70169a25f8c97bea3f2a250 — python3 /private/tmp/m3-build.U6WP3RU0/compare.py halt logs/490-full-test.log — 18:59  1 user, load averages: 3.17 2.09 1.99 — Fri Nov 27 23:59:39 UTC 2026 to Fri Nov 27 23:59:39 UTC 2026 — exit status 0

516-halt-report-writer.log · SHA-256 5c2efd7cdbeded7020f86e4d68cc0d960c4fe44081ccf97b41cf1735ad450f1b — prepare_halt — 19:00  1 user, load averages: 2.66 2.24 2.06 — Sat Nov 28 00:00:55 UTC 2026 to Sat Nov 28 00:00:55 UTC 2026 — exit status 0

517-write-halt-report.log · SHA-256 bf64fbca0dae70be355a5bc73494d929a9b07f63ed314ae0d07327d188559175 — python3 /private/tmp/m3-build.U6WP3RU0/halt-four.py — 19:01  1 user, load averages: 2.45 2.20 2.05 — Sat Nov 28 00:01:02 UTC 2026 to Sat Nov 28 00:01:12 UTC 2026 — exit status 1

518-correct-report-excerpt.log · SHA-256 461ce3b334a37dd3e6a7b00ab18f7b7dab96ec53c337b1bbc0f8aacdd1ab5656 — fix_halt_shape — 19:01  1 user, load averages: 2.39 2.21 2.05 — Sat Nov 28 00:01:24 UTC 2026 to Sat Nov 28 00:01:24 UTC 2026 — exit status 0

519-write-halt-report.log · SHA-256 1942e402f6519b32368e6262cd4417e2d4488d6b861833af10103e3932ac1bf8 — python3 /private/tmp/m3-build.U6WP3RU0/halt-four.py — 19:01  1 user, load averages: 2.39 2.21 2.05 — Sat Nov 28 00:01:24 UTC 2026 to Sat Nov 28 00:01:34 UTC 2026 — exit status 0

520-halt-report-receipt.log · SHA-256 1ecec098e58df58d9f8fffa982be1224fcb6403f5999e21c477090b9b6f666b9 — verify_halt_report — 19:01  1 user, load averages: 2.09 2.16 2.04 — Sat Nov 28 00:01:47 UTC 2026 to Sat Nov 28 00:01:47 UTC 2026 — exit status 0

521-resume-prompt-hashes.log · SHA-256 4c8d49253595d7c2803cb2aa133a5b7e0ac08c3dab81a4d89ba00af47a6767d2 — check_prompt_hashes — 19:35  1 user, load averages: 2.33 2.38 2.71 — Sat Nov 28 00:35:10 UTC 2026 to Sat Nov 28 00:35:10 UTC 2026 — exit status 0

522-resume-prompt-files.log · SHA-256 26224e9b1b8e618c88c2e99e09ca3ed3cbf8e04f8892c26daa02fdad8427d300 — ls -A prompt — 19:35  1 user, load averages: 2.91 2.50 2.74 — Sat Nov 28 00:35:38 UTC 2026 to Sat Nov 28 00:35:38 UTC 2026 — exit status 0

523-resume-prompt-list.log · SHA-256 861d99cdab5ea2b7ac5dd9a7a7f7978a83a4d76582c6b8cddbe3468496d34aa7 — cat prompt/SHA256.txt — 19:35  1 user, load averages: 2.91 2.50 2.74 — Sat Nov 28 00:35:38 UTC 2026 to Sat Nov 28 00:35:38 UTC 2026 — exit status 0

524-resume-governed-version.log · SHA-256 eb43324dccfb19867d03f1310c70b924fe0ff3100c66dd4e7cabba2274947ac4 — /Users/michaeldaley/builds/codex-governed-0.167.0/node_modules/.bin/codex --version — 19:35  1 user, load averages: 2.91 2.50 2.74 — Sat Nov 28 00:35:38 UTC 2026 to Sat Nov 28 00:35:38 UTC 2026 — exit status 0

525-resume-head.log · SHA-256 1d7625325782e586b5458812e9c436fb62db72ec3cf2f535ea7b2df57453489d — git -C tui rev-parse HEAD — 19:35  1 user, load averages: 2.91 2.50 2.74 — Sat Nov 28 00:35:38 UTC 2026 to Sat Nov 28 00:35:38 UTC 2026 — exit status 0

526-resume-branch.log · SHA-256 b7866e0372924c3450dad4ad7b296d2911ce4ab2ef0fd252aa72cc92a92ad1a0 — git -C tui branch --show-current — 19:35  1 user, load averages: 2.91 2.50 2.74 — Sat Nov 28 00:35:38 UTC 2026 to Sat Nov 28 00:35:38 UTC 2026 — exit status 0

527-resume-worktree.log · SHA-256 5089f6297fae100b2120e2c0df40be30c37dd7e4994bbc6fd95555154d266abc — git -C tui status --porcelain --untracked-files=all — 19:35  1 user, load averages: 2.91 2.50 2.74 — Sat Nov 28 00:35:38 UTC 2026 to Sat Nov 28 00:35:38 UTC 2026 — exit status 0

528-resume-stash.log · SHA-256 ecd43ca03b90b171b81453c50c3bbd9557f77672e295b0ce1a3a1ff46d170d71 — git -C tui stash list — 19:35  1 user, load averages: 2.91 2.50 2.74 — Sat Nov 28 00:35:38 UTC 2026 to Sat Nov 28 00:35:38 UTC 2026 — exit status 0

529-resume-pr-files.log · SHA-256 026c9a98ef3162c9f80557915e7a52c9f0788a8a6b22ae5caf5fe934f70fcf47 — ls -A pr — 19:35  1 user, load averages: 2.91 2.50 2.74 — Sat Nov 28 00:35:38 UTC 2026 to Sat Nov 28 00:35:38 UTC 2026 — exit status 0

530-resume-report-hashes.log · SHA-256 5743ee17676000dee591968a520c511ffa4b13e6c3f7dd561403bc65bf7140cf — pr_hashes — 19:35  1 user, load averages: 2.91 2.50 2.74 — Sat Nov 28 00:35:38 UTC 2026 to Sat Nov 28 00:35:38 UTC 2026 — exit status 0

531-resume-log-inventory.log · SHA-256 4656f74778a60ee9f76e81cd15f56837b500425962adff5d0c66470ec62202cf — check_logs — 19:35  1 user, load averages: 2.91 2.50 2.74 — Sat Nov 28 00:35:38 UTC 2026 to Sat Nov 28 00:35:38 UTC 2026 — exit status 0

532-resume-evidence-files.log · SHA-256 42f5717d028c694259591290e2a30f09a255f7bb93c98f349625d9a2c0a2cdf4 — ls -A evidence — 19:35  1 user, load averages: 2.91 2.50 2.74 — Sat Nov 28 00:35:38 UTC 2026 to Sat Nov 28 00:35:38 UTC 2026 — exit status 0

533-resume-evidence-hashes.log · SHA-256 0b58ace7bdbe789cdeca3749a577e90f0db3c31865e8b8b149ab64e6510b9952 — check_evidence — 19:35  1 user, load averages: 2.91 2.50 2.74 — Sat Nov 28 00:35:38 UTC 2026 to Sat Nov 28 00:35:38 UTC 2026 — exit status 0

534-resume-golden-detail.log · SHA-256 5fe60404e6b93d064f37f4be315a6491c510c5da25f175acc57f4a467ca6274b — resume_plan — 19:35  1 user, load averages: 3.16 2.57 2.76 — Sat Nov 28 00:35:48 UTC 2026 to Sat Nov 28 00:35:48 UTC 2026 — exit status 0

535-grid-runtime.log · SHA-256 607bdaac7eeda469c27524effd9692cc4113c6e47c50225f497da06c2e1a3332 — Pinned Bun runtime check — 19:38  up 6 days, 11:06, 1 user, load averages: 2.32 2.38 2.64 — Sat Nov 28 00:38:41 UTC 2026 to Sat Nov 28 00:38:41 UTC 2026 — exit status 0

536-grid-baseline-wait.log · SHA-256 0849c44634aceec45f038d0459c0b8e0a295c4b653af0a41bbce9d46d453c390 — zsh /private/tmp/m3-build.U6WP3RU0/quiet.zsh — 19:38  up 6 days, 11:06, 1 user, load averages: 2.32 2.38 2.64 — Sat Nov 28 00:38:43 UTC 2026 to Sat Nov 28 00:39:43 UTC 2026 — exit status 0

537-grid-baseline.log · SHA-256 efcb506c128ea5cb0d022ba6ae023072d9b287568ef4737b6e0db793ba5ca015 — bun packages/tui-chaos/src/cli.ts run --scenarios governance_focus,layout_resize --out /private/tmp/m3-build.U6WP3RU0/fourth-grids --no-asciinema — 19:39  up 6 days, 11:07, 1 user, load averages: 1.58 2.17 2.54 — Sat Nov 28 00:39:43 UTC 2026 to Sat Nov 28 00:39:45 UTC 2026 — exit status 1 — wait 536-grid-baseline-wait.log

538-grid-update-runtime.log · SHA-256 00b4686e1812b3c070841c3a1ee71d399a5d19e3c9dcfbda09e22032c55eff21 — Pinned Bun runtime check — 19:41  up 6 days, 11:09, 1 user, load averages: 2.29 2.28 2.53 — Sat Nov 28 00:41:40 UTC 2026 to Sat Nov 28 00:41:40 UTC 2026 — exit status 0

539-grid-update-wait.log · SHA-256 1bc23f029d90fc207d1f924a7cd58ed647b0f31d48cf4bbfe60accf1bd17982d — zsh /private/tmp/m3-build.U6WP3RU0/quiet.zsh — 19:41  up 6 days, 11:09, 1 user, load averages: 2.51 2.32 2.54 — Sat Nov 28 00:41:41 UTC 2026 to Sat Nov 28 01:01:43 UTC 2026 — exit status 2

540-grid-update-wait.log · SHA-256 08b05c02dbfa524b4ee5077a8fc443125e6d1013d554542dc5fddf1c3039b20c — zsh /private/tmp/m3-build.U6WP3RU0/quiet.zsh — 20:07  up 6 days, 11:35, 1 user, load averages: 1.90 2.15 2.48 — Sat Nov 28 01:07:32 UTC 2026 to Sat Nov 28 01:07:32 UTC 2026 — exit status 0

541-grid-update.log · SHA-256 f5f1788804ce744f388472a47606326eae321c1236fc3c44cbc5eb515495138d — bun packages/tui-chaos/src/cli.ts run --scenarios governance_focus,layout_resize --out /private/tmp/m3-build.U6WP3RU0/fourth-grids --no-asciinema --update-goldens — 20:07  up 6 days, 11:35, 1 user, load averages: 1.90 2.15 2.48 — Sat Nov 28 01:07:32 UTC 2026 to Sat Nov 28 01:07:35 UTC 2026 — exit status 0 — wait 540-grid-update-wait.log

542-governance-grid-diff.log · SHA-256 05e05afae41e4624144b0fc4b30201874924ac5e59cc27bd4d63663360608920 — git -C tui diff -- testdata/tui-chaos/goldens/governance_focus.grid.txt — 20:07  1 user, load averages: 1.46 2.02 2.43 — Sat Nov 28 01:07:58 UTC 2026 to Sat Nov 28 01:07:58 UTC 2026 — exit status 0

543-layout-grid-diff.log · SHA-256 20a139bf47393a280d619aa8ca2785c4c31b095a332fa1bb76612ee20dee47f6 — git -C tui diff -- testdata/tui-chaos/goldens/layout_resize.grid.txt — 20:07  1 user, load averages: 1.46 2.02 2.43 — Sat Nov 28 01:07:58 UTC 2026 to Sat Nov 28 01:07:58 UTC 2026 — exit status 0

544-grid-scope.log · SHA-256 20e0bd3ea8351e83e66fa8fcae1dc25654e221363282fe738cae72d30a2c786b — verify_grids — 20:07  1 user, load averages: 1.46 2.02 2.43 — Sat Nov 28 01:07:58 UTC 2026 to Sat Nov 28 01:07:58 UTC 2026 — exit status 0

545-golden-message.log · SHA-256 b83006b12ee2747062460fce26edb369ac158b7736e88bb531a3bbc315896801 — gridmsg — 20:07  1 user, load averages: 1.46 2.02 2.43 — Sat Nov 28 01:07:58 UTC 2026 to Sat Nov 28 01:07:58 UTC 2026 — exit status 0

546-golden-message-check.log · SHA-256 7754c8316ed2d95f2a7e2491d79de80ce15cceca5b03567a05dca61fe536da14 — zsh /private/tmp/m3-build.U6WP3RU0/check-message.zsh /private/tmp/m3-build.U6WP3RU0/message-goldens — 20:07  1 user, load averages: 1.46 2.02 2.43 — Sat Nov 28 01:07:58 UTC 2026 to Sat Nov 28 01:07:58 UTC 2026 — exit status 0

547-golden-stage.log · SHA-256 f1496d4b7589292732db57cb603141226b61983b1f02ed0b49eb4f953b42d623 — git -C tui add testdata/tui-chaos/goldens/governance_focus.grid.txt testdata/tui-chaos/goldens/layout_resize.grid.txt — 20:07  1 user, load averages: 1.46 2.02 2.43 — Sat Nov 28 01:07:58 UTC 2026 to Sat Nov 28 01:07:58 UTC 2026 — exit status 0

548-golden-commit.log · SHA-256 7a86a7d5a5dec3e0f3127152ac9bd681818cbd16bc5a93afb13e5199a2a871d3 — git -C tui commit -F /private/tmp/m3-build.U6WP3RU0/message-goldens — 20:08  1 user, load averages: 1.42 2.01 2.42 — Sat Nov 28 01:08:04 UTC 2026 to Sat Nov 28 01:08:04 UTC 2026 — exit status 0

549-repeat-full-start.log · SHA-256 3c69644c3419d85870ce82c65f186ed878905536a53974fd6e8920c766428092 — full_start — 20:08  1 user, load averages: 1.42 2.01 2.42 — Sat Nov 28 01:08:04 UTC 2026 to Sat Nov 28 01:08:04 UTC 2026 — exit status 0

550-repeat-runtime.log · SHA-256 68b44fea3246b90df9e5e0170b1f549db73398b172a11a6429841240b4ff9afa — Pinned Bun runtime check — 20:08  up 6 days, 11:36, 1 user, load averages: 1.21 1.91 2.37 — Sat Nov 28 01:08:28 UTC 2026 to Sat Nov 28 01:08:28 UTC 2026 — exit status 0

551-repeat-install.log · SHA-256 9a7596b4cd04ecbd9135777d4fae15debea7a7526436a588bcd8fab6a1c03967 — bun install v1.4.2 (744846f84) — 20:08  up 6 days, 11:36, 1 user, load averages: 1.21 1.91 2.37 — Sat Nov 28 01:08:29 UTC 2026 to Sat Nov 28 01:08:30 UTC 2026 — exit status 0

552-repeat-install-state.log · SHA-256 1243017ae884946badd3ed809501adce52eb5f8ebbce433ad15fb6e87897064d — check_install — 20:08  1 user, load averages: 1.21 1.91 2.37 — Sat Nov 28 01:08:30 UTC 2026 to Sat Nov 28 01:08:30 UTC 2026 — exit status 0

553-repeat-typecheck.log · SHA-256 148c427586e504b1cecd21ff99752d775ffd4d5530b0892c66529b3d3a027740 — bunx tsc --noEmit — 20:08  up 6 days, 11:36, 1 user, load averages: 1.21 1.91 2.37 — Sat Nov 28 01:08:31 UTC 2026 to Sat Nov 28 01:08:34 UTC 2026 — exit status 0

554-repeat-suite-runtime.log · SHA-256 7761decbe9f497838f3652a306fa95eb4fe928c6d0f18f3f49e2b020ef7995d5 — Pinned Bun runtime check — 20:09  up 6 days, 11:36, 1 user, load averages: 3.73 2.60 2.61 — Sat Nov 28 01:09:12 UTC 2026 to Sat Nov 28 01:09:12 UTC 2026 — exit status 0

555-repeat-full-wait.log · SHA-256 e41e7e2d4de156313aebd54b55e1ca5e29e51f0ef574b6e8f1278935e2edfd9a — zsh /private/tmp/m3-build.U6WP3RU0/quiet.zsh — 20:09  up 6 days, 11:36, 1 user, load averages: 3.47 2.58 2.60 — Sat Nov 28 01:09:24 UTC 2026 to Sat Nov 28 01:11:54 UTC 2026 — exit status 0

556-repeat-full-test.log · SHA-256 48bdddc7f99479007ad42d1ca05f97af63ffcba85f4dde7b6195ab6a3ebb9cf1 — bun test v1.4.2 (744846f84) — 20:11  up 6 days, 11:39, 1 user, load averages: 1.62 2.29 2.49 — Sat Nov 28 01:11:54 UTC 2026 to Sat Nov 28 01:16:34 UTC 2026 — exit status 0 — wait 555-repeat-full-wait.log

557-closure-paths.log · SHA-256 a1aa68db7a4657aff9caef0ffa441aae8c838b3f7b7e4e713ae56ffa6e85e10d — closure_inputs — 20:12  1 user, load averages: 1.96 2.30 2.48 — Sat Nov 28 01:12:49 UTC 2026 to Sat Nov 28 01:12:49 UTC 2026 — exit status 0

558-closure-functions.log · SHA-256 7daf2ec4a476fcb411eee5adf72ae7cff7315efd9db8fbff774e66f458ddf8c3 — symbol_sources — 20:12  1 user, load averages: 2.05 2.31 2.48 — Sat Nov 28 01:12:57 UTC 2026 to Sat Nov 28 01:12:57 UTC 2026 — exit status 0

559-review-writing-inputs.log · SHA-256 1897d5ed02603498de6528e6bf1a8c48c781e54703d986a2aa18e56237798f2f — ls -1 /private/tmp/m3-build.U6WP3RU0 — 20:16  1 user, load averages: 2.21 2.12 2.35 — Sat Nov 28 01:16:37 UTC 2026 to Sat Nov 28 01:16:37 UTC 2026 — exit status 0

560-review-record-writers.log · SHA-256 6eac452394e70eb340bb6b4207389d0f247e0cef78c18beb4b59e91c51d5c8a8 — cat /private/tmp/m3-build.U6WP3RU0/records.py /private/tmp/m3-build.U6WP3RU0/halt-four.py — 20:16  1 user, load averages: 2.04 2.09 2.34 — Sat Nov 28 01:16:40 UTC 2026 to Sat Nov 28 01:16:40 UTC 2026 — exit status 0

561-review-comparison.log · SHA-256 6df3167eb40df1eb95f791bdfcda6e8f0ccc95330de3b09e54aba3e9e08ad037 — cat /private/tmp/m3-build.U6WP3RU0/compare.py /private/tmp/m3-build.U6WP3RU0/imports.py /private/tmp/m3-build.U6WP3RU0/log.zsh /private/tmp/m3-build.U6WP3RU0/check-message.zsh — 20:16  1 user, load averages: 2.03 2.08 2.34 — Sat Nov 28 01:16:47 UTC 2026 to Sat Nov 28 01:16:47 UTC 2026 — exit status 0

562-corrected-list.log · SHA-256 1abd04435436d66030109c54b4bf361755026341ccb63e7d009f481a2e33b275 — python3 /private/tmp/m3-build.U6WP3RU0/compare.py list logs/556-repeat-full-test.log — 20:16  1 user, load averages: 1.94 2.06 2.33 — Sat Nov 28 01:16:57 UTC 2026 to Sat Nov 28 01:16:57 UTC 2026 — exit status 0

563-corrected-comparison.log · SHA-256 9b46579dc0bd813963235d3400254efb43c9749fc010326d99d817db7b1b503a — python3 /private/tmp/m3-build.U6WP3RU0/compare.py compare logs/556-repeat-full-test.log — 20:16  1 user, load averages: 1.94 2.06 2.33 — Sat Nov 28 01:16:57 UTC 2026 to Sat Nov 28 01:16:57 UTC 2026 — exit status 0

564-corrected-whitespace.log · SHA-256 f25a77e6e0a325309d1a163de28a8005723eecc4c194eced4fe8344279900212 — git -C tui diff --check a7ceccbe96950b63646edc1dc6cc8590c957bf28 HEAD — 20:16  1 user, load averages: 1.94 2.06 2.33 — Sat Nov 28 01:16:57 UTC 2026 to Sat Nov 28 01:16:57 UTC 2026 — exit status 0

565-corrected-paths.log · SHA-256 05e605262c02d9c3c3ac8da4c2014218f9f2ca7acca5d18da5a20ad177e9bbc9 — git -C tui diff --name-status a7ceccbe96950b63646edc1dc6cc8590c957bf28 HEAD — 20:16  1 user, load averages: 1.94 2.06 2.33 — Sat Nov 28 01:16:57 UTC 2026 to Sat Nov 28 01:16:57 UTC 2026 — exit status 0

566-corrected-pin.log · SHA-256 04f03f75fc347266b1a86f89d08c2180af3cb46f43557ef4f3761691ae51ccb7 — git -C tui diff a7ceccbe96950b63646edc1dc6cc8590c957bf28 HEAD -- test/phase3a/harness-separation.test.ts — 20:16  1 user, load averages: 1.94 2.06 2.33 — Sat Nov 28 01:16:58 UTC 2026 to Sat Nov 28 01:16:58 UTC 2026 — exit status 0

567-corrected-protected.log · SHA-256 dc5393cd7708efd498d17827d4e8db96d71402de4fa09bc6226111199b2f9afc — Full command in the source receipt — 20:16  1 user, load averages: 1.94 2.06 2.33 — Sat Nov 28 01:16:58 UTC 2026 to Sat Nov 28 01:16:58 UTC 2026 — exit status 0

568-corrected-packages.log · SHA-256 587f4563726f6e33d9201d83571366d6a3273868097f4081251a06fb49e82b67 — git -C tui diff --stat a7ceccbe96950b63646edc1dc6cc8590c957bf28 HEAD -- '*package.json' '*tsconfig*' bun.lock — 20:16  1 user, load averages: 1.95 2.06 2.32 — Sat Nov 28 01:16:58 UTC 2026 to Sat Nov 28 01:16:58 UTC 2026 — exit status 0

569-corrected-existing.log · SHA-256 196fefe821d4dac228da382b47730b9cd2ff1a50db87c50e6771d7238ec9f165 — git -C tui diff --name-only --diff-filter=M a7ceccbe96950b63646edc1dc6cc8590c957bf28 HEAD -- '*.test.ts' '*.test.tsx' — 20:16  1 user, load averages: 1.95 2.06 2.32 — Sat Nov 28 01:16:58 UTC 2026 to Sat Nov 28 01:16:58 UTC 2026 — exit status 0

570-corrected-importers.log · SHA-256 4cab012900b125466c0c867f99235bd87de6d019fc0735c39711597a91b9fb68 — python3 /private/tmp/m3-build.U6WP3RU0/imports.py — 20:16  1 user, load averages: 1.95 2.06 2.32 — Sat Nov 28 01:16:58 UTC 2026 to Sat Nov 28 01:16:58 UTC 2026 — exit status unrecorded

571-grep-output-format.log · SHA-256 50bf3249eec844040d59c66543e646f1255266d4e4f1dc2a9b043c1c6168394c — python3 - /private/tmp/m3-build.U6WP3RU0/imports.py — 20:17  1 user, load averages: 1.87 2.04 2.32 — Sat Nov 28 01:17:05 UTC 2026 to Sat Nov 28 01:17:05 UTC 2026 — exit status 0

572-grep-text-mode.log · SHA-256 e13ce6cd6fb7ee80a0925b8b0055f9b6563d14cbe4568268628b3b67803d97b4 — python3 - /private/tmp/m3-build.U6WP3RU0/imports.py — 20:17  1 user, load averages: 1.58 1.98 2.29 — Sat Nov 28 01:17:14 UTC 2026 to Sat Nov 28 01:17:14 UTC 2026 — exit status 0

573-corrected-importers.log · SHA-256 e61c7d77be7827c50f740372dba5f342ebd5232541fef399e193e5475ec06511 — python3 /private/tmp/m3-build.U6WP3RU0/imports.py — 20:17  1 user, load averages: 1.58 1.98 2.29 — Sat Nov 28 01:17:14 UTC 2026 to Sat Nov 28 01:17:14 UTC 2026 — exit status unrecorded

574-call-pattern.log · SHA-256 7dc212e0f98a129975960e6569e2139ee77f2ea7a8e7afa05daf87b4c86797d3 — python3 - /private/tmp/m3-build.U6WP3RU0/imports.py — 20:17  1 user, load averages: 1.49 1.94 2.27 — Sat Nov 28 01:17:24 UTC 2026 to Sat Nov 28 01:17:24 UTC 2026 — exit status 0

575-corrected-importers.log · SHA-256 045f4f192a82fddd534ab15ffd6ae6f9ca3023654dfc98acb107e3298bc58ae2 — python3 /private/tmp/m3-build.U6WP3RU0/imports.py — 20:17  1 user, load averages: 1.49 1.94 2.27 — Sat Nov 28 01:17:24 UTC 2026 to Sat Nov 28 01:17:24 UTC 2026 — exit status 0

576-corrected-status.log · SHA-256 d37644a8dcd0007ffe40a6aa11810b4a534dd3154bf6692ee7378909eaa52a42 — git -C tui status -sb — 20:17  1 user, load averages: 1.49 1.94 2.27 — Sat Nov 28 01:17:24 UTC 2026 to Sat Nov 28 01:17:24 UTC 2026 — exit status 0

577-corrected-untracked.log · SHA-256 656a68b79789f0622310d727e3ab3fb666cc9bc3e926acd5758c60d4958f939d — git -C tui ls-files --others --exclude-standard — 20:17  1 user, load averages: 1.49 1.94 2.27 — Sat Nov 28 01:17:24 UTC 2026 to Sat Nov 28 01:17:24 UTC 2026 — exit status 0

578-corrected-existing-diffs.log · SHA-256 a4156b747abfd99ae609922cc67adb6153ca385bbda62d7480b925f0439168b8 — git -C tui diff --unified=0 a7ceccbe96950b63646edc1dc6cc8590c957bf28 HEAD -- apps/madbridge/test/tui-governance-surfaces.test.tsx apps/madbridge/test/tui-truth-safety.test.tsx apps/madbridge/test/tui-writers-stage.test.tsx test/phase3a/harness-separation.test.ts test/phase3b/absence.test.tsx testdata/tui-chaos/goldens/governance_focus.grid.txt testdata/tui-chaos/goldens/layout_resize.grid.txt — 20:17  1 user, load averages: 1.49 1.94 2.27 — Sat Nov 28 01:17:24 UTC 2026 to Sat Nov 28 01:17:24 UTC 2026 — exit status 0

579-review-narratives.log · SHA-256 fe0bc11eb02c747820831b221205eb4666b21fbc13e3faaa26726129f4ee7e09 — cat /private/tmp/m3-build.U6WP3RU0/account.txt /private/tmp/m3-build.U6WP3RU0/deviations.txt — 20:17  1 user, load averages: 1.37 1.91 2.26 — Sat Nov 28 01:17:30 UTC 2026 to Sat Nov 28 01:17:30 UTC 2026 — exit status 0

580-review-scope.log · SHA-256 ab804d0b973b288240e800b0a4fbc5c92b11999e7a3b34ff784dce013e008c92 — sed -n 1,190p logs/557-closure-paths.log — 20:17  1 user, load averages: 1.37 1.91 2.26 — Sat Nov 28 01:17:30 UTC 2026 to Sat Nov 28 01:17:30 UTC 2026 — exit status 0

581-review-coverage.log · SHA-256 337ff0f844a48f4f3af9c1858feb801c8c177c69166390879e11eb7bf569d78d — rg -n '^\| R[1-8]|^##|^###' tui/docs/verification/phase-3b-m3-build-log.md — 20:17  1 user, load averages: 1.37 1.91 2.26 — Sat Nov 28 01:17:30 UTC 2026 to Sat Nov 28 01:17:30 UTC 2026 — exit status 0

582-source-samples.log · SHA-256 c28b4f59bc8850c43c1016324c9c401c32757d7cd0d25694ea0373f81e700a9c — python3 - — 20:17  1 user, load averages: 1.46 1.91 2.26 — Sat Nov 28 01:17:42 UTC 2026 to Sat Nov 28 01:17:42 UTC 2026 — exit status 0

583-closure-facts.log · SHA-256 ad1332a5b2c9617028a8400352b98571a907f8bf3ac253e4686fd36965893ced — python3 - — 20:17  1 user, load averages: 1.89 1.98 2.27 — Sat Nov 28 01:17:54 UTC 2026 to Sat Nov 28 01:17:54 UTC 2026 — exit status 0

584-scope-confirmation.log · SHA-256 e0cc9ae015d088847f8cb3fe35af61e4f7b92d805a7e1df7e3540fa30e52865e — python3 - — 20:18  1 user, load averages: 2.00 2.00 2.28 — Sat Nov 28 01:18:06 UTC 2026 to Sat Nov 28 01:18:06 UTC 2026 — exit status 0

585-prepare-closing-writer.log · SHA-256 340f423e19eab40b820b5dcbeb6ff29fd21692edea42ece467899dd188c78957 — write_new /private/tmp/m3-build.U6WP3RU0/closing.py — 20:19  1 user, load averages: 1.67 1.93 2.23 — Sat Nov 28 01:19:12 UTC 2026 to Sat Nov 28 01:19:12 UTC 2026 — exit status 0

586-closing-message.log · SHA-256 a8ad13f90259fcf2153f4fd843f2594e233c252babb710d43fa91d0aacca4fc4 — write_new /private/tmp/m3-build.U6WP3RU0/message-close — 20:19  1 user, load averages: 1.67 1.93 2.23 — Sat Nov 28 01:19:12 UTC 2026 to Sat Nov 28 01:19:12 UTC 2026 — exit status 0

587-closing-width.log · SHA-256 1259c6fe6ceb724656e6ae455195e31cd74a50384abe2553d4109d710a592e0b — zsh /private/tmp/m3-build.U6WP3RU0/check-message.zsh /private/tmp/m3-build.U6WP3RU0/message-close — 20:19  1 user, load averages: 1.67 1.93 2.23 — Sat Nov 28 01:19:12 UTC 2026 to Sat Nov 28 01:19:12 UTC 2026 — exit status 0

588-append-closing.log · SHA-256 dbdc5674e1040b1a7e649df8650fc71908f6caebd39846cde38e596246972460 — python3 /private/tmp/m3-build.U6WP3RU0/closing.py 587 — 20:19  1 user, load averages: 1.61 1.91 2.22 — Sat Nov 28 01:19:17 UTC 2026 to Sat Nov 28 01:19:28 UTC 2026 — exit status 1

589-gate-format.log · SHA-256 1b5712e960af4a4ecd988a3bd2fa4c4f446f36ce4d2513790754213427c291a9 — bun install --frozen-lockfile — 20:19  1 user, load averages: 1.79 1.94 2.22 — Sat Nov 28 01:19:32 UTC 2026 to Sat Nov 28 01:19:32 UTC 2026 — exit status 0

590-review-draft-redactions.log · SHA-256 a7175067760fd1ebbbcec50ef16b9cb66b29561f98a4c39117cf77ea2ab71bcb — python3 - — 20:19  1 user, load averages: 1.39 1.84 2.18 — Sat Nov 28 01:19:45 UTC 2026 to Sat Nov 28 01:19:47 UTC 2026 — exit status 0

591-draft-quotation-gap.log · SHA-256 8ccd74038b04960f04906dd4825b4ffcf9bbbac85a75c6b2c9daf80b3122fe0a — python3 - /private/tmp/m3-build.U6WP3RU0/closing.py — 20:19  1 user, load averages: 1.62 1.88 2.19 — Sat Nov 28 01:19:55 UTC 2026 to Sat Nov 28 01:19:56 UTC 2026 — exit status 0

The closing writer succeeded in 592. The first independent validation in 593 exited 1 at its digest assertion before its logging wrapper wrote the end time and status. Receipt 594 independently confirmed the committed digest, prefix and absence of trailing whitespace. The subsequent validation checks the opening against its recorded digest.

592-append-closing.log · SHA-256 b91911504599a21d4b31e89c408e0da90eba9900f23d428bb808a1d736cbc3ce — python3 /private/tmp/m3-build.U6WP3RU0/closing.py 591 — 20:19  1 user, load averages: 1.62 1.88 2.19 — Sat Nov 28 01:19:56 UTC 2026 to Sat Nov 28 01:20:07 UTC 2026 — exit status 0

593-closing-validation.log · SHA-256 81ee167215af76a4e45cf8404869f5f205f15c762444933974a472e7b8393006 — verify_close — 20:20  1 user, load averages: 1.88 1.92 2.20 — Sat Nov 28 01:20:19 UTC 2026 to Sat Nov 28 01:20:19 UTC 2026 — exit status unrecorded

594-verify-prefix-facts.log · SHA-256 13f726a05eb8165f1e13ac058b575bbd179e71a76e131acdf6a145641e4762bc — python3 - — 20:20  1 user, load averages: 1.73 1.89 2.18 — Sat Nov 28 01:20:27 UTC 2026 to Sat Nov 28 01:20:27 UTC 2026 — exit status 0

## Fifth resume and stand-in correction

Signed fifth resume, SHA-256 b00d12c38d17bbed2d8c26c171637235f0014130344f00fc12b255b25d2a796e. First delivery report SHA-256 bf702bb1f6386ca9cbe43f783742a969550634b51c7ce29d1eeca18023013efb.

The Founder resumed the same governed record, 01a21e44-af81-7971-81ca-19c10b94e4ff. The prior B22 session check returned CHECK_OK and B4_OK. In a disposable clone at 67dce10bb771092743664dbdafa873e38748b5d4 with Bun 1.4.2, the Founder made the declined execution-principal bridge break. The target in test/phase3b/dispatch.test.ts failed at line 84: the host received two frames where the assertion allowed zero. The three other tests passed. After restoration, at a first one-minute load of 1.79, the same target failed at line 94 in originalBuildInput with FixturePreflightFailed:identity_mismatch. The prior B21 results stand as measured at that commit.

Founder-supplied records on the transfer branch: transfer/m3/founder-break/break-record.txt, SHA-256 2decfd5b972392b0e03b3f3039ec4c5aa4168a4ce0f63f4fb10d62221b7a7364; transfer/m3/founder-break/07-restored-test.log, SHA-256 27de213c436e0c6b6a51deb2715707fd3daf64f40fecd4634a035e2e66e59cf1. The signed fifth resume supplies these observations and digests.

Log 209. The restored run establishes an intermittent stand-in identity-probe failure on committed code. runBoundedProbe can send SIGTERM after reading the identity line while exit is still pending. It requires status zero with no terminating signal. The committed identity-mode stand-in had installed no SIGTERM handler. The Phase 3A fixture installs its handler before mode selection. The earlier attribution of this observation only to the early-ack break is superseded. The acknowledgement assertion caught its intended break in 209.

DEC-20261023-01 B4 and fifth resume item 2 authorize moving the existing SIGTERM registration above the stand-in mode selection. Child, auth and identity modes then share the zero-exit handler. The test assertions, production files and evidence remain byte-identical to the first delivery.

Log 645 exhausted the twenty-minute load wait before Bun started. The Founder directed the builder to repeat the wait. Number 646, reserved for the first batch, had no log. Log 656 is the repeated wait. 645-before-batch-wait.log · SHA-256 2bc92b1609b6f6cd2633c950cf5aa1ea65b20aaf881b78bc91c64307c85dde8d.

### Filtered test at the delivered head and correction

Before correction, 0 of 20 filtered runs failed and 20 passed. At e4dc4042a8b6f58c167ba5311eef6c41bb1225c9, all 20 filtered runs passed. A zero-failure sample alone cannot exclude the original timing race.

656-before-quiet-wait.log · SHA-256 51e6849b73c87e9d199132cb019bc23c70d48ab1a916cb606f44d25d523c3957 — zsh /private/tmp/m3-build.U6WP3RU0/quiet.zsh — 6:49  up 6 days, 22:17, 1 user, load averages: 2.19 1.81 1.83 — Sat Nov 28 11:49:29 UTC 2026 to Sat Nov 28 11:49:59 UTC 2026 — exit status 0.

```text
657-before-batch.log · SHA-256 206dcbe347f9a4323a737bc2e7735460d17f961712419cd3945387caa83a644a — 20 sequential bun test test/phase3b/dispatch.test.ts -t "execution clients and the original build have no host bridge" — 6:49  up 6 days, 22:17, 1 user, load averages: 1.51 1.69 1.78 — Sat Nov 28 11:49:59 UTC 2026 to Sat Nov 28 11:50:24 UTC 2026 — exit status 0.
(lines omitted)
Run 1 start
(lines omitted)
 1 pass
 3 filtered out
 0 fail
 14 expect() calls
Ran 1 test across 1 file. [1137.00ms]
(lines omitted)
Run 1 exit 0
(lines omitted)
Run 2 start
(lines omitted)
 1 pass
 3 filtered out
 0 fail
 14 expect() calls
Ran 1 test across 1 file. [986.00ms]
(lines omitted)
Run 2 exit 0
(lines omitted)
Run 3 start
(lines omitted)
 1 pass
 3 filtered out
 0 fail
 14 expect() calls
Ran 1 test across 1 file. [937.00ms]
(lines omitted)
Run 3 exit 0
(lines omitted)
Run 4 start
(lines omitted)
 1 pass
 3 filtered out
 0 fail
 14 expect() calls
Ran 1 test across 1 file. [943.00ms]
(lines omitted)
Run 4 exit 0
(lines omitted)
Run 5 start
(lines omitted)
 1 pass
 3 filtered out
 0 fail
 14 expect() calls
Ran 1 test across 1 file. [949.00ms]
(lines omitted)
Run 5 exit 0
(lines omitted)
Run 6 start
(lines omitted)
 1 pass
 3 filtered out
 0 fail
 14 expect() calls
Ran 1 test across 1 file. [938.00ms]
(lines omitted)
Run 6 exit 0
(lines omitted)
Run 7 start
(lines omitted)
 1 pass
 3 filtered out
 0 fail
 14 expect() calls
Ran 1 test across 1 file. [943.00ms]
(lines omitted)
Run 7 exit 0
(lines omitted)
Run 8 start
(lines omitted)
 1 pass
 3 filtered out
 0 fail
 14 expect() calls
Ran 1 test across 1 file. [948.00ms]
(lines omitted)
Run 8 exit 0
(lines omitted)
Run 9 start
(lines omitted)
 1 pass
 3 filtered out
 0 fail
 14 expect() calls
Ran 1 test across 1 file. [957.00ms]
(lines omitted)
Run 9 exit 0
(lines omitted)
Run 10 start
(lines omitted)
 1 pass
 3 filtered out
 0 fail
 14 expect() calls
Ran 1 test across 1 file. [940.00ms]
(lines omitted)
Run 10 exit 0
(lines omitted)
Run 11 start
(lines omitted)
 1 pass
 3 filtered out
 0 fail
 14 expect() calls
Ran 1 test across 1 file. [948.00ms]
(lines omitted)
Run 11 exit 0
(lines omitted)
Run 12 start
(lines omitted)
 1 pass
 3 filtered out
 0 fail
 14 expect() calls
Ran 1 test across 1 file. [942.00ms]
(lines omitted)
Run 12 exit 0
(lines omitted)
Run 13 start
(lines omitted)
 1 pass
 3 filtered out
 0 fail
 14 expect() calls
Ran 1 test across 1 file. [949.00ms]
(lines omitted)
Run 13 exit 0
(lines omitted)
Run 14 start
(lines omitted)
 1 pass
 3 filtered out
 0 fail
 14 expect() calls
Ran 1 test across 1 file. [945.00ms]
(lines omitted)
Run 14 exit 0
(lines omitted)
Run 15 start
(lines omitted)
 1 pass
 3 filtered out
 0 fail
 14 expect() calls
Ran 1 test across 1 file. [940.00ms]
(lines omitted)
Run 15 exit 0
(lines omitted)
Run 16 start
(lines omitted)
 1 pass
 3 filtered out
 0 fail
 14 expect() calls
Ran 1 test across 1 file. [963.00ms]
(lines omitted)
Run 16 exit 0
(lines omitted)
Run 17 start
(lines omitted)
 1 pass
 3 filtered out
 0 fail
 14 expect() calls
Ran 1 test across 1 file. [952.00ms]
(lines omitted)
Run 17 exit 0
(lines omitted)
Run 18 start
(lines omitted)
 1 pass
 3 filtered out
 0 fail
 14 expect() calls
Ran 1 test across 1 file. [943.00ms]
(lines omitted)
Run 18 exit 0
(lines omitted)
Run 19 start
(lines omitted)
 1 pass
 3 filtered out
 0 fail
 14 expect() calls
Ran 1 test across 1 file. [961.00ms]
(lines omitted)
Run 19 exit 0
(lines omitted)
Run 20 start
(lines omitted)
 1 pass
 3 filtered out
 0 fail
 14 expect() calls
Ran 1 test across 1 file. [960.00ms]
(lines omitted)
Run 20 exit 0
(lines omitted)
```

661-stand-in-diff.log · SHA-256 3169100223e9873adedbc7b85e951b2a964bc938ada745a051dc595e83c7b24e — git -C tui diff -- test/phase3b/unbridged-stand-in.ts — 6:50  1 user, load averages: 2.08 1.80 1.82 — Sat Nov 28 11:50:38 UTC 2026 to Sat Nov 28 11:50:38 UTC 2026 — exit status 0.

```diff
diff --git a/test/phase3b/unbridged-stand-in.ts b/test/phase3b/unbridged-stand-in.ts
index 196f043..f3f3acb 100644
--- a/test/phase3b/unbridged-stand-in.ts
+++ b/test/phase3b/unbridged-stand-in.ts
@@ -1,8 +1,8 @@
 // Private Phase 3A fixture child and probes. Never record a process environment.
 import { basename } from "node:path";
 if (import.meta.main) {
+  process.on("SIGTERM", () => process.exit(0));
   if (process.argv.includes("--fixture-run")) {
-    process.on("SIGTERM", () => process.exit(0));
     process.stdin.setRawMode(true);
     process.stdin.on("data", data => process.stdout.write(data));
     process.stdin.on("end", () => process.exit(0));
```

Diff quotations have trailing whitespace removed. Correction commit e4dc4042a8b6f58c167ba5311eef6c41bb1225c9 with parent 67dce10bb771092743664dbdafa873e38748b5d4.

668-after-batch-wait.log · SHA-256 4a30a7912defe79ca126e0a4c6c4959505a0d38476f04e5ce8a021550302302d — zsh /private/tmp/m3-build.U6WP3RU0/quiet.zsh — 7:59  up 6 days, 23:27, 1 user, load averages: 2.00 1.88 1.79 — Sat Nov 28 12:59:51 UTC 2026 to Sat Nov 28 13:00:21 UTC 2026 — exit status 0.

```text
669-after-batch.log · SHA-256 b6ee36a562947b0e96b8afa800026a72730ed850979b852ff1d0c23c32d1ce79 — 20 sequential bun test test/phase3b/dispatch.test.ts -t "execution clients and the original build have no host bridge" — 8:00  up 6 days, 23:27, 1 user, load averages: 1.90 1.86 1.79 — Sat Nov 28 13:00:21 UTC 2026 to Sat Nov 28 13:00:47 UTC 2026 — exit status 0.
(lines omitted)
Run 1 start
(lines omitted)
 1 pass
 3 filtered out
 0 fail
 14 expect() calls
Ran 1 test across 1 file. [1308.00ms]
(lines omitted)
Run 1 exit 0
(lines omitted)
Run 2 start
(lines omitted)
 1 pass
 3 filtered out
 0 fail
 14 expect() calls
Ran 1 test across 1 file. [974.00ms]
(lines omitted)
Run 2 exit 0
(lines omitted)
Run 3 start
(lines omitted)
 1 pass
 3 filtered out
 0 fail
 14 expect() calls
Ran 1 test across 1 file. [982.00ms]
(lines omitted)
Run 3 exit 0
(lines omitted)
Run 4 start
(lines omitted)
 1 pass
 3 filtered out
 0 fail
 14 expect() calls
Ran 1 test across 1 file. [968.00ms]
(lines omitted)
Run 4 exit 0
(lines omitted)
Run 5 start
(lines omitted)
 1 pass
 3 filtered out
 0 fail
 14 expect() calls
Ran 1 test across 1 file. [970.00ms]
(lines omitted)
Run 5 exit 0
(lines omitted)
Run 6 start
(lines omitted)
 1 pass
 3 filtered out
 0 fail
 14 expect() calls
Ran 1 test across 1 file. [969.00ms]
(lines omitted)
Run 6 exit 0
(lines omitted)
Run 7 start
(lines omitted)
 1 pass
 3 filtered out
 0 fail
 14 expect() calls
Ran 1 test across 1 file. [964.00ms]
(lines omitted)
Run 7 exit 0
(lines omitted)
Run 8 start
(lines omitted)
 1 pass
 3 filtered out
 0 fail
 14 expect() calls
Ran 1 test across 1 file. [987.00ms]
(lines omitted)
Run 8 exit 0
(lines omitted)
Run 9 start
(lines omitted)
 1 pass
 3 filtered out
 0 fail
 14 expect() calls
Ran 1 test across 1 file. [974.00ms]
(lines omitted)
Run 9 exit 0
(lines omitted)
Run 10 start
(lines omitted)
 1 pass
 3 filtered out
 0 fail
 14 expect() calls
Ran 1 test across 1 file. [990.00ms]
(lines omitted)
Run 10 exit 0
(lines omitted)
Run 11 start
(lines omitted)
 1 pass
 3 filtered out
 0 fail
 14 expect() calls
Ran 1 test across 1 file. [988.00ms]
(lines omitted)
Run 11 exit 0
(lines omitted)
Run 12 start
(lines omitted)
 1 pass
 3 filtered out
 0 fail
 14 expect() calls
Ran 1 test across 1 file. [987.00ms]
(lines omitted)
Run 12 exit 0
(lines omitted)
Run 13 start
(lines omitted)
 1 pass
 3 filtered out
 0 fail
 14 expect() calls
Ran 1 test across 1 file. [977.00ms]
(lines omitted)
Run 13 exit 0
(lines omitted)
Run 14 start
(lines omitted)
 1 pass
 3 filtered out
 0 fail
 14 expect() calls
Ran 1 test across 1 file. [1001.00ms]
(lines omitted)
Run 14 exit 0
(lines omitted)
Run 15 start
(lines omitted)
 1 pass
 3 filtered out
 0 fail
 14 expect() calls
Ran 1 test across 1 file. [981.00ms]
(lines omitted)
Run 15 exit 0
(lines omitted)
Run 16 start
(lines omitted)
 1 pass
 3 filtered out
 0 fail
 14 expect() calls
Ran 1 test across 1 file. [973.00ms]
(lines omitted)
Run 16 exit 0
(lines omitted)
Run 17 start
(lines omitted)
 1 pass
 3 filtered out
 0 fail
 14 expect() calls
Ran 1 test across 1 file. [1007.00ms]
(lines omitted)
Run 17 exit 0
(lines omitted)
Run 18 start
(lines omitted)
 1 pass
 3 filtered out
 0 fail
 14 expect() calls
Ran 1 test across 1 file. [1058.00ms]
(lines omitted)
Run 18 exit 0
(lines omitted)
Run 19 start
(lines omitted)
 1 pass
 3 filtered out
 0 fail
 14 expect() calls
Ran 1 test across 1 file. [979.00ms]
(lines omitted)
Run 19 exit 0
(lines omitted)
Run 20 start
(lines omitted)
 1 pass
 3 filtered out
 0 fail
 14 expect() calls
Ran 1 test across 1 file. [957.00ms]
(lines omitted)
Run 20 exit 0
(lines omitted)
```

### Full run at the correction commit

678-repeat5-full-test.log · SHA-256 f817a18c38d4e16b8caffe7da4db8000f149ed4fcca77529ac6632ab72b4baeb — bun test — 8:04  up 6 days, 23:32, 1 user, load averages: 1.75 2.29 2.05 — Sat Nov 28 13:04:54 UTC 2026 to Sat Nov 28 13:09:33 UTC 2026 — exit status 0.

```text
(lines omitted)
 2159 pass
 0 fail
 28751 expect() calls
Ran 2159 tests across 178 files. [279.43s]
(lines omitted)
```

683-repeat5-comparison.log · SHA-256 485b254525ea0716754b44bdf6224fee9dcfd4a0bbf78b1d44fbec69e2694417 — python3 /private/tmp/m3-build.U6WP3RU0/compare.py compare logs/678-repeat5-full-test.log — 8:09  1 user, load averages: 3.18 2.40 2.15 — Sat Nov 28 13:09:41 UTC 2026 to Sat Nov 28 13:09:41 UTC 2026 — exit status 0.

```text
(lines omitted)
Baseline tests 2139 files 168
Baseline occurrences missing or changed 0
Head tests 2159 files 178
Tests: 2139 + 20 = 2159
Files: 168 + 10 = 178
Every baseline file and full test name passed; zero skips and zero todos.
(lines omitted)
```

The pinned runtime, frozen install and silent no-emit type check passed. The lock was byte-identical before and after. The path inventory includes the two fourth-resume grid changes. Whitespace, protected paths, existing tests, imports, private seams, CLI reachability and clean-tree results are recorded below. The final B21 gates are recorded in the PR body and final report.

### Receipts through preparation of this append

632-resume-prompt-hashes.log · SHA-256 adf5e4814d4ef30ad4bef53e9e35d5a1387c25eb2c576b2a1fc77fd5849e5575 — (cd prompt && shasum -a 256 -c SHA256.txt) — 22:14  1 user, load averages: 2.14 2.57 2.42 — Sat Nov 28 03:14:19 UTC 2026 to Sat Nov 28 03:14:19 UTC 2026 — exit status 0.
633-resume-prompt-list.log · SHA-256 2d2703fbf213d571a55bdb057753d7c3ed2f1b3f88372bcf57a0b370503fa94e — ls -A prompt — 22:14  1 user, load averages: 2.91 2.72 2.48 — Sat Nov 28 03:14:50 UTC 2026 to Sat Nov 28 03:14:50 UTC 2026 — exit status 0.
634-resume-prompt-set.log · SHA-256 4441ae3482b5f33afb39de6d7ba70cb2a940844625a043f6f08613c30aadcad9 — verify_prompt — 22:14  1 user, load averages: 2.91 2.72 2.48 — Sat Nov 28 03:14:50 UTC 2026 to Sat Nov 28 03:14:51 UTC 2026 — exit status 0.
635-resume-version.log · SHA-256 6d410d62ecd556dda9b20d50aa89033e35af2d02a2da9117d32d58037533158e — version_check — 22:14  1 user, load averages: 2.91 2.72 2.48 — Sat Nov 28 03:14:51 UTC 2026 to Sat Nov 28 03:14:51 UTC 2026 — exit status 0.
636-resume-head.log · SHA-256 f404c6cdd7a1ae8f0797a29c73c2eef3ee36edeb4dd0b4237966ec5d946961ab — head_check — 22:14  1 user, load averages: 2.91 2.72 2.48 — Sat Nov 28 03:14:51 UTC 2026 to Sat Nov 28 03:14:51 UTC 2026 — exit status 0.
637-resume-branch.log · SHA-256 da292d702b498573eb9057831e5828331e03aa0f5ac3823c468a69734ac997c3 — branch_check — 22:14  1 user, load averages: 2.91 2.72 2.48 — Sat Nov 28 03:14:51 UTC 2026 to Sat Nov 28 03:14:51 UTC 2026 — exit status 0.
638-resume-tree.log · SHA-256 9d37d01c662257da26e41f6352bf225f42af97c7e660d2043633ac3903863a04 — clean_check — 22:14  1 user, load averages: 2.91 2.72 2.48 — Sat Nov 28 03:14:51 UTC 2026 to Sat Nov 28 03:14:51 UTC 2026 — exit status 0.
639-resume-stash.log · SHA-256 1af6f08351d83079520dd299bbcfaafb165b2c8a709e71c5f25b5d4b906c6fb7 — stash_check — 22:14  1 user, load averages: 2.91 2.72 2.48 — Sat Nov 28 03:14:51 UTC 2026 to Sat Nov 28 03:14:51 UTC 2026 — exit status 0.
640-resume-pr.log · SHA-256 f33615b685fc4421102c5722d420db0a0a82bba5ce3321a89dfa67321a547c00 — python3 - — 22:14  1 user, load averages: 2.91 2.72 2.48 — Sat Nov 28 03:14:51 UTC 2026 to Sat Nov 28 03:14:51 UTC 2026 — exit status 0.
641-resume-log-set.log · SHA-256 b394abe913185211e9cea6943d6a9af3d4de9e475125a44887cc98288ef75eff — python3 - — 22:14  1 user, load averages: 2.91 2.72 2.48 — Sat Nov 28 03:14:51 UTC 2026 to Sat Nov 28 03:14:51 UTC 2026 — exit status 0.
642-resume-evidence.log · SHA-256 6e1af9991f1e385b3ec36b6921e1c30dab7d5b54d81490bfd428a3a7d5766760 — verify_evidence — 22:14  1 user, load averages: 2.91 2.72 2.48 — Sat Nov 28 03:14:52 UTC 2026 to Sat Nov 28 03:14:52 UTC 2026 — exit status 0.
643-before-runtime.log · SHA-256 9120606ebdde08de0468749d73e1752e500f3411304d56de37f66be36bba5fc5 — Pinned Bun runtime check — 22:16  up 6 days, 13:43, 1 user, load averages: 4.25 3.16 2.67 — Sat Nov 28 03:16:17 UTC 2026 to Sat Nov 28 03:16:18 UTC 2026 — exit status 0.
644-correction-sources.log · SHA-256 1dac9bfd79872ac4b569f3e291bd0163f4d0bbafba1e7f8bf8e2959b8fd21dd2 — read_correction — 22:16  1 user, load averages: 4.39 3.21 2.69 — Sat Nov 28 03:16:26 UTC 2026 to Sat Nov 28 03:16:26 UTC 2026 — exit status 0.
645-before-batch-wait.log · SHA-256 2bc92b1609b6f6cd2633c950cf5aa1ea65b20aaf881b78bc91c64307c85dde8d — zsh /private/tmp/m3-build.U6WP3RU0/quiet.zsh — 22:16  up 6 days, 13:44, 1 user, load averages: 3.50 3.10 2.67 — Sat Nov 28 03:16:48 UTC 2026 to Sat Nov 28 03:36:49 UTC 2026 — exit status 2.
647-review-round-delivery.log · SHA-256 ed8d50f6ea9254cc45ef7d016592b0a2496db8f20b770749667ca4ddbffc1f12 — doc_shape — 22:16  1 user, load averages: 3.18 3.05 2.65 — Sat Nov 28 03:16:58 UTC 2026 to Sat Nov 28 03:16:58 UTC 2026 — exit status 0.
648-round-logging-helper.log · SHA-256 a8e972d4f9699f758a5238df3b03e618f30cbe2584ce875c318b25940725ad71 — new_file /private/tmp/m3-build.U6WP3RU0/round5-logging.zsh — 22:17  1 user, load averages: 2.85 2.98 2.64 — Sat Nov 28 03:17:25 UTC 2026 to Sat Nov 28 03:17:25 UTC 2026 — exit status 0.
649-prepare-batch-reader.log · SHA-256 78f68bae1c35b2422f7b4a155194be182db9d73e2b15934195783a16483aecd6 — new_file /private/tmp/m3-build.U6WP3RU0/round5-batch.py — 22:17  1 user, load averages: 2.85 2.98 2.64 — Sat Nov 28 03:17:25 UTC 2026 to Sat Nov 28 03:17:25 UTC 2026 — exit status 0.
650-prepare-round-record.log · SHA-256 9f50d48a0d38cab098100827f404757429e30800de53bb2eed7cd0101695fb18 — new_file /private/tmp/m3-build.U6WP3RU0/round5-record.py — 22:18  1 user, load averages: 3.68 3.08 2.70 — Sat Nov 28 03:18:51 UTC 2026 to Sat Nov 28 03:18:51 UTC 2026 — exit status 0.
651-prepare-correction-message.log · SHA-256 f9e2c3b8ea797b7fa2b1a1431152324774d25905cba9c5f888300cbab4980dad — new_file /private/tmp/m3-build.U6WP3RU0/message-fifth-fix — 22:19  1 user, load averages: 4.43 3.27 2.77 — Sat Nov 28 03:19:04 UTC 2026 to Sat Nov 28 03:19:04 UTC 2026 — exit status 0.
652-prepare-addendum-message.log · SHA-256 28a582ce4f6694daecca30de27a6db7707d2b8ddfe1980d3bc2ebba9a7e7b56c — new_file /private/tmp/m3-build.U6WP3RU0/message-fifth-log — 22:19  1 user, load averages: 4.43 3.27 2.77 — Sat Nov 28 03:19:04 UTC 2026 to Sat Nov 28 03:19:04 UTC 2026 — exit status 0.
653-before-batch-progress.log · SHA-256 061979502a659c7c8f2bcab5e954a28edf678031b7ee1e1049a265e5134ab207 — show_wait — 22:21  1 user, load averages: 3.16 3.29 2.85 — Sat Nov 28 03:21:09 UTC 2026 to Sat Nov 28 03:21:09 UTC 2026 — exit status 0.
654-prepare-full-git-checks.log · SHA-256 d5346597b541b0c4116f096f0da32225007e89ea46296bc9a4dd93d43c4ebd75 — new_file /private/tmp/m3-build.U6WP3RU0/round5-git.zsh — 22:21  1 user, load averages: 3.46 3.35 2.88 — Sat Nov 28 03:21:26 UTC 2026 to Sat Nov 28 03:21:26 UTC 2026 — exit status 0.
655-before-load-observations.log · SHA-256 2a53593a419141c937f7ad4388ec6436593bd4785a8e5fc62d63feb6dda271b3 — awk '/load averages:/{samples++; last=$0; if (samples==1) first=$0} END{print "First",first; print "Most recent",last; print "Uptime lines including receipt header",samples}' logs/645-before-batch-wait.log — 22:27  1 user, load averages: 3.65 4.85 3.83 — Sat Nov 28 03:27:32 UTC 2026 to Sat Nov 28 03:27:32 UTC 2026 — exit status 0.
656-before-quiet-wait.log · SHA-256 51e6849b73c87e9d199132cb019bc23c70d48ab1a916cb606f44d25d523c3957 — zsh /private/tmp/m3-build.U6WP3RU0/quiet.zsh — 6:49  up 6 days, 22:17, 1 user, load averages: 2.19 1.81 1.83 — Sat Nov 28 11:49:29 UTC 2026 to Sat Nov 28 11:49:59 UTC 2026 — exit status 0.
657-before-batch.log · SHA-256 206dcbe347f9a4323a737bc2e7735460d17f961712419cd3945387caa83a644a — 20 sequential bun test test/phase3b/dispatch.test.ts -t "execution clients and the original build have no host bridge" — 6:49  up 6 days, 22:17, 1 user, load averages: 1.51 1.69 1.78 — Sat Nov 28 11:49:59 UTC 2026 to Sat Nov 28 11:50:24 UTC 2026 — exit status 0.
658-round-wait-record.log · SHA-256 705c50220f29bb9dd0168e3527efcd8f8eab0905e7b79af2ccc851070f6f9e09 — python3 - — 6:49  1 user, load averages: 1.92 1.77 1.81 — Sat Nov 28 11:49:38 UTC 2026 to Sat Nov 28 11:49:38 UTC 2026 — exit status 0.
659-before-results.log · SHA-256 65f036e0045c3132a50ebc59fd092351f2e4787542d17323e449b984771cf959 — python3 /private/tmp/m3-build.U6WP3RU0/round5-batch.py logs/657-before-batch.log — 6:50  1 user, load averages: 2.08 1.80 1.82 — Sat Nov 28 11:50:38 UTC 2026 to Sat Nov 28 11:50:38 UTC 2026 — exit status 0.
660-move-stand-in-handler.log · SHA-256 c4586b52288bbc3877a8394a44dd1ef73071eb2bb2f2358507f37027fb9a4b19 — python3 - — 6:50  1 user, load averages: 2.08 1.80 1.82 — Sat Nov 28 11:50:38 UTC 2026 to Sat Nov 28 11:50:38 UTC 2026 — exit status 0.
661-stand-in-diff.log · SHA-256 3169100223e9873adedbc7b85e951b2a964bc938ada745a051dc595e83c7b24e — git -C tui diff -- test/phase3b/unbridged-stand-in.ts — 6:50  1 user, load averages: 2.08 1.80 1.82 — Sat Nov 28 11:50:38 UTC 2026 to Sat Nov 28 11:50:38 UTC 2026 — exit status 0.
662-fifth-fix-message.log · SHA-256 f55ec9c7315675ea3fbba242050c0606d43c6367ca4124df32f774e3b886721b — zsh /private/tmp/m3-build.U6WP3RU0/check-message.zsh /private/tmp/m3-build.U6WP3RU0/message-fifth-fix — 6:50  1 user, load averages: 2.08 1.80 1.82 — Sat Nov 28 11:50:38 UTC 2026 to Sat Nov 28 11:50:38 UTC 2026 — exit status 0.
663-fifth-stage-fix.log · SHA-256 fd3e606b2bf0e5cbb1ddcb3f3d0b0903884c0f342d205c393068fa308a39d693 — git -C tui add -- test/phase3b/unbridged-stand-in.ts — 6:50  1 user, load averages: 2.08 1.80 1.82 — Sat Nov 28 11:50:38 UTC 2026 to Sat Nov 28 11:50:38 UTC 2026 — exit status 0.
664-fifth-fix-scope.log · SHA-256 e528e9b357162d6021b95ebb00f16c4b240c735b84870f5f4723367951b2e3be — check_fix — 6:50  1 user, load averages: 2.08 1.80 1.82 — Sat Nov 28 11:50:38 UTC 2026 to Sat Nov 28 11:50:38 UTC 2026 — exit status 0.
665-fifth-fix-commit.log · SHA-256 f2add22951ebfc4ee1f6d02acf3c814bf6faa8da7c9e3ecce1ae08c58aa544db — git -C tui commit -F /private/tmp/m3-build.U6WP3RU0/message-fifth-fix — 6:50  1 user, load averages: 2.08 1.80 1.82 — Sat Nov 28 11:50:38 UTC 2026 to Sat Nov 28 11:50:38 UTC 2026 — exit status 0.
666-fifth-fix-head.log · SHA-256 8dfddb9b0dbd0b0d890905e098449896d281ba03d08479ec0fcf1a41aba1c9cd — check_head — 6:50  1 user, load averages: 2.08 1.80 1.82 — Sat Nov 28 11:50:38 UTC 2026 to Sat Nov 28 11:50:38 UTC 2026 — exit status 0.
667-after-runtime.log · SHA-256 1539a947f2fd2108ff2b592c5ad3c6bc46b62a03bb1e344d89583aacb3e45263 — Pinned Bun runtime check — 7:59  up 6 days, 23:26, 1 user, load averages: 1.47 1.77 1.75 — Sat Nov 28 12:59:22 UTC 2026 to Sat Nov 28 12:59:23 UTC 2026 — exit status 0.
668-after-batch-wait.log · SHA-256 4a30a7912defe79ca126e0a4c6c4959505a0d38476f04e5ce8a021550302302d — zsh /private/tmp/m3-build.U6WP3RU0/quiet.zsh — 7:59  up 6 days, 23:27, 1 user, load averages: 2.00 1.88 1.79 — Sat Nov 28 12:59:51 UTC 2026 to Sat Nov 28 13:00:21 UTC 2026 — exit status 0.
669-after-batch.log · SHA-256 b6ee36a562947b0e96b8afa800026a72730ed850979b852ff1d0c23c32d1ce79 — 20 sequential bun test test/phase3b/dispatch.test.ts -t "execution clients and the original build have no host bridge" — 8:00  up 6 days, 23:27, 1 user, load averages: 1.90 1.86 1.79 — Sat Nov 28 13:00:21 UTC 2026 to Sat Nov 28 13:00:47 UTC 2026 — exit status 0.
670-after-results.log · SHA-256 97224d91f2e2c14281d42ab1451d8bcb73d4909736af82e31f4875d4f666a70a — python3 /private/tmp/m3-build.U6WP3RU0/round5-batch.py logs/669-after-batch.log require-pass — 8:00  1 user, load averages: 2.94 2.13 1.89 — Sat Nov 28 13:00:53 UTC 2026 to Sat Nov 28 13:00:53 UTC 2026 — exit status 0.
671-repeat5-start.log · SHA-256 9915b99fda745e7092364b45c266d3f6b4468d87e3181e7199014784f1ad5466 — full_start — 8:00  1 user, load averages: 2.94 2.13 1.89 — Sat Nov 28 13:00:53 UTC 2026 to Sat Nov 28 13:00:53 UTC 2026 — exit status 0.
672-repeat5-runtime.log · SHA-256 858327939ba74422e46ded3e594c57ec017ea5566d664d43fe0a1773c3dd1dd4 — Pinned Bun runtime check — 8:01  up 6 days, 23:28, 1 user, load averages: 3.93 2.41 1.99 — Sat Nov 28 13:01:13 UTC 2026 to Sat Nov 28 13:01:13 UTC 2026 — exit status 0.
673-repeat5-install.log · SHA-256 c2e621dd7bb47e6d769b140c8795d6b359972581509ce631927ad654511a2fc3 — bun install --frozen-lockfile — 8:01  up 6 days, 23:28, 1 user, load averages: 3.93 2.41 1.99 — Sat Nov 28 13:01:15 UTC 2026 to Sat Nov 28 13:01:15 UTC 2026 — exit status 0.
674-repeat5-install-state.log · SHA-256 c5547a57472d19dc31499ae34d992e22ea7b8457ff9f4225b3f895e824e862ba — post_install — 8:01  1 user, load averages: 3.93 2.41 1.99 — Sat Nov 28 13:01:15 UTC 2026 to Sat Nov 28 13:01:15 UTC 2026 — exit status 0.
675-repeat5-tsc.log · SHA-256 126d4e17ea7102b200b64a41fba7767efb8f1ec93489c2105fdaf9f4b43c753d — bunx tsc --noEmit — 8:01  up 6 days, 23:28, 1 user, load averages: 3.62 2.37 1.98 — Sat Nov 28 13:01:17 UTC 2026 to Sat Nov 28 13:01:20 UTC 2026 — exit status 0.
676-repeat5-suite-runtime.log · SHA-256 19f007193aae73cf2a1fa2c5fc428ae92b621538d34b78c19de412355bfd6df7 — Pinned Bun runtime check — 8:01  up 6 days, 23:28, 1 user, load averages: 3.33 2.33 1.97 — Sat Nov 28 13:01:22 UTC 2026 to Sat Nov 28 13:01:22 UTC 2026 — exit status 0.
677-repeat5-full-wait.log · SHA-256 631a4edb76300a27bfa44c6587707ac692d2b100f5c52101cd9c0b4214008faa — zsh /private/tmp/m3-build.U6WP3RU0/quiet.zsh — 8:01  up 6 days, 23:28, 1 user, load averages: 3.33 2.33 1.97 — Sat Nov 28 13:01:23 UTC 2026 to Sat Nov 28 13:04:54 UTC 2026 — exit status 0.
678-repeat5-full-test.log · SHA-256 f817a18c38d4e16b8caffe7da4db8000f149ed4fcca77529ac6632ab72b4baeb — bun test — 8:04  up 6 days, 23:32, 1 user, load averages: 1.75 2.29 2.05 — Sat Nov 28 13:04:54 UTC 2026 to Sat Nov 28 13:09:33 UTC 2026 — exit status 0.
679-fifth-receipt-checker.log · SHA-256 63df79c4086ed7f27d0d56101b193499e9ceb7d9c1d557378a01d625c002fd4b — new_file /private/tmp/m3-build.U6WP3RU0/round5-check.py — 8:04  1 user, load averages: 1.86 2.34 2.06 — Sat Nov 28 13:04:36 UTC 2026 to Sat Nov 28 13:04:36 UTC 2026 — exit status 0.
680-fifth-full-progress.log · SHA-256 b2ce862ff59b8f5f01dc36b18c2db40ad17566aa388ce042a5671b969fc015c4 — suite_status — 8:05  1 user, load averages: 2.92 2.50 2.14 — Sat Nov 28 13:05:45 UTC 2026 to Sat Nov 28 13:05:45 UTC 2026 — exit status 0.
681-fifth-record-receipts.log · SHA-256 4da3b589481d08bcd186224ce6998bfd6da1b01306517be0ede1230009e6afd2 — python3 - — 8:05  1 user, load averages: 2.41 2.40 2.11 — Sat Nov 28 13:05:58 UTC 2026 to Sat Nov 28 13:05:58 UTC 2026 — exit status 0.
682-repeat5-list.log · SHA-256 3a04c10d2e04c7983eb42a2eb46f0cac1882c7e529f17074470d572ef2cdd633 — python3 /private/tmp/m3-build.U6WP3RU0/compare.py list logs/678-repeat5-full-test.log — 8:09  1 user, load averages: 3.18 2.40 2.15 — Sat Nov 28 13:09:41 UTC 2026 to Sat Nov 28 13:09:41 UTC 2026 — exit status 0.
683-repeat5-comparison.log · SHA-256 485b254525ea0716754b44bdf6224fee9dcfd4a0bbf78b1d44fbec69e2694417 — python3 /private/tmp/m3-build.U6WP3RU0/compare.py compare logs/678-repeat5-full-test.log — 8:09  1 user, load averages: 3.18 2.40 2.15 — Sat Nov 28 13:09:41 UTC 2026 to Sat Nov 28 13:09:41 UTC 2026 — exit status 0.
684-repeat5-whitespace.log · SHA-256 f4bdb802575e146beb83a15c723f7c2b72157de4514dc99ff88da9c708a67696 — git -C tui diff --check a7ceccbe96950b63646edc1dc6cc8590c957bf28 HEAD — 8:09  1 user, load averages: 3.18 2.40 2.15 — Sat Nov 28 13:09:41 UTC 2026 to Sat Nov 28 13:09:41 UTC 2026 — exit status 0.
685-repeat5-paths.log · SHA-256 51bd33d5e40d6c2a61a5bbe31ef2e59be186b1f96c4d762faeae4f98d503b45f — git -C tui diff --name-status a7ceccbe96950b63646edc1dc6cc8590c957bf28 HEAD — 8:09  1 user, load averages: 3.18 2.40 2.15 — Sat Nov 28 13:09:41 UTC 2026 to Sat Nov 28 13:09:41 UTC 2026 — exit status 0.
686-repeat5-pin.log · SHA-256 fca1bcca6728c59bd08da5e83d1453098163f96c58c0aa2dad0f3e8178a3dc49 — git -C tui diff a7ceccbe96950b63646edc1dc6cc8590c957bf28 HEAD -- test/phase3a/harness-separation.test.ts — 8:09  1 user, load averages: 3.18 2.40 2.15 — Sat Nov 28 13:09:41 UTC 2026 to Sat Nov 28 13:09:41 UTC 2026 — exit status 0.
687-repeat5-protected.log · SHA-256 0bb423266cea972b590885cfa9fe1e734b4658031cb73338fcc00d41df4aa287 — Full command in cited log — 8:09  1 user, load averages: 3.18 2.40 2.15 — Sat Nov 28 13:09:41 UTC 2026 to Sat Nov 28 13:09:41 UTC 2026 — exit status 0.
688-repeat5-packages.log · SHA-256 86621fc936eb79a721b7f8d3e617b6f5b392aeed0037d8bb3179a554569574b3 — git -C tui diff --stat a7ceccbe96950b63646edc1dc6cc8590c957bf28 HEAD -- '*package.json' '*tsconfig*' bun.lock — 8:09  1 user, load averages: 3.18 2.40 2.15 — Sat Nov 28 13:09:41 UTC 2026 to Sat Nov 28 13:09:41 UTC 2026 — exit status 0.
689-repeat5-existing.log · SHA-256 23fd7d973f889caf14192a2d352198406a7878a3de6a582b5f52c2a52147f598 — git -C tui diff --name-only --diff-filter=M a7ceccbe96950b63646edc1dc6cc8590c957bf28 HEAD -- '*.test.ts' '*.test.tsx' — 8:09  1 user, load averages: 3.18 2.40 2.15 — Sat Nov 28 13:09:41 UTC 2026 to Sat Nov 28 13:09:41 UTC 2026 — exit status 0.
690-repeat5-importers.log · SHA-256 89d0ca1d4f25f9c7b42504f32e05ff96ac1272bd9abc033dcfc8dd97f383d3a1 — python3 /private/tmp/m3-build.U6WP3RU0/imports.py — 8:09  1 user, load averages: 3.18 2.40 2.15 — Sat Nov 28 13:09:41 UTC 2026 to Sat Nov 28 13:09:41 UTC 2026 — exit status 0.
691-repeat5-status.log · SHA-256 c348f392d3282d17619dc63c4e200011995df88fd80847d1309b1f93547a4b0a — git -C tui status -sb — 8:09  1 user, load averages: 3.18 2.40 2.15 — Sat Nov 28 13:09:41 UTC 2026 to Sat Nov 28 13:09:41 UTC 2026 — exit status 0.
692-repeat5-untracked.log · SHA-256 a6404570a7b0cf9c8ad2f7538b7db636fc6e2c5b3e890f309d551b09014f2c30 — git -C tui ls-files --others --exclude-standard — 8:09  1 user, load averages: 3.18 2.40 2.15 — Sat Nov 28 13:09:41 UTC 2026 to Sat Nov 28 13:09:41 UTC 2026 — exit status 0.
693-fifth-log-message.log · SHA-256 47c75b5a208422ce549b22ae87b92d6a012e61f3835dcf4f5d7a10e892da7acc — zsh /private/tmp/m3-build.U6WP3RU0/check-message.zsh /private/tmp/m3-build.U6WP3RU0/message-fifth-log — 8:09  1 user, load averages: 2.77 2.35 2.13 — Sat Nov 28 13:09:55 UTC 2026 to Sat Nov 28 13:09:55 UTC 2026 — exit status 0.

The subsequent append validation, commit and final gates have independent receipts in the fifth-resume report.

## Sixth resume and R7 observation correction

Sixth resume SHA-256 6634ea039914c62817d82242c403168d3c5e4a472ec22ea68171c93d00cdf58f.

The Founder resumed session 01a21e44-af81-7971-81ca-19c10b94e4ff in the same record. At 42852df9bb10b0fe59e42c46c7432f8f7356d4cb the B22 record check returned CHECK_OK and B4_OK. The Founder repeated the execution-principal break. The guarded assertion at dispatch.test.ts line 84 received two host frames and failed. The other three tests passed. After restoration all four passed. The Founder pushed the branch and opened draft pull request 258. The Founder reports fresh-clone B21 passes on the MacBook with Bun 1.4.2 and Ubuntu with Bun 1.4.1, each 2,159 passes across 178 files with zero failures, skips and todos. Verify passed. Verify (macOS) run 46151388582, job 140998586061, used Bun 1.4.1. Its first suite passed, including the R7 test in 1361.63 ms. Its second suite had 2,158 passes and one failure across 178 files. The payload case expected MalformedFrameError: ready carries no payload at malformed-host.test.ts line 10 and received null. The R7 test ran for 2588.95 ms. The signed sixth resume supplies these CI and Founder observations.

DEC-20261127-01 and the sixth resume authorize the R7 correction and its before-and-after runs, with every assertion intact. Standing leave covers an M3-added test, helper or seam that fails on a builder, Founder or PR 258 CI run, within B19, until merge. A base-test failure still halts. The corrected file runs, consecutive suites, any required break and the final gates are subject to the specific halt conditions in item 2e. This is a builder correction, with no review verdict or added review round.

### Measurements at the fifth-round head

At 42852df9bb10b0fe59e42c46c7432f8f7356d4cb, 0 of 20 file runs failed. In addition, 0 of the two consecutive bare suites failed. These are descriptive samples on the pinned Mac Bun 1.4.2. CI ran Bun 1.4.1.

```text
728-sixth-before-batch.log · SHA-256 23e4265e287fe87de30b2908f850fc063d12e9749b0cb9a0edf85027dd72058d — 20 sequential runs of bun test test/phase3b/malformed-host.test.ts — 19:45  up 7 days, 11:13, 1 user, load averages: 1.89 2.77 2.39 — Sun Nov 29 00:45:25 UTC 2026 to Sun Nov 29 00:45:59 UTC 2026 — exit status 0. Wait 727-sixth-before-wait.log.
(lines omitted)
Run 1 start
(lines omitted)
 1 pass
 0 fail
 26 expect() calls
Ran 1 test across 1 file. [1485.00ms]
(lines omitted)
Run 1 exit 0
(lines omitted)
Run 2 start
(lines omitted)
 1 pass
 0 fail
 26 expect() calls
Ran 1 test across 1 file. [1369.00ms]
(lines omitted)
Run 2 exit 0
(lines omitted)
Run 3 start
(lines omitted)
 1 pass
 0 fail
 26 expect() calls
Ran 1 test across 1 file. [1377.00ms]
(lines omitted)
Run 3 exit 0
(lines omitted)
Run 4 start
(lines omitted)
 1 pass
 0 fail
 26 expect() calls
Ran 1 test across 1 file. [1350.00ms]
(lines omitted)
Run 4 exit 0
(lines omitted)
Run 5 start
(lines omitted)
 1 pass
 0 fail
 26 expect() calls
Ran 1 test across 1 file. [1358.00ms]
(lines omitted)
Run 5 exit 0
(lines omitted)
Run 6 start
(lines omitted)
 1 pass
 0 fail
 26 expect() calls
Ran 1 test across 1 file. [1414.00ms]
(lines omitted)
Run 6 exit 0
(lines omitted)
Run 7 start
(lines omitted)
 1 pass
 0 fail
 26 expect() calls
Ran 1 test across 1 file. [1374.00ms]
(lines omitted)
Run 7 exit 0
(lines omitted)
Run 8 start
(lines omitted)
 1 pass
 0 fail
 26 expect() calls
Ran 1 test across 1 file. [1371.00ms]
(lines omitted)
Run 8 exit 0
(lines omitted)
Run 9 start
(lines omitted)
 1 pass
 0 fail
 26 expect() calls
Ran 1 test across 1 file. [1367.00ms]
(lines omitted)
Run 9 exit 0
(lines omitted)
Run 10 start
(lines omitted)
 1 pass
 0 fail
 26 expect() calls
Ran 1 test across 1 file. [1353.00ms]
(lines omitted)
Run 10 exit 0
(lines omitted)
Run 11 start
(lines omitted)
 1 pass
 0 fail
 26 expect() calls
Ran 1 test across 1 file. [1375.00ms]
(lines omitted)
Run 11 exit 0
(lines omitted)
Run 12 start
(lines omitted)
 1 pass
 0 fail
 26 expect() calls
Ran 1 test across 1 file. [1357.00ms]
(lines omitted)
Run 12 exit 0
(lines omitted)
Run 13 start
(lines omitted)
 1 pass
 0 fail
 26 expect() calls
Ran 1 test across 1 file. [1360.00ms]
(lines omitted)
Run 13 exit 0
(lines omitted)
Run 14 start
(lines omitted)
 1 pass
 0 fail
 26 expect() calls
Ran 1 test across 1 file. [1369.00ms]
(lines omitted)
Run 14 exit 0
(lines omitted)
Run 15 start
(lines omitted)
 1 pass
 0 fail
 26 expect() calls
Ran 1 test across 1 file. [1357.00ms]
(lines omitted)
Run 15 exit 0
(lines omitted)
Run 16 start
(lines omitted)
 1 pass
 0 fail
 26 expect() calls
Ran 1 test across 1 file. [1428.00ms]
(lines omitted)
Run 16 exit 0
(lines omitted)
Run 17 start
(lines omitted)
 1 pass
 0 fail
 26 expect() calls
Ran 1 test across 1 file. [1340.00ms]
(lines omitted)
Run 17 exit 0
(lines omitted)
Run 18 start
(lines omitted)
 1 pass
 0 fail
 26 expect() calls
Ran 1 test across 1 file. [1369.00ms]
(lines omitted)
Run 18 exit 0
(lines omitted)
Run 19 start
(lines omitted)
 1 pass
 0 fail
 26 expect() calls
Ran 1 test across 1 file. [1317.00ms]
(lines omitted)
Run 19 exit 0
(lines omitted)
Run 20 start
(lines omitted)
 1 pass
 0 fail
 26 expect() calls
Ran 1 test across 1 file. [1372.00ms]
(lines omitted)
Run 20 exit 0
(lines omitted)
```

```text
731-sixth-before-suite.log · SHA-256 87eeff79633100420d29481df6ad588c56559dbb2b6f6ef0541a10d673c73d22 — bun test — 20:05  up 7 days, 11:33, 1 user, load averages: 1.96 2.09 2.11 — Sun Nov 29 01:05:37 UTC 2026 to Sun Nov 29 01:10:21 UTC 2026 — exit status 0. Wait 730-sixth-before-suite-wait.log.
(lines omitted)
 2159 pass
 0 fail
 28721 expect() calls
Ran 2159 tests across 178 files. [283.34s]
(lines omitted)
```

```text
734-sixth-before-suite.log · SHA-256 3eb2916e614995417015b1c7fa0db0feb0bdf394166c05f666d4a74ae30b85e1 — bun test — 20:11  up 7 days, 11:38, 1 user, load averages: 1.70 2.29 2.24 — Sun Nov 29 01:11:11 UTC 2026 to Sun Nov 29 01:15:53 UTC 2026 — exit status 0. Wait 733-sixth-before-suite-wait.log.
(lines omitted)
 2159 pass
 0 fail
 28720 expect() calls
Ran 2159 tests across 178 files. [281.83s]
(lines omitted)
```

### Cause and temporary observation

The committed seam queues one of the two recorded facts. factStream checks that queue only after a real stdout read returns with data and the old decoder buffer is empty. A clean EOF exits before that check. The stand-in polls for its next output filename and advances the sequence even if it read an empty file. The original writer created the wake filename before writing its contents. There was no acknowledgement that the child emitted it or the decoder examined it. Independently, the helper sampled the monitor cause and ledger after at most 1,700 ms, then closed the broker and obtained the decoder result during cleanup. Teardown could therefore determine what the test reported.

In the temporary diagnostic the wake file was visible empty before its contents were written. The injected fixture remained pending, the session remained active, and the failure count was zero at the sampling point. Cleanup caused a real read with zero undecoded bytes, and only then was the fixture decoded. The decoder-error assertion passed, but line 12 observed a null monitor cause instead of claude-code attestation_malformed. CI observed null at line 10. This experiment establishes the missed-wake and premature-teardown race. The CI excerpt does not distinguish an EOF, an incomplete buffered fact or the wake-file interleaving on that particular run.

```diff
Diff with trailing whitespace removed. 742-sixth-diagnostic-diff.log · SHA-256 f3ce5c9f0abca3281b6912f418d680f396d287a1ccc7628d0744dc7a822a7ffb.
diff --git a/packages/broker/src/pty-host-supervisor.ts b/packages/broker/src/pty-host-supervisor.ts
index def0d2b..688fe29 100644
--- a/packages/broker/src/pty-host-supervisor.ts
+++ b/packages/broker/src/pty-host-supervisor.ts
@@ -389,6 +389,7 @@ async function* factStream(proc: Bun.Subprocess, read: FaultRead): AsyncGenerato
   try {
     for (;;) {
       const { done, value } = await reader.read();
+      if (read.pending) console.log("diagnostic: read while fixture pending", done ? "EOF" : "data", "undecoded bytes", buffer.length);
       if (done) break;
       if (read.pending && buffer.length === 0) {
         buffer = read.pending;
diff --git a/test/phase3b/malformed-observation.ts b/test/phase3b/malformed-observation.ts
index da81860..9b9fe70 100644
--- a/test/phase3b/malformed-observation.ts
+++ b/test/phase3b/malformed-observation.ts
@@ -66,13 +66,17 @@ export async function malformedObservation(surface: Surface, fault: keyof typeof
     await observed(() => frames.length > 0);
     unsafeTestOnlyInjectHostOutput(host.handle, malformedFacts[fault]);
     // A genuine stand-in output wakes the supervisor's pending stdout read.
+    t.release(surface, 2, "");
+    await Bun.sleep(150);
     t.release(surface, 2, "  \t");
+    console.log("diagnostic: completed the previously empty wake file");
     const deadline = performance.now() + 1700;
     do {
       endPhase = (await t.client.getSnapshot()).phase;
       if (endPhase === "closed") break;
       await Bun.sleep(5);
     } while (performance.now() < deadline);
+    console.log("diagnostic: phase before cleanup", endPhase, "monitor failures", t.failures.length);
     cause = t.failures.find(item => item.startsWith(surface + " ")) ?? null;
     interruptions = t.build.state.ledger!.readAfter(0).map(row => JSON.parse(row.event_json))
       .filter(row => row.event_type === "session_interrupted").map(row => String(row.reason_code));
```

```text
745-sixth-diagnostic-test.log · SHA-256 18b8bac4c675852a951378f3c42f2fab40cd2acc3b7212fc1c013374ade78c1c — bun test test/phase3b/malformed-host.test.ts — 20:26  up 7 days, 11:53, 1 user, load averages: 1.96 2.78 2.70 — Sun Nov 29 01:26:12 UTC 2026 to Sun Nov 29 01:26:15 UTC 2026 — exit status 1. Wait 744-sixth-diagnostic-wait.log.
(lines omitted)
diagnostic: completed the previously empty wake file
diagnostic: phase before cleanup active monitor failures 0
diagnostic: read while fixture pending data undecoded bytes 0
(lines omitted)
error: expect(received).toBe(expected)
(lines omitted)
Expected: "claude-code attestation_malformed"
Received: null
(lines omitted)
      at <anonymous> (/Users/michaeldaley/builds/m3-r1/tui/test/phase3b/malformed-host.test.ts:12:28)
(lines omitted)
 0 pass
 1 fail
(lines omitted)
Ran 1 test across 1 file. [2.60s]
(lines omitted)
```

Log 748 restored the supervisor. The restore helper accepts one path. The independent comparison in 749 detected the observer still modified. Log 750 restored it and 751 verified the clean tree and both original hashes. The supervisor SHA-256 is 53e326aca9d90d8cb8ffe625554fda88095c4237e583c656816be899c431d71f. The observer before correction is 688083b745c66e3a8ffb77e064d239446b899040f3fe2c8dfa1808090558dd12. The fix changes the latter to fade1a936629e25564abbdbd0d6cd21c6c1930f65304eb9777e910ee8c97464d.

### Corrected code and validation

Only test/phase3b/malformed-observation.ts changed in 5cd9c7277c3e73fe53da4d7a5618b325e7a562db. The helper atomically renames the completed positive-control file into place and waits for its two bytes on the founder client. A real resize acknowledgement establishes a complete host fact after that control. Only then does the helper queue the existing fixture and request a second resize. That command wakes the read without adding output bytes. The helper captures MalformedFrameError from the active fact subscription and observes session closure before reading the cause and ledger. A second successfully decoded acknowledgement yields no decoder-error observation. The 1,700 ms watchdog rejects an incomplete observation, and cleanup only drains the streams. The test, all its assertions, the two allowed fault records, the production read path and the evidence files retain their first-delivery contents relative to the fifth-round head.

```diff
Diff with trailing whitespace removed. 753-sixth-fix-diff.log · SHA-256 464ed41d63c5af5570ba99bb854eaf6af3ff2c3e6a2154f0a1e6a5490dbba87b.
diff --git a/test/phase3b/malformed-observation.ts b/test/phase3b/malformed-observation.ts
index da81860..7b81fb6 100644
--- a/test/phase3b/malformed-observation.ts
+++ b/test/phase3b/malformed-observation.ts
@@ -1,4 +1,5 @@
-import { readFileSync } from "node:fs";
+import { readFileSync, renameSync, writeFileSync } from "node:fs";
+import { join } from "node:path";
 import type { BuildResult } from "../../packages/supervisor/src/index";
 import { MalformedFrameError } from "../../packages/broker/src/pty-host-protocol";
 import { unsafeTestOnlyInjectHostOutput } from "../../packages/broker/src/pty-host-supervisor";
@@ -33,6 +34,30 @@ export async function malformedObservation(surface: Surface, fault: keyof typeof
     for await (const frame of t.client.output(t.writer.execution_id)) frames.push([...frame.bytes]);
   })();

+  let observing = true;
+  async function observeHostFault() {
+    // This fresh transport has issued no resize. Its first acknowledgement
+    // marks a complete fact after the positive control; the second command
+    // wakes the next read without generating any client output.
+    const resize = { kind: "resize", cols: 80, rows: 24 } as const;
+    let armed = false;
+    host.handle.send(resize);
+    try {
+      for await (const fact of host.handle.facts()) {
+        if (!observing) return;
+        if (fact.kind !== "ack" || fact.ofKind !== "resize") continue;
+        if (armed) return; // Both acks decoded: the fixture did not reject.
+        unsafeTestOnlyInjectHostOutput(host.handle, malformedFacts[fault]);
+        armed = true;
+        host.handle.send(resize);
+      }
+    } catch (error) {
+      if (!armed || !(error instanceof MalformedFrameError)) throw error;
+      failure.decodeError = error.name + ": " + error.message;
+      await observed(async () => !observing || (await t.client.getSnapshot()).phase === "closed");
+    }
+  }
+
   async function closeAndDrain(build: BuildResult) {
     if (!build.ok) throw new Error("expected active fixture");
     const state = build.state;
@@ -43,7 +68,6 @@ export async function malformedObservation(surface: Surface, fault: keyof typeof
           for await (const _ of entry.handle.facts()) {}
         } catch (error) {
           if (entry !== host || !(error instanceof MalformedFrameError)) throw error;
-          failure.decodeError = error.name + ": " + error.message;
         }
       }
       await observed(() => {
@@ -60,22 +84,26 @@ export async function malformedObservation(surface: Surface, fault: keyof typeof

   let active = "", endPhase = "", cause: string | null = null;
   let interruptions: string[] = [];
+  let watchdog: ReturnType<typeof setTimeout> | undefined;
   try {
     active = (await t.client.getSnapshot()).phase;
-    t.release(surface, 1, " \t");
-    await observed(() => frames.length > 0);
-    unsafeTestOnlyInjectHostOutput(host.handle, malformedFacts[fault]);
-    // A genuine stand-in output wakes the supervisor's pending stdout read.
-    t.release(surface, 2, "  \t");
-    const deadline = performance.now() + 1700;
-    do {
-      endPhase = (await t.client.getSnapshot()).phase;
-      if (endPhase === "closed") break;
-      await Bun.sleep(5);
-    } while (performance.now() < deadline);
+    // Publish the complete marker before the stand-in can open its file.
+    const marker = join(t.root, surface + "-output-1");
+    writeFileSync(marker + ".tmp", " \t");
+    renameSync(marker + ".tmp", marker);
+    await observed(() => frames.some(bytes => bytes.length === 2 && bytes[0] === 32 && bytes[1] === 9));
+    const deadline = new Promise<never>((_, reject) => {
+      watchdog = setTimeout(() => reject(new Error("malformed host observation deadline")), 1700);
+    });
+    await Promise.race([observeHostFault(), deadline]);
+    endPhase = (await t.client.getSnapshot()).phase;
     cause = t.failures.find(item => item.startsWith(surface + " ")) ?? null;
     interruptions = t.build.state.ledger!.readAfter(0).map(row => JSON.parse(row.event_json))
       .filter(row => row.event_type === "session_interrupted").map(row => String(row.reason_code));
-  } finally { await t.close(closeAndDrain); }
+  } finally {
+    observing = false;
+    clearTimeout(watchdog);
+    await t.close(closeAndDrain);
+  }
   return { surface, fault, active, endPhase, ...failure, cause, interruptions, frames };
 }
```

At 5cd9c7277c3e73fe53da4d7a5618b325e7a562db, all 50 R7 file runs passed. Both consecutive bare suites and the subsequent full run each passed 2,159 tests across 178 files with zero failures.

```text
762-sixth-after-batch.log · SHA-256 8959980033eb621438ccf6f519af5aa7c2737892cdb49eddb9290cde8a802df5 — 50 sequential runs of bun test test/phase3b/malformed-host.test.ts — 20:41  up 7 days, 12:09, 1 user, load averages: 1.95 3.66 4.20 — Sun Nov 29 01:41:39 UTC 2026 to Sun Nov 29 01:43:00 UTC 2026 — exit status 0. Wait 761-sixth-after-wait.log.
(lines omitted)
Run 1 start
(lines omitted)
 1 pass
 0 fail
 26 expect() calls
Ran 1 test across 1 file. [1482.00ms]
(lines omitted)
Run 1 exit 0
(lines omitted)
Run 2 start
(lines omitted)
 1 pass
 0 fail
 26 expect() calls
Ran 1 test across 1 file. [1342.00ms]
(lines omitted)
Run 2 exit 0
(lines omitted)
Run 3 start
(lines omitted)
 1 pass
 0 fail
 26 expect() calls
Ran 1 test across 1 file. [1342.00ms]
(lines omitted)
Run 3 exit 0
(lines omitted)
Run 4 start
(lines omitted)
 1 pass
 0 fail
 26 expect() calls
Ran 1 test across 1 file. [1367.00ms]
(lines omitted)
Run 4 exit 0
(lines omitted)
Run 5 start
(lines omitted)
 1 pass
 0 fail
 26 expect() calls
Ran 1 test across 1 file. [1341.00ms]
(lines omitted)
Run 5 exit 0
(lines omitted)
Run 6 start
(lines omitted)
 1 pass
 0 fail
 26 expect() calls
Ran 1 test across 1 file. [1344.00ms]
(lines omitted)
Run 6 exit 0
(lines omitted)
Run 7 start
(lines omitted)
 1 pass
 0 fail
 26 expect() calls
Ran 1 test across 1 file. [1315.00ms]
(lines omitted)
Run 7 exit 0
(lines omitted)
Run 8 start
(lines omitted)
 1 pass
 0 fail
 26 expect() calls
Ran 1 test across 1 file. [1334.00ms]
(lines omitted)
Run 8 exit 0
(lines omitted)
Run 9 start
(lines omitted)
 1 pass
 0 fail
 26 expect() calls
Ran 1 test across 1 file. [1328.00ms]
(lines omitted)
Run 9 exit 0
(lines omitted)
Run 10 start
(lines omitted)
 1 pass
 0 fail
 26 expect() calls
Ran 1 test across 1 file. [1328.00ms]
(lines omitted)
Run 10 exit 0
(lines omitted)
Run 11 start
(lines omitted)
 1 pass
 0 fail
 26 expect() calls
Ran 1 test across 1 file. [1329.00ms]
(lines omitted)
Run 11 exit 0
(lines omitted)
Run 12 start
(lines omitted)
 1 pass
 0 fail
 26 expect() calls
Ran 1 test across 1 file. [1359.00ms]
(lines omitted)
Run 12 exit 0
(lines omitted)
Run 13 start
(lines omitted)
 1 pass
 0 fail
 26 expect() calls
Ran 1 test across 1 file. [1331.00ms]
(lines omitted)
Run 13 exit 0
(lines omitted)
Run 14 start
(lines omitted)
 1 pass
 0 fail
 26 expect() calls
Ran 1 test across 1 file. [1349.00ms]
(lines omitted)
Run 14 exit 0
(lines omitted)
Run 15 start
(lines omitted)
 1 pass
 0 fail
 26 expect() calls
Ran 1 test across 1 file. [1357.00ms]
(lines omitted)
Run 15 exit 0
(lines omitted)
Run 16 start
(lines omitted)
 1 pass
 0 fail
 26 expect() calls
Ran 1 test across 1 file. [1412.00ms]
(lines omitted)
Run 16 exit 0
(lines omitted)
Run 17 start
(lines omitted)
 1 pass
 0 fail
 26 expect() calls
Ran 1 test across 1 file. [1343.00ms]
(lines omitted)
Run 17 exit 0
(lines omitted)
Run 18 start
(lines omitted)
 1 pass
 0 fail
 26 expect() calls
Ran 1 test across 1 file. [1347.00ms]
(lines omitted)
Run 18 exit 0
(lines omitted)
Run 19 start
(lines omitted)
 1 pass
 0 fail
 26 expect() calls
Ran 1 test across 1 file. [1303.00ms]
(lines omitted)
Run 19 exit 0
(lines omitted)
Run 20 start
(lines omitted)
 1 pass
 0 fail
 26 expect() calls
Ran 1 test across 1 file. [1342.00ms]
(lines omitted)
Run 20 exit 0
(lines omitted)
Run 21 start
(lines omitted)
 1 pass
 0 fail
 26 expect() calls
Ran 1 test across 1 file. [1336.00ms]
(lines omitted)
Run 21 exit 0
(lines omitted)
Run 22 start
(lines omitted)
 1 pass
 0 fail
 26 expect() calls
Ran 1 test across 1 file. [1323.00ms]
(lines omitted)
Run 22 exit 0
(lines omitted)
Run 23 start
(lines omitted)
 1 pass
 0 fail
 26 expect() calls
Ran 1 test across 1 file. [1324.00ms]
(lines omitted)
Run 23 exit 0
(lines omitted)
Run 24 start
(lines omitted)
 1 pass
 0 fail
 26 expect() calls
Ran 1 test across 1 file. [1327.00ms]
(lines omitted)
Run 24 exit 0
(lines omitted)
Run 25 start
(lines omitted)
 1 pass
 0 fail
 26 expect() calls
Ran 1 test across 1 file. [1353.00ms]
(lines omitted)
Run 25 exit 0
(lines omitted)
Run 26 start
(lines omitted)
 1 pass
 0 fail
 26 expect() calls
Ran 1 test across 1 file. [1339.00ms]
(lines omitted)
Run 26 exit 0
(lines omitted)
Run 27 start
(lines omitted)
 1 pass
 0 fail
 26 expect() calls
Ran 1 test across 1 file. [1350.00ms]
(lines omitted)
Run 27 exit 0
(lines omitted)
Run 28 start
(lines omitted)
 1 pass
 0 fail
 26 expect() calls
Ran 1 test across 1 file. [1327.00ms]
(lines omitted)
Run 28 exit 0
(lines omitted)
Run 29 start
(lines omitted)
 1 pass
 0 fail
 26 expect() calls
Ran 1 test across 1 file. [1355.00ms]
(lines omitted)
Run 29 exit 0
(lines omitted)
Run 30 start
(lines omitted)
 1 pass
 0 fail
 26 expect() calls
Ran 1 test across 1 file. [1336.00ms]
(lines omitted)
Run 30 exit 0
(lines omitted)
Run 31 start
(lines omitted)
 1 pass
 0 fail
 26 expect() calls
Ran 1 test across 1 file. [1316.00ms]
(lines omitted)
Run 31 exit 0
(lines omitted)
Run 32 start
(lines omitted)
 1 pass
 0 fail
 26 expect() calls
Ran 1 test across 1 file. [1326.00ms]
(lines omitted)
Run 32 exit 0
(lines omitted)
Run 33 start
(lines omitted)
 1 pass
 0 fail
 26 expect() calls
Ran 1 test across 1 file. [1325.00ms]
(lines omitted)
Run 33 exit 0
(lines omitted)
Run 34 start
(lines omitted)
 1 pass
 0 fail
 26 expect() calls
Ran 1 test across 1 file. [1385.00ms]
(lines omitted)
Run 34 exit 0
(lines omitted)
Run 35 start
(lines omitted)
 1 pass
 0 fail
 26 expect() calls
Ran 1 test across 1 file. [1325.00ms]
(lines omitted)
Run 35 exit 0
(lines omitted)
Run 36 start
(lines omitted)
 1 pass
 0 fail
 26 expect() calls
Ran 1 test across 1 file. [1360.00ms]
(lines omitted)
Run 36 exit 0
(lines omitted)
Run 37 start
(lines omitted)
 1 pass
 0 fail
 26 expect() calls
Ran 1 test across 1 file. [1352.00ms]
(lines omitted)
Run 37 exit 0
(lines omitted)
Run 38 start
(lines omitted)
 1 pass
 0 fail
 26 expect() calls
Ran 1 test across 1 file. [1307.00ms]
(lines omitted)
Run 38 exit 0
(lines omitted)
Run 39 start
(lines omitted)
 1 pass
 0 fail
 26 expect() calls
Ran 1 test across 1 file. [1311.00ms]
(lines omitted)
Run 39 exit 0
(lines omitted)
Run 40 start
(lines omitted)
 1 pass
 0 fail
 26 expect() calls
Ran 1 test across 1 file. [1389.00ms]
(lines omitted)
Run 40 exit 0
(lines omitted)
Run 41 start
(lines omitted)
 1 pass
 0 fail
 26 expect() calls
Ran 1 test across 1 file. [1341.00ms]
(lines omitted)
Run 41 exit 0
(lines omitted)
Run 42 start
(lines omitted)
 1 pass
 0 fail
 26 expect() calls
Ran 1 test across 1 file. [1342.00ms]
(lines omitted)
Run 42 exit 0
(lines omitted)
Run 43 start
(lines omitted)
 1 pass
 0 fail
 26 expect() calls
Ran 1 test across 1 file. [1329.00ms]
(lines omitted)
Run 43 exit 0
(lines omitted)
Run 44 start
(lines omitted)
 1 pass
 0 fail
 26 expect() calls
Ran 1 test across 1 file. [1351.00ms]
(lines omitted)
Run 44 exit 0
(lines omitted)
Run 45 start
(lines omitted)
 1 pass
 0 fail
 26 expect() calls
Ran 1 test across 1 file. [1324.00ms]
(lines omitted)
Run 45 exit 0
(lines omitted)
Run 46 start
(lines omitted)
 1 pass
 0 fail
 26 expect() calls
Ran 1 test across 1 file. [1331.00ms]
(lines omitted)
Run 46 exit 0
(lines omitted)
Run 47 start
(lines omitted)
 1 pass
 0 fail
 26 expect() calls
Ran 1 test across 1 file. [1337.00ms]
(lines omitted)
Run 47 exit 0
(lines omitted)
Run 48 start
(lines omitted)
 1 pass
 0 fail
 26 expect() calls
Ran 1 test across 1 file. [1273.00ms]
(lines omitted)
Run 48 exit 0
(lines omitted)
Run 49 start
(lines omitted)
 1 pass
 0 fail
 26 expect() calls
Ran 1 test across 1 file. [1277.00ms]
(lines omitted)
Run 49 exit 0
(lines omitted)
Run 50 start
(lines omitted)
 1 pass
 0 fail
 26 expect() calls
Ran 1 test across 1 file. [1314.00ms]
(lines omitted)
Run 50 exit 0
(lines omitted)
```

```text
771-sixth-pair-a-suite.log · SHA-256 0a24ae60cb1afde58772ef49698ce5476778c07a95ebd48624b7b6c2b5c42e77 — bun test — 20:44  up 7 days, 12:12, 1 user, load averages: 1.97 2.95 3.79 — Sun Nov 29 01:44:56 UTC 2026 to Sun Nov 29 01:49:37 UTC 2026 — exit status 0. Wait 770-sixth-pair-a-wait.log.
(lines omitted)
 2159 pass
 0 fail
 28750 expect() calls
Ran 2159 tests across 178 files. [280.81s]
(lines omitted)
```

```text
774-sixth-pair-b-suite.log · SHA-256 5ca6092bdfb250e547f6ffb5f14a0502f6ec788aa3aff0aee2f261dfcacd40bb — bun test — 20:52  up 7 days, 12:20, 1 user, load averages: 1.53 2.16 3.02 — Sun Nov 29 01:52:41 UTC 2026 to Sun Nov 29 01:57:23 UTC 2026 — exit status 0. Wait 773-sixth-pair-b-wait.log.
(lines omitted)
 2159 pass
 0 fail
 28721 expect() calls
Ran 2159 tests across 178 files. [281.08s]
(lines omitted)
```

Sixth resume item 2b requires repeating an R7 break only when the correction changes a file the break changed. The production-import break 451 changed in-process-client.ts. The discarded-fixture and exposed-bytes breaks 458 and 465 changed pty-host-supervisor.ts. The correction changed only the R7 observation helper. Their path intersection is empty, as verified in 763-sixth-break-scope.log · SHA-256 fd0c826ee5ba0addd362acd581ceb3bd169aaa720a1b0eb9a401a77d1061b0c4. No R7 break required repetition. The temporary diagnostic was restored separately.

### Full run

```text
784-sixth-full-test.log · SHA-256 36225806ee2338a528fcfe3388c6f5a61f521354cad2717c71647b8fea33bb44 — bun test — 21:03  up 7 days, 12:31, 1 user, load averages: 1.73 2.00 2.42 — Sun Nov 29 02:03:46 UTC 2026 to Sun Nov 29 02:08:37 UTC 2026 — exit status 0. Wait 783-sixth-full-wait.log.
(lines omitted)
 2159 pass
 0 fail
 28751 expect() calls
Ran 2159 tests across 178 files. [290.50s]
(lines omitted)
```

```text
787-sixth-full-comparison.log · SHA-256 af2552ee6480f9cbfb37ebaafe0c5c1a3c507f11fcf7e2481e6dd4b051d85392 — python3 /private/tmp/m3-build.U6WP3RU0/compare.py compare logs/784-sixth-full-test.log — 21:08  1 user, load averages: 2.63 2.21 2.36 — Sun Nov 29 02:08:44 UTC 2026 to Sun Nov 29 02:08:44 UTC 2026 — exit status 0.
(lines omitted)
Baseline tests 2139 files 168
Baseline occurrences missing or changed 0
Head tests 2159 files 178
Tests: 2139 + 20 = 2159
Files: 168 + 10 = 178
Every baseline file and full test name passed; zero skips and zero todos.
(lines omitted)
```

The frozen install preserved bun.lock with SHA-256 a4456b4e2133404912b477ccf0196e4cfa41aed132f117d5ef85d4a25ce99830. The compiler produced no diagnostics. The scope checks again covered whitespace, permitted paths, protected diffs, importer lists, the CLI and both test-seam modules. The branch and untracked-file checks were clean.

### Numbered receipts

715-sixth-prompt-hashes.log · SHA-256 1b050e5525533cf6fc3652d39951f5d01abf189e0c43b1a3c1b446c2b2d5f195 — (cd prompt && shasum -a 256 -c SHA256.txt) — 19:41  1 user, load averages: 2.66 2.27 2.02 — Sun Nov 29 00:41:15 UTC 2026 to Sun Nov 29 00:41:15 UTC 2026 — exit status 0.
716-sixth-prompt-list.log · SHA-256 f56d1d0ed3958eb69dfeb4b3197008222a4caffc46c01c20b11df351ca018f0c — ls -A prompt — 19:41  1 user, load averages: 5.78 2.99 2.29 — Sun Nov 29 00:41:49 UTC 2026 to Sun Nov 29 00:41:49 UTC 2026 — exit status 0.
717-sixth-prompt-set.log · SHA-256 e36593bc22d6594e97311e7ed249b238e7e0b00a0ecfae2809cbb5680c04507d — python3 - — 19:41  1 user, load averages: 5.78 2.99 2.29 — Sun Nov 29 00:41:49 UTC 2026 to Sun Nov 29 00:41:49 UTC 2026 — exit status 0.
718-sixth-version.log · SHA-256 aebd884150a59b54654089bb40c8fe687617d583ce85145b4633e1fdc5b83867 — version_check — 19:41  1 user, load averages: 5.78 2.99 2.29 — Sun Nov 29 00:41:49 UTC 2026 to Sun Nov 29 00:41:49 UTC 2026 — exit status 0.
719-sixth-head.log · SHA-256 b48c9984e7c32f44c458011199004203aed92ac31fc15e4faefdb4c90636ffa1 — head_check — 19:41  1 user, load averages: 5.78 2.99 2.29 — Sun Nov 29 00:41:49 UTC 2026 to Sun Nov 29 00:41:49 UTC 2026 — exit status 0.
720-sixth-branch.log · SHA-256 0ee01913fbffdbef4d38f649f372c99ca8b180b190370e0f102f792f5950f793 — branch_check — 19:41  1 user, load averages: 5.78 2.99 2.29 — Sun Nov 29 00:41:49 UTC 2026 to Sun Nov 29 00:41:49 UTC 2026 — exit status 0.
721-sixth-tree.log · SHA-256 b1ce27b50254687f065d50ee58ccd3be06a149f6af0f6735986b738bcd23ca8b — tree_check — 19:41  1 user, load averages: 5.78 2.99 2.29 — Sun Nov 29 00:41:49 UTC 2026 to Sun Nov 29 00:41:49 UTC 2026 — exit status 0.
722-sixth-stash.log · SHA-256 7b75c749594469aab19f5c1954ee73e1dd4536ab33db56484f26771d141d301a — stash_check — 19:41  1 user, load averages: 5.78 2.99 2.29 — Sun Nov 29 00:41:49 UTC 2026 to Sun Nov 29 00:41:49 UTC 2026 — exit status 0.
723-sixth-pr-files.log · SHA-256 9219ea04470abeed8e21b05e057b8a6e41c731796b6c2875c625cc0de1d77f2e — python3 - — 19:41  1 user, load averages: 5.78 2.99 2.29 — Sun Nov 29 00:41:49 UTC 2026 to Sun Nov 29 00:41:50 UTC 2026 — exit status 0.
724-sixth-log-set.log · SHA-256 a5cfd6cb8837d0c1c96bae2698ed057b6922a07fa68da272c66f6e25bb9dcb73 — python3 - — 19:41  1 user, load averages: 5.78 2.99 2.29 — Sun Nov 29 00:41:50 UTC 2026 to Sun Nov 29 00:41:50 UTC 2026 — exit status 0.
725-sixth-evidence.log · SHA-256 6798e2473bac79a1f8508ead1b1ba6214403e5cddbe702e26254898eafdbffa1 — evidence_check — 19:41  1 user, load averages: 5.78 2.99 2.29 — Sun Nov 29 00:41:50 UTC 2026 to Sun Nov 29 00:41:50 UTC 2026 — exit status 0.
726-sixth-before-runtime.log · SHA-256 d0d9d15099841a73cfcea941dee50f185323cbd9561212d2732c8dfffb0d112d — Pinned Bun runtime check — 19:42  up 7 days, 11:09, 1 user, load averages: 6.90 3.59 2.54 — Sun Nov 29 00:42:23 UTC 2026 to Sun Nov 29 00:42:24 UTC 2026 — exit status 0.
727-sixth-before-wait.log · SHA-256 8adac3e82b05ca5a17c224f5a8677377c5b734c3de88b224970218606e8c5daf — zsh /private/tmp/m3-build.U6WP3RU0/quiet.zsh — 19:42  up 7 days, 11:10, 1 user, load averages: 6.90 3.59 2.54 — Sun Nov 29 00:42:25 UTC 2026 to Sun Nov 29 00:45:25 UTC 2026 — exit status 0.
728-sixth-before-batch.log · SHA-256 23e4265e287fe87de30b2908f850fc063d12e9749b0cb9a0edf85027dd72058d — 20 sequential runs of bun test test/phase3b/malformed-host.test.ts — 19:45  up 7 days, 11:13, 1 user, load averages: 1.89 2.77 2.39 — Sun Nov 29 00:45:25 UTC 2026 to Sun Nov 29 00:45:59 UTC 2026 — exit status 0. Wait 727-sixth-before-wait.log.
729-sixth-before-suite-runtime.log · SHA-256 98b8ca260e163399adb473dcdbfbcfe7dc964d264596405f2ad36bd29fb1c26c — Pinned Bun runtime check — 20:03  up 7 days, 11:31, 1 user, load averages: 2.91 2.03 2.09 — Sun Nov 29 01:03:35 UTC 2026 to Sun Nov 29 01:03:36 UTC 2026 — exit status 0.
730-sixth-before-suite-wait.log · SHA-256 844a9b678052c6465d53d9ebefcf5b117d68516bb9d03461ef722e93ac92b0ca — zsh /private/tmp/m3-build.U6WP3RU0/quiet.zsh — 20:03  up 7 days, 11:31, 1 user, load averages: 3.16 2.10 2.11 — Sun Nov 29 01:03:37 UTC 2026 to Sun Nov 29 01:05:37 UTC 2026 — exit status 0.
731-sixth-before-suite.log · SHA-256 87eeff79633100420d29481df6ad588c56559dbb2b6f6ef0541a10d673c73d22 — bun test — 20:05  up 7 days, 11:33, 1 user, load averages: 1.96 2.09 2.11 — Sun Nov 29 01:05:37 UTC 2026 to Sun Nov 29 01:10:21 UTC 2026 — exit status 0. Wait 730-sixth-before-suite-wait.log.
732-sixth-before-suite-runtime.log · SHA-256 7bf81babbe3c6dfd096872d4b5c618af51396fc13097aceafc2cff4810813b9c — Pinned Bun runtime check — 20:10  up 7 days, 11:38, 1 user, load averages: 2.29 2.45 2.29 — Sun Nov 29 01:10:38 UTC 2026 to Sun Nov 29 01:10:38 UTC 2026 — exit status 0.
733-sixth-before-suite-wait.log · SHA-256 b95acbd9e92f4dd071611b4b633f774f8895db7f328b7f88a4575cfbac9a02b1 — zsh /private/tmp/m3-build.U6WP3RU0/quiet.zsh — 20:10  up 7 days, 11:38, 1 user, load averages: 2.29 2.45 2.29 — Sun Nov 29 01:10:40 UTC 2026 to Sun Nov 29 01:11:10 UTC 2026 — exit status 0.
734-sixth-before-suite.log · SHA-256 3eb2916e614995417015b1c7fa0db0feb0bdf394166c05f666d4a74ae30b85e1 — bun test — 20:11  up 7 days, 11:38, 1 user, load averages: 1.70 2.29 2.24 — Sun Nov 29 01:11:11 UTC 2026 to Sun Nov 29 01:15:53 UTC 2026 — exit status 0. Wait 733-sixth-before-suite-wait.log.
735-sixth-observation-sources.log · SHA-256 f59511c7064f2c2e40de51492065e9fd0750aa5defec04379bef08e7334eeff4 — read_r7 — 20:11  1 user, load averages: 2.39 2.41 2.28 — Sun Nov 29 01:11:43 UTC 2026 to Sun Nov 29 01:11:43 UTC 2026 — exit status 0.
736-sixth-decoder-lifecycle.log · SHA-256 13e9a9342740deab3e58d2fd22b11e9d83b5086659688d0d22034041b345e4f5 — remaining_sources — 20:11  1 user, load averages: 2.25 2.38 2.27 — Sun Nov 29 01:11:49 UTC 2026 to Sun Nov 29 01:11:49 UTC 2026 — exit status 0.
737-sixth-fact-and-test-contract.log · SHA-256 1c2550aa8eb635d611032318ab3618d29272e8d6a10beb6674e47bfe197a70d6 — r7_facts — 20:12  1 user, load averages: 2.16 2.35 2.27 — Sun Nov 29 01:12:13 UTC 2026 to Sun Nov 29 01:12:13 UTC 2026 — exit status 0.
738-sixth-settlement-contract.log · SHA-256 ec73fe1329cf8092a3164a56c02fea55344841b3c74ffc5c642474fed82c42b4 — more — 20:13  1 user, load averages: 2.04 2.27 2.24 — Sun Nov 29 01:13:28 UTC 2026 to Sun Nov 29 01:13:28 UTC 2026 — exit status 0.
739-sixth-monitor-order.log · SHA-256 0116681b490d1f387dcf1cd2a446261051333849bf420f1e036bc06454e19568 — check_scheduling — 20:15  1 user, load averages: 4.34 2.93 2.49 — Sun Nov 29 01:15:42 UTC 2026 to Sun Nov 29 01:15:42 UTC 2026 — exit status 0.
740-sixth-before-summary.log · SHA-256 7196d21e1769db4548d138f6db3614e38801a06f4cc47abce82829efc4f6fdc4 — python3 /private/tmp/m3-build.U6WP3RU0/round5-batch.py logs/728-sixth-before-batch.log — 20:16  1 user, load averages: 3.19 2.80 2.46 — Sun Nov 29 01:16:19 UTC 2026 to Sun Nov 29 01:16:19 UTC 2026 — exit status 0.
741-sixth-diagnostic-setup.log · SHA-256 5156fb0e35f9fc472300e32f3dfa6b79fc9a894017c295bb79f6bbdcd5a80692 — python3 - — 20:16  1 user, load averages: 3.19 2.80 2.46 — Sun Nov 29 01:16:19 UTC 2026 to Sun Nov 29 01:16:19 UTC 2026 — exit status 0.
742-sixth-diagnostic-diff.log · SHA-256 f3ce5c9f0abca3281b6912f418d680f396d287a1ccc7628d0744dc7a822a7ffb — git -C tui diff -- packages/broker/src/pty-host-supervisor.ts test/phase3b/malformed-observation.ts — 20:16  1 user, load averages: 3.19 2.80 2.46 — Sun Nov 29 01:16:19 UTC 2026 to Sun Nov 29 01:16:19 UTC 2026 — exit status 0.
743-sixth-diagnostic-runtime.log · SHA-256 3afdf55284674013ab770cd705fd0afd2f6a05be51d67fe53449929b2c791683 — Pinned Bun runtime check — 20:18  up 7 days, 11:46, 1 user, load averages: 3.76 3.12 2.64 — Sun Nov 29 01:18:40 UTC 2026 to Sun Nov 29 01:18:41 UTC 2026 — exit status 0.
744-sixth-diagnostic-wait.log · SHA-256 9f405760b6ce015941c7011eca8a22198298e4b815dceedf0ae504db959c4800 — zsh /private/tmp/m3-build.U6WP3RU0/quiet.zsh — 20:18  up 7 days, 11:46, 1 user, load averages: 3.76 3.12 2.64 — Sun Nov 29 01:18:42 UTC 2026 to Sun Nov 29 01:26:12 UTC 2026 — exit status 0.
745-sixth-diagnostic-test.log · SHA-256 18b8bac4c675852a951378f3c42f2fab40cd2acc3b7212fc1c013374ade78c1c — bun test test/phase3b/malformed-host.test.ts — 20:26  up 7 days, 11:53, 1 user, load averages: 1.96 2.78 2.70 — Sun Nov 29 01:26:12 UTC 2026 to Sun Nov 29 01:26:15 UTC 2026 — exit status 1. Wait 744-sixth-diagnostic-wait.log.
746-sixth-diagnostic-progress.log · SHA-256 26893d7d74aa4f4cc794f6a020fd01a87cf7cf2f1c3ff9ca88d9d891853a8043 — diag_progress — 20:22  1 user, load averages: 3.39 3.30 2.82 — Sun Nov 29 01:22:55 UTC 2026 to Sun Nov 29 01:22:55 UTC 2026 — exit status 0.
747-sixth-prepare-run-records.log · SHA-256 14e9aad172b8e957fb5b8bf556fae4ff3810bf0ccbee2cb8dbfd0874908bf314 — new_file /private/tmp/m3-build.U6WP3RU0/m6-records.py — 20:23  1 user, load averages: 2.28 3.01 2.73 — Sun Nov 29 01:23:37 UTC 2026 to Sun Nov 29 01:23:37 UTC 2026 — exit status 0.
748-sixth-diagnostic-restore.log · SHA-256 de66d4c011563b705cfc2e104408cc458e4fce46c7f5b2b98a1d00d6357b8793 — zsh /private/tmp/m3-build.U6WP3RU0/restore.zsh packages/broker/src/pty-host-supervisor.ts test/phase3b/malformed-observation.ts — 20:26  1 user, load averages: 2.09 2.78 2.70 — Sun Nov 29 01:26:24 UTC 2026 to Sun Nov 29 01:26:24 UTC 2026 — exit status 0.
749-sixth-restore-verified.log · SHA-256 92e89769eb97b141353a71ef09912ab7ac075f90dd1bcdfb1f6c8bea20d5295a — check_restore — 20:26  1 user, load averages: 2.09 2.78 2.70 — Sun Nov 29 01:26:24 UTC 2026 to Sun Nov 29 01:26:24 UTC 2026 — exit status 1.
750-sixth-observer-restored.log · SHA-256 e056a8c2dd6d379c6a35754a9676ba326038b61ff5277ca02a4c333c36c1e0ed — zsh /private/tmp/m3-build.U6WP3RU0/restore.zsh test/phase3b/malformed-observation.ts — 20:26  1 user, load averages: 2.16 2.78 2.70 — Sun Nov 29 01:26:29 UTC 2026 to Sun Nov 29 01:26:29 UTC 2026 — exit status 0.
751-sixth-diagnostic-clean.log · SHA-256 104de2052a2eb1294eb067a0a10ff43c5a67dd7f8e6ac3238929338333e42016 — verify — 20:26  1 user, load averages: 2.16 2.78 2.70 — Sun Nov 29 01:26:29 UTC 2026 to Sun Nov 29 01:26:29 UTC 2026 — exit status 0.
752-sixth-fix-observation.log · SHA-256 5b71751466b5a2ac814b79a83e6309071451fe9534aed4c9b7f2d66b2b022822 — python3 - — 20:27  1 user, load averages: 1.69 2.48 2.59 — Sun Nov 29 01:27:46 UTC 2026 to Sun Nov 29 01:27:46 UTC 2026 — exit status 0.
753-sixth-fix-diff.log · SHA-256 464ed41d63c5af5570ba99bb854eaf6af3ff2c3e6a2154f0a1e6a5490dbba87b — git -C tui diff -- test/phase3b/malformed-observation.ts — 20:27  1 user, load averages: 1.69 2.48 2.59 — Sun Nov 29 01:27:46 UTC 2026 to Sun Nov 29 01:27:46 UTC 2026 — exit status 0.
754-sixth-fix-message.log · SHA-256 3706b267f5805ddbc09a78b00a26cd04d3ba4cbdc1cfb61303d9c0868d93123b — write_new /private/tmp/m3-build.U6WP3RU0/message-sixth-fix — 20:27  1 user, load averages: 1.69 2.48 2.59 — Sun Nov 29 01:27:46 UTC 2026 to Sun Nov 29 01:27:46 UTC 2026 — exit status 0.
755-sixth-fix-message-check.log · SHA-256 0e97de724360545f6b2f1c8245f628e9cc78509ecb720d9d54cd5fb85699a5a3 — zsh /private/tmp/m3-build.U6WP3RU0/check-message.zsh /private/tmp/m3-build.U6WP3RU0/message-sixth-fix — 20:27  1 user, load averages: 1.69 2.48 2.59 — Sun Nov 29 01:27:46 UTC 2026 to Sun Nov 29 01:27:46 UTC 2026 — exit status 0.
756-sixth-fix-scope.log · SHA-256 3e1df85b4401f598013b06ba3ae511d915a23097d4732745f71ac2db05c25af7 — check_fix — 20:27  1 user, load averages: 1.69 2.48 2.59 — Sun Nov 29 01:27:46 UTC 2026 to Sun Nov 29 01:27:46 UTC 2026 — exit status 0.
757-sixth-stage-fix.log · SHA-256 ee68f797e005c37bd4ec1fca54a519203331b235d9ec3127ba2ebf9853645f54 — git -C tui add -- test/phase3b/malformed-observation.ts — 20:27  1 user, load averages: 1.69 2.48 2.59 — Sun Nov 29 01:27:46 UTC 2026 to Sun Nov 29 01:27:46 UTC 2026 — exit status 0.
758-sixth-commit-fix.log · SHA-256 e79119fb5c3f315bfae9481be3ff3dae3b2bef638edfa9d513d7fc8332cc9add — git -C tui commit -F /private/tmp/m3-build.U6WP3RU0/message-sixth-fix — 20:27  1 user, load averages: 1.69 2.48 2.59 — Sun Nov 29 01:27:46 UTC 2026 to Sun Nov 29 01:27:46 UTC 2026 — exit status 0.
759-sixth-fix-head.log · SHA-256 001c0c09bc55aff6d36048826e6ee9c38075212203a51f308702ac71cfd6a662 — head_fix — 20:27  1 user, load averages: 1.69 2.48 2.59 — Sun Nov 29 01:27:46 UTC 2026 to Sun Nov 29 01:27:46 UTC 2026 — exit status 0.
760-sixth-after-runtime.log · SHA-256 f646556be79f87864611e4de66eeac318e3e71396553779954f53e6b6dfbb53e — Pinned Bun runtime check — 20:30  up 7 days, 11:58, 1 user, load averages: 2.18 2.29 2.48 — Sun Nov 29 01:30:36 UTC 2026 to Sun Nov 29 01:30:37 UTC 2026 — exit status 0.
761-sixth-after-wait.log · SHA-256 49b2f4d1a5afbe7c4b0b260832d4013d44e83bed255b319f899fcddcbbd2587e — zsh /private/tmp/m3-build.U6WP3RU0/quiet.zsh — 20:30  up 7 days, 11:58, 1 user, load averages: 2.18 2.29 2.48 — Sun Nov 29 01:30:38 UTC 2026 to Sun Nov 29 01:41:39 UTC 2026 — exit status 0.
762-sixth-after-batch.log · SHA-256 8959980033eb621438ccf6f519af5aa7c2737892cdb49eddb9290cde8a802df5 — 50 sequential runs of bun test test/phase3b/malformed-host.test.ts — 20:41  up 7 days, 12:09, 1 user, load averages: 1.95 3.66 4.20 — Sun Nov 29 01:41:39 UTC 2026 to Sun Nov 29 01:43:00 UTC 2026 — exit status 0. Wait 761-sixth-after-wait.log.
763-sixth-break-scope.log · SHA-256 fd0c826ee5ba0addd362acd581ceb3bd169aaa720a1b0eb9a401a77d1061b0c4 — python3 - — 20:30  1 user, load averages: 17.09 5.41 3.58 — Sun Nov 29 01:30:51 UTC 2026 to Sun Nov 29 01:30:51 UTC 2026 — exit status 0.
764-sixth-full-check-setup.log · SHA-256 45534b7cde17454b16c54fc12df93a0e7b19e5d501027f19d5a45ba5deb72c77 — python3 - — 20:30  1 user, load averages: 17.09 5.41 3.58 — Sun Nov 29 01:30:51 UTC 2026 to Sun Nov 29 01:30:51 UTC 2026 — exit status 0.
765-sixth-prepare-delivery.log · SHA-256 bc78891a02641b9260692091107a95c8e78fc92a05ff1d82ba5d826fc0ebfa2f — append_source — 20:32  1 user, load averages: 19.56 9.96 5.53 — Sun Nov 29 01:32:02 UTC 2026 to Sun Nov 29 01:32:02 UTC 2026 — exit status 0.
766-sixth-log-message.log · SHA-256 5caffb29f49c51639addf931232a8c60cd7d8882c7a4c5aedbd6a44bba56a14d — new_file /private/tmp/m3-build.U6WP3RU0/message-sixth-log — 20:33  1 user, load averages: 8.06 8.56 5.41 — Sun Nov 29 01:33:30 UTC 2026 to Sun Nov 29 01:33:30 UTC 2026 — exit status 0.
767-sixth-prepare-final-check.log · SHA-256 54ee68bd3f802a217b6d85302151c422f98990a116341a84a6ece8de393e45da — new_file /private/tmp/m3-build.U6WP3RU0/m6-final-check.py — 20:33  1 user, load averages: 8.06 8.56 5.41 — Sun Nov 29 01:33:30 UTC 2026 to Sun Nov 29 01:33:30 UTC 2026 — exit status 0.
768-sixth-corrected-progress.log · SHA-256 dbb8043774eddbc75438424ab7dc9d6770411ef6a9a1ee9a7f36012e2b9995ad — summary_progress — 20:38  1 user, load averages: 2.06 4.89 4.67 — Sun Nov 29 01:38:34 UTC 2026 to Sun Nov 29 01:38:34 UTC 2026 — exit status 0.
769-sixth-pair-a-runtime.log · SHA-256 7d7345ab054fa3ae77a00c776bee8dab736de6221d642f15ee703eeddf20ac2e — Pinned Bun runtime check — 20:44  up 7 days, 12:12, 1 user, load averages: 2.27 3.11 3.87 — Sun Nov 29 01:44:25 UTC 2026 to Sun Nov 29 01:44:25 UTC 2026 — exit status 0.
770-sixth-pair-a-wait.log · SHA-256 cc78e847a9d16b7284e7b718fe2e92c433916b7946ab708188fd2cec5bdee3ef — zsh /private/tmp/m3-build.U6WP3RU0/quiet.zsh — 20:44  up 7 days, 12:12, 1 user, load averages: 2.27 3.11 3.87 — Sun Nov 29 01:44:26 UTC 2026 to Sun Nov 29 01:44:56 UTC 2026 — exit status 0.
771-sixth-pair-a-suite.log · SHA-256 0a24ae60cb1afde58772ef49698ce5476778c07a95ebd48624b7b6c2b5c42e77 — bun test — 20:44  up 7 days, 12:12, 1 user, load averages: 1.97 2.95 3.79 — Sun Nov 29 01:44:56 UTC 2026 to Sun Nov 29 01:49:37 UTC 2026 — exit status 0. Wait 770-sixth-pair-a-wait.log.
772-sixth-pair-b-runtime.log · SHA-256 db061c56d6162c7f0e3d2725080c306d7a8aed0308bb0bc2242e44d80594fc5a — Pinned Bun runtime check — 20:49  up 7 days, 12:17, 1 user, load averages: 2.16 2.37 3.27 — Sun Nov 29 01:49:40 UTC 2026 to Sun Nov 29 01:49:40 UTC 2026 — exit status 0.
773-sixth-pair-b-wait.log · SHA-256 0c662291870f93a2657bd60a0cde5bb65016a04836bc7e1b255e2fce5d48f2bf — zsh /private/tmp/m3-build.U6WP3RU0/quiet.zsh — 20:49  up 7 days, 12:17, 1 user, load averages: 2.07 2.35 3.25 — Sun Nov 29 01:49:41 UTC 2026 to Sun Nov 29 01:52:41 UTC 2026 — exit status 0.
774-sixth-pair-b-suite.log · SHA-256 5ca6092bdfb250e547f6ffb5f14a0502f6ec788aa3aff0aee2f261dfcacd40bb — bun test — 20:52  up 7 days, 12:20, 1 user, load averages: 1.53 2.16 3.02 — Sun Nov 29 01:52:41 UTC 2026 to Sun Nov 29 01:57:23 UTC 2026 — exit status 0. Wait 773-sixth-pair-b-wait.log.
775-sixth-fifty-verification.log · SHA-256 5b5ab20ac1a69f134e8b06164bd4d3ba363cb5fd183c35363c413d1888fd0aa0 — python3 - — 20:50  1 user, load averages: 2.13 2.33 3.18 — Sun Nov 29 01:50:43 UTC 2026 to Sun Nov 29 01:50:43 UTC 2026 — exit status 0.
776-sixth-second-progress.log · SHA-256 74e77bf5eae7f638f877c5758819c975e927e84b7162a7db4791a9e6e1b869d0 — stage — 20:55  1 user, load averages: 1.28 1.75 2.67 — Sun Nov 29 01:55:49 UTC 2026 to Sun Nov 29 01:55:49 UTC 2026 — exit status 0.
777-sixth-full-start.log · SHA-256 b88a9f3ac50a2d485a761e680e645bce41a44a302426eb87d577e58107b1f5b1 — full_start — 20:57  1 user, load averages: 2.64 2.08 2.69 — Sun Nov 29 01:57:32 UTC 2026 to Sun Nov 29 01:57:32 UTC 2026 — exit status 0.
778-sixth-full-runtime.log · SHA-256 5c06dab2c86897d3813ee95b451df6addd1307b12b2ad57aa26961099a8e6991 — Pinned Bun runtime check — 20:58  up 7 days, 12:26, 1 user, load averages: 1.49 1.84 2.54 — Sun Nov 29 01:58:52 UTC 2026 to Sun Nov 29 01:58:52 UTC 2026 — exit status 0.
779-sixth-full-install.log · SHA-256 6c364111074973a38eca4da90c571300cfd6fb0714a93e814da40ff546cb507d — bun install --frozen-lockfile — 20:58  up 7 days, 12:26, 1 user, load averages: 1.49 1.84 2.54 — Sun Nov 29 01:58:54 UTC 2026 to Sun Nov 29 01:58:54 UTC 2026 — exit status 0.
780-sixth-full-install-state.log · SHA-256 9b865e7e43a4e31549041607341798e2928e9449198d6ea5e47b32ce86015fab — post_install — 20:58  1 user, load averages: 1.49 1.84 2.54 — Sun Nov 29 01:58:54 UTC 2026 to Sun Nov 29 01:58:54 UTC 2026 — exit status 0.
781-sixth-full-tsc.log · SHA-256 abc9ea22a83ad40fb69ea2fcc94017bb016a15f28dd80b8c916aecd3920aa03c — bunx tsc --noEmit — 20:58  up 7 days, 12:26, 1 user, load averages: 1.69 1.87 2.55 — Sun Nov 29 01:58:57 UTC 2026 to Sun Nov 29 01:59:00 UTC 2026 — exit status 0.
782-sixth-full-suite-runtime.log · SHA-256 c2936cfe41b53b1ddd8953af733c5ee8429924b883b300b5b853cd2d4077175b — Pinned Bun runtime check — 21:02  up 7 days, 12:29, 1 user, load averages: 2.39 2.03 2.46 — Sun Nov 29 02:02:15 UTC 2026 to Sun Nov 29 02:02:15 UTC 2026 — exit status 0.
783-sixth-full-wait.log · SHA-256 41c7ad197f05e8e3c218d788a96897fb117bcc9fb06d475aa4cd9e6e32113de8 — zsh /private/tmp/m3-build.U6WP3RU0/quiet.zsh — 21:02  up 7 days, 12:29, 1 user, load averages: 2.39 2.03 2.46 — Sun Nov 29 02:02:16 UTC 2026 to Sun Nov 29 02:03:46 UTC 2026 — exit status 0.
784-sixth-full-test.log · SHA-256 36225806ee2338a528fcfe3388c6f5a61f521354cad2717c71647b8fea33bb44 — bun test — 21:03  up 7 days, 12:31, 1 user, load averages: 1.73 2.00 2.42 — Sun Nov 29 02:03:46 UTC 2026 to Sun Nov 29 02:08:37 UTC 2026 — exit status 0. Wait 783-sixth-full-wait.log.
785-sixth-record-account.log · SHA-256 3a34d86030ea58c3223e1f9f68c2966358c06a728a080d5cc2a0d040b2fe6869 — python3 - — 21:03  1 user, load averages: 1.95 2.06 2.44 — Sun Nov 29 02:03:35 UTC 2026 to Sun Nov 29 02:03:35 UTC 2026 — exit status 0.
786-sixth-full-list.log · SHA-256 a125fd78f51e5b95be8a8154e4a0d4901f6612baf208a913ea4349f9b1cd0e1b — python3 /private/tmp/m3-build.U6WP3RU0/compare.py list logs/784-sixth-full-test.log — 21:08  1 user, load averages: 2.63 2.21 2.36 — Sun Nov 29 02:08:44 UTC 2026 to Sun Nov 29 02:08:44 UTC 2026 — exit status 0.
787-sixth-full-comparison.log · SHA-256 af2552ee6480f9cbfb37ebaafe0c5c1a3c507f11fcf7e2481e6dd4b051d85392 — python3 /private/tmp/m3-build.U6WP3RU0/compare.py compare logs/784-sixth-full-test.log — 21:08  1 user, load averages: 2.63 2.21 2.36 — Sun Nov 29 02:08:44 UTC 2026 to Sun Nov 29 02:08:44 UTC 2026 — exit status 0.
788-sixth-full-whitespace.log · SHA-256 0a435c352b0e5f617f476aed8607cdc4569452dcea28aa1d40fa3285b53813f1 — git -C tui diff --check a7ceccbe96950b63646edc1dc6cc8590c957bf28 HEAD — 21:08  1 user, load averages: 2.63 2.21 2.36 — Sun Nov 29 02:08:44 UTC 2026 to Sun Nov 29 02:08:44 UTC 2026 — exit status 0.
789-sixth-full-paths.log · SHA-256 428c15f0db669e8f18244b68f68de8dd349e218d515955cd1628b8d05cb9fce4 — git -C tui diff --name-status a7ceccbe96950b63646edc1dc6cc8590c957bf28 HEAD — 21:08  1 user, load averages: 2.63 2.21 2.36 — Sun Nov 29 02:08:44 UTC 2026 to Sun Nov 29 02:08:44 UTC 2026 — exit status 0.
790-sixth-full-pin.log · SHA-256 4f854ea3509bf248eff3d3a1372a611f15d6bd1e8837fbd26c5c0a715ea10dfc — git -C tui diff a7ceccbe96950b63646edc1dc6cc8590c957bf28 HEAD -- test/phase3a/harness-separation.test.ts — 21:08  1 user, load averages: 2.63 2.21 2.36 — Sun Nov 29 02:08:44 UTC 2026 to Sun Nov 29 02:08:44 UTC 2026 — exit status 0.
791-sixth-full-protected.log · SHA-256 5cd516a23e19da31abd711b39d140b15d2e0ba2383d15d3e0a4eca0f58664075 — Command in source receipt — 21:08  1 user, load averages: 2.63 2.21 2.36 — Sun Nov 29 02:08:45 UTC 2026 to Sun Nov 29 02:08:45 UTC 2026 — exit status 0.
792-sixth-full-packages.log · SHA-256 6143c349a79da38dd7b3993f95953435eb8ddbe7a1f3570b6125ca3eb0f3cd6d — git -C tui diff --stat a7ceccbe96950b63646edc1dc6cc8590c957bf28 HEAD -- '*package.json' '*tsconfig*' bun.lock — 21:08  1 user, load averages: 2.63 2.21 2.36 — Sun Nov 29 02:08:45 UTC 2026 to Sun Nov 29 02:08:45 UTC 2026 — exit status 0.
793-sixth-full-existing.log · SHA-256 70f9a78376b31f31ab3019d475c24a3269b184f8754d6a4dac70d8a4951891cd — git -C tui diff --name-only --diff-filter=M a7ceccbe96950b63646edc1dc6cc8590c957bf28 HEAD -- '*.test.ts' '*.test.tsx' — 21:08  1 user, load averages: 2.63 2.21 2.36 — Sun Nov 29 02:08:45 UTC 2026 to Sun Nov 29 02:08:45 UTC 2026 — exit status 0.
794-sixth-full-importers.log · SHA-256 0900969b9d6b235ea8f04638f85adff15f01c5162d0b914e994683f337d77d00 — python3 /private/tmp/m3-build.U6WP3RU0/imports.py — 21:08  1 user, load averages: 2.63 2.21 2.36 — Sun Nov 29 02:08:45 UTC 2026 to Sun Nov 29 02:08:45 UTC 2026 — exit status 0.
795-sixth-full-status.log · SHA-256 ff44a05f54c6a60977d795878dbb4705d693ed8d295f57dbda1dfc36b0766bf1 — git -C tui status -sb — 21:08  1 user, load averages: 2.63 2.21 2.36 — Sun Nov 29 02:08:45 UTC 2026 to Sun Nov 29 02:08:45 UTC 2026 — exit status 0.
796-sixth-full-untracked.log · SHA-256 4fd3df4fcb9eab808583d8ce906019b8f3fc80eaf68f565c7bdd254294d0edbb — git -C tui ls-files --others --exclude-standard — 21:08  1 user, load averages: 2.63 2.21 2.36 — Sun Nov 29 02:08:45 UTC 2026 to Sun Nov 29 02:08:45 UTC 2026 — exit status 0.
797-sixth-log-message-check.log · SHA-256 39a6a7f381b5688592092b4afdd0a63ddefb2105767a78cdd112f919e3b89096 — zsh /private/tmp/m3-build.U6WP3RU0/check-message.zsh /private/tmp/m3-build.U6WP3RU0/message-sixth-log — 21:08  1 user, load averages: 2.35 2.16 2.34 — Sun Nov 29 02:08:59 UTC 2026 to Sun Nov 29 02:08:59 UTC 2026 — exit status 0.

Numbers 715 through 797 are the completed receipts above, each used once. Receipts 798, 799, 800 and 801 are reserved in order for the append, prefix and scope verification, staging and log-only commit. Their completed hashes and the subsequent B21 gate receipts are in the final report.
