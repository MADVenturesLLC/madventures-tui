import type { BrokerClient, BrokerCommand } from "@madventures/broker";
import { encodeUserInput as encodeClaude } from "../../../../../packages/adapter-claude-code/src/live";
import { encodeUserInput as encodeMadv } from "../../../../../packages/adapter-madv-surface/src/index";

type Surface = "claude-code" | "madv-surface";
type Size = { cols: number; rows: number };
type Client = Pick<BrokerClient, "getSnapshot" | "request">;

export class PaneLine {
  private before: string[] = [];
  private after: string[] = [];
  private sizes = new Map<string, Size>();
  private readonly listeners = new Set<() => void>();
  private word = "";
  private latest = 0;

  constructor(private readonly surface: Surface, private readonly client: Client) {}
  readonly status = () => this.word;
  readonly subscribe = (listener: () => void) => {
    this.listeners.add(listener);
    return () => { this.listeners.delete(listener); };
  };

  edit(key: string): void {
    if (key === "\r" || key === "\n") {
      const line = this.before.join("") + this.after.reverse().join("");
      this.before = [];
      this.after = [];
      if (line.length > 0) void this.command({ line });
    } else if (key === "\x7f" || key === "\b") {
      this.before.pop();
    } else if (key === "\x1b[D") {
      const ch = this.before.pop();
      if (ch !== undefined) this.after.push(ch);
    } else if (key === "\x1b[C") {
      const ch = this.after.pop();
      if (ch !== undefined) this.before.push(ch);
    } else if (key === "\x1b[3~") {
      this.after.pop();
    } else if (!/[\x00-\x1f\x7f]/u.test(key)) {
      for (const ch of key) this.before.push(ch);
    }
  }

  resize(cols: number, rows: number, focused: () => boolean): void {
    if (cols > 0 && rows > 0 && focused()) void this.command({ size: { cols, rows }, focused });
  }

  private show(word: string): void {
    if (this.word === word) return;
    this.word = word;
    for (const notify of this.listeners) notify();
  }

  private async command(action: { line: string } | { size: Size; focused(): boolean }): Promise<void> {
    let order: number | undefined;
    try {
      const snapshot = await this.client.getSnapshot();
      if ("size" in action && !action.focused()) return;
      const execution = snapshot.executions?.find(entry => entry.identity.surface === this.surface);
      const id = execution?.identity.execution_id;
      if (!id) { this.show("EXECUTION NOT FOUND"); return; }
      if ("size" in action && snapshot.activeWriterExecutionId !== id) return;
      if (snapshot.connected !== true) { this.show(snapshot.connected === false ? "STREAM ENDED" : "NO CONNECTION"); return; }
      if (snapshot.fencingToken === null) { this.show("NO TOKEN"); return; }
      const base = { commandId: crypto.randomUUID(), sessionId: snapshot.sessionId, executionId: id,
        fencingToken: snapshot.fencingToken };
      let command: BrokerCommand;
      if ("line" in action) {
        const encoded = this.surface === "claude-code" ? encodeClaude(action.line) : encodeMadv(action.line);
        command = { ...base, kind: "pty_input", bytes: new TextEncoder().encode(encoded) };
      } else {
        const last = this.sizes.get(id);
        if (last?.cols === action.size.cols && last.rows === action.size.rows) return;
        this.sizes.set(id, action.size);
        command = { ...base, kind: "pty_resize", ...action.size };
      }
      order = ++this.latest;
      const result = await this.client.request(command);
      if (order === this.latest) this.show(result.ok ? "" : result.error.replaceAll("_", " ").toUpperCase());
    } catch {
      if (order === undefined || order === this.latest) this.show("HOST UNAVAILABLE");
    }
  }
}
