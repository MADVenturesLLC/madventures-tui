import type { BrokerCommand, BrokerResult } from "@madventures/broker";
import { controlView, founderPane } from "./m4-view";
import { openTransport } from "./transport";

export async function observePausedInput() {
  const runtime = await openTransport("claude-code");
  try {
    const commands: BrokerCommand[] = [];
    const client = founderPane(runtime.client, commands);
    const request = client.request;
    const submitted = Promise.withResolvers<BrokerResult>();
    client.request = command => {
      const outcome = request(command);
      if (command.kind === "pty_input") submitted.resolve(outcome);
      return outcome;
    };
    const view = await controlView({ client });
    try {
      await view.key("3", true);
      await view.key("p");
      await view.key("RETURN");
      const phase = (await runtime.client.getSnapshot()).phase;
      await view.key("1", true);
      await view.key("x");
      await view.key("RETURN");
      const result = await submitted.promise;
      await view.flush();
      return { phase, sent: commands.filter(command => command.kind === "pty_input").length,
        refusal: result.ok ? "" : result.error, shown: view.captureCharFrame().includes("SESSION NOT WRITABLE"),
        childInputs: runtime.inputs("claude-code").length };
    } finally { await view.close(); }
  } finally {
    if ((await runtime.client.getSnapshot()).phase === "paused") await runtime.build.state.broker!.resume("fixture-cleanup");
    await runtime.close();
  }
}
