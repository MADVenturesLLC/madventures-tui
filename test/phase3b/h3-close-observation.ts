import type { BrokerClient } from "@madventures/broker";
import { SessionControl } from "../../apps/madbridge/src/tui/live/session-control";
import { ledgerRows } from "./h3-broker";
import { transcript } from "./h3-fixture";
import { openTransport } from "./transport";

export function sendClose(client: Pick<BrokerClient, "getSnapshot" | "request">) {
  const words: string[] = [];
  const done = Promise.withResolvers<void>();
  const control = new SessionControl(client);
  const initial = control.status();
  let sent = false;
  const unsubscribe = control.subscribe(() => {
    const word = control.status();
    words.push(word);
    if (sent) { unsubscribe(); done.resolve(); }
    if (word === "CLOSE SENT") sent = true;
  });
  control.key("c");
  control.key("\r");
  return { control, done: done.promise, initial, words };
}

function alive(pid: number) {
  try { process.kill(pid, 0); return true; }
  catch (error) {
    if ((error as NodeJS.ErrnoException).code === "ESRCH") return false;
    throw error;
  }
}

export async function observeFounderClose(directory: string) {
  const runtime = await openTransport("claude-code");
  try {
    const { hosts, children, ledger } = runtime.build.state;
    const identities = await Promise.all(hosts.map(async host => {
      const child = children.find(value => value.executionId === host.executionId);
      for await (const fact of host.handle.facts()) {
        if (fact.kind !== "launched") continue;
        if (host.hostPid !== fact.hostPid || child?.childPid !== fact.childPid || child.pgid !== fact.pgid)
          throw new Error("Build identities differ from launched facts");
        return { execution: host.executionId, host: fact.hostPid, child: fact.childPid, group: fact.pgid };
      }
      throw new Error("Missing launched fact");
    }));
    const probe = () => identities.map(id => ({ ...id, hostAlive: alive(id.host),
      childAlive: alive(id.child), groupAlive: alive(-id.group) }));
    const before = probe();
    let atAppend: ReturnType<typeof probe> = [], appendWord = "", returnWord = "";
    const append = ledger!.append;
    try {
      ledger!.append = function(event) {
        if (event.event_type === "session_closed") {
          atAppend = probe();
          appendWord = close.control.status();
        }
        return append.call(this, event);
      };
      const close = sendClose({ getSnapshot: runtime.client.getSnapshot, async request(command) {
        const result = await runtime.client.request(command);
        returnWord = close.control.status();
        return result;
      } });
      await close.done;
      return transcript(directory, "founder-close.json", { before, atAppend, appendWord, returnWord,
        initial: close.initial, words: close.words, final: close.control.status(), rows: ledgerRows(ledger!) });
    } finally { ledger!.append = append; }
  } finally { await runtime.close(); }
}
