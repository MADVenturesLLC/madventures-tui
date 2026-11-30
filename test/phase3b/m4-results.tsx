import { act } from "react";
import type { BrokerCommand, BrokerResult } from "@madventures/broker";
import { controlView, founderPane, sessionCommands } from "./m4-view";
import { observed, openTransport } from "./transport";

const eventTypes = ["session_paused", "session_resumed", "session_closing",
  "fencing_token_invalidated", "session_closed"];
const hint = "p pause | r resume | c close";

export interface ControlObservation {
  kind: string;
  phase: string;
  result: string;
  requests: number;
  controlText: string;
  eventRows: string[];
}

export async function observeControlResults(check?: (step: ControlObservation, index: number) => void) {
  const runtime = await openTransport("claude-code");
  const observations: ControlObservation[] = [];
  try {
    const commands: BrokerCommand[] = [];
    const client = founderPane(runtime.client, commands);
    const request = client.request;
    const subscribe = client.subscribe;
    let response: Promise<BrokerResult> | undefined;
    let projectedRows = -1;
    client.request = command => {
      const result = request(command);
      if (command.kind.startsWith("session_")) response = result;
      return result;
    };
    client.subscribe = listener => subscribe(snapshot => {
      projectedRows = snapshot.eventLog?.length ?? 0;
      listener(snapshot);
    });
    const view = await controlView({ client });
    try {
      for (const key of ["p", "c", "r", "c"]) {
        response = undefined;
        await view.key("3", true);
        await view.key(key);
        await view.key("RETURN");
        await observed(() => response !== undefined);
        const result = await (response as Promise<BrokerResult> | undefined);
        if (!result) throw new Error("Missing control result");
        const snapshot = await runtime.client.getSnapshot();
        await act(async () => { await observed(() => projectedRows === snapshot.eventLog.length); });
        await view.flush();
        const governance = view.captureCharFrame();
        const controlText = [hint, "SESSION NOT WRITABLE", "NO RESULT"].find(word => governance.includes(word)) ?? "";
        await view.key("5", true);
        const grid = view.captureCharFrame();
        const sent = sessionCommands(commands);
        const step = {
          kind: sent.at(-1)!.kind, phase: snapshot.phase, result: result.ok ? "ok" : result.error,
          requests: sent.length, controlText, eventRows: grid.split("\n").flatMap(line => {
            const type = eventTypes.find(value => line.includes(value));
            return type ? [type] : [];
          }),
        };
        observations.push(step);
        check?.(step, observations.length - 1);
      }
    } finally { await view.close(); }
  } finally {
    if ((await runtime.client.getSnapshot()).phase === "paused") await runtime.build.state.broker!.resume("fixture-cleanup");
    await runtime.close();
  }
  return observations;
}
