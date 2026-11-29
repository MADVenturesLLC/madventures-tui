import { useSyncExternalStore } from "react";
import type { BrokerClient } from "@madventures/broker";

export const MAX_PANE_LINES = 10_000;
export const MAX_PANE_BYTES = 2_097_152;

interface Chunk {
  start: number;
  bytes: Uint8Array;
  count: number;
}

/** Absolute line starts form a ring. CRLF is one terminator across frame boundaries. */
export class PaneRetention {
  private readonly starts = new Float64Array(MAX_PANE_LINES);
  private lineCount = 0;
  private nextStartsLine = true;
  private previousCR = false;
  private readonly chunks = new Map<number, Chunk>();
  private last: Chunk | undefined;
  receivedFrames = 0;
  receivedBytes = 0;
  retainedFrames = 0;
  retainedBytes = 0;

  append(bytes: Uint8Array): void {
    const start = this.receivedBytes;
    for (let i = 0; i < bytes.length; i++) {
      const byte = bytes[i];
      if (this.nextStartsLine && !(this.previousCR && byte === 10)) {
        this.starts[this.lineCount % MAX_PANE_LINES] = start + i;
        this.lineCount++;
      }
      this.previousCR = byte === 13;
      this.nextStartsLine = this.previousCR || byte === 10;
    }
    this.receivedBytes += bytes.byteLength;
    this.receivedFrames++;
    this.retainedFrames++;
    const lineFloor = this.lineCount > MAX_PANE_LINES ? this.starts[this.lineCount % MAX_PANE_LINES]! : 0;
    const floor = Math.max(0, this.receivedBytes - MAX_PANE_BYTES, lineFloor);
    const offset = Math.max(0, floor - start);
    if (!bytes.length && this.last?.bytes.length === 0) {
      this.last.count++;
    } else {
      // Own the surviving bytes. A short suffix must not pin a large input array.
      this.last = { start: start + offset, bytes: new Uint8Array(bytes.subarray(offset)), count: 1 };
      this.chunks.set(this.receivedFrames, this.last);
    }
    for (const [sequence, chunk] of this.chunks) {
      if (chunk.start >= floor) break;
      const lost = floor - chunk.start;
      if (lost < chunk.bytes.length) {
        chunk.bytes = chunk.bytes.slice(lost);
        chunk.start = floor;
        break;
      }
      this.chunks.delete(sequence);
      this.retainedFrames -= chunk.count;
    }
    this.retainedBytes = this.receivedBytes - floor;
  }

  *frames(): IterableIterator<Uint8Array> {
    for (const chunk of this.chunks.values()) {
      for (let i = 0; i < chunk.count; i++) yield chunk.bytes.slice();
    }
  }

  text(): string {
    const decoder = new TextDecoder();
    let text = "";
    for (const chunk of this.chunks.values()) text += decoder.decode(chunk.bytes, { stream: true });
    return text + decoder.decode();
  }
}

type Source = Pick<BrokerClient, "output">;
const streams = new WeakMap<Source, Map<string, PaneStream>>();
const noSubscription = () => () => {};
const empty = () => "";

class PaneStream {
  private readonly buffer = new PaneRetention();
  private readonly listeners = new Set<() => void>();
  private started = false;
  private cached: string | undefined;
  constructor(private readonly client: Source, private readonly executionId: string) {}

  readonly snapshot = (): string => this.cached ??= this.buffer.text();
  readonly subscribe = (listener: () => void) => {
    this.listeners.add(listener);
    if (!this.started) {
      this.started = true;
      void this.consume();
    }
    return () => { this.listeners.delete(listener); };
  };

  private async consume(): Promise<void> {
    try {
      for await (const frame of this.client.output(this.executionId)) {
        if (frame.executionId !== this.executionId) break;
        this.buffer.append(frame.bytes);
        this.cached = undefined;
        for (const notify of this.listeners) notify();
      }
    } catch {
      // Keep the last received bytes. The snapshot subscription owns liveness.
    }
  }
}

/** One consumer per client and execution, including across focus changes and remounts. */
export function usePaneOutput(client: Source | undefined, executionId: string | undefined): string {
  let stream: PaneStream | undefined;
  if (client && executionId) {
    let executions = streams.get(client);
    if (!executions) { executions = new Map(); streams.set(client, executions); }
    stream = executions.get(executionId);
    if (!stream) {
      stream = new PaneStream(client, executionId);
      executions.set(executionId, stream);
    }
  }
  return useSyncExternalStore(stream?.subscribe ?? noSubscription, stream?.snapshot ?? empty);
}
