import { createCliRenderer } from "@opentui/core";
import { createRoot } from "@opentui/react";
import type { ReactNode } from "react";
import type { BrokerClient } from "@madventures/broker";
import { App } from "../App";
import { subscribeToClient } from "./subscribe";

export async function presentLiveSession(client: BrokerClient, signal: AbortSignal) {
  signal.throwIfAborted();
  const { promise: done, resolve } = Promise.withResolvers<void>();
  const renderer = await createCliRenderer({ onDestroy: resolve });
  const close = () => renderer.destroy();
  signal.addEventListener("abort", close, { once: true });
  try {
    signal.throwIfAborted();
    const root = createRoot(renderer);
    const subscribe = subscribeToClient(client);
    root.render(<App client={{ ...client, subscribe }} subscribe={subscribe} onQuit={close} /> as ReactNode);
  } catch (error) {
    close();
    signal.removeEventListener("abort", close);
    throw error;
  }
  return { done: done.finally(() => signal.removeEventListener("abort", close)) };
}
