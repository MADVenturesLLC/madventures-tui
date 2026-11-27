// apps/madbridge/src/tui/panes/AntigravityPane.tsx
// madv-surface stage pane — projects the madv-surface execution surface.
//
// The header truthfully derives from the snapshot:
//   - "MADV-SURFACE" label
//   - "FOCUSED" only when this pane is focused (active prop)
//   - "WRITER tok#N" only when madv-surface's execution_id === state.activeWriter
//   - exact role and model from the matching execution identity
// If an identity, role, model, writer, or token is unavailable, an explicit
// honest word is rendered. Never invented.
//
// Border: borderStyle="single" consistently (matches ClaudePane — removes
// the prior inconsistency where Claude used borderStyle="single" and
// madv-surface used border={true}).
// Presentation only — no authority decisions.

import type { BrokerSnapshot } from "../types";
import {
  resolveRole,
  resolveModel,
  isActiveWriter,
  writerToken,
  livenessWord,
} from "../components/agent-identity";
import { POSEIDON } from "../theme";

export interface MadvSurfacePaneProps {
  active: boolean;
  state: BrokerSnapshot | null;
  ptyOutput: string;
  commandWord?: string;
  onPaneSize?: (cols: number, rows: number) => void;
}

export function MadvSurfacePane({ active, state, ptyOutput, commandWord, onPaneSize }: MadvSurfacePaneProps) {
  const surface = "madv-surface" as const;
  const role = resolveRole(state, surface);
  const model = resolveModel(state, surface);
  const writer = isActiveWriter(state, surface);
  const tok = writerToken(state, surface);
  const live = livenessWord(state);

  const headerParts: string[] = ["MADV-SURFACE"];
  if (active) headerParts.push("FOCUSED");
  if (writer) {
    headerParts.push(tok === null ? "WRITER token —" : "WRITER tok#" + String(tok));
  } else if (live !== "LIVE") {
    // No current-writer claim while not live (disconnected, interrupted,
    // or incident). Show the truthful liveness word instead.
    headerParts.push(live);
  }
  headerParts.push(role);
  headerParts.push(model);
  if (commandWord) headerParts.push(commandWord);
  const header = headerParts.join(" | ");

  return (
    <box flexGrow={1} flexDirection="column" borderStyle="single" borderColor={active ? POSEIDON.accent : POSEIDON.uiBorder}>
      <box>
        <text><strong>{header}</strong></text>
      </box>
      <box id="second-output" flexGrow={1} overflow="hidden" onSizeChange={function () {
        onPaneSize?.(this.width, this.height);
      }}>
        <text>{ptyOutput || "Waiting for launch..."}</text>
      </box>
    </box>
  );
}
