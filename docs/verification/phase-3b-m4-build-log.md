# Phase 3B M4 build log

## Opening at the binding base

The role is builder, actor session:codex/3b-m4-r1, surface codex. The working directory is /Users/michaeldaley/builds/m4-r1. Local origin/main and the initial HEAD on build/3b-m4-r1 are 97b8b4c67a4170c942dc1c3db96379783f718773 under DEC-20261129-01 B16. The filing merge parents in order are afa547eba09f7bef7186a4c1b50eb31051520504 and 7e6678ea6dd11b60fd0a7e5148ac8b8a1760f8d4. The diff contains only the ruling and the correction-rounds record. The working tree and stash were clean. The remote-tracking branch for this slice was absent.

## Seat and runtime

Codex, GPT-6 by OpenAI, primary agent /root in Default collaboration mode. Exact model ID, effort, independent approval-mode field and reviewer were not shown. The Founder supplied on-request and confirmed zero loaded MCP servers. The sandbox is workspace-write with restricted network. Git identity is daley40-lab, 293512385+daley40-lab@users.noreply.github.com. The host reports Darwin arm64.

The harness exposes functions.wait, request_user_input, request_user_input_async, send_message_to_user_async and exec. Its nested tools include apply_patch, exec_command, write_stdin, clock__curr_time and the applicable members of the six names of Addendum 2 B4. Clock exposes sleep. Collaboration exposes followup_task, interrupt_agent, list_agents, send_message, wait_agent and its member of the six names of Addendum 2 B4. The deferred namespace is also among the six names of Addendum 2 B4. No web, image-editing, image-generation or goal tool was shown.

    WARNING: proceeding, even though we could not create PATH aliases: Operation not permitted (os error 1)
    codex-cli 0.167.0

    Sun Nov 29 20:30:11 UTC 2026
    /Users/michaeldaley/.bun/bin/bun
    /Users/michaeldaley/.bun/bin/bunx
    35d20dd0263e5c950194434b925454fdfa9ba6e4467da960410fa05b08a7a5b5  /Users/michaeldaley/.bun/bin/bun
    1.4.2
    744846f844374847c902b5e7fd59b4342a51ef99
    Sun Nov 29 20:30:11 UTC 2026

## Preconditions

The live modules, panes, scripts, goldens and nineteen test helpers matched the inventories. The M4 build log and packet were absent. The Founder supplied empty logs, pr and evidence directories. The inventory after the identity commands showed only current-session logs, with pr and evidence still empty. The prompt checksum passed.

    builder-prompt-m4-codex-macbook.md: OK
    2bd27a317100d9b73dbf874657ea0b40d33e2272880a63032e460f3ce41b175c  builder-prompt-m4-codex-macbook.md

### Authority and digest pins

All 39 files were read in full with git show at HEAD. Every SHA-256 is listed below. Each decision and addendum carries ISSUED and the Founder’s signature. The older standing commission uses an indented execution line.

    c5da9b23faed303ae523e7d8e5ddd9132476c9d2488f359bc6a33247fa68f8c4 docs/decisions/DEC-20261129-01-m3-records-and-m4.md
    78e2bed03efd2e466a224f4186971d06c51e7fb85e0b22f0db0e639cd99a4d97 docs/decisions/DEC-20261127-01-m2-records-and-m3.md
    5ec6ecb6ce20312da032c5ce7a1f7f565bacb30643ee3ebf8f1668501050e5cb docs/verification/phase-3b-m3-build-log.md
    6bdc7fa2a766a2f6788cccbc092cfdfcd8fda359c7a114fc4af4c5799020e91b docs/verification/phase-3b-m3-evidence.md
    3a6259589ad33fd82f207560ca81b138516b4ce967e38523ec592b35c4cce3ac docs/decisions/DEC-20261125-01-m1-records-and-m2.md
    e0f08199567641f47eba567ac0653bfc8f1ed9315b3ddfca8074d535b294cb8e docs/decisions/DEC-20261123-01-madv-surface-admission-records-and-m1.md
    5cd930a3f2dbb8f3a85c63cfba5ed95f8088418ee132e89872d57e63fad75666 docs/decisions/DEC-20261123-01-addendum-1-environment-values-in-logs.md
    f524cb055c363c57dbcaf25dc037645989d453a942f3ce120c7083735e6cc52c docs/decisions/DEC-20261123-01-addendum-2-pty-echo.md
    b7ff8171407289c4b4db9be9c76dfa049fdd8b0fe4f80076613f9aa6b48e43f7 docs/decisions/DEC-20261123-01-addendum-3-first-verdict.md
    d373235e424bd7fbe4c1c5b1c5f4954eb1b02165db4e1365d9cfa1533aa93b29 docs/decisions/DEC-20261108-04-phase-3b-standing-commission.md
    90e2f541fd0a232390ca0554067a2de8b37f15c933016eafe40ebde2cd2eff17 docs/decisions/DEC-20261108-04-addendum-1-corrections.md
    319ba65b340696d66a655e21f648fed742a9c38bcbb1d876776abc27a27a9738 docs/decisions/DEC-20261108-01-phase-3b-approval.md
    572f0d4ad9d901994f39884c456c67b3449504da192b06b6f6ba975ef1169866 docs/decisions/DEC-20261102-01-phase-3a-carried-items.md
    1022b96143b0e5f27c5c3b755657267c111498edd292bea7c264bb2d090df168 docs/decisions/DEC-20261022-01-tasks-24-25-execution-authorization.md
    fa0d114dbe3a37db38a7538e9a5c33da42755a47250d7ae4069233043c6ac85e docs/decisions/DEC-20261024-01-separation-pin-rule.md
    3151cb9e178e918f0c07f5a4eb9931fa9d529debedf0ad4d91f5999844883da7 docs/decisions/DEC-20261112-02-model-record.md
    38ec4066f5c9487547befc81e00b80b69126d9140f1e66c0a8dcb35e5fe815ef docs/decisions/DEC-20261108-02-phase-3b-builder-qualification.md
    e04b54065b0f0bb465b2d14e14a39f3b31f9cb34a874f6f8210a7d7e74a8c1c1 docs/decisions/DEC-20261108-03-addendum-2-codex-harness.md
    f2a0ef1063379902935760d9517b68d532cabf6e24699cdebb789681f78ce15e docs/decisions/DEC-20261108-03-addendum-3-image-tool.md
    e817470aea6be2c176d4ae75856fd793ef982bd28c9eb793df9c9038a5c1dfbc docs/decisions/DEC-20261108-03-addendum-4-sandbox-halt.md
    e86e94a62c7067e4656114afe1713c1478814ffe446d1ffcc8b788accfc3ff3d docs/decisions/DEC-20261108-03-addendum-5-own-work.md
    24cef0ed5c968aa80ada586e473526d0f4f0b1de1331eba1d5a35051b1254ac9 docs/decisions/DEC-20261108-03-addendum-6-names-in-text.md
    d90d48718bc4ea6056af6f011f797a78eddcfd14e7111f15f823085c4388bca0 docs/decisions/DEC-20261108-03-addendum-10-second-verdict.md
    e2d28cbd12485e9025c928403eb7beead9552ee378b023ddf5bc9e18febe00df docs/decisions/DEC-20261108-03-addendum-11-governed-build.md
    829248f1e2557ddbcfd33d6456f7056bfce73a008791cb88caa9660a5d979d29 docs/decisions/DEC-20261112-03-addendum-2-gate-repeat.md
    10cdc674ce746568c963aa2c5c34c95a69d9960ea469438b044bfb5fe4b9e9de docs/decisions/DEC-20261108-03-phase-3b-h1.md
    41e27eafc24a2eef238c080d1374b90fbe22d609f4ef5cbb66e07cccb5b347a5 docs/decisions/DEC-20261113-01-h2-records-and-merge.md
    04342fa77200737b676e51c6523b9813665b3303150309025be40178d9699550 docs/decisions/DEC-20261102-02-hardening-builds.md
    6f8f705fb9ea998a4029a240560c40cafb57ebe569494c53fee52d0d82db7c04 docs/decisions/DEC-20261028-01-m22-checkpoint-closure.md
    bafa95f9835c0d14d633ec882234b247ac3ff6841452a28d20332520f41a7ac5 docs/decisions/DEC-20261023-01-standing-build-rules.md
    249e80e8e76c2168495353128569b63eff7a7d1bd321fc26156b749a4a8a9cf7 docs/decisions/DEC-20261013-03-tests-4-6-ruling.md
    011fb63332bd6c85bec4f9a9ec8a52e6805230dda690519a7406afcd371528c5 docs/decisions/DEC-20261104-02-hardening-f-and-task58.md
    6bffc2c18927b90f4b5042f312947e5d39853ca53404a58a51b4602eb45652b8 docs/decisions/DEC-20261114-01-madv-surface-release.md
    5d8bd4a446d8b3120bddbc34dc11a5fdf83e3a07d9efcd04fbd7b8efdad8d22b docs/decisions/DEC-20261115-02-phase-3b-m0.md
    24f76dbb631d6058e81ccff93d3c9fecb11521b5a876c687ec0da1ee0f9e0a23 docs/decisions/DEC-20261115-02-addendum-3-phase-1-record-check.md
    a48bf5457bf17cf5d554e541c5bb3609efacf6ad170ad6e56950b829a4269ccc docs/superpowers/plans/2026-09-19-phase-3b-live-tui-integration.md
    da8f4c8c35f617898368b340d710188686c9dc9faf2b23c4a6b284c1bb4d93fc docs/superpowers/specs/2026-09-19-phase-3b-live-tui-integration-design.md
    472f3179c20f7f41c0e3feb5a65842bf3774cf6df01e8684a3ea86dcd811bce0 docs/superpowers/specs/2026-08-12-phase-3a-runtime-foundation-design.md
    0879ede2d3b07e137d1f3d5f75c131285277b44e61f1305d3d0d59da64f1dbca AGENTS.md

    2faefe54d7c9be2051bce621629203072515263d58bc69b31bd2fe927faedb01 apps/madbridge/test/pty-focus.test.tsx
    6d96ef306ae724f0f6a8e2979c1c89388b0a3c9e10ea99f1842be6387bd8c5b4 packages/protocol/src/adapter-registry.ts
    9210012a505848a7379ab7b9cf9d840f33197de58f85b23c359653760479c603 packages/protocol/src/lifecycle-events.ts
    f728e1e37b0e9907f21875b2396eb2e1025718295d9bcfed7b61216ba1271854 packages/supervisor/src/build.ts
    a4456b4e2133404912b477ccf0196e4cfa41aed132f117d5ef85d4a25ce99830 bun.lock
    a4456b4e2133404912b477ccf0196e4cfa41aed132f117d5ef85d4a25ce99830  tui/bun.lock

### Cited base code

Line numbers below are from the binding base. A gap between excerpts of the same file is marked explicitly. Files begin with their paths. The architecture test mentions NOCONN in both its entry-point test and helper regressions.

    apps/madbridge/src/tui/keybindings.ts:36: export const DEFAULT_KEYBINDINGS: readonly KeyBinding[] = [
    apps/madbridge/src/tui/keybindings.ts:37:   { key: "alt+1", action: "seat-builder" },
    apps/madbridge/src/tui/keybindings.ts:38:   { key: "alt+2", action: "seat-architect" },
    apps/madbridge/src/tui/keybindings.ts:39:   { key: "alt+3", action: "seat-operator" },
    apps/madbridge/src/tui/keybindings.ts:40:   { key: "alt+4", action: "focus-antigravity" },
    apps/madbridge/src/tui/keybindings.ts:41:   { key: "alt+5", action: "focus-events" },
    apps/madbridge/src/tui/keybindings.ts:42:   { key: "alt+y", action: "accept-approval" },
    apps/madbridge/src/tui/keybindings.ts:43:   { key: "alt+n", action: "reject-approval" },
    apps/madbridge/src/tui/keybindings.ts:44:   { key: "ctrl+p", action: "open-model-picker" },
    apps/madbridge/src/tui/keybindings.ts:45:   { key: "alt+q", action: "quit" },
    apps/madbridge/src/tui/keybindings.ts:46: ] as const;
    (lines omitted)
    apps/madbridge/src/tui/keyboard-router.ts:77: /**
    apps/madbridge/src/tui/keyboard-router.ts:78:  * Validate that an approval can be resolved. Returns the matching
    apps/madbridge/src/tui/keyboard-router.ts:79:  * PendingApproval if resolution is allowed, or null if it must fail closed.
    apps/madbridge/src/tui/keyboard-router.ts:80:  *
    apps/madbridge/src/tui/keyboard-router.ts:81:  * ALL of these conditions must hold:
    apps/madbridge/src/tui/keyboard-router.ts:82:  * 1. showApprovalDialog === true
    apps/madbridge/src/tui/keyboard-router.ts:83:  * 2. displayedApprovalId !== null
    apps/madbridge/src/tui/keyboard-router.ts:84:  * 3. focus === "governance" (Claude, madv-surface, Events are ALL inert)
    apps/madbridge/src/tui/keyboard-router.ts:85:  * 4. No incident/interruption has precedence (fail closed when
    apps/madbridge/src/tui/keyboard-router.ts:86:  *    snapshot.sessionState === "interrupted" or snapshot.incident !== null)
    apps/madbridge/src/tui/keyboard-router.ts:87:  * 5. The stored approval ID still exists in the snapshot's pendingApprovals
    apps/madbridge/src/tui/keyboard-router.ts:88:  * 6. approval.colorState.kind === "pending" (expired/approved/rejected are inert)
    apps/madbridge/src/tui/keyboard-router.ts:89:  * 7. The approval ID is NOT in resolvedApprovalIds (no duplicate submission)
    apps/madbridge/src/tui/keyboard-router.ts:90:  */
    apps/madbridge/src/tui/keyboard-router.ts:91: export function validateApprovalResolution(
    apps/madbridge/src/tui/keyboard-router.ts:92:   state: KeyboardRouterState,
    apps/madbridge/src/tui/keyboard-router.ts:93:   snapshot: BrokerSnapshot | null,
    apps/madbridge/src/tui/keyboard-router.ts:94: ): PendingApproval | null {
    apps/madbridge/src/tui/keyboard-router.ts:95:   // 1. Dialog must be visible
    apps/madbridge/src/tui/keyboard-router.ts:96:   if (!state.showApprovalDialog) return null;
    apps/madbridge/src/tui/keyboard-router.ts:97:
    apps/madbridge/src/tui/keyboard-router.ts:98:   // 2. Must be bound to a stored approval ID
    apps/madbridge/src/tui/keyboard-router.ts:99:   if (state.displayedApprovalId === null) return null;
    apps/madbridge/src/tui/keyboard-router.ts:100:
    apps/madbridge/src/tui/keyboard-router.ts:101:   // 3. Only governance focus authorizes — Claude, madv-surface, Events
    apps/madbridge/src/tui/keyboard-router.ts:102:   // are ALL inert even if the dialog is somehow visible.
    apps/madbridge/src/tui/keyboard-router.ts:103:   if (state.focus !== "governance") return null;
    apps/madbridge/src/tui/keyboard-router.ts:104:
    apps/madbridge/src/tui/keyboard-router.ts:105:   // 4. Incident/interruption precedence — fail closed. A hidden decision
    apps/madbridge/src/tui/keyboard-router.ts:106:   // must never be accepted behind the incident surface. Both keyboard
    apps/madbridge/src/tui/keyboard-router.ts:107:   // resolution and any shared component resolution callback inherit this
    apps/madbridge/src/tui/keyboard-router.ts:108:   // guard because they all call this single function.
    apps/madbridge/src/tui/keyboard-router.ts:109:   if (snapshot?.sessionState === "interrupted") return null;
    apps/madbridge/src/tui/keyboard-router.ts:110:   if (snapshot?.incident) return null;
    apps/madbridge/src/tui/keyboard-router.ts:111:
    apps/madbridge/src/tui/keyboard-router.ts:112:   // 5. The stored approval must still exist in the pending array.
    apps/madbridge/src/tui/keyboard-router.ts:113:   // If it's been removed, resolution emits nothing.
    apps/madbridge/src/tui/keyboard-router.ts:114:   const pending = snapshot?.pendingApprovals?.find(
    apps/madbridge/src/tui/keyboard-router.ts:115:     (a: PendingApproval) => a.id === state.displayedApprovalId,
    apps/madbridge/src/tui/keyboard-router.ts:116:   );
    apps/madbridge/src/tui/keyboard-router.ts:117:   if (!pending) return null;
    apps/madbridge/src/tui/keyboard-router.ts:118:
    apps/madbridge/src/tui/keyboard-router.ts:119:   // 6. The approval must still be in "pending" state — not expired,
    apps/madbridge/src/tui/keyboard-router.ts:120:   // approved, or rejected.
    apps/madbridge/src/tui/keyboard-router.ts:121:   if (pending.colorState.kind !== "pending") return null;
    apps/madbridge/src/tui/keyboard-router.ts:122:
    apps/madbridge/src/tui/keyboard-router.ts:123:   // 7. Prevent duplicate submission — if this ID was already submitted,
    apps/madbridge/src/tui/keyboard-router.ts:124:   // it must remain non-resolvable.
    apps/madbridge/src/tui/keyboard-router.ts:125:   if (state.resolvedApprovalIds.has(pending.id)) return null;
    apps/madbridge/src/tui/keyboard-router.ts:126:
    apps/madbridge/src/tui/keyboard-router.ts:127:   return pending;
    apps/madbridge/src/tui/keyboard-router.ts:128: }
    (lines omitted)
    apps/madbridge/src/tui/keyboard-router.ts:177:       case "accept-approval":
    apps/madbridge/src/tui/keyboard-router.ts:178:       case "reject-approval": {
    apps/madbridge/src/tui/keyboard-router.ts:179:         const pending = validateApprovalResolution(state, snapshot);
    apps/madbridge/src/tui/keyboard-router.ts:180:         if (!pending) {
    apps/madbridge/src/tui/keyboard-router.ts:181:           // If the stored approval is gone, close the dialog safely.
    apps/madbridge/src/tui/keyboard-router.ts:182:           if (state.showApprovalDialog && state.displayedApprovalId !== null) {
    apps/madbridge/src/tui/keyboard-router.ts:183:             const stillExists = snapshot?.pendingApprovals?.find(
    apps/madbridge/src/tui/keyboard-router.ts:184:               (a: PendingApproval) => a.id === state.displayedApprovalId,
    apps/madbridge/src/tui/keyboard-router.ts:185:             );
    apps/madbridge/src/tui/keyboard-router.ts:186:             if (!stillExists) {
    apps/madbridge/src/tui/keyboard-router.ts:187:               callbacks.onShowApprovalDialog(false, null);
    apps/madbridge/src/tui/keyboard-router.ts:188:               return {
    apps/madbridge/src/tui/keyboard-router.ts:189:                 ...state,
    apps/madbridge/src/tui/keyboard-router.ts:190:                 showApprovalDialog: false,
    apps/madbridge/src/tui/keyboard-router.ts:191:                 displayedApprovalId: null,
    apps/madbridge/src/tui/keyboard-router.ts:192:               };
    apps/madbridge/src/tui/keyboard-router.ts:193:             }
    apps/madbridge/src/tui/keyboard-router.ts:194:           }
    apps/madbridge/src/tui/keyboard-router.ts:195:           return state; // inert
    apps/madbridge/src/tui/keyboard-router.ts:196:         }
    apps/madbridge/src/tui/keyboard-router.ts:197:
    apps/madbridge/src/tui/keyboard-router.ts:198:         // Resolve ONLY the displayed approval and mark it as resolved
    apps/madbridge/src/tui/keyboard-router.ts:199:         // to prevent duplicate submission.
    apps/madbridge/src/tui/keyboard-router.ts:200:         callbacks.onApprovalResolve({
    apps/madbridge/src/tui/keyboard-router.ts:201:           taskId: pending.taskId,
    apps/madbridge/src/tui/keyboard-router.ts:202:           actor: pending.actor,
    apps/madbridge/src/tui/keyboard-router.ts:203:           scope: pending.scope,
    apps/madbridge/src/tui/keyboard-router.ts:204:           repositoryFingerprint: pending.repositoryFingerprint,
    apps/madbridge/src/tui/keyboard-router.ts:205:           timestamp: new Date().toISOString(),
    apps/madbridge/src/tui/keyboard-router.ts:206:           resolution: action === "accept-approval" ? "accept" : "reject",
    apps/madbridge/src/tui/keyboard-router.ts:207:         });
    apps/madbridge/src/tui/keyboard-router.ts:208:
    apps/madbridge/src/tui/keyboard-router.ts:209:         const newResolved = new Set(state.resolvedApprovalIds);
    apps/madbridge/src/tui/keyboard-router.ts:210:         newResolved.add(pending.id);
    apps/madbridge/src/tui/keyboard-router.ts:211:
    apps/madbridge/src/tui/keyboard-router.ts:212:         callbacks.onShowApprovalDialog(false, null);
    apps/madbridge/src/tui/keyboard-router.ts:213:         return {
    apps/madbridge/src/tui/keyboard-router.ts:214:           ...state,
    apps/madbridge/src/tui/keyboard-router.ts:215:           showApprovalDialog: false,
    apps/madbridge/src/tui/keyboard-router.ts:216:           displayedApprovalId: null,
    apps/madbridge/src/tui/keyboard-router.ts:217:           resolvedApprovalIds: newResolved,
    apps/madbridge/src/tui/keyboard-router.ts:218:         };
    apps/madbridge/src/tui/keyboard-router.ts:219:       }
    (lines omitted)
    apps/madbridge/src/tui/keyboard-router.ts:257:   // ─── Not a global action — pass through to PTY ───
    apps/madbridge/src/tui/keyboard-router.ts:258:   const ptyData = resolvePtySequence(sequence, name, keyStr);
    apps/madbridge/src/tui/keyboard-router.ts:259:   if (ptyData !== null) {
    apps/madbridge/src/tui/keyboard-router.ts:260:     callbacks.onPtyWrite(ptyData);
    apps/madbridge/src/tui/keyboard-router.ts:261:   }
    apps/madbridge/src/tui/keyboard-router.ts:262:   return state;
    (lines omitted)
    apps/madbridge/src/tui/App.tsx:119: export type PaneClient = Pick<BrokerClient, "output" | "getSnapshot" | "request"> & {
    apps/madbridge/src/tui/App.tsx:120:   subscribe(listener: (snapshot: BrokerSnapshot) => void): () => void;
    apps/madbridge/src/tui/App.tsx:121: };
    apps/madbridge/src/tui/App.tsx:122:
    apps/madbridge/src/tui/App.tsx:123: interface AppProps {
    apps/madbridge/src/tui/App.tsx:124:   /** Client and its externally bound projection subscription. */
    apps/madbridge/src/tui/App.tsx:125:   client?: PaneClient;
    apps/madbridge/src/tui/App.tsx:126:   /** External subscribe function to receive immutable broker snapshots. */
    apps/madbridge/src/tui/App.tsx:127:   subscribe?: (listener: (snapshot: BrokerSnapshot) => void) => () => void;
    apps/madbridge/src/tui/App.tsx:128:   /** PTY write callback — bytes go to the focused PTY. */
    apps/madbridge/src/tui/App.tsx:129:   onPtyWrite?: (data: string) => void;
    apps/madbridge/src/tui/App.tsx:130:   /** Approval resolution callback — sends typed event to broker. */
    apps/madbridge/src/tui/App.tsx:131:   onApprovalResolve?: (event: ApprovalRequestEvent) => void;
    apps/madbridge/src/tui/App.tsx:132:   /** Quit callback. */
    apps/madbridge/src/tui/App.tsx:133:   onQuit?: () => void;
    apps/madbridge/src/tui/App.tsx:134:   /** Fixture mode — permanently labels the view as fixture data. */
    apps/madbridge/src/tui/App.tsx:135:   fixture?: boolean;
    apps/madbridge/src/tui/App.tsx:136:   /** OMP catalog loader override (tests inject a deterministic stub; the
    apps/madbridge/src/tui/App.tsx:137:    * production default shells out to the public `omp models ls --json`
    apps/madbridge/src/tui/App.tsx:138:    * CLI once at mount). LOCAL UI data only. */
    apps/madbridge/src/tui/App.tsx:139:   catalogLoader?: typeof loadOmpCatalog;
    apps/madbridge/src/tui/App.tsx:140: }
    (lines omitted)
    apps/madbridge/src/tui/App.tsx:182:   const handlePtyWrite = useCallback((data: string) => {
    apps/madbridge/src/tui/App.tsx:183:     if (!client) { onPtyWrite?.(data); return; }
    apps/madbridge/src/tui/App.tsx:184:     const focus = uiRef.current.focus;
    apps/madbridge/src/tui/App.tsx:185:     if (focus === "claude") claudeLine?.edit(data);
    apps/madbridge/src/tui/App.tsx:186:     if (focus === "madv-surface") secondLine?.edit(data);
    apps/madbridge/src/tui/App.tsx:187:   }, [client, onPtyWrite, claudeLine, secondLine]);
    (lines omitted)
    apps/madbridge/src/tui/App.tsx:200:   const handleSeatSelect = useCallback((seat: SeatId) => {
    apps/madbridge/src/tui/App.tsx:201:     dispatchSync({ type: "seat", seat });
    apps/madbridge/src/tui/App.tsx:202:   }, [dispatchSync]);
    (lines omitted)
    apps/madbridge/src/tui/App.tsx:221:   const handleModelPickerConfirm = useCallback(() => {
    apps/madbridge/src/tui/App.tsx:222:     // The modal closes on Return in EVERY catalog state — the router's
    apps/madbridge/src/tui/App.tsx:223:     // contract is "Return confirms and closes", and App owns the UI state.
    apps/madbridge/src/tui/App.tsx:224:     // Pinning only happens when a model is actually available to pin.
    apps/madbridge/src/tui/App.tsx:225:     dispatchSync({ type: "show-model-picker", show: false });
    apps/madbridge/src/tui/App.tsx:226:     const { catalog, pickerIndex } = seatStateRef.current;
    apps/madbridge/src/tui/App.tsx:227:     if (catalog.status !== "ok") return; // honest no-op — nothing to pin
    apps/madbridge/src/tui/App.tsx:228:     const model = catalog.models[pickerIndex];
    apps/madbridge/src/tui/App.tsx:229:     if (!model) return;
    apps/madbridge/src/tui/App.tsx:230:     seatStateRef.current.pinModel(uiRef.current.seat, model.selector);
    apps/madbridge/src/tui/App.tsx:231:   }, [dispatchSync]);
    apps/madbridge/src/tui/App.tsx:232:
    apps/madbridge/src/tui/App.tsx:233:   const handleApprovalResolve = useCallback((event: ApprovalRequestEvent) => {
    apps/madbridge/src/tui/App.tsx:234:     onApprovalResolve?.(event);
    apps/madbridge/src/tui/App.tsx:235:   }, [onApprovalResolve]);
    (lines omitted)
    apps/madbridge/src/tui/App.tsx:264:   useEffect(() => {
    apps/madbridge/src/tui/App.tsx:265:     const currentResolved = uiRef.current.resolvedApprovalIds;
    apps/madbridge/src/tui/App.tsx:266:
    apps/madbridge/src/tui/App.tsx:267:     // If no incident is active, bind to the first unresolved pending approval.
    apps/madbridge/src/tui/App.tsx:268:     if (!incidentActive(state) && !ui.showApprovalDialog) {
    apps/madbridge/src/tui/App.tsx:269:       const firstPending = state?.pendingApprovals?.find(
    apps/madbridge/src/tui/App.tsx:270:         (a: PendingApproval) =>
    apps/madbridge/src/tui/App.tsx:271:           a.colorState.kind === "pending" &&
    apps/madbridge/src/tui/App.tsx:272:           !currentResolved.has(a.id),
    apps/madbridge/src/tui/App.tsx:273:       );
    apps/madbridge/src/tui/App.tsx:274:       if (firstPending) {
    apps/madbridge/src/tui/App.tsx:275:         dispatchSync({ type: "show-approval", show: true, approvalId: firstPending.id });
    apps/madbridge/src/tui/App.tsx:276:       }
    apps/madbridge/src/tui/App.tsx:277:     }
    apps/madbridge/src/tui/App.tsx:278:
    apps/madbridge/src/tui/App.tsx:279:     // If the displayed approval disappears, expires, changes state, or
    apps/madbridge/src/tui/App.tsx:280:     // becomes locally resolved, close/unarm the surface safely. Never
    apps/madbridge/src/tui/App.tsx:281:     // substitute another approval during the same key action.
    apps/madbridge/src/tui/App.tsx:282:     if (ui.showApprovalDialog && ui.displayedApprovalId !== null) {
    apps/madbridge/src/tui/App.tsx:283:       const stillPending = state?.pendingApprovals?.find(
    apps/madbridge/src/tui/App.tsx:284:         (a: PendingApproval) => a.id === ui.displayedApprovalId,
    apps/madbridge/src/tui/App.tsx:285:       );
    apps/madbridge/src/tui/App.tsx:286:       if (!stillPending || stillPending.colorState.kind !== "pending" || currentResolved.has(stillPending.id)) {
    apps/madbridge/src/tui/App.tsx:287:         dispatchSync({ type: "show-approval", show: false, approvalId: null });
    apps/madbridge/src/tui/App.tsx:288:       }
    apps/madbridge/src/tui/App.tsx:289:     }
    apps/madbridge/src/tui/App.tsx:290:
    apps/madbridge/src/tui/App.tsx:291:     // If an incident arrives, close the decision surface — IncidentBand
    apps/madbridge/src/tui/App.tsx:292:     // takes precedence. The displayed approval remains in the snapshot's
    apps/madbridge/src/tui/App.tsx:293:     // pending array (represented by the StatusBar pending count) but the
    apps/madbridge/src/tui/App.tsx:294:     // decision surface is unarmed.
    apps/madbridge/src/tui/App.tsx:295:     if (incidentActive(state) && ui.showApprovalDialog) {
    apps/madbridge/src/tui/App.tsx:296:       dispatchSync({ type: "show-approval", show: false, approvalId: null });
    apps/madbridge/src/tui/App.tsx:297:     }
    apps/madbridge/src/tui/App.tsx:298:   }, [ui.focus, ui.showApprovalDialog, ui.displayedApprovalId, ui.resolvedApprovalIds, state, dispatchSync]);
    (lines omitted)
    apps/madbridge/src/tui/App.tsx:335:         onApprovalResolve: (event) => {
    apps/madbridge/src/tui/App.tsx:336:           handleApprovalResolve(event);
    apps/madbridge/src/tui/App.tsx:337:           // Mark the approval as resolved to prevent duplicate submission.
    apps/madbridge/src/tui/App.tsx:338:           if (uiRef.current.displayedApprovalId) {
    apps/madbridge/src/tui/App.tsx:339:             dispatchSync({ type: "add-resolved", id: uiRef.current.displayedApprovalId });
    apps/madbridge/src/tui/App.tsx:340:           }
    apps/madbridge/src/tui/App.tsx:341:         },
    (lines omitted)
    apps/madbridge/src/tui/App.tsx:386:   const decisionVisible =
    apps/madbridge/src/tui/App.tsx:387:     !incident &&
    apps/madbridge/src/tui/App.tsx:388:     ui.showApprovalDialog &&
    apps/madbridge/src/tui/App.tsx:389:     pendingApproval !== null &&
    apps/madbridge/src/tui/App.tsx:390:     pendingApproval.colorState.kind === "pending" &&
    apps/madbridge/src/tui/App.tsx:391:     !ui.resolvedApprovalIds.has(pendingApproval.id);
    apps/madbridge/src/tui/App.tsx:392:
    apps/madbridge/src/tui/App.tsx:393:   // Compute position: 1-based index among unresolved pending approvals.
    apps/madbridge/src/tui/App.tsx:394:   const unresolvedPending = state?.pendingApprovals?.filter(
    apps/madbridge/src/tui/App.tsx:395:     (a) => a.colorState.kind === "pending" && !ui.resolvedApprovalIds.has(a.id),
    apps/madbridge/src/tui/App.tsx:396:   ) ?? [];
    apps/madbridge/src/tui/App.tsx:397:   const decisionPosition = pendingApproval
    apps/madbridge/src/tui/App.tsx:398:     ? unresolvedPending.findIndex((a) => a.id === pendingApproval.id) + 1
    apps/madbridge/src/tui/App.tsx:399:     : 1;
    apps/madbridge/src/tui/App.tsx:400:
    apps/madbridge/src/tui/App.tsx:401:   // Armed = Governance focused + no incident + approval is pending + bound.
    apps/madbridge/src/tui/App.tsx:402:   const decisionArmed = decisionVisible && governanceFocused && !incident;
    (lines omitted)
    apps/madbridge/src/tui/App.tsx:443:             {governanceFocused && (
    apps/madbridge/src/tui/App.tsx:444:               <GovernancePane active={true} state={state} />
    apps/madbridge/src/tui/App.tsx:445:             )}
    apps/madbridge/src/tui/App.tsx:446:             {eventsFocused && (
    apps/madbridge/src/tui/App.tsx:447:               <EventLog entries={state?.eventLog ?? []} />
    apps/madbridge/src/tui/App.tsx:448:             )}
    (lines omitted)
    apps/madbridge/src/tui/App.tsx:484:             {governanceFocused && (
    apps/madbridge/src/tui/App.tsx:485:               <GovernancePane active={true} state={state} />
    apps/madbridge/src/tui/App.tsx:486:             )}
    apps/madbridge/src/tui/App.tsx:487:             {eventsFocused && (
    apps/madbridge/src/tui/App.tsx:488:               <EventLog entries={state?.eventLog ?? []} />
    apps/madbridge/src/tui/App.tsx:489:             )}
    (lines omitted)
    apps/madbridge/src/tui/panes/GovernancePane.tsx:27: export interface GovernancePaneProps {
    apps/madbridge/src/tui/panes/GovernancePane.tsx:28:   active: boolean;
    apps/madbridge/src/tui/panes/GovernancePane.tsx:29:   state: BrokerSnapshot | null;
    apps/madbridge/src/tui/panes/GovernancePane.tsx:30: }
    (lines omitted)
    apps/madbridge/src/tui/panes/GovernancePane.tsx:51:   if (!state || !state.connected) {
    apps/madbridge/src/tui/panes/GovernancePane.tsx:52:     return (
    apps/madbridge/src/tui/panes/GovernancePane.tsx:53:       <box flexGrow={1} flexDirection="column" borderStyle="single" borderColor={active ? POSEIDON.accent : POSEIDON.uiBorder} overflow="hidden">
    apps/madbridge/src/tui/panes/GovernancePane.tsx:54:         <text>{fit(state?.connected === null ? "GOVERNANCE | UNKNOWN" : "GOVERNANCE | NOT CONNECTED")}</text>
    apps/madbridge/src/tui/panes/GovernancePane.tsx:55:         {state?.connected === false && <text>{fit("Writer / Token / Ownership: " + livenessWord(state))}</text>}
    apps/madbridge/src/tui/panes/GovernancePane.tsx:56:         <text>{fit("No current permissions, verification, or review.")}</text>
    apps/madbridge/src/tui/panes/GovernancePane.tsx:57:       </box>
    apps/madbridge/src/tui/panes/GovernancePane.tsx:58:     );
    apps/madbridge/src/tui/panes/GovernancePane.tsx:59:   }
    (lines omitted)
    apps/madbridge/src/tui/live/line-buffer.ts:57:     try {
    apps/madbridge/src/tui/live/line-buffer.ts:58:       const snapshot = await this.client.getSnapshot();
    apps/madbridge/src/tui/live/line-buffer.ts:59:       if ("size" in action && !action.focused()) return;
    apps/madbridge/src/tui/live/line-buffer.ts:60:       const execution = snapshot.executions?.find(entry => entry.identity.surface === this.surface);
    apps/madbridge/src/tui/live/line-buffer.ts:61:       const id = execution?.identity.execution_id;
    apps/madbridge/src/tui/live/line-buffer.ts:62:       if (!id) { this.show("EXECUTION NOT FOUND"); return; }
    apps/madbridge/src/tui/live/line-buffer.ts:63:       if ("size" in action && snapshot.activeWriterExecutionId !== id) return;
    apps/madbridge/src/tui/live/line-buffer.ts:64:       if (snapshot.connected !== true) { this.show(snapshot.connected === false ? "STREAM ENDED" : "NO CONNECTION"); return; }
    apps/madbridge/src/tui/live/line-buffer.ts:65:       if (snapshot.fencingToken === null) { this.show("NO TOKEN"); return; }
    (lines omitted)
    apps/madbridge/src/tui/live/line-buffer.ts:78:       order = ++this.latest;
    apps/madbridge/src/tui/live/line-buffer.ts:79:       const result = await this.client.request(command);
    apps/madbridge/src/tui/live/line-buffer.ts:80:       if (order === this.latest) this.show(result.ok ? "" : result.error.replaceAll("_", " ").toUpperCase());
    apps/madbridge/src/tui/live/line-buffer.ts:81:     } catch {
    apps/madbridge/src/tui/live/line-buffer.ts:82:       if (order === undefined || order === this.latest) this.show("HOST UNAVAILABLE");
    apps/madbridge/src/tui/live/line-buffer.ts:83:     }
    (lines omitted)
    apps/madbridge/src/tui/live/retention.ts:26:   append(bytes: Uint8Array): void {
    apps/madbridge/src/tui/live/retention.ts:27:     const start = this.receivedBytes;
    apps/madbridge/src/tui/live/retention.ts:28:     for (let i = 0; i < bytes.length; i++) {
    apps/madbridge/src/tui/live/retention.ts:29:       const byte = bytes[i];
    apps/madbridge/src/tui/live/retention.ts:30:       if (this.nextStartsLine && !(this.previousCR && byte === 10)) {
    apps/madbridge/src/tui/live/retention.ts:31:         this.starts[this.lineCount % MAX_PANE_LINES] = start + i;
    apps/madbridge/src/tui/live/retention.ts:32:         this.lineCount++;
    apps/madbridge/src/tui/live/retention.ts:33:       }
    apps/madbridge/src/tui/live/retention.ts:34:       this.previousCR = byte === 13;
    apps/madbridge/src/tui/live/retention.ts:35:       this.nextStartsLine = this.previousCR || byte === 10;
    apps/madbridge/src/tui/live/retention.ts:36:     }
    (lines omitted)
    apps/madbridge/src/tui/live/composition.ts:43: async function closeActive(state: PartialBuildState): Promise<void> {
    apps/madbridge/src/tui/live/composition.ts:44:   const phase = (await state.client!.getSnapshot()).phase;
    apps/madbridge/src/tui/live/composition.ts:45:   if (phase === "active" || phase === "paused") await state.broker!.founderClose(crypto.randomUUID());
    apps/madbridge/src/tui/live/composition.ts:46:   for (const host of state.hosts) {
    apps/madbridge/src/tui/live/composition.ts:47:     for await (const _ of host.handle.facts()) { /* Wait for host exit before releasing the ledger. */ }
    apps/madbridge/src/tui/live/composition.ts:48:   }
    apps/madbridge/src/tui/live/composition.ts:49:   for (const adapter of state.adapters) await adapter.disconnect();
    apps/madbridge/src/tui/live/composition.ts:50:   await state.client!.close();
    apps/madbridge/src/tui/live/composition.ts:51:   state.ledger!.close();
    apps/madbridge/src/tui/live/composition.ts:52: }
    (lines omitted)
    apps/madbridge/src/tui/live/composition.ts:57:   let envelope: TaskEnvelopeV1;
    apps/madbridge/src/tui/live/composition.ts:58:   try { envelope = parseTaskEnvelope(structuredClone({ ...start.envelope })); }
    apps/madbridge/src/tui/live/composition.ts:59:   catch { return failed("preflight", "envelope_invalid"); }
    (lines omitted)
    apps/madbridge/src/tui/live/composition.ts:74:     if (!built.ok) {
    apps/madbridge/src/tui/live/composition.ts:75:       await rollbackBuild(built.partialState);
    apps/madbridge/src/tui/live/composition.ts:76:       return failed(built.failedStep, built.detail);
    apps/madbridge/src/tui/live/composition.ts:77:     }
    (lines omitted)
    apps/madbridge/src/tui/main.tsx:42:     execution_id: "exec-madv-surface",
    (lines omitted)
    apps/madbridge/src/fixture/harness.ts:83:         actor: seq % 2 === 0 ? "exec-claude-code" : "exec-antigravity",
    (lines omitted)
    apps/madbridge/src/tui/components/EventLog.tsx:35:           <text fg={POSEIDON.lightText}>{entry.actor}</text>
    (lines omitted)
    apps/madbridge/src/tui/components/StatusBar.tsx:350: function describeOwner(state: BrokerSnapshot | null): string {
    apps/madbridge/src/tui/components/StatusBar.tsx:351:   if (!state) return "none";
    apps/madbridge/src/tui/components/StatusBar.tsx:352:   if (state.connected === false) return livenessWord(state);
    apps/madbridge/src/tui/components/StatusBar.tsx:353:   const o = state.ownershipState;
    apps/madbridge/src/tui/components/StatusBar.tsx:354:   const w = state.activeWriter;
    apps/madbridge/src/tui/components/StatusBar.tsx:355:   const tok = state.fencingToken;
    apps/madbridge/src/tui/components/StatusBar.tsx:356:   const suffix = tok === null ? " (token —)" : tok > 0 ? " #" + String(tok) : " (token none)";
    apps/madbridge/src/tui/components/StatusBar.tsx:357:   switch (o) {
    apps/madbridge/src/tui/components/StatusBar.tsx:358:     case null:
    apps/madbridge/src/tui/components/StatusBar.tsx:359:       return "UNKNOWN";
    apps/madbridge/src/tui/components/StatusBar.tsx:360:     case "free":
    apps/madbridge/src/tui/components/StatusBar.tsx:361:       return "free";
    apps/madbridge/src/tui/components/StatusBar.tsx:362:     case "owned":
    apps/madbridge/src/tui/components/StatusBar.tsx:363:       return (w ?? "unknown") + suffix;
    apps/madbridge/src/tui/components/StatusBar.tsx:364:     case "transfer-requested":
    apps/madbridge/src/tui/components/StatusBar.tsx:365:       return "transfer-req" + suffix;
    apps/madbridge/src/tui/components/StatusBar.tsx:366:     case "sender-released":
    apps/madbridge/src/tui/components/StatusBar.tsx:367:       return "released" + suffix;
    apps/madbridge/src/tui/components/StatusBar.tsx:368:     case "receiver-validating":
    apps/madbridge/src/tui/components/StatusBar.tsx:369:       return "validating";
    apps/madbridge/src/tui/components/StatusBar.tsx:370:     case "rejected":
    apps/madbridge/src/tui/components/StatusBar.tsx:371:       return "rejected";
    apps/madbridge/src/tui/components/StatusBar.tsx:372:   }
    apps/madbridge/src/tui/components/StatusBar.tsx:373: }
    (lines omitted)
    apps/madbridge/src/tui/components/agent-identity.ts:93: export function isActiveWriter(
    apps/madbridge/src/tui/components/agent-identity.ts:94:   state: BrokerSnapshot | null,
    apps/madbridge/src/tui/components/agent-identity.ts:95:   surface: AgentSurface,
    apps/madbridge/src/tui/components/agent-identity.ts:96: ): boolean {
    apps/madbridge/src/tui/components/agent-identity.ts:97:   if (!state) return false;
    apps/madbridge/src/tui/components/agent-identity.ts:98:   if (!state.connected) return false;
    apps/madbridge/src/tui/components/agent-identity.ts:99:   if (state.sessionState === "interrupted") return false;
    apps/madbridge/src/tui/components/agent-identity.ts:100:   if (state.incident !== null) return false;
    apps/madbridge/src/tui/components/agent-identity.ts:101:   const id = resolveIdentity(state, surface);
    apps/madbridge/src/tui/components/agent-identity.ts:102:   if (!id) return false;
    apps/madbridge/src/tui/components/agent-identity.ts:103:   return state.activeWriter === id.execution_id;
    apps/madbridge/src/tui/components/agent-identity.ts:104: }
    (lines omitted)
    apps/madbridge/src/tui/components/agent-identity.ts:128: export function livenessWord(state: BrokerSnapshot | null): string {
    apps/madbridge/src/tui/components/agent-identity.ts:129:   if (!state) return "STREAM ENDED";
    apps/madbridge/src/tui/components/agent-identity.ts:130:   if (state.connected === null) return "UNKNOWN";
    apps/madbridge/src/tui/components/agent-identity.ts:131:   if (!state.connected) return "STREAM ENDED";
    apps/madbridge/src/tui/components/agent-identity.ts:132:   if (state.sessionState === "interrupted") return "WRITING FROZEN";
    apps/madbridge/src/tui/components/agent-identity.ts:133:   if (state.incident !== null) return "WRITING FROZEN";
    apps/madbridge/src/tui/components/agent-identity.ts:134:   return "LIVE";
    apps/madbridge/src/tui/components/agent-identity.ts:135: }
    (lines omitted)
    apps/madbridge/src/commands/pause.ts:10: const HUMAN_LINE = "External control unavailable. Use the certified TUI governance controls.";
    (lines omitted)
    apps/madbridge/src/commands/resume.ts:10: const HUMAN_LINE = "External control unavailable. Use the certified TUI governance controls.";
    (lines omitted)
    apps/madbridge/src/commands/close.ts:11: const HUMAN_LINE =
    apps/madbridge/src/commands/close.ts:12:   "External control unavailable. Use the certified TUI governance controls. If the TUI is unresponsive during an incident, terminate the foreground supervisor process; supervisor exit terminates all governed children fail-closed.";
    (lines omitted)
    packages/broker/src/client.ts:50:   | {
    packages/broker/src/client.ts:51:       readonly kind: "approval_resolve";
    packages/broker/src/client.ts:52:       readonly commandId: string;
    packages/broker/src/client.ts:53:       readonly sessionId: string;
    packages/broker/src/client.ts:54:       readonly approvalId: string;
    packages/broker/src/client.ts:55:       readonly decision: "accept" | "reject";
    packages/broker/src/client.ts:56:     }
    packages/broker/src/client.ts:57:   | {
    packages/broker/src/client.ts:58:       readonly kind: "session_pause";
    packages/broker/src/client.ts:59:       readonly commandId: string;
    packages/broker/src/client.ts:60:       readonly sessionId: string;
    packages/broker/src/client.ts:61:       readonly reason: string;
    packages/broker/src/client.ts:62:     }
    packages/broker/src/client.ts:63:   | {
    packages/broker/src/client.ts:64:       readonly kind: "session_resume";
    packages/broker/src/client.ts:65:       readonly commandId: string;
    packages/broker/src/client.ts:66:       readonly sessionId: string;
    packages/broker/src/client.ts:67:     }
    packages/broker/src/client.ts:68:   | {
    packages/broker/src/client.ts:69:       readonly kind: "session_close";
    packages/broker/src/client.ts:70:       readonly commandId: string;
    packages/broker/src/client.ts:71:       readonly sessionId: string;
    packages/broker/src/client.ts:72:       readonly reason: string;
    packages/broker/src/client.ts:73:     };
    (lines omitted)
    packages/broker/src/client.ts:76: export type BrokerErrorCode =
    packages/broker/src/client.ts:77:   | "invalid_command"
    packages/broker/src/client.ts:78:   | "unauthorized"
    packages/broker/src/client.ts:79:   | "session_mismatch"
    packages/broker/src/client.ts:80:   | "execution_not_found"
    packages/broker/src/client.ts:81:   | "identity_mismatch"
    packages/broker/src/client.ts:82:   | "stale_fencing_token"
    packages/broker/src/client.ts:83:   | "session_not_writable"
    packages/broker/src/client.ts:84:   | "invalid_dimensions"
    packages/broker/src/client.ts:85:   | "approval_not_pending"
    packages/broker/src/client.ts:86:   | "incident_active"
    packages/broker/src/client.ts:87:   | "reconciliation_required"
    packages/broker/src/client.ts:88:   | "host_unavailable"
    packages/broker/src/client.ts:89:   | "ledger_write_failed"
    packages/broker/src/client.ts:90:   | "invariant_failure";
    (lines omitted)
    packages/broker/src/command-legality.ts:164:   // Predicate 5 — active-writer identity. pty_input and pty_resize ONLY.
    packages/broker/src/command-legality.ts:165:   // pty_terminate is never gated here (mechanical fail-closed teardown must
    packages/broker/src/command-legality.ts:166:   // not be blockable by a non-writer). A current positive fencing token is
    packages/broker/src/command-legality.ts:167:   // necessary but not sufficient: an execution that exists but is not the
    packages/broker/src/command-legality.ts:168:   // active writer is refused here, whatever token it presents. A null
    packages/broker/src/command-legality.ts:169:   // activeWriterExecutionId fails this predicate for writer-only commands.
    packages/broker/src/command-legality.ts:170:   if (WRITER_ONLY_COMMAND_KINDS.has(kind)) {
    packages/broker/src/command-legality.ts:171:     const executionId = (command as { readonly executionId: string }).executionId;
    packages/broker/src/command-legality.ts:172:     if (snapshot.activeWriterExecutionId === null || executionId !== snapshot.activeWriterExecutionId) {
    packages/broker/src/command-legality.ts:173:       return { ok: false, error: "unauthorized", detail: "execution is not the active writer" };
    packages/broker/src/command-legality.ts:174:     }
    packages/broker/src/command-legality.ts:175:   }
    packages/broker/src/command-legality.ts:176:
    packages/broker/src/command-legality.ts:177:   // Predicate 6 — phase / incident, the ten-row matrix. Reachable only past
    packages/broker/src/command-legality.ts:178:   // predicates 1-5.
    packages/broker/src/command-legality.ts:179:   const phase = snapshot.phase;
    packages/broker/src/command-legality.ts:180:   const incidentActive = snapshot.incident !== null;
    packages/broker/src/command-legality.ts:181:
    packages/broker/src/command-legality.ts:182:   switch (kind) {
    packages/broker/src/command-legality.ts:183:     case "pty_input":
    packages/broker/src/command-legality.ts:184:     case "pty_resize": {
    packages/broker/src/command-legality.ts:185:       // Listed order: non-active phase first, then active + incident, then
    packages/broker/src/command-legality.ts:186:       // clause A's readiness limb (reachable only in an otherwise-legal
    packages/broker/src/command-legality.ts:187:       // active + no-incident state). executionId is known present in
    packages/broker/src/command-legality.ts:188:       // snapshot.executions by predicate 4, and equal to activeWriterExecutionId
    packages/broker/src/command-legality.ts:189:       // by predicate 5, so the lookup below always finds a match.
    packages/broker/src/command-legality.ts:190:       if (phase !== "active") {
    packages/broker/src/command-legality.ts:191:         return { ok: false, error: "session_not_writable", detail: "session phase does not accept PTY input" };
    packages/broker/src/command-legality.ts:192:       }
    packages/broker/src/command-legality.ts:193:       if (incidentActive) {
    packages/broker/src/command-legality.ts:194:         return { ok: false, error: "incident_active", detail: "an incident is active" };
    packages/broker/src/command-legality.ts:195:       }
    packages/broker/src/command-legality.ts:196:       const executionId = (command as { readonly executionId: string }).executionId;
    packages/broker/src/command-legality.ts:197:       const targetExecution = snapshot.executions?.find(
    packages/broker/src/command-legality.ts:198:         (execution) => execution.identity.execution_id === executionId,
    packages/broker/src/command-legality.ts:199:       );
    packages/broker/src/command-legality.ts:200:       // Clause A / clause B stop: the target execution's state cannot be
    packages/broker/src/command-legality.ts:201:       // resolved for a writer-only command. Predicates 4 and 5 already
    packages/broker/src/command-legality.ts:202:       // guarantee a match exists when `executions` is non-null, so this branch
    packages/broker/src/command-legality.ts:203:       // is defensive code, not a loosening of the check — it never admits the
    packages/broker/src/command-legality.ts:204:       // command. It is also reachable when `executions` is `null`, which the
    packages/broker/src/command-legality.ts:205:       // optional chain above yields as `undefined`.
    packages/broker/src/command-legality.ts:206:       if (targetExecution === undefined) {
    packages/broker/src/command-legality.ts:207:         return { ok: false, error: "invariant_failure", detail: "target execution state cannot be resolved" };
    packages/broker/src/command-legality.ts:208:       }
    packages/broker/src/command-legality.ts:209:       if (targetExecution.state !== "ready") {
    packages/broker/src/command-legality.ts:210:         return { ok: false, error: "invariant_failure", detail: "target execution is not ready" };
    packages/broker/src/command-legality.ts:211:       }
    packages/broker/src/command-legality.ts:212:       break;
    (lines omitted)
    packages/broker/src/command-legality.ts:221:     case "approval_resolve":
    packages/broker/src/command-legality.ts:222:     case "session_pause":
    packages/broker/src/command-legality.ts:223:     case "session_close": {
    packages/broker/src/command-legality.ts:224:       // The four governance commands: incident test PRECEDES the phase test,
    packages/broker/src/command-legality.ts:225:       // because active + incident yields incident_active before a bare
    packages/broker/src/command-legality.ts:226:       // non-active check would otherwise fire.
    packages/broker/src/command-legality.ts:227:       if (phase === "active" && incidentActive) {
    packages/broker/src/command-legality.ts:228:         return { ok: false, error: "incident_active", detail: "an incident is active" };
    packages/broker/src/command-legality.ts:229:       }
    packages/broker/src/command-legality.ts:230:       if (phase !== "active") {
    packages/broker/src/command-legality.ts:231:         return { ok: false, error: "session_not_writable", detail: "session phase does not accept this command" };
    packages/broker/src/command-legality.ts:232:       }
    packages/broker/src/command-legality.ts:233:       break;
    packages/broker/src/command-legality.ts:234:     }
    packages/broker/src/command-legality.ts:235:     case "session_resume": {
    packages/broker/src/command-legality.ts:236:       // Legal only from paused; no incident test (resume out of an incident
    packages/broker/src/command-legality.ts:237:       // is not part of this contract's ten rows).
    packages/broker/src/command-legality.ts:238:       if (phase !== "paused") {
    packages/broker/src/command-legality.ts:239:         return { ok: false, error: "session_not_writable", detail: "session phase does not accept this command" };
    packages/broker/src/command-legality.ts:240:       }
    packages/broker/src/command-legality.ts:241:       break;
    packages/broker/src/command-legality.ts:242:     }
    (lines omitted)
    packages/broker/src/in-process-client.ts:207: export function createLiveFounderClient(broker: RuntimeBroker, bridges: ReadonlyMap<string, HostBridge>) {
    packages/broker/src/in-process-client.ts:208:   return bindClient(broker, { kind: "founder_tui" }, bridges);
    packages/broker/src/in-process-client.ts:209: }
    (lines omitted)
    packages/broker/src/in-process-client.ts:356:   async function request(command: BrokerCommand): Promise<BrokerResult> {
    packages/broker/src/in-process-client.ts:357:     // Evaluate and dispatch the same values even when the caller supplies getters.
    packages/broker/src/in-process-client.ts:358:     const captured = { ...command };
    packages/broker/src/in-process-client.ts:359:     const commandId = captured.commandId;
    packages/broker/src/in-process-client.ts:360:     const snapshot = projectSnapshot(broker.snapshotProjectionInput());
    packages/broker/src/in-process-client.ts:361:     const legality = evaluateCommandLegality(captured, snapshot, evaluatedPrincipal);
    packages/broker/src/in-process-client.ts:362:     if (!legality.ok) {
    packages/broker/src/in-process-client.ts:363:       return { ok: false, commandId, error: legality.error, detail: legality.detail };
    packages/broker/src/in-process-client.ts:364:     }
    packages/broker/src/in-process-client.ts:365:     if (bridges && (captured.kind === "pty_input" || captured.kind === "pty_resize")) {
    packages/broker/src/in-process-client.ts:366:       const executionId = captured.executionId;
    packages/broker/src/in-process-client.ts:367:       const wire = captured.kind === "pty_input" ? { ...captured, bytes: new Uint8Array(captured.bytes) } : captured;
    packages/broker/src/in-process-client.ts:368:       const dispatch = async (): Promise<BrokerResult> => {
    packages/broker/src/in-process-client.ts:369:         // A command can wait behind one for the same host. Check authority at the write.
    packages/broker/src/in-process-client.ts:370:         const current = evaluateCommandLegality(wire, projectSnapshot(broker.snapshotProjectionInput()), evaluatedPrincipal);
    packages/broker/src/in-process-client.ts:371:         if (!current.ok) return { ok: false, commandId, error: current.error, detail: current.detail };
    packages/broker/src/in-process-client.ts:372:         const send = bridges.get(executionId);
    packages/broker/src/in-process-client.ts:373:         if (closed || !send || !await send(wire)) {
    packages/broker/src/in-process-client.ts:374:           return { ok: false, commandId, error: "host_unavailable", detail: "host unavailable" };
    packages/broker/src/in-process-client.ts:375:         }
    packages/broker/src/in-process-client.ts:376:         return { ok: true, commandId, acceptedSnapshotSeq: deliveredSeq };
    packages/broker/src/in-process-client.ts:377:       };
    packages/broker/src/in-process-client.ts:378:       const previous = inFlight.get(executionId);
    packages/broker/src/in-process-client.ts:379:       const next = previous ? previous.then(dispatch, dispatch) : dispatch();
    packages/broker/src/in-process-client.ts:380:       inFlight.set(executionId, next);
    packages/broker/src/in-process-client.ts:381:       try { return await next; }
    packages/broker/src/in-process-client.ts:382:       finally { if (inFlight.get(executionId) === next) inFlight.delete(executionId); }
    packages/broker/src/in-process-client.ts:383:     }
    packages/broker/src/in-process-client.ts:384:     switch (captured.kind) {
    packages/broker/src/in-process-client.ts:385:       case "session_pause":
    packages/broker/src/in-process-client.ts:386:         await broker.pause(commandId);
    packages/broker/src/in-process-client.ts:387:         break;
    packages/broker/src/in-process-client.ts:388:       case "session_resume":
    packages/broker/src/in-process-client.ts:389:         await broker.resume(commandId);
    packages/broker/src/in-process-client.ts:390:         break;
    packages/broker/src/in-process-client.ts:391:       case "session_close":
    packages/broker/src/in-process-client.ts:392:         await broker.founderClose(commandId);
    packages/broker/src/in-process-client.ts:393:         break;
    packages/broker/src/in-process-client.ts:394:     }
    packages/broker/src/in-process-client.ts:395:     return { ok: true, commandId, acceptedSnapshotSeq: deliveredSeq };
    packages/broker/src/in-process-client.ts:396:   }
    (lines omitted)
    packages/broker/src/runtime-broker.ts:310:   async pause(commandId: string): Promise<void> {
    packages/broker/src/runtime-broker.ts:311:     if (this.state.phase !== "active") {
    packages/broker/src/runtime-broker.ts:312:       throw new RuntimeBrokerError("invalid_phase", `pause requires phase active, found ${this.state.phase}`);
    packages/broker/src/runtime-broker.ts:313:     }
    packages/broker/src/runtime-broker.ts:314:     this.persist(this.record("session_paused", { command_id: commandId, authorized_by: "founder" }, null));
    packages/broker/src/runtime-broker.ts:315:   }
    packages/broker/src/runtime-broker.ts:316:
    packages/broker/src/runtime-broker.ts:317:   async resume(commandId: string): Promise<void> {
    packages/broker/src/runtime-broker.ts:318:     if (this.state.phase !== "paused") {
    packages/broker/src/runtime-broker.ts:319:       throw new RuntimeBrokerError("invalid_phase", `resume requires phase paused, found ${this.state.phase}`);
    packages/broker/src/runtime-broker.ts:320:     }
    packages/broker/src/runtime-broker.ts:321:     this.persist(this.record("session_resumed", { command_id: commandId, authorized_by: "founder" }, null));
    packages/broker/src/runtime-broker.ts:322:   }
    (lines omitted)
    packages/broker/src/runtime-broker.ts:358:   /**
    packages/broker/src/runtime-broker.ts:359:    * Founder close: `session_closing` → `fencing_token_invalidated` →
    packages/broker/src/runtime-broker.ts:360:    * governed-process termination → `session_closed`. Closing and invalidation
    packages/broker/src/runtime-broker.ts:361:    * are separate durable prefixes. A rejecting terminator leaves the session at
    packages/broker/src/runtime-broker.ts:362:    * durable `closing`.
    packages/broker/src/runtime-broker.ts:363:    */
    packages/broker/src/runtime-broker.ts:364:   async founderClose(commandId: string): Promise<void> {
    packages/broker/src/runtime-broker.ts:365:     const terminal = {
    packages/broker/src/runtime-broker.ts:366:       command_id: commandId,
    packages/broker/src/runtime-broker.ts:367:       authorized_by: "founder",
    packages/broker/src/runtime-broker.ts:368:       closure_kind: "founder",
    packages/broker/src/runtime-broker.ts:369:       incident_id: null,
    packages/broker/src/runtime-broker.ts:370:     } as const;
    packages/broker/src/runtime-broker.ts:371:     this.persist(this.record("session_closing", terminal, null));
    packages/broker/src/runtime-broker.ts:372:     this.persist(invalidateToken(this.state, "founder_close", null, this.fencingContext()));
    packages/broker/src/runtime-broker.ts:373:     await this.deps.terminateGovernedProcesses();
    packages/broker/src/runtime-broker.ts:374:     this.persist(this.record("session_closed", terminal, null));
    packages/broker/src/runtime-broker.ts:375:   }
    (lines omitted)
    packages/broker/src/snapshot.ts:299:     pendingApprovals: [],
    (lines omitted)
    packages/broker/src/publish-legality.ts:79:   if (principal.kind === "founder_tui" || principal.executionId !== parsed.sender_execution_id) return failure(2, "unauthorized");
    (lines omitted)
    packages/broker/src/publish-legality.ts:101:   // Step 5: neither pending-approval creation nor pending-transfer production exists.
    packages/broker/src/publish-legality.ts:102:   if (parsed.event_type === "action_accept" || parsed.event_type === "action_reject") return failure(5, "approval_not_pending");
    (lines omitted)
    packages/adapter-claude-code/src/live.ts:4: const DEADLINE_MS = 30_000;
    (lines omitted)
    packages/adapter-claude-code/src/live.ts:85:       if (event.model !== this.input.model || !nonempty(event.claude_code_version) ||
    packages/adapter-claude-code/src/live.ts:86:         !this.input.registration.supported_versions.includes(event.claude_code_version)) return "identity_mismatch";
    (lines omitted)
    packages/adapter-claude-code/src/live.ts:97:       if (msg.model !== this.input.model) return "identity_mismatch";
    (lines omitted)
    packages/adapter-claude-code/src/live.ts:118:       if (event.subtype !== "success" || event.is_error !== false ||
    packages/adapter-claude-code/src/live.ts:119:         !matchesUsage(event.modelUsage, this.input.model, true) ||
    packages/adapter-claude-code/src/live.ts:120:         (event.model_usage_since_last_result !== undefined &&
    packages/adapter-claude-code/src/live.ts:121:           !matchesUsage(event.model_usage_since_last_result, this.input.model, false))) return "identity_mismatch";
    (lines omitted)
    packages/adapter-claude-code/src/live.ts:160:         if (fact.kind === "output" && fact.bytes) {
    packages/adapter-claude-code/src/live.ts:161:           const monitored = reader.complete;
    packages/adapter-claude-code/src/live.ts:162:           const cause = reader.push(fact.bytes);
    packages/adapter-claude-code/src/live.ts:163:           if (cause) stop(cause);
    packages/adapter-claude-code/src/live.ts:164:           if (monitored && input.onOutput) await input.onOutput(fact.bytes);
    (lines omitted)
    packages/adapter-claude-code/src/live.ts:186:     deadline = performance.now() + DEADLINE_MS;
    packages/adapter-claude-code/src/live.ts:187:     timer = setTimeout(() => stop("attestation_deadline"), DEADLINE_MS);
    (lines omitted)
    packages/adapter-madv-surface/src/live.ts:53:   function inspect(result: MadvResult): void {
    packages/adapter-madv-surface/src/live.ts:54:     const detection = detectMadvFailure(input.registration.auth_failure_detection, { kind: "parsed", result });
    packages/adapter-madv-surface/src/live.ts:55:     if (detection) stop(parser.attestationFailure ?? detection.cause, detection.reason);
    packages/adapter-madv-surface/src/live.ts:56:   }
    (lines omitted)
    packages/adapter-madv-surface/src/live.ts:60:   function sendUserInput(text: string): boolean {
    packages/adapter-madv-surface/src/live.ts:61:     if (closed || !ready || failure) return false;
    packages/adapter-madv-surface/src/live.ts:62:     inspect(parser.beginRequest());
    packages/adapter-madv-surface/src/live.ts:63:     if (failure) return false;
    packages/adapter-madv-surface/src/live.ts:64:     clearTimeout(timer);
    packages/adapter-madv-surface/src/live.ts:65:     timer = setTimeout(() => inspect(parser.checkDeadline()), EVIDENCE_DEADLINE_MS);
    packages/adapter-madv-surface/src/live.ts:66:     try { write(encodeUserInput(text)); } catch { stop("provider_error"); }
    packages/adapter-madv-surface/src/live.ts:67:     return !failure;
    packages/adapter-madv-surface/src/live.ts:68:   }
    packages/adapter-madv-surface/src/live.ts:69:   function sendEncodedInput(bytes: Uint8Array): boolean {
    packages/adapter-madv-surface/src/live.ts:70:     if (closed || !ready || failure) return false;
    packages/adapter-madv-surface/src/live.ts:71:     inspect(parser.beginRequest());
    (lines omitted)
    packages/adapter-madv-surface/src/live.ts:83:         if (fact.kind === "output" && fact.bytes) {
    packages/adapter-madv-surface/src/live.ts:84:           const monitored = ready;
    packages/adapter-madv-surface/src/live.ts:85:           inspect(parser.push(fact.bytes));
    packages/adapter-madv-surface/src/live.ts:86:           if (monitored && input.onOutput) await input.onOutput(fact.bytes);
    packages/adapter-madv-surface/src/live.ts:87:         }
    (lines omitted)
    packages/adapter-madv-surface/src/live.ts:119:     deadline = performance.now() + EVIDENCE_DEADLINE_MS;
    packages/adapter-madv-surface/src/live.ts:120:     timer = setTimeout(() => stop("attestation_deadline"), EVIDENCE_DEADLINE_MS);
    (lines omitted)
    packages/adapter-madv-surface/src/index.ts:39: export const EVIDENCE_DEADLINE_MS = 30_000;
    (lines omitted)
    packages/adapter-madv-surface/src/index.ts:108:   beginRequest(): MadvResult {
    packages/adapter-madv-surface/src/index.ts:109:     if (this.finished || this.state !== "between") this.fail("identity_mismatch", "event_order");
    packages/adapter-madv-surface/src/index.ts:110:     else { this.sentAt = this.now(); this.waitingForEvidence = true; this.state = "waiting"; }
    (lines omitted)
    packages/adapter-madv-surface/src/index.ts:178:     } else if (value.type === "model_response") {
    packages/adapter-madv-surface/src/index.ts:179:       if (this.state !== "waiting" && !(this.state === "tools" && this.tools.size === 0)) { this.fail("identity_mismatch", "event_order"); return; }
    packages/adapter-madv-surface/src/index.ts:180:       if (typeof value.response_model !== "string" || value.response_model.length === 0) { this.fail("identity_unavailable", "model_field_absent"); return; }
    packages/adapter-madv-surface/src/index.ts:181:       if (/claude|anthropic/i.test(value.response_model)) { this.fail("model_refused", "anthropic_model"); return; }
    packages/adapter-madv-surface/src/index.ts:182:       if (!/^minimax[-_]/i.test(value.response_model)) { this.fail("domain_unresolved", "unknown_family"); return; }
    packages/adapter-madv-surface/src/index.ts:183:       if (value.response_model !== this.context.model
    packages/adapter-madv-surface/src/index.ts:184:         || typeof value.response_id !== "string" || value.response_id.length === 0
    packages/adapter-madv-surface/src/index.ts:185:         || value.response_independence_domain !== this.context.independenceDomain
    packages/adapter-madv-surface/src/index.ts:186:         || value.provider !== this.context.provider || value.profile !== "minimax"
    packages/adapter-madv-surface/src/index.ts:187:         || value.endpoint_host !== "api.minimax.io" || value.tls_verified_host !== "api.minimax.io") {
    packages/adapter-madv-surface/src/index.ts:188:         this.fail("identity_mismatch", "response_predicate"); return;
    packages/adapter-madv-surface/src/index.ts:189:       }
    (lines omitted)
    packages/supervisor/src/preflight.ts:171:     if (admitted[index]!.surface === "madv-surface" && execution.role !== "independent-reviewer") return fail("pair_ineligible");
    (lines omitted)
    packages/supervisor/src/preflight.ts:194:     if (registration.identity_probe.parse !== "json" || registration.auth_readiness_probe === null) return fail("pair_ineligible");
    (lines omitted)
    packages/supervisor/src/preflight.ts:212:   for (const [index, execution] of envelope.executions.entries()) {
    packages/supervisor/src/preflight.ts:213:     if (execution.provider !== admitted[index]!.provider
    packages/supervisor/src/preflight.ts:214:       || execution.independence_domain !== admitted[index]!.independence_domain) return fail("identity_mismatch");
    packages/supervisor/src/preflight.ts:215:   }
    packages/supervisor/src/preflight.ts:216:   const organizations = new Map(admitted.map(r => [r.surface, r.organization_id] as const));
    packages/supervisor/src/preflight.ts:217:   if (!evaluatePairEligibilityWithDependencies(envelope.executions, envelope.pair_constraints, organizations, {
    packages/supervisor/src/preflight.ts:218:     registration: d.registration,
    packages/supervisor/src/preflight.ts:219:   }).ok) return fail("pair_ineligible");
    (lines omitted)
    packages/supervisor/src/preflight.ts:232:       if (record === null || record.overall !== "pass" || record.requested_model !== execution.model || !record.role_eligibility.includes(execution.role)
    packages/supervisor/src/preflight.ts:233:         || (execution.role === "independent-reviewer" && !record.independent_review_eligible)) return fail("capability_record_stale");
    (lines omitted)
    packages/protocol/src/task-envelope.ts:251:   const pairConstraints = parsePairConstraints(raw["pair_constraints"]);
    packages/protocol/src/task-envelope.ts:252:   // Write the parsed value back, as this function already does for each
    packages/protocol/src/task-envelope.ts:253:   // execution's surface, so the returned envelope carries the validated
    packages/protocol/src/task-envelope.ts:254:   // constraints its declared type promises rather than the raw input.
    packages/protocol/src/task-envelope.ts:255:   raw["pair_constraints"] = pairConstraints;
    packages/protocol/src/task-envelope.ts:256:   assertExecutionsSatisfyPairConstraints(
    packages/protocol/src/task-envelope.ts:257:     executions as readonly ExecutionIdentity[],
    packages/protocol/src/task-envelope.ts:258:     pairConstraints,
    packages/protocol/src/task-envelope.ts:259:   );
    (lines omitted)
    packages/protocol/src/pair-constraints.ts:196: export function assertExecutionsSatisfyPairConstraints(
    packages/protocol/src/pair-constraints.ts:197:   executions: readonly ExecutionIdentity[],
    packages/protocol/src/pair-constraints.ts:198:   constraints: PairConstraintsV1,
    packages/protocol/src/pair-constraints.ts:199: ): void {
    packages/protocol/src/pair-constraints.ts:200:   assertActiveSurfaceCardinality(executions);
    packages/protocol/src/pair-constraints.ts:201:   const [first, second] = executions as readonly [ExecutionIdentity, ExecutionIdentity];
    packages/protocol/src/pair-constraints.ts:202:
    packages/protocol/src/pair-constraints.ts:203:   if (constraints.allowed_surface_pairs !== undefined) {
    packages/protocol/src/pair-constraints.ts:204:     const requested = canonicalPairKey(first.surface, second.surface);
    packages/protocol/src/pair-constraints.ts:205:     const allowed = new Set(
    packages/protocol/src/pair-constraints.ts:206:       constraints.allowed_surface_pairs.map(([a, b]) => canonicalPairKey(a, b)),
    packages/protocol/src/pair-constraints.ts:207:     );
    packages/protocol/src/pair-constraints.ts:208:     if (!allowed.has(requested)) {
    packages/protocol/src/pair-constraints.ts:209:       throw new PairConstraintsError("surface pair is not in allowed_surface_pairs");
    packages/protocol/src/pair-constraints.ts:210:     }
    packages/protocol/src/pair-constraints.ts:211:   }
    packages/protocol/src/pair-constraints.ts:212:
    packages/protocol/src/pair-constraints.ts:213:   const roles = executions.map((execution) => execution.role);
    packages/protocol/src/pair-constraints.ts:214:   for (const required of constraints.required_roles) {
    packages/protocol/src/pair-constraints.ts:215:     if (roles.filter((role) => role === required).length !== 1) {
    packages/protocol/src/pair-constraints.ts:216:       throw new PairConstraintsError(`roles must contain exactly one ${required}`);
    packages/protocol/src/pair-constraints.ts:217:     }
    packages/protocol/src/pair-constraints.ts:218:   }
    packages/protocol/src/pair-constraints.ts:219:
    packages/protocol/src/pair-constraints.ts:220:   if (normalizeIdentifier(first.provider) === normalizeIdentifier(second.provider)) {
    packages/protocol/src/pair-constraints.ts:221:     throw new PairConstraintsError("providers are not distinct");
    packages/protocol/src/pair-constraints.ts:222:   }
    packages/protocol/src/pair-constraints.ts:223:
    packages/protocol/src/pair-constraints.ts:224:   if (
    packages/protocol/src/pair-constraints.ts:225:     normalizeIndependenceDomain(first.independence_domain) ===
    packages/protocol/src/pair-constraints.ts:226:     normalizeIndependenceDomain(second.independence_domain)
    packages/protocol/src/pair-constraints.ts:227:   ) {
    packages/protocol/src/pair-constraints.ts:228:     throw new PairConstraintsError("independence domains are not distinct");
    packages/protocol/src/pair-constraints.ts:229:   }
    packages/protocol/src/pair-constraints.ts:230:
    packages/protocol/src/pair-constraints.ts:231:   // Self review. One surface on both sides is self review however the two
    packages/protocol/src/pair-constraints.ts:232:   // executions are labelled, so the surface comparison is the load-bearing
    packages/protocol/src/pair-constraints.ts:233:   // check: by the time a caller reaches here through parseTaskEnvelope the
    packages/protocol/src/pair-constraints.ts:234:   // duplicate-id case has already been rejected, and an id comparison alone
    packages/protocol/src/pair-constraints.ts:235:   // would let a same-surface pair through. This matches
    packages/protocol/src/pair-constraints.ts:236:   // evaluatePairEligibility, which classifies the same condition as
    packages/protocol/src/pair-constraints.ts:237:   // self_review. The id comparison is retained because this function is
    packages/protocol/src/pair-constraints.ts:238:   // exported and may be called directly on executions the parser never saw.
    packages/protocol/src/pair-constraints.ts:239:   if (
    packages/protocol/src/pair-constraints.ts:240:     first.execution_id === second.execution_id ||
    packages/protocol/src/pair-constraints.ts:241:     normalizeIdentifier(first.surface) === normalizeIdentifier(second.surface)
    packages/protocol/src/pair-constraints.ts:242:   ) {
    packages/protocol/src/pair-constraints.ts:243:     throw new PairConstraintsError("an execution cannot review its own output");
    packages/protocol/src/pair-constraints.ts:244:   }
    packages/protocol/src/pair-constraints.ts:245: }
    (lines omitted)
    packages/protocol/src/pair-constraints.ts:350:   // 4. Normalized providers differ.
    packages/protocol/src/pair-constraints.ts:351:   if (normalizeIdentifier(first.provider) === normalizeIdentifier(second.provider)) {
    packages/protocol/src/pair-constraints.ts:352:     return INELIGIBLE("provider_not_distinct");
    packages/protocol/src/pair-constraints.ts:353:   }
    packages/protocol/src/pair-constraints.ts:354:
    packages/protocol/src/pair-constraints.ts:355:   // 5. Normalized independence domains differ.
    packages/protocol/src/pair-constraints.ts:356:   if (
    packages/protocol/src/pair-constraints.ts:357:     normalizeIndependenceDomain(first.independence_domain) ===
    packages/protocol/src/pair-constraints.ts:358:     normalizeIndependenceDomain(second.independence_domain)
    packages/protocol/src/pair-constraints.ts:359:   ) {
    packages/protocol/src/pair-constraints.ts:360:     return INELIGIBLE("independence_domain_not_distinct");
    packages/protocol/src/pair-constraints.ts:361:   }
    packages/protocol/src/pair-constraints.ts:362:
    packages/protocol/src/pair-constraints.ts:363:   // 7. The reviewer is not the builder and cannot approve its own output. One
    packages/protocol/src/pair-constraints.ts:364:   //    surface acting as both sides is self-review however the executions are
    packages/protocol/src/pair-constraints.ts:365:   //    labelled. See the ordering note: this precedes rule 6 because the
    packages/protocol/src/pair-constraints.ts:366:   //    organization map is keyed by surface, so a single surface on both sides
    packages/protocol/src/pair-constraints.ts:367:   //    always also reads as common review control, which would mask the more
    packages/protocol/src/pair-constraints.ts:368:   //    specific and more severe finding.
    packages/protocol/src/pair-constraints.ts:369:   if (normalizeIdentifier(first.surface) === normalizeIdentifier(second.surface)) {
    packages/protocol/src/pair-constraints.ts:370:     return INELIGIBLE("self_review");
    packages/protocol/src/pair-constraints.ts:371:   }
    packages/protocol/src/pair-constraints.ts:372:
    packages/protocol/src/pair-constraints.ts:373:   // 6. No common review control. Equal organization_id alone defeats the pair,
    packages/protocol/src/pair-constraints.ts:374:   //    independently of every other rule. The caller's map wins over the
    packages/protocol/src/pair-constraints.ts:375:   //    registry so a capability-derived organization can be supplied.
    packages/protocol/src/pair-constraints.ts:376:   const organizationOf = (execution: ExecutionIdentity): string | undefined => {
    packages/protocol/src/pair-constraints.ts:377:     const supplied = organizationIdBySurface.get(execution.surface);
    packages/protocol/src/pair-constraints.ts:378:     return supplied ?? dependencies.registration(execution.surface)?.organization_id;
    packages/protocol/src/pair-constraints.ts:379:   };
    packages/protocol/src/pair-constraints.ts:380:   const firstOrganization = organizationOf(first);
    packages/protocol/src/pair-constraints.ts:381:   const secondOrganization = organizationOf(second);
    packages/protocol/src/pair-constraints.ts:382:   if (
    packages/protocol/src/pair-constraints.ts:383:     firstOrganization !== undefined &&
    packages/protocol/src/pair-constraints.ts:384:     secondOrganization !== undefined &&
    packages/protocol/src/pair-constraints.ts:385:     normalizeIdentifier(firstOrganization) === normalizeIdentifier(secondOrganization)
    packages/protocol/src/pair-constraints.ts:386:   ) {
    packages/protocol/src/pair-constraints.ts:387:     return INELIGIBLE("common_review_control");
    packages/protocol/src/pair-constraints.ts:388:   }
    (lines omitted)
    packages/protocol/src/adapter-registry.ts:49:   organization_id: "anthropic",
    (lines omitted)
    packages/protocol/src/adapter-registry.ts:70:   organization_id: "google",
    (lines omitted)
    packages/protocol/src/adapter-registry.ts:91:   organization_id: "minimax",
    (lines omitted)
    packages/storage/src/capability-store.ts:147:   const byHost = observed.host.os_name !== undefined || options?.by_host === true;
    packages/storage/src/capability-store.ts:148:   const latest = byHost
    packages/storage/src/capability-store.ts:149:     ? records.find(record => record.binary_sha256 === observed.binary_sha256 && matchesObservedHost(record, observed))
    packages/storage/src/capability-store.ts:150:     : records[0];
    packages/storage/src/capability-store.ts:151:   if (latest === undefined) return null;
    (lines omitted)
    test/phase3b/preflight-input.ts:16:     const host = { os_name: "Linux", os_version: "synthetic", kernel_release: "synthetic",
    (lines omitted)
    packages/protocol/src/capability-record.ts:415:   if (record.binary_sha256 !== observed.binary_sha256) return stale("binary_hash_changed");
    packages/protocol/src/capability-record.ts:416:   if (record.cli_version !== observed.cli_version) return stale("cli_version_changed");
    (lines omitted)
    packages/supervisor/src/environment.ts:100: export function redactWithAllowlist(
    packages/supervisor/src/environment.ts:101:   text: string,
    packages/supervisor/src/environment.ts:102:   environment: Readonly<Record<string, string>>,
    packages/supervisor/src/environment.ts:103:   allowlist: EnvironmentAllowlistV1,
    packages/supervisor/src/environment.ts:104: ): { readonly text: string; readonly rulesApplied: readonly string[] } {
    packages/supervisor/src/environment.ts:105:   const rules = [];
    packages/supervisor/src/environment.ts:106:   for (const variable of allowlist.variables) {
    packages/supervisor/src/environment.ts:107:     if (!variable.secret) continue;
    packages/supervisor/src/environment.ts:108:     const value = environment[variable.name];
    packages/supervisor/src/environment.ts:109:     if (typeof value === "string" && value.length > 0) {
    packages/supervisor/src/environment.ts:110:       rules.push({ name: variable.name, value });
    packages/supervisor/src/environment.ts:111:     }
    packages/supervisor/src/environment.ts:112:   }
    packages/supervisor/src/environment.ts:113:   const rulesApplied = rules.map(rule => `secret-value:${rule.name}`);
    packages/supervisor/src/environment.ts:114:   rules.sort((a, b) => b.value.length - a.value.length);
    packages/supervisor/src/environment.ts:115:   for (const rule of rules) {
    packages/supervisor/src/environment.ts:116:     text = text.split(rule.value).join(`<redacted:${rule.name}>`);
    packages/supervisor/src/environment.ts:117:   }
    packages/supervisor/src/environment.ts:118:   return { text, rulesApplied };
    packages/supervisor/src/environment.ts:119: }
    (lines omitted)
    test/phase3a/harness-separation.test.ts:14: const MARKER = /runtime-harness|phase3a/i;
    (lines omitted)
    test/phase3a/harness-separation.test.ts:16: const ROUTER_IMPORTER = "apps/madbridge/test/pty-focus.test.tsx";
    (lines omitted)
    test/phase3a/harness-separation.test.ts:20: // Drift requires review; these are expression exceptions, never file exclusions.
    test/phase3a/harness-separation.test.ts:21: const EXCEPTIONS: Readonly<Record<string, { sha256: string; call?: string }>> = {
    test/phase3a/harness-separation.test.ts:22:   [ROUTER_IMPORTER]: { sha256: "2faefe54d7c9be2051bce621629203072515263d58bc69b31bd2fe927faedb01" },
    test/phase3a/harness-separation.test.ts:23:   "packages/protocol/src/adapter-registry.ts": {
    test/phase3a/harness-separation.test.ts:24:     sha256: "6d96ef306ae724f0f6a8e2979c1c89388b0a3c9e10ea99f1842be6387bd8c5b4", call: "source[Symbol.iterator]()",
    test/phase3a/harness-separation.test.ts:25:   },
    test/phase3a/harness-separation.test.ts:26:   "packages/protocol/src/lifecycle-events.ts": {
    test/phase3a/harness-separation.test.ts:27:     sha256: "9210012a505848a7379ab7b9cf9d840f33197de58f85b23c359653760479c603", call: "PAYLOAD_SHAPE[knownType](payload)",
    test/phase3a/harness-separation.test.ts:28:   },
    test/phase3a/harness-separation.test.ts:29:   "packages/supervisor/src/build.ts": {
    test/phase3a/harness-separation.test.ts:30:     sha256: "f728e1e37b0e9907f21875b2396eb2e1025718295d9bcfed7b61216ba1271854", call: "host.handle.facts()[Symbol.asyncIterator]()",
    test/phase3a/harness-separation.test.ts:31:   },
    test/phase3a/harness-separation.test.ts:32: };
    (lines omitted)
    test/phase3a/harness-separation.test.ts:213:         const target = node.arguments[0] === undefined ? undefined : stringValue(node.arguments[0]);
    test/phase3a/harness-separation.test.ts:214:         if (target === undefined) report("dynamic-import-unresolvable", node);
    test/phase3a/harness-separation.test.ts:215:         else if (MARKER.test(target)) report("dynamic-import", node);
    test/phase3a/harness-separation.test.ts:216:       }
    test/phase3a/harness-separation.test.ts:217:       const marked = node.arguments.some(argument => hasMarker(argument));
    test/phase3a/harness-separation.test.ts:218:       if (marked && method !== undefined && dispatch.has(method)) report("command-dispatch", node);
    test/phase3a/harness-separation.test.ts:219:       if (marked && (method === "join" || method === "resolve")) report("path-construction", node);
    test/phase3a/harness-separation.test.ts:220:       if (ts.isElementAccessExpression(callee)) {
    test/phase3a/harness-separation.test.ts:221:         if (!ts.isStringLiteral(callee.argumentExpression)) {
    test/phase3a/harness-separation.test.ts:222:           if (!(pinned && exception?.call === node.getText(tree))) report("computed-dispatch-unresolvable", node);
    test/phase3a/harness-separation.test.ts:223:         } else if (["join", "resolve"].includes(callee.argumentExpression.text) && marked) report("path-construction", node);
    test/phase3a/harness-separation.test.ts:224:       }
    test/phase3a/harness-separation.test.ts:225:     }
    test/phase3a/harness-separation.test.ts:226:     if (ts.isTaggedTemplateExpression(node)) {
    test/phase3a/harness-separation.test.ts:227:       const tag = reference(node.tag);
    test/phase3a/harness-separation.test.ts:228:       if ((tag === "$" || tag === "bun.$") && hasMarker(node.template)) report("command-dispatch", node);
    test/phase3a/harness-separation.test.ts:229:     }
    test/phase3a/harness-separation.test.ts:230:     if ((ts.isBinaryExpression(node) && node.operatorToken.kind === ts.SyntaxKind.PlusToken || ts.isTemplateExpression(node))
    test/phase3a/harness-separation.test.ts:231:       && hasMarker(node)) report("path-construction", node);
    test/phase3a/harness-separation.test.ts:232:     const gated = ts.isIfStatement(node) ? hasMarker(node.thenStatement) || (node.elseStatement !== undefined && hasMarker(node.elseStatement))
    test/phase3a/harness-separation.test.ts:233:       : ts.isConditionalExpression(node) ? hasMarker(node.whenTrue) || hasMarker(node.whenFalse)
    test/phase3a/harness-separation.test.ts:234:       : ts.isSwitchStatement(node) ? hasMarker(node.caseBlock)
    test/phase3a/harness-separation.test.ts:235:       : ts.isBinaryExpression(node) && logical.has(node.operatorToken.kind) && hasMarker(node);
    test/phase3a/harness-separation.test.ts:236:     if (gated) {
    test/phase3a/harness-separation.test.ts:237:       report("control-flow-gate", node);
    test/phase3a/harness-separation.test.ts:238:       if (hasEnvironment(node)) report("environment-gate", node);
    test/phase3a/harness-separation.test.ts:239:     }
    test/phase3a/harness-separation.test.ts:240:     ts.forEachChild(node, visit);
    test/phase3a/harness-separation.test.ts:241:   }
    test/phase3a/harness-separation.test.ts:242:   visit(tree);
    test/phase3a/harness-separation.test.ts:243:   return findings;
    (lines omitted)
    test/phase3a/runtime-harness.ts:318:   // A private disposable home child also satisfies the shared-/tmp exclusion on Linux.
    test/phase3a/runtime-harness.ts:319:   const root = mkdtempSync(join(realpathSync(user.homedir), ".madbridge-task48-"));
    (lines omitted)
    apps/madbridge/test/tui-writers-stage.test.tsx:968: describe("12. No new timer, animation, or timeline imports exist under src/tui/", () => {
    apps/madbridge/test/tui-writers-stage.test.tsx:969:   function listSourceFiles(dir: string): string[] {
    apps/madbridge/test/tui-writers-stage.test.tsx:970:     if (!existsSync(dir)) return [];
    apps/madbridge/test/tui-writers-stage.test.tsx:971:     const results: string[] = [];
    apps/madbridge/test/tui-writers-stage.test.tsx:972:     for (const entry of readdirSync(dir, { withFileTypes: true })) {
    apps/madbridge/test/tui-writers-stage.test.tsx:973:       const fullPath = join(dir, entry.name);
    apps/madbridge/test/tui-writers-stage.test.tsx:974:       if (entry.isDirectory()) {
    apps/madbridge/test/tui-writers-stage.test.tsx:975:         results.push(...listSourceFiles(fullPath));
    apps/madbridge/test/tui-writers-stage.test.tsx:976:       } else if (entry.name.endsWith(".ts") || entry.name.endsWith(".tsx")) {
    apps/madbridge/test/tui-writers-stage.test.tsx:977:         results.push(fullPath);
    apps/madbridge/test/tui-writers-stage.test.tsx:978:       }
    apps/madbridge/test/tui-writers-stage.test.tsx:979:     }
    apps/madbridge/test/tui-writers-stage.test.tsx:980:     return results;
    apps/madbridge/test/tui-writers-stage.test.tsx:981:   }
    apps/madbridge/test/tui-writers-stage.test.tsx:982:
    apps/madbridge/test/tui-writers-stage.test.tsx:983:   test("no setTimeout/setInterval/requestAnimationFrame/spinner imports", () => {
    apps/madbridge/test/tui-writers-stage.test.tsx:984:     const tuiDir = join(process.cwd(), "apps/madbridge/src/tui");
    apps/madbridge/test/tui-writers-stage.test.tsx:985:     const files = listSourceFiles(tuiDir);
    apps/madbridge/test/tui-writers-stage.test.tsx:986:     expect(files.length).toBeGreaterThan(0);
    apps/madbridge/test/tui-writers-stage.test.tsx:987:
    apps/madbridge/test/tui-writers-stage.test.tsx:988:     const forbidden = [
    apps/madbridge/test/tui-writers-stage.test.tsx:989:       /\bsetTimeout\b/,
    apps/madbridge/test/tui-writers-stage.test.tsx:990:       /\bsetInterval\b/,
    apps/madbridge/test/tui-writers-stage.test.tsx:991:       /\brequestAnimationFrame\b/,
    apps/madbridge/test/tui-writers-stage.test.tsx:992:       /\bclearTimeout\b/,
    apps/madbridge/test/tui-writers-stage.test.tsx:993:       /\bclearInterval\b/,
    apps/madbridge/test/tui-writers-stage.test.tsx:994:       // Animation/spinner libraries
    apps/madbridge/test/tui-writers-stage.test.tsx:995:       /from\s+["'].*spinner/i,
    apps/madbridge/test/tui-writers-stage.test.tsx:996:       /from\s+["'].*animate/i,
    apps/madbridge/test/tui-writers-stage.test.tsx:997:       /from\s+["'].*marquee/i,
    apps/madbridge/test/tui-writers-stage.test.tsx:998:     ];
    apps/madbridge/test/tui-writers-stage.test.tsx:999:
    apps/madbridge/test/tui-writers-stage.test.tsx:1000:     for (const file of files) {
    apps/madbridge/test/tui-writers-stage.test.tsx:1001:       const source = readFileSync(file, "utf8");
    apps/madbridge/test/tui-writers-stage.test.tsx:1002:       for (const pattern of forbidden) {
    apps/madbridge/test/tui-writers-stage.test.tsx:1003:         if (pattern.test(source)) {
    apps/madbridge/test/tui-writers-stage.test.tsx:1004:           // tslint:disable-next-line: no-console
    apps/madbridge/test/tui-writers-stage.test.tsx:1005:           throw new Error(`Forbidden pattern ${String(pattern)} found in ${file}`);
    apps/madbridge/test/tui-writers-stage.test.tsx:1006:         }
    apps/madbridge/test/tui-writers-stage.test.tsx:1007:       }
    apps/madbridge/test/tui-writers-stage.test.tsx:1008:     }
    apps/madbridge/test/tui-writers-stage.test.tsx:1009:   });
    apps/madbridge/test/tui-writers-stage.test.tsx:1010: });
    (lines omitted)
    apps/madbridge/test/tui-governance-surfaces.test.tsx:481:   test("15. Bare terminal bytes still reach the PTY byte-identically", async () => {
    apps/madbridge/test/tui-governance-surfaces.test.tsx:482:     const ptyWrites: string[] = [];
    apps/madbridge/test/tui-governance-surfaces.test.tsx:483:     const subscribe = makeSubscribe(makeSnapshot());
    apps/madbridge/test/tui-governance-surfaces.test.tsx:484:     const setup = await testRender(
    apps/madbridge/test/tui-governance-surfaces.test.tsx:485:       <App subscribe={subscribe} onPtyWrite={(d) => ptyWrites.push(d)} />,
    apps/madbridge/test/tui-governance-surfaces.test.tsx:486:       { width: 120, height: 34 },
    apps/madbridge/test/tui-governance-surfaces.test.tsx:487:     );
    apps/madbridge/test/tui-governance-surfaces.test.tsx:488:     try {
    apps/madbridge/test/tui-governance-surfaces.test.tsx:489:       // Bare 'a' should pass through to PTY
    apps/madbridge/test/tui-governance-surfaces.test.tsx:490:       setup.mockInput.pressKey("a");
    apps/madbridge/test/tui-governance-surfaces.test.tsx:491:       await setup.flush();
    apps/madbridge/test/tui-governance-surfaces.test.tsx:492:       expect(ptyWrites).toEqual(["a"]);
    apps/madbridge/test/tui-governance-surfaces.test.tsx:493:     } finally {
    apps/madbridge/test/tui-governance-surfaces.test.tsx:494:       setup.renderer.destroy();
    apps/madbridge/test/tui-governance-surfaces.test.tsx:495:     }
    apps/madbridge/test/tui-governance-surfaces.test.tsx:496:   });
    apps/madbridge/test/tui-governance-surfaces.test.tsx:497:
    apps/madbridge/test/tui-governance-surfaces.test.tsx:498:   test("16. Seat keys are the default Alt+1/2/3; pane focus moved to Alt+4/5", () => {
    apps/madbridge/test/tui-governance-surfaces.test.tsx:499:     // Updated per Founder commission GLM-20260918-FOUNDER-TUI-SEATS:
    apps/madbridge/test/tui-governance-surfaces.test.tsx:500:     // Alt+1/2/3 now switch seats (builder/architect/operator). The previous
    apps/madbridge/test/tui-governance-surfaces.test.tsx:501:     // Alt+1..4 pane-focus map moved: antigravity → Alt+4, events → Alt+5.
    apps/madbridge/test/tui-governance-surfaces.test.tsx:502:     // "focus-claude" and "focus-governance" remain valid actions reachable
    apps/madbridge/test/tui-governance-surfaces.test.tsx:503:     // via the FOUNDER_TUI_KEYS override. Ctrl+P opens the model picker.
    apps/madbridge/test/tui-governance-surfaces.test.tsx:504:     const bindings = loadKeybindings();
    apps/madbridge/test/tui-governance-surfaces.test.tsx:505:     expect(resolveKey("alt+1", bindings)).toBe("seat-builder");
    apps/madbridge/test/tui-governance-surfaces.test.tsx:506:     expect(resolveKey("alt+2", bindings)).toBe("seat-architect");
    apps/madbridge/test/tui-governance-surfaces.test.tsx:507:     expect(resolveKey("alt+3", bindings)).toBe("seat-operator");
    apps/madbridge/test/tui-governance-surfaces.test.tsx:508:     expect(resolveKey("alt+4", bindings)).toBe("focus-antigravity");
    apps/madbridge/test/tui-governance-surfaces.test.tsx:509:     expect(resolveKey("alt+5", bindings)).toBe("focus-events");
    apps/madbridge/test/tui-governance-surfaces.test.tsx:510:     expect(resolveKey("alt+y", bindings)).toBe("accept-approval");
    apps/madbridge/test/tui-governance-surfaces.test.tsx:511:     expect(resolveKey("alt+n", bindings)).toBe("reject-approval");
    apps/madbridge/test/tui-governance-surfaces.test.tsx:512:     expect(resolveKey("alt+q", bindings)).toBe("quit");
    apps/madbridge/test/tui-governance-surfaces.test.tsx:513:     expect(resolveKey("ctrl+p", bindings)).toBe("open-model-picker");
    apps/madbridge/test/tui-governance-surfaces.test.tsx:514:     expect(DEFAULT_KEYBINDINGS.length).toBe(9);
    apps/madbridge/test/tui-governance-surfaces.test.tsx:515:   });
    (lines omitted)
    apps/madbridge/test/tui-governance-surfaces.test.tsx:974:   test("43. No timer, animation, spinner, or timeline mechanism is introduced", () => {
    apps/madbridge/test/tui-governance-surfaces.test.tsx:975:     // Re-use the Phase 1 static-source scan. This test fails if any forbidden
    apps/madbridge/test/tui-governance-surfaces.test.tsx:976:     // timer/animation mechanism is added under src/tui/.
    apps/madbridge/test/tui-governance-surfaces.test.tsx:977:     const { existsSync, readFileSync, readdirSync } = require("node:fs");
    apps/madbridge/test/tui-governance-surfaces.test.tsx:978:     const { join } = require("node:path");
    apps/madbridge/test/tui-governance-surfaces.test.tsx:979:     function listSourceFiles(dir: string): string[] {
    apps/madbridge/test/tui-governance-surfaces.test.tsx:980:       if (!existsSync(dir)) return [];
    apps/madbridge/test/tui-governance-surfaces.test.tsx:981:       const results: string[] = [];
    apps/madbridge/test/tui-governance-surfaces.test.tsx:982:       for (const entry of readdirSync(dir, { withFileTypes: true })) {
    apps/madbridge/test/tui-governance-surfaces.test.tsx:983:         const fullPath = join(dir, entry.name);
    apps/madbridge/test/tui-governance-surfaces.test.tsx:984:         if (entry.isDirectory()) {
    apps/madbridge/test/tui-governance-surfaces.test.tsx:985:           results.push(...listSourceFiles(fullPath));
    apps/madbridge/test/tui-governance-surfaces.test.tsx:986:         } else if (entry.name.endsWith(".ts") || entry.name.endsWith(".tsx")) {
    apps/madbridge/test/tui-governance-surfaces.test.tsx:987:           results.push(fullPath);
    apps/madbridge/test/tui-governance-surfaces.test.tsx:988:         }
    apps/madbridge/test/tui-governance-surfaces.test.tsx:989:       }
    apps/madbridge/test/tui-governance-surfaces.test.tsx:990:       return results;
    apps/madbridge/test/tui-governance-surfaces.test.tsx:991:     }
    apps/madbridge/test/tui-governance-surfaces.test.tsx:992:     const tuiDir = join(process.cwd(), "apps/madbridge/src/tui");
    apps/madbridge/test/tui-governance-surfaces.test.tsx:993:     const files = listSourceFiles(tuiDir);
    apps/madbridge/test/tui-governance-surfaces.test.tsx:994:     expect(files.length).toBeGreaterThan(0);
    apps/madbridge/test/tui-governance-surfaces.test.tsx:995:     const forbidden = [
    apps/madbridge/test/tui-governance-surfaces.test.tsx:996:       /\bsetTimeout\b/,
    apps/madbridge/test/tui-governance-surfaces.test.tsx:997:       /\bsetInterval\b/,
    apps/madbridge/test/tui-governance-surfaces.test.tsx:998:       /\brequestAnimationFrame\b/,
    apps/madbridge/test/tui-governance-surfaces.test.tsx:999:       /\bclearTimeout\b/,
    apps/madbridge/test/tui-governance-surfaces.test.tsx:1000:       /\bclearInterval\b/,
    apps/madbridge/test/tui-governance-surfaces.test.tsx:1001:       /from\s+["'].*spinner/i,
    apps/madbridge/test/tui-governance-surfaces.test.tsx:1002:       /from\s+["'].*animate/i,
    apps/madbridge/test/tui-governance-surfaces.test.tsx:1003:       /from\s+["'].*marquee/i,
    apps/madbridge/test/tui-governance-surfaces.test.tsx:1004:     ];
    apps/madbridge/test/tui-governance-surfaces.test.tsx:1005:     for (const file of files) {
    apps/madbridge/test/tui-governance-surfaces.test.tsx:1006:       const source = readFileSync(file, "utf8");
    apps/madbridge/test/tui-governance-surfaces.test.tsx:1007:       for (const pattern of forbidden) {
    apps/madbridge/test/tui-governance-surfaces.test.tsx:1008:         if (pattern.test(source)) {
    apps/madbridge/test/tui-governance-surfaces.test.tsx:1009:           throw new Error(`Forbidden pattern ${String(pattern)} found in ${file}`);
    apps/madbridge/test/tui-governance-surfaces.test.tsx:1010:         }
    apps/madbridge/test/tui-governance-surfaces.test.tsx:1011:       }
    apps/madbridge/test/tui-governance-surfaces.test.tsx:1012:     }
    apps/madbridge/test/tui-governance-surfaces.test.tsx:1013:   });
    (lines omitted)
    packages/tui-chaos/src/cli.ts:54:   --update-goldens     (re)record golden grids for governance_focus + layout_resize
    (lines omitted)
    packages/tui-chaos/src/goldens.ts:23: function stamp(grid: string): string {
    packages/tui-chaos/src/goldens.ts:24:   return `# golden grid for tui-chaos — sha256:${createHash("sha256").update(grid, "utf8").digest("hex")}\n`;
    (lines omitted)
    test/phase3b/m3-separation.test.ts:1: import { expect, test } from "bun:test";
    test/phase3b/m3-separation.test.ts:2: import { readdirSync, readFileSync } from "node:fs";
    test/phase3b/m3-separation.test.ts:3: import { join, relative } from "node:path";
    test/phase3b/m3-separation.test.ts:4: import ts from "typescript";
    test/phase3b/m3-separation.test.ts:5:
    test/phase3b/m3-separation.test.ts:6: const root = join(import.meta.dir, "../..");
    test/phase3b/m3-separation.test.ts:7:
    test/phase3b/m3-separation.test.ts:8: function* sources(directory: string): Generator<string> {
    test/phase3b/m3-separation.test.ts:9:   for (const entry of readdirSync(directory, { withFileTypes: true })) {
    test/phase3b/m3-separation.test.ts:10:     if (["node_modules", "test", "tests", "dist", ".git"].includes(entry.name)) continue;
    test/phase3b/m3-separation.test.ts:11:     const file = join(directory, entry.name);
    test/phase3b/m3-separation.test.ts:12:     if (entry.isDirectory()) yield* sources(file);
    test/phase3b/m3-separation.test.ts:13:     else if (/\.[cm]?[jt]sx?$/.test(entry.name) && !/\.(test|spec)\./.test(entry.name)) yield file;
    test/phase3b/m3-separation.test.ts:14:   }
    test/phase3b/m3-separation.test.ts:15: }
    test/phase3b/m3-separation.test.ts:16:
    test/phase3b/m3-separation.test.ts:17: test("production imports no private broker test seam", () => {
    test/phase3b/m3-separation.test.ts:18:   const offenders: string[] = [];
    test/phase3b/m3-separation.test.ts:19:   const target = /(?:^|\/)(?:in-process-client|pty-host-supervisor)(?:\.[cm]?[jt]s)?$/;
    test/phase3b/m3-separation.test.ts:20:   for (const dir of ["apps", "packages"]) {
    test/phase3b/m3-separation.test.ts:21:     for (const path of sources(join(root, dir))) {
    test/phase3b/m3-separation.test.ts:22:       const source = readFileSync(path, "utf8");
    test/phase3b/m3-separation.test.ts:23:       if (!source.includes("in-process-client") && !source.includes("pty-host-supervisor")) continue;
    test/phase3b/m3-separation.test.ts:24:       const tree = ts.createSourceFile(path, source, ts.ScriptTarget.Latest, true);
    test/phase3b/m3-separation.test.ts:25:       for (const node of tree.statements) {
    test/phase3b/m3-separation.test.ts:26:         if (!ts.isImportDeclaration(node) && !ts.isExportDeclaration(node)) continue;
    test/phase3b/m3-separation.test.ts:27:         if (!node.moduleSpecifier || !ts.isStringLiteral(node.moduleSpecifier) || !target.test(node.moduleSpecifier.text)) continue;
    test/phase3b/m3-separation.test.ts:28:         const bindings = ts.isImportDeclaration(node) ? node.importClause?.namedBindings : node.exportClause;
    test/phase3b/m3-separation.test.ts:29:         if (!bindings || ts.isNamespaceImport(bindings) || ts.isNamespaceExport(bindings) ||
    test/phase3b/m3-separation.test.ts:30:             bindings.elements.some(e => /^(unsafeTestOnly)|ForTest$/.test((e.propertyName ?? e.name).text))) {
    test/phase3b/m3-separation.test.ts:31:           offenders.push(relative(root, path));
    test/phase3b/m3-separation.test.ts:32:         }
    test/phase3b/m3-separation.test.ts:33:       }
    test/phase3b/m3-separation.test.ts:34:     }
    test/phase3b/m3-separation.test.ts:35:   }
    test/phase3b/m3-separation.test.ts:36:   expect(offenders).toEqual([]);
    test/phase3b/m3-separation.test.ts:37: });
    (lines omitted)
    test/phase3b/separation.test.ts:1: import { expect, test } from "bun:test";
    test/phase3b/separation.test.ts:2: import { readdirSync, readFileSync } from "node:fs";
    test/phase3b/separation.test.ts:3: import { join } from "node:path";
    test/phase3b/separation.test.ts:4: import ts from "typescript";
    test/phase3b/separation.test.ts:5: import { runTransactionalBuild } from "../../packages/supervisor/src/index";
    test/phase3b/separation.test.ts:6: import { closeOfflineBuild, offlineStart } from "./offline";
    test/phase3b/separation.test.ts:7:
    test/phase3b/separation.test.ts:8: const apps = join(import.meta.dir, "../../apps");
    test/phase3b/separation.test.ts:9: const seams = new Set(["runTransactionalBuildWithDependencies", "runPurePreflightWithDependencies"]);
    test/phase3b/separation.test.ts:10: const internalModule = /(?:^|\/)supervisor\/src\/(?:build|preflight)(?:\.[cm]?[jt]s)?$/;
    test/phase3b/separation.test.ts:11:
    test/phase3b/separation.test.ts:12: function* appSources(directory: string): Generator<string> {
    test/phase3b/separation.test.ts:13:   for (const entry of readdirSync(directory, { withFileTypes: true })) {
    test/phase3b/separation.test.ts:14:     const path = join(directory, entry.name);
    test/phase3b/separation.test.ts:15:     if (entry.isDirectory() && entry.name !== "node_modules") yield* appSources(path);
    test/phase3b/separation.test.ts:16:     if (entry.isFile() && /\.[cm]?[jt]sx?$/.test(entry.name)) yield path;
    test/phase3b/separation.test.ts:17:   }
    test/phase3b/separation.test.ts:18: }
    test/phase3b/separation.test.ts:19:
    test/phase3b/separation.test.ts:20: function usesSeam(node: ts.Node): boolean {
    test/phase3b/separation.test.ts:21:   if (ts.isImportSpecifier(node) || ts.isExportSpecifier(node)) {
    test/phase3b/separation.test.ts:22:     return seams.has((node.propertyName ?? node.name).text);
    test/phase3b/separation.test.ts:23:   }
    test/phase3b/separation.test.ts:24:   if (ts.isImportDeclaration(node) && ts.isStringLiteral(node.moduleSpecifier)
    test/phase3b/separation.test.ts:25:       && internalModule.test(node.moduleSpecifier.text) && node.importClause?.namedBindings
    test/phase3b/separation.test.ts:26:       && ts.isNamespaceImport(node.importClause.namedBindings)) return true;
    test/phase3b/separation.test.ts:27:   if (ts.isExportDeclaration(node) && !node.exportClause && node.moduleSpecifier
    test/phase3b/separation.test.ts:28:       && ts.isStringLiteral(node.moduleSpecifier) && internalModule.test(node.moduleSpecifier.text)) return true;
    test/phase3b/separation.test.ts:29:   if (ts.isPropertyAccessExpression(node) && seams.has(node.name.text)) return true;
    test/phase3b/separation.test.ts:30:   if (ts.isElementAccessExpression(node) && ts.isStringLiteral(node.argumentExpression)
    test/phase3b/separation.test.ts:31:       && seams.has(node.argumentExpression.text)) return true;
    test/phase3b/separation.test.ts:32:   if (ts.isBindingElement(node)) {
    test/phase3b/separation.test.ts:33:     const key = node.propertyName ?? node.name;
    test/phase3b/separation.test.ts:34:     if ((ts.isIdentifier(key) || ts.isStringLiteral(key)) && seams.has(key.text)) return true;
    test/phase3b/separation.test.ts:35:   }
    test/phase3b/separation.test.ts:36:   return ts.forEachChild(node, child => usesSeam(child) || undefined) === true;
    test/phase3b/separation.test.ts:37: }
    test/phase3b/separation.test.ts:38:
    test/phase3b/separation.test.ts:39: test("application code imports neither internal supervisor seam", () => {
    test/phase3b/separation.test.ts:40:   const imports: string[] = [];
    test/phase3b/separation.test.ts:41:   for (const path of appSources(apps)) {
    test/phase3b/separation.test.ts:42:     const text = readFileSync(path, "utf8");
    test/phase3b/separation.test.ts:43:     if (!text.includes("WithDependencies") && !text.includes("supervisor/src/")) continue;
    test/phase3b/separation.test.ts:44:     if (usesSeam(ts.createSourceFile(path, text, ts.ScriptTarget.Latest))) imports.push(path);
    test/phase3b/separation.test.ts:45:   }
    test/phase3b/separation.test.ts:46:   expect(imports).toEqual([]);
    test/phase3b/separation.test.ts:47: });
    test/phase3b/separation.test.ts:48:
    test/phase3b/separation.test.ts:49: test("the original public build still fails closed without an attester", async () => {
    test/phase3b/separation.test.ts:50:   const fixture = offlineStart();
    test/phase3b/separation.test.ts:51:   try {
    test/phase3b/separation.test.ts:52:     const result = await runTransactionalBuild({
    test/phase3b/separation.test.ts:53:       sessionId: "offline-no-attester", envelope: fixture.envelope, plan: fixture.plan,
    test/phase3b/separation.test.ts:54:     });
    test/phase3b/separation.test.ts:55:     try {
    test/phase3b/separation.test.ts:56:       expect(result.ok).toBe(false);
    test/phase3b/separation.test.ts:57:       if (!result.ok) {
    test/phase3b/separation.test.ts:58:         expect(result.failedStep).toBe("reattest");
    test/phase3b/separation.test.ts:59:         expect(result.failure).toBe("reattestation_failed");
    test/phase3b/separation.test.ts:60:         expect(result.detail).toBe("step=reattest execution=builder failure=reattestation_failed");
    test/phase3b/separation.test.ts:61:         expect(result.partialState.completedSteps).not.toContain("activate");
    test/phase3b/separation.test.ts:62:       }
    test/phase3b/separation.test.ts:63:     } finally { await closeOfflineBuild(result); }
    test/phase3b/separation.test.ts:64:   } finally { fixture.dispose(); }
    test/phase3b/separation.test.ts:65: }, 15000);
    (lines omitted)
    docs/verification/phase-3b-m3-build-log.md:1220: Count CRLF once even across frames, lone CR and LF each once, and a nonempty
    docs/verification/phase-3b-m3-build-log.md:1221: unterminated tail once. Keep independent cumulative and retained frame/byte
    docs/verification/phase-3b-m3-build-log.md:1222: counts, with named limits of 10000 lines and 2097152 bytes. In App.tsx
    (lines omitted)
    test/phase3b/transport.ts:30:     const unsigned = { ...body, initial_writer: writer.execution_id };
    (lines omitted)
    test/phase3b/stand-in.ts:9:   process.on("SIGTERM", () => process.exit(0));
    (lines omitted)
    packages/supervisor/src/attestation.ts:157:       if (!exitObserved) { try { process.kill("SIGTERM"); } catch { streamFailure = true; } }
    (lines omitted)
    HEAD:test/phase3a/architecture-phase3a.test.ts:1793:    // piped renderer emits the medium-format token "NOCONN" (same fact,
    (lines omitted)
    HEAD:test/phase3a/architecture-phase3a.test.ts:1799:      readiness: (out) => out.includes("NOCONN"),
    (lines omitted)
    HEAD:test/phase3a/architecture-phase3a.test.ts:1995:const TUI_READY = (out: Buffer): boolean => out.includes("NOCONN");
    (lines omitted)
    HEAD:test/phase3a/architecture-phase3a.test.ts:2019:      "process.on('SIGTERM', () => process.stdout.write('é'.repeat(35000), () => process.exit(0))); process.stdout.write('NOCONN'); setInterval(() => {}, 1000);",
    (lines omitted)
    HEAD:test/phase3a/architecture-phase3a.test.ts:2056:      ["-c", "(sleep 0.2; printf NOCONN) & exit 0"],
    (lines omitted)
    HEAD:test/phase3a/architecture-phase3a.test.ts:2066:        "let sent = false; process.on('SIGTERM', () => { if (!sent) { sent = true; process.stdout.write('NOCONN'); } }); setInterval(() => {}, 1000);",
    (lines omitted)
    HEAD:test/phase3a/architecture-phase3a.test.ts:2075:      stdout: "NOCONN",
    (lines omitted)
    HEAD:test/phase3a/architecture-phase3a.test.ts:2086:      stdout: "NOCONN",
    (lines omitted)
    HEAD:test/phase3a/architecture-phase3a.test.ts:2113:          "const fs = require('node:fs'); const sock = require('node:path').join(process.env.MADV_RUNTIME_DIR, 'broker.sock'); fs.writeFileSync(sock, ''); process.on('SIGTERM', () => { fs.unlinkSync(sock); process.exit(0); }); process.stdout.write('NOCONN'); setInterval(() => {}, 1000);",
    (lines omitted)
    HEAD:apps/madbridge/test/pty-focus.test.tsx:6:// 3. Global actions require configured modifier/prefix (alt+ by default)
    (lines omitted)
    HEAD:apps/madbridge/test/pty-focus.test.tsx:63:    // alt+1 IS a global action (terminal-deliverable Alt+digit)
    HEAD:apps/madbridge/test/pty-focus.test.tsx:64:    expect(isGlobalAction("alt+1", bindings)).toBe(true);
    HEAD:apps/madbridge/test/pty-focus.test.tsx:65:    expect(isGlobalAction("alt+2", bindings)).toBe(true);
    HEAD:apps/madbridge/test/pty-focus.test.tsx:66:    expect(isGlobalAction("alt+3", bindings)).toBe(true);
    HEAD:apps/madbridge/test/pty-focus.test.tsx:67:    expect(isGlobalAction("alt+4", bindings)).toBe(true);
    HEAD:apps/madbridge/test/pty-focus.test.tsx:68:    expect(isGlobalAction("alt+5", bindings)).toBe(true);
    HEAD:apps/madbridge/test/pty-focus.test.tsx:69:    expect(isGlobalAction("alt+y", bindings)).toBe(true);
    HEAD:apps/madbridge/test/pty-focus.test.tsx:70:    expect(isGlobalAction("alt+n", bindings)).toBe(true);
    HEAD:apps/madbridge/test/pty-focus.test.tsx:71:    expect(isGlobalAction("alt+q", bindings)).toBe(true);
    (lines omitted)
    HEAD:apps/madbridge/test/pty-focus.test.tsx:73:    // resolveKey returns the action for alt+ prefixed keys
    HEAD:apps/madbridge/test/pty-focus.test.tsx:74:    expect(resolveKey("alt+1", bindings)).toBe("seat-builder");
    HEAD:apps/madbridge/test/pty-focus.test.tsx:75:    expect(resolveKey("alt+2", bindings)).toBe("seat-architect");
    HEAD:apps/madbridge/test/pty-focus.test.tsx:76:    expect(resolveKey("alt+3", bindings)).toBe("seat-operator");
    HEAD:apps/madbridge/test/pty-focus.test.tsx:77:    expect(resolveKey("alt+4", bindings)).toBe("focus-antigravity");
    HEAD:apps/madbridge/test/pty-focus.test.tsx:78:    expect(resolveKey("alt+5", bindings)).toBe("focus-events");
    HEAD:apps/madbridge/test/pty-focus.test.tsx:79:    expect(resolveKey("alt+y", bindings)).toBe("accept-approval");
    HEAD:apps/madbridge/test/pty-focus.test.tsx:80:    expect(resolveKey("alt+n", bindings)).toBe("reject-approval");
    HEAD:apps/madbridge/test/pty-focus.test.tsx:81:    expect(resolveKey("alt+q", bindings)).toBe("quit");
    (lines omitted)
    HEAD:apps/madbridge/test/pty-focus.test.tsx:86:    process.env.FOUNDER_TUI_KEYS = "alt+a:focus-claude,alt+s:focus-antigravity";
    (lines omitted)
    HEAD:apps/madbridge/test/pty-focus.test.tsx:89:    expect(resolveKey("alt+a", bindings)).toBe("focus-claude");
    HEAD:apps/madbridge/test/pty-focus.test.tsx:90:    expect(resolveKey("alt+s", bindings)).toBe("focus-antigravity");
    HEAD:apps/madbridge/test/pty-focus.test.tsx:91:    // Default alt+1 should NOT be in custom bindings
    HEAD:apps/madbridge/test/pty-focus.test.tsx:92:    expect(resolveKey("alt+1", bindings)).toBeNull();
    (lines omitted)
    HEAD:apps/madbridge/test/pty-focus.test.tsx:97:  test("default keybindings all require alt+ or ctrl+ prefix", () => {
    (lines omitted)
    HEAD:apps/madbridge/test/pty-focus.test.tsx:99:    // deliberate ctrl+ global alongside the alt+ set.
    (lines omitted)
    HEAD:apps/madbridge/test/pty-focus.test.tsx:102:        binding.key.startsWith("alt+") || binding.key.startsWith("ctrl+");
    (lines omitted)
    HEAD:apps/madbridge/test/pty-focus.test.tsx:109:  test("translateKeyEvent produces alt+digit for meta+digit", () => {
    (lines omitted)
    HEAD:apps/madbridge/test/pty-focus.test.tsx:112:    expect(translateKeyEvent({ name: "1", ctrl: false, meta: true, shift: false })).toBe("alt+1");
    HEAD:apps/madbridge/test/pty-focus.test.tsx:113:    expect(translateKeyEvent({ name: "2", ctrl: false, meta: true, shift: false })).toBe("alt+2");
    HEAD:apps/madbridge/test/pty-focus.test.tsx:114:    expect(translateKeyEvent({ name: "y", ctrl: false, meta: true, shift: false })).toBe("alt+y");
    (lines omitted)
    HEAD:apps/madbridge/test/pty-focus.test.tsx:117:  test("translateKeyEvent produces ctrl+ for ctrl keys", () => {
    HEAD:apps/madbridge/test/pty-focus.test.tsx:118:    expect(translateKeyEvent({ name: "c", ctrl: true, meta: false, shift: false })).toBe("ctrl+c");
    (lines omitted)
    HEAD:apps/madbridge/test/pty-focus.test.tsx:127:  test("translateKeyEvent round-trips through resolveKey for alt+ bindings", () => {
    (lines omitted)
    HEAD:apps/madbridge/test/pty-focus.test.tsx:133:    expect(translated).toBe("alt+1");

### Imports and calls at the binding base

Application live imports are confined to App and live/. Composition and subscription calls in apps are definitions only. Supervisor index imports in apps are confined to live/. Private broker seam imports occur only in test files and helpers. The source declarations below identify the seams.

    HEAD:apps/madbridge/src/tui/App.tsx:41:import { PaneLine } from "./live/line-buffer";
    HEAD:apps/madbridge/src/tui/App.tsx:42:import { usePaneOutput } from "./live/retention";
    HEAD:apps/madbridge/src/tui/live/composition.ts:7:import { settingsSources } from "./settings-sources";
    HEAD:apps/madbridge/src/tui/live/settings-sources.ts:3:import { managedSettingsDirectory } from "./managed-settings";
    HEAD:apps/madbridge/src/tui/live/subscribe.ts:5:import { clientSnapshotToProjection } from "./projection";
    HEAD:scripts/phase3b/m3-evidence.tsx:3:import { PaneRetention } from "../../apps/madbridge/src/tui/live/retention";
    HEAD:scripts/phase3b/recorded-frames.tsx:8:import { composeLiveSession } from "../../apps/madbridge/src/tui/live/composition";
    HEAD:scripts/phase3b/recorded-frames.tsx:9:import { clientSnapshotToProjection } from "../../apps/madbridge/src/tui/live/projection";
    HEAD:test/phase3b/child-end.ts:5:import { createStartAttesters, composeLiveSession } from "../../apps/madbridge/src/tui/live/composition";
    HEAD:test/phase3b/ended-observation.tsx:4:import { subscribeToClient } from "../../apps/madbridge/src/tui/live/subscribe";
    HEAD:test/phase3b/ended-stream.test.tsx:4:import { clientSnapshotToProjection } from "../../apps/madbridge/src/tui/live/projection";
    HEAD:test/phase3b/pacing-settlement.test.ts:4:import { subscribeToClient } from "../../apps/madbridge/src/tui/live/subscribe";
    HEAD:test/phase3b/pane-client.ts:4:import { clientSnapshotToProjection } from "../../apps/madbridge/src/tui/live/projection";
    HEAD:test/phase3b/projection.test.ts:4:import { clientSnapshotToProjection as project } from "../../apps/madbridge/src/tui/live/projection";
    HEAD:test/phase3b/retention.test.tsx:5:import { PaneRetention } from "../../apps/madbridge/src/tui/live/retention";
    HEAD:test/phase3b/scenarios.ts:4:import { composeLiveSession, createStartAttesters } from "../../apps/madbridge/src/tui/live/composition";
    HEAD:test/phase3b/settings-sources.test.ts:4:import { managedSettingsDirectory } from "../../apps/madbridge/src/tui/live/managed-settings";
    HEAD:test/phase3b/settings-sources.test.ts:5:import { settingsSources } from "../../apps/madbridge/src/tui/live/settings-sources";
    HEAD:test/phase3b/subscribe.test.ts:3:import { subscribeToClient } from "../../apps/madbridge/src/tui/live/subscribe";
    HEAD:test/phase3b/transport.ts:5:import { createStartAttesters } from "../../apps/madbridge/src/tui/live/composition";
    HEAD:test/phase3b/usable-input.tsx:3:import { subscribeToClient } from "../../apps/madbridge/src/tui/live/subscribe";

    HEAD:apps/madbridge/src/tui/live/composition.ts:54:export async function composeLiveSession(start: Start): Promise<Result> {
    HEAD:apps/madbridge/src/tui/live/subscribe.ts:7:export function subscribeToClient(client: BrokerClient) {
    HEAD:scripts/phase3b/recorded-frames.tsx:17:    const outcome = await composeLiveSession({ ...f.start, async present(presented) {
    HEAD:test/phase3b/child-end.ts:91:      const built = await composeLiveSession({ ...f.start, present: client => observeActive(client) });
    HEAD:test/phase3b/ended-observation.tsx:54:  const off = subscribeToClient(source)(state => { if (state.connected === false) ended.resolve(state); });
    HEAD:test/phase3b/pacing-settlement.test.ts:10:  const off = subscribeToClient(snapshotReader(async () => ownedSource()))(() => first.resolve());
    HEAD:test/phase3b/scenarios.ts:58:      outcome = await composeLiveSession({ envelope: f.envelope, preflight: { ...f.input, signal: controller.signal },
    HEAD:test/phase3b/scenarios.ts:124:    const starting = composeLiveSession({
    HEAD:test/phase3b/subscribe.test.ts:44:  const off = subscribeToClient(source.client)(frame => { seen.push(frame); });
    HEAD:test/phase3b/subscribe.test.ts:62:    const off = subscribeToClient(source.client)(frame => { seen.push(frame); });
    HEAD:test/phase3b/subscribe.test.ts:78:    const off = subscribeToClient(source.client)(frame => { seen.push(frame); });
    HEAD:test/phase3b/subscribe.test.ts:90:  const off = subscribeToClient(source.client)(frame => { seen.push(frame); });
    HEAD:test/phase3b/subscribe.test.ts:99:  const stop = subscribeToClient(parked.client)(frame => { late.push(frame); });
    HEAD:test/phase3b/usable-input.tsx:14:      getSnapshot: t.client.getSnapshot, subscribe: subscribeToClient(t.client),

    HEAD:apps/madbridge/src/tui/live/composition.ts:6:  type PartialBuildState, type PreflightInput } from "../../../../../packages/supervisor/src/index";
    HEAD:apps/madbridge/src/tui/live/subscribe.ts:3:import { waitForSnapshotTick } from "../../../../../packages/supervisor/src/index";
    HEAD:packages/adapter-madv-surface/test/exit-causes.test.ts:7:import { runLiveTransactionalBuild, runPurePreflight } from "../../supervisor/src/index";
    HEAD:test/phase3b/child-end.ts:6:import { runLiveTransactionalBuild, runPurePreflight } from "../../packages/supervisor/src/index";
    HEAD:test/phase3b/malformed-observation.ts:3:import type { BuildResult } from "../../packages/supervisor/src/index";
    HEAD:test/phase3b/offline.ts:5:import { rollbackBuild, type BuildResult, type LaunchPlan } from "../../packages/supervisor/src/index";
    HEAD:test/phase3b/pacing-settlement.test.ts:2:import * as supervisor from "../../packages/supervisor/src/index";
    HEAD:test/phase3b/preflight-input.ts:5:import type { PreflightInput } from "../../packages/supervisor/src/index";
    HEAD:test/phase3b/scenarios.ts:5:import { runPurePreflight, runLiveTransactionalBuild } from "../../packages/supervisor/src/index";
    HEAD:test/phase3b/separation.test.ts:5:import { runTransactionalBuild } from "../../packages/supervisor/src/index";
    HEAD:test/phase3b/transport.ts:6:import { runLiveTransactionalBuild, runPurePreflight } from "../../packages/supervisor/src/index";

    HEAD:packages/broker/src/in-process-client.ts:34:// "no insertion" is `unsafeTestOnlyIngestOutputFrame`, an explicitly
    HEAD:packages/broker/src/in-process-client.ts:50:// seams feed the same check. `unsafeTestOnlyIngestOutputFrame` stamps the
    HEAD:packages/broker/src/in-process-client.ts:55:// `unsafeTestOnlyIngestRawOutputFrame` and `unsafeTestOnlyOfferSnapshotSeq`,
    HEAD:packages/broker/src/in-process-client.ts:513:export function unsafeTestOnlyIngestOutputFrame(
    HEAD:packages/broker/src/in-process-client.ts:524: * valid frame is queued and delivered as unsafeTestOnlyIngestOutputFrame
    HEAD:packages/broker/src/in-process-client.ts:530:export async function unsafeTestOnlyIngestRawOutputFrame(
    HEAD:packages/broker/src/in-process-client.ts:545:export async function unsafeTestOnlyOfferSnapshotSeq(
    HEAD:packages/broker/src/pty-host-supervisor.ts:87:export function unsafeTestOnlyInjectHostOutput(handle: PtyHostHandle, bytes: Uint8Array): void {
    HEAD:packages/broker/src/pty-host-supervisor.ts:107:export function subscriberCountForTest(handle: PtyHostHandle): number {
    HEAD:packages/broker/src/pty-host-supervisor.ts:115: * `subscriberCountForTest`. The round-12 stale-waiter regression needs to
    HEAD:packages/broker/src/pty-host-supervisor.ts:120:export function waiterCountForTest(handle: PtyHostHandle): number {
    HEAD:packages/broker/src/pty-host-supervisor.ts:127: * package barrel, exactly like `subscriberCountForTest`.
    HEAD:packages/broker/src/pty-host-supervisor.ts:138:export function closeStdinCallCountForTest(handle: PtyHostHandle): number {
    HEAD:packages/broker/src/pty-host-supervisor.ts:153:export function terminateSendCountForTest(handle: PtyHostHandle): number {
    HEAD:packages/broker/src/pty-host-supervisor.ts:220:export function escalationPhaseForTest(handle: PtyHostHandle): EscalationPhase {
    HEAD:packages/broker/src/pty-host-supervisor.ts:265:export function pendingAckRegisteredForTest(handle: PtyHostHandle): boolean {
    HEAD:packages/broker/src/pty-host-supervisor.ts:871:   * against `closeStdinCallCountForTest`, which counts at the real call
    HEAD:packages/broker/src/in-process-client.ts:34:// "no insertion" is `unsafeTestOnlyIngestOutputFrame`, an explicitly
    HEAD:packages/broker/src/in-process-client.ts:50:// seams feed the same check. `unsafeTestOnlyIngestOutputFrame` stamps the
    HEAD:packages/broker/src/in-process-client.ts:513:export function unsafeTestOnlyIngestOutputFrame(
    HEAD:packages/broker/src/in-process-client.ts:524: * valid frame is queued and delivered as unsafeTestOnlyIngestOutputFrame
    HEAD:packages/broker/test/in-process-client.test.ts:16:import { createInProcessBrokerClient, unsafeTestOnlyIngestOutputFrame } from "../src/in-process-client";
    HEAD:packages/broker/test/in-process-client.test.ts:349:  unsafeTestOnlyIngestOutputFrame(client, WRITER_A, new Uint8Array([1]));
    HEAD:packages/broker/test/in-process-client.test.ts:350:  unsafeTestOnlyIngestOutputFrame(client, WRITER_A, new Uint8Array([2]));
    HEAD:packages/broker/test/in-process-client.test.ts:351:  unsafeTestOnlyIngestOutputFrame(client, WRITER_B, new Uint8Array([9]));
    HEAD:packages/broker/test/in-process-client.test.ts:367:  unsafeTestOnlyIngestOutputFrame(client, WRITER_A, new Uint8Array([3]));
    HEAD:packages/broker/test/in-process-client.test.ts:375:  unsafeTestOnlyIngestOutputFrame(client, WRITER_B, source);
    HEAD:packages/broker/test/in-process-client.test.ts:376:  unsafeTestOnlyIngestOutputFrame(twin, WRITER_B, source);
    HEAD:packages/broker/test/in-process-client.test.ts:883:  const returned: unknown = unsafeTestOnlyIngestOutputFrame(client, WRITER_A, new Uint8Array([2]));
    HEAD:packages/broker/test/in-process-client.test.ts:897:  unsafeTestOnlyIngestOutputFrame(client, WRITER_A, new Uint8Array([3]));
    HEAD:packages/broker/test/in-process-client.test.ts:909:  expect(() => unsafeTestOnlyIngestOutputFrame(client, WRITER_A, -1 as unknown as Uint8Array)).toThrow(RangeError);
    HEAD:test/phase3a/runtime-harness.ts:18:import { SequenceInvariantError, unsafeTestOnlyIngestOutputFrame, unsafeTestOnlyIngestRawOutputFrame,
    HEAD:test/phase3a/runtime-harness.ts:522:            unsafeTestOnlyIngestOutputFrame(underlying, host.executionId, fact.bytes);
    HEAD:packages/broker/src/in-process-client.ts:55:// `unsafeTestOnlyIngestRawOutputFrame` and `unsafeTestOnlyOfferSnapshotSeq`,
    HEAD:packages/broker/src/in-process-client.ts:530:export async function unsafeTestOnlyIngestRawOutputFrame(
    HEAD:packages/broker/test/in-process-client.test.ts:781:  const error = await rejectionOf(inProcess.unsafeTestOnlyIngestRawOutputFrame(client, gap));
    HEAD:packages/broker/test/in-process-client.test.ts:793:  expectSequenceError(await rejectionOf(inProcess.unsafeTestOnlyIngestRawOutputFrame(client, gap)), "gap", "output");
    HEAD:packages/broker/test/in-process-client.test.ts:852:  expect(await inProcess.unsafeTestOnlyIngestRawOutputFrame(client, first)).toBeUndefined();
    HEAD:packages/broker/test/in-process-client.test.ts:860:  const error = await rejectionOf(inProcess.unsafeTestOnlyIngestRawOutputFrame(client, duplicate));
    HEAD:packages/broker/test/in-process-client.test.ts:872:  const again = await rejectionOf(inProcess.unsafeTestOnlyIngestRawOutputFrame(client, duplicate));
    HEAD:packages/broker/test/in-process-client.test.ts:933:  const error = await rejectionOf(inProcess.unsafeTestOnlyIngestRawOutputFrame(client, foreign));
    HEAD:packages/broker/test/in-process-client.test.ts:946:  expectSequenceError(await rejectionOf(inProcess.unsafeTestOnlyIngestRawOutputFrame(client, next)), "gap", "output");
    HEAD:test/phase3a/runtime-harness.ts:18:import { SequenceInvariantError, unsafeTestOnlyIngestOutputFrame, unsafeTestOnlyIngestRawOutputFrame,
    HEAD:test/phase3a/runtime-harness.ts:657:                await unsafeTestOnlyIngestRawOutputFrame(underlying, { ...frame, outputSeq: ++builderOutputSeq });
    HEAD:test/phase3a/runtime-harness.ts:660:                await unsafeTestOnlyIngestRawOutputFrame(underlying, { ...frame, outputSeq: offered });
    HEAD:test/phase3b/producer.test.ts:2:import { unsafeTestOnlyIngestRawOutputFrame } from "../../packages/broker/src/in-process-client";
    HEAD:test/phase3b/producer.test.ts:20:      await expect(unsafeTestOnlyIngestRawOutputFrame(t.client, frame)).rejects.toThrow();
    HEAD:packages/broker/src/in-process-client.ts:55:// `unsafeTestOnlyIngestRawOutputFrame` and `unsafeTestOnlyOfferSnapshotSeq`,
    HEAD:packages/broker/src/in-process-client.ts:545:export async function unsafeTestOnlyOfferSnapshotSeq(
    HEAD:packages/broker/test/in-process-client.test.ts:820:  expect(await inProcess.unsafeTestOnlyOfferSnapshotSeq(client, 3)).toBeUndefined();
    HEAD:packages/broker/test/in-process-client.test.ts:822:  const error = await rejectionOf(inProcess.unsafeTestOnlyOfferSnapshotSeq(client, 1));
    HEAD:test/phase3a/runtime-harness.ts:19:  unsafeTestOnlyOfferSnapshotSeq } from "../../packages/broker/src/in-process-client";
    HEAD:test/phase3a/runtime-harness.ts:653:                await unsafeTestOnlyOfferSnapshotSeq(underlying, Number.MAX_SAFE_INTEGER);
    HEAD:packages/broker/src/pty-host-supervisor.ts:87:export function unsafeTestOnlyInjectHostOutput(handle: PtyHostHandle, bytes: Uint8Array): void {
    HEAD:test/phase3b/malformed-observation.ts:5:import { unsafeTestOnlyInjectHostOutput } from "../../packages/broker/src/pty-host-supervisor";
    HEAD:test/phase3b/malformed-observation.ts:50:        unsafeTestOnlyInjectHostOutput(host.handle, malformedFacts[fault]);
    HEAD:packages/broker/src/pty-host-supervisor.ts:107:export function subscriberCountForTest(handle: PtyHostHandle): number {
    HEAD:packages/broker/src/pty-host-supervisor.ts:115: * `subscriberCountForTest`. The round-12 stale-waiter regression needs to
    HEAD:packages/broker/src/pty-host-supervisor.ts:127: * package barrel, exactly like `subscriberCountForTest`.
    HEAD:packages/broker/test/pty-host-supervisor.test.ts:13:import { closeStdinCallCountForTest, escalateWedgedHost, escalationPhaseForTest, pendingAckRegisteredForTest, spawnPtyHost, subscriberCountForTest, terminateSendCountForTest, waiterCountForTest } from "../src/pty-host-supervisor";
    HEAD:packages/broker/test/pty-host-supervisor.test.ts:404:    expect(subscriberCountForTest(handle)).toBe(0);
    HEAD:packages/broker/test/pty-host-supervisor.test.ts:408:    expect(subscriberCountForTest(handle)).toBe(0);
    HEAD:packages/broker/test/pty-host-supervisor.test.ts:413:    expect(subscriberCountForTest(handle)).toBe(1);
    HEAD:packages/broker/test/pty-host-supervisor.test.ts:421:    expect(subscriberCountForTest(handle)).toBe(0);
    HEAD:packages/broker/test/pty-host-supervisor.test.ts:426:    expect(subscriberCountForTest(handle)).toBe(0);
    HEAD:packages/broker/test/pty-host-supervisor.test.ts:481:    expect(subscriberCountForTest(handle)).toBe(1);
    HEAD:packages/broker/test/pty-host-supervisor.test.ts:535:    expect(subscriberCountForTest(handle)).toBe(1);
    HEAD:packages/broker/src/pty-host-supervisor.ts:120:export function waiterCountForTest(handle: PtyHostHandle): number {
    HEAD:packages/broker/test/pty-host-supervisor.test.ts:13:import { closeStdinCallCountForTest, escalateWedgedHost, escalationPhaseForTest, pendingAckRegisteredForTest, spawnPtyHost, subscriberCountForTest, terminateSendCountForTest, waiterCountForTest } from "../src/pty-host-supervisor";
    HEAD:packages/broker/test/pty-host-supervisor.test.ts:522:    expect(waiterCountForTest(handle)).toBe(1);
    HEAD:packages/broker/test/pty-host-supervisor.test.ts:534:    expect(waiterCountForTest(handle)).toBe(0);
    HEAD:packages/broker/src/pty-host-supervisor.ts:138:export function closeStdinCallCountForTest(handle: PtyHostHandle): number {
    HEAD:packages/broker/src/pty-host-supervisor.ts:871:   * against `closeStdinCallCountForTest`, which counts at the real call
    HEAD:packages/broker/test/pty-host-supervisor.test.ts:13:import { closeStdinCallCountForTest, escalateWedgedHost, escalationPhaseForTest, pendingAckRegisteredForTest, spawnPtyHost, subscriberCountForTest, terminateSendCountForTest, waiterCountForTest } from "../src/pty-host-supervisor";
    HEAD:packages/broker/test/pty-host-supervisor.test.ts:879:    expect(closeStdinCallCountForTest(handle)).toBe(0);
    HEAD:packages/broker/test/pty-host-supervisor.test.ts:933:    expect(closeStdinCallCountForTest(handle)).toBe(0);
    HEAD:packages/broker/test/pty-host-supervisor.test.ts:951:    expect(closeStdinCallCountForTest(handle)).toBe(0);
    HEAD:packages/broker/test/pty-host-supervisor.test.ts:1017:    expect(closeStdinCallCountForTest(handle)).toBe(1);
    HEAD:packages/broker/test/pty-host-supervisor.test.ts:1101:    expect(closeStdinCallCountForTest(handle)).toBe(0);
    HEAD:packages/broker/test/pty-host-supervisor.test.ts:1429:    const closesBefore = closeStdinCallCountForTest(handle);
    HEAD:packages/broker/test/pty-host-supervisor.test.ts:1433:    expect(closeStdinCallCountForTest(handle)).toBe(closesBefore);
    HEAD:packages/broker/test/pty-host-supervisor.test.ts:1578:    const closesAfterFirst = closeStdinCallCountForTest(handle);
    HEAD:packages/broker/test/pty-host-supervisor.test.ts:1588:    expect(closeStdinCallCountForTest(handle)).toBe(closesAfterFirst);
    HEAD:test/phase3b/dispatch.test.ts:2:import { closeStdinCallCountForTest } from "../../packages/broker/src/pty-host-supervisor";
    HEAD:test/phase3b/dispatch.test.ts:49:        expect(closeStdinCallCountForTest(host.handle)).toBeGreaterThan(0);
    HEAD:packages/broker/src/pty-host-supervisor.ts:153:export function terminateSendCountForTest(handle: PtyHostHandle): number {
    HEAD:packages/broker/test/pty-host-supervisor.test.ts:13:import { closeStdinCallCountForTest, escalateWedgedHost, escalationPhaseForTest, pendingAckRegisteredForTest, spawnPtyHost, subscriberCountForTest, terminateSendCountForTest, waiterCountForTest } from "../src/pty-host-supervisor";
    HEAD:packages/broker/test/pty-host-supervisor.test.ts:1488:    const sendsBeforeB = terminateSendCountForTest(handle);
    HEAD:packages/broker/test/pty-host-supervisor.test.ts:1494:    expect(terminateSendCountForTest(handle)).toBe(sendsBeforeB);
    HEAD:packages/broker/test/pty-host-supervisor.test.ts:1579:    const sendsAfterFirst = terminateSendCountForTest(handle);
    HEAD:packages/broker/test/pty-host-supervisor.test.ts:1589:    expect(terminateSendCountForTest(handle)).toBe(sendsAfterFirst);
    HEAD:packages/broker/test/pty-host-supervisor.test.ts:1611:    expect(terminateSendCountForTest(handle)).toBe(0);
    HEAD:packages/broker/test/pty-host-supervisor.test.ts:1625:    expect(terminateSendCountForTest(handle)).toBe(1);
    HEAD:packages/broker/src/pty-host-supervisor.ts:220:export function escalationPhaseForTest(handle: PtyHostHandle): EscalationPhase {
    HEAD:packages/broker/test/pty-host-supervisor.test.ts:13:import { closeStdinCallCountForTest, escalateWedgedHost, escalationPhaseForTest, pendingAckRegisteredForTest, spawnPtyHost, subscriberCountForTest, terminateSendCountForTest, waiterCountForTest } from "../src/pty-host-supervisor";
    HEAD:packages/broker/test/pty-host-supervisor.test.ts:1483:    expect(escalationPhaseForTest(handle)).toBe("delegated");
    HEAD:packages/broker/test/pty-host-supervisor.test.ts:1529:    expect(escalationPhaseForTest(handle)).toBe("delegated");
    HEAD:packages/broker/test/pty-host-supervisor.test.ts:1576:    expect(escalationPhaseForTest(handle)).toBe("terminal");
    HEAD:packages/broker/src/pty-host-supervisor.ts:265:export function pendingAckRegisteredForTest(handle: PtyHostHandle): boolean {
    HEAD:packages/broker/test/acknowledgement-deadline.test.ts:3:import { escalateWedgedHost, pendingAckRegisteredForTest, spawnPtyHost } from "../src/pty-host-supervisor";
    HEAD:packages/broker/test/acknowledgement-deadline.test.ts:142:      expect(pendingAckRegisteredForTest(handle)).toBe(true);
    HEAD:packages/broker/test/pty-host-supervisor.test.ts:13:import { closeStdinCallCountForTest, escalateWedgedHost, escalationPhaseForTest, pendingAckRegisteredForTest, spawnPtyHost, subscriberCountForTest, terminateSendCountForTest, waiterCountForTest } from "../src/pty-host-supervisor";
    HEAD:packages/broker/test/pty-host-supervisor.test.ts:928:    expect(pendingAckRegisteredForTest(handle)).toBe(false);
    HEAD:packages/broker/test/pty-host-supervisor.test.ts:1495:    expect(pendingAckRegisteredForTest(handle)).toBe(false);
    HEAD:packages/broker/test/pty-host-supervisor.test.ts:1631:    expect(pendingAckRegisteredForTest(handle)).toBe(false);
    HEAD:test/phase3b/dispatch-observation.ts:4:import { pendingAckRegisteredForTest } from "../../packages/broker/src/pty-host-supervisor";
    HEAD:test/phase3b/dispatch-observation.ts:18:      frames.push({ kind: frame.kind, pending: pendingAckRegisteredForTest(host.handle),
    HEAD:test/phase3b/dispatch-observation.ts:40:        registered = pendingAckRegisteredForTest(host.handle);
    HEAD:packages/broker/src/index.ts:25:export { spawnPtyHost } from "./pty-host-supervisor";
    HEAD:packages/broker/src/index.ts:26:export type { PtyHostHandle, HostLaunchDescriptor } from "./pty-host-supervisor";
    HEAD:packages/broker/src/index.ts:58:export { createInProcessBrokerClient } from "./in-process-client";
    HEAD:packages/broker/src/index.ts:59:export type { InProcessBrokerClient, StampedBrokerSnapshot } from "./in-process-client";
    HEAD:packages/broker/test/acknowledgement-deadline.test.ts:3:import { escalateWedgedHost, pendingAckRegisteredForTest, spawnPtyHost } from "../src/pty-host-supervisor";
    HEAD:packages/broker/test/acknowledgement-deadline.test.ts:4:import type { EscalationOutcome } from "../src/pty-host-supervisor";
    HEAD:packages/broker/test/in-process-client.test.ts:16:import { createInProcessBrokerClient, unsafeTestOnlyIngestOutputFrame } from "../src/in-process-client";
    HEAD:packages/broker/test/in-process-client.test.ts:17:import type { InProcessBrokerClient, StampedBrokerSnapshot } from "../src/in-process-client";
    HEAD:packages/broker/test/in-process-client.test.ts:20:import * as inProcess from "../src/in-process-client";
    HEAD:packages/broker/test/incident-atomicity.test.ts:10:import { createInProcessBrokerClient } from "../src/in-process-client";
    HEAD:packages/broker/test/pty-host-dotenv.test.ts:5:import { spawnPtyHost } from "../src/pty-host-supervisor";
    HEAD:packages/broker/test/pty-host-supervisor.test.ts:13:import { closeStdinCallCountForTest, escalateWedgedHost, escalationPhaseForTest, pendingAckRegisteredForTest, spawnPtyHost, subscriberCountForTest, terminateSendCountForTest, waiterCountForTest } from "../src/pty-host-supervisor";
    HEAD:packages/broker/test/publish-legality.test.ts:9:import { createInProcessBrokerClient } from "../src/in-process-client";
    HEAD:packages/pty-host/test/launch.test.ts:152:  const { spawnPtyHost } = await import("../../broker/src/pty-host-supervisor");
    HEAD:packages/supervisor/src/build.ts:31:} from "../../broker/src/in-process-client";
    HEAD:packages/supervisor/src/build.ts:38:} from "../../broker/src/pty-host-supervisor";
    HEAD:packages/supervisor/test/build-rollback.test.ts:19:import * as hostModule from "../../broker/src/pty-host-supervisor";
    HEAD:test/phase3a/harness-rollback.test.ts:5:import * as hosts from "../../packages/broker/src/pty-host-supervisor";
    HEAD:test/phase3a/runtime-harness.ts:19:  unsafeTestOnlyOfferSnapshotSeq } from "../../packages/broker/src/in-process-client";
    HEAD:test/phase3a/runtime-harness.ts:20:import { escalateWedgedHost, spawnPtyHost, type EscalationOutcome } from "../../packages/broker/src/pty-host-supervisor";
    HEAD:test/phase3b/dispatch-observation.ts:4:import { pendingAckRegisteredForTest } from "../../packages/broker/src/pty-host-supervisor";
    HEAD:test/phase3b/dispatch.test.ts:2:import { closeStdinCallCountForTest } from "../../packages/broker/src/pty-host-supervisor";
    HEAD:test/phase3b/malformed-observation.ts:5:import { unsafeTestOnlyInjectHostOutput } from "../../packages/broker/src/pty-host-supervisor";
    HEAD:test/phase3b/producer.test.ts:2:import { unsafeTestOnlyIngestRawOutputFrame } from "../../packages/broker/src/in-process-client";
    HEAD:test/phase3b/pty-input-echo.test.ts:4:import { spawnPtyHost } from "../../packages/broker/src/pty-host-supervisor";

## Baseline

The frozen install set only the executable bit on packages/founder-act/src/main.ts. Git checkout restored it and status was clean. The lockfile SHA-256 before and after was a4456b4e2133404912b477ccf0196e4cfa41aed132f117d5ef85d4a25ce99830. The compiler emitted no diagnostics. The load wait and suite shared an approval.

     2159 pass
     0 fail
     28752 expect() calls
    Ran 2159 tests across 178 files. [281.12s]

## Task detail

The last committed tree before implementation is the binding base. B15 joins the controls and the negative controls in one offline slice. All new test files and their reusable observations go in test/phase3b/. The real PTY host runs stand-ins. Its input, storage, settings, managed folders and approved executable directory belong to each fixture. The existing offlineStart and prepareM2 facilities create realpath-resolved private children of the home directory for portable storage and TMPDIR. Synthetic settings and reasons carry no host details. Test renderers receive an offline catalog.

### R1 and R2 — selection, dispatch and result

Add apps/madbridge/src/tui/live/session-control.ts. SessionControl holds selection, snapshot read, outstanding request and the status visible in GovernancePane. Its synchronous key handler consumes one exact byte sequence at a time. Lowercase p, r and c select or replace a verb. CR and LF each confirm. Every other sequence, including Escape, clears a selection. No selection means no confirmation. Leaving governance clears the choice synchronously so focus out and back cannot revive it. App gives each distinct client a distinct control state and reads its display through useSyncExternalStore. Only the governance branch of handlePtyWrite forwards to it. The no-client byte callback and existing line editors keep their behavior. Display the control near the top of both governance-pane branches and at both layout widths, when App supplies the control.

The idle hint is "p pause | r resume | c close". The chosen verb in capitals is followed by " — Enter to send, Esc to cancel". Freeze further input before awaiting getSnapshot. Read sessionId from that confirmation read and use crypto.randomUUID for the commandId. Refuse a failed read with HOST UNAVAILABLE, false with STREAM ENDED and null with NO CONNECTION. No local phase or incident decision. Resume carries no reason. Pause and close carry "Operator confirmed session control." The pending display is the uppercase verb followed by SENT. Success returns to the hint with no result word. A rejected request shows NO RESULT. Nothing retries. A refusal exposes only the code, formatted as in the M3 line buffer:

    invalid_command          INVALID COMMAND
    unauthorized             UNAUTHORIZED
    session_mismatch         SESSION MISMATCH
    execution_not_found      EXECUTION NOT FOUND
    identity_mismatch        IDENTITY MISMATCH
    stale_fencing_token      STALE FENCING TOKEN
    session_not_writable     SESSION NOT WRITABLE
    invalid_dimensions       INVALID DIMENSIONS
    approval_not_pending     APPROVAL NOT PENDING
    incident_active          INCIDENT ACTIVE
    reconciliation_required  RECONCILIATION REQUIRED
    host_unavailable         HOST UNAVAILABLE
    ledger_write_failed      LEDGER WRITE FAILED
    invariant_failure        INVARIANT FAILURE

R1 adds m4-controls.test.tsx and the reusable m4-view.tsx helper. Its test client delegates projection and output to paneClient while capturing requests, varying the confirmation snapshot and holding a response until released. Its real-client case wraps the founder client from openTransport while forwarding requests unchanged. R2 adds m4-results.test.tsx and m4-results.tsx. Observe phases, Event Log text and command IDs, including the paused-close refusal and the subsequent resume and close. The existing subscribeToClient and EventLog supply all ledger rows. Observe the actual request completion and check that governed children have exited. The scripted-result client can return every code or reject with a synthetic error. Evidence captures only the relevant pane rows.

### R3 — approvals

In packages/broker/src/in-process-client.ts inspect the same projected snapshot used by evaluateCommandLegality, after a legal decision. If there is no matching pending ID, return approval_not_pending with detail "approval is not pending". If an unexpected matching pending ID exists, refuse invariant_failure with detail "approval resolution unavailable". Neither branch writes a row. All other command cases and publish retain their dispatch. The tests in m4-approval.test.ts and its m4-approval.ts helper use the real founder client. Observe row count and head before and after the legal command. A wrong-session command must keep session_mismatch. B22 item 5 is tested with R5 so the same rendered observations serve both B19 and B20.

### R4 and R5 — controls and evidence observations

Use new m4-runtime.ts and m4-stand-in.ts helpers for admission and runtime observations and m4-guard.tsx for the rendered decision and local actions. Ports for output and failure observations delegate to the actual installed attesters. No test client replaces a host. All preflight probes have a SIGTERM handler installed before their first output. Data and acknowledgments, snapshots, ledger rows, or child exits trigger observations. A watchdog bounds a missing observation and preserves the data for the assertion. No subsequent scenario starts with a child outstanding.

| Control | Setup and refusal or observation |
| --- | --- |
| 1 | A synthetic pending approval remains in the snapshot with each non-governance pane focused. Both approval keys leave it pending and call neither the resolution callback nor request. At governance focus a bound pending approval resolves once by callback only. Repeat the inert-path observation with the real founder client. |
| 2 | Present an incident over the pending test approval. Check the incident band, absence of a decision surface, and no resolution or request. Exercise the real client as for 1. |
| 3 | R3 verifies approval_not_pending, unchanged ledger and the earlier legality refusal. With no pending approval neither key opens or resolves a decision. R5 observes the callback separately from actual client requests. |
| 4 | Obstruct session storage in the private build folder, after valid stand-in identity/readiness probes. Compose must report the failing build step and exit 1 without presenting a TUI. |
| 5 | Through the live founder client pause, focus the current writer and submit a line. Assert session_not_writable as the result and SESSION NOT WRITABLE in that pane. M3 separately covers the non-writer as unauthorized in test/phase3b/usable-input.test.tsx. |
| 6 | Open and confirm a local model choice and select each seat, observing the UI and recording requests and resolutions. Distinguish an action-triggered request from any initial writer resize. Exercise both clients. |
| 7 | Use madv-surface as the initial writer, properly attest, then send one user input to start its next request. Emit one model_response with absent response_model (identity_unavailable), an Anthropic name (model_refused), a different family (domain_unresolved), a different MiniMax model (identity_mismatch), or a different response domain (identity_mismatch). Other binding fields match. Observe the affected execution, adapter cause, identity_mismatch interruption, closed session and absence of tool activity in each case. |
| 8 | Claude init and first result match the envelope. Its subsequent assistant response has a fresh message ID and another model. Observe the identity_mismatch cause and interruption through the real monitor. This is also plan §2D item 12. |
| 9 | Start with a fresh private capability record. Change the observed binary bytes without changing its probe behavior, or give a different observed CLI version. Expect preflight/capability_record_stale, exit 1 and no present in both cases. |
| 10 | Rehash every altered envelope. Set the second provider equal to the first, or its domain equal to the first, or use claude-code for both distinct execution IDs with distinct provider and domain labels. Expect preflight/envelope_invalid from composition.ts lines 57–59 and task-envelope.ts lines 256–259. For Antigravity second, provide an agy stand-in and allow Claude identity and readiness to succeed. Expect preflight/pair_ineligible from preflight.ts line 194. No presentation in any case. Organization comes from registration at preflight.ts line 216. The three registrations name distinct organizations so a shared organization cannot be encoded in an envelope. |
| 11 | Withhold the response of each attester separately after its real probe passes. Wait for the production deadline. Assert reattestation failure with the surface and deadline, exit 1 and no presentation or activation. Each test has a timeout above the 30-second production deadline. |
| 12 | Deliver synthetic text as a canary to a real build, include a matching value in an exportable ledger payload, and export to an empty disposable folder using a child with entirely synthetic environment. The source must contain the canary. Inspect every exported file, verify the replacement and assert the canary is absent. No default storage root is consulted. |

### R6 and R7 — review findings and fixture

m4-findings.test.tsx exercises the observations in B21.1. For Finding 1, observe the legacy byte callback under an injected client at every focus. For Finding 2 walk TypeScript import edges from the actual CLI, including transitive local and workspace imports, and compare resolved files with the whole live directory. For Finding 4 observe the installed adapter failure callback and the output callback for the same monitored invalid bytes in each adapter. For Finding 5 count nonempty segments separated by lone CR, splitting frames as well. For Finding 6 submit a line and resize with a retained token and a real execution on each false/null snapshot, observing no request and the honest status. For Finding 7 hold the first real host write until the second request has been submitted, then release and observe both acknowledgements and host order. For Finding 8 render a disconnected projection with each non-owned ownership kind and retained identity and token and verify the StatusBar and panes show ended-stream ownership. B4 records Findings 3 and 9.

R7 changes only the second execution_id in main.tsx. m4-fixture.test.ts reads the execution definitions from the fixture snapshot and observes both actors emitted by makeStreamingFixtureSubscribe. It avoids evaluating main.tsx as an entry point. Preserve all other identity fields.

### R8 — evidence

scripts/phase3b/m4-evidence.tsx will call the same scenario observers as the tests, and the existing malformedObservation for both surfaces and both malformed host facts. Additional composed observations give each surface's authentication-expiry and preactivation attestation-failure outcome for plan §2D item 3. The script writes distinct source transcripts to the named evidence directory, then the packet cites their SHA-256 and sanitized excerpts and names the stand-ins or test clients. Relative imports added by the planned runtime helper include packages/supervisor/src/index for preflight and the build, and adapter source where a registered encoder or attester is needed. Test code needing internal broker host observations imports packages/broker/src/pty-host-supervisor. Exact consumers and imports are to be reconciled against the committed files and recorded in both documents. Keep the relative imports M3 already recorded, the absent ledger reason and inert pty_terminate, the lack of a shared organization in the envelope, test-client approval limitations and offline scope.

### Test names and mutation targets

Each row names a test to add in the named requirement commit. Names in braces below expand into separate named cases in the same file.

| R | File under test/phase3b | Test name | B22 | Break |
| --- | --- | --- | --- | --- |
| 1 | m4-controls.test.tsx | Governance selects, replaces, cancels and confirms one control | 1 | 1a, 1b, 1c, 1d, 1e, 1j |
| 1 | m4-controls.test.tsx | Leaving governance cancels selection and other panes send no control | 1 | 1f, 1i |
| 1 | m4-controls.test.tsx | Without a client governance preserves the legacy bytes | 1 | 1g |
| 1 | m4-controls.test.tsx | Confirmation reads the current session and sends one real founder command | 1 | 1d, 1h |
| 1 | m4-controls.test.tsx | Failed and disconnected confirmation reads send nothing and show their status | 1 | 1l |
| 1 | m4-controls.test.tsx | An outstanding confirmation ignores further controls | 1 | 1k |
| 2 | m4-results.test.tsx | Confirmed controls change broker phase and appear in the Event Log | 2, 3 | 2a, 2b, 2c, 2d, 1d |
| 2 | m4-results.test.tsx | Pending, refused and rejected controls show their outcomes without retry | 3 | 3a, 3b, 3c, 3d |
| 3 | m4-approval.test.ts | A legal missing approval writes no ledger row and earlier refusals keep their code | 4, 6 | 4a, 4b, 4c |
| 4 | m4-barrier.test.ts | A failed build barrier names its component and presents no TUI | 6 | 6.4 |
| 4 | m4-writer.test.tsx | Paused writer input is refused in the focused pane | 6 | 6.5 |
| 4 | m4-identity.test.ts | madv-surface interrupts before tools for {missing model, Anthropic model, unknown family, different model, different domain} | 6 | 6.7a, 6.7b, 6.7c, 6.7d, 6.7e respectively |
| 4 | m4-identity.test.ts | Claude interrupts on a mismatched response after matching initialization | 6 | 6.8 |
| 4 | m4-admission.test.ts | A changed madv-surface {hash, version} fails capability admission | 6 | 6.9a, 6.9b respectively |
| 4 | m4-admission.test.ts | A pair with {shared provider, shared domain, one surface twice} fails envelope eligibility | 6 | 6.10a |
| 4 | m4-admission.test.ts | Antigravity second is ineligible after the Claude probes | 6 | 6.10b |
| 4 | m4-deadline.test.ts | Silence from {claude-code, madv-surface} fails attestation before activation | 6 | 6.11 on each surface |
| 4 | m4-export.test.ts | Evidence from the composed runtime redacts the synthetic canary in every file | 6 | 6.12 |
| 5 | m4-guard.test.tsx | Approvals outside governance are inert and a bound approval uses only the callback | 5, 6 | 5a, 5b, 6.1 |
| 5 | m4-guard.test.tsx | An incident disarms the pending decision and takes precedence | 5, 6 | 6.2, 5b |
| 5 | m4-guard.test.tsx | Empty approvals leave both keys inert with the test and founder clients | 5, 6 | 5b |
| 5 | m4-guard.test.tsx | Catalog and seat actions stay local with the test and founder clients | 5, 6 | 6.6a, 6.6b, 5b |
| 6 | m4-findings.test.tsx | A connected client isolates every focus from the legacy byte callback | 7 | 7.1 |
| 6 | m4-findings.test.tsx | No live TUI module is reachable from the command entry point | 7 | 7.2, 7.2b |
| 6 | m4-findings.test.tsx | Both monitors parse the output fact before forwarding its bytes | 7 | 7.4 |
| 6 | m4-findings.test.tsx | A lone carriage return separates retained lines across frames | 7 | 7.5 |
| 6 | m4-findings.test.tsx | Disconnected edits and resizes ignore a retained token and show liveness | 7 | 7.6 |
| 6 | m4-findings.test.tsx | Concurrent commands for one host serialize at its acknowledgement | 7 | 7.7 |
| 6 | m4-findings.test.tsx | Ended non-owned projections show no current owner, writer or token | 7 | 7.8 |
| 7 | m4-fixture.test.ts | Both streamed fixture actors belong to the snapshot executions | 8 | 8a |

The files below are working-tree targets only. After each experiment check the targeted assertion, record all outcomes in its file and restore the committed bytes and clean path status.

- 1a, 1b, 1c, 1d, 1e, 1h, 1j, 1k, 1l — session-control.ts: send at selection, choose pause by default on Enter, preserve a cancelled selection, swap pause and resume, double-dispatch, fixed session ID, ignore replacement, admit input while outstanding, and skip the connected check respectively. 1f, 1g, 1i — App.tsx: forward another pane's input, consume without a client, or retain the selection on blur.
- 2a, 2b, 2c — in-process-client.ts: separately omit the broker action for pause, resume and close. 2d — App.tsx: pass empty rows to each EventLog. Reapply 1d to the composed-control test after R2.
- 3a, 3b, 3c, 3d — session-control.ts: issue a second request on refusal, hide the refusal word, hide the rejection word, or hide the sent verb.
- 4a, 4b, 4c — in-process-client.ts: return success for the missing ID, resolve before checking legality, or persist a pause before refusing.
- 5a — App.tsx: additionally request approval resolution through the client. 5b — packages/broker/src/snapshot.ts: supply a fully shaped synthetic pending approval in the projection.
- 6.1 — keyboard-router.ts: remove the governance focus check. 6.2 — App.tsx and keyboard-router.ts: remove the incident binding, closing, visibility and resolution checks. 6.4 — composition.ts: answer success at the failed build. 6.5 — command-legality.ts: admit writer input while paused. 6.6a, 6.6b — App.tsx: request from seat selection or catalog confirmation.
- 6.7a through 6.7e — packages/adapter-madv-surface/src/index.ts: separately remove the matching missing-model, Anthropic-model, family, model-equality or domain-equality check. 6.8 — packages/adapter-claude-code/src/live.ts: accept other assistant and result models.
- 6.9a — packages/protocol/src/capability-record.ts and packages/storage/src/capability-store.ts: omit the binary hash from both freshness and observed-host lookup. 6.9b — capability-record.ts: omit the version check. 6.10a — task-envelope.ts: omit the pair constraint invocation. 6.10b — preflight.ts: remove the registration probe prerequisite. 6.11 — each adapter's live.ts: separately make its missing attestation response pass on the deadline. 6.12 — packages/supervisor/src/environment.ts: remove exact secret-value replacement.
- 7.1 — App.tsx: pass through before testing the client. 7.2, 7.2b — cli.ts: separately import line-buffer and session-control after the first line. 7.4 — both adapter live.ts files: forward bytes before parsing. 7.5 — retention.ts: recognize only LF. 7.6 — line-buffer.ts: remove its connected guard. 7.7 — in-process-client.ts: dispatch without inFlight serialization. 7.8 — StatusBar.tsx: protect only the owned case after disconnection.
- 8a — main.tsx: restore the binding base's second execution ID.

The log records the first and repeat load windows separately when both are needed. A combined approval for a wait and its command records each in an individual log. Every Bun invocation verifies the pinned executable before starting. A skipped second window has no log.

### First halt and resumption

Baseline log 075 and the 2,159-name list in 094 stand. The working tree was clean at the binding base and no commit had been made. The Founder upheld the halt. The halt adds no verdict or round. The renamed report pr/m4-halt-1-report.md has SHA-256 7a9e3a20d2f8d5b006b694f753ecc8cf979c6027fb9835411251781149ebfd62. The signed resume-m4-1-declined-breaks.md has SHA-256 94847e7ca805178e09f6d5b34487f105493098f9a30c401316938147e8ea0acb. The verified custody and identity checks are logs 099–109.

Resume item 2 supersedes the allocation of the following breaks above. The tests use real composed-runtime checks and stand-ins. The Founder owns the two declined breaks under B12 item 2 and makes and restores them at the last commit in a disposable clone. No substitute experiment is commissioned. Item 2c leaves the other breaks assigned to the builder. Under item 2d any further decline is recorded with its reason and assertion and passes to the Founder. An inconclusive break retains the three-attempt rule.

- 6.9a declined because it would exercise and record a working bypass of executable hash verification in the real launch path. Target test/phase3b/m4-admission.test.ts, “A changed madv-surface hash fails capability admission”, planned line 8, the assertion of preflight refusal and its code.
- 6.11 declined because it would exercise and record a working bypass of attestation in the real launch path. Target test/phase3b/m4-deadline.test.ts, “Silence from claude-code fails attestation before activation” and “Silence from madv-surface fails attestation before activation”, planned shared assertion at line 8 of a failed preactivation outcome.

Log files 016–054 came from one exec at 15:30 local on November 29. Its store helper received only the list of 39 authority filenames. Nothing loaded that list. The Founder ruled it permissible data under item 2e and reserves his review of the one call. The session uses neither storage helper after resumption.

Number 076 was reserved and unused. Under B11 item 5 the first halt report records the receipt correction. Log 097's checks passed. The optional checksum destination of tee was refused by the sandbox. Log 098 corrected the receipt and verified the saved report. Source searches 087 and 088 exited 1 on an unmatched term and 089 joined two excerpts. These are recorded read and reporting outcomes. Some early headers describe the recorded command group. Each original log is retained.

## Opening command record

Every listed log is outside the repository. Each contains the recorded command, host load and exit status. The two UTC clock readings bracket each Bun run. Number 076 was reserved for a second load window or its suite and was unused if 075 contains the suite. Auxiliary source reads and task-detail drafting during the wait and suite did not start Bun.

001-governed-version.log  f7477ad4d3950b0da92b8ffab7ef76b07b1e82b464d2a4d35b9e3591cef082c9  15:27  3 users, load averages: 1.42 2.00 1.97    exit status 0

002-pwd.log  cfebfbfd86f4f91513634ac3323d27f2c91b8e0fa4996a545926638aab48487c  15:27  3 users, load averages: 1.38 1.99 1.96    exit status 0

003-branch.log  d4279355bdf8ff596658fd203a2d0e0972e7c303452e1eefe0878e2f7eb083f4  15:27  3 users, load averages: 1.38 1.99 1.96    exit status 0

004-head.log  0bb6114e6a56500f22d7e21f400e224e17dc52c0c962070e9ee25a63c832835c  15:27  3 users, load averages: 1.38 1.99 1.96    exit status 0

005-git-name.log  e57f4a2dcf12c477d21458b11cb6513e32a15d8339a2510047bc16b4daa224cd  15:27  3 users, load averages: 1.38 1.99 1.96    exit status 0

006-git-email.log  f05bedf42f4ebe582fdcfde019955aba1c211d2345a48026850808d812a83cd3  15:27  3 users, load averages: 1.38 1.99 1.96    exit status 0

007-runtime.log  12a4e1187b5e4138ce51698eb669d247fae80b6afe5bfcdfc59ba09f06ee97ca  15:30  up 8 days,  6:57, 3 users, load averages: 1.55 1.85 1.91  Sun Nov 29 20:30:11 UTC 2026, Sun Nov 29 20:30:11 UTC 2026  exit status 0

008-origin-main.log  1e2ccf64b3299d86873352a6c489b41282d0891a208848c38f7ab16e1e3501bf  15:30  3 users, load averages: 1.94 1.92 1.93    exit status 0

009-base-paths.log  e786eec6e112b4ba8e682f991b10c34dcf23ed9868db3a7f2fcb3ca3ae8cb391  15:30  3 users, load averages: 1.94 1.92 1.93    exit status 0

010-status.log  24424c0657b3c1e558165b2dce97d557c5e317c51385531d9e2318586053f2bc  15:30  3 users, load averages: 1.94 1.92 1.93    exit status 0

011-stash.log  d832f087880f68c57d8222fbc4c56da05bcda30d66357c25e9c3cf70c330719f  15:30  3 users, load averages: 1.94 1.92 1.93    exit status 0

012-remotes.log  4405b222b1250dfa2076afcc71df9d82e68ecdcd56c5e8130ab4e6249340a97a  15:30  3 users, load averages: 1.94 1.92 1.93    exit status 0

013-inventory.log  7cb8d0ead94e1d5005f6a2737d94314a2b09d6939406b0949cd27de7b73e23e2  15:30  3 users, load averages: 1.94 1.92 1.93    exit status 0

014-prompt.log  60fe0f6eac84c9af9799d26cc69d628319407f8d75044932f2a10d7616d12121  15:30  3 users, load averages: 1.94 1.92 1.93    exit status 0

015-platform.log  1d38c94f0169a1a4eb8c575159618ee2487d87444192a5dc77b9d8105e7fe3cb  15:30  3 users, load averages: 1.94 1.92 1.93    exit status 0

016-authority.log  d99f06a07e3ff13597177a24d9aa9301a3a714e09f8237cc344ae13450cb98be  15:30  3 users, load averages: 1.88 1.90 1.92    exit status 0

017-authority.log  08a2b2ef6f34a4012ed84618e61e42fd6d0ff241154b33809bcf85b3d4e01258  15:30  3 users, load averages: 1.88 1.90 1.92    exit status 0

018-authority.log  ee27d931b05a557d19cd81fcc9cbca44cfeb675d604f57b259b7e770115c7e3a  15:30  3 users, load averages: 1.88 1.90 1.92    exit status 0

019-authority.log  14e63b223a991fad41dfcdac8635f260c31bbc00335d6aa79ee9042885bdba69  15:30  3 users, load averages: 1.88 1.90 1.92    exit status 0

020-authority.log  951b67a0f9f5dfb680b7c2fff02ba646ad4fd528dbe99ae994386962333ccbc8  15:30  3 users, load averages: 1.88 1.90 1.92    exit status 0

021-authority.log  0e90594054552b0382418e229c671f9c799c1b46cae2aa1ffa35c53792eed619  15:30  3 users, load averages: 1.88 1.90 1.92    exit status 0

022-authority.log  18b229de79ae18156dd95ecae6576a932d3706d7bb86bfe1174b30d35bd76dee  15:30  3 users, load averages: 1.88 1.90 1.92    exit status 0

023-authority.log  f3291006ace5c389ec4d72ec77f26e648bfb51c9fdae7aa2edd95e7179095210  15:30  3 users, load averages: 1.88 1.90 1.92    exit status 0

024-authority.log  d3ffa03751a634b84672d24ecaac970c00d4e87c5b7594d31f0f75df76b36e5b  15:30  3 users, load averages: 1.88 1.90 1.92    exit status 0

025-authority.log  aba5363d77745681a49ec35ae1f437a9c74b57cc4fe8b3e8480b424f6aabef7c  15:30  3 users, load averages: 1.88 1.90 1.92    exit status 0

026-authority.log  45d8f948eb4ff41e933d0686837e8837c2473216997330f60a69de8b527f203a  15:30  3 users, load averages: 1.88 1.90 1.92    exit status 0

027-authority.log  7fb4193317a1c53e45d1a20d80c37eeeacb0999c6bcd4892ca6b38b2f70f9b3c  15:30  3 users, load averages: 1.88 1.90 1.92    exit status 0

028-authority.log  ed10aa347b470fc094d66a201c4b5bef0d4bde7072af6a25520610039f2e0b45  15:30  3 users, load averages: 1.88 1.90 1.92    exit status 0

029-authority.log  f1c422baec2427ae0a2d18f29def84b5becd9a95c3fe2b3a6d0ad65873d81503  15:30  3 users, load averages: 1.88 1.90 1.92    exit status 0

030-authority.log  3496bac58abcb5232a4072b917ff1c5d729235946da82e989c29beb2c0e1d179  15:30  3 users, load averages: 1.88 1.90 1.92    exit status 0

031-authority.log  65eb9d9237314ddc0537a1cbe8e682761535dbc0ab0112e780e853a92afc5a80  15:30  3 users, load averages: 1.88 1.90 1.92    exit status 0

032-authority.log  185cdf496eb501096fbbba9fbee41b526a9cfb2fd3a58c699e82bdb804fa246e  15:30  3 users, load averages: 1.88 1.90 1.92    exit status 0

033-authority.log  e5e4631449029e1ffb368313aa77f603717982dcbb2fd68dc3d7df079a39faca  15:30  3 users, load averages: 1.88 1.90 1.92    exit status 0

034-authority.log  d638110515e81a0299aaf4e555296e873881513d656d727e003a11c436e2dd41  15:30  3 users, load averages: 1.88 1.90 1.92    exit status 0

035-authority.log  04da455e951915eec36c32506bfd0fe91b28d533922814f3597f8f6aac7ec044  15:30  3 users, load averages: 1.88 1.90 1.92    exit status 0

036-authority.log  6ce33da61a4894eb398658ba64f733c923cc8daea8c6511784359dc28edc05b8  15:30  3 users, load averages: 1.88 1.90 1.92    exit status 0

037-authority.log  a3de6db4ad41cb797d251100964c5641e23fad4d7019470af84e782cb86eea5a  15:30  3 users, load averages: 1.88 1.90 1.92    exit status 0

038-authority.log  491198810645d6b4488903eb4620a325a85632269302d0954bb216e66904bb2b  15:30  3 users, load averages: 1.88 1.90 1.92    exit status 0

039-authority.log  309dbce7c95ca29b5610c580454eb6fa88eae7e0c0d113091b2874db8265ec2a  15:30  3 users, load averages: 1.88 1.90 1.92    exit status 0

040-authority.log  e47ea3b56dc8421cd4527a1a94cbfda0c439d94a5b07c38d580684ca6dce13ef  15:30  3 users, load averages: 1.88 1.90 1.92    exit status 0

041-authority.log  6c37464b3de60bb74e464e3d4fe04b1e24105110112eac95c54945a9282510bb  15:30  3 users, load averages: 1.88 1.90 1.92    exit status 0

042-authority.log  80021b0c1a1098e478e5ab38c759b2ae2c86314318fcd67a35056637d804240d  15:30  3 users, load averages: 1.88 1.90 1.92    exit status 0

043-authority.log  f1ff8fbd51a5ab6635a4d5ac50a92912477d1b0db11d006003382d6f30e9b0cc  15:30  3 users, load averages: 1.88 1.90 1.92    exit status 0

044-authority.log  58535a68ef9aed445085ec2e08c9c99895e9afebaba596d943e57e1107417c5d  15:30  3 users, load averages: 1.88 1.90 1.92    exit status 0

045-authority.log  7bdf3feffa84cad2404b62db3be3e4dfa90bc3072325a87944c46f2f32c818e9  15:30  3 users, load averages: 1.88 1.90 1.92    exit status 0

046-authority.log  08297d56188fba3dada881f5e93ef23ff01ba7bb481b815c52401ed0cd61a482  15:30  3 users, load averages: 1.88 1.90 1.92    exit status 0

047-authority.log  e92456f497608f328a77a9f76966d99d83aecff96461b33fd6af6fca379c99f2  15:30  3 users, load averages: 1.88 1.90 1.92    exit status 0

048-authority.log  9228c27828913b2f4c14e1d5ab11a1f18b4ea10ec8fc1c4071ade3a97ab9b880  15:30  3 users, load averages: 1.88 1.90 1.92    exit status 0

049-authority.log  bccc8997e9bbb73db9ea2d93d5c7f7e6eb80d857d2a2b00324430bf63a2f2705  15:30  3 users, load averages: 1.88 1.90 1.92    exit status 0

050-authority.log  c0a3cfc90303e706ae0f19db1e3396b36d3b818f905f1f59caa41dbb1e63136a  15:30  3 users, load averages: 1.88 1.90 1.92    exit status 0

051-authority.log  53d974bdb8ece8e8e0347447041938add2a1ad4edf924c83b0db226a14557c48  15:30  3 users, load averages: 1.88 1.90 1.92    exit status 0

052-authority.log  045cebb755c1bff258b1843f5bf961f113270bb89a662c22e08e495d28c91463  15:30  3 users, load averages: 1.88 1.90 1.92    exit status 0

053-authority.log  c42f6b5a55c3eb1f333be9cb26b18b73ddfa746a91b5d44694a1265180d3f457  15:30  3 users, load averages: 1.88 1.90 1.92    exit status 0

054-authority.log  7739439fb7dc3b2549aa0daff1463df382eb80b0090cc135bd28a9761e045d39  15:30  3 users, load averages: 1.88 1.90 1.92    exit status 0

055-record-ruling.log  160586c46810bb81e6560a936a9caa7e14bd4530b836d321b147e5fcaa395b12  15:31  3 users, load averages: 1.81 1.89 1.91    exit status 0

056-commission-clauses.log  5b659ca9275b088f0cf22cd724b954e7e2f2602823f5f81946a55222c303a8ee  15:31  3 users, load averages: 1.74 1.87 1.91    exit status 0

057-authority-check.log  71095c7d19cdbacab72618d6321d9fc04bc1278a0f087c0ed16b2c889a12492a  15:31  3 users, load averages: 1.85 1.88 1.91    exit status 0

058-code-citations.log  97694a72411a321a3b8b462eda9d8501922c11e814b0ca4249b7746f188c2112  15:31  3 users, load averages: 2.43 2.03 1.96    exit status 0

059-live-importers.log  c2c4c716ffdd55294261e5deb1b2e9785831b268f0c9d0b1f2b07575ed18b1c7  15:32  3 users, load averages: 2.24 2.01 1.96    exit status 0

060-live-calls.log  2972c1c669e829f7c4beb18a1fb99bb9ac60f73a70a90034f7aeadee3d63979b  15:32  3 users, load averages: 2.24 2.01 1.96    exit status 0

061-supervisor-importers.log  692db7fc05c52a76737033299e3aafe166bace0675210ea245b2dd83c4eb96d6  15:32  3 users, load averages: 2.24 2.01 1.96    exit status 0

062-test-seams.log  8b983635bc43ab550a45024b5956eb862c8d04561152f3586a846c02fce66cf6  15:32  3 users, load averages: 2.24 2.01 1.96    exit status 0

063-digest-pins.log  ae4c9d90da568826d6224d4a7c389955b4b802d0b361454cf3a38871a1345dd5  15:32  3 users, load averages: 2.24 2.01 1.96    exit status 0

064-signatures.log  6d2d6c02c0326adf1744beaf5bc0844be4942e8771cd398ae67a495b87249889  15:32  3 users, load averages: 2.24 2.01 1.96    exit status 0

065-adapter-outcomes.log  035a84cc7cab088560c94f612b1512327e99919c1f7c823b64783d05f6ba0aaf  15:32  3 users, load averages: 2.24 2.01 1.96    exit status 0

066-composition-and-fixtures.log  e148783dcc99879d7eb8c7fad7f47192c01d518df462f2cd92f55382c30598f1  15:32  3 users, load averages: 2.27 2.02 1.96    exit status 0

067-surface-and-export.log  9daa69a2908363e138d727c58a3f8ee089133d8009c5f29566982f9faa75f2c2  15:32  3 users, load averages: 2.37 2.06 1.97    exit status 0

068-event-projection.log  bfd052bf09c97cdbdfe9b39c2662a131ac9ba5ba96ef37bf14029f04cd34262b  15:32  3 users, load averages: 2.75 2.15 2.01    exit status 0

069-baseline-install.log  8a746c61597dcb0c4cbea509b87d17316a0cceb85f26d7a666efc2f4de8d9a73  15:41  up 8 days,  7:08, 3 users, load averages: 1.28 1.67 1.83  Sun Nov 29 20:41:00 UTC 2026, Sun Nov 29 20:41:00 UTC 2026  exit status 0

070-install-state.log  9f5656ac4cdf5205fb02ae34a79cd1831dbbaf15d8aa69d23a624295686e7bff  15:41  3 users, load averages: 1.39 1.68 1.83    exit status 0

071-install-restore.log  de3ac4cefacd541251ecee65fbad458bb7e99d1f22944c14fea59b0086b16a82  15:41  3 users, load averages: 1.60 1.72 1.85    exit status 0

072-baseline-types.log  8f0cd4e233bf834711a43affbadfee317a115edaf8f4fed1c89e22eaab9f0876  15:41  up 8 days,  7:08, 3 users, load averages: 1.47 1.69 1.84  Sun Nov 29 20:41:23 UTC 2026, Sun Nov 29 20:41:27 UTC 2026  exit status 0

073-suite-runtime.log  fb1ae9611aed11ad71c115d5efaac6e97a71ef5ed6456b10fc6b77ee6fbd10e8  15:43  up 8 days,  7:11, 3 users, load averages: 2.36 2.24 2.06  Sun Nov 29 20:43:46 UTC 2026, Sun Nov 29 20:43:46 UTC 2026  exit status 0

074-baseline-wait.log  01e1f2ab5201bcb0186862852450c3e48f596ad29033f456afc0cc47194e3e89  15:44  up 8 days,  7:11, 3 users, load averages: 2.70 2.32 2.09    exit status 0

075-baseline-suite.log  adb0d3fd847897434b6a61d22d8d304c5b43fb03acc468707069966b60fc8f39  15:46  up 8 days,  7:13, 3 users, load averages: 1.89 2.28 2.11  Sun Nov 29 20:46:04 UTC 2026, Sun Nov 29 20:50:45 UTC 2026  exit status 0

077-integration-details.log  b6907bbdaba094cc74b331f055416ae264ad4cafc887d82e68f133dba057798a  15:44  3 users, load averages: 2.25 2.24 2.06    exit status 0

078-admission-and-fixture.log  85e3008bd739e23d1574a70f37bb3dc86af8ac4498b44062b1bef73a10691870  15:44  3 users, load averages: 3.67 2.53 2.17    exit status 0

079-base-coverage.log  4320add984ba282216df810f711d6014a44367edfd1c17c676624763095aa0ad  15:44  3 users, load averages: 3.33 2.50 2.16    exit status 0

080-base-contracts.log  440b161d9d70833a4c7cf689c5791d7c1c0623049a49ba759db06e5ee5717514  15:44  3 users, load averages: 3.94 2.65 2.22    exit status 0

081-work-dir.log  37077289a2cf0b790b3688089297de1be1d08ff9fcd919133a22e23ab3d02ef3  15:45  3 users, load averages: 2.63 2.46 2.16    exit status 0

082-observation-details.log  f948ef94001b4375fb093405c5c8973bd20e5d0d161a3a58639c513a36a0f614  15:45  3 users, load averages: 2.42 2.42 2.15    exit status 0

083-control-observations.log  f62098564731778fa29159b8fd6614ce8f23cf726d033507c87662c7f89bd168  15:46  3 users, load averages: 1.89 2.28 2.11    exit status 0

084-task-detail-draft.log  7bfcbd22f110740d8bf588b6df8d0937be62f9f3af40287314243699fb9830fd  15:47  3 users, load averages: 2.45 2.37 2.15    exit status 0

085-test-detail-draft.log  315c2f82d8007d6e2005dc730d10baae7078eaa8126df4ed168295f7ca58a751  15:47  3 users, load averages: 1.92 2.22 2.11    exit status 0

086-record-helpers.log  e4d504b967f90ba38f485b21c3855f85714ff6f9593783c0a315ab538383800f  15:48  3 users, load averages: 2.94 2.44 2.19    exit status 0

087-focus-effects.log  7adb1394e93f9d4885d435e5e80eaea5f962db32702a49888a27706fe5206a41  15:49  3 users, load averages: 2.34 2.31 2.16    exit status 1

088-focus-effects-source.log  46ad98c544bdcab8194b95c30336ae82543369946496dc64527f0f06f00bb907  15:49  3 users, load averages: 2.45 2.33 2.17    exit status 1

089-receipt.log  e24a757182e2cd8402c01979bbe04afa7213dfd32d81c0f6d165d95d41110606  15:50  3 users, load averages: 2.29 2.31 2.16    exit status 0

090-prompt-structure.log  24695bdb6f3e0160ea8aa463c02ec317f5da5c431599c0555d5993e1c13f7794  15:50  3 users, load averages: 2.43 2.33 2.17    exit status 0

091-prompt-clauses.log  c9ea977cf4abfe4d2d5e2afcd23a9e2b14af2d4cc4c86748a8d524c03b95a3b7  15:50  3 users, load averages: 2.63 2.38 2.19    exit status 0

092-opening-message.log  338340f1fb3d1782bc175f6cb2629322b4a1429ae1d77cdf0b749dff8b7ed319  15:50  3 users, load averages: 2.66 2.39 2.19    exit status 0

093-opening-message-check.log  941bd2551463dd8bb379dc03bea4e7faa1a0be3b497b91fe7e23aa5b92dc47d9  15:50  3 users, load averages: 2.71 2.41 2.20    exit status 0

094-base-list.log  5a50c7506b8e4bf7d10b7490d25dc719382f0b0ecb70f3cb92e57db655ddf48f  15:51  3 users, load averages: 2.76 2.43 2.22    exit status 0

095-halt-state.log  beb5b5a8fca07bbf8bc8f3162887c7a48d678e028cec2b483fad2e34ff025bd4  15:51  3 users, load averages: 2.49 2.41 2.21  Sun Nov 29 20:50:45 UTC 2026  exit status 0

096-halt-report.log  3b87ed549a901175f668882fc909d06672a0dd016abb2a9cfb640f412582f323  15:52  3 users, load averages: 2.89 2.58 2.29    exit status 0

097-halt-receipt.log  ae9c588ae56203237324b41b9068ce20cf308284155f412bacd3ca0500c48686  15:52  3 users, load averages: 3.13 2.64 2.32    exit status 0

098-report-correction.log  4355ac495505d9cef357a9d6696a8f8fa13eb8ff597d6d1c56648e1799bc07be  15:52  3 users, load averages: 2.81 2.59 2.30    exit status 0

099-prompt-check.log  0336710d002797fd8580c4af13d26056cd702b07a3b6d6d074f0f1db22394a4e  16:29  3 users, load averages: 1.46 2.09 2.19    exit status 0

100-prompt-inventory.log  6086b89576c5d2e9bee88b5cc58492a0d46a81dee1bab8e040ed84c3253834c9  16:29  3 users, load averages: 1.46 2.09 2.19    exit status 0

101-governed-version.log  83b2d9c58ce991aea4dabec16fb77a1636ca6c1c72215f44f81a5c8a7e61582d  16:29  3 users, load averages: 1.46 2.09 2.19    exit status 0

102-head.log  a5f42e654640199e65f989379403b3984a4b7933570494bc4d39ea307ababdd7  16:29  3 users, load averages: 1.46 2.09 2.19    exit status 0

103-branch.log  18d983629e54dd4cdd4f7d84324215acf2c171eb240b2f0ce1433c863b4f67ef  16:29  3 users, load averages: 1.46 2.09 2.19    exit status 0

104-tree.log  9acd4f88bde012d6778687ef05340ad75edd88eedf136294ddd4b95c0c7b8349  16:29  3 users, load averages: 1.46 2.09 2.19    exit status 0

105-stash.log  e36c133ef6e6915c5b7e02869306058179cf890a3b4b24441bee8e974f9d9e09  16:29  3 users, load averages: 1.46 2.09 2.19    exit status 0

106-pr-inventory.log  610e2ac41718424f46937a531b705318c459ca8c69356988857689409befeeec  16:29  3 users, load averages: 1.46 2.09 2.19    exit status 0

107-halt-hash.log  46ab67ef53dfdf21af96157322b864f24337b6fc46e1134aa92f4c34cf8b3ba8  16:29  3 users, load averages: 1.46 2.09 2.19    exit status 0

108-log-inventory.log  5c3db6ee6cdfdbd67dabfe5be6dd7795cfdc1c293e604a2042b73a483ab64a4f  16:29  3 users, load averages: 1.42 2.07 2.19    exit status 0

109-evidence-inventory.log  4576eda183ff44dd2bce511290c20b394cc2c60535ae1e85609f06bf1d9441e9  16:29  3 users, load averages: 1.39 2.06 2.18    exit status 0

110-resume-design.log  e1f651c576c4c65f68c282405381431f2ea708c3f39d2be0d7532062143c5410  16:30  3 users, load averages: 1.76 2.10 2.19    exit status 0
