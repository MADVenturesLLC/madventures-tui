import { act } from "react";
import { testRender } from "@opentui/react/test-utils";
import type { BrokerClient, BrokerCommand } from "@madventures/broker";
import { App } from "../../apps/madbridge/src/tui/App";
import { subscribeToClient } from "../../apps/madbridge/src/tui/live/subscribe";
import { offlineCatalog } from "./pane-client";

export function founderPane(client: BrokerClient, commands: BrokerCommand[]) {
  return {
    getSnapshot: client.getSnapshot,
    output: client.output,
    subscribe: subscribeToClient(client),
    request(command: BrokerCommand) {
      commands.push(command);
      return client.request(command);
    },
  };
}

export async function controlView(props: Parameters<typeof App>[0], width = 184) {
  const view = await testRender(<App catalogLoader={offlineCatalog} {...props} />, { width, height: 60 });
  async function key(name: string, meta = false, ctrl = false) {
    await act(async () => {
      const decoded = Promise.withResolvers<void>();
      const observe = () => decoded.resolve();
      view.renderer.keyInput.on("keypress", observe);
      try {
        view.mockInput.pressKey(name, { meta, ctrl });
        await decoded.promise;
      } finally { view.renderer.keyInput.off("keypress", observe); }
    });
    await view.flush();
  }
  async function close() { await act(async () => { view.renderer.destroy(); }); }
  await view.flush();
  return { ...view, key, close };
}

export const sessionCommands = (commands: readonly BrokerCommand[]) =>
  commands.filter(command => command.kind.startsWith("session_"));
