import type { BrokerClient, BrokerCommand } from "@madventures/broker";

type Verb = "pause" | "resume" | "close";
type Client = Pick<BrokerClient, "getSnapshot" | "request">;
const hint = "p pause | r resume | c close";
const reason = "Operator confirmed session control.";

export class SessionControl {
  private selected: Verb | null = null;
  private busy = false;
  private word = hint;
  private readonly listeners = new Set<() => void>();

  constructor(private readonly client: Client) {}

  readonly status = () => this.word;
  readonly subscribe = (listener: () => void) => {
    this.listeners.add(listener);
    return () => { this.listeners.delete(listener); };
  };

  private show(word: string): void {
    this.word = word;
    for (const listener of this.listeners) listener();
  }

  cancel(): void {
    if (this.selected === null) return;
    this.selected = null;
    this.show(hint);
  }

  key(data: string): void {
    if (this.busy) return;
    const verb = data === "p" ? "pause" : data === "r" ? "resume" : data === "c" ? "close" : null;
    if (verb !== null) {
      this.selected = verb;
      this.show(verb.toUpperCase() + " — Enter to send, Esc to cancel");
    } else if (data === "\r" || data === "\n") {
      if (this.selected !== null) void this.confirm(this.selected);
    } else {
      this.cancel();
    }
  }

  private async confirm(verb: Verb): Promise<void> {
    this.selected = null;
    this.busy = true;
    let requested = false;
    this.show(hint);
    try {
      const snapshot = await this.client.getSnapshot();
      if (snapshot.connected !== true) {
        this.show(snapshot.connected === false ? "STREAM ENDED" : "NO CONNECTION");
        return;
      }
      const base = { commandId: crypto.randomUUID(), sessionId: snapshot.sessionId };
      const command: BrokerCommand = verb === "resume" ? { ...base, kind: "session_resume" }
        : { ...base, kind: verb === "pause" ? "session_pause" : "session_close", reason };
      this.show(verb.toUpperCase() + " SENT");
      requested = true;
      const result = await this.client.request(command);
      this.show(result.ok ? hint : result.error.replaceAll("_", " ").toUpperCase());
    } catch {
      this.show(requested ? "NO RESULT" : "HOST UNAVAILABLE");
    } finally {
      this.busy = false;
    }
  }
}
