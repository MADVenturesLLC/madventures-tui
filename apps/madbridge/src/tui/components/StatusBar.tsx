// apps/madbridge/src/tui/components/StatusBar.tsx
// Single-row status bar — always carries the governance facts.
// Read-only projection of broker state. No authority decisions.
//
// The status bar ALWAYS occupies exactly one physical row. At 60+ columns
// all governance facts are present using compact pipe-delimited tokens.
// Below 60 columns, progressive dropping is documented and tested.
//
// GLM-20260918-FOUNDER-TUI-SEATS: seat + mode joined as a seventh fact.
// The seat is LOCAL UI posture; its mode label is fixed by the seat
// contract (types.ts SEATS). When the App provides no seat, the fact is
// omitted — never rendered as a placeholder that would fabricate a seat.
//
// Compact token format (narrow, with seat):
//   CONN|S:active|W:exec-claude-code#3|P:1|F:CLAUDE|SEAT:BUILDER·APPLY|L:#3
// Full format (wide, with seat):
//   CONNECTED | session active | writer exec-claude-code #3 | pending 1 | focus CLAUDE | seat BUILDER (APPLY) | ledger #3
//
// Fencing tokens are 1-based. When no token has been issued the writer field
// carries the explicit marker " T:none" instead of a fabricated "#0":
//   CONN|S:active|W:exec-claude-code T:none|P:1|F:CLAUDE|L:#3
// The marker is space-separated so the writer stays exactly ONE pipe field.

import { useTerminalDimensions } from "@opentui/react";
import type { BrokerSnapshot, FocusTarget, SeatId } from "../types";
import { displayWidth, sliceByDisplayWidth, livenessWord, seatMode, seatLabel } from "./agent-identity";

interface Props {
  state: BrokerSnapshot | null;
  connected: boolean | null;
  focus: FocusTarget;
  /** The active Founder seat (LOCAL UI posture). When omitted, the seat
   * fact is omitted from the line — never fabricated. */
  seat?: SeatId;
  /** Override terminal width for testing. When omitted, uses useTerminalDimensions. */
  widthOverride?: number;
}

export function StatusBar({ state, connected, focus, seat, widthOverride }: Props) {
  const { width: termWidth } = useTerminalDimensions();
  const width = widthOverride ?? termWidth;

  const line = buildStatusLine({
    connected,
    sessionWord: state?.sessionState ?? "—",
    ownerWord: describeOwner(state),
    pendingCount: state?.pendingApprovals?.length ?? 0,
    // Finding 2 fix: use the actual latest projected ledger sequence (max
    // seq value), NOT the number of retained events. The eventLog is a
    // bounded projection — it may not contain the entire ledger.
    ledgerSeq: computeLedgerSeq(state?.eventLog ?? []),
    focusWord: focus.toUpperCase(),
    // exactOptionalPropertyTypes: the seat facts are spread in only when a
    // seat is active — an explicit undefined would not typecheck.
    ...(seat !== undefined
      ? { seatWord: seatLabel(seat), modeWord: seatMode(seat) }
      : {}),
    width,
  });

  return (
    <box paddingLeft={0} paddingRight={0}>
      <text>{line}</text>
    </box>
  );
}

// ─── Pure truncation logic (unit-testable without rendering) ───

export interface StatusLineInput {
  connected: boolean | null;
  sessionWord: string;
  ownerWord: string;
  pendingCount: number;
  ledgerSeq: number;
  focusWord: string;
  /** Active seat label (e.g. "BUILDER"). When omitted the seat fact is
   * omitted — never rendered as a fabricated placeholder. */
  seatWord?: string;
  /** The seat's fixed mode (e.g. "APPLY"). Required whenever seatWord is set. */
  modeWord?: string;
  width: number;
}

// Governance facts, always present at 60+ columns:
//   1. Connection state
//   2. Session state
//   3. Writer + fencing token
//   4. Pending-decision count
//   5. Focus
//   6. Seat + mode (when a seat is active — LOCAL UI posture)
//   7. Ledger sequence
//
// Format tiers:
//   wide  (>=100): full words with " | " separators
//   med   (>=80):  compact labels with " | " separators
//   narrow(>=60):  pipe-delimited compact tokens with "|" separators
//   <60:          progressive dropping (seat→ledger→pending→writer→session),
//                 documented and tested

export function buildStatusLine(input: StatusLineInput): string {
  const width = input.width;
  const hasSeat = input.seatWord !== undefined && input.modeWord !== undefined;

  // Build the fact tokens.
  const connToken = input.connected === null ? "UNKNOWN" : input.connected ? "CONNECTED" : "NOT CONNECTED";
  const sessToken = "session " + input.sessionWord;
  const writerToken = "writer " + input.ownerWord;
  const pendToken = "pending " + String(input.pendingCount);
  const focusToken = "focus " + input.focusWord;
  const seatWideToken = hasSeat
    ? "seat " + input.seatWord + " (" + input.modeWord + ")"
    : null;
  const ledgerToken = "ledger #" + String(input.ledgerSeq);

  // ── Wide format (>=100): full words with " | " separators ──
  const wideTokens = [
    connToken,
    sessToken,
    writerToken,
    pendToken,
    focusToken,
    ...(seatWideToken !== null ? [seatWideToken] : []),
    ledgerToken,
  ];
  const wideLine = wideTokens.join(" | ");
  if (displayWidth(wideLine) <= width) {
    return padToWidth(wideLine, width);
  }

  // ── Compact tokens ──
  const connCompact = input.connected === null ? "UNKNOWN" : input.connected ? "CONN" : "NOCONN";
  const sessCompact = "S:" + input.sessionWord;
  const pendCompact = "P:" + String(input.pendingCount);
  const focusCompact = "F:" + input.focusWord;
  const seatCompact = hasSeat
    ? "SEAT:" + input.seatWord + "·" + input.modeWord
    : null;
  const ledgerCompact = "L:#" + String(input.ledgerSeq);

  // ── Medium format (>=80): compact labels with " | " separators ──
  // Use a generous writer budget — medium has room.
  // Keep the ended-stream word intact when the layout drops other fields.
  const compactWriter = (budget: number) => input.connected === false && input.ownerWord === "STREAM ENDED"
    ? input.ownerWord : abbreviateWriter(input.ownerWord, budget);
  const writerMedium = "W:" + compactWriter(30);
  const medTokens = [
    connCompact,
    sessCompact,
    writerMedium,
    pendCompact,
    focusCompact,
    ...(seatCompact !== null ? [seatCompact] : []),
    ledgerCompact,
  ];
  const medLine = medTokens.join(" | ");
  if (displayWidth(medLine) <= width) {
    return padToWidth(medLine, width);
  }

  // ── Narrow format (>=60): pipe-delimited, no spaces ──
  // Dynamic writer budget: calculate the remaining space after the
  // non-writer tokens + separators, then abbreviate the writer to fit.
  // This ensures all facts ALWAYS fit at width >=60 regardless of
  // session state, focus target, or numeric values.
  const SEP_NARROW = "|";
  // Non-writer tokens in display order (the writer slots in after session).
  const fixedTokens = [connCompact, sessCompact, pendCompact, focusCompact];
  if (seatCompact !== null) fixedTokens.push(seatCompact);
  fixedTokens.push(ledgerCompact);
  // Total tokens = fixed count + 1 (writer) → separators = fixed count.
  const sepCount = fixedTokens.length;

  const fixedLen =
    fixedTokens.reduce((sum, t) => sum + displayWidth(t), 0) + sepCount * displayWidth(SEP_NARROW);

  // Writer budget = width - fixedLen - displayWidth("W:")
  // Must be at least 3 (for "#N" minimum) to preserve the fencing token.
  const writerPrefix = "W:";
  const writerBudget = Math.max(3, width - fixedLen - displayWidth(writerPrefix));

  const writerNarrow = writerPrefix + compactWriter(writerBudget);
  const narrowTokens = [
    connCompact,
    sessCompact,
    writerNarrow,
    pendCompact,
    focusCompact,
    ...(seatCompact !== null ? [seatCompact] : []),
    ledgerCompact,
  ];
  const narrowLine = narrowTokens.join(SEP_NARROW);

  if (displayWidth(narrowLine) <= width) {
    return padToWidth(narrowLine, width);
  }

  // If the dynamic abbreviation still doesn't fit (extremely long session
  // word or focus word at exactly 60 columns), try truncating the writer
  // even more aggressively — down to just "#N" with no ID. The seat token
  // keeps its documented slot here too: the minimal fallback narrows the
  // writer, it must NOT reorder the drop priority.
  const writerMinimal = writerPrefix + compactWriter(3);
  const minimalTokens = [
    connCompact,
    sessCompact,
    writerMinimal,
    pendCompact,
    focusCompact,
    ...(seatCompact !== null ? [seatCompact] : []),
    ledgerCompact,
  ];
  const minimalLine = minimalTokens.join(SEP_NARROW);

  if (displayWidth(minimalLine) <= width) {
    return padToWidth(minimalLine, width);
  }

  // ── Below 60: progressive dropping (documented and tested) ──
  // Keep connection + focus (mandatory), drop from lowest priority:
  // seat → ledger → pending → writer → session.
  // The seat fact drops FIRST: it is LOCAL UI posture and already visible
  // on the SeatBar row directly above, while the ledger sequence is unique
  // broker truth the status bar is the only place showing at this width.
  const ledgerIdx = narrowTokens.length - 1;
  const seatIdx = seatCompact !== null ? narrowTokens.length - 2 : -1;
  const dropOrder = [
    ...(seatIdx >= 0 ? [seatIdx] : []),
    ledgerIdx,
    3, // pending
    2, // writer
    1, // session
  ];

  for (const dropCount of [1, 2, 3, 4, 5]) {
    const dropIndices = new Set(dropOrder.slice(0, dropCount));
    const kept = narrowTokens.filter((_, i) => !dropIndices.has(i));
    const line = kept.join("|");
    if (displayWidth(line) <= width) {
      return padToWidth(line, width);
    }
  }

  // Extreme narrow: hard truncate by display width — never wrap.
  return padToWidth(sliceByDisplayWidth(narrowLine, width), width);
}

function padToWidth(line: string, width: number): string {
  // Pad by display width so Unicode content doesn't under/over-pad.
  const dw = displayWidth(line);
  if (dw < width) {
    return line + " ".repeat(width - dw);
  }
  return line;
}

/**
 * Deterministically abbreviate a writer token to fit within `maxLen` chars.
 *
 * The input is the describeOwner() output, e.g. "exec-claude-code #3",
 * "exec-claude-code (token none)", or "transfer-req #5". Issued fencing
 * tokens (#N) are always preserved. The explicit no-token state is compacted
 * to the marker " T:none" — space-separated, never "|T:none" and never the
 * collapsed "tokennone". The narrow format is pipe-delimited, so a "|" inside
 * the writer value would read as a seventh governance fact; the single space
 * keeps the writer exactly one field while staying readable.
 * The writer ID is truncated to fit the remaining budget.
 *
 * Examples with maxLen=18:
 *   "exec-claude-code #3" → "exec-claude-co #3"  (ID truncated to 13)
 *   "exec-claude-code-sonnet-4-20260809 #42" → "exec-claude-c #42"
 *   "exec-claude-code (token none)" → "exec-cla T:none"
 *   "free" → "free"
 *   "none" → "none"
 */
const NO_TOKEN_MARKER = " T:none";

export function abbreviateWriter(ownerWord: string, maxLen: number): string {
  // maxLen is a display-width budget, not a UTF-16 length.
  // Explicit no-token state: keep the marker attached to the writer ID with a
  // single space, and preserve the marker the same way an issued "#N" token is
  // preserved — the ID yields budget first.
  const noTokenMatch = /^(.*?)\s*\(token\s+(none|—)\)\s*$/i.exec(ownerWord);
  if (noTokenMatch) {
    const id = (noTokenMatch[1] ?? "").replace(/\s+/g, "");
    const marker = noTokenMatch[2] === "—" ? " T:—" : NO_TOKEN_MARKER;
    if (displayWidth(id) + displayWidth(marker) <= maxLen) return id + marker;
    const idBudget = maxLen - displayWidth(marker);
    // Marker alone exceeds the budget — keep the marker, drop the ID.
    if (idBudget <= 0) return marker.trimStart().slice(0, maxLen);
    return sliceByDisplayWidth(id, idBudget) + marker;
  }

  // Remove spaces (the compact format has no spaces)
  const noSpace = ownerWord.replace(/\s+/g, "");

  if (displayWidth(noSpace) <= maxLen) return noSpace;

  // Split on "#" to separate the ID from the token
  const hashIdx = noSpace.lastIndexOf("#");
  if (hashIdx === -1) {
    // No token — just truncate by display width
    return sliceByDisplayWidth(noSpace, maxLen);
  }

  const tokenPart = noSpace.slice(hashIdx); // e.g. "#42"
  const idPart = noSpace.slice(0, hashIdx); // e.g. "exec-claude-code"
  const idBudget = maxLen - displayWidth(tokenPart);

  if (idBudget <= 0) {
    // Token alone exceeds budget — keep token, drop ID
    return sliceByDisplayWidth(tokenPart, maxLen);
  }

  return sliceByDisplayWidth(idPart, idBudget) + tokenPart;
}

/**
 * Compute the actual latest ledger sequence from a projected event log.
 *
 * Finding 2 fix: the ledger sequence is the maximum `seq` value in the
 * projected event log, NOT the number of retained events. The eventLog is
 * a bounded projection — it may not contain the entire ledger. Sequences
 * do not necessarily start at 1.
 *
 * Returns 0 for an empty projection (the honest default — no events seen).
 */
export function computeLedgerSeq(
  eventLog: readonly { seq: number }[],
): number {
  if (eventLog.length === 0) return 0;
  let max = 0;
  for (const entry of eventLog) {
    if (entry.seq > max) max = entry.seq;
  }
  return max;
}

/**
 * Describe the owner/writer state as a compact word for the StatusBar.
 *
 * Fencing tokens are 1-based. When fencingToken <= 0, no token has been
 * issued. The UI must never present zero as issued authority — render
 * "(token none)" instead of "#0" so the writer identity is preserved as
 * historical/projected data without implying a token was granted.
 *
 * The parenthesized form avoids the " | " delimiter so the 120-column
 * wide-mode line splits into exactly six facts, not seven.
 */
function describeOwner(state: BrokerSnapshot | null): string {
  if (!state) return "none";
  if (state.connected === false) return livenessWord(state);
  const o = state.ownershipState;
  const w = state.activeWriter;
  const tok = state.fencingToken;
  const suffix = tok === null ? " (token —)" : tok > 0 ? " #" + String(tok) : " (token none)";
  switch (o) {
    case null:
      return "UNKNOWN";
    case "free":
      return "free";
    case "owned":
      return (w ?? "unknown") + suffix;
    case "transfer-requested":
      return "transfer-req" + suffix;
    case "sender-released":
      return "released" + suffix;
    case "receiver-validating":
      return "validating";
    case "rejected":
      return "rejected";
  }
}
