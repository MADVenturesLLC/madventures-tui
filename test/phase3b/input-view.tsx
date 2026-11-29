import { act } from "react";
import { testRender } from "@opentui/react/test-utils";
import { App, type PaneClient } from "../../apps/madbridge/src/tui/App";
import { offlineCatalog } from "./pane-client";

export async function inputView(client: PaneClient) {
  const view = await testRender(<App client={client} catalogLoader={offlineCatalog} />, { width: 184, height: 60 });
  async function key(name: string, meta = false) {
    await act(async () => { view.mockInput.pressKey(name, { meta }); });
    await view.flush();
  }
  async function line(text: string) {
    for (const letter of text) await key(letter);
    await key("RETURN");
  }
  async function close() { await act(async () => { view.renderer.destroy(); }); }
  await view.flush();
  return { ...view, key, line, close };
}
